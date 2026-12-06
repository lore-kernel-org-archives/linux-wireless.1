Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575471;
	b=LjfO8BcT6npeZ20nLJiI5KHvayM1SJ51PBXxY6tn6j5POPC7BuvIbJi+8gSS979nFP3c
	 5aWFFGOJkWaENcEuX6VNrlIvbmX0wjyRMnDJ/v8VtXcO84WeYHd/vRtnNiC1kP1nhVALI
	 hWCX6G7K+zJQQeb5v0qOaSNjlKe5O6h5aCRvyDr23CNUQ4dXkLiQ6jQspE4xjAOZaYtH2
	 bRmXa6AEZFFPR4oBbCCDj4T9Wg4MWAoP9/di4qfZNNUQLv9gRpaB/eZOaGo+AfQk7XJ+M
	 zdAUPYwUwhIZJFhKNkHy6dsD4rh979IpHR5dlFCOGImOCX0BAdm7xiRW4jr9or3ToOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IVI+E4lVvzH0xPK1nGkKBrD6HT0i5I2VokmnzzKBYKc=;
	b=X+Er8IQhNiXNEo6d8FEm+9A9KBDLky5SMNDrP8xSH/DbxVm7FUSRhIep9oHoWxUtrd3L
	 uIi2Js2GsWuODANQdwvwL30pWL/N0rafKyTYBIramrCX+5G4YrYaui6dTOWHgtWKslqfd
	 OHrNLz1BWJus2nesMqBnHSbHxBkDhiCfqVCbPKSaLB/TshyZl6tHVkRwRauUxPw0d7pD3
	 sBabbOlnFSUudP5edq+p0u+LwYXnmOcSFpYkdm5weEVHphR/O1Tl0WSaqNFFQdRDgSGMT
	 TNphnwovTiTR8J1RqtsN2lL8p8cj5nVl5gcoL1SOs6sdQfKvsJ435kRZUbaDev1bE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=twRxFjvp;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91F2606A336
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91F2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=twRxFjvp
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2796633a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575469; x=1797180269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVI+E4lVvzH0xPK1nGkKBrD6HT0i5I2VokmnzzKBYKc=;
        b=twRxFjvp/fQ4F/Sel7MUBnt+pWCfYVe1457SFUfwwr7NUX9v+0E69Wjhr8it8fnLf0
         VT74BlS0lhAEXNpglehM4X2v3CmGYjp7ztfHtAg7n13twNDIdWFFuq3oj+HdX37b299J
         wAUoJ8kibNmvYflKHKbxfoW/s53h4wYo1qjg+3tfMVwzctn0k3Guf8Ch/wmrWIcOfYNi
         S5vahgTzXG/XUSG8cU2DlI/C7TKPzVXSQ9+YMw3o6+Lu9Uz7TNE0EwEbxq/R02ImffAX
         AUHjao1dhznYQwW5pK5E822bTQj4xMPE+7ROySthRVzrjVP2irFxMtyEZOEaodfayYOT
         SLWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575469; x=1797180269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVI+E4lVvzH0xPK1nGkKBrD6HT0i5I2VokmnzzKBYKc=;
        b=tXb+Q2nDjOesWD/ZET7Ub4jJH8TN633zSaM0VGljoT4i/0eNMlP8ZofZZvlq2LHE0q
         wWqHn2ymVE+yjA8+TjBmP0D3JqeFfDnuVrIMJLaIB61c41em2aQwGFkOJmmGE9ebTb0k
         vsm+iaglO++fjD9oY/pKDwN2C/8E7j7daMctLZViiEZAbK/RSAnSRq9ioU6SSuBE3plm
         NAN55llarZydSpOPrrIskyDKaC1bU7inxNeQFRpvr1Gjp7HkC/M4lul1FIGW9s/qMh3X
         HSnUWK8ed57MzNIb5MD3KMD8PHCui5CK7m17Z0S1siWBKrSbtRoICTj08BbDHZDHm+k1
         HHVQ==
X-Gm-Message-State: AB4q+uHDy48afXpsDYmY6iyrN5+YusHZvQXW1WiOT4OxjvW/baR6dc3i
	LVhepX61LBnKSSJe/0lExnuxKAaroITAbSVro3wvmojmklGr3XAB1r5kmIjMCQ4e7Q==
