Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400178;
	b=RyRacXs8LRQiwZ6HEnoK2S8UF/CkNax0rcmLBp2HQyySWlUVRxbaLUmYddCjjFRYhuFW
	 HW/b6x/nuTPW5P93XuQMepfcY3BoO/+7viVHYTfwd+tBWNQxgs4VewEvG3Q4SjBwJFyad
	 FtnVodPOVCS5OoXf+mBO1ZinIYHy0MXeROg0S68Ppum/z+J6ZyshJi3jVuKdQtDVfSwBb
	 d5ZPVWVowiqsZWaR+PwxVDsQovYj60w+n1ryl3bke9MVYeEuAoEig/4BfV9Lm0XgSVJTl
	 l05ZiNPA1iQRIeKoF4hHu2buvkP+3rjqPvBByp/9I7vjioXB0fA5ybe6si0dRuVevFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SfOyTTXzZXC9J3cN9yqp0RhJOwsFB+9WqRCxBvsBgIw=;
	b=LCh+FFOQVUNVCpTnCzZso/Z/4kb+B1BDCttRuCOBFamunhq/2vT3f0eiundpXoB2OdB2
	 OcxMznRExuZ3moMFbxRO1yushXQ6uWobVtWbk9RWydukRoZIIuv2g8oSt67He3umMV4Xj
	 rFSWLFWlOjomxcWnV2VAnrWiZWgUt4tgqqyhRNBQvNUfemyz6w683cYNGKhgkFtpQ/8PD
	 0vBOqwOfWpQzaSVa7/rO+iwsXFvugkH8tI8EeYmR5DTU5cdhks4B9uiFwMqwn3ezENaLF
	 DzKMtXUfkFPnljGioYE2IZli9W+b+8NnMzyD7oCj/B7NE0P2NluV8Wv/Yh3SGq8n2kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POTdxhgq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=klY4GPLz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD08606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 16:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD08606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POTdxhgq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=klY4GPLz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQxRw2725993
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 16:02:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SfOyTTXzZXC9J3cN9yqp0RhJOwsFB+9WqRCxBvsBgIw=; b=POTdxhgq3wwkOMVk
	EEWLT1eO6gTMSz89qMeuM5Wxa1EVKCxwbYzX3l+PD0P9ENpavoVNwaQE5uDlmnX4
	GTvccmWvrW8ir2N3Xq6vjAdme1pNtbOSfLWMJYUuqDpZ0AoPF26UnULBkRAEDJcS
	IlTu/eoid/Okcom+ThlC1rVHuwKGW7js4ejN4gy9v/NvHGkwb5WIR30GzVHiBGLY
	GWUj30dje21uPq+VbPfqZRvNNdSLB8asuP/Ao4Yaa/M7fzPYqr/QDVWbVnCd4ta8
	Lbek+2hpX2ji+X2y4F6Qw4GoR/69OfvMRCEUyEdwiu8q9v8ZcZ5vMnjtUr/HwDlK
	9cHy1w==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nhyrm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 16:02:56 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67c58f18a42so1870210d50.3
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 08:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796400176; x=1797004976; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfOyTTXzZXC9J3cN9yqp0RhJOwsFB+9WqRCxBvsBgIw=;
        b=klY4GPLzbr2egDlGZ0xhIvsE0nIbOSkIfvHK/VWNZLB0LG1sRSb1Wgwz395Bj+a+LN
         juGnqcwsshrnlER/KImDUpcCYeLW7EbN4lTrujP2IjnFRYfpOJTllp+JMGhUdLCKQlQz
         fIUQfCHR3OzfjK4xNFi8OI03OEbr8e04uXC1Hsn0E/ZW/B3QJLuE7k9/17z4d9EHZTxG
         P1VNmFIIe0YTky0Gq437VuGjyzp7IAy8QXfzcn74Uq8LXEUMOVl9PMzDffiKAACaV1TD
         qwgvX0AAJ79EiTSV9K5/ifgl8N7zCn17UdcKE6Jyv+HUAU7m3FINhMC6M5Uad1rFpetB
         FP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400176; x=1797004976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfOyTTXzZXC9J3cN9yqp0RhJOwsFB+9WqRCxBvsBgIw=;
        b=R6ujG1tsET5/KE/HDlhQzwthWf6bhIbCSNg8HH7THgYWC4vx6NiuVbcNhXWGyJNti3
         uS47iYlN8/CXB4uUk/C+GGhX3xqy2rXcfO4MZExV6+cP8PDhtFToCr574PdQWqnScA1g
         JEm/SVqXHbMGo9To5gPXrHDZWajGdHrk5ds1TG3hoR/bliZpMJZszl1hMc2cbhDuqp06
         0Yu75ZLePar3Digac4sysyJFI0mOoQ3DlRABk0HlJPZd+LoHMAojffnoDLqniddxgvAU
         57ZZ/sr3D8VO26rgPPzVQRFzku3ky3LvRQELqP1pDWSopvQnTTDcU87of/AEsussk48I
         6rGg==
