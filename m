Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057506;
	b=1YSlXEVoY553sM8ZsRJNM/ansKMQhI/wq/nPt04tafNI8ySCqwWwJInzJP9ztoGzQvA/
	 4ASj09wmqJzWiikrFaQZXjV1Y+ygXUxfUlTbJGaTQ4IxhugM3e74WGxgWtTiRqnmmDjHy
	 BffwERhPrMOQR2YkXJ4NNL5bLDa5Tx8ErlC1jPcRB/Y4Ulatbuj9V2GCXwi4J+Sg8xqNu
	 1/zg8I18wX1WJq88BjEMys5Ho7aryHNvJKmg8XAWw5JgorKXpzglJ6iV8J2hwkKERkAV2
	 Vvee2Q6J4Kg2IVXr+/2kb3FJDHMxcgqRCOFpedg5aveEZswQxPA5OZI3qExR7wgrSbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1cQ+B009d+oXufpKZpV+eoVjMoBuRXYamEmAAqgTqak=;
	b=Pv2l9HXUdlYRL+nHk0NuQrcygC2Hf1pAwibcXqnZY0JBzMz/ATTyMkecQgXtvVIatb7H
	 I8DUyTUX8SR0dovtGW2ddWjh81M0W6vPuv3wM0bXWBEcatwGpAkeCQtUaW56aR0XTtwys
	 KI6O72a+qKXZYYNsHM3CPjpgac2tXlPq13NGNnaYvTrDJL+kWZ8G/dQ1TzRaPgIbWVJF9
	 L/CEmrkdnIJYFutaLOJ1Oom4DPmZKZBoaKmfbKoCT27Y4vhKd5S97BpmNIr+drAovmT8K
	 maHL/BJ34dzI+q8apgXOIGfCn5pi22dKEMJRh0E9O11F1giDSdFY/+UgwR/cnGlIqCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LiJ8CRf6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abwvUtUu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745BB606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745BB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LiJ8CRf6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abwvUtUu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUGRuXQ662150
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1cQ+B009d+o
	XufpKZpV+eoVjMoBuRXYamEmAAqgTqak=; b=LiJ8CRf62aAyKgvJer8BL/be7+d
	TwW3lbmJ+Uy2tyPTLry1O6U1k5VHsgt+KWjbeH/hYsQ1CASUiO6fFZ9AHUf4FFhn
	kEd0O5xwuDFG41YhjDNeMjdA2FAIFJ56IFFOhQWx/S126TK/6RCpV4kk/Mf2h9M6
	78eh1PncKUPZ/tVCZ7TofM34lAk2H61Y1psUrh2WptSX/l/un8NcoIj9Tru3c4o+
	59S6MCsZ3k36+pkkEWRXQy2tQX3/u1tAggTlS8Z9e6cv1daAoZUbxuEW+O9CrdQl
	je+JzpjaduL6vYVkAM1Cp347fGzSqvhou3VgayaMTrDlGvtH7d3/w9bP7gA==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphr2wn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:44 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-704a881f959so8722417eaf.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057503; x=1796662303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cQ+B009d+oXufpKZpV+eoVjMoBuRXYamEmAAqgTqak=;
        b=abwvUtUu3L0OUW6SU7OTiIKX8JPmr6IuRvJdIwYjLrS8MY9ZXKmjCdZ/K93NpiFrQd
         2RaqiD5UpJdEmQaP5ay7hKwqvJvXoD9qrnXOgUP9miuSEp7EmdHfH2LX2wNquvfUmZq1
         8viWKy+oW9ihZwx9XhctoUC6qqfPSstEd9p+lo/A+ryaogNousb0QBmTVbkqIArn+LrV
         KtrEzoxGJNSfmYpHB0gqzcjzncuafl1ZCHDJPgLqyPo43lierzSJo6PHwSLJm6eC78NR
         3s7FQ7HZhGYcmscbQDiT5jgE+p3ntOu/if5RyIUg1MjoDPV4FTryRMJ0bot2J1krsVfN
         lz1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057503; x=1796662303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1cQ+B009d+oXufpKZpV+eoVjMoBuRXYamEmAAqgTqak=;
        b=LBSwGDv9QtsBnSNhkjTB9m3IcM+87ApwGeeTXYjUPtZizBZL+XkB21Ekb6VA93Gq6S
         H0Y97u+H4GmBluBZ16fDzZ0EFdORL5AG/ZLEAWWWJ8FImBvqI+qI7BFxKkEpAG4QaArU
         DtPBrlmBVqGKt2m/bVyKLznEMgWgYKJKuOWFxVrke+VMaS+l2Fzb0vE9ZV2D1TRTSyhC
         L1quRQM6h4aSbnjpPoisRum/EbF/wa7KUzr6SLT05kU7s/yxYpSJ8vDf7GAArwTCGeVO
         6sq8ccZ+VM0BlCaMkujre6bfbL2PZldzox9t5499rD5u0tJxIfk/jHdstjcHcrR0BHdo
         0omw==
