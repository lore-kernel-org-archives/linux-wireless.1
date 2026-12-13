Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171268;
	b=SpEWpaO1Eo6sEXV8lSSVIofoVGV7gm9awavcRSLqyarHJ5lK+ryxsqozYjLEavBG/wgf
	 Yok6FTl9Le7C8o0kJhquCDb5fqnI22dlXXSWJx85MoKfeXzLiUDx8A6PQ4PlZgt0Cnpoi
	 BaRnz0TS7evrX3lbPbQcIcKkAQlPHCCqRmHB+cC2GvdwVu4OR1HoqASOx7GA+aRfsOJkZ
	 0xYm25Dxdspkhdo3gfT57wi3+ebVCYB7DdXnb13Cog0cgPM/e0uPd2m8uyJrwEUCteIpc
	 BpiT3HL9Seu0DEML92oeZTdFjfShmZrN7ArLwKNjv6Mu29zjcg0q4zdD0rx6ygkjV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bDgRKkrAArHTdskgLK1wPF8rvo7W9DW4BN2rf81C+04=;
	b=UH3y2c2dawPeC25aN3EsmZigwEWahmOXCi8CHyRa1jUkMLnkaY97yymMGxQUO3E2BFic
	 aRLXB0l3OssO+BYYMzzwnqmBY+ySHeOI/mGb4Pow5AkOB3dSl8k0smmOEON/nSOaPdph8
	 O+4kUqGchYQALmwVBwPgp/BXMVsE40hwwxoFFzLdy4IXfgJLoJwfRXYK2nU+IaJ7SEjOp
	 0wQu1n+y/e0dvV+KDUBonX7d8Dh5IJ8H+oRXt2NkAv7hhq8qWGxH9YIVZF7KNl2SMxhym
	 yypM/zzEqKFLbe5QMIHwtB7yF0O3Xxl02QF/xRKD2wmM+vQieFrcD4gCfWv56LGterg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgOUgtEI;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C30606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 14:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgOUgtEI
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so499269a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 06:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171267; x=1797776067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bDgRKkrAArHTdskgLK1wPF8rvo7W9DW4BN2rf81C+04=;
        b=XgOUgtEIz2NC7FX/9OVhxchFMdXsjlwFAZCVDxUURz+qfZsfHrwvzFFMxiJpLNf8xd
         CblTCDACb6WNSQNQNLMU48xbVFmtlwrLnQ9/gAM/uos95YSrHdsU8zbA+LLMyRIUu7Mt
         QWt0zdN6CUCIEISW4UpSmcSJJvGZEyIgLnm1OdV2cEXye4ld7SC3MbCGlHD50teJQq2s
         6xOXeuBknsZBrgflWnnxqvOyru3h0/DEeeq2rXRi+TeIrtvPcdF620U/sBhRTMEefPmL
         863/+LS0nUY4fFGAwXJBhC3w07GiCfGl04SrOqO5mjNugZREwQqbCFm7zogVMpz5kPmn
         biPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171267; x=1797776067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bDgRKkrAArHTdskgLK1wPF8rvo7W9DW4BN2rf81C+04=;
        b=JVP84OFp5r8Nh93KNT3j4i/rVBqQTpuJ93NRt9IOx/Q7JVY3Tp9j8KhGvp/86W0mXj
         53hGGdWRc9r3jTstpXJWAzMiVdvZDPELdPWKZi1sFpp29QHRnC7T0ObW8UpgVBgmEG62
         VV2gbw1KNBL3uefh0rYUch5RqQcNrcrViTxWWRnYvn+q+Z08lMI1vSYQ6d/XklsXizgC
         GcBnJGn+AGGrRxohrJsmy/CfGD40FF7mE3pqL2VgXL/7qUEyr90sGg9oLIKwcf2R5b8d
         eqfNt9uYH9kOrE6A66yBcxdtSBIU2pIVqzonQWLo1c2ak5kczpaeOrTav7bA56+MdK77
         JCig==
X-Gm-Message-State: APuU4Z8lMZslB2XdPngygi/y9jaWfWH6nH7K3yNSt3XEgw6aZmIKZZpB
	oK387+VFn7Cj9zdVn9DLgVYDaJNJC4xFwGaYKcV6YXKHhlJTl4DV8wlw
