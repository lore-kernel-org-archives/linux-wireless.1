Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167407;
	b=b4Wa+ZXYNr8vihFXUw53Ci7P0B1Vk6+ISe10Q7pA5JTXQwL5/vPl1M9Yx+Qf6+aLX0Cn
	 vg3Ae0BJa53uUCuL1NtJe1cwvgrCgml8x83+7KV55ckR26Jh0Oe74WjUEr51H3RNSOZrC
	 iCDPC/kDqOMgyKDSvoYT+fADtzv7ZKQ/c5D3SnHgS0s/Y0Iztr/1qTomGbLFFVVKN48qA
	 /P63EMTUX/rJ0KKflFlfBxoSy3V+oBU+GvzOaPK7ca2gILyks4ypiPbQtWWjl3jeSUwW/
	 j/drKbP6uB7P1rkZuObo1FZXQdF3UDZ+shcVr9AYHYuE2jb11TQeN74S1HNA0Lf9IMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OKfagghKNNWUiP9ecuQL6Bga1iBS7F2txe3po6oRgSQ=;
	b=aQFL4TyFoXXY6evds0R4U6eaWBgy6AaH6v1W0ltyriPez47ewfK3Tg4Gj5saLqmY7YN/
	 yp8F4WecWedkiXuUyaBUGmStL0hKedfWcr6l1EZq12bT0n9PQoNlrN0WwK/ItxtWXbsjO
	 +98fIoZVjSBe6ju0e3HnmYUdnVLOHe7i3nFGUHci/8TkZzE7ZvWr76r1UVFC8Q+B6FWdn
	 RQv77W4XL9U88+dyIvN52a6BycrJKMQGc0GkAJNpWJ4X2vw0kGw/z9reM3bZj0TbXBzNz
	 Yrqymwkq/YR6E6+W/rB+jWImpMMKnS3hdkoBbL8ZHQo6nEbyP1v4Gn6oIcAJxQpZHdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQr7cut3;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74329606A320
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 02:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74329606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQr7cut3
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so6414811eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167405; x=1798772205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OKfagghKNNWUiP9ecuQL6Bga1iBS7F2txe3po6oRgSQ=;
        b=PQr7cut3VNoEvUy0ggZyYmk8Fva36aE82y3ufUiPxonQ5lo/w94pjsjjv8e18aB2gj
         SkAVFK4ArbU2i+L7Fe3F+6C0JJyN7WxKsgEqI9igJeITfTDJ1/fL4xAiypgvYHYM3Byn
         6SbBfalHWQuzEZdjn7s74L1GcMK/PwqOUdNOdNCahp9mpObNKITCHWfKjCGebgCpOrW0
         xhu/uJlhevb14ZPHvtb8/GbK54sYdQ0bpVmWoxZzD+dquG+46l0JbzN8/aIBQarWIZJo
         3JeBYCWMxk2T/2daio17QP4LJe+OWgY6wkO0nvfRTasNqDFnVJCz0Yx/tWfitL3zRajl
         x5zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167405; x=1798772205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKfagghKNNWUiP9ecuQL6Bga1iBS7F2txe3po6oRgSQ=;
        b=fV9b9wfKc9BiKuq0W0mnGdc/M+7KHSxVV/iwN/zXvnWivc9oN91MI5SaoHq4g/AZ58
         AbFhPGMLP5CkZbAbp5WDFsQ31Zx+g4+oreEZKJcNBMxmaarGprrt2G3NSy7r45RJHdMA
         jAJqrIbqq2Ln9kC1nTwRrzWMxur470qAkNBClxX9lnxGhqV7nuhRYVo+bcm72fBg3lJS
         xvfp3iefiWMmLCqnvNjH5LP5TrPxOx/9UmQwrjJL1EY+SZxPlIUQ6qWNQcu7IRmFHJAT
         p3E3F0m+mumBqhuIFwjeaz5eKnkMMCRLVlshmMfEH6+obDfWhUYZlunHT6w1tw2i4zLr
         JaoA==
