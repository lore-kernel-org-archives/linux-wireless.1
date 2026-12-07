Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628493;
	b=xigPVQk4Uqev78s1kbd45gZ94vfc4B2BpNuWi+t2yocFPyYi9Vt4y1XilxOD2yJ1dVy2
	 /zaRgY+pgZGRZAg/te1Dr71KUQZXhRx0XR/9xG8prHSGLq7oqUOJUpoKgiyxc5GS36Y1t
	 cGYE56lYt5Gxnk01OxeAaDH2ptqDzQT9HLZYisKMHWQ26fB3eBP6YGflnBSl3xC0sJuu8
	 LKcyeD2f0J4NBB5WsQaOfU46JXOzyYValnJTB9jhtiR/MVHzg26OraWtcQJCyiI+v3XUh
	 lsxfHtYkbMq2DgnD1eQ75o7SUpM11+3pK4aeOo0JlE4hNbOFX9iIIwT4CrLhMFNdEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dddj6CFiPLkTRQvz+rL5PPgWrjk7Z6G4Dd59cytJi+Q=;
	b=NjcW+UPVQQsTNOmN7+DKwdtqh2BYsV2W/GFXVWGuibMn/WztZ/2cxbM0JQ6sXPc80eti
	 R2IlTC51nYimAI34pO5aXZKBklqT5gkg+xUaWIxpmkg14fEKcNF2xDBS5yz7udIvvCoAu
	 Ppcf2Xa6xVpvLJ5vZOb890y5XGC/lRvGHrLBviP1tynZGoNtzv8jxutKOp3JdCVEkphZF
	 W2SPCgdZtuIK9S3PGoglrczOF9DsyWdKUV/18mEl6Pf5WIHXYE4x2t2HlZZNx/4Q+AW9c
	 TBnv81DW5gFZ3nIW5D4e+yxHe2NU356VTcmaBrTCy0Fto7p/HuwYUXmwHBhII3YZPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Yn3popoT;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB9860A260E
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 07:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB9860A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Yn3popoT
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3669502a12.2
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 23:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628491; x=1797233291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dddj6CFiPLkTRQvz+rL5PPgWrjk7Z6G4Dd59cytJi+Q=;
        b=Yn3popoTSgIWRSne7kZlk66kVp85mAPckKZr7UZtmOjYRT0Tb+Oyy3INIsmDand/4O
         9YxQO3/4JHphdF3/3SqcNQwgH3roMo5kzH5lwlPsg6zxrWfNQT3QAdXO7uWG/U9nCnZK
         3vm3qkZsgYuxAvwsUMUamiu5+zbFnIhBafdr1HYeJGVZJIoZIokx17IsuEF7QC6exC7J
         YSfX6hOfAv/B2mh+8BqHfeonUYpFd08YbJ2HASOngLif30B5SOSAt6ftGRx3bO8sJe56
         YaT95CETDp+fztNGxzwLZwo8P/TM5Pvr89KprHLI7214pTp4n46W3EbSlryUcSdUzi6V
         fg3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628491; x=1797233291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dddj6CFiPLkTRQvz+rL5PPgWrjk7Z6G4Dd59cytJi+Q=;
        b=k2gHqPBu6pyKTLkG6UD2Q5QOLPEeoeZleqlPMq1+WeLZHuMaVIYH2kABjuXkVPehHB
         AsY0txOsCIKKHiQgmURH4Lvsdm8txl3EcUYwF68gVzi23QnemNVFBtKAXDZwZLqGzMCx
         o7Wb7usLyj/svy0ivanMfgckPS2i6kYhlOulUB1TgPppK6AqlIliVFxNtOCa/BDKgLaF
         dwmh8xmrDI7n2NecTJPxfUTG6x0imroqv4OIHZrK5d4BUaqmmVe0evoZyB/O4nR048fI
         4hnYi/KG0FOZOknaJ13BmcKCCPSSifMPA1/vosY1Ilfdt72Ac9+J5G7cWnN24UXtEiMs
         4vow==
X-Forwarded-Encrypted: i=1; AL+hErFaYAb1SjCGqeVX4VmIxyW6upHp4/QOiUfXax7od4+5rxwLQxBNX6O8i9emgqiOf+/gC/DEFt+hMKZQpvAmsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCRrwGn1ELMAdiRxRibJTszbEm+iBL18+/glSgrMqbQZvCWrnT
	5jWO2ulka2mL9gMcVzJoPg5tUw8/u8AIKm29EUyWUnytUGa6nYhz4fM63KZYIbZBDg==
