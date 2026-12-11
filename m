Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953778;
	b=PAWb+GFBz/Tz7b2OhVe0xPAIppJLtcX/NnQg01BI1+n7ReLctfehePDfleoFsOHGjSiS
	 TqEgYWZVNMP6RAi0mQa1nhtxX4ltwnolKM8EV7Pf5ZMGT+a4I2SmlGGyqZDybADWBtj4Q
	 3lHcgkTOOFs2aM4Jpd0Fq5NSJ/BMUzJQejh/1c0CZ7U0u1jHWVUc0F+aishw9n9eE/jJw
	 /RpqRDFlJpF/AbfUpDJacYFg16gL/sv+LO1p4FLtuBF3s4j8SSLYvQBq9DzdTQV4iKfrO
	 xmlk6GTJRxn2nPOSk9z4Ldedm/VPjOyKXxzevvRHBakKJArlpO7E99DjRtXR12TAYHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZFWQzUFaegbDC9DXH6IcOjJ7YLvFiXcoLixKl7bOnKU=;
	b=IbbgKCmWr+dZSgmKhunPSbZAURxUeV13sFYlF+/UtHlIFUP8ChlCzkebP548Dwto17UL
	 R4Q42iuNdlaHjC2m8Lp3x2B1IsfIZahxBvW9p92mfOPva0FP2UYs1gO/c50dLxqpPJr6b
	 DfIfz89cDpoZCCaSxqtcgtH2YCnXRlZL+sSY9RWiESfFrfatXQU8zQvR5yA5omqE+/LCl
	 elw6laPBfw1BCr4MiJWYHRzuBY+WyeOZn8KcezUiY5tmXw7uQk1FA/crZUmzvih6Bkh3N
	 5fLyswI0cgRcuP5QyJnnqTBNaF4FgkuvMqt7QyasKfOBpyUZvwECUGF0Fdujypph08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDuzMAI8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BB4606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDuzMAI8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so791109eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953777; x=1797558577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZFWQzUFaegbDC9DXH6IcOjJ7YLvFiXcoLixKl7bOnKU=;
        b=tDuzMAI8k42ILp4SCRE/dI0jr3kBVNtCQj/1L2uONTqQzTUOrDjuq/7TNiYLnthvx6
         mNoTJRYcjIuZKeMCF0fqj4k5UKyfU2tk/nqdBka9xfUY4l/Ilwm2th5APlp2pvhRAUbG
         AbmeVE1NAQPsPCK1aWVlbEhRUOXDuLiQLbi3g+4BsQrc1E9WaaDWcwWofKd+zSi8UsgN
         GEH93urCjaIQzsuICNnH4nV/C/IjWADTTWOhZhOIy4SzAZ/NnBTcfLv1NWArRGsOJIFi
         j3tuU0HJHoTNRvM+jThbljVCK3tl1K9qmcIe0BTQpIE5kJwqToofF69jwYXZlyI1raP0
         YaMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953777; x=1797558577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZFWQzUFaegbDC9DXH6IcOjJ7YLvFiXcoLixKl7bOnKU=;
        b=21TVZzQdn+tl9vD5lJFMktIlk+jbCf3x2DmrL4wW99ZzjcakK4cLbko2Vuu5BbYiGG
         RO4JWqgd1FDx7UnorN9JPaCfBdwouPflxdtAILXCjAhkIuXtVDK7egbx8Iwu+1ThAsuh
         1WUfzMlpWlPwEwy9iJ6OOGqcV6VBkIK4FY1oWquzB5Xnq0UKb3aPPmONniLt2R0gzd/E
         5LxPXUEGcsDvffZ3OE7uA9sDNVUSraepIMOtutoPWYIL+9sQyYwBwQck0OhiPTg9Mdla
         6T0WQjdYLx02sdkltP199qAjiMEVawaBrl5fTlkh9fKKbMzoqPJBuwuc1zIS8g1tLqfb
         pdyg==
X-Forwarded-Encrypted: i=1; AL+hErEMSoC/LZ0wJ5OwpmEY49HGNYzjO1SP6t/4JGuSRR5bVIc7uwncPeQW9jr33NkurWhjD8UGVI9gCCWp1R23uA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7u+OAUYOrTRNmgAiqkqTGt6ZWPDDuGoL6nv5yRbwQ7/FSkCTn
	+44NYMMF6WotuwRbm/4zgWck6XpcerY2SnJPBExQLIJX4R5O+Vo1KJuR