X-Gm-Gg: AZFdTZfv4OHjFD6yNDJqc+n9r0GhfqC81ZyR4qxjDpVsKRYTytVs302nI15xTh/RGaw
	1tm2dJWJTUyH+JQDf11I5w/EjI6Sd8wQqnSRkoWVkT5eEVNu0oTe597Yx1yL2w6W6F5IYkkUgId
	P1wfsmRX0nv+Ly/ek4BMtuGx2z4Rp3c7nW9tkIBcjCCOlveVrehNvUFUPZM5lkLgyJcjG6XkT5C
	34qHeK4nNTt5kB72rmuZe2m5IdM04XcdB7gur8uXb0wqBmqgGTJ5ztGUlYf6rZIEwm4oWoeiFDq
	fthXXpF3/rpnRVEdHf+nX3LWHYfm/bHFOpWt8W1hfUXhlu9Jo7T7hzl7fAPRGxvtWEL/s/tmCjN
	EFJLMd/HDiEE0wqMQoqXCc5acPPnldVE3dslPr2X8bcN8t/2SgjYairztlh2TPCMPLDEQgY7pZv
	27L0/VcxmMK1u0swqWXA+RglEQ10Tp1eSLSAl+8d3LVpXYfIzbFDnLNRs/T9ED+z8xknsxNGLng
	Haxke+ZmiKgEe3JUKzhOGant6gBzVsXRj9LNYtNuxaniQQvX4dBk1mspCl6ePP9EV9OY3YxHW81
	+bpC1n5ZAxZpGpSVFbKoGXs8LEhPhSaL7Y1geVN30ffO92Axx50cjwWB1FbFq+VTKS51eoXUwER
	LFVRsuq4PPf41Z5hpuhvCinU31va8YQMBiA9IRvqzn9UWBTkx1IsDXkLxMLeFn7xWxyZuy5SIWE
	I64GkBcs7enHqcQSnj0jnUtpEIp4c2O6ilyJf8TR6GQwr500S6p8ztXDycFxiu0TucHETGPM8Vk
	zeaI++eIobOiVqBLx7vc9UbSmmyi+CA38vv0xmsv7xVRlYHPodoR1q4M6mUtdx5uHfRLtIAG1V3
	vVj5aVRJjAFQ8zkiVGZ/JRHdc/EmhB01Rxmal/HPkKk=
X-Received: by 2002:a05:6402:1f02:b0:6ba:9025:53c2 with SMTP id 4fb4d7f45d1cf-6bcc192e4admr4528544a12.20.1796575469359;
        Sun, 06 Dec 2026 08:44:29 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 10/14] wifi: ath11k: fix the DMA direction of a reinjected RX buffer
Date: Sun,  6 Dec 2026 17:44:08 +0100
Message-ID: <20261206164412.2654357-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

ath11k_dp_rx_h_defrag_reo_reinject() maps the defragmented MPDU with
DMA_TO_DEVICE and hands it to the REO in the RX buffer IDR of the refill
ring. When the REO returns it, the reap and teardown paths unmap it with
DMA_FROM_DEVICE like any other RX buffer. The DMA API requires the unmap
direction to match the map direction, and with CONFIG_DMA_API_DEBUG the
unmap is reported.

The host writes the buffer before the REO reads it and reads it back
afterwards, so map it DMA_BIDIRECTIONAL, and unmap every buffer of the
refill ring through one helper that picks DMA_BIDIRECTIONAL for a buffer
with is_frag set, which ath11k_dp_rx_h_defrag() sets on the reinjected
buffer, and DMA_FROM_DEVICE otherwise.

This is the fix Lorenzo Bianconi posted for ath12k, "wifi: ath12k: fix
DMA direction for re-injected Rx buffers" (Link below).

Fixes: 86a03dad0f5a ("ath11k: Change DMA_FROM_DEVICE to DMA_TO_DEVICE when map reinjected packets")
Link: https://lore.kernel.org/all/20261115-ath12k-fix-dma-mapping-for-reinject-packets-v4-1-27efef2890f8@oss.qualcomm.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 49 +++++++++++--------------
 1 file changed, 21 insertions(+), 28 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index dd1197f849f98..066665af6535a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -433,6 +433,18 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 }
 
