Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400183;
	b=ZjUP2k7f2SkAtdE8vYFTlgr1YWsqX2pgJf6jyLhDYzUlhWweiSAQDWjfQeo4aW8dTdJf
	 MYF/Eb4mYalXPRAoY7oIvb2jFcu0+uPRtSDumADsY3lqEi858l7bzAtJW2nkAiGwoW1px
	 fBzbIDSMPXOk8UOGJo8+MYb17O5/htEwyzWQxftgkARS4wlgwqONbvtyzmwN6l7ACTJ+Z
	 s0cFqnDLOn3soyT6GyOG0b3hPwpI4rsdc8iXCb/rsSXzzAF+UGo9STzF+Q0qDbRe3d/V4
	 KX4BOuuLzQU9xcvgE2F3liagJ+YuotqMeyWkrUdXzL4sMhfYg9a5Vcv9Dt30kYH0uCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400183;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0hpWJPGnkZWZh4LMFmhjPd/dWBGKB9m/dvvlqgbh1t8=;
	b=RJaWFZo3CYxhgCvsabYgl+fjhFwGtvIjtgVMwLX2Rlaf6NWZExbVSEByH/P8kkL+GBXz
	 bZa7GBFNcWayoeFYwVZHwXhM3V1xhWWaEz+8E+bASFj9Hw3JfjvYitcxCM3lLxeppOqN5
	 8Jq9K/t0V5y5KV3HFzuyzhesaUr3tJ2NavhknQsgFM75xYVA1ed13gQIRd+b+ExxoI2Yu
	 cpQHcDPuDR8IqJ3LaDTPxfJ5IaLly1O/laoXoWKR7G3kPnQ/MJK1SQqzjTzRKQhAxTKAy
	 bFKBlgPMqmHu8a4AHSRGVz+sjsgx39MJEpftFWkjtMGZAa1g3qvOSYfNL7ZJx8ih2eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fy8Q6FxI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AUVQ9IWX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1D3606A32D
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 16:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fy8Q6FxI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AUVQ9IWX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQdXf4096416
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 16:03:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0hpWJPGnkZWZh4LMFmhjPd/dWBGKB9m/dvvlqgbh1t8=; b=fy8Q6FxIpigO1Xza
	IlmC0wNWoe/cW9SzxGbLLDXzvJHHqpl0m2+yLamEeU/3TSsTtae7Iz/KPrZGeGXj
	MPcWvPSeqUzDNPVS3QuZ0jS7qIEgV961bKiYsbstlTUcPXN+QQHyRIVKI+M6NYFy
	zRYtCloxEoS/VG3a/h9Hy5ea8dT5pFYS5lNXVTO8H6P8Jqldfh8U9ykS+ei1pNU+
	qLRdhic+3fXBhM7xBgOh797370AV7PtJaCaHsoxk5wh35eXdUyiZhBN8egosCJ0L
	0Ri7+rgurE4F4+qATm1Fugm8qhjDKg5ew0BOzRC91yTqFHVohprswsY8AhluhwIr
	8gjLZQ==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qsyjf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 16:03:01 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-7044b48537dso960901eaf.2
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 08:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796400180; x=1797004980; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hpWJPGnkZWZh4LMFmhjPd/dWBGKB9m/dvvlqgbh1t8=;
        b=AUVQ9IWXiHgWSiV25uPw92fEGtkkktN1vYK/g7NcZFd1RQuVHm1IdYgOiW34XzE3Lw
         HimjnLOwkHnuYkROTGuwbl8HGL5HgKPq3UZJXao9HBDiVXyZxy98A/DERK1a7fnQ1j4o
         5+8pARfjdNkFghGuMNz3ccyDL9JLnvBvrJPm8OOJR8Ll2/PrFDZzivJiAFzvcySMyPMy
         z57Ay6mGOuiK7YWJQAcbKCst0+rN6qgyY/aBQ70lSbMVUESpBZ4/SN+i0krb9HJwcEZX
         IEBQTYu0GlbwZ36uVmHbJBq4kzps2+v1zouc99pt60WyJCW2ARPhe0+xvrvCpGdTI1kR
         BVOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400180; x=1797004980;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hpWJPGnkZWZh4LMFmhjPd/dWBGKB9m/dvvlqgbh1t8=;
        b=SI7EVOSldFBzEhy/+lEqcVTTGdYfZKksPqDjVhUN4xQY1/lHaquoqIlC6ZNa4d413X
         eLkOoCGRj9YoZkAyk/LEukpqh6mmjCborW5pLfbJuv0ou/uy9hG9qnuHqFXqZuks11jU
         QR//qUlgP6SMt70CXbEabAxmDe/rKUVUA/izOtQMzRErm+CCTI7E4DaIGOyWUdmLIOyI
         qqklrhTFAgdJB2kcV/Kk+iCZsk1WV2xj7K0l6NpfbePqTBM1FDQAD9AG1P/PnBFegHw1
         IvKApxNmBgAlblverxiCCg0D1uTt8ApDACQOtqnDEMjam4kTfclih1bRB94Xq7WdjdZL
         Wd6Q==
