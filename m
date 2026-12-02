Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209085;
	b=yEUWtk7cbx8bHmc681TDFx4KrNoLxzWWJrhQ2IvSpS0XJZoiP30iH0pH8600MkSlLlLW
	 qrklXYMGqE2LGmeYuBMXFI+937d8Svgh+ungnKE9MmH5I5VyPLg7G/wmAmRtMgVNhR067
	 O9STaYG6ANBlmesskGDVfzd7RrqCSYRsyfZKKt7Wmj0sPeK2jfz/STf6ZGzhN1KMBYkxR
	 L4orhDH3zmFSCfSk4jC3WVsvtA7cCI7QhV2Lmj7JB2Cig5MSsuHeIWET2+h3ZwJG9ZzVV
	 rBuFi1QlV4PTB8JO8rWjzEToPjGqHrAikvUvBvldqGumjQlYMRcngSnSTbAgx6xLvlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TnLG/Kt5gmpmvjNMH1IJgDOx/d5ygRN0AJhfG66/sNg=;
	b=Exga7kPdmkW0SYNBAm/jvzvKtpytu+CUVsMG80jOC4tjxkmWNP/nYgMvGFQL9wiQhcy8
	 LMIDInETAfbs0w12L+ug8/xGvgaIa7h7qpjFgrCWsDzXWfsAoOnHsp/NGuTWyLvvJ2O2L
	 Z743ecEnsZS0nLNwzC+8eegIZtkqnNOHVO/UXf4tp7hee/hNkkqn0mc44EHJ5NF8uFRiB
	 Ys0e/k7VkGAhP/+/CzLKDj+Ur2Uik0X58gm8gi+/nEJdmhLWufb6yb/8LOQiRUSSh29gW
	 rRw/oIu7TSLN9xHCHGinbT4vXwmuQNWBPLCor8clf0uu6YIWz9XRgTHjXZMNReSyjMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GT+tmeyn;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92829606A33D
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92829606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GT+tmeyn
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so123045495e9.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796209083; x=1796813883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnLG/Kt5gmpmvjNMH1IJgDOx/d5ygRN0AJhfG66/sNg=;
        b=GT+tmeynSsSyxAzdO3S47HndU4nw+fycngoTVJ7TI62mLfmQTJnUtKDJCX6MnK1P62
         /II/H1OVWqRbEfLkh67VDGY5HxgGEKMKElsJlWSwyxT0uqdFcVcH3NpEjspafKYcF+Ep
         vmUSqaXh+trOY9xIXPrbMUVIgiVuXWdJWf5+sTL0KwZ5VUoNvQ70/ZtZ6R9eyf/bNQAA
         g1oMowdBYsmSzA38byVzVWl3+2sgtSANd9hBi6sQf0ZKMvP5Xoe4UgR6A69iQP66HuEA
         foXQRXfi0tuvfdM3cKOBUXUD+jbsRsVfDZx+jMe/3QIuCxSIHTdEyo/i9UjtcI9SEGmn
         K0SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209083; x=1796813883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TnLG/Kt5gmpmvjNMH1IJgDOx/d5ygRN0AJhfG66/sNg=;
        b=R6TISe/6BDZQwVLHh7ByGphjrq61VsnNL2E0X5i8TK1oyGRqQDd9MDtZrjhgcLiSCL
         p+eV3wSZNUA7AOUey7NZEB/81aKt8IufiyxQA4J560/z6dlogjoo0z8UGykchLAbFwpJ
         CigEQRUgigu9HrEbN6+b5TxmN32dLcxF7kVmuwX6tXHIY99X8xLqt1oNkVzToOusGssm
         0FYorT5o5CR8KasK/diTKga/UsKjjxXEjcLqHDNVIVT/nNRni/TcpMSpE411ri5Y+nvu
         pi4QYoz0gzV1zhw7W/SqHWSdvfSXAJG4cp2LGR2CluVjFF+yHe/CNRKER6NYmI2uK5bM
         eQfQ==
X-Forwarded-Encrypted: i=1; AL+hErE/hxK69Sk2Z0aKeGX4s6ojYwhyDJqNoZWLVA/h1Ea8jE4yS+GT8fKm2kCocPa6w5G1rD2TdgvcX9vrPfBx7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9q8kRGGubThIeIuYI+T5M/QgDFfzQXawUwteXYwqUo+WUm5eiy
	vw2RJVvVoYguxKY34iQ1qmQCXEV/mwlEAvJIoasPHELP7l8AYc/qO6SI