+/* A defragmented MPDU is reinjected in the buffer of its first fragment,
+ * which the host writes and the hardware reads, and is reaped like any
+ * other RX buffer. Unmap it in the direction it was mapped.
+ */
+static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
+{
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(skb);
+
+	dma_unmap_single(ab->dev, rxcb->paddr, skb->len + skb_tailroom(skb),
+			 rxcb->is_frag ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE);
+}
+
 static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 					 struct dp_rxdma_ring *rx_ring)
 {
@@ -445,8 +457,7 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 		/* TODO: Understand where internal driver does this dma_unmap
 		 * of rxdma_buffer.
 		 */
-		dma_unmap_single(ar->ab->dev, ATH11K_SKB_RXCB(skb)->paddr,
-				 skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ar->ab, skb);
 		dev_kfree_skb_any(skb);
 	}
 
@@ -2832,9 +2843,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 
@@ -3572,7 +3581,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 
 	paddr = dma_map_single(ab->dev, defrag_skb->data,
 			       defrag_skb->len + skb_tailroom(defrag_skb),
-			       DMA_TO_DEVICE);
+			       DMA_BIDIRECTIONAL);
 	if (dma_mapping_error(ab->dev, paddr))
 		return -ENOMEM;
 
@@ -3638,7 +3647,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	spin_unlock_bh(&rx_refill_ring->idr_lock);
 err_unmap_dma:
 	dma_unmap_single(ab->dev, paddr, defrag_skb->len + skb_tailroom(defrag_skb),
-			 DMA_TO_DEVICE);
+			 DMA_BIDIRECTIONAL);
 	return ret;
 }
 
@@ -3859,7 +3868,6 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct dp_rxdma_ring *rx_ring = &dp->rx_refill_buf_ring;
 	struct sk_buff *msdu;
-	struct ath11k_skb_rxcb *rxcb;
 	struct hal_rx_desc *rx_desc;
 	u8 *hdr_status;
 	u16 msdu_len;
@@ -3877,10 +3885,7 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	idr_remove(&rx_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
-	rxcb = ATH11K_SKB_RXCB(msdu);
-	dma_unmap_single(ar->ab->dev, rxcb->paddr,
-			 msdu->len + skb_tailroom(msdu),
-			 DMA_FROM_DEVICE);
+	ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 
 	if (drop) {
 		dev_kfree_skb_any(msdu);
@@ -4324,9 +4329,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 		total_num_buffs_reaped++;
@@ -4394,7 +4397,6 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 	u32 msdu_cookies[HAL_NUM_RX_MSDUS_PER_LINK_DESC];
 	enum hal_rx_buf_return_buf_manager rbm;
 	enum hal_reo_entr_rxdma_ecode rxdma_err_code;
-	struct ath11k_skb_rxcb *rxcb;
 	struct sk_buff *skb;
 	struct hal_reo_entrance_ring *entr_ring;
 	void *desc;
@@ -4449,10 +4451,7 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 			idr_remove(&rx_ring->bufs_idr, buf_id);
 			spin_unlock_bh(&rx_ring->idr_lock);
 
-			rxcb = ATH11K_SKB_RXCB(skb);
-			dma_unmap_single(ab->dev, rxcb->paddr,
-					 skb->len + skb_tailroom(skb),
-					 DMA_FROM_DEVICE);
+			ath11k_dp_rx_unmap_buf(ab, skb);
 			dev_kfree_skb_any(skb);
 
 			num_buf_freed++;
@@ -4923,10 +4922,7 @@ u32 ath11k_dp_rx_mon_mpdu_pop(struct ath11k *ar, int mac_id,
 			}
 			rxcb = ATH11K_SKB_RXCB(msdu);
 			if (!rxcb->unmapped) {
-				dma_unmap_single(ar->ab->dev, rxcb->paddr,
-						 msdu->len +
-						 skb_tailroom(msdu),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 				rxcb->unmapped = 1;
 			}
 			if (drop_mpdu) {
@@ -5555,10 +5551,7 @@ ath11k_dp_rx_full_mon_mpdu_pop(struct ath11k *ar,
 
 			rxcb = ATH11K_SKB_RXCB(msdu);
 			if (!rxcb->unmapped) {
-				dma_unmap_single(ar->ab->dev, rxcb->paddr,
-						 msdu->len +
-						 skb_tailroom(msdu),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 				rxcb->unmapped = 1;
 			}
 			if (drop_mpdu) {
-- 
2.53.0