X-Gm-Gg: AZFdTZeS9Q+YqJ+TTAMWU5PPcw/mS1VyXwhOCnKe4ap/o749DZBrXGZ0ONmbPEZDPl9
	/RJD9QoG9Fw4U6ME6S5+u+NlO9FSoUwk07KXy0x6A03H9S9xAWB7ACGWvbHvWFl9t6qy7xUmYrW
	dRXfYw77MbTHUh3iU3jooVUqSiHVVkxQNN/3+RBp+jXEyINhwVSenUoDzvSxLOfXZBe80k/6LtH
	frU4f7vTcwK26H+64pti3n0egVfwY+EW0QGaNUv5tFIJRQw9NBvpshzCkizm+5a2Fd+WBB0426Q
	k9qVP3zUgxXFuf7/Y6kKwgqAmvko2VoIieImsoeDE3bENrHaC8KCfxpD7grH8y31Sn0VF89zay/
	FUQ+5nV3Xpj/wW8LHKbORdBoVj7/dsuOoO4mltw4bCrGzwsv1SDtcMax79s8cdlq6WaIuji4fr+
	77ga5y34apJ7XcnDa8zhNR8+pdRP85ETXURlYYoTTRemQT1d29O/gnxaHRefjh4d56ig80KStdK
	0JM5H1pywawz7wOEoAI3CORFmIICc5gLYv2pTIfN7+nPqaozEzHOQmNSxqvlBl6zhT6NG+NrjmF
	ib9sBwi/abkvPew6S0jOYX9UubPX2bb0WDTuerdGMM+SM8TlUWT4wgLHD9pjfiq5WKQwFYask4m
	+q6rzxqvfXjVhSIYSGSum5c+i6CQ=
X-Received: by 2002:a05:6a20:c904:b0:3f9:b55e:10bb with SMTP id adf61e73a8af0-422f4d8e322mr3067005637.87.1797171267336;
        Sun, 13 Dec 2026 06:14:27 -0800 (PST)
Received: from CHARIZARD.lan ([152.59.79.53])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1ca733ed8sm158314a12.15.2026.12.13.06.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:14:27 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: [PATCH] wifi: ath11k: use private page frag caches for RXDMA rings
Date: Sun, 13 Dec 2026 14:14:10 +0000
Message-ID: <20261213141410.5376-1-sahilbakshi2001@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Mark Ruvald Pedersen <wabsie@gmail.com>

ath11k allocates RXDMA skb heads with dev_alloc_skb(), which draws from a
shared per-CPU page_frag cache.  Two ownership captures found bounded ring
and IDR occupancy while page-frag backing grew, and found current or
historical cross-origin fragments on 86-87% of the final tracker-visible
physical pages.  This lifetime mixing can retain sparsely occupied
high-order pages even though logical buffer ownership remains bounded.

Give each RXDMA ring its own page_frag cache and allocate both regular RX
and monitor-status skb heads from it.  New fragments allocated through
distinct dp_rxdma_ring instances can no longer share backing pages
with one another or with CE allocations.  A monitor-destination path
that intentionally reuses the data ring also reuses that ring's cache.
This does not address lifetime stranding within one ring, so the live
memory benefit must be measured separately.

The existing alignment code calls skb_pull() on an empty skb, so a
positive alignment delta is rejected and the data pointer does not move.
Use skb_reserve() while the skb is still empty; the existing extra 128
allocation bytes retain at least DP_RX_BUFFER_SIZE bytes of DMA tailroom.