X-Gm-Message-State: AB4q+uE4VNRS2bFvmKcn6WH78f+FWQkTO8zHflRq9YaNq3zoHQBQiKH9
	836z6mqW40mLhFt8dsrDoFL/Hh2jYVVtSSUT2pan7twjkO7uR/WHX9nAw9kVsi/gE5CjGoDogtp
	gf1Og02LxZHcFOsxtDFF5Rx3O29WFzKo08Glug+T7w/ngI0nlU7l+lTlW0V/IkgsaGm6UtTLY1k
	ls4w==
X-Gm-Gg: AZFdTZcHBGzNGuWMsadmlaKo4owLzz7xHsi0pQAGTReSx6EZjQJkJlMg6s5iDKnwvLM
	l/xoRcqLDPQW+6FRTdqEse36TuKVrb1PlCrxRLTvg0GfHgvaF1BjS7i5O9aIgETURhoVM8+z397
	FVOEdIVyAeXaLn/wGNQ0hr3tBqDSajHZ1YO92h6EaTcpH52R7fU3TMd9q0RYbrJDVGiH0SLIkKT
	/e5Nzts7RJnqq9/CGW2har0++bHGcAkalkfxC+bNfsBVCEJPgfZScIvhRONSFkEKOTJyorFm5X1
	vKS/sFKBBz8JHfOLQonMRdioHMEcYa2Z+6XxFfP6MSb1z0nYgju5hs9zUfzBuMZkmjd+sDzcmyT
	HVABoECp1Czm8Yl8uIbrkDRJLaDOQZXK1Ut5nyExKvugmiob3Qim7Ldi/Yr6skhY=
X-Received: by 2002:a05:690e:a47:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67f6ec7ac55mr1043903d50.33.1796400175788;
        Fri, 04 Dec 2026 08:02:55 -0800 (PST)
X-Received: by 2002:a05:690e:a47:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67f6ec7ac55mr1043839d50.33.1796400174498;
        Fri, 04 Dec 2026 08:02:54 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm66349815e9.2.2026.12.04.08.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:53 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 17:02:36 +0100
Subject: [PATCH ath-next v3 1/4] wifi: ath12k: validate RX frame length
 before undecapsulation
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
Message-Id: <20261204-ath12k-rx-avoid-realloc-v3-1-d98c7fa283ef@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: q0WpTyVqdw0Cl1wUA9DJvAEaq3FKF_bh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfXy+bQtAuYCo+t
 BO1RUBOZ+uVOrG68tlECr13fO0ZKs/xAjqBVxCt5Wy1t1zv1hMwaVFfYX13tC/455sOSGE6P1zP
 YYU5fO0GVoohEIfyTxJSLqRLMxdIIGs=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12e430 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=nTyYClWBY-Pg7gOM_m0A:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX19QzhggXHzFJ
 y+Uyf731RTP+EgNjQLfqNIzg8noCdP5urqX3Jc50Cgq8fLYhNzN5t1ERRbrWi0+FkQtDb5Vw/A7
 PYcXrUFXnjlWMHYJM+x9xBGOZYw4jdnMf1jlFi6dSPXlNHOFHsDRBEA3bN0IdDhAxXUPRYcG7HL
 RI6CShUpp+xx/x+01zV768bamGS+iFAEyXplDLb6idqELqNh0SKkoTFsNFgyFHNf3fXE4VAFoBu
 CJwTn4ic3PjjtUKpB+mlT6I3LAK/tA7Z4F+UVeh7Zxj3ZN5/MnmD9zvgFTI0n2cLcTKUjZAxQlh
 Ig96Iou+QcnxmNxiiQzzNXLvO8K546cDf+/CxAlWFmZB39XJ3Yov7Zs5mgG8HndmBT0k0GtBLOX
 4GG/70ZvDEcOlrOrbU5YqZPcRf7/m0XRZfIMITAAVH5SFciLZwc4e2xkpwd5Glueu62jYFdhBvu
 vu1MYClOx+zTvuz4XDw==
