Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680023;
	b=1wQaisHA/Cx16O6xcDwVRQEEtZvo9Ht8dMfgZ6DVaFLMs8EMPOJ040jubHrhT9k9PV36
	 ZEEpY8StcVwh7EY8yZraJVRPJjwNBCm76keCJAq130Cz7YPEC1XW00Bv1rjrZgd7R6mYe
	 0RS7meMDvx+zNb02OsndHgOBjQFng1BXK1nam3++LE7+vbTX952pESpoAmLwIHUgB6zC1
	 wf2FnlXhYE9KJAnpT4y4FIU8s1qbMEkddECTWSPBe8on9UmgTiNJ4xsH8CX4IrSU/cV5m
	 nSnS7UeJ3rieI9UFmaS6wXKb7Qvzg2KQBTlib49oqvw6DvrjRaFE9FdPWnI8YUo9OQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Zo1dHmHtBtsMHSI54F/+7Q2WBxbbD76ZM40iw+gosDY=;
	b=clIyhctkYzmpGjI+X6QsYW+OIgDFX7CCsCOJQMgvE+xScCSlTCtwuXs4885bIKxUUz0+
	 DPfPTkT2bn+jXktjYVAkwxINt1uaHXWF1Zb68Y11acJCEHFMQLo5ZazuJMAH+gOutvJBd
	 gBSxnFiJrewGF7wmqDysmQFXtCpfWS3YWW1+DrUFc7qcqVe0M8li5JkHdyoaoAxPfpd4Q
	 o8+5vCogSLrOsgiIJ6umc+VM1aydtfGpKQjdB6jo8Nz8G706KWJsYc0f4A/A2uN59Shg7
	 8pPjKCncnQXg8z49Kh04eqxTFyyC5y/lS16fdx7LyKmhlfb5/iZ6QqB60lWObDhJVNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8utlPRv;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC0A606A6AF
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC0A606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8utlPRv
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso37531575e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680020; x=1797284820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zo1dHmHtBtsMHSI54F/+7Q2WBxbbD76ZM40iw+gosDY=;
        b=w8utlPRvMXB2U0EdQAtXXN6byG7h/CO3G0UlCHCKZ26G3CCIe2+3G0iKHgXSU6JXsx
         eN7Wy97z3OxF1eqlL7XcjkkZCwLHYKQeFSGlRnJCImusTuUzLurgXVPmpeN0chuOp5Bf
         InitCWPwsZONDXAYvn2+dxfSf8DzKNQ7RPOULUgR8MWqb1bmLllHbhzmuoNuzqPbN9ZM
         lawQRTAPM01QGEVPypYrNA294XiSUWG0Ff7w3DC6mF/m7CWjKl0f3avLwEmGoAH1ZNLD
         kQDobzxsC6c+0VYF3Eqpz7J0JMSIg2dkh7J56grlYfMGLE6GbFfiFXJi+xZ2+LD8r0F2
         fTQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680020; x=1797284820;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zo1dHmHtBtsMHSI54F/+7Q2WBxbbD76ZM40iw+gosDY=;
        b=wAUm/20T4B8P9KsXhSIA7LP9xZg1qgsHJxTfSRvZxqoB3kXEPhhCjCBLh9FuZQgXoz
         yKtMJNWa6+/a/utiaK7Pezyk4M5IbkK/YRyCEPyNK/myOkzexVrnFVf1LSFjEmI/C3JH
         FPort6+XiYH1K6ASSfXbPaSawbGUbg+1UUDCrA/YXFdjZ4WPERFL4/HKUkrg7cuNBXow
         3O5zlSpt+Yd8luZT/AEeAfY+o3zSI4OdZKUOCJSKPW+n92/p0a389fL8/CRcr2iZWGi0
         s3mlvREoruCsZsTRgGh8pyYX+wwcpVilS6fvo/Km/p+5G2zFq+8ueel3LJ/9Mupajuyi
         wUmA==
X-Gm-Message-State: APuU4Z+yn9mqSfbuBqbr3vNhRrCzNumHCszcfQsvifuN1ZiLOwUE8SxX
	r8xqxl9Rv7xuYBwrxIgElHlO9DOsWVhtQ+TX2okvCNzAwl9A0nESga5ucsKa+g==
