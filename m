Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953893;
	b=XAWx6W4zUoCn+/dRFmhxpuvn/3WTJ7E98Be0zjJdJadEkSE3WvdGgHRgUpEWKDfJb1F4
	 9ZoN1XuoHm9sTqBKrO668NU1f5KNwQ6uTPLymyO7MXmLa+BG9O3POp6zeBRRLTVotXCAy
	 r2GEhPbI8iezqEGG+5c65DAvHSPZ3LqYQDldduv3GLW/PrYeBUg3Zm5eJiGhh6ruI8p4K
	 +cb0T2bxX8E17rLA4SORyR5t+u2tMEMDE+86z8WzX3egj0oDsNssEbCuTCe/u9dKHLiVS
	 FbuDP12+EZGCvM2paoCogAJbzJYjHlJGA87gKzsm4jODKqbGh+BaOK120sObYdAZ7Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KFpUQSqVDfDb8FoeEwM9z1y7SOYwglf02pjDvJTe9A=;
	b=uO8jxtxPVos/CIKeGRIXLlRgailn2l9L32ZUXtYf2cZf34tl+yBdakzpXZUS4BtJ/zCc
	 zCSUZzH9DIQrJvFr/zcjpR3y58p6TFtXJY+ZRWe4Qou8QNC3fRHIQXnJstmln0J55tKRU
	 v9cuD8mQvXyExZW2MA9BmuMmq62PiFS5rPtKKIYo66g6dBf9tUD8aVoLhJKSM2JqLavS9
	 Oe+Z61/B1jKwMl05oz0aEJcafWYnGUzPDVnLA6kV+2/gA17z3Y+IvUxC7lUi6WNsNCD6E
	 hJ+tnVhhtoSuMKxd5vAXU8xGoobb+hGJQTDXJwX0z8ltqEa4LaX0aKcKS9uMna+VWoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmpyC8AZ;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92FE60A5BE7
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E92FE60A5BE7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmpyC8AZ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so551412eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953892; x=1797558692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KFpUQSqVDfDb8FoeEwM9z1y7SOYwglf02pjDvJTe9A=;
        b=dmpyC8AZ/8iilC0683h7JvkiMdkTw589l+N/A+fN0qk2ASZLo7et4SiJ2vixr80d5Y
         9Xs8LtyzTiFJaYDwFZWhb+UVg+v/9sTuliklhfy1ggyyUSgDl01OUCp1THJBFj+a9PTh
         zG3hS0hfP359hWxRs9dvnqJIV+jXhxwJHy93+qT9T8cfv/PzdnPYFDoj3pR1Zss+Hy8r
         57qX4vdoJIn2dUfRDygv2FAQm+zWhsKR7gDFUjl/2LhNeNSTvRiej+8jGNa8efzTDMML
         T10ongl2+D8Ej05MbgcJBPpR9FNPxyeITXMdSoummz7bYUcJDSYNnVemNa5oAXoZfN/9
         cgeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953892; x=1797558692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KFpUQSqVDfDb8FoeEwM9z1y7SOYwglf02pjDvJTe9A=;
        b=S7zv2Ym6h5/fr6seqfH6CYU8l5ePqy6Xzgf/pqdfH5aVhVKd/Nxu8bizH8AaJM8n0p
         +JsHB/qRNEXhZVgnSCuBGcBEZfytzkg7gsExJXcpynUOEztnu+Ft0xp4QpotiCIz7gvj
         CPs+csFtrI0wI84dXzfpn1v1pcsP46K9SJqApjr3BQI1s6ZjRtLvoah20Ecg4U9DAGGy
         QGTX+4+3HqjwzkpLIP7S3Hf5qrX1jsFbysFcHF3MYVYQHjcXPXQyJ/iGhX84cVV5rxLZ
         Y83I9xinBDqKwxz5p1QXqBcTRd5Ttv5MbJ0j4DRf0+bLvvVMnvd4Z8Gbq9GJ2nXkV4uR
         4wSA==
X-Forwarded-Encrypted: i=1; AL+hErFBNq6S7HHOGfjE179XB51ZyZWHT7vQ9ElvIOJ5Sl/G5TyxisE4MPUoeb8YJraxkCnjjxDikUnXn3g1dKNIFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6LmgYKKNwO4CtGllV07E9+kQx+atG1DgGa/x3IRgT1THtSuJW
	OsszXKRwsNA5GB3MksyEjklDu+Qw+QE4jCG8xcA8q2SOMM8ORiz0O+X79t+s2w==
