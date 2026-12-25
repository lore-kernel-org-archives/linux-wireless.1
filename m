Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167400;
	b=l2/Pk+aVNKwKC69sN7lpLQhiXyaYxlqV2IMbd7jlA1EUU+3NloEhFnOAUv2zs4paG9bF
	 1gfPnPQiJBeNaWkUXbK5x/xjcLzN3jTjxTQT7vR7zVVZp6OsvchjdALluL31DYzEzDBYG
	 rOTmvY/7t5JyHtNe6L0imfmS+2zrEYYv1hsDyuwZWGWgsgcEBVf6jJsiNOjIQxagxo88n
	 MjNCUqX5vKeb/EoFSVT5ejNF/BkqW8gXEiPhEtcYlcdRiJmMEAXQhHSdOH69eVNT/ZWly
	 og4Xcx0XkdZYw1YqAjsXzlsYf0Slu766dL9jLDjMSD/vBj9Df6WH+I66Cuc6FNXmLzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3bo7sA2VN08dMTC6iVjyAU/6n2nBtbJBlTkjaLlbIiU=;
	b=FYeAwQoZjuceJReyd5UKla1bL1eWOK+oGBtlA5vrV8zpqhYbpvaUT/bRay+Qhw3k8Kfn
	 CCJNm7/JlskFr72r62uLRfeRYmjRvmOjGZv7VSERZRxR3iI+U6vXC0QvzmHsP8/9HD4b+
	 96B/QKgbHiSCcU4tUhBsGq3xyzeHUSCfSzwSXKvyjZhhy4qndZzpyv6esVzm07UJy/wgh
	 VjUX42FOSVsRHEzqUGb0lv/7j0xYVne/48PZ7P0LKWbC/F9n4W3jjVdOMK+4IQffLq04k
	 //g9QRjCLAI8KJy36sv9W9uVXOf3aSsmJ0yViwfvdmEBeNC9q4q8cDxVe0W/s7UxdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKFpFHn7;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3431E606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 02:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3431E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKFpFHn7
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso1023353c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167399; x=1798772199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3bo7sA2VN08dMTC6iVjyAU/6n2nBtbJBlTkjaLlbIiU=;
        b=dKFpFHn7hW33PnvWel4BOwZYtbw1NnQ8tNY7aFBm/egAkcfi0jHAB1SmKYz3Tvoi3x
         mSPomfajrwQZ2weC6JMEGCyOHHH13gCJxFxTHxDEQ/YdpvRKi8PJABlu/aIN+P2ICNDD
         d69UDQTswXzStiBtcgLvdkfUG9XVdAMRtDFH5nh2SJjB4Hiy1CL9Vi/z7CSx1Z2ZntkD
         jgQdkPNUvGHma8/ZBfMr+G+mXfLPBx0pP7pCzeWmO8sozaPOmqmcDGVBy1CnDvNxLQfp
         KxE1SmkJ5i7qIap4aGWBkclAr1PWudfc9cGzOB3t4YsdQ+QExcgujoQxPU34SyDypccn
         qgKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167399; x=1798772199;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bo7sA2VN08dMTC6iVjyAU/6n2nBtbJBlTkjaLlbIiU=;
        b=X06GePulD9iG0CGBZl19ePdSw0DBNJEAARhDbf1LUsN73sisnINl/dcp9m1cTgX7kK
         d5IR1k4ICpzVGsi3U4GKkLBQTVOClYnTBpY2OMg0aUMU+SpJXpncet82wP0JXh+3MN0F
         p+YJlqrkGtYBT8YTedWRVgDViHATO3gK5wrhp1zeCtXddgpTHE0rfXx9Znr4PWAwJu88
         O8jlx4xpoL1lf1bP0X+0jV9/3ZRBMiMwVEW1CRuhMk1zrEjo5L05dSE/vuWxc6zQ9rgW
         MBFTWO/DIHAfu83OxELNI4pWQKUGf75UurTcokM/ASAO/zcReWQLxl8A+sqPGikO8iRH
         rMUQ==
