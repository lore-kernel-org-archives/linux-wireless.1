Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680086;
	b=5NXQZtTr+Zoy4QomFeU8RglGIZCJtk/G6Akji7jrR/Ll+HZJpB1g/jDiZxSyaOcGgKsK
	 gwgjLDk81fXoviKimBsQow7dnG/vkpGofPOFcKcX1Mfuj3Wk7KSxmwMHA2L4prNDVE/XO
	 XQctDCioc4K2i6DmJiYZB5EBZmVueSaUncjG97AFt8aeE90VgfqO6XBuURESoPyfPfSOv
	 NSzblpFCjCaFazszp6CFkMOzyJzvNfusgJZsN54Lhk27+7novUQhHjbWAMcVi9s0hvGz6
	 +azLX1+L07dYASlY298//kh3Q7BDYwM7KcXlehkgT5eNzekOqRHL24VhM2BQ6uIAaWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tL9nQ1r6xsrYdhjfyy+35ddcS6YivgU5uM5BZVikIdg=;
	b=UFEUE8g67aVyT91YyZMw/WzjEDmyugcI577k2nPzgfPW/GxJLumCX3kx+nNq//RX5BJQ
	 OJAHnEyRib46x0P4bTZoMDGhlzGkDQ+31/pvHIKiPcv2mixicCS6u2p3e6NQnC6M3niZC
	 ypU2vCNHjAmKvp28SOzb4672D2q1mBuyt0T3F/oeZyluiLEeBFNHf6GaxQuVuyL6zvcdO
	 L0dprZVNExExt+svNAOkhSjzJRGqmdKPUnsHdsJWpFLRzTzXMhtPLSpMsa7yl1dUZHJ8x
	 J/FAhxbLb+H4Tfv6R5kzcw8UTg22LYl0yL18uvxRM03j2l6MkklI0AHVfnWCcoBcuIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+IXMqTN;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94879606A335
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94879606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+IXMqTN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so26129575e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680084; x=1797284884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tL9nQ1r6xsrYdhjfyy+35ddcS6YivgU5uM5BZVikIdg=;
        b=W+IXMqTNrvrvfhA8+u6wEGw56NdafiYkN9J+rmoQ3cUxVZgKCyx9la5vF5qD4r1U9J
         A8DPJbOJYdTGaDJPRhGJBZTmv+1hsTyKmABBqJPSViJIEA0R5jAVfQYtf2kprv7/7dCk
         xnyUGW9rdyWulyd9xy0oSsIrSuJ3aS6MRxAKGml1X332DasRnrdKhkhPQs0A0/B1plLy
         agI0fpvqZAWPz6j/4MZZ3WbFQ3+4ylmM0CHJ43TRy+GtXZ/j0fKEtIDrzS2fC4p4uJyF
         goJlwoEaSbyQiIUnzVscVdKKLBgcd+Lq+/aSkFqGaIPcxeDM9ee0K1cjMABi9//TLvQn
         /0ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680084; x=1797284884;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tL9nQ1r6xsrYdhjfyy+35ddcS6YivgU5uM5BZVikIdg=;
        b=lFo284yShGGubhdRePYTvXH18+TFW7qheoPLXqhjJ+EHurzb9bUGOSIaTU7v8XZtXY
         Of3oSgZDEqHxfIJUYVrb4aa4iKf3hxtOv/16TkK+MW1vzBc7Gx/eDsC5KFBPPXyirQl5
         0RRsd7KXvfsNxf+4XdI459k36W7dHCQgETJXJHsHuZ3LEDIXT5KJLFRGgXamy1NTnvIy
         yCTbRZEZz+u8PiIB8xfydlsDo+Wn+USxeaE1QvOsk1lDJwfmRtx5EjIg/5R2SEbRSLVe
         pQp+PCo1lApWqCgjDwaGtA7KDqewQ/QBiGWb5tF2UvJIvt1EUqFYcHxT0G52EH7DXjHS
         cEug==
X-Gm-Message-State: APuU4Z8a535W+DAOFTFN7C0ZyqN/D7yAr3rFJDQ4hhMl7c5xSSmcBJU5
	/E65eHGDRJUyLMNMuI1Tn1t9Vs7UrruI2HIozlWisq/SwHinq/S3CR5qBAXdcQ==
