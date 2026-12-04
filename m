Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400180;
	b=bfdyWGur3lO7nAkvyMezJHO5qurytWM64dhhifxrpXJwQxpJdzo8pwg9sPf8KkQjPYvV
	 VhWYBKKDeoSsZSdsrklJu6XbuPVXKi8aNsn3JUGy+9gMYiq0IrHrZQw/rwcIiKeKZOzmS
	 fvoxDR57JbF+ZAFyATfJ0pTYNMh/QTcUszkbvlcpBYLVAFdLsyiikHbV6G1vtQ0e3CaGw
	 TRCf1GmFfPyiPAY64tW1PLp6T1QJ7Opzzk3cc3fMys4R9k3NjXkOP4JabuCEQCQ9Rotap
	 hHa2Ul65vMZoNaPGIqYOWmi+B4ZWMy39U/ZwFDJm4BN3dIUJQjOAFdEK46IaVn8GHBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MNDPk9q3tzFELgU2GnaiE15MGkWGcGTFT/LznR6iREg=;
	b=c2soRQqgTUSMncyAASQTaFyhQDZmBGzB/9xYjecLOPac9yrPFL+iq40RLYPWAxXU6dce
	 VWqel4Q9Zc43Ih/+tvAuFS8nWxGMBHC/RL6R3BIcdvVDv1T/WL6aPVrdbiAen8V1fAyRG
	 pR9kO4oEnbnMv5TpAFXFopPVfGMy/qzI2toSoqGgsHfuChNgHMfbyMFqDuiZW8WiNou//
	 9Uma0Z0I8vX1tqSEbbCQhaThEyg4xg2bSX6Fifhp6U066GKZE1KlXWYOeeinYqr7D8nVE
	 NpX+UQKX4Yn0cffSAZqJ8WIgIx9bPBme5Y6FktJGtMW25ueOQhpZt1qt8v3iWG0jrsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqIT8ibF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BoXA4/bf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A77606A330
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 16:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A77606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqIT8ibF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BoXA4/bf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQdKx3162626
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 16:02:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MNDPk9q3tzFELgU2GnaiE15MGkWGcGTFT/LznR6iREg=; b=ZqIT8ibFiOoSuCTI
	C1rP2GsaH5dhf4vXNxdvmMRvYBFTBl4kt9iIHU1fQCu5JFBPQfwywWptJIS+8Iwk
	xpVb9yE3+LmZpU3nc0ViU5UlQv0jfpPxE6r59sxXrwyQoOQfr8deMYYOHc0e5Zlz
	P5BrifcrLbdRySNb1EPDzG4se1kfOqSL0+ODZmvVe6TjzzJe7vig+8jfUCYtC1VL
	vQZsB6OKr3tnHkAeIETYAin4eXEJ5HYR4isJgxsj/9xUupiprRSdJl0/GyP+ZH3W
	JQ9BuyuzKsCRT69zXzJiIFicEp7wm1mcfcL+edT+Nq2ZdIAXKZJVoeFIUa8rYtnD
	sfcafA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r1y2r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 16:02:59 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b3ad09ad82so16702017b3.3
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 08:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796400178; x=1797004978; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNDPk9q3tzFELgU2GnaiE15MGkWGcGTFT/LznR6iREg=;
        b=BoXA4/bfuV42B9du4DQpdBtaCoSdipjYjXjCslj6Mrad1qpFyLG2riYgjLboolkE7a
         0zAv2cuQp1xGY9rRvNbxNo2+EQAWoyLwIWiWJw3E2lJo5uvX80CcSHlVJHcy20ZjFrh8
         FVz/Qi8Wln1zRPVThLKmjp12guGl5hab8ocGpc6/wnF73RkB8zhaIV9iQQMV2Gq6KlfL
         m7mI/0S9/tQouqpj+deOmAcZzbsaUYsAewevbGLZ88rO0PFbE4jSpd9UMTGGXO/l73u9
         h21+ChwCUHtnWUxAev20waC9i+rr58bL5EERK1lnrS0wY3tDRRPHLprKb/cjvWIcd6uP
         kVig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400178; x=1797004978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MNDPk9q3tzFELgU2GnaiE15MGkWGcGTFT/LznR6iREg=;
        b=lGzr7h6lrIpOvrD8JMFBdR2exv6QbMAycRxoRI6Go3n4lIVoMOAUueBhYyzO4ZShS+
         rtZv/2tYzS7B4LarYYPMEJDFV90U7RGMLqXXWSdaBsF8dZbAEqd2fz6SHqkwS7IOSPFn
         yOZgUOO8RjMQus7tVFBg8dm4r+dJ2cJNFkoXmJvDXTISfp9ZswIHg/JB+f5Pg4pAnh52
         Sp2Jw/BI2VopvB/UcIfc6nYSmeV6FifUhMIEuV2v8fJyDTN73sYyvDDIfGjYlKS6MgoT
         iesNsqFxLv0zCuQ9/3K8/afwSAmJgaamzdVt1ntZ++fjbVeCj92ay46wzGhTsp4nqG+/
         U9KA==
