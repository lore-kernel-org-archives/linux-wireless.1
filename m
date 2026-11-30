Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057499;
	b=IDTe+hKSJbGnZ6YaMQKH+D3vpEQ3Z78eDSolgrktjVAEtB6Ta2AiiXeOqQHJEMPZ9gPN
	 4K9OHvn0hEAAnBsWtFku3M4J6pTdq8XoF422zy3ViXo7sRji82pn+iTF30xhwcm4TNszn
	 uFK7PsgMkjE3jou29N3C9WDroSRwOBv2slVdRQ6ybFRpyREusjZL6Hu7NHXAko4GBm4Rr
	 /LYiwPeL5ThzAERq4fu7J0Hu6A5lTwn0j9sqAZL2CfYXk1a8yXohmWA6glySAR3rEdz81
	 yY2q2hZmIpLKf+iQy4vSP1wXm8mlj0k4SQvYoBptpPrbPJCX6YM71k4lS75cZEWFN2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057499;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PdPeZXVKvBg2cfA9xJeXYplPNQ7ZZVXyOHzfGw0pZXM=;
	b=2hh2KBWd7NGN6No8NDLYqItYpGGCvHNBAriqZ463ijS9RnexMBfyG6ox8UagX+ItR0pR
	 2UuQEaE8qJ9pq9ONl7tIHVI39o5RCNsjMu8G4838e9ojnqUoI4I+AlcCcCq5Wx8P0t67i
	 ZFdaGb98rZ0aOeDmtcByeLMI5YYu8vAtsYVyJyLvzdlqinkQ6WMF96mqe4YDzJ5SHwb6l
	 vSq4XhyXJH4MuJNVkVS5lNvLhQCqmDAJM6oDYceOBTGrTe059dwYeaXwUecYTiWrOMO3I
	 Kf1owoUtHHF+RY1N8spiZXmZl7gQxmSxb3ykRg4ki+3wTDOG3TaSpG2j/ryMhZfS+MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTTBVpn4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9DkvFMj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2918F606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2918F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTTBVpn4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9DkvFMj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFk0XJ2556845
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PdPeZXVKvBg
	2cfA9xJeXYplPNQ7ZZVXyOHzfGw0pZXM=; b=YTTBVpn4rDLwhqWSXYJdQaWvyfh
	dOQPVkYBCi7xt77e66wRPD2rdOORlLw83y8XEBiHOr+aO/imxsX3WZHx6Sg8vDF0
	nh5GZF6OLVX62Gd3OXdDNFsexTPVpsRwk3uwGxWEQSr23wQ5TW2fFhAjyl9DPs7a
	lSwyg4iZv4Tr1QinpWppW15icYxGDcnS/zSxNd0X5DBUMICRWK14u9DkbjBi8o8c
	HU4OY/1x6S+gcabeIsUQni9bvTzFMpY5qSDfcwtZ07P3lTR/QZ/r3LzxtYOUp79p
	RiwTm6Xj6U6U8cztxzMhFcTGRL0w4BDMxkHFvu6QjWvDiG9jEYQ7+JLUidQ==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wft8eh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:38 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-863475627f7so7239489a34.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057497; x=1796662297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdPeZXVKvBg2cfA9xJeXYplPNQ7ZZVXyOHzfGw0pZXM=;
        b=C9DkvFMjiotFrMF1muHx8RcloVEl9S+up4Gei8T8iqLeYyfOC4/iRqAvO70ud6T6h2
         JlCPl5Jtf8FZMrFv0+5hVUCdLLwIr30Xniz+t4yF0zewjH1GnIgOmX0UJV6vxR+523ED
         rK9r8CvRpUyazBfp5rKAGe53W7zfdPNjr+Jur0baJXc83mP7DZY9jv/hNJrnsRGu+XMc
         bqI9f9QTed3ItFmQkINeCIp7c1AAVoUSH43z0d17ji9YjC+AvaKwG75WzrLArSB/Ha4t
         VXqSr07rojp1FTFrqfGaOjny4zN/NzvcS0MJQGyYR4HZKOV+IhFsAY6qCHCZCPrd+2bn
         9Tkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057497; x=1796662297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PdPeZXVKvBg2cfA9xJeXYplPNQ7ZZVXyOHzfGw0pZXM=;
        b=c3mFngzs1BMCcMygZblEjOfLoF8CIjte/MlkhVVm3/+mF2K8Us4tR+FKs6Ndu5GC/X
         cLMk8g1g/qe52EYxx/xnRHV9W1l+9R+bmMMAamUjjk4gjujhzzOgqr3f/MHidurBDRjK
         R54CUs0+pxe/p+OR3L38J2AC4rhRizJ/JvtMrLfTuQGVv3iMi0eUWc7CcYGkfXYbgDhR
         nJj8+e9DTjaQSGVYSxyOxGzeeFCSpNHYUqRODk/d6OSlDY8WZDEWasvAXPIxZox6E/x8
         4w5reTKcXhW0r330cvfSW+zx4zzqiSEJ9EUHSi0NF0GSIJtol0xY6Dsdz665Q+Vd0A42
         M5dg==