X-Gm-Gg: AZFdTZczLlkyT89Sin7gqHfqjnzBFLYVyTUu1OyPDT/O4GNWPUPaibkVFHUlEV90dKu
	uiPgHNGRJhllRv8fP7BUKy6ob0qpHLkydde0Yi+GqSKZ+vMeiPDn/WmPObztcY1DbKCl+6WWSbY
	/vwhedeXnw3zIQpGN09l5cPc5C6s8ZqJeL1lzBDrEBuTCWWt+LIBcMfo557l1T8Uy7SGd8a8aHE
	6k7jQ1JP3e7XO+GDpjK7ULrVgNANI3ygYgUY2uBbIRDAYugDgQbOJ0vy6TP6G23aoXiAdHx6m2g
	bgAi7Jdx0XKmNnuAMYhVc5N86zgZIDPeiDRvm4/MsCVf3A6bWajegoKx4YN4B//kpn3L9Qt115Z
	dsZnGRh6uKfep+WH4QKnZQgHk9ZdMMviN8D/LwVL8uMF+Bnrg4EZ1L9NZhno4dI0vbykk1HQd8j
	5dg29atqGRo6TjMWmfxCCaJ2QY6KXywLwikVJVo6uERAqPr4RfRAe2u4Bgd9bK8WXVF5P45P0kD
	2pxqn2GBYPGj2xqL0WRuJEe7Cxdtf7hiKtOJm9LVfyYGgku9rpkjEVytikZepPIvhOPCT89T+Uw
	A2zse/iOCxpoeont79yK7nKha8CbCPONebk=
X-Received: by 2002:a05:600c:1993:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bb88941bcemr752658965e9.33.1796209082910;
        Wed, 02 Dec 2026 02:58:02 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm902211745e9.0.2026.12.02.02.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:58:02 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v2 1/2] wifi: rtl8xxxu: keep the A-MPDU session state per station
Date: Wed,  2 Dec 2026 11:57:59 +0100
Message-ID: <20261202105800.2584278-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202105800.2584278-1-mehmet.fide@gmail.com>
References: <20261202105800.2584278-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

rtl8xxxu keeps the TX block ack state per TID for the whole device,
which was enough while it supported station mode only. In AP mode only
the first station that sends on a TID gets a block ack session, and
the frames to every other station still get AGG_ENABLE, as the TID is
marked operational for the device.

Keep the started sessions in rtl8xxxu_sta_info, and set ampdu_enable
only for a frame that mac80211 marks with IEEE80211_TX_CTL_AMPDU.
ampdu_enable also turns on RTS, so a QoS data frame to an HT station
now goes out without RTS when it is not part of an A-MPDU, unless
mac80211 asks for it. The vendor drivers of the 8188eu also turn on
RTS for an A-MPDU only.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c  | 27 ++++++++-----------
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |  3 +--
 2 files changed, 12 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index f923983bd44f..ceecad84f58c 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -5386,8 +5386,6 @@ rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
-	u8 *qc = ieee80211_get_qos_ctl(hdr);
-	u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
 	u32 rate = 0;
 	u16 seq_number;
 	int retries;