X-Gm-Message-State: APuU4Z91gfhFYTJI0olge0PLMzD8yyN865VVl+MQ5TZcsmFJCnRm9YC3
	GSs3CKIR9jL1ER5QBq+yIj5IX3da4xa/gL7N+O3ViQ9r9167X/rmOYpo/5DbM5rPuL/XVURcr4i
	zXtT5HmwBNixIOjlDfvwFXHv8ZmUP+notu2Mw25MvLyG3Twy8Bwcc7JzApWUwItu6M8dqZG8Tmf
	sGpw==
X-Gm-Gg: AZFdTZf/+wz6sRDb0JVY+dvZGC4/VO75goTbT46nZK21r0vAVUHmTYY+xMn8rejDkDE
	I17N6Bh3U6fv5/qQ81ptb4J/Kn7ONcVcthHsiQubw6VRuD4rbTN9zf1LqU9UIkM8PhnBYjqd0v3
	yhY9EdsM4ItNnnMUgEEKulSWg0bLoynqdYgtplb/SfT/LFkLsL7r244hUd8YWUve6PvzUrAEVNK
	2dnMoKlxPYyRqH0T2ePdnyACnjWcZbR9Gbwqlst343253/PrX8wSY7N3BZC6P2ntalz0isCiroU
	0JpLW5RoFVdqCFYI6d0Sf2bV18WqMtF0E9XtS9Y47wuoB5vXaUx0ZftBEldGct3Wge6xGAR1mpQ
	wwJoPQi2P/yNl47DSj8aMPgeOzavdlOJNXIyYIa4KVcl3L0k0fEf7Y2x5PXzIlVM=
X-Received: by 2002:a05:6820:c7c7:b0:716:c018:ed9f with SMTP id 006d021491bc7-71bf207be73mr1566157eaf.53.1796400179850;
        Fri, 04 Dec 2026 08:02:59 -0800 (PST)
X-Received: by 2002:a05:6820:c7c7:b0:716:c018:ed9f with SMTP id 006d021491bc7-71bf207be73mr1566114eaf.53.1796400179155;
        Fri, 04 Dec 2026 08:02:59 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm6009057f8f.0.2026.12.04.08.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:58 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 17:02:39 +0100
Subject: [PATCH ath-next v3 4/4] wifi: ath12k: use ieee80211_rx_list() to
 deliver packets to mac80211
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
Message-Id: <20261204-ath12k-rx-avoid-realloc-v3-4-d98c7fa283ef@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b12e436 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=6kEX7mH1gwqfXXxvQscA:9 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX3BZBf9fYGTpT
 sOyut5LzNArxI1praV7myVUdommwnf7dK8njYLiDByihwprcCv28zU7AD3/K5SXByJe3HM8Fwv1
 1vvtaWNJDlrDpFSteo1gdQtOFlqYOr9j6gA7gyeSu+Kpp6Sruh5xLjMhFce/Gja551qdXG7Wb2I
 8+3PWoxwQadCZA7kovk7ftBchetQFtBSVi9E6bfhte5YltXMLfur5jqRHZTcII87VvlMq4LQWJ3
 bsEDBpBXXYOsg7pi/3l0K349+KLCs/BjtziskU/ienX7MIv14Z6dGUUcKhpDNGpYkfsezK4KcDE
 /f4Zd7YM+foGQDhVlJgs6VNw88bgcTIFAoQXVTEHKfrFgp/L1bynDP8QkTpIVGrIu8K+JI41xOA
 YVxWgSLADWObkjQZw2jVBA0x0NKD8b5W8xk9XvCD5IXuSlLnrjFELZbE+XK6RKuUE94MydhB/TN
 yb13bp7irD6F0vrdz2A==
