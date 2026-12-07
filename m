Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628491;
	b=ugrtPawvn9RNG0yeiovWwOcIM/T9KhBlEEvt1WiM9CLGzYNk1xSQ8gqvTdWLfYcblik1
	 RoOsoS20gKLwDi//mayByubcQEDa7hOPAputhrBTl//tLzQ8MeMJyJFAyBrWR2aGCJybp
	 zBwDbZaMeCQPSkCtBbQLpLw4P9QCw80obhFn/MZLNGtDbHrgWSL+NH0hDzWpiti5hLG8X
	 BvjjpWDCX8EZkfcmbU+u1xyqtWm1U9e2nRZuTB34yZLIRn81xGgHTelBgRgXRBWoAtFIy
	 O4BckGtIamSnSy/Zh+2WixwX4UtfFKZ0bfpe/Mmc/Bnfvn16VexuxiDJZrgQ68v7lmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=99dTw/L15lNDwH/moPlPXyUZjEQrctPkNhf38Mmf91s=;
	b=JrgZMJ8nLHxFNmEED/RYm8+3g9kIzR8nXYRAfc9YODU5DjggpRHuH8IpF499AY8oLyJ4
	 v9e/WMs51tNA78nRx9laG7E3ywsS7Ea41Y5oZR7Bwg9uisO9vzLdYKRJvNzwTeUdeTt8M
	 PGi2WpwKTn5JFAPAaQ56LZswCEC0wRHKvwdrSvASg1NDFOffDzy+Tptdjq0GEYNTHDmkk
	 C89wDOfSeXvyZzLLmhj6y6jclLXInvpa8zgXr2ZahX/iImMhdKVEe58fcDEGqu6YiZFgg
	 EAPMTp/jQ1Rhb0PGnPmA0JurE9cK9TSBsQpE4La/H0/TbrXh3GGi9DuTb8fYwoZwpaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zQKFEL5q;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A34606A698
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 07:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A34606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zQKFEL5q
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a192844so399483466b.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 23:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628490; x=1797233290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99dTw/L15lNDwH/moPlPXyUZjEQrctPkNhf38Mmf91s=;
        b=zQKFEL5qqS8lP7+QEXQVlo/GM3BxSPcVgqOI/onYt47r0OpcG1oy/TLzjPFREun7Ol
         uJJYlecDySgdvKhtxu8tfFfNbj4lWlNxF911GUmaDRCL16qxnppmRnEEWNeJkgMgRLmB
         r2baVipqKE4zGPnNa/1ClPWRHAvM6XmBMS6JdJEf9lNmLfP5IL806qh5BvrQpTuxG6Cc
         bvHSNzcsxy8z5xdztOPBONb+thAqnHxwKZLL73oxPd0FoNo0lzuWbb2+n/kANeZaCx9D
         L+d2ShjJ6gvP9JqucjKAHfN3mW8pKTjtXXJPTBXzV1EVs1PhEwykosTF4LDfXxu/9ufC
         bO/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628490; x=1797233290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=99dTw/L15lNDwH/moPlPXyUZjEQrctPkNhf38Mmf91s=;
        b=o76dUF5HtVMgEuePAf3E0HS1gL+9xCETfFsdxGjhkZK794ceDl1abrs+Xpkfl4kpSC
         GewEiX4BO8K44igV4PKSjJM20DWDdk+TaqGIM6slCN0VgVWJKC4vDeR73gKzaoVMnYsE
         8D3NcnL1uQlR85AMEHlK2JSJygAqiS0rB+gaRi+lPsOb/rRIPYm02Gzpdb15W9zPTLwO
         oCmg4OtcMPn9D5PzDSPIm+Af0sQIOLzAbEld0v/i1gP1Jx7EQedrrpnfWrZgmtwAHZfX
         Vnjo0Yvv+tTmtpGfnLoPYOXkH0gGNzamWWaWfRbcep2JIGHcWcat10eWOVHRsN3Vaqbs
         +NKQ==
