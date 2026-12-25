Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167426;
	b=Cx0QitrnnlMqhltc94SMKptQZC70NtB7B3QjgQhgqzn1gCkh6niP58VmM9cPIzJA/fPT
	 VTnWO7Wddrruh9Ddiby7s/dYqtGxvh2N9HZO2goXrDDlu78/4upFpqF+TNwf5TpsKcSY5
	 V+lg1oiAUNmoxpuLJ8TriW3YrCNT+Bx76SxXvhv+s4JBhUn0AEDxLVUoBLRfDuYToXkcz
	 i//2wen+IaWrF8HeJ2HOUzPUrBGaSj0VPti0vNh0id4RXvLR5AA1k12iD9J5WJkP3a1+H
	 oQq46EPCnYrnyx1Rg3t8c5kwtdRp0l4PMgcR4JT7uD2+0hVkiouHn6r4jC4iR6xaKpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o1k3MKCriPMtOwHGMbEYJ8K1gyyiq6F3IHNImM55Bng=;
	b=Sfb2sLRGwv6bI3ueYdvbHyEjhMu0SzDtg2RgO5j8DLSJzdo/5bWIz3D8Oi+HCCiaUbnQ
	 KJSBroeY0M8K63H/h4kYz3zao0ZJqqw19g7fJuuakusVvkutsLuXtTV1yC9ZoAPOMXris
	 epmRP0VK1kTeFz2f/RphCb1SW2aW+Ox2jpSWLGD5NbjPfGE4nA+WiD9floMIOxmkfxQxd
	 p4/JUhppBibldaS28DhumeH4e30pdrR8l91JzYhVpA4Xfen4YCEUFRh5RVqEm7+d0f0qW
	 ipHBcPDzT+rp1cdoSTb+lh+odMTiiBUJJ/aF1Jr8+NJwdTg5o9G38IfyjJv3SSr1xzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DG+Fb3To;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FF1606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 02:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DG+Fb3To
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so3363513eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167425; x=1798772225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o1k3MKCriPMtOwHGMbEYJ8K1gyyiq6F3IHNImM55Bng=;
        b=DG+Fb3ToB5rSfSdOuXCSZ3jemVZXOGjxBsAObkgok4vwCjyYwPKn/icS0xPDPXII5s
         /XS9yFoRTVvUs8jH6ifx1Gbu11xS/ApwdWna3H5r1MitS6eLFyt0ppw1hPtN0q3fWBZn
         DMzSszPXzjBlhWvNP85Fzx1wQgBUElTwSpi+fmW4yyC7qC4y0Wp8aapfrI3RIP0emyFd
         qROzMy7uVo8W93frWqF/+xK8IOWIoAR1soRASc+SLyopYaHphpA3ISP5hMm2zZnFMJ6J
         qhYp1n6m5IuzY3vAeJH2RJAeJl26u4yGeOIe1JrnGm9ll6I6lbPBx0ZtStguuO9pFkLq
         +17A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167425; x=1798772225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o1k3MKCriPMtOwHGMbEYJ8K1gyyiq6F3IHNImM55Bng=;
        b=nw1+JmajuGTYgDja2xN3yTEo9rtI8qeWacRAQd1vT19jSW1NQbq5Ckd6bFPwro35HJ
         ifF+iqhlBXy5qTdwy2U1IbGrozr3KP/7o+9nchL9SvUSmcc5LMBaQPIYDOpcBIZEOSfQ
         QfvuYNzYNvKKHvnr2eKkSfzWZuqqAaNvH798TgUbHEw4NGLzLlmw2hUYy5aOf4GAyo8k
         ElObL8rqXwMU4Ys0LnfL6QNNEdDiYroK+eSRxQOhfgMRq0L9AWWxZ8OlVhXZbhmi0Egd
         EUfisnlxPsCg/O1dMvAES3WIkhPuLTjVIZOvea+0uTP3CyS1+C1Oj8PkR3zuNJlsynsP
         zFoQ==
X-Forwarded-Encrypted: i=1; AL+hErG2ZGfxW8xDHaCVOq6bTxwdQJzETI7hf9kL/gYVqahrEZ/DuJ8oOqg72ozWHUL//J9mIVscX/BDOEl2cqOm5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvtjgZeIMBRIyLHRh9KhZg0+3rwjMHBYyUFIE6r0mj+WA26IaD
	6hMR57gd2rD0MTeupvli5j4ae138SG4KQNgyVREuCT6PJv0gurQKb8mc