X-Proofpoint-ORIG-GUID: DmwbmyXQ3oSuvZk7HcCT1tPF64xZ-bBf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX4yPeJ52ku/VN
 tF6YcRtHwD+b8fYAe2VzJWZ8qAK+UQ9WbE8D18JTz5yeOLSDnSKdeBN07fxpDYUUlPrhrFcvO3L
 El2n1dvVPvzcGr8O97/3mjxUaL+nAPY=
X-Proofpoint-GUID: DmwbmyXQ3oSuvZk7HcCT1tPF64xZ-bBf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040063

Currently the regular rx path hands MSDUs to mac80211 one by one through
ieee80211_rx_napi(), and MSDUs spread over multiple rx buffers
(MSDU_CONTINUATION) are first linearized by
ath12k_wifi7_dp_rx_msdu_coalesce(), which may require a
pskb_expand_head() reallocation.

Rework the receive path to collect processed frames on a list and
deliver them to mac80211 as a batch with ieee80211_rx_list(), feeding
the result to napi_gro_receive() once the received packets have been
processed. Delivering frames in batches improves the icache footprint
and lets GRO process more frames together.

While at it, drop the linearization for multi-buffer MSDUs: chain the
continuation buffers on the head skb with frag_list and deliver a single
(possibly non-linear) skb per MSDU, running the per-frame processing
(h_ppdu, h_mpdu, link station lookup and rx_status copy) only on the
head.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 236 ++++++++++++++------------
 1 file changed, 123 insertions(+), 113 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index f151f7de5554..0d938cedbf0c 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -442,113 +442,99 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 }
 
 static int ath12k_wifi7_dp_rx_msdu_coalesce(struct ath12k_hal *hal,
-					    struct sk_buff_head *msdu_list,
-					    struct sk_buff *first, struct sk_buff *last,
-					    u8 l3pad_bytes, int msdu_len,
-					    struct hal_rx_desc_data *rx_info)
+					    struct sk_buff *msdu, int msdu_len,
+					    int rx_desc_headroom,
+					    struct sk_buff_head *msdu_list)
 {
-	struct sk_buff *skb;
-	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(first);
-	int buf_first_hdr_len, buf_first_len;
-	struct hal_rx_desc *ldesc;
-	int space_extra, rem_len, buf_len;
-	u32 hal_rx_desc_sz = hal->hal_desc_sz;
-	bool is_continuation;
+	struct sk_buff *last_frag, *frag_list = NULL;
+	unsigned int frag_len = 0, truesize = 0;
 
-	/* As the msdu is spread across multiple rx buffers,
-	 * find the offset to the start of msdu for computing
-	 * the length of the msdu in the first buffer.
-	 */
-	buf_first_hdr_len = hal_rx_desc_sz + l3pad_bytes;
-	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
+	/* The MSDU is spread across multiple rx buffers */
+	msdu_len -= (DP_RX_BUFFER_SIZE - rx_desc_headroom);
 
-	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
-		skb_put(first, buf_first_hdr_len + msdu_len);
-		skb_pull(first, buf_first_hdr_len);
-		return 0;
-	}
-
-	ldesc = (struct hal_rx_desc *)last->data;
-	rxcb->is_first_msdu = rx_info->is_first_msdu;
-	rxcb->is_last_msdu = rx_info->is_last_msdu;
-
-	/* MSDU spans over multiple buffers because the length of the MSDU
-	 * exceeds DP_RX_BUFFER_SIZE - HAL_RX_DESC_SIZE. So assume the data
-	 * in the first buf is of length DP_RX_BUFFER_SIZE - HAL_RX_DESC_SIZE.
-	 */
-	skb_put(first, DP_RX_BUFFER_SIZE);
-	skb_pull(first, buf_first_hdr_len);
+	while (msdu_len > 0) {
+		struct ath12k_skb_rxcb *cb;
+		struct sk_buff *skb;
+		int len;
 
-	/* When an MSDU spread over multiple buffers MSDU_END
-	 * tlvs are valid only in the last buffer. Copy those tlvs.
-	 */
-	ath12k_dp_rx_desc_end_tlv_copy(hal, rxcb->rx_desc, ldesc);
-
-	space_extra = msdu_len - (buf_first_len + skb_tailroom(first));
-	if (space_extra > 0 &&
-	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
-		/* Free up all buffers of the MSDU */
-		while ((skb = __skb_dequeue(msdu_list)) != NULL) {
-			rxcb = ATH12K_SKB_RXCB(skb);
-			if (!rxcb->is_continuation) {
-				dev_kfree_skb_any(skb);
-				break;
-			}
-			dev_kfree_skb_any(skb);
+		skb = __skb_dequeue(msdu_list);
+		if (!skb) {
+			WARN_ON_ONCE(msdu_len > 0);
+			goto free_frag_list;
 		}
-		return -ENOMEM;
-	}
 
-	rem_len = msdu_len - buf_first_len;
-	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {
-		rxcb = ATH12K_SKB_RXCB(skb);
-		is_continuation = rxcb->is_continuation;
-		if (is_continuation)
-			buf_len = DP_RX_BUFFER_SIZE - hal_rx_desc_sz;
+		cb = ATH12K_SKB_RXCB(skb);
+		if (cb->is_continuation)
+			len = DP_RX_BUFFER_SIZE - hal->hal_desc_sz;
 		else
-			buf_len = rem_len;
+			len = msdu_len;
 
-		if (buf_len > (DP_RX_BUFFER_SIZE - hal_rx_desc_sz)) {
-			WARN_ON_ONCE(1);
+		if (len > DP_RX_BUFFER_SIZE - hal->hal_desc_sz) {
 			dev_kfree_skb_any(skb);
-			return -EINVAL;
+			goto free_frag_list;
 		}
 
-		skb_put(skb, buf_len + hal_rx_desc_sz);
-		skb_pull(skb, hal_rx_desc_sz);
-		skb_copy_from_linear_data(skb, skb_put(first, buf_len),
-					  buf_len);
-		dev_kfree_skb_any(skb);
+		skb_put(skb, len + hal->hal_desc_sz);
+		skb_pull(skb, hal->hal_desc_sz);
+
+		if (!frag_list)
+			frag_list = skb;
+		else
+			last_frag->next = skb;
+
+		skb->next = NULL;
+		last_frag = skb;
 
-		rem_len -= buf_len;
-		if (!is_continuation)
+		msdu_len -= len;
+		frag_len += skb->len;
+		truesize += skb->truesize;
+		if (!cb->is_continuation)
 			break;
 	}
 
+	if (frag_list) {
+		skb_shinfo(msdu)->frag_list = frag_list;
+		msdu->data_len = frag_len;
+		msdu->len += frag_len;
+		msdu->truesize += truesize;
+		msdu->next = NULL;
+	}
+
 	return 0;
+
+free_frag_list:
+	while (frag_list) {
+		struct sk_buff *skb = frag_list;
+
+		frag_list = frag_list->next;
+		dev_kfree_skb_any(skb);
+	}
+
+	return -EINVAL;
 }
 
 static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_pdev,
 					   struct sk_buff *msdu,
 					   struct sk_buff_head *msdu_list,
-					   struct hal_rx_desc_data *rx_info)
+					   struct hal_rx_desc_data *rx_info,
+					   struct list_head *list)
 {
-	struct ath12k_dp *dp = dp_pdev->dp;
+	struct ieee80211_rx_status *rx_status = IEEE80211_SKB_RXCB(msdu);
+	struct ieee80211_rx_status *status = rx_info->rx_status;
+	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(msdu);
+	struct ieee80211_link_sta *link_sta = NULL;
 	struct hal_rx_desc *rx_desc, *lrx_desc;
-	struct ath12k_skb_rxcb *rxcb;
-	struct sk_buff *last_buf;
+	int ret, msdu_len, rx_desc_headroom;
+	struct ath12k_dp *dp = dp_pdev->dp;
 	struct ath12k_hal *hal = dp->hal;
-	u8 l3_pad_bytes;
-	u16 msdu_len;
-	int ret;
-	u32 hal_rx_desc_sz = hal->hal_desc_sz;
+	struct ath12k_dp_peer *peer;
+	struct sk_buff *last_buf;
 
 	last_buf = ath12k_dp_rx_get_msdu_last_buf(msdu_list, msdu);
 	if (!last_buf) {
 		ath12k_warn(dp->ab,
 			    "No valid Rx buffer to access MSDU_END tlv\n");
-		ret = -EIO;
-		goto free_out;
+		return -EIO;
 	}
 
 	rx_desc = (struct hal_rx_desc *)msdu->data;
@@ -557,56 +543,74 @@ static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_pdev,
 	ath12k_dp_extract_rx_desc_data(hal, rx_info, rx_desc, lrx_desc);
 	if (!rx_info->msdu_done) {
 		ath12k_warn(dp->ab, "msdu_done bit in msdu_end is not set\n");
-		ret = -EIO;
-		goto free_out;
+		return -EIO;
 	}
 
-	rxcb = ATH12K_SKB_RXCB(msdu);
 	rxcb->rx_desc = rx_desc;
+	rxcb->is_first_msdu = rx_info->is_first_msdu;
+	rxcb->is_last_msdu = rx_info->is_last_msdu;
 	msdu_len = rx_info->msdu_len;
-	l3_pad_bytes = rx_info->l3_pad_bytes;
+	rx_desc_headroom = hal->hal_desc_sz + rx_info->l3_pad_bytes;
+	/* When an MSDU spread over multiple buffers MSDU_END
+	 * tlvs are valid only in the last buffer. Copy those tlvs.
+	 */
+	if (rxcb->is_continuation)
+		ath12k_dp_rx_desc_end_tlv_copy(hal, rxcb->rx_desc, lrx_desc);
 
 	if (rxcb->is_frag) {
-		skb_pull(msdu, hal_rx_desc_sz);
-	} else if (!rxcb->is_continuation) {
-		if ((msdu_len + hal_rx_desc_sz) > DP_RX_BUFFER_SIZE) {
-			ret = -EINVAL;
-			ath12k_warn(dp->ab, "invalid msdu len %u\n", msdu_len);
-			ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "", rx_desc,
-					sizeof(*rx_desc));
-			goto free_out;
-		}
-		skb_put(msdu, hal_rx_desc_sz + l3_pad_bytes + msdu_len);
-		skb_pull(msdu, hal_rx_desc_sz + l3_pad_bytes);
+		skb_pull(msdu, hal->hal_desc_sz);
 	} else {
-		ret = ath12k_wifi7_dp_rx_msdu_coalesce(hal, msdu_list,
-						       msdu, last_buf,
-						       l3_pad_bytes, msdu_len,
-						       rx_info);
-		if (ret) {
-			ath12k_warn(dp->ab,
-				    "failed to coalesce msdu rx buffer%d\n", ret);
-			goto free_out;
+		if (!rxcb->is_continuation &&
+		    msdu_len + hal->hal_desc_sz > DP_RX_BUFFER_SIZE) {
+			ath12k_warn(dp->ab, "invalid msdu len %u\n", msdu_len);
+			ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "",
+					rx_desc, sizeof(*rx_desc));
+			return -EINVAL;
 		}
+
+		if (!rxcb->is_continuation ||
+		    msdu_len <= DP_RX_BUFFER_SIZE - rx_desc_headroom)
+			skb_put(msdu, rx_desc_headroom + msdu_len);
+		else
+			skb_put(msdu, DP_RX_BUFFER_SIZE);
+		skb_pull(msdu, rx_desc_headroom);
 	}
 