The refill paths already serialize each cache with the corresponding
SRNG lock.  HIF IRQ and NAPI processing are already quiesced in
ath11k_core_reconfigure_on_crash() before teardown (see commit
e56c9d429ba0 ("wifi: ath11k: fix unbalanced IRQ enable/disable during
suspend/resume")).  Drain the cache only after all ring-owned skbs have
been unmapped and freed and the IDR is destroyed.

Tested-on: IPQ8074 hw2.0 WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1
Signed-off-by: Mark Ruvald Pedersen <wabsie@gmail.com>
Signed-off-by: Sahil Bakshi <sahilbakshi2001@gmail.com>
---
Forwarding Mark Ruvald Pedersen's patch from OpenWrt PR #24254, rebased
onto ath/for-next (the core.c ath11k_hif_irq_disable() hunk was dropped
since commit e56c9d429ba0 is already in tree, and <linux/gfp.h> is
ordered alphabetically after <linux/fips.h>).

Tested on OpenWrt (backports-7.2, Linux 6.18.67) on a 512 MiB dual-radio
JioRouter AX6000 JIDU6411 (IPQ9574 AHB 2.4 GHz + QCN9074 hw1.0 PCIe
5 GHz, FW memory mode 2): MemAvailable improved from 86,548 kB to
154,348 kB (+67,800 kB) with 30 free order-10 buddyinfo blocks and 0
RXDMA overflows / TX failures in soc_dp_stats.
 drivers/net/wireless/ath/ath11k/dp.h    |  2 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 51 ++++++++++++++++++++-----
 2 files changed, 44 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f..4e27c49f4 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -7,6 +7,7 @@
 #ifndef ATH11K_DP_H
 #define ATH11K_DP_H
 
+#include <linux/mm_types.h>
 #include "hal_rx.h"
 
 #define MAX_RXDMA_PER_PDEV     2
@@ -72,6 +73,7 @@ struct dp_srng {
 
 struct dp_rxdma_ring {
 	struct dp_srng refill_buf_ring;
+	struct page_frag_cache frag_cache;
 	struct idr bufs_idr;
 	/* Protects bufs_idr */
 	spinlock_t idr_lock;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b34..e0c1e511b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -5,9 +5,11 @@
  */
 
 #include <linux/fips.h>
+#include <linux/gfp.h>
 #include <linux/ieee80211.h>
 #include <linux/kernel.h>
 #include <linux/skbuff.h>
+#include <net/sock.h>
 #include "core.h"
 #include "debug.h"
 #include "debugfs_htt_stats.h"
@@ -340,6 +342,35 @@ static int ath11k_dp_purge_mon_ring(struct ath11k_base *ab)
 	return -ETIMEDOUT;
 }
 
+static struct sk_buff *
+ath11k_dp_rx_alloc_skb(struct dp_rxdma_ring *rx_ring, unsigned int len)
+{
+	struct page_frag_cache *cache = &rx_ring->frag_cache;
+	gfp_t gfp_mask = GFP_ATOMIC | __GFP_NOWARN;
+	struct sk_buff *skb;
+	void *data;
+
+	len += NET_SKB_PAD;
+	len = SKB_HEAD_ALIGN(len);
+
+	if (sk_memalloc_socks())
+		gfp_mask |= __GFP_MEMALLOC;
+
+	/* Refill paths serialize the per-ring cache with the SRNG lock. */
+	data = page_frag_alloc(cache, len, gfp_mask);
+	if (!data)
+		return NULL;
+	skb = build_skb(data, len);
+	if (!skb) {
+		page_frag_free(data);
+		return NULL;
+	}
+
+	skb_reserve(skb, NET_SKB_PAD);
+
+	return skb;
+}
+
 /* Returns number of Rx buffers replenished */
 int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 			       struct dp_rxdma_ring *rx_ring,
@@ -371,16 +402,16 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	num_remain = req_entries;
 
 	while (num_remain > 0) {
-		skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
-				    DP_RX_BUFFER_ALIGN_SIZE);
+		skb = ath11k_dp_rx_alloc_skb(rx_ring, DP_RX_BUFFER_SIZE +
+					     DP_RX_BUFFER_ALIGN_SIZE);
 		if (!skb)
 			break;
 
 		if (!IS_ALIGNED((unsigned long)skb->data,
 				DP_RX_BUFFER_ALIGN_SIZE)) {
-			skb_pull(skb,
-				 PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
-				 skb->data);
+			skb_reserve(skb,
+				    PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
+				    skb->data);
 		}
 
 		paddr = dma_map_single(ab->dev, skb->data,
@@ -453,6 +484,8 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 	idr_destroy(&rx_ring->bufs_idr);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
+	page_frag_cache_drain(&rx_ring->frag_cache);
+
 	return 0;
 }
 
@@ -2872,16 +2905,16 @@ static struct sk_buff *ath11k_dp_rx_alloc_mon_status_buf(struct ath11k_base *ab,
 	struct sk_buff *skb;
 	dma_addr_t paddr;
 
-	skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
-			    DP_RX_BUFFER_ALIGN_SIZE);
+	skb = ath11k_dp_rx_alloc_skb(rx_ring, DP_RX_BUFFER_SIZE +
+				     DP_RX_BUFFER_ALIGN_SIZE);
 
 	if (!skb)
 		goto fail_alloc_skb;
 
 	if (!IS_ALIGNED((unsigned long)skb->data,
 			DP_RX_BUFFER_ALIGN_SIZE)) {
-		skb_pull(skb, PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
-			 skb->data);
+		skb_reserve(skb, PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
+			    skb->data);
 	}
 
 	paddr = dma_map_single(ab->dev, skb->data,

base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.53.0