X-Forwarded-Encrypted: i=1; AL+hErGVhx2GuwwpK4zWH++fm49QWtcJe64onjktG2++Ku2RZdhTK778D6119G7eVnBgrN52UJ6B5kaMO6kcBThxrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEFN9vVcMMWXkkCVBPodECi2KLzw1tuIIr5AbddE64a2uwp8DC
	NHeSevPNPjASA3F5uFCcAd9aTK7oKr7f4ZVRJRDbbQxJ+oa3EFZNwjrzM85rlyw9vA==
X-Gm-Gg: AZFdTZeNx/13ZZlcSv91UtqG4hmuIg1zGQBggLc85tgbksHAv4I4RfMrXCrdMIs2cf/
	/WZOroQCaSDa7q90tXCcB4+mllKfldmGj8tyws6yo025Sigw6OKdUsNUVts0EdE9ojWMBm+vdoH
	iuGMVWtyPvC0H9PeA2OnX33ltRC6YlT6ZQ3QeNXM3xQ6lgaF39Pw7+Y13aon7TQv7JppMXCAgkA
	3NTV/0HJ5SU+xz1SJmoF7bJrI8HMbujssaXZu2hxioDrkZxIiUulsbnpH/sdeEqxwoGPieax3Wc
	kYLVDM6EnyVj4haj09zh2LfFlPID9c1lRxPi1SRE3/64COeE1vMllsaVhHAxxjfBp6EA/sJDTUF
	NtW2RXbpNGHfeamXxXR/1UdeLjpFTLghvp4lt/YxgBL+bP8aOXoFWq30yR+wykfGiMcFKL1BKZr
	dA5sZek2dBBAh0UWbs5uQS7g1silPPsE2pgaHQqHo9jltFF9o1oFWfZrxbW1yfUWk6u2c2ZKt8r
	IGyssFDk9yxFCohNQk36mQNZakvc+PEgWbKKftVHWSqlCNaNC2wDR2LnEPsSQqVGgH0NBhvqsq4
	/nYYzHIYScwxCKuKG1KhfUf+VQ2/Fsnd+hYt4azXluZRyiLN0w/kvHEg7BXbB3Gqb/dkT4ul8Y4
	sy/a/QgomtXpKHx3OPmmwiSWTAtZFjaojfCIf2mje5gqDFNLwmBrquEzGwi71ORH+c3LWiYQGVw
	L/1BHjAfEUbz8HpU3ls78smSDdmGZHIk73g+qk/mNX+HPRDIIyZ8Qgc1ngBkvT8NUsV2ViDfeF7
	UevMZUfdbOmD4WPDHjU+hpdLvKRn8zbT6HJ2Ud5ZfZIOfEdYURqy/aT4Vd8uI3ByLm7vbDKmInQ
	Mg8gHAmf4BOcPQDGlM3m9q7RC/KzBEQUDyATE5G7LeWDKDPvODvlZU2uzOUMey4X
X-Received: by 2002:a17:907:841:b0:c4c:f85f:aa2b with SMTP id a640c23a62f3a-c52624b80bfmr546467666b.24.1796628489827;
        Sun, 06 Dec 2026 23:28:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:09 -0800 (PST)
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
Subject: [PATCH ath-next v2 09/10] wifi: ath11k: hand the CPU only the part of a REO buffer the device wrote
Date: Mon,  7 Dec 2026 08:27:50 +0100
Message-ID: <20261207072751.1536114-10-julius@bairaktaris.de>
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

The REO reap takes each page pool buffer back from the device with a
dma_sync_single_for_cpu() over the whole buffer, 2048 bytes, while the
device wrote the descriptor, the L3 padding and the MSDU, whose length
the REO entry carries. A TCP acknowledgment, which is what a station
sends back on downlink, takes 453 bytes of it on IPQ8074 (384 of
descriptor, at most 3 of padding, 66 of frame): on a non-coherent system
the invalidation walks 32 cache lines where 8 hold what the device wrote.