X-Gm-Gg: AZFdTZeFQOXgrWwwjMrhas564mHB6eX8GNvhcL8f1N61Rof6+9a561tlCFxUsVmOJ4f
	o3NJ8lgwGo3+Tl5wdqkPZ/RkpKENEMyV/2X3yu3gSFYcC4Tm5TBXsMiqDnL1siw8NCjLTPFDhJm
	WQdyR75H3Xx9qF+gkA15KoBAf4SN+EbGpeCUteDUGDSnIWv2749ouy6J/LOVhiByJk6NSfav6QB
	auDFk6uTyyyixNYOnr6MDa9E/Yi1D7GjUigmzRn7Fl7ysHO2RwAmmMZFTLY1QtgaI2ZBMojajBI
	PYYWB2aD1rM7e/jZBIlNBCTl76v1l4nCv4vOjFktl39n+k/dHetYj9Gzo6AXuv8MCEhYMgYIWnc
	/SyiFBgsFsV+9ppJxNRxJpNK7Azozhmh0LuzoBRbqcZClcLqVz9wKfISGGcGjgaVKYb5YCLV/34
	euPmqToQKmwWn0nuyKFZPOkXvM5GJn/kc3nrokVBfPSZGk7kcWzaBR+kJdxAn9gT2iVxVUfxyus
	GXym4iT6nYlwqzgqRStCYwheRnLxWjfr2gGalbK+6LXTfN9WxKtPSIweoFL/AvLBRuY9pIpg+TD
	p9Itk/A+dQawe4OWyEYzwCrHl+fuyI5FcFuJkeSe2Be/fqCofVCc+mgdq1q1FweszNVeq64QsFg
	kKeYMGZ7uqQ/vFH8gXNAtm1zd2kPpgLRpUOiWmb7yBsqOYfcEN2HBKstqvNhgOChg6HYYk83zYd
	5erl4sJ7XGbp+qLDuQIYei7uVRrG4WwBOcS5Nf4A2eao0Ku74QsPJqEN+EiJ0FAI37/AmyKtmE4
	3V3pq3OfJnxjmInQ8QKDxToh19mRU03acarvb8M/N/R31A80W+Sg/Z2Lyfhrxwb1w57mZ/JLDUq
	BH/aWPtw3mhmEJUZjjHMoPJSEqpj2iPfXy0CQoF1gNY=
X-Received: by 2002:a17:907:1c93:b0:c55:410f:73a8 with SMTP id a640c23a62f3a-c55410f77cfmr271025866b.13.1796628491001;
        Sun, 06 Dec 2026 23:28:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:10 -0800 (PST)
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
Subject: [PATCH ath-next v2 10/10] wifi: ath11k: give the refill buffers their ids a chunk at a time
Date: Mon,  7 Dec 2026 08:27:51 +0100
Message-ID: <20261207072751.1536114-11-julius@bairaktaris.de>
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

The refill takes the buffer table lock of the refill ring once per
buffer, and the cache line of the lock moves between the CPUs of the REO
rings, whose reaps take it for every frame: in a profile of bridged
uplink at 850 Mbit/s (IPQ8074, one run) the compare-and-swap of that
spin_lock() in ath11k_dp_rxbufs_replenish() takes 0.84 % of all samples.

Allocate the buffers of a chunk of up to 16 first, outside the lock, and
give them their ids under one hold of it. A buffer that gets no id or no
ring entry goes back and ends the refill with what is on the ring, as an
allocation failure does. The reaps still hold the lock for one table
entry at a time, so they wait at most for 16 id operations.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 142 +++++++++++++++---------
 1 file changed, 92 insertions(+), 50 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index b00c902819227..ffdd0bd43c403 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -442,12 +442,65 @@ static struct sk_buff *ath11k_dp_rx_pp_alloc_skb(struct dp_rxdma_ring *rx_ring)
 	return skb;
 }
 