-	if (unlikely(!ath12k_dp_rx_check_nwifi_hdr_len_valid(dp, msdu,
-							     rx_info))) {
-		ret = -EINVAL;
-		goto free_out;
+	if (!rxcb->is_frag && rxcb->is_continuation) {
+		ret = ath12k_wifi7_dp_rx_msdu_coalesce(hal, msdu, msdu_len,
+						       rx_desc_headroom,
+						       msdu_list);
+		if (ret)
+			return ret;
 	}
 
+	if (!ath12k_dp_rx_check_nwifi_hdr_len_valid(dp, msdu, rx_info))
+		return -EINVAL;
+
 	ath12k_dp_rx_h_ppdu(dp_pdev, rx_info);
 	ret = ath12k_wifi7_dp_rx_h_mpdu(dp_pdev, msdu, rx_info);
 	if (ret)
-		goto free_out;
+		return ret;
 
-	rx_info->rx_status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
+	peer = ath12k_dp_peer_find_by_peerid(dp_pdev, rxcb->peer_id);
+	if (peer) {
+		struct ieee80211_sta *sta = peer->sta;
 
-	return 0;
+		if (sta && sta->valid_links) {
+			int link_id = peer->link_id_map[rxcb->drv_link_id];
 
-free_out:
-	return ret;
+			link_sta = rcu_dereference(sta->link[link_id]);
+		} else if (sta) {
+			link_sta = &sta->deflink;
+		}
+	}
+
+	status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
+	*rx_status = *status;
+
+	ieee80211_rx_list(ath12k_pdev_dp_to_hw(dp_pdev), link_sta, msdu, list);
+
+	return 0;
 }
 
 static void