Take back the descriptor, the largest padding of the two padding fields
and the MSDU length of the entry. The buffers of an MSDU that spans
several, the one with the continuation bit and the ones after it on the
ring, are taken whole as before; whether the last entry reaped had the
bit is kept per ring, so a chain split between two polls is still seen.
The length taken is recorded in the frame's control block, and
ath11k_dp_rx_process_msdu() takes back the rest, up to the length the
descriptor gives, before it reads the frame, should that be longer than
the entry's: the CPU never reads a byte of the buffer it has not
invalidated after the device wrote it. A line past what was taken back
is not read and may hold a stale copy; the page pool syncs the whole
page for the device before the device gets it again, and the reap of its
next frame invalidates what that frame covers.

A buffer of its own, without a page pool, is unmapped whole as before.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased on the ath11k_dp_rx_unmap_buf() of the RX fixes v4 10/14, so
a buffer not from the pool is unmapped in the direction it was mapped.

 drivers/net/wireless/ath/ath11k/core.h  |  2 +
 drivers/net/wireless/ath/ath11k/dp.h    |  4 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 72 ++++++++++++++++++++++---
 3 files changed, 70 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 4eb40e674c14d..6b05b2e4d9268 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -142,6 +142,8 @@ struct ath11k_skb_rxcb {
 	u8 tid;
 	u16 peer_id;
 	u16 seq_no;
+	/* the bytes of the buffer from its start that the CPU took back */
+	u16 sync_len;
 	struct ieee80211_sta *sta;
 };
 
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 5e973c337cb2f..861cf65c5218a 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -234,6 +234,8 @@ struct ath11k_pdev_dp {
 #define DP_RX_BUFFER_SIZE	2048
 #define	DP_RX_BUFFER_SIZE_LITE  1024
 #define DP_RX_BUFFER_ALIGN_SIZE	128
+/* The most L3 header padding the msdu_end TLV of any chip gives */
+#define DP_RX_L3_PAD_MAX	3
 #define DP_RX_PP_ORDER		1
 #define DP_RX_PP_FRAG_SIZE	ALIGN(SKB_HEAD_ALIGN(DP_RX_BUFFER_SIZE), \
 				      DP_RX_BUFFER_ALIGN_SIZE)
@@ -279,6 +281,8 @@ struct ath11k_dp {
 	struct dp_srng reo_cmd_ring;
 	struct dp_srng reo_status_ring;
 	struct dp_srng reo_dst_ring[DP_REO_DST_RING_MAX];
+	/* the last entry reaped from the ring had the continuation bit */
+	bool reo_dst_cont[DP_REO_DST_RING_MAX];
 	struct dp_tx_ring tx_ring[DP_TCL_NUM_RING_MAX];
 	struct hal_wbm_idle_scatter_list scatter_list[DP_IDLE_SCATTER_BUFS_MAX];
 	struct list_head reo_cmd_list;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index cc34161007e46..b00c902819227 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -546,23 +546,60 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 }
 
 /*
- * A page pool buffer stays mapped, the CPU only gets it back. Any other
- * buffer is unmapped in the direction it was mapped: a defragmented MPDU is
- * reinjected in the buffer of its first fragment, which the host writes and
- * the hardware reads, and is reaped like any other RX buffer.
+ * Hands a receive buffer back to the CPU. Of a page pool buffer, which stays
+ * mapped, the first @want bytes, or all of it for a @want of 0 or past its
+ * end, and records how much in sync_len. Any other buffer is unmapped whole,
+ * in the direction it was mapped: a defragmented MPDU is reinjected in the
+ * buffer of its first fragment, which the host writes and the hardware
+ * reads, and is reaped like any other RX buffer.
  */
