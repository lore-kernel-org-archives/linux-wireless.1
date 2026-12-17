Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475130;
	b=GDgmZQFnlTY4ul562QFjAkH/LE9PS8aGs1mE9pYBjE0CVIT0IVobg2Xn8D7QQ/v8HDHl
	 wF9ZGwZ2+45L6wPn64qL1TrmiEhW1VnuA081AaxHEunmHfyEwxdhjV3YdQ37k3xGDoy9W
	 /xU7l1wfQXfhDjxp8aYQeF0mSFk39MCSqxnHGVYsNn9QFhnLllI1yYcK5ZdoTYfbTQQYy
	 NQu+eBLm0dUvRcdilyGg/7cLAP48PwATR3iYGmCVZuMilKk/snZfjP6JWSBwpRGVBgJKh
	 Y+JE2fK5LNx2vYZ38bRp3ImgZbGHbyzsdZ7RWHuCNr7Ntw8h/kNZIZzanMybdjcgjxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475130;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Cc:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uvqwALhbLJZvDqWyywFutZA/PamCK6D6T+82Uz8KAng=;
	b=dnXcU7p4wQLroY//1/nRKlcYE52l/mMgZHGNdCyGMjQA7C56QEZgU8n7hzTuUv0n5+yp
	 S8KTjlDIvcvU2gMpq3JqjFuBHC0H64wCjidlM7hJPp5ZcvrtPpDIT7VBb5CFKCFUZzA/W
	 jvmTlu5O/QhZgkv72lYwSnE8Ax32YsdR2TBKqYJZSB2cSL9A2wASjR+5ZoWQrQcxVyd0v
	 5Nvnt2SqdVaSOy0nbUD2WSevJ1zNV4IKQCJ5yrmEkDyV4hnc/BD6aPk2iy6oH9pTaWC0j
	 Hys3pm5paGzWNuF3U/Gm+UI27lgm2vRQOihS7KFxTg/F6ot0SQRKj69mNdZmWHBYxow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYvDm2Ko;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EajRQo1m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676ED606A320
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 02:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676ED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYvDm2Ko;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EajRQo1m
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtxVT1747332
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 02:38:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uvqwALhbLJZvDqWyywFutZA/PamCK6D6T+82Uz8KAng=; b=pYvDm2KoSaM8ixwx
	7ScFQOMf51X+YquMm1n31FnYUP42QCTKhH9aevpJtX68+f6Z0rBU0klXqAuUGA6M
	nGFXwFrrVVuIgw/MA75zgPi6O2qrvJKszfsZu5M5bz6uCeYj5HITbyMcV0CKdxJX
	XyfF4jI4sT5T09e8DsY/x9jMmEMB60w7mi5S71krWpC7Lnfid4Ilckxxo2syksmA
	CqueTX1b9QHbxw87+kdiGP2QW/iUtFy2JSQJ17ui4Opu6DTaSxCgyvDHq5RP67KI
	YzslzF6o0CTXAgzs9yaroFTJnd7IM2Beiq5fOy21AgKjQ6nHDW14AAmZl8NdEz0L
	jkOGcQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsukkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 02:38:49 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so208901a91.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 18:38:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797475129; x=1798079929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvqwALhbLJZvDqWyywFutZA/PamCK6D6T+82Uz8KAng=;
        b=EajRQo1mw3FilStLjdhTjdOqB+Rx5L7SL6xcbO7Mubne8g7KlLXTKXujfC6546D4Jv
         r6bwtS+a9a20bHtSHuBmR5h5uSUetcVzQakvVY6toXpSXk+8Nfo+ye8SLhGyp4v+INTd
         6UE+nuVpPr+gdcSauxiOOkUUUe9S7cFeGRbuFTodrHLT9QZqHH2DNMTTJzR99onh9SA9
         oU9gLYpVPnCzXFw63dvZ+Rh220w5ERpfRj5cZ6X6XylXzSaGod8p4saYjDUnFaDmgaFk
         kiUkBaDIIUldRS71Ldd3wTzFs+/pewG4ZT/OYNIA/8NpAAf7dXFMASQTEpLO6Mqg1wQQ
         WW2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475129; x=1798079929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uvqwALhbLJZvDqWyywFutZA/PamCK6D6T+82Uz8KAng=;
        b=NMClC0x4gCl9bwDyTAi+HMYTGliOImJ7O8v3/RT1LrEo5TK/8HtofMAwsJr9M2rSsJ
         D59r9Pt/sJaTT+iTQ9RzAAkMs6oV69e/SzuM4L6wMe6/OybaQXB7aoMZtJT4lZV81YKf
         70jfBwKW8267qR+F1OrxDP9FSgErGcEvjVKwWvNKeBMVy5PM/Wc5m1g05K46Gruajsdn
         0XGcbEEnZ5Jxr2nwur4otGlPAnenSl3sIr8ngKeUfg/McG1mJ8hZJj/dDsRC+Kx3MJz+
         Bqi5ibxHT2//DSqf7LWEByuNUW6CWgGSYumzXZaHBhUvnCZPYkdTPAY/HeRqIEr3Sgu8
         2VJQ==