@@ -618,8 +622,8 @@ ath12k_wifi7_dp_rx_process_received_packets(struct ath12k_dp *dp,
 	struct ath12k_hw_group *ag = dp->ag;
 	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
 	struct ieee80211_rx_status rx_status = {};
+	struct sk_buff *msdu, *skb, *tmp;
 	struct ath12k_skb_rxcb *rxcb;
-	struct sk_buff *msdu;
 	struct ath12k *ar;
 	struct ath12k_pdev_dp *dp_pdev;
 	struct ath12k_hw_link *hw_links = ag->hw_links;
@@ -627,6 +631,7 @@ ath12k_wifi7_dp_rx_process_received_packets(struct ath12k_dp *dp,
 	struct hal_rx_desc_data rx_info;
 	struct ath12k_dp *partner_dp;
 	u8 drv_link_id, pdev_idx, device_id;
+	LIST_HEAD(list);
 	int ret;
 
 	if (skb_queue_empty(msdu_list))
@@ -662,7 +667,8 @@ ath12k_wifi7_dp_rx_process_received_packets(struct ath12k_dp *dp,
 			continue;
 		}
 
-		ret = ath12k_wifi7_dp_rx_process_msdu(dp_pdev, msdu, msdu_list, &rx_info);
+		ret = ath12k_wifi7_dp_rx_process_msdu(dp_pdev, msdu, msdu_list,
+						      &rx_info, &list);
 		if (ret) {
 			ath12k_dbg(dp->ab, ATH12K_DBG_DATA,
 				   "Unable to process msdu %d", ret);
@@ -673,7 +679,11 @@ ath12k_wifi7_dp_rx_process_received_packets(struct ath12k_dp *dp,
 			dp->device_stats.sent_to_stack[ring_id][partner_dp->device_id]++;
 		else
 			WARN_ON_ONCE(1);
-		ath12k_dp_rx_deliver_msdu(dp_pdev, napi, msdu, &rx_info);
+	}
+
+	list_for_each_entry_safe(skb, tmp, &list, list) {
+		skb_list_del_init(skb);
+		napi_gro_receive(napi, skb);
 	}
 
 	rcu_read_unlock();

-- 
2.56.1