X-Gm-Gg: AZFdTZdIeHy562b7mOmcG/Ysafuq9t4/C8FD4EeTuJ7oEbqsVLxjsnR/0j2jB0j8DiA
	5JyqYH3Aso9Mt+o7/b9JyYs1CwGX0q8fKGl9Qeb7yKRldn8cCUUnYwpG0nlhzPJEXwz3lBSIiN1
	Qjjjme878GqLFD7w7p4j9ri+Zd7X2Ei0HC/NVjH3jRT0o0LzfnXNE5Ieo5ihizktvvUMQcWNq+8
	CTMbQJG8M8/h5TsO+dR8NzCKOmSVjzbM4veB2uEmQDbvcnONt/wmmXsSKc2r7qQtrJgptTHW7bz
	3DkbsNfcSDbaVu/VFZwgX7Rp9TxZpmVuOlweHtdl3jTxk4jyKCzWdVXs6JfTWQSIWxiaXGFv11l
	zfJXskEz29IgtkEd1ubfgHyd4E/t1fNthlWRrqWN+nODM+j2ZyZN3PRLI7MPl9aW8H4yk46k5cA
	RDBcllCRxeBjFef/j6CqebYurxqoM+bs7ES+F4NQ+Whsg7q3LZHamVH7BGfZEOwp7vUCP7Bv3Hc
	qJD4aNismUP2EavYuaKzk6NqwJnr/TYYXTqxwZuGzxvewtim1t+b6AXYSUyO1llYea0h8E4IV0K
	g8/IBcKIBQ+8b8w1MEsJRSYsCIpA+wdyJMTq24ZEmNC2UmHaPVlKulQ=
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr15220354eec.14.1798167424798;
        Thu, 24 Dec 2026 18:57:04 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm56305272eec.18.2026.12.24.18.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:57:04 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH mt76] wifi: mt76: mt7996: keep host off NPU-owned RRO and TXFREE RX rings
Date: Thu, 24 Dec 2026 18:56:59 -0800
Message-ID: <20261225025659.102791-1-yyh94306@gmail.com>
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

When Airoha NPU offloading is active (without WED), NPU firmware owns
every HW-RRO RX ring programmed by mt7996_npu_rxd_init() (RRO_BAND0/2,
MSDU_PAGE_BAND0..2, RRO_IND on MT7996) or mt7992_npu_rxd_init()
(RRO_BAND0/1, RRO_RXDMAD_C on MT7992), as well as the MT_NPU_Q_TXFREE
ring (MT_RXQ_TXFREE_BAND0 on MT7996, MT_RXQ_MAIN_WA on MT7992) bound in
mt7996_npu_rx_event_init(). Currently the host still interferes with
those rings:

- mt7996_dma_rro_start() runs right after mt7996_npu_hw_init() and only
  skips enabling MT_INT_RRO_RX_DONE; it still calls mt76_queue_rx_init()
  on every RRO ring, registering unused host NAPIs, filling host
  page-pool buffers, and advancing cpu_idx on live NPU-owned rings.
- mt76_dma_init() and mt76_dma_rx_cleanup() do not skip MT_NPU_Q_TXFREE
  (and mt76_dma_rx_cleanup() does not skip NPU-owned RRO rings upfront).
- mt76_dma_rx_reset() writes MT_DMA_CTL_DMA_DONE across q->desc[] and
  runs mt76_dma_rx_cleanup() before its NPU early-return checks, and
  mt7996_dma_reset() overwrites NPU-owned RRO and TXFREE ring registers
  with host ring addresses/indices.
- mt7996_dma_init() tags MT_RXQ_TXFREE_BAND0 as MT_NPU_Q_TXFREE(0) for
  all non-MT7992 chips instead of restricting it to MT7996.
- mt7996_mac_restart() and mt7996_irq_tasklet() operate on RX NAPIs
  without checking dev->mt76.napi[i].dev, which would hang in
  napi_disable() or schedule an unregistered NAPI on NPU-owned rings.

Fix each of those host/NPU ring ownership gaps while preserving WED
precedence whenever WED is active. Because neither mt76_dma_init() nor
mt7996_dma_rro_start() ever queues host page-pool buffers into NPU-owned
RRO or MT_NPU_Q_TXFREE rings (q->queued stays 0 and q->rx_head stays
NULL), skipping mt76_dma_rx_cleanup() leaves no unreturned buffers
before page_pool_destroy().