-static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
+static void ath11k_dp_rx_unmap_buf_len(struct ath11k_base *ab,
+				       struct sk_buff *skb, unsigned int want)
 {
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(skb);
 	unsigned int len = skb->len + skb_tailroom(skb);
 
-	if (ath11k_dp_rx_buf_is_pp(skb))
+	BUILD_BUG_ON(FIELD_MAX(RX_MSDU_END_INFO2_L3_HDR_PADDING) >
+		     DP_RX_L3_PAD_MAX);
+	BUILD_BUG_ON(FIELD_MAX(RX_MSDU_END_INFO4_L3_HDR_PADDING) >
+		     DP_RX_L3_PAD_MAX);
+
+	if (ath11k_dp_rx_buf_is_pp(skb)) {
+		if (want && want < len)
+			len = want;
 		dma_sync_single_for_cpu(ab->dev, rxcb->paddr, len,
 					DMA_BIDIRECTIONAL);
-	else
+	} else {
 		dma_unmap_single(ab->dev, rxcb->paddr, len,
 				 rxcb->is_frag ? DMA_BIDIRECTIONAL :
 						 DMA_FROM_DEVICE);
+	}
+	rxcb->sync_len = len;
+}
+
+static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
+{
+	ath11k_dp_rx_unmap_buf_len(ab, skb, 0);
+}
+
+/*
+ * Takes back from the device the bytes of @msdu past those it took at the
+ * reap, up to @need, for a frame whose descriptor says it is longer than
+ * its REO entry did.
+ */
+static void ath11k_dp_rx_sync_more(struct ath11k_base *ab, struct sk_buff *msdu,
+				   unsigned int need)
+{
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	unsigned int len = msdu->len + skb_tailroom(msdu);
+
+	need = min(need, len);
+	if (likely(need <= rxcb->sync_len))
+		return;
+
+	dma_sync_single_for_cpu(ab->dev, rxcb->paddr + rxcb->sync_len,
+				need - rxcb->sync_len, DMA_BIDIRECTIONAL);
+	rxcb->sync_len = need;
 }
 
 static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
@@ -2953,6 +2990,8 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 					sizeof(struct hal_rx_desc));
 			goto free_out;
 		}
+		ath11k_dp_rx_sync_more(ab, msdu, hal_rx_desc_sz + l3_pad_bytes +
+				       msdu_len);
 		skb_put(msdu, hal_rx_desc_sz + l3_pad_bytes + msdu_len);
 		skb_pull(msdu, hal_rx_desc_sz + l3_pad_bytes);
 	} else {
@@ -3110,6 +3149,8 @@ static void ath11k_dp_rx_prefetch_frame(struct ath11k_base *ab,
 int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 			 struct napi_struct *napi, int budget)
 {
+	unsigned int want;
+	u32 info0;
 	struct ath11k_dp *dp = &ab->dp;
 	struct dp_rxdma_ring *rx_ring;
 	int num_buffs_reaped[MAX_RADIOS] = {};
@@ -3150,6 +3191,21 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 				   cookie);
 		mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID, cookie);
 
+		/*
+		 * The device wrote the descriptor, the padding and the MSDU
+		 * of the length the entry gives. A buffer of an MSDU that
+		 * spans several, which follows one with the continuation bit
+		 * or has it, is taken whole.
+		 */
+		info0 = desc->rx_msdu_info.info0;
+		want = ab->hw_params.hal_desc_sz + DP_RX_L3_PAD_MAX +
+		       FIELD_GET(RX_MSDU_DESC_INFO0_MSDU_LENGTH, info0);
+		if (dp->reo_dst_cont[ring_id] ||
+		    (info0 & RX_MSDU_DESC_INFO0_MSDU_CONTINUATION))
+			want = 0;
+		dp->reo_dst_cont[ring_id] =
+			!!(info0 & RX_MSDU_DESC_INFO0_MSDU_CONTINUATION);
+
 		if (unlikely(buf_id == 0))
 			continue;
 
@@ -3175,7 +3231,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		spin_unlock(&rx_ring->bufs_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		ath11k_dp_rx_unmap_buf(ab, msdu);
+		ath11k_dp_rx_unmap_buf_len(ab, msdu, want);
 		if (cached)
 			ath11k_dp_rx_prefetch_frame(ab, msdu);
 
-- 
2.53.0