X-Proofpoint-GUID: q0WpTyVqdw0Cl1wUA9DJvAEaq3FKF_bh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040063

Reject raw frames that are not longer than the FCS trailer before removing
it. For an skb shorter than FCS_LEN the unsigned length subtraction wraps,
so the skb_trim() length check turns the trim into a no-op and the FCS is
left in the frame.

Also verify that the frame is long enough for the crypto header and the
MIC, ICV and MMIC trailers before using the corresponding lengths, and
that the 802.11 header fits in the frame before moving it.

In the TKIP MIC verification path, reject frames too short to hold the
RX descriptor, the 802.11 header, the TKIP IV and the MIC, ICV and FCS
trailers before computing the MIC input length, avoiding an unsigned
underflow before michael_mic().

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 86 +++++++++++++++++++--------
 drivers/net/wireless/ath/ath12k/dp_rx.h       | 10 ++--
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 27 ++++++---
 3 files changed, 85 insertions(+), 38 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 52838ade1b1d..6003ca901208 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -999,11 +999,11 @@ static void ath12k_dp_rx_h_undecap_nwifi(struct ath12k_pdev_dp *dp_pdev,
 	memcpy(skb_push(msdu, hdr_len), decap_hdr, hdr_len);
 }
 
-static void ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
-				       struct sk_buff *msdu,
-				       enum hal_encrypt_type enctype,
-				       struct ieee80211_rx_status *status,
-				       bool decrypted)
+static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
+				      struct sk_buff *msdu,
+				      enum hal_encrypt_type enctype,
+				      struct ieee80211_rx_status *status,
+				      bool decrypted)
 {
 	struct ath12k_dp *dp = dp_pdev->dp;
 	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(msdu);
@@ -1014,49 +1014,75 @@ static void ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 	if (!rxcb->is_first_msdu ||
 	    !(rxcb->is_first_msdu && rxcb->is_last_msdu)) {
 		WARN_ON_ONCE(1);
-		return;
+		return 0;
 	}
 
+	if (msdu->len <= FCS_LEN)
+		return -EINVAL;
+
 	skb_trim(msdu, msdu->len - FCS_LEN);
 
 	if (!decrypted)
-		return;
+		return 0;
 
 	hdr = (void *)msdu->data;
 
 	/* Tail */
 	if (status->flag & RX_FLAG_IV_STRIPPED) {
-		skb_trim(msdu, msdu->len -
-			 ath12k_dp_rx_crypto_mic_len(dp, enctype));
+		int icv_len = ath12k_dp_rx_crypto_icv_len(dp_pdev, enctype);
+		int mic_len = ath12k_dp_rx_crypto_mic_len(dp, enctype);
 
-		skb_trim(msdu, msdu->len -
-			 ath12k_dp_rx_crypto_icv_len(dp_pdev, enctype));
+		if (msdu->len < mic_len + icv_len)
+			return -EINVAL;
+
+		skb_trim(msdu, msdu->len - (mic_len + icv_len));
 	} else {
 		/* MIC */
-		if (status->flag & RX_FLAG_MIC_STRIPPED)
-			skb_trim(msdu, msdu->len -
-				 ath12k_dp_rx_crypto_mic_len(dp, enctype));
+		if (status->flag & RX_FLAG_MIC_STRIPPED) {
+			int mic_len = ath12k_dp_rx_crypto_mic_len(dp, enctype);
+
+			if (msdu->len < mic_len)
+				return -EINVAL;
+
+			skb_trim(msdu, msdu->len - mic_len);
+		}
 
 		/* ICV */
-		if (status->flag & RX_FLAG_ICV_STRIPPED)
-			skb_trim(msdu, msdu->len -
-				 ath12k_dp_rx_crypto_icv_len(dp_pdev, enctype));
+		if (status->flag & RX_FLAG_ICV_STRIPPED) {
+			int icv_len;
+
+			icv_len = ath12k_dp_rx_crypto_icv_len(dp_pdev,
+							      enctype);
+			if (msdu->len < icv_len)
+				return -EINVAL;
+
+			skb_trim(msdu, msdu->len - icv_len);
+		}
 	}
 
 	/* MMIC */
 	if ((status->flag & RX_FLAG_MMIC_STRIPPED) &&
 	    !ieee80211_has_morefrags(hdr->frame_control) &&
-	    enctype == HAL_ENCRYPT_TYPE_TKIP_MIC)
+	    enctype == HAL_ENCRYPT_TYPE_TKIP_MIC) {
+		if (msdu->len < IEEE80211_CCMP_MIC_LEN)
+			return -EINVAL;
+
 		skb_trim(msdu, msdu->len - IEEE80211_CCMP_MIC_LEN);
+	}
 
 	/* Head */
 	if (status->flag & RX_FLAG_IV_STRIPPED) {
 		hdr_len = ieee80211_hdrlen(hdr->frame_control);
 		crypto_len = ath12k_dp_rx_crypto_param_len(dp_pdev, enctype);
 
+		if (msdu->len < hdr_len + crypto_len)
+			return -EINVAL;
+
 		memmove(msdu->data + crypto_len, msdu->data, hdr_len);
 		skb_pull(msdu, crypto_len);
 	}
