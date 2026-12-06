Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575474;
	b=HJF1J1WdDUcnvO9SQfaTxSl/b6JB60fEFHfK7Sq8+N9uXwKdBMMTimUmAo3sCwjV4Rmo
	 LXAselEbGO/nTDDgWt98z/nLVis9wwU83aPkAPKKOKZtO8PZtsL2o5AQ1DOe/9kjcBfd+
	 eOTyz34/1XuRk7PRiFkjx3/aP4af19oOxiP7nlL6cJfRP+TIvnu6VrX1FtRFE98Ga9WCy
	 yr5X8gwA6ACph6yonETKEU8tyFiUKCuSXq226eR9dnIyl31oW4OPAQ6o64bkPhoXAqSPm
	 8OAUVmWufb4UPKFnylr3Xz+yHmt6izcSxa43geJNk4/fHx/peVD9Uyz3+wKA/BOFMRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H8Q+/mHUOe/G08Sc4e7KPmQqUUgi6XYEBKGMHjhpPyA=;
	b=lJ9cbSNjYYNYqd9wmOgieRnfkIgtTxu+ws6fq0bHg95W1Vo5sw+qfn8VZcMK7u2cfGRt
	 B/qK1nQpJAOl6FI0owj4z8IJjP8OEr2q8XNKSa8+J0u9UicC0ct2kMzdyliVjPCYAzKvi
	 jUBAOsHwltdXOONBFR2xcYz3I3BA3SHcBRZd/PkbRrwVph0mXH0goKm4aeO5BB6DRYyT4
	 rNF4sa2LRU53cWP+9Jtk5Cr24/NTcW94wmeBCTzKAmbTGtDQ1CIybZcqad2+oqsLgIxny
	 dGYoRC/1tAmccEsqjqT3uZuIbdVwXfVa0QSGdhuU/ryVrdbt46KQ/IAYBcvgIyJ43wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jDBm4YUN;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD88960A260B
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD88960A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jDBm4YUN
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3049155a12.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575471; x=1797180271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8Q+/mHUOe/G08Sc4e7KPmQqUUgi6XYEBKGMHjhpPyA=;
        b=jDBm4YUNY/IbTs5fGgJzNtJEyn2VMkvE+J1vHsM2vSwVjHIi+gyq3Iyyq5h54Wo3nZ
         EVC/DKVFIrltW4Gb68BnMppJtRT0wOog3svC2zSOnYzdIRh7i5se/9m6OvyrZG89n6+/
         W88JrkQHh5A7bEBvKZUIOZzbMEhPpsb7/VHO295IJ+JDC/g2M3CZsemcCkIXcJBdqr7j
         9Caqrlfwf1uit2kre0/DtnnsDf+nBKideBpRB69hScnTSC2Rv9w1MHlrqqLLqf9VkYNt
         MZ1efHY+9unFvIlgU01n70vWMz+s6AgfqByhtnOaSHhSiMokQO4VqPdcRDX5VxFRj9Ih
         x+4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575471; x=1797180271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8Q+/mHUOe/G08Sc4e7KPmQqUUgi6XYEBKGMHjhpPyA=;
        b=qutGhJbPDvdDUq5CI6Am3+lx+SJ4NacvFPBXgAAse+V/NLJ4EY38Te20ejelXCK9MZ
         9p+CoC7/W4SFuJ3dq3Z/sdxIUucgKp1FfEay5ObwVR+e2wWJylK6mvqrVgm2dcaJbKAv
         W1/uCMfrLbHDyR7wJ4rHat7nHjs+xWNjXkBSy8Mm9bMi2wv6+Q56k6A5L58CJdPBXQzP
         97yZd9W9n6reQVLyTSW9m5+cfTwCXb3d6DRXPRy++Ocl4ZEh/MXoB5vz7lISoG2J/8Nf
         rATO3fCz3TyNboQdupPUFpsz5KmBuZky47S72/Hwlks7vbcod76B4qRCxIOzWjvGDJAi
         tS5A==
X-Gm-Message-State: AB4q+uHRPWP3DwWfGo7fWrSifI3N1v/zKxhvWka6vK2+fHkGSHpKPSaA
	/+5u6UoyFteSzWjOQlQW5FOOdgH0r9ePtBu5b8SX6+tglTVYh/2i1PKbd5rBZv+X4g==
