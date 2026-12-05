# EE282 Final Project
# Sebastian Gallego
# Run on R (4.6.1)

# Build a dataframe for total PCWDE counts, total genes, and normalized PCWDE protein counts
pcwde <- data.frame(
  species = c("B.terrestris","O.lignaria","H.rubicundus","C.latitarsis","A.cerasifolii",
              "V.crabro","D.longicaudata","N.vitripennis","B.kinseyi","V.vulgaris"),
  group   = rep(c("bee","wasp"), each = 5),
  total   = c(11, 11, 15, 12, 10, 17, 16, 20, 48, 15),
  genes   = c(10310, 10419, 11393, 10181, 10744, 10204, 11577, 13602, 14488, 9996)
)

pcwde$norm    <- pcwde$total / pcwde$genes * 1000
pcwde$species <- factor(pcwde$species, levels = pcwde$species)
pcwde

#load ggplot2
library(ggplot2)

# statistical analysis
test    <- wilcox.test(norm ~ group, data = pcwde)
p_label <- paste0("Wilcoxon rank-sum test, bee vs wasp: p = ", signif(test$p.value, 2),
                  " (n = 5 per group)")

# create bar chart with norm values, and bee and wasp colors
ggplot(pcwde, aes(x = species, y = norm, fill = group)) +
  geom_col() +
  geom_text(aes(label = sprintf("%.2f", norm)), vjust = -0.4, size = 3.5) +      
  scale_fill_manual(values = c(bee = "#6FA8DC", wasp = "#F6B26B")) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.08))) +                    
  labs(x = NULL, y = "PCWDE proteins per 1,000 genes", fill = NULL,
       caption = p_label) +                                                       
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        plot.caption = element_text(hjust = 0))                                   

ggsave("pcwde_normalized_labeled.png", width = 7, height = 4.5, dpi = 300)