X-Forwarded-Encrypted: i=1; AL+hErEJVWJADhE0HhIv1428W/ksJXOIDFgi39kT0GowNIsqEZ4Z233lxu7R+nKoc0mzrQtFAD5GQ/C0syuJbxKsCQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLQkH34r7Szs8msAKL4UVzApzqD5wZXiX/yOh7N/FJ+PJUOiP8
	AkJGuZDv253lax7LTZ3zTrjnuO34kEwQAfk9Kd3h5+ZgvIM842+o9lC6
X-Gm-Gg: AZFdTZcogFxEql71fwNW6Y874xyb9kFjKOdnz2hAWjyngJZGLOLEeo0PlChzqIDVKm5
	m61e4BKtg7WlVQNc5XOG2Pd9AX5IM9VX1cBcmjwQR/RCrkT/ODZk9wIlfe7f75tZ4FgIZuDJu4H
	LgawkXtKuZo7wq9zzEAi4eZ4/aPfy/+Clv566oJ7YK0ztmv88aMU9wk2eM0ToHfk4p1KGzQEJl1
	TF2G7egXerlTj7REuaJ/ThlDlJg5XX+lfR9pbIF5e+uw6Fs0UKr4v/9Wv8snkEyx92it/BX6tEU
	ekJsOm8UPrkm+80gYGERSTSA/xRBqPAcA7dqZNYzE4ZHbMM0450wte5uwA4fFSsHbtx/r2eNUPV
	m7KMxs09Ec8cz5IBEzILvQrfxJfyJ7V3B55/CccSniJeIG+XTf7mq2Jep3+BCk21APvR8RKwio5
	knMRjssIf5jQMEh0sKI1+oXOOVMsCFFhLrjJaWvXh9/szeaLhLbCBcUhNJ7qiGFJXGVnpfyQsFI
	1w3tHE5GYFfus1ZfSWbqup9UIA6wZ0QLl5kW+qinGtC9yAaDzs+gEB3RmuvbzYMQGj/pp0ptU0j
	LdfNxI2czaBc2vdo9VJ8cwTqMakSC0a6Nn0y4cC+ujRXAade50sDVC0=
X-Received: by 2002:a05:7300:f60b:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38b27958d57mr14202870eec.31.1798167405300;
        Thu, 24 Dec 2026 18:56:45 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm17928674eec.8.2026.12.24.18.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:56:45 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH mt76] wifi: mt76: mt7996: fix MLD VIF and station match in ethtool stats
Date: Thu, 24 Dec 2026 18:56:39 -0800
Message-ID: <20261225025639.102625-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In mt7996_get_et_stats(), band selection reads mvif->deflink.phy even
when an MLD VIF has moved its active link off link 0 or has no deflink
selected yet, and mt7996_ethtool_worker() compares
msta->vif->deflink.mt76.idx against mvif->deflink.mt76.idx. When an MLD
VIF has not allocated link 0, deflink.mt76.idx stays 0 across multiple
MLD VIFs, causing station stats from other MLD interfaces to be summed
into the wrong netdev. Furthermore, mac80211 skips drv_add_interface()
for AP_VLAN interfaces even though they inherit their parent AP MLD
valid_links, so dereferencing mt76_vif_link() for nonzero link IDs on
an uninitialized vif->drv_priv would NULL-deref mvif->deflink.mt76.mvif.

Match stations by owning VIF pointer (msta->vif == mvif) in
mt7996_ethtool_worker(), guard uninitialized VIFs with
!mvif->deflink.mt76.mvif before link lookup, select the PHY from
deflink_id, active_links, or valid_links for MLD interfaces under
dev->mt76.mutex, and split the ethtool gstrings layout so device-wide
PLE A-MSDU and per-VIF station totals are still populated when no
per-band PHY is bound.

