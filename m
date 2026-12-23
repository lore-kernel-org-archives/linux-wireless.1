Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994883;
	b=WqPEp1Xx4y3RgyLHREiopP2et394XLik8n+6pQ7znVbnAaTjgtP8iZqxHRvpIChi2eaN
	 9lv5HwJbX/WRFnAaumbrFPIbz8YVZc0cJyYiv39SBlIyHYJcUtKAxWkTEoIATIqLB1Npl
	 FORLEtgpSYtBmEu5xSpmsEbIhGuZoMiyfJAqY7jJuODFChiAbCaSuYjnCce8MZZsgCgfa
	 XuiMbxtl371wNIYQsJmWcSVGPlFgQk1OHTErrNES3nITzZGx8NRsa7hGGHS+5cAUyQm8U
	 0TmrRl66yIpZr+f24toLSrw9QWD/wX/qX58l3lvGpURoVOW3xpBbMXQkI2ArrE81rpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=;
	b=qJQsI1WURdlc1EGemMc9zPrWJEeH/lU+kktJpwKGXlN0m8kHRVn11b5CtNnLHt2WCiqr
	 9Q7ctIHRIm8ol0kFO0V0J3OvDX19gItaPNXizIJ4Yrn1XVLYkloO9u3+n1BB/TPVWNJri
	 LAE0QhLORItYhoyfAP6s6Fo1QghiKzfkqL6Y7hvOCoHDNhGHEGpOz7qMKYSWXN3SigRcN
	 ZXSHqAompoHv2dF6pxuDxRM1HJyikwngcGK5IMaaWuRpbFqz+xbWMeEU8ci2b25z8Mub9
	 NINhErTyFTATBU+d4/Dg7ZQ37JbB3o9yrVYSCdSrnKx8kthDZ0L5Nj+FUjRjpNYH+GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G1wSv1EI;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8F8606A33F
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C8F8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G1wSv1EI
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c599d98db65so189433666b.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994881; x=1798599681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=;
        b=G1wSv1EIsBF36k2qvoAUEyhDq78J9hqNbPPcaCNYMCYSn2TqKJ/DE/1FfhJKFL33wH
         D/3LiaP9UWBkeiD6oV4/ltbH8bkMoWAiBcIsWcW74BE6Sjja3TyFkk1QJ0gxj2HUDzgT
         ok3Np5MSNpzGqQZOapD7WDMykLwNp9KH8j+VsgbJfbYYinSynaC7yHv5MZvhC0gAajVZ
         pZTp7sWX2YGoebY6I6oFubMGoClPCojnG7cOGsRbR+sZ9akaZ9+zfLSUhIdbluRwvsoH
         mocI4kXhUIqpIpS8YSyV6S2m6GhYb/6kWR3XDlJa8qfLKPea649A8yuj4PLzaXQsbbWS
         VdvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994881; x=1798599681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=;
        b=sa2BITc3qBrIyYtMSx7LpTd5jEQdJGLIJi+xnCuoVdOChkojPOqiVVN1cs7tycKS+q
         CvR34xGdH2Y1L0Xwg49hlawNeCHlZPDPzpzt4AjeLo0hwo46KGMyV8fCmT3ZYxTP4gAK
         YkVpa22X29tfb1QXVJ9kHujvyA2iTBqDmv+2/rbjSLOBMm8Mp1/q0LoPvBRqY13faUlN
         jP4aVnvj+VX/1/Z43U8AMwNk/5aaTKWeazpY9pbgVD3fJHt7JP3R0t/ypxGe2/4ljKxx
         YTvacMQJhDXlfH6mI0r62PpUAhfWzqySsNJ+issLKWQlcVnpjnba72z/4hPVcja3Xizf
         +hJA==
X-Gm-Message-State: AB4q+uEF4W5QvT1BwogLSBmF6cO0SQsBh3+MBkiylzoaE5JOvf15bO9J
	vt7UWQbibiW+M5XEzROIwyA/B7vJJU+81LRy11KfAQRLGRwcx3eT2mGk3Hgy4f6iWg==