X-Gm-Gg: AZFdTZeoQjcFaAMicgqADL8MTTC2qAjC6HTY6DmpxT/ZUIEKnirR88LE+A1GdVrwg+i
	qmmqW2AATL/EMjJxhfJNwK3czjSSeB2xdNBt2muextId1qgx1E8YVNktkIqlb/dMefaVBihvaY1
	fuYU9t2hO9nof4jwGKvegN5GHUt360sWmOY11v3TOY62NpLsvS+2lUQlpCyuVM0O6jK0Rxd7/l0
	Qa3Y6OgMsMw/XC8uomk0g/6+cwGOvcjtHs381FPKW67Hp6IfoqF91WnvLIpx1BiCDy21wBaSKcG
	hoX1ZzIq8qhrbVpdj0xHDZsD/H/DO/yiIEP0uTxl1PmadC3Gz14FCen6CRgBWpXLkxOcw9fEaWV
	LKKZhxuVGfY1ER2WeyNqsziIoOMR5RpjyWoaeqCPTdtnAdL3vtUSPKnG808TAEdGngicFHnag9S
	iIAUbQpFzkfpl0s1nJUahvgIVvG37RnimxvohSARdvD93TQXDq6H25pzRDFuw4ABW2mKxajAIEp
	ZbuZXz/qc3xquAdJSQU37zN5MpGEn9FajEU5xfCcYx6IOWNEyNPU4NoewaNQHwOGPhVJrPSpD7c
	2YdOGKhAG8A/dRhOyBhfA40BpGz3NogQuP3QUoY71PZzSVbh39SD1CMblR4=
X-Received: by 2002:a05:7300:1894:b0:386:b826:3f9 with SMTP id 5a478bee46e88-389e35bba23mr986590eec.7.1796953777482;
        Thu, 10 Dec 2026 17:49:37 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm421822eec.24.2026.12.10.17.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:37 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: skip WED RRO queues in generic DMA RX cleanup
Date: Thu, 10 Dec 2026 17:49:32 -0800
Message-ID: <20261211014932.2958132-1-yyh94306@gmail.com>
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

From: Shayne Chen <shayne.chen@mediatek.com>

mt76_dma_rx_cleanup() previously skipped RRO data and MSDU-page queues
only when WED or NPU offload was active, falling through to
mt76_put_page_pool_buf() when neither offload was enabled. Even without
WED or NPU, RRO data buffers are tracked via rx_token (and freed by
mt76_free_pending_rxwi()), RRO MSDU-page buffers are registered via
rx_rro_add_msdu_page() (and freed by the MT7996 RRO teardown path), and
RRO IND / RXDMAD_C queues do not hold page-pool buffers. Freeing them
again in mt76_dma_rx_cleanup() causes double-free warnings on rmmod.

Skip all MT_QFLAG_WED_RRO queues unconditionally in
mt76_dma_rx_cleanup(), which also subsumes the separate WED/NPU RRO
guards.

Fixes: b1e58e137b61 ("wifi: mt76: mt7996: Introduce RRO MSDU callbacks")
Cc: stable@vger.kernel.org
Signed-off-by: Shayne Chen <shayne.chen@mediatek.com>
[Yanghan Ye: consolidate the now-redundant WED/NPU RRO continue guards]
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index f5203f3..14cec48 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -908,17 +908,10 @@ mt76_dma_rx_cleanup(struct mt76_dev *dev, struct mt76_queue *q)
 		if (!buf)
 			break;
 
-		if (mtk_wed_device_active(&dev->mmio.wed) &&
-		    mt76_queue_is_wed_rro(q))
+		if (mt76_queue_is_wed_rro(q))
 			continue;
 
-		if (mt76_npu_device_active(dev) &&
-		    mt76_queue_is_wed_rro(q))
-			continue;
-
-		if (!mt76_queue_is_wed_rro_rxdmad_c(q) &&
-		    !mt76_queue_is_wed_rro_ind(q))
-			mt76_put_page_pool_buf(buf, false);
+		mt76_put_page_pool_buf(buf, false);
 	} while (1);
 
 	spin_lock_bh(&q->lock);
-- 
2.43.0