X-Gm-Gg: AZFdTZe+lKniG5p7EN8J1MPl8/fB9mtqB5F9Oo6dIRLg0h9dsi4Hdqb0D4MbVPeTuXo
	F93ig35me3yL5xuNQQe7Wzykioy87qN4U+QSyTgcLZJ5tkAJpnqYOz6ERHCcQbV7ULnZ1jZ/oqo
	F2N2iwpHXh2rKF0O28mr8+333W3s5pQe8CI5NfKAaHhqa9057QARvoz8AnPtZ652Udugpmq5mdk
	DBR3ltfUKySHaIrCed+n35XxFIShs7hLcMQxYyZ++IlWFxYCska34HX+N0CM/kSd8Lyv7D4m0sB
	9pmX7/9RM7agwlcnC4ksH5yEGENuwVv1d+NCAVddk/oyu7FoZ6GYrsh82L9maNs+6/MdaHL6Eyi
	vBO6p8y+jAElFxDhv4jzTxo94e0yRXWH8GncurVG2DS4nvE0nwzfDPQBeVnSJ/d8mE3LVMJO8ro
	7IuQ7cIulpyESgnEiCz+DTUeSlkjt1FE5X2KZw5riG2k8GykjKL5VtXA1jFSgkaHb6AjBf7X3qN
	gMp+/2oSiGYAmN4Y3Bgeb2B/8xsuczDZhRY7CP3CgW6XD+A9BkPrEKglMv+lQrYQRw23f82R6nf
	Mo38bG+zbZPm0ptCZqQg/ZjjpaU80erg3TGafdLu9kvx6lRyuJ3sV6oArw==
X-Received: by 2002:a05:7301:4587:b0:386:95e7:8497 with SMTP id 5a478bee46e88-389e368c3d0mr988016eec.28.1796953891969;
        Thu, 10 Dec 2026 17:51:31 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b8d7bsm400648eec.23.2026.12.10.17.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:31 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 2/2] wifi: mt76: mt7996: track clear-on-read PLE A-MSDU counters per device
Date: Thu, 10 Dec 2026 17:51:20 -0800
Message-ID: <20261211015120.2961638-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015120.2961638-1-yyh94306@gmail.com>
References: <20261211015120.2961638-1-yyh94306@gmail.com>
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

MT_PLE_AMSDU_PACK_MSDU_CNT(0..7) are chip-wide clear-on-read PLE
counters, not per-band MIB registers. Reading them inside
mt7996_mac_update_stats(phy) splits counts arbitrarily across whichever
band polled last and makes per-band tx_stats and ethtool output
misleading.

Accumulate MT_PLE_AMSDU_PACK_MSDU_CNT(0..7) into device-wide u64
counters on struct mt7996_dev via mt7996_mac_update_ple_stats() under
dev->mt76.mutex (polled in mt7996_mac_work(), mt7996_tx_stats_show(),
and mt7996_get_et_stats()), and print a single device-wide Tx MSDU
section in debugfs tx_stats using 64-bit div64_u64() percentage math
against the summed bucket total.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/debugfs.c | 31 +++++++++++++++++--------------
 mt7996/mac.c     | 17 +++++++++++------
 mt7996/main.c    |  5 +++--
 mt7996/mt7996.h  |  4 ++++
 4 files changed, 35 insertions(+), 22 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
index 246009dd..915a1f38 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
@@ -505,7 +505,6 @@ mt7996_tx_stats_show_phy(struct seq_file *file, struct mt7996_phy *phy)
 {
 	struct mt76_mib_stats *mib = &phy->mib;
 	u64 attempts, success;
-	int i;
 
 	mt7996_mac_update_stats(phy);
 	mt7996_ampdu_stat_read_phy(phy, file);
@@ -524,19 +523,6 @@ mt7996_tx_stats_show_phy(struct seq_file *file, struct mt7996_phy *phy)
 	}
 
 	mt7996_txbf_stat_read_phy(phy, file);
-
-	/* Tx amsdu info */
-	seq_puts(file, "Tx MSDU statistics:\n");
-	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8llu ",
-			   i + 1, mib->tx_amsdu[i]);
-		if (mib->tx_amsdu_cnt)
-			seq_printf(file, "(%3llu%%)\n",
-				   div64_u64(mib->tx_amsdu[i] * 100,
-					     mib->tx_amsdu_cnt));
-		else
-			seq_puts(file, "\n");
-	}
 }
 
 static int
