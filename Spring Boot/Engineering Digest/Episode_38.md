# Adding Sentiment to Journal App

 public void processSentiments(UserRepository userRepository) {

        List<User> users = userRepository.getUserForSA();

        for (User user : users) {

            List<JournalEntry> journalEntries = user.getJournalEntries();

            // Filter entries from last 7 days
            List<Sentiment> sentiments = journalEntries.stream()
                    .filter(entry ->
                            entry.getDate() != null &&
                            entry.getDate().isAfter(
                                    LocalDateTime.now().minus(7, ChronoUnit.DAYS)
                            )
                    )
                    .map(JournalEntry::getSentiment)
                    .filter(Objects::nonNull)
                    .toList();

            // Count sentiment frequency
            Map<Sentiment, Integer> sentimentCounts = new HashMap<>();

            for (Sentiment sentiment : sentiments) {
                sentimentCounts.put(
                        sentiment,
                        sentimentCounts.getOrDefault(sentiment, 0) + 1
                );
            }

            // Find most frequent sentiment
            Sentiment mostFrequentSentiment = null;
            int maxCount = 0;

            for (Map.Entry<Sentiment, Integer> entry : sentimentCounts.entrySet()) {
                if (entry.getValue() > maxCount) {
                    maxCount = entry.getValue();
                    mostFrequentSentiment = entry.getKey();
                }
            }

            System.out.println(
                    "User: " + user.getId() +
                    " | Most Frequent Sentiment (last 7 days): " + mostFrequentSentiment
            );
        }
    }