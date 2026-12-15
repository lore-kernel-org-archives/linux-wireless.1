Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311904;
	b=PHk8M5Cc9UY02pLjQE1vggOWKH7eOsy+l5ZT7Rbx/KVERNjP/YWfJOAFbjfVlig5TGwf
	 h/WaTiozf1L0zCeqqRE9KVEXncTWeby0i11gLwn05vVM29IPxvamEVWt5yx9cG12UmrI7
	 JTjc41eoCqyx0fDcRtQx19pnX6dAiuYHrYO07gPPqpQ/lItgC6MdmR2fCTnQiXWvywDpr
	 y3Xz4O0/RjCXaD1A+hLle39D3P4HFbcLp8Pqui9rvKkzNLrVCoBhhBScX7vjSQf/Bsyvl
	 T80EN1oCI9ofZWms07wATSM9KUx9YcPa8xUyOKaNdZ0MyKFAh5XT/jvU8EZc4kWMM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wpQofYcCrkoO+3yjFeoHSffL4N/v+JxsrcW+mvkZ6lI=;
	b=Zhk5nYGD+6f4VY2IVisbylQ/BuJdMtMtDY5O7wu7zvwe15nMZAWoaw3dxjBjHyFhTRwD
	 FwnC5Qg5BS4M7uxh4JTRoqoOol9X4G3ZPYR9apWrBxGSXzyie+H87xWx7EZG80d/hF1HD
	 Qpw9qSNc5IbjEJ0pOKtPl+VA/M/IZm0hgILXTwDxSqtGefeT6ufdmMWYTUOuE+rVIxNpZ
	 QA1fHWWvCKBZBX/nJzrc0zpZ2KXnyIx5/4Q4ZitKFhBbP+Tg3vMxIUyRPMEiD9KgVO7vN
	 AMdMiKrIOqJR4LckkyrpVOxJbc5a0NsMmyUtQ8UGXIxxge5nyT/HkZ866GEKv+76wTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiDFeqLF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GEFb/ML4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7551606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7551606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiDFeqLF;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GEFb/ML4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G68O4125708
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wpQofYcCrkoO+3yjFeoHSffL4N/v+JxsrcW+mvkZ6lI=; b=oiDFeqLFqcoKHnZX
	7VP4QF4LheKslhTr3RUqNzr6egxtvVeWh80TqZfEHZYxUs1TRIoZon1OD+Rez8qN
	OakqbodJ/Hn4KG7Q6OkeEi/nxQh/1UYMTTOVzP9clrFPHqHKm0IHPSonKuMOZBfD
	4/vF3jCDSN6/REPCgIcM4COExB5DUNpNr+sN7R0NBqr35XDX2p+k4rurFuInL3xi
	xzq3X1I+dNExy4bHj9wkb+xkIkqnULHouYeRF5VetDk/0649pZl3uLl8m4bP86JA
	StAZ41Sk6JXPKpzdPrkwvMIZzPUEQW8INhyZW2wJt37uZq/ZppyMQJlakedWUk6k
	HtTZjw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf0w8k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:18:22 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso346547b3a.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797311902; x=1797916702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wpQofYcCrkoO+3yjFeoHSffL4N/v+JxsrcW+mvkZ6lI=;
        b=GEFb/ML4IlfYBwOWCqgf8MMh/x1BNkgBB8NyiUPoYCkF9ePO9lzbDwclmq0jp579Fi
         ov1ZtfjwY+rOqPjVX+t/X4IxHbo3RuodHcpi3rbaojG2AirjK8FvmhetjtX5TlyXki8H
         i0CO+Fv5OhOsjxrpZTIt2K7f0K8IrUubiFVgL9Z45ALAXGjJzIlNixuIea9gb7OvWiD7
         fQ73dM1vdqAi/v4GGe7QAK/L0GhncAHqgkUwNe51Mc3S3QTWNNsJeOu26rlZdyIMzIHS
         BAr1R6GydpYknRZktAe+EtDmcOZKyNTbjJklwU10fRbosmRxZv0W4h7OXsMbBd3o8tMx
         pp/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311902; x=1797916702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wpQofYcCrkoO+3yjFeoHSffL4N/v+JxsrcW+mvkZ6lI=;
        b=Nfopn4lll/xGkqqqf5rg2UbADphmiDAH4od0USX27w/aVKj7xsduNnz4dIT9XfwdhJ
         0igMPYOoyLGxdef0wYfy1IonwfvbzDADDPF3uVMKekjQLoIXh+zA87VTo7Q3MH5Xm35X
         MgBVC/jCLfRA+iOsDSQ0Ep1MZeJBvW3YT8V6m6xrlgXZjjCNyJKkjGNJbTURLUKDsEqM
         u+shnh2RDobQiifMBJh8YQ+HZh6s7reP5V8CFEcRxxmbLAu4hP7SBDUviD8TI+GEgAFw
         U4ak0M6w9fqS0eX06+8aTL9gmXEZl1Vn99sM/RubuD/2/cKl7MZUxY4H9/0JDslNYjCP
         yFcA==
X-Gm-Message-State: AB4q+uGswSTknTmkeHVb3AT4dbmNn18DG3qxYlKBvHxOPuMkl4zZFxkc
	aBe1fFgXYnpVFAKqiiW/PHb0B/o6O4z8QJ54Un7PCtGBbMx4P/9c67I2ti3XcapYHFswVsparHQ
	NOTlFUBqGLYqxzZjlZY1j+BmibZO1YLZly1F9wJlyZJnPXDsrtv3xpUAlrNGYMdz0SDedwg==