@@ -544,6 +530,8 @@ mt7996_tx_stats_show(struct seq_file *file, void *data)
 {
 	struct mt7996_dev *dev = file->private;
 	struct mt7996_phy *phy = &dev->phy;
+	u64 amsdu_cnt = 0;
+	int i;
 
 	mutex_lock(&dev->mt76.mutex);
 
@@ -555,6 +543,21 @@ mt7996_tx_stats_show(struct seq_file *file, void *data)
 	if (phy)
 		mt7996_tx_stats_show_phy(file, phy);
 
+	mt7996_mac_update_ple_stats(dev);
+	for (i = 0; i < ARRAY_SIZE(dev->tx_amsdu); i++)
+		amsdu_cnt += dev->tx_amsdu[i];
+
+	seq_puts(file, "Tx MSDU statistics (device-wide):\n");
+	for (i = 0; i < ARRAY_SIZE(dev->tx_amsdu); i++) {
+		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8llu ",
+			   i + 1, dev->tx_amsdu[i]);
+		if (amsdu_cnt)
+			seq_printf(file, "(%3llu%%)\n",
+				   div64_u64(dev->tx_amsdu[i] * 100, amsdu_cnt));
+		else
+			seq_puts(file, "\n");
+	}
+
 	mutex_unlock(&dev->mt76.mutex);
 
 	return 0;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 73e76e07..bec07f87 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -3060,12 +3060,6 @@ void mt7996_mac_update_stats(struct mt7996_phy *phy)
 	cnt = mt76_rr(dev, MT_MIB_BSCR17(band_idx));
 	mib->tx_bf_fb_cpl_cnt += cnt;
 
-	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		cnt = mt76_rr(dev, MT_PLE_AMSDU_PACK_MSDU_CNT(i));
-		mib->tx_amsdu[i] += cnt;
-		mib->tx_amsdu_cnt += cnt;
-	}
-
 	/* rts count */
 	cnt = mt76_rr(dev, MT_MIB_BTSCR5(band_idx));
 	mib->rts_cnt += cnt;
@@ -3088,6 +3082,16 @@ void mt7996_mac_update_stats(struct mt7996_phy *phy)
 	}
 }
 
+void mt7996_mac_update_ple_stats(struct mt7996_dev *dev)
+{
+	int i;
+
+	lockdep_assert_held(&dev->mt76.mutex);
+
+	for (i = 0; i < ARRAY_SIZE(dev->tx_amsdu); i++)
+		dev->tx_amsdu[i] += mt76_rr(dev, MT_PLE_AMSDU_PACK_MSDU_CNT(i));
+}
+
 void mt7996_mac_sta_rc_work(struct work_struct *work)
 {
 	struct mt7996_dev *dev = container_of(work, struct mt7996_dev, rc_work);
@@ -3155,6 +3159,7 @@ void mt7996_mac_work(struct work_struct *work)
 		mphy->mac_work_count = 0;
 
 		mt7996_mac_update_stats(phy);
+		mt7996_mac_update_ple_stats(phy->dev);
 
 		mt7996_mcu_get_all_sta_info(phy, UNI_ALL_STA_TXRX_RATE);
 		if (mtk_wed_device_active(&phy->dev->mt76.mmio.wed)) {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 3ab9b537..50a408f2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -3093,6 +3093,7 @@ void mt7996_get_et_stats(struct ieee80211_hw *hw,
 	mutex_lock(&dev->mt76.mutex);
 
 	mt7996_mac_update_stats(phy);
+	mt7996_mac_update_ple_stats(dev);
 
 	data[ei++] = mib->tx_ampdu_cnt;
 	data[ei++] = mib->tx_stop_q_empty_cnt;
@@ -3133,8 +3134,8 @@ void mt7996_get_et_stats(struct ieee80211_hw *hw,
 	data[ei++] = mib->tx_su_acked_mpdu_cnt;
 
 	/* Tx amsdu info (pack-count histogram) */
-	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++)
-		data[ei++] = mib->tx_amsdu[i];
+	for (i = 0; i < ARRAY_SIZE(dev->tx_amsdu); i++)
+		data[ei++] = dev->tx_amsdu[i];
 
 	/* rx counters */
 	data[ei++] = mib->rx_fifo_full_cnt;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index b11143fb..538a39e8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -589,6 +589,9 @@ struct mt7996_dev {
 
 	spinlock_t reg_lock;
 
+	/* protected by dev->mt76.mutex */
+	u64 tx_amsdu[8];
+
 	u8 wtbl_size_group;
 	struct {
 		u8 type:4;
@@ -1022,6 +1025,7 @@ void mt7996_mac_reset_work(struct work_struct *work);
 void mt7996_mac_dump_work(struct work_struct *work);
 void mt7996_mac_sta_rc_work(struct work_struct *work);
 void mt7996_mac_update_stats(struct mt7996_phy *phy);
+void mt7996_mac_update_ple_stats(struct mt7996_dev *dev);
 void mt7996_mac_twt_teardown_flow(struct mt7996_dev *dev,
 				  struct mt7996_vif_link *link,
 				  struct mt7996_sta_link *msta_link,
-- 
2.43.0