X-Gm-Gg: AZFdTZcfe8VC+ftiOQPd7SYtUc4Mqa4FCGMdAO4XKCuejKjMw8rFJWoSOnqkN6wIDVT
	xabY/jDkOFuzWt+bm34TFmE+MNlLJoOXanoC2ZWMNuRS2tDBC4e0w/gbLOj81UmIcrJFVl0xVRS
	4R+7Kkfe9GpOWNb2A4vgp9rIRyIcgryP/VVtfM8zaDkqGsRsAah88ZsgXMlOrzpE0U/aLhOBkkW
	bz6PQV44olNHbeuOCXF4z2BmDF1tvwwu4YE6pn+CZYdNH5ftVrCRNGN7rUq1B3KVkTacdhoRpk5
	HH2mVbsibSHSSh5NOStq0otogHkX+f9ZwVw0MG7wHg6V06mbVvgJ3TYOS2odI/Q9z8wBTqaBfyH
	NlFhHWk+UUAchFNRwX4cUg9DvjIEcnNk/z6Pxw3j2C8SsLGG3nI+SQePUwLZ1jYzrNlECCURbID
	ofer2CwmZmSmxl/1ehDO9g+guYimMhc0QyVINzCCwy3KxNX7DThnD4ZVWJgX2Zd+XgjgrNbmMFo
	/Z/DSjVk6fjwQUCyypSY3WbPyXmn8DUhhUgvA5U7atGx/U+w+y7PymeRWaNSGsFNPCyzwUaK7n+
	25OEM3V9uDjJQAcmeIe0a06amSy/T+Mbw/1v
X-Received: by 2002:a05:600c:1f91:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bbeb6ee0bamr256762745e9.3.1796680083978;
        Mon, 07 Dec 2026 13:48:03 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06b4de3asm18565145e9.0.2026.12.07.13.48.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:48:02 -0800 (PST)
Message-ID: <b5533abc-7288-4c98-817b-303c700f7779@gmail.com>
Date: Mon, 7 Dec 2026 23:48:01 +0200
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
Subject: [PATCH rtw-next v2 3/5] wifi: rtw88: pci: Introduce struct
 rtw_pci_gen
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com>
Content-Language: en-US
In-Reply-To: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Move a few functions into a new struct rtw_pci_gen in order to add
support for RTL8821AE and RTL8812AE. That is an older generation of
chips which handle the PCI communications differently.

In rtw_pci_init_rx_ring() initialise all members of rx_ring->r before
the loop because the other generation's reset_rx_desc function will
need the ring length.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
v2:
 - Add reset_trx_ring member to struct rtw_pci_gen
 - Make pci_info pointer const
 - Don't add empty line in __rtw_pci_flush_queues()
 - Add second paragraph to the commit message
 - Delete clkreq_set and aspm_set from struct rtw_pci_get. Add
   dbi_read8 and dbi_write8 instead and use the existing
   rtw_pci_aspm_set() and rtw_pci_clkreq_set() functions.
