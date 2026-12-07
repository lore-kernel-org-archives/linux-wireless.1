Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628477;
	b=hhYYExRLHesSJEnl1hU/AckIFqyIdI5uONeZOU8pNiAgfDAPMp2TKqId4pKtdzn7O2+w
	 /GAPJuhG11cb73sLAxgttTRHS7XdfinVU/wX9c4OngPnHpkakfxhQNLzzgyDi1S7xvW2p
	 uxqvX8sWoYaiZrDWiQlpG0RywzAmlfrenOcBVhjcGAMWcJiAMlhQKmsXCm0fcO4wmCaOY
	 JTKFI1jtsYRv8U1srFRF3KITjM6JPAw0UR2wSRBgJWjBSszK/kVPZcQLapYTZE+B9WyC+
	 2P7SIhQw1s3qxsHVdJmtGPVk8ohyhCP++kmlMQLmUNYqAvXs1PDIh87ei2tCJxFI07A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n0j2W39ZdpvRfrca9Xpicl2XhUV1sv8QgGqv/fi2w1E=;
	b=iy65rES/uIqfjHtuEnbH3F/uQ+2BsMkg2QLfW2emJaaAlng+LX9CLofFvpV0igBj42h0
	 AG6ft747F3gFUdkvZsmDKcp3YKsc27su3V2YZjEc+BnoHeeBmd5cQpi3FCMu8y4pmd3UR
	 842vZ3SabDAKPCxe8sDLmIJInCypZmqPWNwxhI+WzAh09YROllYHajeTnAxmjnhIPlgox
	 QcbE4GGBFinfH0NiaQy3ztsEmA+8e22g2yE9onMqRhizSQQM1Guf1VrWD8aR4KJWT6JI4
	 UHE8iXJw/A2fDtOF3I8TkhKfZy0HYFRa5rOiDipAO5DVuLujZujruvW6i/xYZaIH2/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qjzL4KQ9;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608D0606A333
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 07:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 608D0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qjzL4KQ9
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5336a723adso233182066b.2
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 23:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628476; x=1797233276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0j2W39ZdpvRfrca9Xpicl2XhUV1sv8QgGqv/fi2w1E=;
        b=qjzL4KQ9lda//ylrrOMmB1qdCaSJEayWgi97YuNw77zh+xvWpRiF8NFs68mqCv0exc
         KfV09V4z4QE1XAh2SWggwHNF8WmwEmVvdcxvToBzNa3Iroqb4HoritE43lKQcf7FTcai
         NHv+AK9HrHa107CGo9FKP55QkhjON5QdB20BiaK38Y8fc9Yq+1em2x96a6UrpkAePOCK
         hUHYH76UgF2VxP5LrLR7gmpbVkhP95Cd9RsFp+D48hafTujN6ixQ1tYwzbWvDG0oV4ly
         yqlBLbkyGuElOOOcNY84EfjPcmk7LFylGGzRoItusRap+vfsVHJ1m9MIlHQAmB63daIY
         ugBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628476; x=1797233276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0j2W39ZdpvRfrca9Xpicl2XhUV1sv8QgGqv/fi2w1E=;
        b=NTPUEuVJfFcJPFICRDG3rI6yjYOdFrtdwqnLrWGnb4AsDkJVtlHAnoT4FidjeZtI3t
         txkHRtKwRSxo1xMFSnykt918MaiWD8O7xj6QK8W8qUfZM3kj7JGJuSUQB1+cKoICji4z
         Ub4gRG6eLIXQTLlTlpva7oMkEjGPw/VosCm/W4+pBL1nCiwDV461ZxQNI57z8F/eqX4V
         XedzO7l70M5ZJiWdX/rLfVDvZ41MTzzxx1lqNFEm16IgbTCu1sM3wq8RJTPk2oNnSS9s
         ZL3JELXlRhZoOQ6L95y+66BnokiF1VKs1u4oxbmuapwHATGLF/70HnEltOJZ/dbGZsuI
         skDg==