X-Forwarded-Encrypted: i=1; AL+hErFfOlzoys3X/vVPj/XW+aeJ66IqLqzJZA81WwstfONDT//WPD9C/3Y35CgPRZOga6xDvZkoNiBFqrw5V2z9VQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4OOS97LVxPQDE+04T/W017tkDiGzCmwXHuEtTMixsX84r/JFG
	qvwqUGoJCOBG/ugDgk2agIA8i4p/wN09a3Oas79BQLVJAsB//B308mxp
X-Gm-Gg: AZFdTZcvLG3QvPNW7NVZ396sk8lPziRtd3rgDECGj3rd58xnttj4MXvkdc9F3vWD5/G
	oIxrtce6tk9PQDOgl+leNznpoDY8Pa//N+PI6HR8c4Y6WFKG80OOguj2B66UcBmVHJnXlGuJlGP
	q9rwl12ZMbMG9UXRWloECB1tecKH8bVivOuVQa3IrN//r8GrQjV/qDWdW+8WuP88qqCbsOXSrZG
	8hyYnZcj4d1bEnr+/OpIGjxl+WcZukVTrMdi/7SiqFgs8CXRJw16DL6zB/dl8emQpyznJyNsTFz
	7/J1T+0z93fLyUWUIVsjPwl/Ih9qwvVMDZnYBkEBPvtfTpCc9Pg89Fg+2Grs/Yy0JXvYK4tXZnf
	hI2ahG90JzAiqkZYIeB+js2SChmOkEwhL/yAfD/jf/UeKM57AEo4nOfssD7NTWQKXxLDMjGCPtn
	hyxvwmZLWv+LrNNiONtzNdb9Yp+9W9iRIc6mXUjNhLfXDGL9infC5k+pXUhoKI4tGalJRDZ6pZU
	lGCTcZowznxD4KVApTPlyh96l748sX3AXrHLYtvIUx/5XgY37Kd1H83/tI37YyGTqLSzku8JhfK
	w57ISKFXqhNohKHlwLMHZkZaGotzsfYiRHy0kNndBVGKFei6V2VYNg0=
X-Received: by 2002:a05:7023:a4d:20b0:1c4:2ae0:8f05 with SMTP id a92af1059eb24-1c9b6d54afamr8807636c88.14.1798167399141;
        Thu, 24 Dec 2026 18:56:39 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm54494671c88.1.2026.12.24.18.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:56:38 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH mt76] wifi: mt76: mt7996: validate RXD and MCU event header linearity and bounds
Date: Thu, 24 Dec 2026 18:56:33 -0800
Message-ID: <20261225025633.102587-1-yyh94306@gmail.com>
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

mt7996_rx_check() and mt7996_queue_rx_skb() dereference rxd[0] without
checking that at least 4 linear bytes are present. Immediately
downstream, mt7996_mac_fill_rx() reads rxd[0..4] and optional RXD
groups (Group 4, 1, 2, 3, and 5) before checking packet bounds or
ensuring those words are linear, and PKT_TYPE_RX_FW_MONITOR passes
skb->data with total skb->len to a linear memcpy() in
mt7996_debugfs_rx_fw_monitor(). Similarly, mt7996_mcu_rx_event() checks
only total skb->len against offsetofend(struct mt7996_mcu_rxd, ext_eid)
before casting skb->data, leaving fragmented MCU events unsafe for
downstream full-RXD pulls and record-array parsing while still needing
to accept 41-byte PATCH_SEM_CONTROL responses.

Check len < (int)sizeof(*rxd) in mt7996_rx_check(), pull 4 bytes before
dispatching in mt7996_queue_rx_skb(), pull the fixed 32-byte base RXD
and all enabled optional RXD groups up front in mt7996_mac_fill_rx(),
linearize PKT_TYPE_RX_FW_MONITOR skbs when relay logging is enabled,
and preserve the 41-byte minimum while linearizing MCU event skbs
before deriving rxd in mt7996_mcu_rx_event().

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt7996/mac.c   | 75 ++++++++++++-------
 .../net/wireless/mediatek/mt76/mt7996/mcu.c   |  7 +-
 2 files changed, 54 insertions(+), 28 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index bfe89ac..4a2ed01 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -430,18 +430,12 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 	struct mt76_phy *mphy = &dev->mt76.phy;
 	struct mt7996_phy *phy = &dev->phy;
 	struct ieee80211_supported_band *sband;
