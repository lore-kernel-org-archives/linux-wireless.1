Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032413;
	b=hmZVBM/FJDarjY8NA8ngSsumUQSSDR37ACuViZkGhGL3sSkW10//U9sAPBCXKxm7HIlO
	 J7pYZ6ciRHWzwK3WVZ17pEIs1oBLYxxiW4Rk/EoSDobfBDssIL9taPdfVsO0dDvLtP8ta
	 fCjOwrHNRbmxXQSMeFY842JfFVx87G5CrBrrUmsDZxgMWTnu35NsmLSonfohdp3MOwpEv
	 N1pvV0L202t1tb2tE2BUl7tk2GeWHVMjnkOviy8TK+HSq+wvx99Yc1KduRgU0MblmqnC2
	 RgllYnuHOc/9dKRKR/fGIUj8lqCvH6pcsU/hfO9WNdR+LSPLDyoAkfeKqIWVHflXuYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=da00MkiCZbRNA0uTypoPgI/r0xa6+3wQ0hx4m1IPJE4=;
	b=UnPM/tyfTrHVvJYtEh7Guz/fkLMg2q5DyYmM13IytLZ6uBdeve4ydYUVhckgHzJTq0kH
	 exHifDYRSmigcAdGS1CDAO7PH+4jBlA2rJgz+Vpl4KZIegVTTXhs/FkEY3iMMUiBUBMSb
	 KzDyXYKGt6qVJbPnjHFNQF3f6wc0C57cbAk1Os4bqgJcU/CHFHC1iRcia3F/2lWtPOCps
	 BpIMledH5cZ0KTrEmXz0TQ29l1c+p1mkkk0NIIWzSFxRApbAsX9HNBQqq3SVHTaaekMvz
	 DkgDmuRGHs4utx3y2lHGG9X86+n8tj3vZSaMIhc2U15COvBLnQxRAH14gUUeUYn/37Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=q2X5dTRH;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7750460A2605
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7750460A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=q2X5dTRH
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598afac7ebso270882766b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032412; x=1798637212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=da00MkiCZbRNA0uTypoPgI/r0xa6+3wQ0hx4m1IPJE4=;
        b=q2X5dTRHcd1w7ThO23GKJGSMssl1e8i3iJNX0DEdtHRvasIkrns/C5kINJecNI3pQI
         A5Rarw7XFBQMH9HGacGNpnV5TjoVvSNYxDFhCVR+N676znd7gr4fue3jQV2lnwlyhLPp
         eYefv2XHn5D30GPhsIbY/JoOogxDJ64NpYHrfFizl4mH+VdEeHy1XaNazv0oKTVIhzez
         x0bAFIaB3R3Vndl+W5Wg4UP+SL3wL5sz9EC/7uUu7BkIRe4uUai2s5P+DvpHg/lfenVU
         8twSPaM46q3IVNrIQCIE11TjAZe6C6Vo3JfM1lP5amwWzaPI332BaafBz4nqeD7LYz7o
         uO+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032412; x=1798637212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=da00MkiCZbRNA0uTypoPgI/r0xa6+3wQ0hx4m1IPJE4=;
        b=nxHmHtePw9BD5CUOw+4I8KdhE5YR3UZ1uSrjJ4iNZlYYTup0+Jq8/5VgrRu2sXWYMv
         tIQJtLpAD1naYC36rEu/KIXjZJCjtLz1NBQsvL4brr4WTftY3W1vWAzlXk/4k4EK32Qp
         4bgl1UrLTvZ446mEiiQTQf5vxyQzAqmo2CpXNjERs2LgrOIxMEmZ5f+lTP6Lf+xx3g3f
         f0Rvy6csh9G9IuNHIcqXCudPW13Kcqu8KL/rpB68ej7FBfyBe/Zd/BttyMgoKFcVxXb5
         Alfz6ii9y9qvmfIBojOgMppt/6Rrn8Ij3rKTGU7D6mfK6I5cOmG3Fc6ny+Me+rYAi6W4
         AkDQ==
