Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057490;
	b=innqjW8D0a9MYWBeCKTJCOqH8TZTLS2Z1EvmpPYVyqtC78xMdj0HvtlVbPz006WT6ekG
	 CFMthFBXRMrPJIZIQNnwOTe2g65AszpoWhAQvN6muNUBZ/nSZBvZL+WtOOmdkKlsIAf4N
	 fVQVNXZWDSlV80LLQXwjR/ZQfkiFW+Ql9TxgRBhe+9jGf8teLQIwTK4rqpEZoi78ZDKwJ
	 R9IDOL1dq75YB6RKEJLRZ9Dz4D5kpv8mz1ROLU5BZDCxStiZGxoYVeoUFvth1hZw5Shk8
	 UHqAX07hnyB+MNqDVuo/vM/Ekv507EkSaBgdvuEsquDVOq6I/MWG/ewWbGArYOQZqdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N6CKZ46DfXHNO8eIWCZFQWFj5BW/+cZsCBjvYHsSVMk=;
	b=ZnQTdzBGdHdIXRM2szOgHh7ORVk19JBB3GnsoYsON6ntSxFgvOY1ULBlBrXiyn9s9i/Q
	 8zZIZQGWt9P2v2qzYLBdnJyGN5NcFWlyWB6Lkk+awHAkVmr2HG0ROG2em/FQ9Mey/dxKr
	 pesrGDDj/brmZPhH9+T13TSo2YOlPsa94j4d3r3RpB/FNOpEMNLoOdYPXFege9IhKiKHS
	 0hQ0+QCwy15as946oWWwRkb0iVu0iyUG5vFwNEFT1gS9cFs2YpXF2O52smwC0ixkVQukf
	 u7dUsDJMu84qz5CgnDiMCd64cwkjbylWLB5F02Ypnt0YJRnLMgBgIv9f1UunVKbVD3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RierX2y0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SedWzIbJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E21606A327
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E21606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RierX2y0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SedWzIbJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjvTW3449402
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=N6CKZ46DfXH
	NO8eIWCZFQWFj5BW/+cZsCBjvYHsSVMk=; b=RierX2y0/TkBThyvIRX1zer7t6g
	VJwPKydfzDzHN/yhUHz7IzVtXZa/aKB5MLF/N4YZU71foy76dOxk2oMO2WhyRGwd
	0PQ+HPB8X+SJiwZsp75kICKRhIB9JRdWoEZBTlOdQHdS2GAKV2aX1wC3i9tIyuBm
	PqCMH0qcTy0duuIbb5NSYHdHtpscadknfyzhybqMGLzJ5OAogHDPyhhSZ4RAz1oR
	s1pTcLaAcFmyHIsrz6sszjFGmLU49D8amxjY92aZApRk0iNYYRhDmcwnYkcaciRI
	SuVmvGCQAwzp3Z4gAt4bUPtg4myZUfejNegICmwh2BoZpazU232pmuBd60w==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud95rj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:29 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8632a144987so6336681a34.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057489; x=1796662289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N6CKZ46DfXHNO8eIWCZFQWFj5BW/+cZsCBjvYHsSVMk=;
        b=SedWzIbJjBKkPGV7OqzXu4lYXXngPOpdOzw2CxnnS/d667UJRvXC/rn7Grf5p8TbL/
         pjhdHzwNl6akLa5MSE4QJXbFeIYz6Tk39iLqyKrvaFIGKGzSjRteJ93VuBrX+r6KoydW
         RYNEzYHj6HEEpNV+lX18Eyyci+a5LH2cp8N2SXocQZMj0Y0hnSue7ZJI3/It3xocxnp9
         SuBKRvjoisoEAcNs2vdNTmN40j9HO1bJs+ZVaY4V16lUZx89/hHQsyofZouaQUWseSlZ
         zqCOu2+3l+IFc7XP/PLSSolsnUFN5ly9JaoYPWz/LdWZm7nsnd7oLFE3tww8uWih82uG
         ZM5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057489; x=1796662289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N6CKZ46DfXHNO8eIWCZFQWFj5BW/+cZsCBjvYHsSVMk=;
        b=lNQCZpLrJzYQUWqIkLyaZ7fRs938z74d/Ybdr7U49sKpTbhJv8fLm6jYK2IDntVGcm
         BeG3n3gZQ8QzEPFhWEzPPmJ+VXHPmpQPsUA1bzXW01K4w6UwazGUtOJ5NU8D5oA7z+NW
         c6SA9p+aef2EAUcMWiPHLRnOB7sVsFaJVmgDEJUz31BzU4Upbr8L+mGkVy1gRRIUL0mI
         Wi9e3NU8NmtEt7IgLEc2+e7zjn04snpDLeaW09m1+vuTEHPdg0xpaOvjXh+pFW6wVYR1
         Pk+tJhaPTZXCdp93HU9dj+AFuhoFpyGWUIq/TjSKgwGozC38HCIdspz8yZnBDldMYd2B
         tqng==
X-Gm-Message-State: APuU4Z96p3BkJ2asvsubfAyKTaXgY9+TI3HznrSJMvl2LCXBCxbVJeuU
	bmbwY+2JlcGsds9XnfnjgGgBb75cGNvHFmEVtdIetYBv6v+T0pgiYJ/gk+TyxLUIzivY89aQuxk
	/Fl9bvg1tjcNILnholUArrsyWeF6FAJSsU76nWUhAIGHVywBWaAGcGWfh/HLNtxYptrKPsQ==