X-Forwarded-Encrypted: i=1; AL+hErEhOp2T2wYlAiy/mbBpxdtlg0HYvpPUnTFMV3E1MB0sqhwYML3E3TqlQLZMkkUZj71jQPv3CUwZbgSsZZ4UTw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8VBJz3uxQGswedEPMLO1eSA9bsi36V1bao7QddYs2FGmE9fd+C
	91hsIE7ymLNHg6uPG/cgpNDk9hwgSIvcPUCirTS5FVY8gs860YfMX4HyG1TCp2AhcQ==
X-Gm-Gg: AZFdTZdEG32AFl5+II9JRFHhlvgvSPOlLU9E021imWTIZoctK2N7PuTGNJ0zWqCheL5
	kGJRRMIbJHkKXmIQRKrLXw9xLRved4hkGiipQpPzCYiWic1pSr5fogFOdYXJGBtrxpR7jOk5f1K
	M/S+oJFAcBHYBte9j9tILPs93DdkOplnIeBqVzvwOWogahlDJFSbVV64iIYdCyQ/J5AOxUJb2Sw
	K2qwFX5gFrNooojLD4wo3vhc1GeRlSsRgTdKGwoz2oyWPeZYwwsAtT/TFb9DlqQUz4xpFE3tztY
	TEBy18ZzQH5tSBOXx372AXww0gp02/xGIoRpbHGKYE8EYEoYXenTO225W+/B5FhLk5nVSRcGJDy
	qxP6vm97jh8s+KRONBAHi/Wy+OKKx4cBz0MC+Ly3c1GWD1wJP6GL/nGwP4tmrluIjF3iEBu4Dyj
	ICKWJ2sMiThFftUD3LKEAUg2cyttAbsy0EXKoX9uzWAF5bNL6WDZT7sBf/9b+xp94izhOezZtwq
	n/euL71/QyTT/UWsjfN0WCn8hmpNisYi7csuMyhXseAL93Z2u+3C0tyNRq6qd6aplSgrUanwIBO
	XksH6kzYYso2C42Igf1B3nGakCpuwmIgXj2s8rR047uyzR5Jhjp2WZ56RMR8GFrucMJAasfZXdU
	zVaDV1+dx8Jy/tHzGSex2lf5Ep7sCijVdTalja2NxCPU1vU+HLvUzZY41S53Hr5nUrMNNGXF0/I
	5kVMC9IQVxNHx8knhdEJmjiBxs3B0j9vNxRdCBhSXJ75RqzxPfdN3EPVDnFGhmOkvjrRxCQIty/
	0yyJn2buLJtVK4AGh7T659UAYjI1fijZYrp4ruI5aRpqnbO126HgfsrzOjox7fjU6CcBgfzlMyn
	6/nmkSTGQwWyU2tYgsW1jQh6BAyDpFsHTDPhVkBW3Yo=
X-Received: by 2002:a17:907:858f:b0:c54:cfb7:892d with SMTP id a640c23a62f3a-c54cfb78bafmr324081266b.32.1796628475782;
        Sun, 06 Dec 2026 23:27:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:27:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 01/10] wifi: ath11k: use page_pool for the RX refill ring
Date: Mon,  7 Dec 2026 08:27:42 +0100
Message-ID: <20261207072751.1536114-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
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

The RX refill ring takes every buffer from dev_alloc_skb(), maps it with
dma_map_single() and unmaps it again when the frame is reaped, so each
received frame costs one allocation from the per-CPU page-frag cache and
one map and unmap. Buffers of the ring also share that cache with
unrelated allocations, so one long-lived skb pins a whole high-order
page.

Give the refill ring of each radio its own page_pool. The pool keeps the
DMA mapping of its pages, the reap paths sync the buffer for the CPU
instead of unmapping it, and a freed skb returns its page to the pool.
Each order-1 page carries three 128-byte aligned buffers, about the
memory the page-frag allocation took for the same three. The pool holds
as many pages as the ring has entries. The monitor rings keep
dev_alloc_skb().

A defragmented frame that is reinjected into the refill ring is synced
for the device when it comes from the pool, and mapped as before
otherwise.