+/*
+ * The refill takes buffer ids for this many buffers under one hold of the
+ * buffer table lock, which the reaps of every REO ring take too.
+ */
+#define ATH11K_DP_RX_REFILL_CHUNK	16
+
+/* A buffer for the refill of @rx_ring and the address the device writes it at */
+static struct sk_buff *ath11k_dp_rx_refill_alloc(struct ath11k_base *ab,
+						 struct dp_rxdma_ring *rx_ring,
+						 dma_addr_t *paddr)
+{
+	struct sk_buff *skb;
+
+	if (rx_ring->page_pool) {
+		skb = ath11k_dp_rx_pp_alloc_skb(rx_ring);
+		if (skb)
+			*paddr = ath11k_dp_rx_pp_dma_addr(skb);
+		return skb;
+	}
+
+	skb = dev_alloc_skb(DP_RX_BUFFER_SIZE + DP_RX_BUFFER_ALIGN_SIZE);
+	if (!skb)
+		return NULL;
+
+	if (!IS_ALIGNED((unsigned long)skb->data, DP_RX_BUFFER_ALIGN_SIZE))
+		skb_pull(skb, PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
+			      skb->data);
+
+	*paddr = dma_map_single(ab->dev, skb->data,
+				skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
+	if (dma_mapping_error(ab->dev, *paddr)) {
+		dev_kfree_skb_any(skb);
+		return NULL;
+	}
+
+	return skb;
+}
+
+/* Frees a buffer ath11k_dp_rx_refill_alloc() gave that is not on the ring */
+static void ath11k_dp_rx_refill_free(struct ath11k_base *ab,
+				     struct dp_rxdma_ring *rx_ring,
+				     struct sk_buff *skb, dma_addr_t paddr)
+{
+	if (!rx_ring->page_pool)
+		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
+				 DMA_FROM_DEVICE);
+	dev_kfree_skb_any(skb);
+}
+
 /* Returns number of Rx buffers replenished */
 int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 			       struct dp_rxdma_ring *rx_ring,
 			       int req_entries,
 			       enum hal_rx_buf_return_buf_manager mgr)
 {
+	struct sk_buff *skbs[ATH11K_DP_RX_REFILL_CHUNK];
+	dma_addr_t paddrs[ATH11K_DP_RX_REFILL_CHUNK];
+	int ids[ATH11K_DP_RX_REFILL_CHUNK];
+	int n, got, ided, i, j;
 	struct hal_srng *srng;
 	u32 *desc;
 	struct sk_buff *skb;
@@ -473,70 +526,59 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	num_remain = req_entries;
 
 	while (num_remain > 0) {
-		if (rx_ring->page_pool) {
-			skb = ath11k_dp_rx_pp_alloc_skb(rx_ring);
-			if (!skb)
-				break;
-
-			paddr = ath11k_dp_rx_pp_dma_addr(skb);
-		} else {
-			skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
-					    DP_RX_BUFFER_ALIGN_SIZE);
+		n = min(num_remain, ATH11K_DP_RX_REFILL_CHUNK);
+		for (got = 0; got < n; got++) {
+			skb = ath11k_dp_rx_refill_alloc(ab, rx_ring, &paddr);
 			if (!skb)
 				break;
-
-			if (!IS_ALIGNED((unsigned long)skb->data,
-					DP_RX_BUFFER_ALIGN_SIZE)) {
-				skb_pull(skb,
-					 PTR_ALIGN(skb->data,
-						   DP_RX_BUFFER_ALIGN_SIZE) -
-					 skb->data);
-			}
-
-			paddr = dma_map_single(ab->dev, skb->data,
-					       skb->len + skb_tailroom(skb),
-					       DMA_FROM_DEVICE);
-			if (dma_mapping_error(ab->dev, paddr))
-				goto fail_free_skb;
+			skbs[got] = skb;
+			paddrs[got] = paddr;
 		}
 
 		/* bottom halves are off with the ring lock */
 		spin_lock(&rx_ring->bufs_lock);
-		buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skb);
+		for (ided = 0; ided < got; ided++) {
+			buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skbs[ided]);
+			if (buf_id <= 0)
+				break;
+			ids[ided] = buf_id;
+		}
 		spin_unlock(&rx_ring->bufs_lock);
-		if (buf_id <= 0)
-			goto fail_dma_unmap;
-
-		desc = ath11k_hal_srng_src_get_next_entry(ab, srng);
-		if (!desc)
-			goto fail_idr_remove;
-
-		ATH11K_SKB_RXCB(skb)->paddr = paddr;
 
-		cookie = FIELD_PREP(DP_RXDMA_BUF_COOKIE_PDEV_ID, mac_id) |
-			 FIELD_PREP(DP_RXDMA_BUF_COOKIE_BUF_ID, buf_id);
+		for (i = 0; i < ided; i++) {
+			desc = ath11k_hal_srng_src_get_next_entry(ab, srng);
+			if (!desc)
+				break;
 
-		num_remain--;
+			ATH11K_SKB_RXCB(skbs[i])->paddr = paddrs[i];
 
-		ath11k_hal_rx_buf_addr_info_set(desc, paddr, cookie, mgr);
-	}
+			cookie = FIELD_PREP(DP_RXDMA_BUF_COOKIE_PDEV_ID, mac_id) |
+				 FIELD_PREP(DP_RXDMA_BUF_COOKIE_BUF_ID, ids[i]);
 
-	ath11k_hal_srng_access_end(ab, srng);
+			num_remain--;
 
-	spin_unlock_bh(&srng->lock);
+			ath11k_hal_rx_buf_addr_info_set(desc, paddrs[i], cookie,
+							mgr);
+		}
 
-	return req_entries - num_remain;
+		/*
+		 * A buffer that got no id or no ring entry goes back, and the
+		 * refill ends with what is on the ring.
+		 */
+		if (i < got) {
+			spin_lock(&rx_ring->bufs_lock);
+			for (j = i; j < ided; j++)
+				ath11k_dp_rx_buf_put_id(rx_ring, ids[j]);
+			spin_unlock(&rx_ring->bufs_lock);
+			for (j = i; j < got; j++)
+				ath11k_dp_rx_refill_free(ab, rx_ring, skbs[j],
+							 paddrs[j]);
+			break;
+		}
 
-fail_idr_remove:
-	spin_lock(&rx_ring->bufs_lock);
-	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
-	spin_unlock(&rx_ring->bufs_lock);
-fail_dma_unmap:
-	if (!rx_ring->page_pool)
-		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
-				 DMA_FROM_DEVICE);
-fail_free_skb:
-	dev_kfree_skb_any(skb);
+		if (got < n)
+			break;
+	}
 
 	ath11k_hal_srng_access_end(ab, srng);
 
-- 
2.53.0