+
+	return 0;
 }
 
 static void ath12k_get_dot11_hdr_from_rx_desc(struct ath12k_pdev_dp *dp_pdev,
@@ -1143,11 +1169,11 @@ static void ath12k_dp_rx_h_undecap_eth(struct ath12k_pdev_dp *dp_pdev,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
-void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu,
-			    enum hal_encrypt_type enctype,
-			    bool decrypted,
-			    struct hal_rx_desc_data *rx_info,
-			    struct ath12k_dp_peer *peer)
+int ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu,
+			   enum hal_encrypt_type enctype,
+			   bool decrypted,
+			   struct hal_rx_desc_data *rx_info,
+			   struct ath12k_dp_peer *peer)
 {
 	enum ath12k_dp_rx_decap_type decap_type = rx_info->decap_type;
 	struct ethhdr *ehdr;
@@ -1156,10 +1182,16 @@ void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu
 	case DP_RX_DECAP_TYPE_NATIVE_WIFI:
 		ath12k_dp_rx_h_undecap_nwifi(dp_pdev, msdu, enctype, rx_info);
 		break;
-	case DP_RX_DECAP_TYPE_RAW:
-		ath12k_dp_rx_h_undecap_raw(dp_pdev, msdu, enctype, rx_info->rx_status,
-					   decrypted);
+	case DP_RX_DECAP_TYPE_RAW: {
+		int err;
+
+		err = ath12k_dp_rx_h_undecap_raw(dp_pdev, msdu, enctype,
+						 rx_info->rx_status,
+						 decrypted);
+		if (err)
+			return err;
 		break;
+	}
 	case DP_RX_DECAP_TYPE_ETHERNET2_DIX:
 		ehdr = (struct ethhdr *)msdu->data;
 
@@ -1201,6 +1233,8 @@ void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu
 		}
 		rx_info->rx_status->flag |= RX_FLAG_8023;
 	}