Mark Ruvald Pedersen's RFC proposed private page-frag caches for these
rings.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Link: https://lore.kernel.org/linux-wireless/20260719215817.2468580-1-wabsie@gmail.com/
Link: https://lore.kernel.org/linux-wireless/20261008-ath12k-pp-v1-0-68f888cd7eec@oss.qualcomm.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased on the RX fixes v4, whose 10/14 adds ath11k_dp_rx_unmap_buf()
and maps a reinjected defragmented frame DMA_BIDIRECTIONAL; the page pool
branch now sits in that helper, and a reinjected frame not from the pool
keeps that direction.

 drivers/net/wireless/ath/ath11k/Kconfig |   1 +
 drivers/net/wireless/ath/ath11k/dp.h    |   4 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 163 ++++++++++++++++++------
 3 files changed, 131 insertions(+), 37 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/Kconfig b/drivers/net/wireless/ath/ath11k/Kconfig
index 99f625b82fe1d..5c949e8566492 100644
--- a/drivers/net/wireless/ath/ath11k/Kconfig
+++ b/drivers/net/wireless/ath/ath11k/Kconfig
@@ -3,6 +3,7 @@ config ATH11K
 	tristate "Qualcomm 802.11ax chipset support"
 	depends on MAC80211 && HAS_DMA
 	select QCOM_QMI_HELPERS
+	select PAGE_POOL
 	help
 	  This module adds support for Qualcomm Technologies 802.11ax family of
 	  chipsets.
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f0c6d..357185e45ae66 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -72,6 +72,7 @@ struct dp_srng {
 
 struct dp_rxdma_ring {
 	struct dp_srng refill_buf_ring;
+	struct page_pool *page_pool;
 	struct idr bufs_idr;
 	/* Protects bufs_idr */
 	spinlock_t idr_lock;
@@ -229,6 +230,9 @@ struct ath11k_pdev_dp {
 #define DP_RX_BUFFER_SIZE	2048
 #define	DP_RX_BUFFER_SIZE_LITE  1024
 #define DP_RX_BUFFER_ALIGN_SIZE	128
+#define DP_RX_PP_ORDER		1
+#define DP_RX_PP_FRAG_SIZE	ALIGN(SKB_HEAD_ALIGN(DP_RX_BUFFER_SIZE), \
+				      DP_RX_BUFFER_ALIGN_SIZE)
 
 #define DP_RXDMA_BUF_COOKIE_BUF_ID	GENMASK(17, 0)
 #define DP_RXDMA_BUF_COOKIE_PDEV_ID	GENMASK(20, 18)
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index cdc7754a65f95..2ee062188294f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -8,6 +8,7 @@
 #include <linux/ieee80211.h>
 #include <linux/kernel.h>
 #include <linux/skbuff.h>
+#include <net/page_pool/helpers.h>
 #include "core.h"
 #include "debug.h"
 #include "debugfs_htt_stats.h"
@@ -340,6 +341,43 @@ static int ath11k_dp_purge_mon_ring(struct ath11k_base *ab)
 	return -ETIMEDOUT;
 }
 
+static bool ath11k_dp_rx_buf_is_pp(struct sk_buff *skb)
+{
+	return skb->pp_recycle && skb->head_frag;
+}
+
+static dma_addr_t ath11k_dp_rx_pp_dma_addr(struct sk_buff *skb)
+{
+	struct page *page = virt_to_head_page(skb->data);
+
+	return page_pool_get_dma_addr(page) +
+	       (skb->data - (u8 *)page_address(page));
+}
+
+static struct sk_buff *ath11k_dp_rx_pp_alloc_skb(struct dp_rxdma_ring *rx_ring)
+{
+	struct sk_buff *skb;
+	unsigned int offset;
+	struct page *page;
+	void *va;
+
+	page = page_pool_dev_alloc_frag(rx_ring->page_pool, &offset,
+					DP_RX_PP_FRAG_SIZE);
+	if (!page)
+		return NULL;
+
+	va = page_address(page) + offset;
+	skb = build_skb(va, DP_RX_PP_FRAG_SIZE);
+	if (!skb) {
+		page_pool_put_full_page(rx_ring->page_pool, page, false);
+		return NULL;
+	}
+
+	skb_mark_for_recycle(skb);
+
+	return skb;
+}
+
 /* Returns number of Rx buffers replenished */
 int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 			       struct dp_rxdma_ring *rx_ring,
@@ -371,23 +409,32 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	num_remain = req_entries;
 
 	while (num_remain > 0) {
-		skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
-				    DP_RX_BUFFER_ALIGN_SIZE);
-		if (!skb)
-			break;
+		if (rx_ring->page_pool) {
+			skb = ath11k_dp_rx_pp_alloc_skb(rx_ring);
+			if (!skb)
+				break;
 
-		if (!IS_ALIGNED((unsigned long)skb->data,
-				DP_RX_BUFFER_ALIGN_SIZE)) {
-			skb_pull(skb,
-				 PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
-				 skb->data);
-		}
+			paddr = ath11k_dp_rx_pp_dma_addr(skb);
+		} else {
+			skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
+					    DP_RX_BUFFER_ALIGN_SIZE);
+			if (!skb)
+				break;
 
-		paddr = dma_map_single(ab->dev, skb->data,
-				       skb->len + skb_tailroom(skb),
-				       DMA_FROM_DEVICE);
-		if (dma_mapping_error(ab->dev, paddr))
-			goto fail_free_skb;
+			if (!IS_ALIGNED((unsigned long)skb->data,
+					DP_RX_BUFFER_ALIGN_SIZE)) {
+				skb_pull(skb,
+					 PTR_ALIGN(skb->data,
+						   DP_RX_BUFFER_ALIGN_SIZE) -
+					 skb->data);
+			}
+
+			paddr = dma_map_single(ab->dev, skb->data,
+					       skb->len + skb_tailroom(skb),
+					       DMA_FROM_DEVICE);
+			if (dma_mapping_error(ab->dev, paddr))
+				goto fail_free_skb;
+		}
 
 		spin_lock_bh(&rx_ring->idr_lock);
 		buf_id = idr_alloc(&rx_ring->bufs_idr, skb, 1,
@@ -421,8 +468,9 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	idr_remove(&rx_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_ring->idr_lock);
 fail_dma_unmap:
-	dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
-			 DMA_FROM_DEVICE);
+	if (!rx_ring->page_pool)
+		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
+				 DMA_FROM_DEVICE);
 fail_free_skb:
 	dev_kfree_skb_any(skb);
 