X-Forwarded-Encrypted: i=1; AL+hErF2XVEBeaYFyjV1g0v0qSG33UA2Be9ohhVi8MtEJC/Lzit5UlIQ5NnHHCRCOg4bbhINiT6DoAnCvQ71yBFo0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUAK1s1ABfRuJwm3jBeP1QNnMcarV7MsmnNaqE48gjUPZFc+gR
	U8wPtsplep8t47fMkjt1bX09HJEzs5JQQqSqmJBo+a8LpC0vlxFzpAeZSRt6PB4LyT491imOSHK
	UlAGVkd95G+wzCPxukdDRubBtvNmfS2mEjEQUm+DLWvkbwV9n5+mTSvqH89TT+A2RN15niw==
X-Gm-Gg: AZFdTZdjDV2NjXd6nhAv/WJ5PJUEwCXXi5bnf2dLoZMfet8RaAk95G1xnWO/IZbkDqH
	3Yb0VTS1SEDbvIGHqQs90AkNjHQs3gcRCtGt8/HFlaanx8BzFCLoABnJW3E4MMJZTB87/0eblGa
	X4MVBJJc7oBBC9U5gkr19zQY85THY6XZltloSOpnDK+GR51th1rXvDPnGmGVwca3TyyQzYICEZ6
	ER7n9wB3KCfvEx7TgC221/aXw8M/8OMbu46hMezt3yALGhBSCZXtJm+qZ+6dS7jYCzPtbjnArsC
	x0G64sGV+UTiIx5o5YT8hNjOnoikaih//sg9veu29LipEfg5Kh4YgVgP8PKJexmTRQo/sCSIejo
	u5AM69Zr9yU3dJ3BxM5CTju/skHvKWgCfzUYH3eBKWrgkMB8NJe2VZEA7vn78WpQH2NadMBT8ld
	o4TCKsraA72CgtnVEPD09aRxgj43hS
X-Received: by 2002:a17:90b:1f8f:b0:3b9:6bf0:871d with SMTP id 98e67ed59e1d1-3b96f59da5bmr261425a91.8.1797475128647;
        Wed, 16 Dec 2026 18:38:48 -0800 (PST)
X-Received: by 2002:a17:90b:1f8f:b0:3b9:6bf0:871d with SMTP id 98e67ed59e1d1-3b96f59da5bmr261377a91.8.1797475127763;
        Wed, 16 Dec 2026 18:38:47 -0800 (PST)