+
+	return 0;
 }
 EXPORT_SYMBOL(ath12k_dp_rx_h_undecap);
 
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.h b/drivers/net/wireless/ath/ath12k/dp_rx.h
index a78efa1d9569..5bc5b28670b7 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.h
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.h
@@ -197,11 +197,11 @@ void ath12k_dp_extract_rx_desc_data(struct ath12k_hal *hal,
 	hal->ops->extract_rx_desc_data(rx_info, rx_desc, ldesc);
 }
 
-void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu,
-			    enum hal_encrypt_type enctype,
-			    bool decrypted,
-			    struct hal_rx_desc_data *rx_info,
-			    struct ath12k_dp_peer *peer);
+int ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu,
+			   enum hal_encrypt_type enctype,
+			   bool decrypted,
+			   struct hal_rx_desc_data *rx_info,
+			   struct ath12k_dp_peer *peer);
 void ath12k_dp_rx_deliver_msdu(struct ath12k_pdev_dp *dp_pdev, struct napi_struct *napi,
 			       struct sk_buff *msdu,
 			       struct hal_rx_desc_data *rx_info);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 473887ed4bb1..429f826923b2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -359,6 +359,7 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 	struct ath12k_dp_peer *peer;
 	struct ieee80211_rx_status *rx_status = rx_info->rx_status;
 	u32 err_bitmap = rx_info->err_bitmap;
+	int err;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
 			 "dp_rx_h_mpdu called without rcu lock");
@@ -424,8 +425,10 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 	}
 
 	ath12k_wifi7_dp_rx_h_csum_offload(msdu, rx_info);
-	ath12k_dp_rx_h_undecap(dp_pdev, msdu, enctype, is_decrypted, rx_info,
-			       peer);
+	err = ath12k_dp_rx_h_undecap(dp_pdev, msdu, enctype, is_decrypted,
+				     rx_info, peer);
+	if (err)
+		return err;
 
 	if (!is_decrypted || rx_info->is_mcbc)
 		return 0;
@@ -1059,6 +1062,11 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 
 	key_conf = peer->keys[key_idx];
 
+	if (msdu->len < head_len + tail_len) {
+		dev_kfree_skb_any(msdu);
+		return -EINVAL;
+	}
+
 	data = msdu->data + head_len;
 	data_len = msdu->len - head_len - tail_len;
 	key = &key_conf->key[NL80211_TKIP_DATA_OFFSET_RX_MIC_KEY];
@@ -1086,9 +1094,12 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 	}
 
 	ath12k_dp_rx_h_ppdu(dp_pdev, rx_info);
-	ath12k_dp_rx_h_undecap(dp_pdev, msdu, HAL_ENCRYPT_TYPE_TKIP_MIC, true,
-			       rx_info, NULL);
-	ieee80211_rx(ath12k_pdev_dp_to_hw(dp_pdev), msdu);
+	if (!ath12k_dp_rx_h_undecap(dp_pdev, msdu, HAL_ENCRYPT_TYPE_TKIP_MIC,
+				    true, rx_info, NULL))
+		ieee80211_rx(ath12k_pdev_dp_to_hw(dp_pdev), msdu);
+	else
+		dev_kfree_skb_any(msdu);
+
 	return -EINVAL;
 }
 
@@ -1741,8 +1752,10 @@ static bool ath12k_wifi7_dp_rx_h_tkip_mic_err(struct ath12k_pdev_dp *dp_pdev,
 	rx_info->rx_status->flag |= (RX_FLAG_MMIC_STRIPPED | RX_FLAG_MMIC_ERROR |
 				     RX_FLAG_DECRYPTED);
 
-	ath12k_dp_rx_h_undecap(dp_pdev, msdu, HAL_ENCRYPT_TYPE_TKIP_MIC, false,
-			       rx_info, NULL);
+	if (ath12k_dp_rx_h_undecap(dp_pdev, msdu, HAL_ENCRYPT_TYPE_TKIP_MIC,
+				   false, rx_info, NULL))
+		return true;
+
 	return false;
 }
 

-- 
2.56.1

