library(dplyr)
library(tidyr)
library(readr)
library(ggplot2)

sp2 <- readr::read_tsv("../../processed_data/asm/scaffolds/sp27/sp27_ECA211_20261208.inbred.withONT.blobFiltered.yahs_scaffolded_scaffolds_final.fa.CLEANED.fai", col_names = c("scaffold","size")) %>%
  dplyr::mutate(start = 0) %>% 
  dplyr::select(scaffold, start, end = size)

scaf_order_sp2 <- sp2 %>% dplyr::pull(scaffold)

sp2_gaps <- readr::read_tsv("../../processed_data/asm/scaffolds/sp27/sp27_ECA211_20261208.inbred.withONT.blobFiltered.yahs_scaffolded_scaffolds_final.GAPS.tsv", col_names = c("scaffold","start", "end")) %>%
  dplyr::mutate(middle = (start + end) / 2)
sp2_buscos <- readr::read_tsv("../../processed_data/asm/scaffolds/sp27/busco/BUSCO_sp27_ECA211_20261208.inbred.withONT.blobFiltered.yahs_scaffolded_scaffolds_final.fa/BUSCOs_complete_dup.tsv", col_names = c("busco_id","status","scaffold","start","end")) %>%
  dplyr::mutate(middle = (start + end) / 2)

sp3 <- readr::read_tsv("../../processed_data/asm/scaffolds/sp30/sp30_DF5152_20261208.inbred.withONT.blobFiltered.yahs_scaffolded_scaffolds_final.fa.CLEANED.fai", col_names = c("scaffold", "size")) %>%
  dplyr::mutate(start = 0) %>% 
  dplyr::select(scaffold, start, end = size)
scaf_order_sp3 <- sp3 %>% dplyr::pull(scaffold)

sp3_gaps <- readr::read_tsv("../../processed_data/asm/scaffolds/sp30/sp30_DF5152_20261208.inbred.withONT.blobFiltered.yahs_scaffolded_scaffolds_final.GAPS.tsv", col_names = c("scaffold","start","end")) %>%
  dplyr::mutate(middle = (start + end) / 2)
sp3_buscos <- readr::read_tsv("../../processed_data/asm/scaffolds/sp30/busco/BUSCO_sp30_DF5152_20261208.inbred.withONT.blobFiltered.yahs_scaffolded_scaffolds_final.fa/BUSCOs_complete_dup.tsv", col_names = c("busco_id","status","scaffold","start","end")) %>%
  dplyr::mutate(middle = (start + end) / 2)


# sp27
top_scaf <- scaf_order_sp2[1:10]
scaf_levels <- rev(top_scaf)  

bar_df <- sp2 %>%
  dplyr::filter(scaffold %in% top_scaf) %>%
  dplyr::mutate(scaffold = factor(scaffold, levels = scaf_levels))

gaps_df <- sp2_gaps %>%
  dplyr::filter(scaffold %in% top_scaf) %>%
  dplyr::mutate(
    xpos = match(scaffold, scaf_levels),
    gap_start = start / 1e6,
    gap_end = end / 1e6)

buffer_mb <- 0.02              

bar_df <- sp2 %>%
  dplyr::filter(scaffold %in% top_scaf) %>%
  dplyr::mutate(scaffold = factor(scaffold, levels = scaf_levels))

busco_df <- sp2_buscos %>%
  dplyr::filter(scaffold %in% top_scaf) %>%
  dplyr::mutate(
    xpos = match(scaffold, scaf_levels),
    busco_start = (middle / 1e6) - buffer_mb,
    busco_end   = (middle / 1e6) + buffer_mb)

ggplot(bar_df) +
  geom_col(aes(x = scaffold, y = end / 1e6), fill = "steelblue") +
  geom_rect(data = busco_df, # annotating where BUSCOs are found
            aes(xmin = xpos - 0.45, xmax = xpos + 0.45,
                ymin = busco_start, ymax = busco_end),
            inherit.aes = FALSE, fill = "red", alpha = 0.7) +
  geom_rect(data = gaps_df, # annotating where gaps are found
            aes(xmin = xpos - 0.45, xmax = xpos + 0.45,
                ymin = gap_start - 0.03, ymax = gap_end + 0.03),
            inherit.aes = FALSE, fill = "black") +
  coord_flip() +
  theme(
    panel.background = element_blank(),
    panel.border = element_blank(),
    axis.line.x = element_line(color = "black", linewidth = 1),
    axis.line.y = element_blank(),
    axis.text.y = element_text(size = 20, color = 'black'),
    axis.text.x = element_text(size = 18, color = 'black'),
    axis.title.x = element_text(size = 22, color = 'black')) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.01))) +
  labs(x = NULL, y = "Scaffold length (Mb)")





# sp30
top_scaf <- scaf_order_sp3[1:10]
scaf_levels <- rev(top_scaf)  

bar_df <- sp3 %>%
  dplyr::filter(scaffold %in% top_scaf) %>%
  dplyr::mutate(scaffold = factor(scaffold, levels = scaf_levels))

gaps_df <- sp3_gaps %>%
  dplyr::filter(scaffold %in% top_scaf) %>%
  dplyr::mutate(
    xpos = match(scaffold, scaf_levels),
    gap_start = start / 1e6,
    gap_end = end / 1e6)

buffer_mb <- 0.02              

bar_df <- sp3 %>%
  dplyr::filter(scaffold %in% top_scaf) %>%
  dplyr::mutate(scaffold = factor(scaffold, levels = scaf_levels))

busco_df <- sp3_buscos %>%
  dplyr::filter(scaffold %in% top_scaf) %>%
  dplyr::mutate(
    xpos = match(scaffold, scaf_levels),
    busco_start = (middle / 1e6) - buffer_mb,
    busco_end   = (middle / 1e6) + buffer_mb)

ggplot(bar_df) +
  geom_col(aes(x = scaffold, y = end / 1e6), fill = "steelblue") +
  geom_rect(data = busco_df, # annotating where BUSCOs are found
            aes(xmin = xpos - 0.45, xmax = xpos + 0.45,
                ymin = busco_start, ymax = busco_end),
            inherit.aes = FALSE, fill = "red", alpha = 0.7) +
  geom_rect(data = gaps_df, # annotating where gaps are found
            aes(xmin = xpos - 0.45, xmax = xpos + 0.45,
                ymin = gap_start - 0.03, ymax = gap_end + 0.03),
            inherit.aes = FALSE, fill = "black") +
  coord_flip() +
  theme(
    panel.background = element_blank(),
    panel.border = element_blank(),
    axis.line.x = element_line(color = "black", linewidth = 1),
    axis.line.y = element_blank(),
    axis.text.y = element_text(size = 20, color = 'black'),
    axis.text.x = element_text(size = 18, color = 'black'),
    axis.title.x = element_text(size = 22, color = 'black')) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.01))) +
  labs(x = NULL, y = "Scaffold length (Mb)")




# Align sp27 to X and assign chromosome ID


# Align sp30 to C. drosophilae and assign chromosome IDs - does sp30 contain the reciprocal chrom I and II translocation that C. drosophilae has???