-	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *rxv = NULL;
-	u32 rxd0 = le32_to_cpu(rxd[0]);
-	u32 rxd1 = le32_to_cpu(rxd[1]);
-	u32 rxd2 = le32_to_cpu(rxd[2]);
-	u32 rxd3 = le32_to_cpu(rxd[3]);
-	u32 rxd4 = le32_to_cpu(rxd[4]);
+	__le32 *rxd, *rxv = NULL;
+	u32 rxd0, rxd1, rxd2, rxd3, rxd4, rxd_len;
 	u32 csum_mask = MT_RXD3_NORMAL_IP_SUM | MT_RXD3_NORMAL_UDP_TCP_SUM;
 	u32 csum_status = *(u32 *)skb->cb;
 	u32 mesh_mask = MT_RXD0_MESH | MT_RXD0_MHCP;
-	bool is_mesh = (rxd0 & mesh_mask) == mesh_mask;
-	bool unicast, insert_ccmp_hdr = false;
+	bool is_mesh, unicast, insert_ccmp_hdr = false;
 	u8 remove_pad, amsdu_info, band_idx;
 	u8 mode = 0, qos_ctl = 0;
 	bool hdr_trans;
@@ -452,6 +446,17 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 	u8 hw_aggr = false;
 	struct mt7996_sta *msta = NULL;
 
+	if (!pskb_may_pull(skb, 8 * sizeof(__le32)))
+		return -EINVAL;
+
+	rxd = (__le32 *)skb->data;
+	rxd0 = le32_to_cpu(rxd[0]);
+	rxd1 = le32_to_cpu(rxd[1]);
+	rxd2 = le32_to_cpu(rxd[2]);
+	rxd3 = le32_to_cpu(rxd[3]);
+	rxd4 = le32_to_cpu(rxd[4]);
+	is_mesh = (rxd0 & mesh_mask) == mesh_mask;
+
 	hw_aggr = status->aggr;
 	memset(status, 0, sizeof(*status));
 
@@ -532,7 +537,23 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 	if (rxd2 & MT_RXD2_NORMAL_MAX_LEN_ERROR)
 		return -EINVAL;
 
-	rxd += 8;
+	rxd_len = 8 * sizeof(__le32);
+	if (rxd1 & MT_RXD1_NORMAL_GROUP_4)
+		rxd_len += 4 * sizeof(__le32);
+	if (rxd1 & MT_RXD1_NORMAL_GROUP_1)
+		rxd_len += 4 * sizeof(__le32);
+	if (rxd1 & MT_RXD1_NORMAL_GROUP_2)
+		rxd_len += 4 * sizeof(__le32);
+	if (rxd1 & MT_RXD1_NORMAL_GROUP_3) {
+		rxd_len += 4 * sizeof(__le32);
+		if (rxd1 & MT_RXD1_NORMAL_GROUP_5)
+			rxd_len += 24 * sizeof(__le32);
+	}
+
+	if (rxd_len >= skb->len || !pskb_may_pull(skb, rxd_len))
+		return -EINVAL;
+
+	rxd = (__le32 *)skb->data + 8;
 	if (rxd1 & MT_RXD1_NORMAL_GROUP_4) {
 		u32 v0 = le32_to_cpu(rxd[0]);
 		u32 v2 = le32_to_cpu(rxd[2]);
@@ -542,8 +563,6 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		seq_ctrl = FIELD_GET(MT_RXD10_SEQ_CTRL, v2);
 
 		rxd += 4;
-		if ((u8 *)rxd - skb->data >= skb->len)
-			return -EINVAL;
 	}
 
 	if (rxd1 & MT_RXD1_NORMAL_GROUP_1) {
@@ -573,8 +592,6 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 			}
 		}
 		rxd += 4;
-		if ((u8 *)rxd - skb->data >= skb->len)
-			return -EINVAL;
 	}
 
 	if (rxd1 & MT_RXD1_NORMAL_GROUP_2) {
@@ -595,8 +612,6 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		}
 
 		rxd += 4;