@@ -433,16 +481,24 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 }
 
-/* A defragmented MPDU is reinjected in the buffer of its first fragment,
- * which the host writes and the hardware reads, and is reaped like any
- * other RX buffer. Unmap it in the direction it was mapped.
+/*
+ * A page pool buffer stays mapped, the CPU only gets it back. Any other
+ * buffer is unmapped in the direction it was mapped: a defragmented MPDU is
+ * reinjected in the buffer of its first fragment, which the host writes and
+ * the hardware reads, and is reaped like any other RX buffer.
  */
 static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
 {
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(skb);
+	unsigned int len = skb->len + skb_tailroom(skb);
 
-	dma_unmap_single(ab->dev, rxcb->paddr, skb->len + skb_tailroom(skb),
-			 rxcb->is_frag ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE);
+	if (ath11k_dp_rx_buf_is_pp(skb))
+		dma_sync_single_for_cpu(ab->dev, rxcb->paddr, len,
+					DMA_BIDIRECTIONAL);
+	else
+		dma_unmap_single(ab->dev, rxcb->paddr, len,
+				 rxcb->is_frag ? DMA_BIDIRECTIONAL :
+						 DMA_FROM_DEVICE);
 }
 
 static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
@@ -464,6 +520,11 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 	idr_destroy(&rx_ring->bufs_idr);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
+	if (rx_ring->page_pool) {
+		page_pool_destroy(rx_ring->page_pool);
+		rx_ring->page_pool = NULL;
+	}
+
 	return 0;
 }
 