X-Gm-Gg: AZFdTZflgU0UJldYZHE7C+fiEvwwYLi7II/E7fo/Pnvl+KmeIoT6W3xsCOlQgz9x5ji
	/h9mnN1r3X2ICjV+c5bZt3/+ZNS7tz1VXwYNRAhiFeS3yEHYAYLM75S2eUDkD63EGrLiPxRayXN
	CNsnk1g+KOE+Jv+fG1U7tisVNuYh9Pf3SmZwfg8IGBcSjJlknBTlitl3OQxFD97+HvIT4Mez9gm
	cLAbwekEBp04FmotfN7vdUT2jvmB/ICqGZody/fybBeI+L39FhUhK51WqRWARzxtPC0oM5SNDRk
	gdCCZW7GI8QubNJK3pZZ1wu8VISAmiixziJGtTtpBCZhxtAOooWf4q89krICkSr/+c3varJLnJU
	ktcMpj5k1YwoW2QZsPvCs/NmGV8EkU3vinPUbCFQqL1gBNM+Js4WgAzjEc/aV6Zt+g+yL3MC1qQ
	pQlqC9k4XzBwlE2iDJIB7YpH1eV6VL5ko2lNs7LmiiNurtxdWlN9vXFXJgsQSwiGu2jyC7PeZRm
	66HkUQgkkCzykQ49zFwrNVIvnbgSGTBfaXU2f9Sg79ZtO1+z5Ih7LuWc5qsyUwRF0BL59pM/T2y
	zknShbv9IJKYS8IN3L/WUlXTmuzujZRpiLRHVifr0+W9XmxUIei5ZuxUC3N8dRDVuM0DDb/sUBr
	vsPZE8sdFCn5h9q2E262rTxwwDm0+yDcnnzddk1/qEzn4GsKu5Te3ENYavsfmIziKY7SZL2SXhY
	y51yAT2cR3baSdS575dnr5f8K49CgqYsWlNJAV9sB8F9dnCPImiXrxZszpMrJKYpJSaIw0rvG50
	iaPvblu2Aji4GVZWsFgPqGFOubfo9AwQC2K4O1CsZnfBL5XQtNTpMvtMTaRT554Q+8mTGxoU49E
	v/ZeRK3YfqytJEfThQpMKEa/QNkArGCGqqJVAS/IqSotSq1wG9wVJymZv5djf26f
X-Received: by 2002:a05:6402:370e:b0:6ba:1e56:b7a9 with SMTP id 4fb4d7f45d1cf-6bcc0c589e1mr4514530a12.12.1796575471171;
        Sun, 06 Dec 2026 08:44:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:29 -0800 (PST)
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
Subject: [PATCH ath-next v4 11/14] wifi: ath11k: check the RX error codes before counting them
Date: Sun,  6 Dec 2026 17:44:09 +0100
Message-ID: <20261206164412.2654357-12-julius@bairaktaris.de>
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

The REO and RXDMA error codes of a REO destination, REO entrance or WBM
release descriptor are 5-bit fields, but soc_stats.reo_error[] has
HAL_REO_DEST_RING_ERROR_CODE_MAX (15) and soc_stats.rxdma_error[]
HAL_REO_ENTR_RING_RXDMA_ECODE_MAX (14) entries.
ath11k_hal_desc_reo_parse_err(), ath11k_dp_rx_h_reo_err(),
ath11k_dp_rx_h_rxdma_err() and ath11k_dp_process_rxdma_err() index the
arrays with the code from the descriptor, so a code above the last one
the driver knows increments a counter past the array, in the soc_stats
fields that follow it.

Count only the codes the arrays have room for. The handling of the
frame does not change: an unknown code already takes the default branch
of the switch that follows, which drops it.

No firmware is known to report such a code; this keeps a descriptor
from the device from writing past the array.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c  | 9 ++++++---
 drivers/net/wireless/ath/ath11k/hal_rx.c | 3 ++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 066665af6535a..bf10f94d17f97 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -4148,7 +4148,8 @@ static bool ath11k_dp_rx_h_reo_err(struct ath11k *ar, struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop = false;
 
-	ar->ab->soc_stats.reo_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ar->ab->soc_stats.reo_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_DEST_RING_ERROR_CODE_DESC_ADDR_ZERO:
@@ -4219,7 +4220,8 @@ static bool ath11k_dp_rx_h_rxdma_err(struct ath11k *ar,  struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop;
 
-	ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+		ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_ENTR_RING_RXDMA_ECODE_TKIP_MIC_ERR:
@@ -4428,7 +4430,8 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 		rxdma_err_code =
 			FIELD_GET(HAL_REO_ENTR_RING_INFO1_RXDMA_ERROR_CODE,
 				  entr_ring->info1);
-		ab->soc_stats.rxdma_error[rxdma_err_code]++;
+		if (likely(rxdma_err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+			ab->soc_stats.rxdma_error[rxdma_err_code]++;
 
 		link_desc_va = link_desc_banks[desc_bank].vaddr +
 			       (paddr - link_desc_banks[desc_bank].paddr);
diff --git a/drivers/net/wireless/ath/ath11k/hal_rx.c b/drivers/net/wireless/ath/ath11k/hal_rx.c
index 75f7b8d8a0d79..e60a0d73a4d72 100644
--- a/drivers/net/wireless/ath/ath11k/hal_rx.c
+++ b/drivers/net/wireless/ath/ath11k/hal_rx.c
@@ -328,7 +328,8 @@ int ath11k_hal_desc_reo_parse_err(struct ath11k_base *ab, u32 *rx_desc,
 				desc->info0);
 	err_code = FIELD_GET(HAL_REO_DEST_RING_INFO0_ERROR_CODE,
 			     desc->info0);
-	ab->soc_stats.reo_error[err_code]++;
+	if (likely(err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ab->soc_stats.reo_error[err_code]++;
 
 	if (push_reason != HAL_REO_DEST_RING_PUSH_REASON_ERR_DETECTED &&
 	    push_reason != HAL_REO_DEST_RING_PUSH_REASON_ROUTING_INSTRUCTION) {
-- 
2.53.0