X-Gm-Message-State: APuU4Z9wUYI74mD3VGyuA0oDv6wTcINY6vPmu5nXnC66i3awPJXdSVcw
	DoIGNMGMqm8nkfZnqSZ0wdTWOVAkd2kD2GU1EY0D73x8XC2AJicUdtl/jSGDbWW5kOvW1ZLYSro
	Ji5YgyO1M8VK+uuxkkPForcZMUUTFZJuEIeSQqPjpiZA3oaoUxABPzTKLdDWprMvBx9TWXA==
X-Gm-Gg: AZFdTZeT9PePC2RIL9JdzH0cpkXhtVSuRdHvO6CCnOZH2YbySb8hf6m10TkiScadbSr
	LyNVEI3x3u4YnoGQDzbVOnIZuLAwO3/H2k+OIAd8blBqvJWxu1lZ/jd/JkysZuEba/q8Yau5/e3
	c/XtMoFZK7Dawr2gvvauifBsNGDNUk5TcehC0MPjEXRk36IWbQq0+VohFbvJl++nRn6fZ0cTs8U
	7QsNFAOjDitlOtXYWzkq6rrmAFj12zQhSd5mpz10nLd/sF6O2pE/uVVYiZX56Hm6+Z6M5vC9vrJ
	3H/RkWAs61NdvAH3pZEWWxo21ImZpR2eZYFg0+dVSvDaGIoMtuLwn6cfS8DpWiPNkI4PbTpWFz6
	379P9GdeItHGpbwlsEquZK0gXkiHu4F5XS0jmkjWcTX39zBStlf/YpRIWPD/MsrytUy6fqeJ+pa
	SIMni/WMV4L3A=
X-Received: by 2002:a05:6830:719f:b0:862:c3f1:633e with SMTP id 46e09a7af769-86315381da2mr36257705a34.1.1796057497424;
        Mon, 30 Nov 2026 08:51:37 -0800 (PST)
X-Received: by 2002:a05:6830:719f:b0:862:c3f1:633e with SMTP id 46e09a7af769-86315381da2mr36257670a34.1.1796057496967;
        Mon, 30 Nov 2026 08:51:36 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:36 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 04/21] wifi: nl80211/cfg80211: add NAN ranging FTM capability
Date: Mon, 30 Nov 2026 22:20:51 +0530
Message-Id: <20261130165108.3137042-5-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX3yIFHwVwTIkj
 UQQMnOuy6bUp8xqUZZD5dVYS3trkugRzmc2sCPosfUe4035i1YCDlpcJ1s7yNpVm5f9/PFwM7O0
 8bm8QyMoqS04fPnW5VgdnRqSPc9BqD0=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0da99a cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=tHaWkjuROnUFulaCi40A:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: X4f3OM4TRs4K0eToDTMHtQuOgGbFsjl1
X-Proofpoint-GUID: X4f3OM4TRs4K0eToDTMHtQuOgGbFsjl1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXyTPfwAQz7RNK
 R6+f1iZ/OzqwDsM0k2IF1/C2uMy/d5RlAiLpJuytg5BXC5Kp76rut7hsK0zqwNmFfYwYvVe6bG8
 pYbZlI+jROCkslASkWU+ikn7QATYh7IzdNgGwKqJnBIecmG8knyZvuFZJCi9mWikEPQaGvOARBc
 vhScJrlswkWPX5J2H2B6mIMAErQsQuhl7pA6TD0gRs4mlHp2+7BLE95EGjV7UNyV0cOcYVmf0HU
 eDIAuLNd11joOEC6ysSwi/qCtx1i2wlDyKl0PAYHWutalHzs2WofGXNA+OM7LCqX4plMdMoc1Zo
 lXlg6fIXugMOfle7aScfJBkgWzla7ToIZ68s37FWwWk/obPFQkpDfKd6H3H4xfiFJPmpNFQ1Gwp
 /k5nnwC9CF+5CorhrzXIpORuyrEo7Jmp0GY0oJg9BEAD+5zNzfchLla/isJxmXStSBTK+2Gym9q
 trgiOAM3E/XJl5rs2xw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

From: Kavita Kavita <kavita.kavita@oss.qualcomm.com>