X-Gm-Gg: AZFdTZePJFwpwj4zYiYTKNO5p98hHFuCJHbVDccY/GzFZQDX7scd7zzJdBoGz/pO9e9
	zWcqKBUyzpAhfpfubM9WUFOrXzg4C7m5dkMu4H4xjgbwkCTbDle38+GBmBdtvt42hkFwEnL826f
	qHajPxqfp4Zt8GFQO81NPc/vmzv45k5HzQBcrj3PcEeUcFhpNKLN7fd2QxGUXexe2xwQpfbe43v
	CGMRd9+lg3IfW7NnZN8knRyWeJcmh3DiUzERWFKo6tBNP/q6pS80oODlIgE1ogQVtM4KJUaCel8
	0Mehe9nC3AMpWE4P5Wvg2t4k6vmtTWGhRDEIB/YOLGzqQKISrt47VQ9F46Aou/BUlJTAhc81jy4
	4FsgMIeYBnZVrooajm0l5UbgkbJcBEaaI4s8HzvSacVVBAGmHckcWye+p+KN+6O31weZSTuZCv/
	sUBsZHGW/pNTU=
X-Received: by 2002:a05:6830:6411:b0:81f:8a6d:7b52 with SMTP id 46e09a7af769-8631593a1cdmr33727225a34.24.1796057488670;
        Mon, 30 Nov 2026 08:51:28 -0800 (PST)
X-Received: by 2002:a05:6830:6411:b0:81f:8a6d:7b52 with SMTP id 46e09a7af769-8631593a1cdmr33727208a34.24.1796057488247;
        Mon, 30 Nov 2026 08:51:28 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:28 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 01/21] wifi: nl80211: reject NAN function add/delete when Discovery Engine is in userspace
Date: Mon, 30 Nov 2026 22:20:48 +0530
Message-Id: <20261130165108.3137042-2-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX8D57wRhhpon6
 i4278dBq1VLpzbxosrh5DwbNNOSBDb/UgQQF+YT6pDqOFLXk5OjJkxmByVFvo3LmstIU3vX4oBO
 Tha57nnO0r8y2Va0p1qFUokn3hfeUfg=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0da991 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=LdyAoAVN-_wWoD_69XAA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX65FjwPQzVQKl
 hAGicf9ddjniSGZsZlNHGjzyuYlyisyy1eZeb+vmKuJTw8GgFyQcjo0RccDSFlOQu47wXOH+P2r
 YTOIS9VudZQhSnkW6O8eoigkPiQHsDsqb0sTyk0au3fDlKqqPZkbn7PPWFs4VliIbWzjUpiIL8/
 S4FNVkJzhPzsUUIKOfJoSftpZMQJiMMhbrz6QQ03Y7bcmuFDrnMSjnhok8W2jt+/ZeJVb9+4Epk
 ZKlCYzl2FO4UyhA9FVkZkKqLYvBLGiLYr/SE8+R/iVNl457scjyIY9yqYtX7E7SZ1B4qJ01Fu5+
 IjIHIRVZO4dUN2csL9TCq8WAizKbcZRlp/ohqTCez4nZ5J82VLervkS8SECnUTuuLIrWsIMW0ml
 WzZ6779p1zQt3VExfFf5lHZbaY5/aUmkp7M4DT62rkYSJf+lfK12yuSGWclRmCJsceWRWrR2b7q
 u3VJkajhv2l5HidAcrA==
X-Proofpoint-GUID: i54-hUmyMB4425OY_bLI0WZQoJt5USeX
X-Proofpoint-ORIG-GUID: i54-hUmyMB4425OY_bLI0WZQoJt5USeX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

If the driver advertises WIPHY_NAN_FLAGS_USERSPACE_DE, the NAN Discovery
Engine is not offloaded to the driver. Reject the request to add/delete a
NAN function in cfg80211.

Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 net/wireless/nl80211.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 8a5c9dd9d0db..7de50c9d98d1 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -17418,6 +17418,12 @@ static int nl80211_nan_add_func(struct sk_buff *skb,
 	if (!wdev_running(wdev))
 		return -ENOTCONN;
 
+	if (wdev->wiphy->nan_capa.flags & WIPHY_NAN_FLAGS_USERSPACE_DE) {
+		NL_SET_ERR_MSG(info->extack,
+			       "NAN Discovery Engine is in userspace");
+		return -EOPNOTSUPP;
+	}
+
 	if (!info->attrs[NL80211_ATTR_NAN_FUNC])
 		return -EINVAL;
 
@@ -17651,6 +17657,12 @@ static int nl80211_nan_del_func(struct sk_buff *skb,
 	if (!wdev_running(wdev))
 		return -ENOTCONN;
 
+	if (wdev->wiphy->nan_capa.flags & WIPHY_NAN_FLAGS_USERSPACE_DE) {
+		NL_SET_ERR_MSG(info->extack,
+			       "NAN Discovery Engine is in userspace");
+		return -EOPNOTSUPP;
+	}
+
 	if (!info->attrs[NL80211_ATTR_COOKIE])
 		return -EINVAL;
 
-- 
2.34.1

