Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646131;
	b=V2jP+whyY3PZp3ejbUbPmFm85LL92P46t3P5wWmzkr9uZNGwi2F0YFWM6Dgpg2Gd8R+u
	 mXpjZpUNAXHpR1MUehHYrxl4tRfK1zhCc7lCKNGoFLKJynYSADStKocuhzXP3IjhgaWU5
	 I9/QI6qEhuIxrvQ2Q5EE4MAgyAlKeOH0ONhQw76zFUsOrpA6JRx0u0otc8q1NEXuWPF/f
	 Vs/JD8FkLX1qUuS40SZ76n+vNF6MpBL9CAJ/Y7xO45L/MYQh6jPRJ8P3nUjI5HFkCdtcv
	 fNieVw9MDiE0+nyCtb2PvHZjwgHPWbLMfqi+fFwKCrFqZ1OUag7TRFSZ8rCGW2O6j8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
	b=HHPh19Pl0psykBbBDFzhnZEYAzMKpDnpLBGRBKO048jLqKsdtOuUmYQvzz9FGco8+ngr
	 gg6Ca/q/hUzNkJWAK+OVQzyJ6XMexU3jUtFGwu4SXHi38gYiegWLc7InPRkQCggJc/9/B
	 F68tqRvvK1Laff0CoU8ZcT4ReBAVffTQFKOZceLtLz7RZ1VQWML7CqjXcXIxTYMMYwMgS
	 7QGmJ9dSVvJe2Sl+gXtf82xzi/0CzdEHy5S33kYOqZDaHQG+mhfDGupArivBNyKYoucNH
	 E7MNAqnLFVRNkD0nDXRtMGFHFzIsVXR4eTfQXdxGz+kCzxQEQrS+HwB59Z5ovCYMVUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17KUNJ0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7182606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7182606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17KUNJ0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR4je2672497
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:08:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=; b=QreJOpebm3SwmHMC
	p1twLO0ofZdn7QiFg1ur63WaTq78wDczOg/fCUEC8UnfC0QqJA20GfMaxY1wecZ1
	3LIeIsezRKo6CdcO4b030eUp2KmsIZdr3qWVTMLsfjAEyQbAxxle0Xs/rXq/BgYX
	8lwbgAHTqMzHfao8ORevYhohiWi6DzeQwQrsU8ny6ieMowhnB8XAOwfVKrDihcYs
	a1Z/d9BI3oVleps9bv12dDwM0DX+CmwZq1pM22QjpGkISa1tWHcc/omhweViJ5TM
	iOHk7OCeXr43w59QWDfaFSezMazp5gBW7sOUNKFaQXkXUgZD360v6OWxVIrz2nyj
	4XjMgw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1va2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:08:49 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso3449162eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 18:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646129; x=1798250929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=N17KUNJ0YccKGSwCpJTnnE54KeIBfVXm3LH8i+EFjgFD4ycRNG8kPt9P7cHU23mkEM
         0J584IOVrWYby5wRAg/x6LHT1UfQj4gOhlYvJ41YizkEPP7xX0lBczpZar76wfkkr9Oy
         IcSvvf59IU1E+EpQB41ymnFdI7ZmUv6dGeI09sCZHCPt99YA1NAakAGLcSWKs9myCauU
         mtomKDkT21SpICh9MXvcMRlo5L/nrifn0OJ8BM99aPRmC2G5faI7bNRlEe7CzrzIUsIj
         5Xrgmq8Rj48HUD3WVdOGHHA2kGyq0783hfmfFQvcoVUp4D0jWyAaYRj8A7KmRduQxbPp
         u0ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646129; x=1798250929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=NCAgx2E3GJH74Q/RyAkE/aWcwzp7N18C7llpHhBDUIGpeUGsJ+S5iJM/r6vtrraPH0
         ZCdUGDdOMwvT1wFfMCi1A5X0Z3sbRNF07tVVRz3TPrhnVC7VjXETbTAASfugeN5umY+7
         /AVsMk7dyXuG420Rkorp91Guv1ZUQOMI1g+i/jJ1AXD8n2U3cc96I6ejggDNc3J3YBgG
         L71VoaTIQdANLB6VzIfNzo4O6DdKv6m0UKKkRjriXmh00hHoxH+6w3RFTPagq24MmAEj
         DjIt43DKJxogmCIRvMM6MNhr0ENwSsogk0UupT+mu8U98IheKaYYP/dXOZSOrGXBskIr
         c3wQ==