-		if ((u8 *)rxd - skb->data >= skb->len)
-			return -EINVAL;
 	}
 
 	/* RXD Group 3 - P-RXV */
@@ -606,8 +621,6 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 
 		rxv = rxd;
 		rxd += 4;
-		if ((u8 *)rxd - skb->data >= skb->len)
-			return -EINVAL;
 
 		v3 = le32_to_cpu(rxv[3]);
 
@@ -618,11 +631,8 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		status->chain_signal[3] = to_rssi(MT_PRXV_RCPI3, v3);
 
 		/* RXD Group 5 - C-RXV */
-		if (rxd1 & MT_RXD1_NORMAL_GROUP_5) {
+		if (rxd1 & MT_RXD1_NORMAL_GROUP_5)
 			rxd += 24;
-			if ((u8 *)rxd - skb->data >= skb->len)
-				return -EINVAL;
-		}
 
 		ret = mt7996_mac_fill_rx_rate(dev, status, sband, rxv, &mode);
 		if (ret < 0)
@@ -1683,9 +1693,14 @@ bool mt7996_rx_check(struct mt76_dev *mdev, void *data, int len)
 {
 	struct mt7996_dev *dev = container_of(mdev, struct mt7996_dev, mt76);
 	__le32 *rxd = (__le32 *)data;
-	__le32 *end = (__le32 *)&rxd[len / 4];
+	__le32 *end;
 	enum rx_pkt_type type;
 
+	if (len < (int)sizeof(*rxd))
+		return false;
+
+	end = (__le32 *)&rxd[len / 4];
+
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
 	if (type != PKT_TYPE_NORMAL) {
 		u32 sw_type = le32_get_bits(rxd[0], MT_RXD0_SW_PKT_TYPE_MASK);
@@ -1715,10 +1730,17 @@ void mt7996_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 			 struct sk_buff *skb, u32 *info)
 {
 	struct mt7996_dev *dev = container_of(mdev, struct mt7996_dev, mt76);
-	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
+	__le32 *rxd;
+	__le32 *end;
 	enum rx_pkt_type type;
 
+	if (!pskb_may_pull(skb, sizeof(*rxd))) {
+		dev_kfree_skb(skb);
+		return;
+	}
+
+	rxd = (__le32 *)skb->data;
+	end = (__le32 *)&skb->data[skb_headlen(skb)];
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
 	if (type != PKT_TYPE_NORMAL) {
 		u32 sw_type = le32_get_bits(rxd[0], MT_RXD0_SW_PKT_TYPE_MASK);
@@ -1748,7 +1770,8 @@ void mt7996_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 		dev_kfree_skb(skb);
 		break;
 	case PKT_TYPE_RX_FW_MONITOR:
-		mt7996_debugfs_rx_fw_monitor(dev, skb->data, skb->len);
+		if (dev->relay_fwlog && !skb_linearize(skb))
+			mt7996_debugfs_rx_fw_monitor(dev, skb->data, skb->len);
 		dev_kfree_skb(skb);
 		break;
 	case PKT_TYPE_NORMAL:
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 79772fc..46defef 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -1071,13 +1071,16 @@ mt7996_mcu_uni_rx_unsolicited_event(struct mt7996_dev *dev, struct sk_buff *skb)
 
 void mt7996_mcu_rx_event(struct mt7996_dev *dev, struct sk_buff *skb)
 {
-	struct mt7996_mcu_rxd *rxd = (struct mt7996_mcu_rxd *)skb->data;
+	struct mt7996_mcu_rxd *rxd;
 
-	if (skb->len < offsetofend(struct mt7996_mcu_rxd, ext_eid)) {
+	if (skb->len < offsetofend(struct mt7996_mcu_rxd, ext_eid) ||
+	    skb_linearize(skb)) {
 		dev_kfree_skb(skb);
 		return;
 	}
 
+	rxd = (struct mt7996_mcu_rxd *)skb->data;
+
 	if (rxd->option & MCU_UNI_CMD_UNSOLICITED_EVENT) {
 		mt7996_mcu_uni_rx_unsolicited_event(dev, skb);
 		return;
-- 
2.43.0