Received: from [10.152.204.133] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm6439470a91.1.2026.12.16.18.38.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 18:38:47 -0800 (PST)
Message-ID: <3364b19e-bccb-48ab-be01-81bd1c9f620a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 08:08:44 +0530
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: karthikeyan.periyasamy@oss.qualcomm.com, linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid direct reference with
 ath12k_ar_to_hw()
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>, ath12k@lists.infradead.org
References: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
 <5ce2b7a5-6d71-4fed-999f-0d9551c1da28@oss.qualcomm.com>
Content-Language: en-US
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
In-Reply-To: <5ce2b7a5-6d71-4fed-999f-0d9551c1da28@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b234b39 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=atYUrcAVGwnhDjCoApcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 2T_eugwvt7ggjrZHh6wNS9yYZLu3l1qv
X-Proofpoint-ORIG-GUID: 2T_eugwvt7ggjrZHh6wNS9yYZLu3l1qv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMCBTYWx0ZWRfX8bg0PoVLfT5K
 OcQgzqoH+2dPS/zFz8QdqT4bgIGSJLLLjHvDZGPpVjFlcKMrQH+L92uHCtU7wGQnK8JNY4UBVMJ
 vSuzzRCjYc2spWc/70bGpuuqv4+80l5LxBEonr0goDgqrPnQ+uxpwDoe1SVcUsrac+GN0H9QvpS
 dc/lSBvtbun54Z8p8GLVMLXTLP3FvDjR9o6/cahLhCfv8rwxXTl3LofIXh9jS+8e/DBijht8TZW
 iqhoEYh187A2so8hMojrQJGsEg71pj31FKuWvQ0f2F9RMnomDAWRUOQxjfhv5SDv4MofOC81b/r
 VB+RT+5jaPdAMtIJzfaG4+Bm+BcRSv2nFdw8VQujLPLYiVE3kHqPvl7XIB6qNndI/l6ONvZU9hk
 5MA8DX+cnlHAx+izbGIa/mfiED+7s3QM4EoMN0ojw6kkV6iPC9VcLh/8dHKb4WAyZP33+1OiOo1
 43YrCMS22UJ+KhkqAGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMCBTYWx0ZWRfX5feJjB1FMzwO
 15NamuxbLNpcAIzAhtRg7W4FvC7v4Rki3mW3pV5bksAVdMLX6kU8MHyDI8kU50GFG1dwR7z0eOj
 YYfgah+Nbvz+9shKr4QvocWCGUyP0aw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170010




On 12/17/2026 2:08 AM, Jeff Johnson wrote:
> On 12/11/2026 7:19 PM, Karthikeyan Periyasamy wrote:
>> Currently, the ieee80211_hw object (hw) is accessed with multiple direct
>> references from the ath12k radio object (ar). Use the existing
>> ath12k_ar_to_hw() helper to avoid these multiple direct references.
>>
>> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
>>
>> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
>> ---
>>   drivers/net/wireless/ath/ath12k/debugfs.c  |  4 ++--
>>   drivers/net/wireless/ath/ath12k/dp.c       |  2 +-
>>   drivers/net/wireless/ath/ath12k/mac.c      |  9 +++++----
> 
> my review agent notes in __ath12k_mac_scan_finish() there is an unmodified
> chain with an open coded version of ath12k_ar_to_hw():
> 		wiphy_work_queue(ar->ah->hw->wiphy, &ar->scan.vdev_clean_wk);
> 
> that function has a local hw so could just be (hw->wiphy, ...)
> 
> perhaps fix that in a separate patch since I already pulled this one into my
> pending branch :)

This cleanup done in the below patch
"[PATCH ath-next] wifi: ath12k: Avoid unnecessary reference of hw object 
from ath12k radio object"

> 
>>   drivers/net/wireless/ath/ath12k/testmode.c |  6 +++---
>>   drivers/net/wireless/ath/ath12k/thermal.c  | 11 +++++++----
>>   drivers/net/wireless/ath/ath12k/wow.c      |  3 ++-
>>   6 files changed, 20 insertions(+), 15 deletions(-)

-- 
Karthikeyan Periyasamy
--
கார்த்திகேயன் பெரியசாமி

