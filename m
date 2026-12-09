Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803075;
	b=uI8LMYfwmtkYy2ZD2hKgiD+8K65QhJuxRZOZVgYnH5PZCa0J46DOeoyLBuywluIW815l
	 igFfO4wITZD2HCt4g6GwRbHHUsQNYECLvIFiifMq7CwUsDm0VgWdAzi2DEO6HEcRfrS+C
	 LWlvuPYwnV6cYSnUh3PxxJwJQJ+e0pDQvSmJAEpiHg4eW+QaDZLBlUR+p2g61KChL9rz3
	 oQW0vnUJHDc0HFHywsz80btVqEbWxg5l7WsOcWx2TiFCIudBrTVEIlEBnFj7RjqrMCn8d
	 JGkw6PESYY8fCcCLocnaQDVCD1wiKOHDTPUFoJv0e9dApZJfb+zvkvL/m0GzDMEchrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:From:To:Cc:Subject:In-Reply-To:References:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qyT0xR9qSS2xJoA06ZhaFXSsTNdXqcHbHlgvpGSshXo=;
	b=DW+X2sG+h8v+2/A06fyTnuUj29eMOKlmDNH5xi6oCJ3A1Asntbnq4g4NNl1w0buada+F
	 LzYJJv5f6VcOSSC+ZXJga3MUprBX9pcJWsKf0DiPCPcA2M7Y2dKW5pD1vu9rNAArmC+f3
	 GINzc6Z4XoX0yf8o71pKyAb4E3irg0Sufxl1gDDtTIrYtEQzShMdtuWN/ml83wZ8vPqHQ
	 fL1ymgSfhVu7avkg9Ia/iVRhlaevCWC7gfVIIC034JwM8TSYysIpoIYaDJbneBL30Ic/O
	 RjpHCulX/odRlRJsEs5yD4qtYMWWOps5YFernIKB/1HeIv+qHIfV7EHQ1fT8sHrJ5Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5iFykXf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2Ov73VE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DA3606A32D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 07:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DA3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5iFykXf;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2Ov73VE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aYiA709068
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 07:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=qyT0xR9qSS2xJoA06ZhaFXSsTNdXqcHbHlgvpGSshXo=; b=O5
	iFykXfCmPGiab3AngoAzTmc8Nnu7LE9KeNzCpW3IF9qE95OANyJvsBFsd0ycp18n
	nJM/oiM3NBwNaz/uxlD/4B982kXxlXNKtXM9NbZT3KHaPr9CmXopjqTHyakZf3lk
	gVQHMUWbUFb/cjXu7VCaolX3wAa7EUFKCBaikEji46QUhQjtSBfGL5L/AzfNOfW/
	IsBFGhOBuD7X+0QtdgXH2RYCgV4J6kb4RVo4qKJrxfGcWNDRK3A+ZT/BjbOI9PEy
	UunZfW1GKFtpcEZejM/QkwgkdngySR+109PCw50dTUoedHzso7HI0cqZykJdaUMC
	bk205j7Or+lhypE+r8sg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh928xx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 07:57:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2edd25534afso6630915ad.2
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 23:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803073; x=1797407873; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qyT0xR9qSS2xJoA06ZhaFXSsTNdXqcHbHlgvpGSshXo=;
        b=K2Ov73VEQlPwQDIWRxY3/V/fvfwqbP7c2mIchU+peTRM/hX9Ys5hg6yDDedfQLhbEH
         xyEIGnN6/OakOg18QPSX8KPRCSeI+8tNIVW/+C4k7YtlfUtcNTgtJQ7nqzB0ehnI8Fcc
         BvCtUh61vxEzW+3YJNk1Ityx002BkkC0t1WpNhkdnsz3jj5axsBm9rHblT4uxcvM0wcQ
         RbCGMmbOWQE4y1xmN/JV/YSNEqfNT8z82dA6ZAxJTSIrdKHFzjQhXjhK3133IFdxhJTG
         CDW6vAo5QaP1QLAEU9HT0sCZvPt37v3f+Fa3epxLyVW6VOKs3ogqoJ4OA+DdCq1YdtdL
         kRwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803073; x=1797407873;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyT0xR9qSS2xJoA06ZhaFXSsTNdXqcHbHlgvpGSshXo=;
        b=auctSEiBTqXMSGFb9lQiwD2q0fGMybhe6JX+MXFIqM761BRWH9r4EZ06imXX9MZDNy
         iWab6QA2jzJ2QPlCDRFXIhnotFDz9s3vyPQOybUjjFFzjNJV2swuOkxcYKbk0rxiqSOi
         OyZ/AqsYG1XnkmnOYVtESqFsomWY9l+5O9v5RT36C/Hqc1ds4E4mH9G8SDNSmGne1KpO
         02Kf9BOv5+ysGtuqSBoTXr0rMQ21RrzvA8gH6DCUUDiIKaeyspHvoRvnegkh2LvXBbYQ
         12qmQrfiMJ4Ai8PJDwmh8+bNmk4k4jFCSeXIGQZjYJ6D1f+ljEGkhN4Q0CEsUM1iaOSg
         5Diw==