X-Gm-Gg: AZFdTZePZwRVfIwxdkKGe+IzXUShyRhkvoRlpHXKSrF7OEkJY5AFwB6oFWO0BewfhBk
	gVx2Eq9qbxnRB6dy88UH+VUnYauPSkpO0LZF45n/cisJv6KXGMyxtWr23grs9scHGIYjAvsG42y
	o/EQsigFZTwLwof8senWb5u2UxU9jHS14kodiaUPt1nvn3/17jksDSoydR6VoaluE68EQ0xL+c/
	8uk+PpZitgihhVk4M232Ve80CiMDybxVlSbW+i8sF/gZkWHsg9W1fJKrl7WUshUApqSZ4vIqIRc
	9dCQTMdU5+vYh5EikurmTVtYMp2tkl/s6plkgQ3zIPGQ2I+tkTSFbmgZOinM0Nbc7Cw47GPbEKR
	BhXOjPxy7Ld3m8E/fh7LNXEq/XT8rBVIY9qd3Ovj3ZcJULGl6+DLbLehayoNaF+m+ayF9h1DEz7
	sKv7kN4hwOVz0YksXRmKkRPxLxEqy23ESCaCBl8tdv6xyVU4uvpSuJwnHvA1nSuvNwgWH+dDXvL
	dpn+/KvB62hWiiDf1O80iHrpGGF9CpoB6n7sT/uM2DsmTTPmW7kqxP2FbmeJaRM88LjphX81gj4
	X7Ac0EktI3So36tbWBwgm+zo2NXOU+30voHgOg==
X-Received: by 2002:a05:600c:46d1:b0:4a1:e6a9:4086 with SMTP id 5b1f17b1804b1-4bc089de4f9mr759855e9.0.1796680020126;
        Mon, 07 Dec 2026 13:47:00 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm29159364f8f.57.2026.12.07.13.46.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:46:58 -0800 (PST)
Message-ID: <d0bd7d5c-7bec-4900-870c-d913cd2dbbe1@gmail.com>
Date: Mon, 7 Dec 2026 23:46:57 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH rtw-next v2 2/5] wifi: rtw88: Pass TX descriptor to
 rtw_tx_fill_tx_desc()
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com>
Content-Language: en-US
In-Reply-To: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The current code assumes the TX descriptor is in the same buffer as
the 802.11 frame, but that's not true for the RTL8821AE. It uses an
older design which keeps the TX descriptor in the TX ring.

In order to support the RTL8821AE (PCIe) give rtw_tx_fill_tx_desc() a
pointer to struct rtw_tx_desc instead of struct sk_buff.

Also pass the TX descriptor to rtw_tx_fill_txdesc_checksum() as
pointer to struct rtw_tx_desc instead of u8.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
v2:
 - No change.
