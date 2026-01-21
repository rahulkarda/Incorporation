# Mastering MongoDB Relationships in Spring Boot: @DBRef Annotation for Seamless Collection Linking

MongoDB is NoSQL, so it does not enforce joins like SQL. Relationships are handled using:
Embedding documents
Referencing documents

Spring Boot supports referencing using @DBRef

## @DBRef Annotation
@DBRef creates a reference from one collection to another, similar to a foreign key

Example:
Author Collection
@Document("authors")
public class Author {
    @Id
    private String id
    private String name
}

Book Collection with reference
@Document("books")
public class Book {
    @Id
    private String id
    private String title

    @DBRef
    private Author author
}

MongoDB stores only the Author ID in Book document

How it looks in MongoDB:
{
  "_id": "1",
  "title": "Spring Boot",
  "author": {
     "$ref": "authors",
     "$id": "101"
  }
}

Lazy Loading
@DBRef(lazy = true)
private Author author

Loads Author only when accessed

## Relationship Types in MongoDB
One to One
Embed or DBRef

One to Many
List with DBRef
@DBRef
private List<Book> books

Many to Many
List of references in both documents
Embedding Example (Best Practice)
private List<Address> addresses

No DBRef, stored inside same document

## Auto Indexing
spring.data.mongodb.auto-index-creation=true
Meaning:
Spring Boot automatically creates MongoDB indexes defined using:
@Indexed
@CompoundIndex
@TextIndexed

At application startup

Example
@Indexed(unique = true)
private String email

MongoDB will auto-create index

### Why it matters
Faster queries
Avoid manual index creation
Ensures uniqueness

## Cascade Delete in MongoDB + Spring Boot
MongoDB does NOT support cascade delete automatically like JPA
Spring Data MongoDB also does NOT cascade delete with @DBRef

So:
@DBRef
private Author author;

Deleting Author will NOT delete related Book documents

### Why
MongoDB has no foreign key constraints
@DBRef is only a reference, not a relational link

### How to implement Cascade Delete
Manual cascade in service layer (Best practice)
public void deleteAuthor(String authorId) {
    bookRepository.deleteByAuthorId(authorId);
    authorRepository.deleteById(authorId);
}