X-Forwarded-Encrypted: i=1; AL+hErHAXmyKk3fSzAPxQ47vXhiNYgOd8/+HvHxCf0NfIOqoMKwH3xYdWVF1WdLGokZbn37JfBIOD3DSDZWNBT7Y1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFsxuDgHjSFeTCNHLq9LYnsd/SnbzW2DsB7AZtEXeqKj7YbMVjs
	SBV/7fCab8j5+OpQ1kM40qi8K15bVG2UXFJjIDhTPtNLpDjiCpzPaXIwlOSbFzof1S08KYQtJ5r
	td8SOEDpAXLScZU5ehIaU4Ty2r3lrKDI7M5diSYysMh+SKWHpuCcMLju8VO5Ae5V8AP4kbg==
X-Gm-Gg: AZFdTZfVcgMkue1sSgvmFrve/h01v/FPiVnW2AguI5nEGU4GxIclXsF2KVLvSen1jqE
	xfrsqUhO/ZLFkTAQFvE5QqFMbewynKYr/Us8F6D2HAAZdS1QVy2BINGbRdRjmhTgXyXcOV9mAgI
	wvExw/LrYI4ZW4vdYolW6x6WMuuaSMS4vNa+/4QpbPCM2bxzfQAz2AVstfSJkyvs8rHWvYCR/8v
	ADY/jlnRxwUd6Q8VZ46zXX+z2Xsp785zZBKbabKh9cYm1qpTZ7OUBLM12WmzLfKQhQ8uLXFzada
	TdjBFJi4RJkpetmmwb125wIT2FmmPkWdWO4Zzv6COwxx8mq6lGNF0z8itkYa6hveYA2sSXQit0j
	PpwrYQk3v5iBHtZqBM9j1Y1KX3upWIb2enBQ=
X-Received: by 2002:a17:902:c946:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f42c348f3amr23104925ad.4.1796803072710;
        Tue, 08 Dec 2026 23:57:52 -0800 (PST)
X-Received: by 2002:a17:902:c946:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f42c348f3amr23104765ad.4.1796803072149;
        Tue, 08 Dec 2026 23:57:52 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm10865775ad.30.2026.12.08.23.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:57:51 -0800 (PST)
Message-ID: <6b1909ff.1f44ca38.52a88.0e3e@mx.google.com>
Date: Tue, 08 Dec 2026 23:57:51 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: baochen.qiang@oss.qualcomm.com
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org
Subject: Re: [PATCH ath-next 3/3] wifi: ath11k: apply regd synchronously and
 send channel list directly
In-Reply-To: <20261209-ath11k-sync-regd-v1-3-c453e7e7bda4@oss.qualcomm.com>
References: <20261209-ath11k-sync-regd-v1-3-c453e7e7bda4@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b190a01 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=BVzMcxKhgLSKOTo5WVAA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX+7Kwm02cIaxx
 b92N/aOpnq2MTLsLQyXAX07CrueGVoXVHcxt6QulINQz9Ekee5Mm4bSJIG4PP3JNfVd39vuFTgG
 gezezkmYFnEizjx2gHFgn28rSsVaja7Jbf/16rKYmBzyad9ApI7maYM/VfBiymMuWmsaxaJ8wdZ
 vabhwatu8KgPxLiVKxasG1W3meooXn9MMs8NiygxyDfwy9cnwQThAn70IIL2yEWumDYriICpuVN
 4UfkIZvHXfPvf6hfzGHJ/K9nHnxsNL48i2y2ComPqcHfc93lrxk6z2lxF+bSMQSIQCK4VFV8sfe
 A+ecAEJro68VONZynCL0mbYsoCmPPgkgkQFw/c/x8jY9xlASpggJcGw/xIfihlQVDOymJ+yNXaE
 eiVtVajqqYsCCw98cq8rTWKliUzC43Hl8QtAoQKKo+xpIQ+J6XK8WI5AczTJ4dyQKZecdhqJF4u
 RzNKvua86+AfXOnJHxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX82UUWAYU1zbL
 6ey8BIluZFH+pcE2nnmRAXXeEus+uyolGwUkn/IPxUwZhBFb2o6Z1CpmU/rGOU45hHfxJhSG1Wi
 RP/tNLnyjdxZMppcYLHCfTsyDeZQ1Y4=
X-Proofpoint-ORIG-GUID: K4b8fmXvgayesgiXuWtEBeZI7R3uk4ZX
X-Proofpoint-GUID: K4b8fmXvgayesgiXuWtEBeZI7R3uk4ZX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090028
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list


On 2026-12-09T01:57:06+00:00, Baochen Qiang <baochen.qiang@oss.qualcomm.com> wrote:
> diff --git a/drivers/net/wireless/ath/ath12k/reg.c b/drivers/net/wireless/ath/ath12k/reg.c
> index ac6051549268..0667fad4bb54 100644
> --- a/drivers/net/wireless/ath/ath12k/reg.c
> +++ b/drivers/net/wireless/ath/ath12k/reg.c
hi Baochen, is this intentionally?
> @@ -3,7 +3,6 @@
>   * Copyright (c) 2018-2021 The Linux Foundation. All rights reserved.
>   * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>   */
> -#include <linux/rtnetlink.h>
>  #include "core.h"
>  #include "debug.h"
>  #include "mac.h"
>
> -- 
> 2.25.1

