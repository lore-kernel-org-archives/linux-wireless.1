Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804104;
	b=0FFAZyyx06+Hq1rn21Rb9mkvXAeEczm/gVPy7oMMn2J/TUVv9nKy8F9qfTKVjTCtSEd9
	 3pu3kZrysI88vzOuNoAme8tyUvGMPKBRjYxlmmpj19uLV8g3oLIHeuviju4zA5pcrU2Ur
	 j/UoGn2Dlvi/h7T29//QMn/rdG3lCBIfW8s44m545gR/fKqbNjnoGGFfOMFQ5+vP9t05G
	 8n3Dh9wrroF7UpeAABo4c6891CUQhsRRXS6QjrQJHpJ+Xjzvt/3NwkyvM/dh0YWBYmC55
	 7oigXCzXGRpKemmwa7bbo0PalOWF301ACPBCP044Fey5qB6ygvaW4yynD0HfzzXePGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ypGCQ9aa1InSPOrseWnm9VNdxYCrZxLtteh5K+NGAAs=;
	b=AmeHqEO/GmIf/qtitcfwyEkd9vWQUrnauzx6/SZp0fUuwhj/x+NGFgxk/wIFYmfbTXzX
	 NwmvhpB1xJSjRfdQnAMf3L0L9n5dBgYcWmoldrm540VLMeYssVJ8+S2huk+umh64xlF3J
	 hdXJm3NzM3f/mzq8YEg0sMaE0Ga06jCQcrVeMMggtnu4bWMbWG5FUocCbDU8tn4emhgXc
	 ErfpiLt/yusOaj80vM6gLqpJBKS3AdrTxzH+oFjAZoxdHOrUBCdNNwgankcUxmAGd5jGW
	 vY9wWyV1/z+rbhn8ulP5ucslbjIYe+0LUDZlPygNrJAgbsEsTUBcDRCRKoosTLxLE/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JADWMjsh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CxK3QW8G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D926606A330
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 08:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D926606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JADWMjsh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CxK3QW8G
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aS2h1111146
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 08:15:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ypGCQ9aa1InSPOrseWnm9VNdxYCrZxLtteh5K+NGAAs=; b=JADWMjshk09RaB/n
	xZ93ph77P81ea+8x9XHwKLZAXsK4r/QoBq4o6HbwhUIoY4qrSroV097eOwcWmOhH
	A//9cL4BhoVWKIFjmp8A/LhAhKUGQsIeomNHCeuWkfR3QCWtVmn8Yr7sKjo8yzcr
	siXVxxx7St1bL8MC4paMo53C9wFEAZ8SbULMl7B0jHM3KvvE/abflLf0DVTLmI0e
	fdapjlgQlzsn7a4SfXPFfj4mJZ5uAlg+G/RN1GmwJQOii9b1Exaoqw6EeaUJLZnt
	cLz9MU81mjA+MZXXZaJiXNDq4CNvAeSqPESFjGBfP5tL5r0f6d7XVT/7N29pCtFX
	MHXvgw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1ajyc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 08:15:03 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f052777c7cso11789505ad.0
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 00:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796804102; x=1797408902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypGCQ9aa1InSPOrseWnm9VNdxYCrZxLtteh5K+NGAAs=;
        b=CxK3QW8GyY12crhADhLB/TXNeshq5MNd6j8SF+0h903zQ3r+32bUiZP8t9EPhHqVK5
         j3jiaGs21844Exr1lQPtS419vHaXw5AHHHatkhjC0DUgYajE5DhD+GCpp3zQgmwi04N6
         ktigh5sxxfliu0uXb+pDQT3L8+PabkBhej7YovhSghBdecPbPktIp5hlQQPxweI3NxNI
         eIM63yh8ojVQA3IZN5GSyyJt1Cna/2jDmvCENsacq6fq0G5YXjcPAOA1KZJUw0AEDnpF
         sn05hseb/JeX47MgSSOn3f84PNmqI/JXP6O1jgy6466xmWHQcpOtKWCIrQeyY3wLWL9Y
         5kBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804102; x=1797408902;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypGCQ9aa1InSPOrseWnm9VNdxYCrZxLtteh5K+NGAAs=;
        b=jpHu8SHCqpLMYuFkMvFpxJd7MMdvi7ZX4YQA64g/KIAg35dejO0t4fOD/R0tstXKzm
         E8RoNWUy67qOoAEDNWRXwqT2kBCuZlctHjVgjp9x+FbU3QUZ/PkgYS3abXSFFHioKi2J
         PyrgBWbb42pLBoQQXADoREY8imHk2dGiDe6ElaZZwG84CMrqNCOe392IUX5cz5S3RLaS
         jJnDQD8j4G+ZvsfKe5fTN6iJ2gCoqWci3PL6KrcRcu2t8OXHnkvsiPa38Ibuw5Rzdoum
         idQg2mG1XamfdH/f5Ylq82OpoTNqdMpiCQw7pm2cwHQEgyhKZf8EU+Roa/XW3X8AZJ7u
         cIYA==
X-Forwarded-Encrypted: i=1; AL+hErGJg6GebrfMWxntVy6a5knrbC5+VOTAXaetbLyO9iEnjFExUphR+26a8SRZkoxP0nU74AOYjy/egTQc06rN1g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZNwJaYR4vgaR8tclkdL1t+ZyFBwfhLtX9OsdH+HlH1/PpUXHv
	S8F2t3/r5nHNJc2+WA8eJcS8S1WNEJzxZBEsvsyysjtw8htQmnnAaAJvnou0y14eJ9U6g70xyVJ
	d/gMozh4KlUR3sbRmbp85Hf4CUdBvqN2nXTwY8yUD5yOc1hGVTNS63KwIz47p3+YEITfv2/bKmE
	B93A==