@@ -5410,7 +5408,7 @@ rtl8xxxu_fill_txdesc_v1(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 
 	tx_desc->txdw3 = cpu_to_le32((u32)seq_number << TXDESC32_SEQ_SHIFT);
 
-	if (ampdu_enable && test_bit(tid, priv->tid_tx_operational))
+	if (ampdu_enable)
 		tx_desc->txdw1 |= cpu_to_le32(TXDESC32_AGG_ENABLE);
 	else
 		tx_desc->txdw1 |= cpu_to_le32(TXDESC32_AGG_BREAK);
@@ -5483,8 +5481,6 @@ rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
 	struct rtl8xxxu_txdesc40 *tx_desc40;
-	u8 *qc = ieee80211_get_qos_ctl(hdr);
-	u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
 	u32 rate = 0;
 	u16 seq_number;
 
@@ -5506,7 +5502,7 @@ rtl8xxxu_fill_txdesc_v2(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 
 	tx_desc40->txdw9 = cpu_to_le32((u32)seq_number << TXDESC40_SEQ_SHIFT);
 
-	if (ampdu_enable && test_bit(tid, priv->tid_tx_operational))
+	if (ampdu_enable)
 		tx_desc40->txdw2 |= cpu_to_le32(TXDESC40_AGG_ENABLE);
 	else
 		tx_desc40->txdw2 |= cpu_to_le32(TXDESC40_AGG_BREAK);
@@ -5557,8 +5553,6 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 	struct rtl8xxxu_priv *priv = hw->priv;
 	struct device *dev = &priv->udev->dev;
 	struct rtl8xxxu_ra_info *ra = &priv->ra_info;
-	u8 *qc = ieee80211_get_qos_ctl(hdr);
-	u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
 	u32 rate = 0;
 	u16 seq_number;
 
@@ -5579,7 +5573,7 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 
 	tx_desc->txdw3 = cpu_to_le32((u32)seq_number << TXDESC32_SEQ_SHIFT);
 
-	if (ampdu_enable && test_bit(tid, priv->tid_tx_operational))
+	if (ampdu_enable)
 		tx_desc->txdw2 |= cpu_to_le32(TXDESC40_AGG_ENABLE);
 	else
 		tx_desc->txdw2 |= cpu_to_le32(TXDESC40_AGG_BREAK);
@@ -5715,10 +5709,11 @@ static void rtl8xxxu_tx(struct ieee80211_hw *hw,
 		}
 	}
 
-	/* (tx_info->flags & IEEE80211_TX_CTL_AMPDU) && */
 	ampdu_enable = false;
 	if (ieee80211_is_data_qos(hdr->frame_control) && sta) {
 		if (sta->deflink.ht_cap.ht_supported) {
+			struct rtl8xxxu_sta_info *sta_info =
+				(struct rtl8xxxu_sta_info *)sta->drv_priv;
 			u32 ampdu, val32;
 			u8 *qc = ieee80211_get_qos_ctl(hdr);
 			u8 tid = qc[0] & IEEE80211_QOS_CTL_TID_MASK;
@@ -5727,12 +5722,12 @@ static void rtl8xxxu_tx(struct ieee80211_hw *hw,
 			val32 = ampdu << TXDESC_AMPDU_DENSITY_SHIFT;
 			tx_desc->txdw2 |= cpu_to_le32(val32);
 
-			ampdu_enable = true;
+			ampdu_enable = tx_info->flags & IEEE80211_TX_CTL_AMPDU;
 
-			if (!test_bit(tid, priv->tx_aggr_started) &&
+			if (!test_bit(tid, sta_info->tx_aggr_started) &&
 			    !(skb->protocol == cpu_to_be16(ETH_P_PAE)))
 				if (!ieee80211_start_tx_ba_session(sta, tid, 0))
-					set_bit(tid, priv->tx_aggr_started);
+					set_bit(tid, sta_info->tx_aggr_started);
 		}
 	}
 
@@ -7281,6 +7276,8 @@ rtl8xxxu_ampdu_action(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	struct device *dev = &priv->udev->dev;
 	u8 ampdu_factor, ampdu_density;
 	struct ieee80211_sta *sta = params->sta;
+	struct rtl8xxxu_sta_info *sta_info =
+		(struct rtl8xxxu_sta_info *)sta->drv_priv;
 	u16 tid = params->tid;
 	enum ieee80211_ampdu_mlme_action action = params->action;
 
@@ -7301,13 +7298,11 @@ rtl8xxxu_ampdu_action(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		dev_dbg(dev, "%s: IEEE80211_AMPDU_TX_STOP\n", __func__);
 		rtl8xxxu_set_ampdu_factor(priv, 0);
 		rtl8xxxu_set_ampdu_min_space(priv, 0);
-		clear_bit(tid, priv->tx_aggr_started);
-		clear_bit(tid, priv->tid_tx_operational);
+		clear_bit(tid, sta_info->tx_aggr_started);
 		ieee80211_stop_tx_ba_cb_irqsafe(vif, sta->addr, tid);
 		break;
 	case IEEE80211_AMPDU_TX_OPERATIONAL:
 		dev_dbg(dev, "%s: IEEE80211_AMPDU_TX_OPERATIONAL\n", __func__);
-		set_bit(tid, priv->tid_tx_operational);
 		break;
 	case IEEE80211_AMPDU_RX_START:
 		dev_dbg(dev, "%s: IEEE80211_AMPDU_RX_START\n", __func__);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 39bf35cbab2f..293cd5dfee84 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1917,8 +1917,6 @@ struct rtl8xxxu_priv {
 	u8 pi_enabled:1;
 	u8 no_pape:1;
 	u8 int_buf[USB_INTR_CONTENT_LENGTH];
-	DECLARE_BITMAP(tx_aggr_started, IEEE80211_NUM_TIDS);
-	DECLARE_BITMAP(tid_tx_operational, IEEE80211_NUM_TIDS);
 
 	struct ieee80211_vif *vifs[2];
 	struct delayed_work ra_watchdog;
@@ -1946,6 +1944,7 @@ struct rtl8xxxu_sta_info {
 	u8 macid;
 	struct ewma_rssi avg_rssi;
 	u8 rssi_level;
+	DECLARE_BITMAP(tx_aggr_started, IEEE80211_NUM_TIDS);
 };
 
 struct rtl8xxxu_vif {
-- 
2.56.0