Fixes: ae8ee98014ba ("wifi: mt76: mt7996: Move RRO dma start in a dedicated routine")
Fixes: 53afca4329af ("wifi: mt76: Enable NPU support for MT7996 devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c      | 22 ++++++++++++-------
 .../net/wireless/mediatek/mt76/mt7996/dma.c   | 13 ++++++++---
 .../net/wireless/mediatek/mt76/mt7996/mac.c   |  4 ++--
 .../net/wireless/mediatek/mt76/mt7996/mmio.c  |  2 +-
 4 files changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index 6685863..35bd5fe 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -903,6 +903,12 @@ mt76_dma_rx_cleanup(struct mt76_dev *dev, struct mt76_queue *q)
 	if (!q->ndesc)
 		return;
 
+	if (mt76_queue_is_npu_txfree(q) ||
+	    (mt76_npu_device_active(dev) &&
+	     !mtk_wed_device_active(&dev->mmio.wed) &&
+	     mt76_queue_is_wed_rro(q)))
+		return;
+
 	if (mt76_queue_is_npu(q)) {
 		mt76_npu_queue_cleanup(dev, q);
 		return;
@@ -939,6 +945,12 @@ mt76_dma_rx_reset(struct mt76_dev *dev, enum mt76_rxq_id qid)
 	if (!q->ndesc)
 		return;
 
+	if (mt76_queue_is_npu_txfree(q) ||
+	    (mt76_npu_device_active(dev) &&
+	     !mtk_wed_device_active(&dev->mmio.wed) &&
+	     mt76_queue_is_wed_rro(q)))
+		return;
+
 	if (!mt76_queue_is_wed_rro_ind(q) &&
 	    !mt76_queue_is_wed_rro_rxdmad_c(q) && !mt76_queue_is_npu(q)) {
 		int i;
@@ -959,13 +971,6 @@ mt76_dma_rx_reset(struct mt76_dev *dev, enum mt76_rxq_id qid)
 	    mt76_queue_is_wed_rro(q))
 		return;
 
-	if (mt76_npu_device_active(dev) &&
-	    mt76_queue_is_wed_rro(q))
-		return;
-
-	if (mt76_queue_is_npu_txfree(q))
-		return;
-
 	mt76_dma_sync_idx(dev, q);
 	if (mt76_queue_is_npu(q))
 		mt76_npu_fill_rx_queue(dev, q);
@@ -1167,7 +1172,8 @@ mt76_dma_init(struct mt76_dev *dev,
 	init_completion(&dev->mmio.wed_reset_complete);
 
 	mt76_for_each_q_rx(dev, i) {
-		if (mt76_queue_is_wed_rro(&dev->q_rx[i]))
+		if (mt76_queue_is_wed_rro(&dev->q_rx[i]) ||
+		    mt76_queue_is_npu_txfree(&dev->q_rx[i]))
 			continue;
 
 		mt76_dma_rx_queue_init(dev, i, poll);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/dma.c b/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
index 46d213c..c8da6b9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
@@ -635,6 +635,9 @@ void mt7996_dma_rro_start(struct mt7996_dev *dev)
 		return;
 	}
 
+	if (mt76_npu_device_active(&dev->mt76))
+		return;
+
 	if (is_mt7996(&dev->mt76)) {
 		mt76_queue_rx_init(dev, MT_RXQ_MSDU_PAGE_BAND1,
 				   mt76_dma_rx_poll);
@@ -658,8 +661,7 @@ void mt7996_dma_rro_start(struct mt7996_dev *dev)
 				   mt76_dma_rx_poll);
 	}
 
-	if (!mt76_npu_device_active(&dev->mt76))
-		mt7996_irq_enable(dev, MT_INT_RRO_RX_DONE);
+	mt7996_irq_enable(dev, MT_INT_RRO_RX_DONE);
 }
 
 int mt7996_dma_init(struct mt7996_dev *dev)
@@ -892,7 +894,8 @@ int mt7996_dma_init(struct mt7996_dev *dev)
 				/* tx free notify event from WA for band0 */
 				dev->mt76.q_rx[MT_RXQ_TXFREE_BAND0].flags = MT_WED_Q_TXFREE;
 				dev->mt76.q_rx[MT_RXQ_TXFREE_BAND0].wed = wed;
-			} else if (mt76_npu_device_active(&dev->mt76)) {
+			} else if (is_mt7996(&dev->mt76) &&
+				   mt76_npu_device_active(&dev->mt76)) {
 				dev->mt76.q_rx[MT_RXQ_TXFREE_BAND0].flags = MT_NPU_Q_TXFREE(0);
 			}
 
@@ -1057,6 +1060,10 @@ void mt7996_dma_reset(struct mt7996_dev *dev, bool force)
 					mt76_queue_reset(dev, q, false);
 				continue;
 			}
+		} else if (mt76_npu_device_active(&dev->mt76) &&
+			   (mt76_queue_is_wed_rro(q) ||
+			    mt76_queue_is_npu_txfree(q))) {
+			continue;
 		}
 		mt76_queue_reset(dev, q, true);
 	}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index bfe89ac..a68fd3f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -2391,7 +2391,7 @@ mt7996_mac_restart(struct mt7996_dev *dev)
 		    mt76_queue_is_wed_rro(&mdev->q_rx[i]))
 			continue;
 
-		if (mdev->q_rx[i].ndesc)
+		if (dev->mt76.napi[i].dev)
 			napi_disable(&dev->mt76.napi[i]);
 	}
 	napi_disable(&dev->mt76.tx_napi);
@@ -2407,7 +2407,7 @@ mt7996_mac_restart(struct mt7996_dev *dev)
 		    mt76_queue_is_wed_rro(&mdev->q_rx[i]))
 			continue;
 
-		if (mdev->q_rx[i].ndesc) {
+		if (dev->mt76.napi[i].dev) {
 			napi_enable(&dev->mt76.napi[i]);
 			local_bh_disable();
 			napi_schedule(&dev->mt76.napi[i]);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
index ff5687d..b21dcbf 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
@@ -790,7 +790,7 @@ static void mt7996_irq_tasklet(struct tasklet_struct *t)
 		napi_schedule(&dev->mt76.tx_napi);
 
 	for (i = 0; i < __MT_RXQ_MAX; i++) {
-		if ((intr & MT_INT_RX(i)))
+		if ((intr & MT_INT_RX(i)) && dev->mt76.napi[i].dev)
 			napi_schedule(&dev->mt76.napi[i]);
 	}
 
-- 
2.43.0

