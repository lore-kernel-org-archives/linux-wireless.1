Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953799;
	b=WxJZC6HYP+2fPhG+LtDDc6fvDP+tjFEWRcIRm2sXJmvwM/7x0ErzlHTDqkiqi5aj7hvU
	 euYAWaoY59XpFRX9qTtK3RSdOYYsdF8eZZiLBazE8stCwbWa2rm+elwNZz0rFGs+hCQB2
	 BnEtE1OHp8KRZILxbnpzcP7L6ZHttvV5INt7HK7yBcgqxt774MjEE8uBwVNe0Wh6ERJe+
	 qk8BY0beLrzyn/LhNMeOP7I4GkH8QeN0GojCsss4R/Vi27hrq/p2fJ1fFd/1vYOoQtk86
	 0+SGiTS0e/r2cyVM9Pq6uCUP6niNAlyTtJwJrXYyBeRBUYsINpE7XdrAgP9n7oLqVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gP2gQeOEWaxoCh/aOR36DjBnwqsSV1hvbBV7wVxUwVQ=;
	b=lpXRikc1fNcDJ53okhWU94zN/eamXIKGEi4Ti9u2moetNaZmflpUCiFmGekqdCbo0FVx
	 izqW1v3fLg+i4I8hpFHoiPwlpZ32Dtpxuvf1QAlOSDFLy3ZmvX6ZHp0Vv/7jcLi+O8Obh
	 UiK3DFhlLhW+VDAaHiuvSTNtOo/EyrXC6lxI2RXbX2cb+GLyOplJtgMYI+YJY13wO0tti
	 Pm4Pj4tZ3q7RxpZzfIaxXQ7OpUMzWjGnbpXT9VSiqNb8C64gpv4y+M56qXJG8fWRHPAP1
	 gftaXuQ/SJlzWFkP4MN0kWOiUht732548Y8ATrjmGxCbeWhwJfQb8N9I+bkbACx9ddQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7931ZWs;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C3A606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41C3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7931ZWs
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so519820c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953798; x=1797558598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gP2gQeOEWaxoCh/aOR36DjBnwqsSV1hvbBV7wVxUwVQ=;
        b=z7931ZWsaz3U+M5gv8ss9uMeUE0fURw+Lnu4Bep6HxnR9K+8OCsc8mk0pDPLD/F7Ld
         RBxWR1uANyn0loyg4Bihaq6z2cycJpsbU+xXCX1oplyEQfiMv2gt2L4gmwmzSpll0gHE
         KGp3z6MTnm9lPtAlQ3uAhkHtUBaYtd/mDjhzc3WEDWwYlRRWz6K7I9GDoaGqONyN8HLu
         xEivNkU/jVNFKcGNj3iw0CphuNYgkfmMQapRvrv5dx8Wtz5XYMnPZYmFLm5ttSI08ZES
         qr/oUFcSRbRSxgQU16oirtxHCX/+bXducNxfYun5Maj38k2H6P0Vbe9yc/7dubpifMLZ
         Nzcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953798; x=1797558598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gP2gQeOEWaxoCh/aOR36DjBnwqsSV1hvbBV7wVxUwVQ=;
        b=bsQxTvFTKiAf9GbWGOJWhJR3GZByvqKLpKwZz5g9xkYuX4wbC6W6l6g2Vemr+3RUMJ
         fcPbPT1vCc6ey3SDWKxomXEufUnsACI50K8h86J94Bwx0DArgUH0VTPMC1e4fODSxdfr
         ibLtXEvQd9Ax1ankDcvDWMVBPngxAGNbyTjKSRe8Y3AjN0Oi5Abr0DeUTas+MTf+9X/C
         FBnl3FivGZ82FKTIk1O2iUojqtgHO9kN+6XG3RwKTM0p4it4nn14ov/VFR8oNtKQu3QP
         CcTwg4oIqQ5v6jJSWJqsNNAOULu6/DFRkL7C5tYEkzXpcDqnwqqPQsZASzqPE+cti7WX
         2jNw==
X-Forwarded-Encrypted: i=1; AL+hErE+hYszm0Xv1pjYZsJYSxNH45BzxMMfXl6jNAb47X96/aS0AdLoKAOd7LLRPAqDZ1aPc2jiQuOnfYmvSFWMPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmraHcWdnT1lF4Ev7/Ismf2qnS0i1s3oPfFxQXnAlzhU5Pi9MT
	H+IYUXvzrHyhb+9AZerWNUE1prVAQwzzeaLTTpcXLADnpPQXjq+GCm+G
X-Gm-Gg: AZFdTZfzzSzrlvCjEQ8rJ9AAJXLWrHzidTCeR3yee9atugLZd50uQAxIZwI83Nh4+ME
	sNGQzFUEruSmkOYliZvVi6nMA7Q2zGiiujG4R1e0BIl8pQskm/jsVAry5j269rRtmbY6aBH/Vss
	YLKr/ShdlcZIH3j5xA2aqCDC4yw2jRSgk0O7OwB6MtMPX0HUDm0ElzaXlSpE2F0OU8tcvfTstgf
	fmJVxXynnKCib4tf/XgJJsvXkuWIqrFuVQ1bCn0QlPNEca9BciaTxv/a71VJEAGSULcEXWBMB2u
	YEcOXCjE2Fto97Q+Okq1qRlWHs2MKXHjJ9qhIYyD1H4BvJif7KA6peanB8YAumqa0te7bx+fNRE
	hX/xybtkOpzdxsecxTI9SGc1Vy1eGrw5NR4FoBdpaMYRKtwXqNu33t8VVXjag1GHjn+B7vpmLmz
	ZzxIiyX6hL/j9RjttGc/RhLZ72exTTgxsk2grVuykw3gGPrY+q3S49wMbcgeCk4ZAd0zJrtr93o
	BmXLYsupLBWx1SRmFTAmdq9DjeUM0uotvK6aXqym4V7N6EFedPY+77BCUhn6+bxTWFWT/yZbFIJ
	KzjBWiEu+rwz+/pVJjE7PXPiH72ZF0S+F9lv