X-Gm-Gg: AZFdTZfhPcL0DuF2+Lq6tMsfL4Qg7lsfrQUO+HF6nz7wXv9g8eY6XDJ5eXH2GVcQg44
	1lO9lYqM8FAqPYYt4lZvO0PmJtpcKMqbqR+c3yrEzcanpPX4wybj3za/0Wfxo+diYhtKgJx2B58
	OW3b1IalkdrzEfU41wo2H7kS6ZxQ6JYhO2nvmuEgMKseGpgj9+xt0P77dzdDkF7BQjZ+g06rHTH
	AJn6XYn1iBqSUhslH7lbudSAV+VUQOyyqCFHr8lyEfpGHSlZjgaTuVEy1WFwMebqEVz7B0+069A
	kslv5ztD/d481Y757INYxJaTCWIX1EW4YfH9EemT0ny2kow5P26ycDP7UAG/TmaaBUl5JP4Iaei
	zvSSAR37qus00O7ezl8rv+3VQF3G/nI607mxXgXvyCIHtNoGlk3aGNx+/Eu3tYCBuIYHbNLSvHD
	46B3nd4r6zJKKwOUsybODveWfj7NE/GqdC/aULFDG6RfnErgZwXHQI5q1IitGvap7ZA8v0A429u
	TSu5TVctJlQe3nbqe+QGXObo0BrBwY5U3CApjjxR7Jmnaz0UP016qXdrslE/S03uAjAikoqyGfG
	uBkcXvA/EOhrSVOS94MdFqMx3BjrtUglJRqVYbP/SC7L/bvZOsfoS1MoeXppVnCD753tNvUPXSe
	ZGy3V49w5IKTbw6BDxCs23JFn3nZnhUKtIhy+B+fGSV8EkXg8rxXnmu/5GJ+RCZbobT7Yiu6096
	MfsZGO6jaMZ363/PRHOZ0UF2DErsc8ghbHAAv7CyYAyALjYaTPh2M/LC4Z1VGeLLKEPpABfxLJn
	7j2Rg6tm1E9MDUCj5maQyX9Sx104MwWqwKnId4m4umUlzAKSOKMFCkjglKzOqoi+UAC2XP9xxef
	yvo6s0Hg6uvJfIa5XdUSEjP/4LfYoQSQyQ==
X-Received: by 2002:a17:907:3da3:b0:c52:750d:881c with SMTP id a640c23a62f3a-c59ea945d0dmr260371566b.42.1797994881362;
        Tue, 22 Dec 2026 19:01:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:20 -0800 (PST)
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
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 13/15] wifi: ath11k: check the RX error codes before counting them
Date: Wed, 23 Dec 2026 04:00:47 +0100
Message-ID: <22c1a2b966d24ad2ed896b75aafd09162b568802.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

The error codes in the REO and RXDMA descriptors are 5-bit fields, but
soc_stats.reo_error[] has 15 entries and soc_stats.rxdma_error[] 14. A code
above the last one the driver knows increments a counter behind the array.

Count only the codes the arrays have room for. What happens to the frame
does not change.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c  | 9 ++++++---
 drivers/net/wireless/ath/ath11k/hal_rx.c | 3 ++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 426ba22c6de93..0dd7fa0d11cf4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -4155,7 +4155,8 @@ static bool ath11k_dp_rx_h_reo_err(struct ath11k *ar, struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop = false;
 
-	ar->ab->soc_stats.reo_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ar->ab->soc_stats.reo_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_DEST_RING_ERROR_CODE_DESC_ADDR_ZERO:
@@ -4226,7 +4227,8 @@ static bool ath11k_dp_rx_h_rxdma_err(struct ath11k *ar,  struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop;
 
-	ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+		ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_ENTR_RING_RXDMA_ECODE_TKIP_MIC_ERR:
@@ -4435,7 +4437,8 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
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