X-Gm-Message-State: APuU4Z+j2227P7w4DElGQHEi6qOGBLtEKOajvAmIjw525wk/GkEpIWgN
	EupCvaVQony6a02ld6T4DUcF6njufHf8zUNiB1565hugLLH/Iub4y+RJ8W4n295cIPdmyTJrtxg
	JS0IyzmbKvGRPkW7l46v2kQXw2NtQZWlnoQw6dV5NUapLdwUnBoLANYQUPK9Z0j1AibR0lg==
X-Gm-Gg: AZFdTZeEMuaZqmSXCpyW6VSpPGJSec+0HiPl7kyll8Mur/Z41f+Ub+aqcJQMLJBy6sW
	mDSr5JnQayUoBAPbDQDvuzeA/fLcOri5kMQIZWXyRmDyyc4tidT+q0XUOAtQuJri/CwgqDbAZfO
	RF+XZxUjZMmk3l5bhXNBPAlu++rrwXGKGhPfEcQE5zqmR7AEmwwe+8e6gvDK7hwcfepbq1R0lSv
	ewTO+ehlCp0kZCE92P/Fpy2dnXxmDTId9+WnbdHcDPwJXZkf81mc0h7hpXGIZXZpOARiCdHiDb+
	JNhb/wjh4bU89QZWQcilSxbh5wVMLmVAY9+5DA5yWQE7946QWozbLpQ09H2Qr1M4viy6LevGBSK
	xzrPmcqIlpv3QE3ibEgXGK1QJbaxwBdaGBPzRMMyyy3nIFkoCdmGXeDgtHH+TRMyrRj5PsLZFOZ
	LtxHQW0Nu2TSQ=
X-Received: by 2002:a05:6820:612:b0:71b:5ec8:ce32 with SMTP id 006d021491bc7-71b5ec8d12cmr21300077eaf.65.1796057503262;
        Mon, 30 Nov 2026 08:51:43 -0800 (PST)
X-Received: by 2002:a05:6820:612:b0:71b:5ec8:ce32 with SMTP id 006d021491bc7-71b5ec8d12cmr21300053eaf.65.1796057502770;
        Mon, 30 Nov 2026 08:51:42 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:42 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 06/21] wifi: nl80211/cfg80211: add support for request-based NAN ranging
Date: Mon, 30 Nov 2026 22:20:53 +0530
Message-Id: <20261130165108.3137042-7-shivani.baranwal@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130165108.3137042-1-shivani.baranwal@oss.qualcomm.com>
References: <20261130165108.3137042-1-shivani.baranwal@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0da9a0 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=ZsUDbAycufZmAt45gsIA:9 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-GUID: -oDjCqwfZ00226LOc5q6nY3sKgcLXhY0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX02M6dB+s9iLU
 ktYw4F65FE/LALfoEYT0PNBxUVOBdrq29vAiPHHJDn3Pj8jXwesy3VGV3LkSzQWmpQt2Wcs8N20
 dWHYD7K3sAz9hfrcKtLSitLsa8ct2YI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX2xPqXxDXJMQG
 Zg7Tk03fsiEPKoO8aWL7oBM1Vyv2cA0CkmIPYnuwRzemtXKjijGfNgtV2FWvjRtVjrQG4TH1wOo
 IwnOxbXyL0oLmt8nBGv0s/J7bzjKL0JHssC9OUusPIhp+INVZ3lAUevDpdm96ZK51sD1JNy4t2R
 BuTtkWp+7Li1yxHMaovS7qqit1I1XXyWYKptwM696k6cmTJaJiCG7RzfFJygrG1UHiOOeeXvQjN
 sSn4YjHOFmNpFd4McLM6rM7gyiqNpSbaKTEtg9Cuo7FQ03MAy2kGAQaoHvdrp0zAziDV+0vhVYw
 iai+r7U/vrUtU1M4qRSMqOtD4q9BqqNTjlPV9qzGkHDNIzWYk7iNaFswAR9pn3pho2iM80diLz3
 y/9KikVA9I+qGPOshgn3N4RwGVzOGp/JQQ7VFtMt52rUWzN/Y/kWB6KYkNpgRzi6GC4ji0+9cv0
 nfwfbvPgjjquKHmM0oA==