X-Gm-Message-State: AB4q+uE++3d9f9nwhTY3vR/EYcYbE0hD09hWaf/8oOV+N6KRe2nrEhA2
	QGluC4jLb2pmj22t4yn1LHEuCIIrW6BsfxYtLvePZMUWm5KBeALSDtrose5eeN0l/s0cYInoCuN
	p73rNBJ3o3fojR3+6+G8ewUgixYDLBeJ6Ofc7JcEOdBBRtN2CCGR5exGHxHn6WgOSZvpACA==
X-Gm-Gg: AZFdTZeXUb7MVTw6ZJjpJq14U4fbrR2SZLbF20vJbHBHOo763qA44Y/AZa86tvCOvrp
	zTQP2MKy4CKeNbERlpXsJiAZeZSMmcKlvVBlZwPkuNKV3i3ABu0HLO1WZp93qXf54tItey27OxZ
	76b1zy6DFdVzmfh9oTHBXZIHYIg0osj4fp1FlyrAVtx6SamottJF160o4MTw/zVsMR0sS0NFbcz
	TqwtjRvaepMlDzum7oh5Z47DJ582OPjAyc+WYOlUbPxp22lv0vQs4l/qsDvlTamdWwM2ubeESRS
	l7X/k9RCuls7Ywr1AwnkdMw9KJ4HMKN/0n+00FLnUyZU9P7Tu9pbmN4lXWyeHRr7OAGxuq5GHB2
	ALHitmg1cc5X4QRfo8/K9Q6p/47NFhA2y4sAo+ZBzPkWoVY4t4siIUbogZfExeOg=
X-Received: by 2002:a05:690c:6502:b0:8b4:e905:e785 with SMTP id 00721157ae682-8b660d7d782mr14654447b3.43.1796400178325;
        Fri, 04 Dec 2026 08:02:58 -0800 (PST)
X-Received: by 2002:a05:690c:6502:b0:8b4:e905:e785 with SMTP id 00721157ae682-8b660d7d782mr14653827b3.43.1796400177533;
        Fri, 04 Dec 2026 08:02:57 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm6153359f8f.36.2026.12.04.08.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:56 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 17:02:38 +0100
Subject: [PATCH ath-next v3 3/4] wifi: ath12k: rely on pskb_trim() to trim
 the received skb
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ath12k-rx-avoid-realloc-v3-3-d98c7fa283ef@oss.qualcomm.com>
References: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
In-Reply-To: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX6KbcycFkWlKs
 lNbucetl3Y21ur17m8MXt+HYorprcT066NyDkLjDpfWkV1yg+appdUxRbcV7L0sDJpLQie6PEYW
 kStrZ35Qx0M/1rYRUMru1RGQxMbrLDlQ1yjf7e7Pl7MVQfbsK7juK/h3pVr88iCHYlDL8i5PNdT
 DE1gl9qtpb3PpFOPJglO/VmoMBiw4N1Xlr5yuceCaKfcJV0KnHIcEFsr+B9VMZB+KJ+Sc+OokNm
 WEqbjSP3ck0Cql73vHn/fsOd7BtRJgMYNNdAZVaQlW9Bxc7IvGwYhzdheUM57dcSrGmarwKn5mH
 D9DNpXRa54ReN/1OAlzgrzRW/nvgH/ZqQ4DHRiY9t2MhPfkB6HTjpOo/XtrY5MVFjrshRURr9Rr
 OTAaqRs/t0dudI0f7koGYcXIMLi8b7oZvppdZXpejrWRrYKjrLdVzkbl9/7xEHRCuz53QYzR5Vq
 DkaYXrKeBZ4lr6w7xqg==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12e433 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=GhD-aHKe0MmzFVZlnzIA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-ORIG-GUID: QU_Fy13AzHhsoCQ08qyEtcLXtehSZJE4