X-Forwarded-Encrypted: i=1; AL+hErG1l2peWEB2XPYpWoA/0aHTQpYuPFgobpTc2Vp6Mc0tGuMaFU9iKEfkeoYqzF0g9bw+C4qS9YzZqbGv1BOv9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ4YB/GjRtpuVVpiPEdU6ey3cH2MoXl2ox9OKBTeROfFKN4GNs
	/MFs+JyunE8vKKld95deuTySujszMXvxPqR1NFLnBv4tuxp/WweKvgDUhTDBSfRbkkcGYLJPJPW
	SiOF9v2ChG0waDWTQ8E+xFvdWyq5oZiwp/wGkJanHy+luR3GrGjcvH9wGweFPNx0EXa07NA==
X-Gm-Gg: AZFdTZd88LqNuHwrb+GtTXXxNVPMFdhn/e3kClSnZcxNtPJx3ECNlD+FK3ndWG5XmRM
	3GmAwuV7ZW4lejIAa6BS7NJbteDcVURdtWFKouNZJm7EPY51MHWkDH4kEB0u17Stf4DLg/ZNG8P
	d+NhHjhSZQVt1hgyH+WJaxMVj8B0wGEeUAiMu4H+0mDJqrFrrun7kuqi7zdaclNnz6iyDRYCm+w
	8N3anfI4teWklEq+rTITFCHi0fO8ekoydxkKUOltR8KYIPgl1WW4BM5IZTnqUbPXva6jpjyDQ/5
	UtKQaFqujhGhoFZDz0x1bc22v2QLL4UHvAHCDvAh6+PoP2XlL1ffY/lBCCdBmU6cHnt9wNT/rg1
	c/LL1Vq2lIgAZnPehaI2ZskydsjfpbYt2L27TpPFQoW0wNEKWV5WL4u+OV4c0EEQmPUUNH7oedg
	472U4mxLoQ1tUThTAkGg==
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200286eec.9.1797646128573;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200246eec.9.1797646128074;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
Received: from [192.168.29.63] ([49.43.224.130])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm1156287eec.3.2026.12.18.18.08.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 18:08:47 -0800 (PST)
Message-ID: <f5673cc3-dd96-4bc4-a0ba-99a63e84fdb0@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:38:39 +0530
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
Subject: Re: [PATCH v6 6/7] wifi: ath12k: Add support for MHI bandwidth
 scaling
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        qiang.yu@oss.qualcomm.com
References: <20261119-bwscale-v6-0-9a9a715fcb46@oss.qualcomm.com>
 <20261119-bwscale-v6-6-9a9a715fcb46@oss.qualcomm.com>
 <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25e731 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=W8FUdM7S2ihg1w7pWsVfVA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=592zgw9_dL0iBQcN60QA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: MFWCwO-k8268yGp0TO-9svzC3e4vtIVJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX7ZyANNC7QPHE
 uEXntbkbt9fLijLkZHfFB2va0H93A8M+LJ+xsNe0uiePdHCSi4lZ6FiL/0syxp1vQErlsaxUVWC
 TyQL8UhYE0q+fcKDDFJrIXp/avrMG9P9UE2n/RnIn3dKUYRR2qYc8EtxVlGWbcrEl+r5Qr39QZi
 VCr/ApLAuROaP+hdueOruPBvPPtYlHa6uYzZgdxGZypssSDs3ZaMhfJm5D6QlkBHNppSg377teK
 4I1i0Au6c2l/YmcUSkOp/UmkUGvgg62504koTAd4wuaXFRA2QnOYuURRv5zPCoEqGowULL3zTUa
 om5kPLLGFAsoZJ+vDBzzy9VvAUwPzw7Jbykrt+g4Ihb0sxDNPqn18HcsUkEOPDC6fa5ha6i/ZXa
 7SaDXt0ARiKGMZfRP6p+StzNNYor16r6IRMt5ZZpmuJULOqbPzPQKJAd5yxxn80rYyfDikA397a
 s6ogW/LWFbmQg5dgbng==
X-Proofpoint-ORIG-GUID: MFWCwO-k8268yGp0TO-9svzC3e4vtIVJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX0qLKlTYeRvLA
 +J3g1pEN4tG6Mrtu6UcWGoyVVgBUpUPtQGVKZke7C3ZKVCeX4wBm1gLj88GNs6dIyOaliBlYNjF
 B3Bj8QvHa2nHU8rPTjCxm2UiiooZWiU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008



On 11/23/2026 9:02 PM, Konrad Dybcio wrote:
> On 11/19/26 1:56 PM, Krishna Chaitanya Chundru wrote:
>> Add support for MHI bandwidth scaling, which reduces power consumption
>> if WLAN operates with lower bandwidth. This is only enabled for WCN7850.
> Curiosity, not necessarily a blocker - do other ath12k chips also support
> it?
It supports, we didn't enable it because we didn't test them.

- Krishna Chaitanya.
> Konrad