---
 drivers/net/wireless/realtek/rtw88/pci.c      | 132 ++++++++++++------
 drivers/net/wireless/realtek/rtw88/pci.h      |  36 +++++
 .../net/wireless/realtek/rtw88/rtw8723de.c    |   7 +-
 .../net/wireless/realtek/rtw88/rtw8814ae.c    |   7 +-
 .../net/wireless/realtek/rtw88/rtw8821ce.c    |   9 +-
 .../net/wireless/realtek/rtw88/rtw8822be.c    |   7 +-
 .../net/wireless/realtek/rtw88/rtw8822ce.c    |   9 +-
 7 files changed, 159 insertions(+), 48 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index 8da1b4f7964b..b081f379e9c0 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -254,6 +254,8 @@ static int rtw_pci_init_rx_ring(struct rtw_dev *rtwdev,
 				struct rtw_pci_rx_ring *rx_ring,
 				u8 desc_size, u32 len)
 {
+	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	struct pci_dev *pdev = to_pci_dev(rtwdev->dev);
 	struct sk_buff *skb = NULL;
 	dma_addr_t dma;
@@ -269,6 +271,11 @@ static int rtw_pci_init_rx_ring(struct rtw_dev *rtwdev,
 		return -ENOMEM;
 	}
 	rx_ring->r.head = head;
+	rx_ring->r.dma = dma;
+	rx_ring->r.len = len;
+	rx_ring->r.desc_size = desc_size;
+	rx_ring->r.wp = 0;
+	rx_ring->r.rp = 0;
 
 	for (i = 0; i < len; i++) {
 		skb = dev_alloc_skb(buf_sz);
@@ -280,7 +287,7 @@ static int rtw_pci_init_rx_ring(struct rtw_dev *rtwdev,
 
 		memset(skb->data, 0, buf_sz);
 		rx_ring->buf[i] = skb;
-		ret = rtw_pci_reset_rx_desc(rtwdev, skb, rx_ring, i, desc_size);
+		ret = pci_gen->reset_rx_desc(rtwdev, skb, rx_ring, i, desc_size);
 		if (ret) {
 			allocated = i;
 			dev_kfree_skb_any(skb);
@@ -288,12 +295,6 @@ static int rtw_pci_init_rx_ring(struct rtw_dev *rtwdev,
 		}
 	}
 
-	rx_ring->r.dma = dma;
-	rx_ring->r.len = len;
-	rx_ring->r.desc_size = desc_size;
-	rx_ring->r.wp = 0;
-	rx_ring->r.rp = 0;
-
 	return 0;
 
 err_out:
@@ -318,6 +319,7 @@ static int rtw_pci_init_rx_ring(struct rtw_dev *rtwdev,
 static int rtw_pci_init_trx_ring(struct rtw_dev *rtwdev)
 {
 	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	struct rtw_pci_tx_ring *tx_ring;
 	struct rtw_pci_rx_ring *rx_ring;
 	const struct rtw_chip_info *chip = rtwdev->chip;
@@ -331,7 +333,7 @@ static int rtw_pci_init_trx_ring(struct rtw_dev *rtwdev)
 	for (i = 0; i < RTK_MAX_TX_QUEUE_NUM; i++) {
 		tx_ring = &rtwpci->tx_rings[i];
 		len = max_num_of_tx_queue(i);
-		ret = rtw_pci_init_tx_ring(rtwdev, tx_ring, tx_desc_size, len);
+		ret = pci_gen->init_tx_ring(rtwdev, tx_ring, tx_desc_size, len);
 		if (ret)
 			goto out;
 	}
@@ -527,7 +529,7 @@ static void rtw_pci_dma_reset(struct rtw_dev *rtwdev, struct rtw_pci *rtwpci)
 	rtwpci->rx_tag = 0;
 }
 
-static int rtw_pci_setup(struct rtw_dev *rtwdev)
+static int rtw_pci_reset(struct rtw_dev *rtwdev)
 {
 	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
 
@@ -537,12 +539,21 @@ static int rtw_pci_setup(struct rtw_dev *rtwdev)
 	return 0;
 }
 
+static int rtw_pci_setup(struct rtw_dev *rtwdev)
+{
+	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
+
+	return pci_gen->reset(rtwdev);
+}
+
 static void rtw_pci_dma_release(struct rtw_dev *rtwdev, struct rtw_pci *rtwpci)
 {
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	struct rtw_pci_tx_ring *tx_ring;
 	enum rtw_tx_queue_type queue;
 
-	rtw_pci_reset_trx_ring(rtwdev);
+	pci_gen->reset_trx_ring(rtwdev);
 	for (queue = 0; queue < RTK_MAX_TX_QUEUE_NUM; queue++) {
 		tx_ring = &rtwpci->tx_rings[queue];
 		rtw_pci_free_tx_ring_skbs(rtwdev, tx_ring);
@@ -731,7 +742,7 @@ static u32 __pci_get_hw_tx_ring_rp(struct rtw_dev *rtwdev, u8 pci_q)
 	return FIELD_GET(TRX_BD_IDX_MASK, bd_idx);
 }
 
-static void __pci_flush_queue(struct rtw_dev *rtwdev, u8 pci_q, bool drop)
+static void rtw_pci_flush_queue(struct rtw_dev *rtwdev, u8 pci_q, bool drop)
 {
 	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
 	struct rtw_pci_tx_ring *ring = &rtwpci->tx_rings[pci_q];
@@ -759,6 +770,8 @@ static void __pci_flush_queue(struct rtw_dev *rtwdev, u8 pci_q, bool drop)
 static void __rtw_pci_flush_queues(struct rtw_dev *rtwdev, u32 pci_queues,
 				   bool drop)
 {
+	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	u8 q;
 
 	for (q = 0; q < RTK_MAX_TX_QUEUE_NUM; q++) {
@@ -768,7 +781,7 @@ static void __rtw_pci_flush_queues(struct rtw_dev *rtwdev, u32 pci_queues,
 			continue;
 
 		if (pci_queues & BIT(q))
-			__pci_flush_queue(rtwdev, q, drop);
+			pci_gen->flush_queue(rtwdev, q, drop);
 	}
 }
 
@@ -811,11 +824,12 @@ static void rtw_pci_tx_kick_off_queue(struct rtw_dev *rtwdev,
 static void rtw_pci_tx_kick_off(struct rtw_dev *rtwdev)
 {
 	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	enum rtw_tx_queue_type queue;
 
 	for (queue = 0; queue < RTK_MAX_TX_QUEUE_NUM; queue++)
 		if (test_and_clear_bit(queue, rtwpci->tx_queued))
-			rtw_pci_tx_kick_off_queue(rtwdev, queue);
+			pci_gen->tx_kick_off_queue(rtwdev, queue);
 }
 
 static int rtw_pci_tx_write_data(struct rtw_dev *rtwdev,
@@ -888,28 +902,32 @@ static int rtw_pci_tx_write_data(struct rtw_dev *rtwdev,
 	return 0;
 }
 
+static void rtw_pci_kick_beacon_queue(struct rtw_dev *rtwdev)
+{
+	rtw_write8_set(rtwdev, RTK_PCI_TXBD_BCN_WORK, BIT_PCI_BCNQ_FLAG);
+}
+
 static int rtw_pci_write_data_rsvd_page(struct rtw_dev *rtwdev, u8 *buf,
 					u32 size)
 {
-	struct sk_buff *skb;
+	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	struct rtw_tx_pkt_info pkt_info = {0};
-	u8 reg_bcn_work;
+	struct sk_buff *skb;
 	int ret;
 
 	skb = rtw_tx_write_data_rsvd_page_get(rtwdev, &pkt_info, buf, size);
 	if (!skb)
 		return -ENOMEM;
 
-	ret = rtw_pci_tx_write_data(rtwdev, &pkt_info, skb, RTW_TX_QUEUE_BCN);
+	ret = pci_gen->tx_write_data(rtwdev, &pkt_info, skb, RTW_TX_QUEUE_BCN);
 	if (ret) {
 		rtw_err(rtwdev, "failed to write rsvd page data\n");
 		return ret;
 	}
 
 	/* reserved pages go through beacon queue */
-	reg_bcn_work = rtw_read8(rtwdev, RTK_PCI_TXBD_BCN_WORK);
-	reg_bcn_work |= BIT_PCI_BCNQ_FLAG;
-	rtw_write8(rtwdev, RTK_PCI_TXBD_BCN_WORK, reg_bcn_work);
+	pci_gen->kick_beacon_queue(rtwdev);
 
 	return 0;
 }
@@ -942,10 +960,11 @@ static int rtw_pci_tx_write(struct rtw_dev *rtwdev,
 {
 	enum rtw_tx_queue_type queue = rtw_tx_queue_mapping(skb);
 	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	struct rtw_pci_tx_ring *ring;
 	int ret;
 
-	ret = rtw_pci_tx_write_data(rtwdev, pkt_info, skb, queue);
+	ret = pci_gen->tx_write_data(rtwdev, pkt_info, skb, queue);
 	if (ret)
 		return ret;
 
@@ -1196,6 +1215,7 @@ static irqreturn_t rtw_pci_interrupt_threadfn(int irq, void *dev)
 {
 	struct rtw_dev *rtwdev = dev;
 	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	u32 irq_status[4];
 	bool rx = false;
 
@@ -1203,19 +1223,19 @@ static irqreturn_t rtw_pci_interrupt_threadfn(int irq, void *dev)
 	rtw_pci_irq_recognized(rtwdev, rtwpci, irq_status);
 
 	if (irq_status[0] & IMR_MGNTDOK)
-		rtw_pci_tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_MGMT);
+		pci_gen->tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_MGMT);
 	if (irq_status[0] & IMR_HIGHDOK)
-		rtw_pci_tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_HI0);
+		pci_gen->tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_HI0);
 	if (irq_status[0] & IMR_BEDOK)
-		rtw_pci_tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_BE);
+		pci_gen->tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_BE);
 	if (irq_status[0] & IMR_BKDOK)
-		rtw_pci_tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_BK);
+		pci_gen->tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_BK);
 	if (irq_status[0] & IMR_VODOK)
-		rtw_pci_tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_VO);
+		pci_gen->tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_VO);
 	if (irq_status[0] & IMR_VIDOK)
-		rtw_pci_tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_VI);
+		pci_gen->tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_VI);
 	if (irq_status[3] & IMR_H2CDOK)