---
 drivers/net/wireless/realtek/rtw88/fw.c       |  4 ++--
 drivers/net/wireless/realtek/rtw88/main.h     |  3 ++-
 drivers/net/wireless/realtek/rtw88/pci.c      |  4 ++--
 drivers/net/wireless/realtek/rtw88/rtw8723b.c |  2 +-
 drivers/net/wireless/realtek/rtw88/rtw8723x.c |  2 +-
 drivers/net/wireless/realtek/rtw88/rtw8723x.h |  4 ++--
 drivers/net/wireless/realtek/rtw88/rtw8812a.c |  2 +-
 drivers/net/wireless/realtek/rtw88/rtw8814a.c |  2 +-
 drivers/net/wireless/realtek/rtw88/rtw8821a.c |  2 +-
 drivers/net/wireless/realtek/rtw88/rtw8821c.c |  2 +-
 drivers/net/wireless/realtek/rtw88/rtw8822b.c |  2 +-
 drivers/net/wireless/realtek/rtw88/rtw8822c.c |  2 +-
 drivers/net/wireless/realtek/rtw88/sdio.c     |  4 ++--
 drivers/net/wireless/realtek/rtw88/tx.c       |  4 ++--
 drivers/net/wireless/realtek/rtw88/tx.h       | 10 +++++-----
 drivers/net/wireless/realtek/rtw88/usb.c      | 17 +++++++++--------
 16 files changed, 34 insertions(+), 32 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index f13c68e622e7..616ac15f46a2 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -1311,12 +1311,12 @@ static void rtw_fill_rsvd_page_desc(struct rtw_dev *rtwdev, struct sk_buff *skb,
 {
 	struct rtw_tx_pkt_info pkt_info = {0};
 	const struct rtw_chip_info *chip = rtwdev->chip;
-	u8 *pkt_desc;
+	struct rtw_tx_desc *pkt_desc;
 
 	rtw_tx_rsvd_page_pkt_info_update(rtwdev, &pkt_info, skb, type);
 	pkt_desc = skb_push(skb, chip->tx_pkt_desc_sz);
 	memset(pkt_desc, 0, chip->tx_pkt_desc_sz);
-	rtw_tx_fill_tx_desc(rtwdev, &pkt_info, skb);
+	rtw_tx_fill_tx_desc(rtwdev, &pkt_info, pkt_desc);
 }
 
 static inline u8 rtw_len_to_page(unsigned int len, u16 page_size)
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd76..bd97224a67e5 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -51,6 +51,7 @@ extern const struct ieee80211_ops rtw_ops;
 
 struct rtw_dev;
 struct rtw_debugfs;
+struct rtw_tx_desc;
 
 enum rtw_hci_type {
 	RTW_HCI_TYPE_PCIE,
@@ -915,7 +916,7 @@ struct rtw_chip_ops {
 	/* for USB/SDIO only */
 	void (*fill_txdesc_checksum)(struct rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
-				     u8 *txdesc);
+				     struct rtw_tx_desc *txdesc);
 
 	/* for coex */
 	void (*coex_set_init)(struct rtw_dev *rtwdev);
diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index f030cf0ab55f..8da1b4f7964b 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -832,7 +832,7 @@ static int rtw_pci_tx_write_data(struct rtw_dev *rtwdev,
 	u32 tx_buf_desc_sz = chip->tx_buf_desc_sz;
 	u32 size;
 	u32 psb_len;
-	u8 *pkt_desc;
+	struct rtw_tx_desc *pkt_desc;
 	struct rtw_pci_tx_buffer_desc *buf_desc;
 
 	ring = &rtwpci->tx_rings[queue];
@@ -847,7 +847,7 @@ static int rtw_pci_tx_write_data(struct rtw_dev *rtwdev,
 	pkt_desc = skb_push(skb, chip->tx_pkt_desc_sz);
 	memset(pkt_desc, 0, tx_pkt_desc_sz);
 	pkt_info->qsel = rtw_pci_get_tx_qsel(skb, queue);
-	rtw_tx_fill_tx_desc(rtwdev, pkt_info, skb);
+	rtw_tx_fill_tx_desc(rtwdev, pkt_info, pkt_desc);
 	dma = dma_map_single(&rtwpci->pdev->dev, skb->data, skb->len,
 			     DMA_TO_DEVICE);
 	if (dma_mapping_error(&rtwpci->pdev->dev, dma))
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723b.c b/drivers/net/wireless/realtek/rtw88/rtw8723b.c
index 19bb9fd7417b..3a34f2dd8a82 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8723b.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8723b.c
@@ -2336,7 +2336,7 @@ static void rtw8723b_cfg_ldo25(struct rtw_dev *rtwdev, bool enable)
 
 static void rtw8723b_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 					  struct rtw_tx_pkt_info *pkt_info,
-					  u8 *txdesc)
+					  struct rtw_tx_desc *txdesc)
 {
 	/* Unlike the shared 8723x helper, the checksum is not inverted here. */
 	fill_txdesc_checksum_common(txdesc, 16);
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723x.c b/drivers/net/wireless/realtek/rtw88/rtw8723x.c
index b305be1fcebd..5a7bf7959761 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8723x.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8723x.c
@@ -678,7 +678,7 @@ void __rtw8723x_pwrtrack_set_xtal(struct rtw_dev *rtwdev, u8 therm_path,
 static
 void __rtw8723x_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
-				     u8 *txdesc)
+				     struct rtw_tx_desc *txdesc)
 {
 	size_t words = 32 / 2; /* calculate the first 32 bytes (16 words) */
 	__le16 chksum = 0;
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723x.h b/drivers/net/wireless/realtek/rtw88/rtw8723x.h
index a8d42ea9a4f1..b7bd63bc1e09 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8723x.h
+++ b/drivers/net/wireless/realtek/rtw88/rtw8723x.h
@@ -154,7 +154,7 @@ struct rtw8723x_common {
 	void (*coex_cfg_init)(struct rtw_dev *rtwdev);
 	void (*fill_txdesc_checksum)(struct rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
-				     u8 *txdesc);
+				     struct rtw_tx_desc *txdesc);
 	void (*debug_txpwr_limit)(struct rtw_dev *rtwdev,
 				  struct rtw_txpwr_idx *table,
 				  int tx_path_count);
@@ -511,7 +511,7 @@ static inline void rtw8723x_coex_cfg_init(struct rtw_dev *rtwdev)
 static inline
 void rtw8723x_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 				   struct rtw_tx_pkt_info *pkt_info,
-				   u8 *txdesc)
+				   struct rtw_tx_desc *txdesc)
 {
 	rtw8723x_common.fill_txdesc_checksum(rtwdev, pkt_info, txdesc);
 }
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8812a.c b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
index 9f275d8d09ec..2ae60cfd99ad 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8812a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
@@ -894,7 +894,7 @@ static void rtw8812a_led_set(struct led_classdev *led,
 
 static void rtw8812a_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 					  struct rtw_tx_pkt_info *pkt_info,
-					  u8 *txdesc)
+					  struct rtw_tx_desc *txdesc)
 {
 	fill_txdesc_checksum_common(txdesc, 16);
 }
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8814a.c b/drivers/net/wireless/realtek/rtw88/rtw8814a.c
index 8e350580c263..f0ea2c34189a 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8814a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8814a.c
@@ -2094,7 +2094,7 @@ static void rtw8814a_cfo_track(struct rtw_dev *rtwdev)
 
 static void rtw8814a_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 					  struct rtw_tx_pkt_info *pkt_info,