X-Proofpoint-ORIG-GUID: -oDjCqwfZ00226LOc5q6nY3sKgcLXhY0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300067

From: Kavita Kavita <kavita.kavita@oss.qualcomm.com>

Extend the peer measurement framework with a NAN FTM request type
to allow userspace (e.g., wpa_supplicant) to initiate a NAN Ranging
Request in offload mode.

Extend the nl80211 parser to handle NAN-specific FTM parameters and
validate the request type so the driver/firmware can identify and
trigger the NAN Ranging Session on behalf of userspace. Reject the
request if it is a NAN Ranging Request and the interface is not a
NAN interface, as mandated by the Wi-Fi Aware Specification, or if
the driver does not advertise NAN ranging capability.

Treat ASAP and single burst as inherent to NAN ranging. Userspace need
not request generic ASAP mode, and NUM_BURSTS_EXP must be zero if set.

Signed-off-by: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       |  10 +++-
 include/uapi/linux/nl80211.h |  13 +++++
 net/wireless/nl80211.c       |   5 +-
 net/wireless/nl80211.h       |   3 +
 net/wireless/pmsr.c          | 110 ++++++++++++++++++++++++++++++++++-
 5 files changed, 138 insertions(+), 3 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index e90406122f58..0c9616697da0 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4776,6 +4776,8 @@ struct cfg80211_pmsr_result {
  *		 @trigger_based or @non_trigger_based is set.
  * @rsta: Operate as the RSTA in the measurement. Only valid if @lmr_feedback
  *	and either @trigger_based or @non_trigger_based is set.
+ *	Also valid when @range_report is set and @request_type is
+ *	%NL80211_PMSR_FTM_REQ_TYPE_NAN.
  * @bss_color: the bss color of the responder. Optional. Set to zero to
  *	indicate the driver should set the BSS color. Only valid if
  *	@non_trigger_based or @trigger_based is set.
@@ -4821,6 +4823,10 @@ struct cfg80211_pmsr_result {
  *	provide ranging services to a peer (e.g. in RSTA role) but does
  *	not report the measurement results to userspace. Only valid when
  *	@request_type is %NL80211_PMSR_FTM_REQ_TYPE_PD.
+ * @range_report: a NAN Ranging Report is required after the FTM session.
+ *	Only valid for a NAN RSTA request.
+ * @min_delta_ftm: NAN Min Delta FTM value in units of 100 microseconds.
+ *	Zero indicates no preference.
  *
  * See also nl80211 for the respective attribute documentation.
  */
@@ -4837,6 +4843,7 @@ struct cfg80211_pmsr_ftm_request_peer {
 	   rsta:1;
 	u8 num_bursts_exp;
 	u8 burst_duration;
+	u8 min_delta_ftm;
 	u8 ftms_per_burst;
 	u8 ftmr_retries;
 	u8 bss_color;
@@ -4849,7 +4856,8 @@ struct cfg80211_pmsr_ftm_request_peer {
 	u32 num_measurements;
 	u64 ingress_distance;
 	u64 egress_distance;
-	u8 pd_suppress_range_results:1;
+	u8 pd_suppress_range_results:1,
+	   range_report:1;
 };
 
 /**
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 3537ad258c06..248b41dfe648 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -8281,12 +8281,18 @@ enum nl80211_peer_measurement_resp {
  * @NL80211_PMSR_FTM_REQ_TYPE_PD: peer-to-peer ranging as defined in the
  *	Wi-Fi Alliance specification "Proximity Ranging (PR) Implementation
  *	Consideration Draft 1.9 Rev 1"
+ * @NL80211_PMSR_FTM_REQ_TYPE_NAN: NAN ranging between two NAN devices as
+ *	defined in the "Wi-Fi Aware Specification v4.0, clause 8". Must be
+ *	issued on a %NL80211_IFTYPE_NAN interface. ASAP mode and a single burst
+ *	are implied. If %NL80211_PMSR_FTM_REQ_ATTR_NUM_BURSTS_EXP is present, it
+ *	must be zero.
  * @NUM_NL80211_PMSR_FTM_REQ_TYPE: internal
  * @NL80211_PMSR_FTM_REQ_TYPE_MAX: highest request type value
  */
 enum nl80211_peer_measurement_ftm_req_type {
 	NL80211_PMSR_FTM_REQ_TYPE_INFRA,
 	NL80211_PMSR_FTM_REQ_TYPE_PD,
+	NL80211_PMSR_FTM_REQ_TYPE_NAN,
 
 	/* keep last */
 	NUM_NL80211_PMSR_FTM_REQ_TYPE,
@@ -8656,6 +8662,11 @@ enum nl80211_peer_measurement_ftm_type_capa {
  *	but results are not reported to userspace, regardless of ranging role
  *	or type. Only valid when %NL80211_PMSR_PEER_ATTR_REQ_TYPE is set to
  *	%NL80211_PMSR_FTM_REQ_TYPE_PD.
+ * @NL80211_PMSR_FTM_REQ_ATTR_RANGE_REPORT: Flag indicating that a NAN
+ *	Ranging Report is required after the FTM session. Only valid for a NAN
+ *	RSTA request.
+ * @NL80211_PMSR_FTM_REQ_ATTR_MIN_DELTA_FTM: NAN Min Delta FTM value in units
+ *	of 100 microseconds (u8, 0-63). A value of 0 indicates no preference.
  *
  * @NUM_NL80211_PMSR_FTM_REQ_ATTR: internal
  * @NL80211_PMSR_FTM_REQ_ATTR_MAX: highest attribute number
@@ -8686,6 +8697,8 @@ enum nl80211_peer_measurement_ftm_req {
 	NL80211_PMSR_FTM_REQ_ATTR_INGRESS,
 	NL80211_PMSR_FTM_REQ_ATTR_EGRESS,
 	NL80211_PMSR_FTM_REQ_ATTR_PD_SUPPRESS_RESULTS,
+	NL80211_PMSR_FTM_REQ_ATTR_RANGE_REPORT,
+	NL80211_PMSR_FTM_REQ_ATTR_MIN_DELTA_FTM,
 
 	/* keep last */
 	NUM_NL80211_PMSR_FTM_REQ_ATTR,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 60ff4dde5dff..ba9cede5db55 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -604,7 +604,7 @@ nl80211_ftm_responder_policy[NL80211_FTM_RESP_ATTR_MAX + 1] = {
 					     .len = U8_MAX },
 };
 
-static const struct nla_policy
+const struct nla_policy
 nl80211_pmsr_ftm_req_attr_policy[NL80211_PMSR_FTM_REQ_ATTR_MAX + 1] = {
 	[NL80211_PMSR_FTM_REQ_ATTR_ASAP] = { .type = NLA_FLAG },
 	[NL80211_PMSR_FTM_REQ_ATTR_PREAMBLE] =
@@ -636,6 +636,9 @@ nl80211_pmsr_ftm_req_attr_policy[NL80211_PMSR_FTM_REQ_ATTR_MAX + 1] = {
 	[NL80211_PMSR_FTM_REQ_ATTR_INGRESS] = { .type = NLA_U64 },
 	[NL80211_PMSR_FTM_REQ_ATTR_EGRESS] = { .type = NLA_U64 },
 	[NL80211_PMSR_FTM_REQ_ATTR_PD_SUPPRESS_RESULTS] = { .type = NLA_FLAG },
+	[NL80211_PMSR_FTM_REQ_ATTR_RANGE_REPORT] = { .type = NLA_FLAG },
+	[NL80211_PMSR_FTM_REQ_ATTR_MIN_DELTA_FTM] =
+		NLA_POLICY_MAX(NLA_U8, 63),
 };
 
 static const struct nla_policy
diff --git a/net/wireless/nl80211.h b/net/wireless/nl80211.h
index 1e75b38ad88d..98454b91fa9a 100644
--- a/net/wireless/nl80211.h
+++ b/net/wireless/nl80211.h
@@ -126,6 +126,9 @@ void cfg80211_free_coalesce(struct cfg80211_coalesce *coalesce);
 /* peer measurement */
 int nl80211_pmsr_start(struct sk_buff *skb, struct genl_info *info);
 
+extern const struct nla_policy
+nl80211_pmsr_ftm_req_attr_policy[NL80211_PMSR_FTM_REQ_ATTR_MAX + 1];
+
 void nl80211_mlo_reconf_add_done(struct net_device *dev,
 				 struct cfg80211_mlo_reconf_done_data *data);
 
diff --git a/net/wireless/pmsr.c b/net/wireless/pmsr.c
index 97449bcb9a22..d1e59042f10b 100644
--- a/net/wireless/pmsr.c
+++ b/net/wireless/pmsr.c
@@ -306,11 +306,98 @@ static int pmsr_parse_ftm(struct cfg80211_registered_device *rdev,
 	return 0;
 }
 
+static int pmsr_parse_ftm_nan(struct cfg80211_registered_device *rdev,
+			      struct nlattr *ftmreq,
+			      struct cfg80211_pmsr_request_peer *out,
+			      struct genl_info *info)
+{
+	const struct cfg80211_pmsr_capabilities *capa = rdev->wiphy.pmsr_capa;
+	struct nlattr *tb[NL80211_PMSR_FTM_REQ_ATTR_MAX + 1];
+	int err;
+
+	err = nla_parse_nested(tb, NL80211_PMSR_FTM_REQ_ATTR_MAX, ftmreq,
+			       nl80211_pmsr_ftm_req_attr_policy,
+			       info->extack);
+	if (err)
+		return err;
+
+	out->ftm.requested = true;
+
+	/* NAN ranging always uses ASAP */
+	out->ftm.asap = true;
+
+	/* NAN ranging always uses a single burst */
+	if (tb[NL80211_PMSR_FTM_REQ_ATTR_NUM_BURSTS_EXP] &&
+	    nla_get_u8(tb[NL80211_PMSR_FTM_REQ_ATTR_NUM_BURSTS_EXP]) != 0) {
+		NL_SET_ERR_MSG(info->extack,
+			       "FTM: NAN ranging requires single burst");
+		return -EINVAL;
+	}
+
+	out->ftm.rsta = !!tb[NL80211_PMSR_FTM_REQ_ATTR_RSTA];
+	out->ftm.range_report =
+		!!tb[NL80211_PMSR_FTM_REQ_ATTR_RANGE_REPORT];
+	if (out->ftm.range_report && !out->ftm.rsta) {
+		NL_SET_ERR_MSG_ATTR(info->extack,
+				    tb[NL80211_PMSR_FTM_REQ_ATTR_RANGE_REPORT],
+				    "FTM: range report is valid only for NAN RSTA");
+		return -EINVAL;
+	}
+
+	if (tb[NL80211_PMSR_FTM_REQ_ATTR_PREAMBLE]) {
+		out->ftm.preamble =
+			nla_get_u32(tb[NL80211_PMSR_FTM_REQ_ATTR_PREAMBLE]);
+		if (!(capa->ftm.preambles & BIT(out->ftm.preamble))) {
+			NL_SET_ERR_MSG_ATTR(info->extack,
+					    tb[NL80211_PMSR_FTM_REQ_ATTR_PREAMBLE],
+					    "FTM: unsupported preamble for NAN ranging");
+			return -EINVAL;
+		}
+	}
+
+	if (tb[NL80211_PMSR_FTM_REQ_ATTR_FTMS_PER_BURST]) {
+		out->ftm.ftms_per_burst =
+			nla_get_u8(tb[NL80211_PMSR_FTM_REQ_ATTR_FTMS_PER_BURST]);
+		if (out->ftm.ftms_per_burst > 31) {
+			NL_SET_ERR_MSG_ATTR(info->extack,
+					    tb[NL80211_PMSR_FTM_REQ_ATTR_FTMS_PER_BURST],
+					    "FTM: NAN FTMs per burst exceeds limit of 31");
+			return -EINVAL;
+		}
+		if (capa->ftm.max_ftms_per_burst &&
+		    out->ftm.ftms_per_burst > capa->ftm.max_ftms_per_burst) {
+			NL_SET_ERR_MSG_ATTR(info->extack,
+					    tb[NL80211_PMSR_FTM_REQ_ATTR_FTMS_PER_BURST],
+					    "FTM: FTMs per burst exceeds device limit");
+			return -EINVAL;
+		}
+	}
+
+	if (tb[NL80211_PMSR_FTM_REQ_ATTR_BURST_DURATION])
+		out->ftm.burst_duration =
+			nla_get_u8(tb[NL80211_PMSR_FTM_REQ_ATTR_BURST_DURATION]);
+
+	if (tb[NL80211_PMSR_FTM_REQ_ATTR_MIN_DELTA_FTM])
+		out->ftm.min_delta_ftm =
+			nla_get_u8(tb[NL80211_PMSR_FTM_REQ_ATTR_MIN_DELTA_FTM]);
+
+	if (tb[NL80211_PMSR_FTM_REQ_ATTR_INGRESS])
+		out->ftm.ingress_distance =
+			nla_get_u64(tb[NL80211_PMSR_FTM_REQ_ATTR_INGRESS]);
+
+	if (tb[NL80211_PMSR_FTM_REQ_ATTR_EGRESS])
+		out->ftm.egress_distance =
+			nla_get_u64(tb[NL80211_PMSR_FTM_REQ_ATTR_EGRESS]);
+
+	return 0;
+}
+
 static int pmsr_parse_peer(struct cfg80211_registered_device *rdev,
 			   struct nlattr *peer,
 			   struct cfg80211_pmsr_request_peer *out,
 			   struct genl_info *info)
 {
+	struct wireless_dev *wdev = info->user_ptr[1];
 	struct nlattr *tb[NL80211_PMSR_PEER_ATTR_MAX + 1];
 	struct nlattr *req[NL80211_PMSR_REQ_ATTR_MAX + 1];
 	bool have_measurement_type = false;
@@ -344,6 +431,22 @@ static int pmsr_parse_peer(struct cfg80211_registered_device *rdev,
 				    "FTM: PD request type not supported by device");
 		return -EINVAL;
 	}
+
+	if (out->ftm.request_type == NL80211_PMSR_FTM_REQ_TYPE_NAN) {
+		if (!rdev->wiphy.pmsr_capa->ftm.type.nan_support) {
+			NL_SET_ERR_MSG_ATTR(info->extack,
+					    tb[NL80211_PMSR_PEER_ATTR_REQ_TYPE],
+					    "FTM: NAN ranging not supported by device");
+			return -EOPNOTSUPP;
+		}
+		if (wdev->iftype != NL80211_IFTYPE_NAN) {
+			NL_SET_ERR_MSG_ATTR(info->extack,
+					    tb[NL80211_PMSR_PEER_ATTR_REQ_TYPE],
+					    "FTM: NAN ranging requires a NAN interface");
+			return -EOPNOTSUPP;
+		}
+	}
+
 	/* reuse info->attrs */
 	memset(info->attrs, 0, sizeof(*info->attrs) * (NL80211_ATTR_MAX + 1));
 	err = nla_parse_nested_deprecated(info->attrs, NL80211_ATTR_MAX,
@@ -390,7 +493,12 @@ static int pmsr_parse_peer(struct cfg80211_registered_device *rdev,
 
 		switch (nla_type(treq)) {
 		case NL80211_PMSR_TYPE_FTM:
-			err = pmsr_parse_ftm(rdev, treq, out, info);
+			if (out->ftm.request_type ==
+			    NL80211_PMSR_FTM_REQ_TYPE_NAN)
+				err = pmsr_parse_ftm_nan(rdev, treq,
+							 out, info);
+			else
+				err = pmsr_parse_ftm(rdev, treq, out, info);
 			break;
 		default:
 			NL_SET_ERR_MSG_ATTR(info->extack, treq,
-- 
2.34.1