Add NL80211_PMSR_FTM_TYPE_CAPA_ATTR_NAN_SUPPORT to the FTM type
capability enum so that userspace (e.g., wpa_supplicant) can query
whether the driver supports FTM-based ranging within a NAN Ranging
Session before initiating a NAN Ranging Request.

Add the corresponding nan_support bit to cfg80211_pmsr_capabilities
and include it in the capability advertisement in
nl80211_send_pmsr_ftm_capa(). NAN ranging always uses ASAP and a single
burst, independent of the generic ASAP capability.

Signed-off-by: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 6 +++++-
 include/uapi/linux/nl80211.h | 6 ++++++
 net/wireless/nl80211.c       | 8 +++++++-
 3 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 7609b79f71d6..4768dfcc95fe 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -6315,6 +6315,9 @@ cfg80211_get_iftype_ext_capa(struct wiphy *wiphy, enum nl80211_iftype type);
  * @ftm.type.pd_support: supports peer-to-peer ranging as mentioned in the
  *	specification "PR Implementation Consideration Draft 1.9 rev 1" where
  *	PD stands for proximity detection
+ * @ftm.type.nan_support: supports NAN ranging as defined in
+ *	the "Wi-Fi Aware Specification v4.0, clause 8". NAN ranging always uses
+ *	ASAP and a single burst, regardless of @ftm.asap.
  * @ftm.concurrent_ista_rsta_support: indicates if the device can
  *	simultaneously act as initiator and responder in a multi-peer
  *	measurement request. Only valid if @ftm.rsta_support is set.
@@ -6365,7 +6368,8 @@ struct cfg80211_pmsr_capabilities {
 		u32 min_allowed_ranging_interval_ntb;
 		struct {
 			u8 infra_support:1,
-			   pd_support:1;
+			   pd_support:1,
+			   nan_support:1;
 		} type;
 		u8 concurrent_ista_rsta_support:1;
 		u32 pd_preambles;
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index abc2d1ef7a50..b5f37c784d0f 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -8535,6 +8535,11 @@ enum nl80211_peer_measurement_ftm_capa {
  *	the device supports peer-to-peer ranging as mentioned in the
  *	specification "PR Implementation Consideration Draft 1.9 rev 1" where
  *	PD stands for proximity detection
+ * @NL80211_PMSR_FTM_TYPE_CAPA_ATTR_NAN_SUPPORT: flag attribute indicating
+ *	that the device supports NAN ranging between two NAN devices as defined
+ *	in the "Wi-Fi Aware Specification v4.0, clause 8". NAN ranging uses ASAP
+ *	and a single burst, irrespective of whether
+ *	%NL80211_PMSR_FTM_CAPA_ATTR_ASAP is advertised.
  *
  * @NUM_NL80211_PMSR_FTM_TYPE_CAPA_ATTR: internal
  * @NL80211_PMSR_FTM_TYPE_CAPA_ATTR_MAX: highest attribute number
@@ -8544,6 +8549,7 @@ enum nl80211_peer_measurement_ftm_type_capa {
 
 	NL80211_PMSR_FTM_TYPE_CAPA_ATTR_INFRA_SUPPORT,
 	NL80211_PMSR_FTM_TYPE_CAPA_ATTR_PD_SUPPORT,
+	NL80211_PMSR_FTM_TYPE_CAPA_ATTR_NAN_SUPPORT,
 
 	/* keep last */
 	NUM_NL80211_PMSR_FTM_TYPE_CAPA_ATTR,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 7b6e61d98b89..ac1c42726d2d 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -2793,7 +2793,8 @@ nl80211_send_pmsr_ftm_capa(const struct cfg80211_pmsr_capabilities *cap,
 			cap->ftm.min_allowed_ranging_interval_ntb))
 		return -ENOBUFS;
 
-	if (cap->ftm.type.infra_support || cap->ftm.type.pd_support) {
+	if (cap->ftm.type.infra_support || cap->ftm.type.pd_support ||
+	    cap->ftm.type.nan_support) {
 		struct nlattr *pd_caps;
 
 		pd_caps = nla_nest_start_noflag(msg,
@@ -2809,6 +2810,11 @@ nl80211_send_pmsr_ftm_capa(const struct cfg80211_pmsr_capabilities *cap,
 		    nla_put_flag(msg, NL80211_PMSR_FTM_TYPE_CAPA_ATTR_PD_SUPPORT))
 			return -ENOBUFS;
 
+		if (cap->ftm.type.nan_support &&
+		    nla_put_flag(msg,
+				 NL80211_PMSR_FTM_TYPE_CAPA_ATTR_NAN_SUPPORT))
+			return -ENOBUFS;
+
 		nla_nest_end(msg, pd_caps);
 	}
 
-- 
2.34.1