-					  u8 *txdesc)
+					  struct rtw_tx_desc *txdesc)
 {
 	size_t words = 32 / 2; /* calculate the first 32 bytes (16 words) */
 
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821a.c b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
index a5720e83fa8c..16f3aaa97723 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
@@ -741,7 +741,7 @@ static void rtw8821a_led_set(struct led_classdev *led,
 
 static void rtw8821a_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 					  struct rtw_tx_pkt_info *pkt_info,
-					  u8 *txdesc)
+					  struct rtw_tx_desc *txdesc)
 {
 	fill_txdesc_checksum_common(txdesc, 16);
 }
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821c.c b/drivers/net/wireless/realtek/rtw88/rtw8821c.c
index 83ac6b732e80..e1e44adbf75e 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821c.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821c.c
@@ -1230,7 +1230,7 @@ static void rtw8821c_led_set(struct led_classdev *led,
 
 static void rtw8821c_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 					  struct rtw_tx_pkt_info *pkt_info,
-					  u8 *txdesc)
+					  struct rtw_tx_desc *txdesc)
 {
 	fill_txdesc_checksum_common(txdesc, 16);
 }
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822b.c b/drivers/net/wireless/realtek/rtw88/rtw8822b.c
index cb05891c1627..7c178ed63f45 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822b.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822b.c
@@ -1599,7 +1599,7 @@ static void rtw8822b_led_set(struct led_classdev *led,
 
 static void rtw8822b_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 					  struct rtw_tx_pkt_info *pkt_info,
-					  u8 *txdesc)
+					  struct rtw_tx_desc *txdesc)
 {
 	size_t words = 32 / 2; /* calculate the first 32 bytes (16 words) */
 
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822c.c b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
index a224a30bbea3..cd2b29c6ad39 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822c.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
@@ -4475,7 +4475,7 @@ static void rtw8822c_led_set(struct led_classdev *led,
 
 static void rtw8822c_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 					  struct rtw_tx_pkt_info *pkt_info,
-					  u8 *txdesc)
+					  struct rtw_tx_desc *txdesc)
 {
 	const struct rtw_chip_info *chip = rtwdev->chip;
 	size_t words;
diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index b1a04e8f2a1f..9d7ead61f0ae 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -1232,8 +1232,8 @@ static void rtw_sdio_tx_skb_prepare(struct rtw_dev *rtwdev,
 {
 	const struct rtw_chip_info *chip = rtwdev->chip;
 	unsigned long data_addr, aligned_addr;
+	struct rtw_tx_desc *pkt_desc;
 	size_t offset;
-	u8 *pkt_desc;
 
 	pkt_desc = skb_push(skb, chip->tx_pkt_desc_sz);
 
@@ -1259,7 +1259,7 @@ static void rtw_sdio_tx_skb_prepare(struct rtw_dev *rtwdev,
 
 	pkt_info->qsel = rtw_sdio_get_tx_qsel(rtwdev, skb, queue);
 
-	rtw_tx_fill_tx_desc(rtwdev, pkt_info, skb);
+	rtw_tx_fill_tx_desc(rtwdev, pkt_info, pkt_desc);
 	rtw_tx_fill_txdesc_checksum(rtwdev, pkt_info, pkt_desc);
 }
 
diff --git a/drivers/net/wireless/realtek/rtw88/tx.c b/drivers/net/wireless/realtek/rtw88/tx.c
index b2d800535d0e..b4170979c25d 100644
--- a/drivers/net/wireless/realtek/rtw88/tx.c
+++ b/drivers/net/wireless/realtek/rtw88/tx.c
@@ -35,9 +35,9 @@ void rtw_tx_stats(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 }
 
 void rtw_tx_fill_tx_desc(struct rtw_dev *rtwdev,
-			 struct rtw_tx_pkt_info *pkt_info, struct sk_buff *skb)
+			 struct rtw_tx_pkt_info *pkt_info,
+			 struct rtw_tx_desc *tx_desc)
 {
-	struct rtw_tx_desc *tx_desc = (struct rtw_tx_desc *)skb->data;
 	bool more_data = false;
 
 	if (pkt_info->qsel == TX_DESC_QSEL_HIGH)
diff --git a/drivers/net/wireless/realtek/rtw88/tx.h b/drivers/net/wireless/realtek/rtw88/tx.h
index f5f14d2610a7..2ed509c4f782 100644
--- a/drivers/net/wireless/realtek/rtw88/tx.h
+++ b/drivers/net/wireless/realtek/rtw88/tx.h
@@ -100,7 +100,8 @@ void rtw_tx_pkt_info_update(struct rtw_dev *rtwdev,
 			    struct ieee80211_sta *sta,
 			    struct sk_buff *skb);
 void rtw_tx_fill_tx_desc(struct rtw_dev *rtwdev,
-			 struct rtw_tx_pkt_info *pkt_info, struct sk_buff *skb);
+			 struct rtw_tx_pkt_info *pkt_info,
+			 struct rtw_tx_desc *tx_desc);
 void rtw_tx_report_purge(struct rtw_dev *rtwdev);
 void rtw_tx_report_enqueue(struct rtw_dev *rtwdev, struct sk_buff *skb, u8 sn);
 void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src);
@@ -122,11 +123,10 @@ enum rtw_tx_queue_type rtw_tx_queue_mapping(struct sk_buff *skb);
 bool rtw_tx_bmc_use_hiq(struct rtw_dev *rtwdev, struct sk_buff *skb);
 
 static inline
-void fill_txdesc_checksum_common(u8 *txdesc, size_t words)
+void fill_txdesc_checksum_common(struct rtw_tx_desc *tx_desc, size_t words)
 {
 	__le16 chksum = 0;
-	__le16 *data = (__le16 *)(txdesc);
-	struct rtw_tx_desc *tx_desc = (struct rtw_tx_desc *)txdesc;
+	__le16 *data = (__le16 *)(tx_desc);
 
 	le32p_replace_bits(&tx_desc->w7, 0, RTW_TX_DESC_W7_TXDESC_CHECKSUM);
 
@@ -139,7 +139,7 @@ void fill_txdesc_checksum_common(u8 *txdesc, size_t words)
 
 static inline void rtw_tx_fill_txdesc_checksum(struct rtw_dev *rtwdev,
 					       struct rtw_tx_pkt_info *pkt_info,
-					       u8 *txdesc)
+					       struct rtw_tx_desc *txdesc)
 {
 	const struct rtw_chip_info *chip = rtwdev->chip;
 
diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index 47d2f6805f77..87f01161ebbf 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -36,7 +36,7 @@ static void rtw_usb_fill_tx_checksum(struct rtw_usb *rtwusb,
 
 	le32p_replace_bits(&tx_desc->w7, agg_num, RTW_TX_DESC_W7_DMA_TXAGG_NUM);
 	pkt_info.pkt_offset = le32_get_bits(tx_desc->w1, RTW_TX_DESC_W1_PKT_OFFSET);
-	rtw_tx_fill_txdesc_checksum(rtwdev, &pkt_info, skb->data);
+	rtw_tx_fill_txdesc_checksum(rtwdev, &pkt_info, tx_desc);
 }
 
 static void rtw_usb_reg_sec(struct rtw_dev *rtwdev, u32 addr, __le32 *data)
@@ -562,6 +562,7 @@ static int rtw_usb_write_data(struct rtw_dev *rtwdev,
 			      u8 *buf, bool sync)
 {
 	const struct rtw_chip_info *chip = rtwdev->chip;
+	struct rtw_tx_desc *pkt_desc;
 	struct sk_buff *skb;
 	unsigned int size;
 	u8 qsel;
@@ -576,10 +577,10 @@ static int rtw_usb_write_data(struct rtw_dev *rtwdev,
 
 	skb_reserve(skb, chip->tx_pkt_desc_sz);
 	skb_put_data(skb, buf, size);
-	skb_push(skb, chip->tx_pkt_desc_sz);
-	memset(skb->data, 0, chip->tx_pkt_desc_sz);
-	rtw_tx_fill_tx_desc(rtwdev, pkt_info, skb);
-	rtw_tx_fill_txdesc_checksum(rtwdev, pkt_info, skb->data);
+	pkt_desc = skb_push(skb, chip->tx_pkt_desc_sz);
+	memset(pkt_desc, 0, chip->tx_pkt_desc_sz);
+	rtw_tx_fill_tx_desc(rtwdev, pkt_info, pkt_desc);
+	rtw_tx_fill_txdesc_checksum(rtwdev, pkt_info, pkt_desc);
 
 	if (sync)
 		ret = rtw_usb_write_port_sync(rtwdev, qsel, skb);
@@ -648,15 +649,15 @@ static int rtw_usb_tx_write(struct rtw_dev *rtwdev,
 	struct rtw_usb *rtwusb = rtw_get_usb_priv(rtwdev);
 	const struct rtw_chip_info *chip = rtwdev->chip;
 	struct rtw_usb_tx_data *tx_data;
-	u8 *pkt_desc;
+	struct rtw_tx_desc *pkt_desc;
 	int ep;
 
 	pkt_info->qsel = rtw_usb_tx_queue_mapping_to_qsel(rtwdev, skb);
 	pkt_desc = skb_push(skb, chip->tx_pkt_desc_sz);
 	memset(pkt_desc, 0, chip->tx_pkt_desc_sz);
 	ep = qsel_to_ep(rtwusb, pkt_info->qsel);
-	rtw_tx_fill_tx_desc(rtwdev, pkt_info, skb);
-	rtw_tx_fill_txdesc_checksum(rtwdev, pkt_info, skb->data);
+	rtw_tx_fill_tx_desc(rtwdev, pkt_info, pkt_desc);
+	rtw_tx_fill_txdesc_checksum(rtwdev, pkt_info, pkt_desc);
 	tx_data = rtw_usb_get_tx_data(skb);
 	tx_data->sn = pkt_info->sn;
 	tx_data->drv_frame = false;
-- 
2.56.1