X-Gm-Gg: AZFdTZcoS769S44nDA8M68F3tFEiwWX1wKODP/xU++LM0CoMO6v0Gl7avFFZ9Cd/ukA
	t4eVACaZKcacqwqNbK1cgkggY7GRkMeOyH/uSEojQOiK15RKiSq5mgP7+1t13ZHY4U60miUF0Jd
	e7iuPo3AGW1RRlUOFF+lere/1WTGlBEIYjidKkyvLGl/x6zLiPdV5wdu7gqYmvtBdYqoXGj2VKX
	1zESNlOYbKiRzCppTgHGJ5iLko8cC/k/IZD/xY9rdzMcTtBTqBMzr50HaTRBDGg+tcRpV7n7WCj
	gNVI79CRIc/Ys54Gvx0EcUaIdwgP6Mvq6n4G5dxR30xQEI7mDaoh1SaRT+Y8CwJtYG99ZPF+wBC
	F+sxOGPhXzc/yvE2Df/XehCD3UcR2FsrSTI74emJIGYuAXZ17lV7ZXGqimAoKuTXzMEeYV2Yi46
	1KvB467WcisLcaX2BgHjtFcQjFRRlJc6YPfKhwQcS7MLU=
X-Received: by 2002:a17:903:22c4:b0:2ed:472:b9d6 with SMTP id d9443c01a7336-2f42c34b5a6mr21694655ad.2.1796804101696;
        Wed, 09 Dec 2026 00:15:01 -0800 (PST)
X-Received: by 2002:a17:903:22c4:b0:2ed:472:b9d6 with SMTP id d9443c01a7336-2f42c34b5a6mr21694525ad.2.1796804101242;
        Wed, 09 Dec 2026 00:15:01 -0800 (PST)
Received: from [10.133.33.54] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm11044645ad.64.2026.12.09.00.14.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:15:00 -0800 (PST)
Message-ID: <fc6b6edf-e29b-4fd7-b781-ceed61a38bf2@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:14:57 +0800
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
Subject: Re: [PATCH ath-next 3/3] wifi: ath11k: apply regd synchronously and
 send channel list directly
To: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org
References: <20261209-ath11k-sync-regd-v1-3-c453e7e7bda4@oss.qualcomm.com>
 <6b1909ff.1f44ca38.52a88.0e3e@mx.google.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <6b1909ff.1f44ca38.52a88.0e3e@mx.google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: UNAbEXvvtW2k2IofnLkB0O6GNns9tLt4
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b190e07 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=byaT7E3P1y_U7q3BDlUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX/S30Jkqamk0u
 aXnBK4/vZjHwZ6xSEkk12QTwsSRI5E9bmiKVUUSm4G07YdijV/oZf7dArnzQxJdBPwbfH1QI3Yy
 PjP8OoMkAYoFFAq+Nhskpf5drvQAJcmUx7L2Si49ZAy+Wp3DfqMxOw2nANGVabH9W49rEkfUkdG
 v0czcnzBfKMYEYXVf3cV2mraMJq9ohiCXmLL1iLwgAhqXU8zklfasvPIvRFaCcJZXZBNyB/GtZ/
 gsqbg7kr0F8keESy9neGEJbSNFCGSV62+GWoUvSMPXrrJhIuFGSfSAR+q66eSKhjCuiIKa3HFjj
 2xgvFyYdwAlXQlc3zCmZJsVou11K99fyxN/H4Wpi859t3pqde0INfuLnaS7rr1NVAhu0Ys0UKA0
 0uLeqfGjJP48prTwQjMpVKEVZw7GLZE2T4YjkZNp0MbhrmJexqPq6JBkwyO1UvZ5iqV7ZPJxMI5
 Jj52bJFPx/Dpz0pL+dQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX9yCiBAg1/NZ6
 uXBV8bVLhJRcQOVB7NFw22poO1u4xdgzhCfRlZORIYK6GSlF9z/9PPwI2aQSGdq/J1UpJ8O0+aO
 HILPEP9+xlgP1CzUp1mBj8H/ds09YKY=
X-Proofpoint-GUID: UNAbEXvvtW2k2IofnLkB0O6GNns9tLt4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090029



On 12/9/2026 3:57 PM, Hangtian Zhu wrote:
> On 2026-12-09T01:57:06+00:00, Baochen Qiang <baochen.qiang@oss.qualcomm.com> wrote:
>> diff --git a/drivers/net/wireless/ath/ath12k/reg.c b/drivers/net/wireless/ath/ath12k/reg.c
>> index ac6051549268..0667fad4bb54 100644
>> --- a/drivers/net/wireless/ath/ath12k/reg.c
>> +++ b/drivers/net/wireless/ath/ath12k/reg.c
> hi Baochen, is this intentionally?

good catch! The change was intended for ath11k/reg.c however I chose the wrong file :(.
Will fix it.

>> @@ -3,7 +3,6 @@
>>   * Copyright (c) 2018-2021 The Linux Foundation. All rights reserved.
>>   * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>>   */
>> -#include <linux/rtnetlink.h>
>>  #include "core.h"
>>  #include "debug.h"
>>  #include "mac.h"
>>
>> -- 
>> 2.25.1
> 