-		rtw_pci_tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_H2C);
+		pci_gen->tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_H2C);
 	if (irq_status[0] & IMR_ROK) {
 		rtw_pci_rx_isr(rtwdev);
 		rx = true;
@@ -1343,13 +1363,15 @@ static void rtw_mdio_write(struct rtw_dev *rtwdev, u8 addr, u16 data, bool g1)
 
 static void rtw_pci_clkreq_set(struct rtw_dev *rtwdev, bool enable)
 {
+	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	u8 value;
 	int ret;
 
 	if (rtw_pci_disable_aspm)
 		return;
 
-	ret = rtw_dbi_read8(rtwdev, RTK_PCIE_LINK_CFG, &value);
+	ret = pci_gen->dbi_read8(rtwdev, RTK_PCIE_LINK_CFG, &value);
 	if (ret) {
 		rtw_err(rtwdev, "failed to read CLKREQ_L1, ret=%d", ret);
 		return;
@@ -1360,15 +1382,17 @@ static void rtw_pci_clkreq_set(struct rtw_dev *rtwdev, bool enable)
 	else
 		value &= ~BIT_CLKREQ_SW_EN;
 
-	rtw_dbi_write8(rtwdev, RTK_PCIE_LINK_CFG, value);
+	pci_gen->dbi_write8(rtwdev, RTK_PCIE_LINK_CFG, value);
 }
 
 static void rtw_pci_clkreq_pad_low(struct rtw_dev *rtwdev, bool enable)
 {
+	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	u8 value;
 	int ret;
 
-	ret = rtw_dbi_read8(rtwdev, RTK_PCIE_LINK_CFG, &value);
+	ret = pci_gen->dbi_read8(rtwdev, RTK_PCIE_LINK_CFG, &value);
 	if (ret) {
 		rtw_err(rtwdev, "failed to read CLKREQ_L1, ret=%d", ret);
 		return;
@@ -1379,18 +1403,20 @@ static void rtw_pci_clkreq_pad_low(struct rtw_dev *rtwdev, bool enable)
 	else
 		value |= BIT_CLKREQ_N_PAD;
 
-	rtw_dbi_write8(rtwdev, RTK_PCIE_LINK_CFG, value);
+	pci_gen->dbi_write8(rtwdev, RTK_PCIE_LINK_CFG, value);
 }
 
 static void rtw_pci_aspm_set(struct rtw_dev *rtwdev, bool enable)
 {
+	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	u8 value;
 	int ret;
 
 	if (rtw_pci_disable_aspm)
 		return;
 
-	ret = rtw_dbi_read8(rtwdev, RTK_PCIE_LINK_CFG, &value);
+	ret = pci_gen->dbi_read8(rtwdev, RTK_PCIE_LINK_CFG, &value);
 	if (ret) {
 		rtw_err(rtwdev, "failed to read ASPM, ret=%d", ret);
 		return;
@@ -1401,7 +1427,7 @@ static void rtw_pci_aspm_set(struct rtw_dev *rtwdev, bool enable)
 	else
 		value &= ~BIT_L1_SW_EN;
 
-	rtw_dbi_write8(rtwdev, RTK_PCIE_LINK_CFG, value);
+	pci_gen->dbi_write8(rtwdev, RTK_PCIE_LINK_CFG, value);
 }
 
 static void rtw_pci_link_ps(struct rtw_dev *rtwdev, bool enter)
@@ -1428,8 +1454,9 @@ static void rtw_pci_link_ps(struct rtw_dev *rtwdev, bool enter)
 
 static void rtw_pci_link_cfg(struct rtw_dev *rtwdev)
 {
-	const struct rtw_chip_info *chip = rtwdev->chip;
 	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
+	const struct rtw_chip_info *chip = rtwdev->chip;
 	struct pci_dev *pdev = rtwpci->pdev;
 	u16 link_ctrl;
 	int ret;
@@ -1438,7 +1465,7 @@ static void rtw_pci_link_cfg(struct rtw_dev *rtwdev)
 	 * to add clock delay to cover the REFCLK timing gap.
 	 */
 	if (chip->id == RTW_CHIP_TYPE_8822C)
-		rtw_dbi_write8(rtwdev, RTK_PCIE_CLKDLY_CTRL, 0);
+		pci_gen->dbi_write8(rtwdev, RTK_PCIE_CLKDLY_CTRL, 0);
 
 	/* Though there is standard PCIE configuration space to set the
 	 * link control register, but by Realtek's design, driver should
@@ -1486,6 +1513,7 @@ static void rtw_pci_interface_cfg(struct rtw_dev *rtwdev)
 static void rtw_pci_phy_cfg(struct rtw_dev *rtwdev)
 {
 	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	const struct rtw_chip_info *chip = rtwdev->chip;
 	struct rtw_efuse *efuse = &rtwdev->efuse;
 	struct pci_dev *pdev = rtwpci->pdev;
@@ -1509,7 +1537,7 @@ static void rtw_pci_phy_cfg(struct rtw_dev *rtwdev)
 		if (para->ip_sel == RTW_IP_SEL_PHY)
 			rtw_mdio_write(rtwdev, offset, value, true);
 		else
-			rtw_dbi_write8(rtwdev, offset, value);
+			pci_gen->dbi_write8(rtwdev, offset, value);
 	}
 
 	for (i = 0; i < chip->intf_table->n_gen2_para; i++) {
@@ -1523,7 +1551,7 @@ static void rtw_pci_phy_cfg(struct rtw_dev *rtwdev)
 		if (para->ip_sel == RTW_IP_SEL_PHY)
 			rtw_mdio_write(rtwdev, offset, value, false);
 		else
-			rtw_dbi_write8(rtwdev, offset, value);
+			pci_gen->dbi_write8(rtwdev, offset, value);
 	}
 
 	rtw_pci_link_cfg(rtwdev);
@@ -1686,6 +1714,7 @@ static int rtw_pci_napi_poll(struct napi_struct *napi, int budget)
 	struct rtw_pci *rtwpci = container_of(napi, struct rtw_pci, napi);
 	struct rtw_dev *rtwdev = container_of((void *)rtwpci, struct rtw_dev,
 					      priv);
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	int work_done = 0;
 
 	if (rtwpci->rx_no_aspm)
@@ -1694,8 +1723,9 @@ static int rtw_pci_napi_poll(struct napi_struct *napi, int budget)
 	while (work_done < budget) {
 		u32 work_done_once;
 
-		work_done_once = rtw_pci_rx_napi(rtwdev, rtwpci, RTW_RX_QUEUE_MPDU,
-						 budget - work_done);
+		work_done_once = pci_gen->rx_napi(rtwdev, rtwpci,
+						  RTW_RX_QUEUE_MPDU,
+						  budget - work_done);
 		if (work_done_once == 0)
 			break;
 		work_done += work_done_once;
@@ -1711,7 +1741,7 @@ static int rtw_pci_napi_poll(struct napi_struct *napi, int budget)
 		 * not be processed immediately. Check whether dma ring is
 		 * empty and perform napi_schedule accordingly.
 		 */
-		if (rtw_pci_get_hw_rx_ring_nr(rtwdev, rtwpci))
+		if (pci_gen->get_hw_rx_ring_nr(rtwdev, rtwpci))
 			napi_schedule(napi);
 	}
 	if (rtwpci->rx_no_aspm)
@@ -1858,6 +1888,7 @@ static const struct dmi_system_id rtw_pci_quirks[] = {
 int rtw_pci_probe(struct pci_dev *pdev,
 		  const struct pci_device_id *id)
 {
+	const struct rtw_pci_info *pci_info = (const struct rtw_pci_info *)id->driver_data;
 	struct pci_dev *bridge = pci_upstream_bridge(pdev);
 	struct ieee80211_hw *hw;
 	struct rtw_dev *rtwdev;
@@ -1875,13 +1906,15 @@ int rtw_pci_probe(struct pci_dev *pdev,
 	rtwdev = hw->priv;
 	rtwdev->hw = hw;
 	rtwdev->dev = &pdev->dev;
-	rtwdev->chip = (struct rtw_chip_info *)id->driver_data;
+	rtwdev->chip = pci_info->chip_info;
 	rtwdev->hci.ops = &rtw_pci_ops;
 	rtwdev->hci.type = RTW_HCI_TYPE_PCIE;
 
 	rtwpci = (struct rtw_pci *)rtwdev->priv;
 	atomic_set(&rtwpci->link_usage, 1);
 
+	rtwpci->gen = pci_info->pci_gen;
+
 	dmi_check_system(rtw_pci_quirks);
 
 	ret = rtw_core_init(rtwdev);
@@ -1998,6 +2031,23 @@ void rtw_pci_shutdown(struct pci_dev *pdev)
 }
 EXPORT_SYMBOL(rtw_pci_shutdown);
 
+const struct rtw_pci_gen rtw_pci_gen_new = {
+	.init_tx_ring = rtw_pci_init_tx_ring,
+	.reset_rx_desc = rtw_pci_reset_rx_desc,
+	.reset_trx_ring = rtw_pci_reset_trx_ring,
+	.reset = rtw_pci_reset,
+	.flush_queue = rtw_pci_flush_queue,
+	.tx_kick_off_queue = rtw_pci_tx_kick_off_queue,
+	.tx_write_data = rtw_pci_tx_write_data,
+	.kick_beacon_queue = rtw_pci_kick_beacon_queue,
+	.tx_isr = rtw_pci_tx_isr,
+	.get_hw_rx_ring_nr = rtw_pci_get_hw_rx_ring_nr,
+	.rx_napi = rtw_pci_rx_napi,
+	.dbi_read8 = rtw_dbi_read8,
+	.dbi_write8 = rtw_dbi_write8,
+};
+EXPORT_SYMBOL(rtw_pci_gen_new);
+
 MODULE_AUTHOR("Realtek Corporation");
 MODULE_DESCRIPTION("Realtek PCI 802.11ac wireless driver");
 MODULE_LICENSE("Dual BSD/GPL");
diff --git a/drivers/net/wireless/realtek/rtw88/pci.h b/drivers/net/wireless/realtek/rtw88/pci.h
index 8ffdea11378f..f957e8ff9515 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.h
+++ b/drivers/net/wireless/realtek/rtw88/pci.h
@@ -203,8 +203,38 @@ struct rtw_pci_rx_ring {
 
 #define RX_TAG_MAX	8192
 
+struct rtw_pci;
+
+struct rtw_pci_gen {
+	int (*init_tx_ring)(struct rtw_dev *rtwdev,
+			    struct rtw_pci_tx_ring *tx_ring,
+			    u8 desc_size, u32 len);
+	int (*reset_rx_desc)(struct rtw_dev *rtwdev, struct sk_buff *skb,
+			     struct rtw_pci_rx_ring *rx_ring, u32 idx,
+			     u32 desc_sz);
+	void (*reset_trx_ring)(struct rtw_dev *rtwdev);
+	int (*reset)(struct rtw_dev *rtwdev);
+	void (*flush_queue)(struct rtw_dev *rtwdev, u8 pci_q, bool drop);
+	void (*tx_kick_off_queue)(struct rtw_dev *rtwdev,
+				  enum rtw_tx_queue_type queue);
+	int (*tx_write_data)(struct rtw_dev *rtwdev,
+			     struct rtw_tx_pkt_info *pkt_info,
+			     struct sk_buff *skb,
+			     enum rtw_tx_queue_type queue);
+	void (*kick_beacon_queue)(struct rtw_dev *rtwdev);
+	void (*tx_isr)(struct rtw_dev *rtwdev, struct rtw_pci *rtwpci,
+		       u8 hw_queue);
+	int (*get_hw_rx_ring_nr)(struct rtw_dev *rtwdev,
+				 struct rtw_pci *rtwpci);
+	u32 (*rx_napi)(struct rtw_dev *rtwdev, struct rtw_pci *rtwpci,
+		       u8 hw_queue, u32 limit);
+	int (*dbi_read8)(struct rtw_dev *rtwdev, u16 addr, u8 *value);
+	void (*dbi_write8)(struct rtw_dev *rtwdev, u16 addr, u8 data);
+};
+
 struct rtw_pci {
 	struct pci_dev *pdev;
+	const struct rtw_pci_gen *gen;
 
 	/* Used for PCI interrupt. */
 	spinlock_t hwirq_lock;
@@ -230,8 +260,14 @@ struct rtw_pci {
 	void __iomem *mmap;
 };
 
+struct rtw_pci_info {
+	const struct rtw_chip_info *chip_info;
+	const struct rtw_pci_gen *pci_gen;
+};
+
 extern const struct dev_pm_ops rtw_pm_ops;
 extern const struct pci_error_handlers rtw_pci_err_handler;
+extern const struct rtw_pci_gen rtw_pci_gen_new;
 
 int rtw_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id);
 void rtw_pci_remove(struct pci_dev *pdev);
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723de.c b/drivers/net/wireless/realtek/rtw88/rtw8723de.c
index c6d0c88e5d81..894b6639ac98 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8723de.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8723de.c
@@ -7,10 +7,15 @@
 #include "pci.h"
 #include "rtw8723d.h"
 
+static const struct rtw_pci_info rtw_8723de_pci_info = {
+	.chip_info = &rtw8723d_hw_spec,
+	.pci_gen = &rtw_pci_gen_new,
+};
+
 static const struct pci_device_id rtw_8723de_id_table[] = {
 	{
 		PCI_DEVICE(PCI_VENDOR_ID_REALTEK, 0xD723),
-		.driver_data = (kernel_ulong_t)&rtw8723d_hw_spec
+		.driver_data = (kernel_ulong_t)&rtw_8723de_pci_info
 	},
 	{}
 };
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8814ae.c b/drivers/net/wireless/realtek/rtw88/rtw8814ae.c
index c7436f1c8d40..bfcf4c073a39 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8814ae.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8814ae.c
@@ -7,10 +7,15 @@
 #include "pci.h"
 #include "rtw8814a.h"
 
+static const struct rtw_pci_info rtw_8814ae_pci_info = {
+	.chip_info = &rtw8814a_hw_spec,
+	.pci_gen = &rtw_pci_gen_new,
+};
+
 static const struct pci_device_id rtw_8814ae_id_table[] = {
 	{
 		PCI_DEVICE(PCI_VENDOR_ID_REALTEK, 0x8813),
-		.driver_data = (kernel_ulong_t)&rtw8814a_hw_spec
+		.driver_data = (kernel_ulong_t)&rtw_8814ae_pci_info
 	},
 	{}
 };
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821ce.c b/drivers/net/wireless/realtek/rtw88/rtw8821ce.c
index 52a19cb17daa..b696a83eeb33 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821ce.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821ce.c
@@ -7,14 +7,19 @@
 #include "pci.h"
 #include "rtw8821c.h"
 
+static const struct rtw_pci_info rtw_8821ce_pci_info = {
+	.chip_info = &rtw8821c_hw_spec,
+	.pci_gen = &rtw_pci_gen_new,
+};
+
 static const struct pci_device_id rtw_8821ce_id_table[] = {
 	{
 		PCI_DEVICE(PCI_VENDOR_ID_REALTEK, 0xB821),
-		.driver_data = (kernel_ulong_t)&rtw8821c_hw_spec
+		.driver_data = (kernel_ulong_t)&rtw_8821ce_pci_info
 	},
 	{
 		PCI_DEVICE(PCI_VENDOR_ID_REALTEK, 0xC821),
-		.driver_data = (kernel_ulong_t)&rtw8821c_hw_spec
+		.driver_data = (kernel_ulong_t)&rtw_8821ce_pci_info
 	},
 	{}
 };
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822be.c b/drivers/net/wireless/realtek/rtw88/rtw8822be.c
index dda597d73219..b6ff59820bc5 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822be.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822be.c
@@ -7,10 +7,15 @@
 #include "pci.h"
 #include "rtw8822b.h"
 
+static const struct rtw_pci_info rtw_8822be_pci_info = {
+	.chip_info = &rtw8822b_hw_spec,
+	.pci_gen = &rtw_pci_gen_new,
+};
+
 static const struct pci_device_id rtw_8822be_id_table[] = {
 	{
 		PCI_DEVICE(PCI_VENDOR_ID_REALTEK, 0xB822),
-		.driver_data = (kernel_ulong_t)&rtw8822b_hw_spec
+		.driver_data = (kernel_ulong_t)&rtw_8822be_pci_info
 	},
 	{}
 };
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822ce.c b/drivers/net/wireless/realtek/rtw88/rtw8822ce.c
index 7ae95415c224..96ec95582bc8 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822ce.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822ce.c
@@ -7,14 +7,19 @@
 #include "pci.h"
 #include "rtw8822c.h"
 
+static const struct rtw_pci_info rtw_8822ce_pci_info = {
+	.chip_info = &rtw8822c_hw_spec,
+	.pci_gen = &rtw_pci_gen_new,
+};
+
 static const struct pci_device_id rtw_8822ce_id_table[] = {
 	{
 		PCI_DEVICE(PCI_VENDOR_ID_REALTEK, 0xC822),
-		.driver_data = (kernel_ulong_t)&rtw8822c_hw_spec
+		.driver_data = (kernel_ulong_t)&rtw_8822ce_pci_info
 	},
 	{
 		PCI_DEVICE(PCI_VENDOR_ID_REALTEK, 0xC82F),
-		.driver_data = (kernel_ulong_t)&rtw8822c_hw_spec
+		.driver_data = (kernel_ulong_t)&rtw_8822ce_pci_info
 	},
 	{}
 };
-- 
2.56.1