X-Gm-Gg: AZFdTZeCRThV11GYrExZV9RnMtUsgmYhsaGT579jGK5hhmgbXyyv2hp8BKAcaNVZdCP
	olEsmRPEZ/SK282yY0hs6lSRQc4Y5ydB3t9iKhUTvMbS5XihYdhZpy9zE718tRHEPnEJefmmKbM
	N+GzzINopxgKNw16sd8Mndv5TMzhchDNYISeTNQwQ72BFBYZXl4pRjiE0tJR00bS6v/O40VRBs6
	AHK2QW38MqeF602nObOSZ//r+hY9KV0cd+jhW38XR7uSzZ/XnGIFHtP+eMzgIeM/ShAqXPrS3Lf
	QTetX3nQrIQfLkyO9n4vjg8MC9yp3zYQa9pDxZ+uQBMEqEWgMxiUqcHhL/ffFKzWSOLqJsbUAD2
	ZpeF9+ec9kBODJA6pslYqiL2fjZafmfKPA+AwT0k9TTI2Q0b8h3DKhrYt3bw8z9DiQ7x2+6tVqE
	GhUt7RdZ75MZEn6MVzQxeK2qWPJRyW+zpF
X-Received: by 2002:a05:6a00:4513:b0:8e1:1eeb:fe95 with SMTP id d2e1a72fcca58-8e9e9dee367mr6638429b3a.19.1797311901909;
        Mon, 14 Dec 2026 21:18:21 -0800 (PST)
X-Received: by 2002:a05:6a00:4513:b0:8e1:1eeb:fe95 with SMTP id d2e1a72fcca58-8e9e9dee367mr6638413b3a.19.1797311901406;
        Mon, 14 Dec 2026 21:18:21 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608bf89sm634003b3a.1.2026.12.14.21.18.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:18:21 -0800 (PST)
Message-ID: <6e3666d8-03e2-41c8-b2a2-4c3fdabe11a9@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:48:17 +0530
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
Subject: Re: [PATCH ath-next 0/4] wifi: ath12k: fix DP and MLO initialization
 error paths
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20cd9e cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=uNjrExhmF25XV3HYX-EA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: pn9pVCS9lyM4b4xwCd2RlzJARmwwW36b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMCBTYWx0ZWRfX5c8VtJN6uUJI
 eyF5O1xIAeR/mZvoiHgCwYleTw+53PzuV5vzVBYLe0aOPdVgp0OKk+t0r0xG87HDOImvH176Zd5
 /RHnjmkLzcvPbsF97W2tNTkB8VGHv6a2kwdDZiAxmg3VdUFZLHVHBpgcJokwOfKXwLVjqqVYpKB
 GlCxfnB4WXZGL+mkM7qargrhZ07q9t4hyHsqKPgrODc28U3unN4e9VQ8o4r1TGl5unwc2VFuxdO
 eHLxYErgySS2d2s6Pian7dXp0BjP4AKg+6AfBEEIpzI60QeyLD70pF4dETtoQNyKmF88CtCRt03
 ZllAkccydetJcgzY66dNn7WjCINuKm0k/kBhP80nedimVvRKr5OgDqn6wAXvdPA3EeP7GTG2aTg
 cB43mn7EOqjc40qKgrloDEiJ7sU7M2zDAmbkRwO6ARPKWgp89aqQKYmRrpGaUZf8QBbyugUblVG
 r0JbaR1YjQ219EYdoMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMCBTYWx0ZWRfX2PF6EzGW5Jmc
 47OPrUV+Agqy8jigLInZs7m3iwJH3hXyt3+CZXN1pWXeD51/TdVowrbfUYeKK9GsMqptsc/+1W1
 qSf4EiGDuDRNjnjOA5fCFyAYE+gNQPQ=
X-Proofpoint-ORIG-GUID: pn9pVCS9lyM4b4xwCd2RlzJARmwwW36b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150020



On 14-12-2026 22:33, P Praneesh wrote:
> Simplify the WBM link descriptor helpers, then fix DP and MLO
> initialization error paths before the DP and HAL architecture
> refactoring.
> 
> Reject initial RX buffer setup when replenishment posts no buffers,
> while allowing a partially populated ring. This prevents initialization
> from reporting success with an empty RX buffer ring after allocation
> or DMA mapping failure.
> 
> Release the previously allocated WBM idle ring when link-descriptor
> setup fails. Keep idle-ring cleanup separate from descriptor cleanup,
> and call both helpers during normal teardown and later setup failures.
> 
> If MAC MLO setup fails after earlier radios have been configured,
> unwind successful radios in the current instance before entering the
> shared error path. That path tears down earlier hardware instances
> while preserving the original setup error.
> 
> P Praneesh (4):
>    wifi: ath12k: fail RX setup when no buffers are replenished
>    wifi: ath12k: simplify WBM link descriptor helpers
>    wifi: ath12k: separate WBM idle ring cleanup from link descriptors
>    wifi: ath12k: fix MLO setup failure unwind
> 
>   drivers/net/wireless/ath/ath12k/dp.c    | 36 +++++++++++++------------
>   drivers/net/wireless/ath/ath12k/dp.h    |  6 ++---
>   drivers/net/wireless/ath/ath12k/dp_rx.c |  6 ++++-
>   drivers/net/wireless/ath/ath12k/mac.c   | 13 ++++-----
>   4 files changed, 33 insertions(+), 28 deletions(-)
> 

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