X-Gm-Message-State: AB4q+uGxJbCIgfigLK7mNud3wyDQ1BMvAACgsuxOhl3heXUrMTt5Rz/E
	i1hcojT/TvQbH8ddJkJUsxGhaTh13hMtpIIYCtJbh6GPLmt/8ANtRo9Yk1X8dgP2wA==
X-Gm-Gg: AZFdTZe2eZ7sLd8/SJBvkNW8umF6orn54taCODhGyKPD1wNgyCfiOrpxAWds/F/YNNo
	KkrWfzeD5nEkgpmgKotPkPKHxIyvG/Rwdol00Js5R7GxG1zOmqCu6MgCb7O/37wRe1loLMe3/Kp
	M8y9xe4vXbixg+PKtTUGPYcWFf3WBYFsF2AgL23z2wVqj0Obw60/VvV6EKqhlv65QJS+jKOKetJ
	ZNqmoeb6vanFt+d36CXZMEkfm1foCnnPBmjjmxlQFPpCE5yz5CgdmIVGIZ8t/tyFmUrkSOY3Eg1
	tXzheiYcQikuESWvQIRwpDu6fX7HRW6XYEM+92LAb9FW0WJX8uxGO4La1j4QY0EmdYWr7w0L6ib
	BCps2WamCwymHI+rlBRtO3cj+WY42jRU48RltR2eGAC9m9omwVK2u+T9TATYaRaAnJRR/zYpHeZ
	VLL9lSMfXXr97hAVid1hMeAmUOUjGCw+W+fSCOxaj2OLFXc9UicVOhQ3mGtqm6zjxyxCs8TSsDO
	DN5s6dLmN6vPuBnKDXMeWDsORyu66cBEAiTJU36+GsxhIdiAdsitbPLf2yo/kZ1OuBcbbxwyCv+
	3nx4GQkL8/RElBk2ZeJfBWP5xmUV64q21CuJn7E2O/+hMDLX30OW2Pk15SVk9IW95fAWw/hOZNl
	nRHZ2kGGXUtsbwOzneR07COdxH5uFl5jtOyb5OTX22skCZ0NO3Qc+6Q5PFNUfVDLWMMI/RTuJYA
	5lzc/4NLnfWSWAZ3+En9dTNswST/hZZJvxhDjchi6nENHG/ZV/949IoCuLq4vk+/zU9H+G0rq32
	1GVzgshELbRYBKbSwWBM1vg0gAebruUMs7By6sBNaLB7TGe7IlqzZrLUan7P6HW1zDY1Ut/j+Fy
	W21PTMTIVUALFf4Yb3Fx0pOWnqstBp9NysXd74XtLBVRuCakbU/UGZ8=
X-Received: by 2002:a17:907:3e1e:b0:c59:90be:18a4 with SMTP id a640c23a62f3a-c59ea5fbdf1mr393572466b.7.1798032411858;
        Wed, 23 Dec 2026 05:26:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:50 -0800 (PST)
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
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 12/14] wifi: ath12k: encapsulate a TX frame once when a TCL ring is full
Date: Wed, 23 Dec 2026 14:26:31 +0100
Message-ID: <85f03f0cf33f9c1c35debdaf29f64a44ec4aed9d.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

When a TCL ring is full, ath12k_wifi7_dp_tx() starts over for the next
ring and encapsulates the same frame a second time: a protected frame in
raw mode grows by a second MIC, and a native Wi-Fi QoS frame, whose QoS
control field the first pass removed, is taken for a non-QoS frame and
loses its TID. The first pass is also counted in tx_dropped, although
the frame is sent. Only the EAPOL encapsulation is guarded against a
second pass.