X-Proofpoint-GUID: QU_Fy13AzHhsoCQ08qyEtcLXtehSZJE4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfXylsVGTMw3/+U
 JcXVXIWrzZrZnfZRSZukMy04RgGqc55DJXTrZuGwyJnQHHDQgqr7r39tw8cfyGyyyxmIPq96481
 CCm8gOfco14CnLjYcf3cg9776UOQQrE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040063

Prepare the RX path for handling non-linear SKBs introduced by the
following RX batching change. skb_trim() cannot trim non-linear SKBs
(__skb_set_length() warns and leaves the length unchanged), so use
pskb_trim() instead.

pskb_trim() can fail if it needs to allocate while removing data, so
return its error from ath12k_dp_rx_h_undecap_raw(). The existing callers
then drop the frame instead of delivering it with an untrimmed FCS, MIC,
or ICV trailer.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp_rx.c | 39 ++++++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 063bc3e58236..74c2d2affb0d 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1007,9 +1007,9 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 {
 	struct ath12k_dp *dp = dp_pdev->dp;
 	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(msdu);
-	struct ieee80211_hdr *hdr;
 	size_t hdr_len;
 	size_t crypto_len;
+	int err;
 
 	if (!rxcb->is_first_msdu ||
 	    !(rxcb->is_first_msdu && rxcb->is_last_msdu)) {
@@ -1020,13 +1020,13 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 	if (msdu->len <= FCS_LEN)
 		return -EINVAL;
 
-	skb_trim(msdu, msdu->len - FCS_LEN);
+	err = pskb_trim(msdu, msdu->len - FCS_LEN);
+	if (err)
+		return err;
 
 	if (!decrypted)
 		return 0;
 
-	hdr = (void *)msdu->data;
-
 	/* Tail */
 	if (status->flag & RX_FLAG_IV_STRIPPED) {
 		int icv_len = ath12k_dp_rx_crypto_icv_len(dp_pdev, enctype);
@@ -1035,7 +1035,9 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 		if (msdu->len < mic_len + icv_len)
 			return -EINVAL;
 
-		skb_trim(msdu, msdu->len - (mic_len + icv_len));
+		err = pskb_trim(msdu, msdu->len - (mic_len + icv_len));
+		if (err)
+			return err;
 	} else {
 		/* MIC */
 		if (status->flag & RX_FLAG_MIC_STRIPPED) {
@@ -1044,7 +1046,9 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 			if (msdu->len < mic_len)
 				return -EINVAL;
 
-			skb_trim(msdu, msdu->len - mic_len);
+			err = pskb_trim(msdu, msdu->len - mic_len);
+			if (err)
+				return err;
 		}
 
 		/* ICV */
@@ -1056,22 +1060,31 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 			if (msdu->len < icv_len)
 				return -EINVAL;
 
-			skb_trim(msdu, msdu->len - icv_len);
+			err = pskb_trim(msdu, msdu->len - icv_len);
+			if (err)
+				return err;
 		}
 	}
 
 	/* MMIC */
-	if ((status->flag & RX_FLAG_MMIC_STRIPPED) &&
-	    !ieee80211_has_morefrags(hdr->frame_control) &&
-	    enctype == HAL_ENCRYPT_TYPE_TKIP_MIC) {
-		if (msdu->len < MICHAEL_MIC_LEN)
-			return -EINVAL;
+	if (status->flag & RX_FLAG_MMIC_STRIPPED) {
+		struct ieee80211_hdr *hdr = (void *)msdu->data;
 
-		skb_trim(msdu, msdu->len - MICHAEL_MIC_LEN);
+		if (enctype == HAL_ENCRYPT_TYPE_TKIP_MIC &&
+		    !ieee80211_has_morefrags(hdr->frame_control)) {
+			if (msdu->len < MICHAEL_MIC_LEN)
+				return -EINVAL;
+
+			err = pskb_trim(msdu, msdu->len - MICHAEL_MIC_LEN);
+			if (err)
+				return err;
+		}
 	}
 
 	/* Head */
 	if (status->flag & RX_FLAG_IV_STRIPPED) {
+		struct ieee80211_hdr *hdr = (void *)msdu->data;
+
 		hdr_len = ieee80211_hdrlen(hdr->frame_control);
 		crypto_len = ath12k_dp_rx_crypto_param_len(dp_pdev, enctype);
 

-- 
2.56.1