@@ -497,6 +558,25 @@ static int ath11k_dp_rxdma_ring_buf_setup(struct ath11k *ar,
 	num_entries = rx_ring->refill_buf_ring.size /
 		ath11k_hal_srng_get_entrysize(ar->ab, ringtype);
 
+	if (ringtype == HAL_RXDMA_BUF) {
+		struct page_pool_params pp_params = {
+			.order = DP_RX_PP_ORDER,
+			.flags = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV,
+			.pool_size = num_entries,
+			.nid = NUMA_NO_NODE,
+			.dev = ar->ab->dev,
+			.dma_dir = DMA_BIDIRECTIONAL,
+			.max_len = PAGE_SIZE << DP_RX_PP_ORDER,
+		};
+		struct page_pool *pp;
+
+		pp = page_pool_create(&pp_params);
+		if (IS_ERR(pp))
+			return PTR_ERR(pp);
+
+		rx_ring->page_pool = pp;
+	}
+
 	rx_ring->bufs_max = num_entries;
 	ath11k_dp_rxbufs_replenish(ar->ab, dp->mac_id, rx_ring, num_entries,
 				   ar->ab->hw_params.hal_params->rx_buf_rbm);
@@ -508,9 +588,11 @@ static int ath11k_dp_rxdma_pdev_buf_setup(struct ath11k *ar)
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct ath11k_base *ab = ar->ab;
 	struct dp_rxdma_ring *rx_ring = &dp->rx_refill_buf_ring;
-	int i;
+	int i, ret;
 
-	ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_BUF);
+	ret = ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_BUF);
+	if (ret)
+		return ret;
 
 	if (ar->ab->hw_params.rxdma1_enable) {
 		rx_ring = &dp->rxdma_mon_buf_ring;
@@ -3288,9 +3370,7 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 				idr_remove(&rx_ring->bufs_idr, buf_id);
 				spin_unlock_bh(&rx_ring->idr_lock);
 
-				dma_unmap_single(ab->dev, rxcb->paddr,
-						 skb->len + skb_tailroom(skb),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ab, skb);
 
 				dev_kfree_skb_any(skb);
 				pmon->buf_state = DP_MON_STATUS_REPLINISH;
@@ -3306,9 +3386,7 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 					pmon->buf_state = DP_MON_STATUS_MATCH;
 			}
 
-			dma_unmap_single(ab->dev, rxcb->paddr,
-					 skb->len + skb_tailroom(skb),
-					 DMA_FROM_DEVICE);
+			ath11k_dp_rx_unmap_buf(ab, skb);
 
 			__skb_queue_tail(skb_list, skb);
 		} else {
@@ -3598,11 +3676,20 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	/* change msdu len in hal rx desc */
 	ath11k_dp_rxdesc_set_msdu_len(ab, rx_desc, defrag_skb->len - hal_rx_desc_sz);
 
-	paddr = dma_map_single(ab->dev, defrag_skb->data,
-			       defrag_skb->len + skb_tailroom(defrag_skb),
-			       DMA_BIDIRECTIONAL);
-	if (dma_mapping_error(ab->dev, paddr))
-		return -ENOMEM;
+	if (ath11k_dp_rx_buf_is_pp(defrag_skb)) {
+		paddr = ath11k_dp_rx_pp_dma_addr(defrag_skb);
+		dma_sync_single_for_device(ab->dev, paddr,
+					   defrag_skb->len +
+					   skb_tailroom(defrag_skb),
+					   DMA_BIDIRECTIONAL);
+	} else {
+		paddr = dma_map_single(ab->dev, defrag_skb->data,
+				       defrag_skb->len +
+				       skb_tailroom(defrag_skb),
+				       DMA_BIDIRECTIONAL);
+		if (dma_mapping_error(ab->dev, paddr))
+			return -ENOMEM;
+	}
 
 	spin_lock_bh(&rx_refill_ring->idr_lock);
 	buf_id = idr_alloc(&rx_refill_ring->bufs_idr, defrag_skb, 0,
@@ -3665,8 +3752,10 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	idr_remove(&rx_refill_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_refill_ring->idr_lock);
 err_unmap_dma:
-	dma_unmap_single(ab->dev, paddr, defrag_skb->len + skb_tailroom(defrag_skb),
-			 DMA_BIDIRECTIONAL);
+	if (!ath11k_dp_rx_buf_is_pp(defrag_skb))
+		dma_unmap_single(ab->dev, paddr,
+				 defrag_skb->len + skb_tailroom(defrag_skb),
+				 DMA_BIDIRECTIONAL);
 	return ret;
 }
 
-- 
2.53.0