Nothing of the setup depends on the ring. Do it once, keep the TX
descriptor and the DMA mappings, and repeat only the ring selection. The
guard of the EAPOL encapsulation is then not needed.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 43 ++++++-------------
 1 file changed, 14 insertions(+), 29 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 1d0ea8870adeb..12c8aea075b66 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -128,13 +128,11 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 	u8 hal_ring_id;
 	int ret;
 	u8 ring_selector, ring_map = 0;
-	bool tcl_ring_retry;
 	bool msdu_ext_desc = false;
 	bool add_htt_metadata = false;
 	u32 iova_mask = dp->hw_params->iova_mask;
 	bool is_diff_encap = false;
 	bool is_null_frame = false;
-	bool eapol_encap_done = false;
 
 	if (test_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags))
 		return -ESHUTDOWN;
@@ -157,15 +155,6 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 	 */
 	ring_selector = dp->hw_params->hw_ops->get_ring_selector(skb);
 
-tcl_ring_sel:
-	tcl_ring_retry = false;
-	ti.ring_id = ring_selector % dp->hw_params->max_tx_ring;
-
-	ring_map |= BIT(ti.ring_id);
-	ti.rbm_id = hal->tcl_to_wbm_rbm_map[ti.ring_id].rbm_id;
-
-	tx_ring = &dp->tx_ring[ti.ring_id];
-
 	tx_desc = ath12k_dp_tx_assign_buffer(dp, pool_id);
 	if (!tx_desc) {
 		dp->device_stats.tx_err.txbuf_na[pool_id]++;
@@ -263,20 +252,11 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 
 			if (skb->protocol == cpu_to_be16(ETH_P_PAE) &&
 			    (skb_cb->flags & ATH12K_SKB_CIPHER_SET)) {
-				if (!eapol_encap_done) {
-					ret = ath12k_wifi7_dp_tx_encap_eapol(skb, &ti,
-									     skb_cb);
-					if (ret)
-						goto fail_remove_tx_buf;
-					hdr = (void *)skb->data;
-					eapol_encap_done = true;
-				} else {
-					ti.flags0 |= u32_encode_bits(1,
-							HAL_TCL_DATA_CMD_INFO2_TO_FW);
-					ti.encap_type = HAL_TCL_ENCAP_TYPE_RAW;
-					ti.encrypt_type =
-						ath12k_dp_tx_get_encrypt_type(skb_cb->cipher);
-				}
+				ret = ath12k_wifi7_dp_tx_encap_eapol(skb, &ti,
+								     skb_cb);
+				if (ret)
+					goto fail_remove_tx_buf;
+				hdr = (void *)skb->data;
 			}
 			/* Firmware expects msdu ext descriptor for nwifi/raw packets
 			 * received in ETH mode. Without this, observed tx fail for
@@ -398,6 +378,14 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 		tx_desc->skb_ext_desc = skb_ext_desc;
 	}
 
+tcl_ring_sel:
+	ti.ring_id = ring_selector % dp->hw_params->max_tx_ring;
+
+	ring_map |= BIT(ti.ring_id);
+	ti.rbm_id = hal->tcl_to_wbm_rbm_map[ti.ring_id].rbm_id;
+
+	tx_ring = &dp->tx_ring[ti.ring_id];
+
 	hal_ring_id = tx_ring->tcl_data_ring.ring_id;
 	tcl_ring = &hal->srng_list[hal_ring_id];
 
@@ -422,8 +410,8 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 		 */
 		if (ring_map != (BIT(dp->hw_params->max_tx_ring) - 1) &&
 		    dp->hw_params->tcl_ring_retry) {
-			tcl_ring_retry = true;
 			ring_selector++;
+			goto tcl_ring_sel;
 		}
 
 		goto fail_unmap_dma_ext;
@@ -475,9 +463,6 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 	arvif->link_stats.tx_dropped++;
 	spin_unlock_bh(&arvif->link_stats_lock);
 
-	if (tcl_ring_retry)
-		goto tcl_ring_sel;
-
 	return ret;
 }
 
-- 
2.53.0