X-Received: by 2002:a05:7300:1894:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389e35db59dmr956889eec.13.1796953798247;
        Thu, 10 Dec 2026 17:49:58 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm808354eec.2.2026.12.10.17.49.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:58 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 2/2] wifi: mt76: mt7996: balance HIF2 device refs on probe/remove
Date: Thu, 10 Dec 2026 17:49:47 -0800
Message-ID: <20261211014947.2958579-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014947.2958579-1-yyh94306@gmail.com>
References: <20261211014947.2958579-1-yyh94306@gmail.com>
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

In mt7996_pci_probe(), errors between mt7996_pci_init_hif2() and IRQ
setup jump to free_wed_or_irq_vector or free_device, skipping the
put_device() under free_hif2 and leaking the secondary PCI device
reference. In mt7996_pci_remove(), dropping the HIF2 device reference
before mt7996_unregister_device() releases the reference while primary
teardown is still running, and dereferencing dev->hif2->dev outside
hif_lock relies on devm-managed secondary driver memory.

Record the referenced struct device pointer on dev->hif2_dev while
holding hif_lock in mt7996_pci_get_hif2(), release it under free_device
in probe so every error path after lookup drops the reference, and
release the saved hif2_dev pointer after mt7996_unregister_device() in
remove. The saved reference pins the secondary struct device through
primary teardown.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/mt7996.h |  1 +
 mt7996/pci.c    | 27 +++++++++++----------------
 2 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index b11143fb..2f52dbe8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -488,6 +488,7 @@ struct mt7996_dev {
 	struct mac_address radio_addrs[MT7996_MAX_RADIOS];
 
 	struct mt7996_hif *hif2;
+	struct device *hif2_dev;
 	struct mt7996_reg_desc reg;
 	u8 q_id[MT7996_MAX_QUEUE];
 	u32 q_int_mask[MT7996_MAX_QUEUE];
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
index 70343f5a..3c134f98 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
@@ -29,7 +29,8 @@ static const struct pci_device_id mt7996_hif_device_table[] = {
 	{ },
 };
 
-static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx)
+static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx,
+					      struct device **hif_dev)
 {
 	struct mt7996_hif *hif;
 	u32 val;
@@ -42,7 +43,7 @@ static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx)
 		if (val != idx)
 			continue;
 
-		get_device(hif->dev);
+		*hif_dev = get_device(hif->dev);
 		goto out;
 	}
 	hif = NULL;
@@ -53,15 +54,8 @@ out:
 	return hif;
 }
 
-static void mt7996_put_hif2(struct mt7996_hif *hif)
-{
-	if (!hif)
-		return;
-
-	put_device(hif->dev);
-}
-
-static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
+static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev,
+					       struct device **hif_dev)
 {
 	struct pci_dev *tmp_pdev;
 	u32 idx;
@@ -82,7 +76,7 @@ static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
 	writel(idx | MT_PCIE_RECOG_ID_SEM,
 	       pcim_iomap_table(pdev)[0] + MT_PCIE_RECOG_ID);
 
-	return mt7996_pci_get_hif2(idx);
+	return mt7996_pci_get_hif2(idx, hif_dev);
 }
 
 static int mt7996_pci_hif2_probe(struct pci_dev *pdev)
@@ -146,7 +140,7 @@ static int mt7996_pci_probe(struct pci_dev *pdev,
 
 	mdev = &dev->mt76;
 	mt7996_wfsys_reset(dev);
-	hif2 = mt7996_pci_init_hif2(pdev);
+	hif2 = mt7996_pci_init_hif2(pdev, &dev->hif2_dev);
 	dev->hif2 = hif2;
 
 	mt76_npu_init(mdev, pci_resource_start(pdev, 0),
@@ -218,8 +212,6 @@ free_hif2_wed_irq_vector:
 			pci_free_irq_vectors(hif2_dev);
 	}
 free_hif2:
-	if (dev->hif2)
-		put_device(dev->hif2->dev);
 	devm_free_irq(mdev->dev, irq, dev);
 free_wed_or_irq_vector:
 	if (mtk_wed_device_active(&dev->mt76.mmio.wed))
@@ -227,6 +219,7 @@ free_wed_or_irq_vector:
 	else
 		pci_free_irq_vectors(pdev);
 free_device:
+	put_device(dev->hif2_dev);
 	mt76_free_device(&dev->mt76);
 
 	return ret;
@@ -245,11 +238,13 @@ static void mt7996_pci_remove(struct pci_dev *pdev)
 {
 	struct mt76_dev *mdev;
 	struct mt7996_dev *dev;
+	struct device *hif2_dev;
 
 	mdev = pci_get_drvdata(pdev);
 	dev = container_of(mdev, struct mt7996_dev, mt76);
-	mt7996_put_hif2(dev->hif2);
+	hif2_dev = dev->hif2_dev;
 	mt7996_unregister_device(dev);
+	put_device(hif2_dev);
 }
 
 struct pci_driver mt7996_hif_driver = {
-- 
2.43.0