Fixes: d75285a0b3a4 ("wifi: mt76: mt7996: add MLO support")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt7996/main.c  | 232 ++++++++++++------
 1 file changed, 158 insertions(+), 74 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 27d9c3c..b7e069e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -2830,7 +2830,7 @@ static void mt7996_sta_set_decap_offload(struct ieee80211_hw *hw,
 	mutex_unlock(&dev->mt76.mutex);
 }
 
-static const char mt7996_gstrings_stats[][ETH_GSTRING_LEN] = {
+static const char mt7996_gstrings_band_tx_stats[][ETH_GSTRING_LEN] = {
 	"tx_ampdu_cnt",
 	"tx_stop_q_empty_cnt",
 	"tx_mpdu_attempts",
@@ -2870,6 +2870,9 @@ static const char mt7996_gstrings_stats[][ETH_GSTRING_LEN] = {
 	"tx_mu_mpdu",
 	"tx_mu_successful_mpdu",
 	"tx_su_successful_mpdu",
+};
+
+static const char mt7996_gstrings_ple_stats[][ETH_GSTRING_LEN] = {
 	"tx_msdu_pack_1",
 	"tx_msdu_pack_2",
 	"tx_msdu_pack_3",
@@ -2878,7 +2881,9 @@ static const char mt7996_gstrings_stats[][ETH_GSTRING_LEN] = {
 	"tx_msdu_pack_6",
 	"tx_msdu_pack_7",
 	"tx_msdu_pack_8",
+};
 
+static const char mt7996_gstrings_band_rx_stats[][ETH_GSTRING_LEN] = {
 	/* rx counters */
 	"rx_fifo_full_cnt",
 	"rx_mpdu_cnt",
@@ -2893,7 +2898,9 @@ static const char mt7996_gstrings_stats[][ETH_GSTRING_LEN] = {
 	"rx_pfdrop_cnt",
 	"rx_vec_queue_overflow_drop_cnt",
 	"rx_ba_cnt",
+};
 
+static const char mt7996_gstrings_vif_stats[][ETH_GSTRING_LEN] = {
 	/* per vif counters */
 	"v_tx_mode_cck",
 	"v_tx_mode_ofdm",
@@ -2932,7 +2939,10 @@ static const char mt7996_gstrings_stats[][ETH_GSTRING_LEN] = {
 	"v_tx_nss_4",
 };
 
-#define MT7996_SSTATS_LEN ARRAY_SIZE(mt7996_gstrings_stats)
+#define MT7996_SSTATS_LEN (ARRAY_SIZE(mt7996_gstrings_band_tx_stats) + \
+			   ARRAY_SIZE(mt7996_gstrings_ple_stats) + \
+			   ARRAY_SIZE(mt7996_gstrings_band_rx_stats) + \
+			   ARRAY_SIZE(mt7996_gstrings_vif_stats))
 
 /* Ethtool related API */
 static
@@ -2940,9 +2950,20 @@ void mt7996_get_et_strings(struct ieee80211_hw *hw,
 			   struct ieee80211_vif *vif,
 			   u32 sset, u8 *data)
 {
-	if (sset == ETH_SS_STATS)
-		memcpy(data, mt7996_gstrings_stats,
-		       sizeof(mt7996_gstrings_stats));
+	if (sset != ETH_SS_STATS)
+		return;
+
+	memcpy(data, mt7996_gstrings_band_tx_stats,
+	       sizeof(mt7996_gstrings_band_tx_stats));
+	data += sizeof(mt7996_gstrings_band_tx_stats);
+	memcpy(data, mt7996_gstrings_ple_stats,
+	       sizeof(mt7996_gstrings_ple_stats));
+	data += sizeof(mt7996_gstrings_ple_stats);
+	memcpy(data, mt7996_gstrings_band_rx_stats,
+	       sizeof(mt7996_gstrings_band_rx_stats));
+	data += sizeof(mt7996_gstrings_band_rx_stats);
+	memcpy(data, mt7996_gstrings_vif_stats,
+	       sizeof(mt7996_gstrings_vif_stats));
 }
 
 static
@@ -2955,21 +2976,75 @@ int mt7996_get_et_sset_count(struct ieee80211_hw *hw,
 	return 0;
 }
 
+struct mt7996_ethtool_worker_info {
+	struct mt76_ethtool_worker_info wi;
+	struct mt7996_vif *mvif;
+};
+
 static void mt7996_ethtool_worker(void *wi_data, struct ieee80211_sta *sta)
 {
-	struct mt76_ethtool_worker_info *wi = wi_data;
+	struct mt7996_ethtool_worker_info *info = wi_data;
 	struct mt7996_sta *msta = (struct mt7996_sta *)sta->drv_priv;
 	struct mt7996_sta_link *msta_link;
 	unsigned int link_id;
 
-	if (msta->vif->deflink.mt76.idx != wi->idx)
+	if (msta->vif != info->mvif)
 		return;
 
 	for (link_id = 0; link_id < ARRAY_SIZE(msta->link); link_id++) {
 		msta_link = mt7996_sta_link(msta, link_id);
 		if (msta_link)
-			mt76_ethtool_worker(wi, &msta_link->wcid.stats, true);
+			mt76_ethtool_worker(&info->wi, &msta_link->wcid.stats,
+					    true);
+	}
+}
+
+static struct mt7996_phy *
+mt7996_ethtool_link_mask_phy(struct mt7996_dev *dev, struct ieee80211_vif *vif,
+			     unsigned long links)
+{
+	unsigned int link_id;
+
+	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
+		struct mt7996_vif_link *link =
+			mt7996_vif_link(dev, vif, link_id);
+		struct mt7996_phy *phy =
+			link ? mt7996_vif_link_phy(link) : NULL;
+
+		if (phy)
+			return phy;
+	}
+
+	return NULL;
+}
+
+static struct mt7996_phy *
+mt7996_ethtool_vif_phy(struct mt7996_dev *dev, struct ieee80211_vif *vif)
+{
+	struct mt7996_vif *mvif = (struct mt7996_vif *)vif->drv_priv;
+	struct mt7996_phy *phy;
+
+	if (!mvif->deflink.mt76.mvif)
+		return NULL;
+
+	if (!ieee80211_vif_is_mld(vif))
+		return mt7996_vif_link_phy(&mvif->deflink);
+
+	if (mvif->mt76.deflink_id < IEEE80211_MLD_MAX_NUM_LINKS) {
+		struct mt7996_vif_link *link =
+			mt7996_vif_link(dev, vif, mvif->mt76.deflink_id);
+
+		phy = link ? mt7996_vif_link_phy(link) : NULL;
+		if (phy)
+			return phy;
 	}
+
+	phy = mt7996_ethtool_link_mask_phy(dev, vif, vif->active_links);
+	if (phy)
+		return phy;
+
+	return mt7996_ethtool_link_mask_phy(dev, vif,
+					    vif->valid_links & ~vif->active_links);
 }
 
 static
@@ -2979,90 +3054,99 @@ void mt7996_get_et_stats(struct ieee80211_hw *hw,
 {
 	struct mt7996_dev *dev = mt7996_hw_dev(hw);
 	struct mt7996_vif *mvif = (struct mt7996_vif *)vif->drv_priv;
-	struct mt7996_phy *phy = mt7996_vif_link_phy(&mvif->deflink);
-	struct mt76_mib_stats *mib = &phy->mib;
-	struct mt76_ethtool_worker_info wi = {
-		.data = data,
-		.idx = mvif->deflink.mt76.idx,
+	struct mt7996_ethtool_worker_info info = {
+		.wi = {
+			.data = data,
+		},
+		.mvif = mvif,
 	};
+	struct mt76_mib_stats *mib;
+	struct mt7996_phy *phy;
 	/* See mt7996_ampdu_stat_read_phy, etc */
 	int i, ei = 0;
 
-	if (!phy)
-		return;
-
 	mutex_lock(&dev->mt76.mutex);
 
-	mt7996_mac_update_stats(phy);
-	mt7996_mac_update_ple_stats(dev);
-
-	data[ei++] = mib->tx_ampdu_cnt;
-	data[ei++] = mib->tx_stop_q_empty_cnt;
-	data[ei++] = mib->tx_mpdu_attempts_cnt;
-	data[ei++] = mib->tx_mpdu_success_cnt;
-	data[ei++] = mib->tx_rwp_fail_cnt;
-	data[ei++] = mib->tx_rwp_need_cnt;
-	data[ei++] = mib->tx_bf_ebf_ppdu_cnt;
-	data[ei++] = mib->tx_bf_ibf_ppdu_cnt;
-
-	/* Tx ampdu stat */
-	for (i = 0; i < 15 /*ARRAY_SIZE(bound)*/; i++)
-		data[ei++] = phy->mt76->aggr_stats[i];
-	data[ei++] = phy->mib.ba_miss_cnt;
-
-	/* Tx Beamformer monitor */
-	data[ei++] = mib->tx_bf_ibf_ppdu_cnt;
-	data[ei++] = mib->tx_bf_ebf_ppdu_cnt;
-
-	/* Tx Beamformer Rx feedback monitor */
-	data[ei++] = mib->tx_bf_rx_fb_all_cnt;
-	data[ei++] = mib->tx_bf_rx_fb_he_cnt;
-	data[ei++] = mib->tx_bf_rx_fb_vht_cnt;
-	data[ei++] = mib->tx_bf_rx_fb_ht_cnt;
-
-	data[ei++] = mib->tx_bf_rx_fb_bw;
-	data[ei++] = mib->tx_bf_rx_fb_nc_cnt;
-	data[ei++] = mib->tx_bf_rx_fb_nr_cnt;
-
-	/* Tx Beamformee Rx NDPA & Tx feedback report */
-	data[ei++] = mib->tx_bf_fb_cpl_cnt;
-	data[ei++] = mib->tx_bf_fb_trig_cnt;
-
-	/* Tx SU & MU counters */
-	data[ei++] = mib->tx_mu_bf_cnt;
-	data[ei++] = mib->tx_mu_mpdu_cnt;
-	data[ei++] = mib->tx_mu_acked_mpdu_cnt;
-	data[ei++] = mib->tx_su_acked_mpdu_cnt;
+	phy = mt7996_ethtool_vif_phy(dev, vif);
+	if (phy) {
+		mib = &phy->mib;
+		mt7996_mac_update_stats(phy);
+
+		data[ei++] = mib->tx_ampdu_cnt;
+		data[ei++] = mib->tx_stop_q_empty_cnt;
+		data[ei++] = mib->tx_mpdu_attempts_cnt;
+		data[ei++] = mib->tx_mpdu_success_cnt;
+		data[ei++] = mib->tx_rwp_fail_cnt;
+		data[ei++] = mib->tx_rwp_need_cnt;
+		data[ei++] = mib->tx_bf_ebf_ppdu_cnt;
+		data[ei++] = mib->tx_bf_ibf_ppdu_cnt;
+
+		/* Tx ampdu stat */
+		for (i = 0; i < 15 /*ARRAY_SIZE(bound)*/; i++)
+			data[ei++] = phy->mt76->aggr_stats[i];
+		data[ei++] = phy->mib.ba_miss_cnt;
+
+		/* Tx Beamformer monitor */
+		data[ei++] = mib->tx_bf_ibf_ppdu_cnt;
+		data[ei++] = mib->tx_bf_ebf_ppdu_cnt;
+
+		/* Tx Beamformer Rx feedback monitor */
+		data[ei++] = mib->tx_bf_rx_fb_all_cnt;
+		data[ei++] = mib->tx_bf_rx_fb_he_cnt;
+		data[ei++] = mib->tx_bf_rx_fb_vht_cnt;
+		data[ei++] = mib->tx_bf_rx_fb_ht_cnt;
+
+		data[ei++] = mib->tx_bf_rx_fb_bw;
+		data[ei++] = mib->tx_bf_rx_fb_nc_cnt;
+		data[ei++] = mib->tx_bf_rx_fb_nr_cnt;
+
+		/* Tx Beamformee Rx NDPA & Tx feedback report */
+		data[ei++] = mib->tx_bf_fb_cpl_cnt;
+		data[ei++] = mib->tx_bf_fb_trig_cnt;
+
+		/* Tx SU & MU counters */
+		data[ei++] = mib->tx_mu_bf_cnt;
+		data[ei++] = mib->tx_mu_mpdu_cnt;
+		data[ei++] = mib->tx_mu_acked_mpdu_cnt;
+		data[ei++] = mib->tx_su_acked_mpdu_cnt;
+	} else {
+		ei = ARRAY_SIZE(mt7996_gstrings_band_tx_stats);
+	}
 
+	mt7996_mac_update_ple_stats(dev);
 	/* Tx amsdu info (pack-count histogram) */
 	for (i = 0; i < ARRAY_SIZE(dev->tx_amsdu); i++)
 		data[ei++] = dev->tx_amsdu[i];
 
-	/* rx counters */
-	data[ei++] = mib->rx_fifo_full_cnt;
-	data[ei++] = mib->rx_mpdu_cnt;
-	data[ei++] = mib->channel_idle_cnt;
-	data[ei++] = mib->rx_vector_mismatch_cnt;
-	data[ei++] = mib->rx_delimiter_fail_cnt;
-	data[ei++] = mib->rx_len_mismatch_cnt;
-	data[ei++] = mib->rx_ampdu_cnt;
-	data[ei++] = mib->rx_ampdu_bytes_cnt;
-	data[ei++] = mib->rx_ampdu_valid_subframe_cnt;
-	data[ei++] = mib->rx_ampdu_valid_subframe_bytes_cnt;
-	data[ei++] = mib->rx_pfdrop_cnt;
-	data[ei++] = mib->rx_vec_queue_overflow_drop_cnt;
-	data[ei++] = mib->rx_ba_cnt;
+	if (phy) {
+		/* rx counters */
+		data[ei++] = mib->rx_fifo_full_cnt;
+		data[ei++] = mib->rx_mpdu_cnt;
+		data[ei++] = mib->channel_idle_cnt;
+		data[ei++] = mib->rx_vector_mismatch_cnt;
+		data[ei++] = mib->rx_delimiter_fail_cnt;
+		data[ei++] = mib->rx_len_mismatch_cnt;
+		data[ei++] = mib->rx_ampdu_cnt;
+		data[ei++] = mib->rx_ampdu_bytes_cnt;
+		data[ei++] = mib->rx_ampdu_valid_subframe_cnt;
+		data[ei++] = mib->rx_ampdu_valid_subframe_bytes_cnt;
+		data[ei++] = mib->rx_pfdrop_cnt;
+		data[ei++] = mib->rx_vec_queue_overflow_drop_cnt;
+		data[ei++] = mib->rx_ba_cnt;
+	} else {
+		ei += ARRAY_SIZE(mt7996_gstrings_band_rx_stats);
+	}
 
 	/* Add values for all stations owned by this vif */
-	wi.initial_stat_idx = ei;
-	ieee80211_iterate_stations_atomic(hw, mt7996_ethtool_worker, &wi);
+	info.wi.initial_stat_idx = ei;
+	ieee80211_iterate_stations_atomic(hw, mt7996_ethtool_worker, &info);
 
 	mutex_unlock(&dev->mt76.mutex);
 
-	if (wi.sta_count == 0)
+	if (info.wi.sta_count == 0)
 		return;
 
-	ei += wi.worker_stat_count;
+	ei += info.wi.worker_stat_count;
 	if (ei != MT7996_SSTATS_LEN)
 		dev_err(dev->mt76.dev, "ei: %d  MT7996_SSTATS_LEN: %d",
 			ei, (int)MT7996_SSTATS_LEN);
-- 
2.43.0

