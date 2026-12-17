Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485017;
	b=2b41dZWoiI3XRTF4y0Js4GrVhzvCTMZWLBhIuNbKuucT9uYZbX70O5Ovd+AFoXoxjfiZ
	 z6haDVQyfnUlTEptCNVp8vtDI75Hb9W0ejv4egkwsjTt3PxTQbDcQtyXycAdnTZh70LSz
	 80YbHtMBjDS5rhEvlsVPlIznnl5gMJFw1UDExQcCH/ajistTqy997F2J4QmkrpSdISOGL
	 NuF6tlQp3fFu37IsivcREszBmPyEbR2DLtAj+MxL1mXx8eWgVoTUmP6xZq7obqDbdTuj8
	 T3vlO6HvOhcerFCFGitAbJPDUtz5HODAFncogMBZPJttNX1IDSGGPfiyRZEppgSBHFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485017;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hbnvsoRe1m8H0bFLjDDUHjvabEmPQ0wmM/RU3xVHoz4=;
	b=SBPh/M9tLNrbx2FUTu08Z1fnLzSAyMKdDEuG6JPErsaKdz6Ktxg5A3t7+qATa2VSS8XG
	 Rn19DLt3rFYAhBnYKm3UNwWK1/P9AFLCbkncHaG9DHlPJcWr3MXg28rAHKW4AYnVNMI1w
	 omEHSVt4vI5sLt3rCZBDnIxBrWtSvBBTzWFjw+vD+j6PGt/0ZqCWvVvhnWXVmYjY/Rwme
	 MLTxJU0pwRYJzQzhLvqtEqZLPsFjZPKFDT0KVIDFxNgIZtFOEVFRwzoaITfn5hq1EGIux
	 f1sdfkOEGbxxQg02RH1vzgawZODNbpLjO5nmKtiEw2AWzZytsI/pVi6sbD1GIIq+DLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2VnXn+N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PocwO1Cm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0972E606A320
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 05:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0972E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2VnXn+N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PocwO1Cm
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bIFP3584458
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 05:23:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hbnvsoRe1m8H0bFLjDDUHjvabEmPQ0wmM/RU3xVHoz4=; b=B2VnXn+NsekPS3aG
	/gMCoXbScq9uaWv9GX6UAjONXoBnlMiRg7jfTql6p+J3UWGYzDOMkFepR8sLYDPh
	JSr2x843rhQmMAlfM6pO8iLj/BvZw6FP6rmZlVW+8tSi80WMg8rGBtjG2doW1E4y
	m9X0wH4ZtvMqrxBaMelPwNXBvA+25mR/7C6xVqzCUee7USSjB79eHxMvIQSynpD8
	PdTy1HzCKSV8sEKZL8cS5LLElZZj398KR1I3QD4/KnZlSBk3X6XIPpbXoehfEzl8
	rCA+KuQNBUM0EMvjr4gWvCCI5WXgoSnutWWSNf3awhQOAS1cE0OfPnYg6EnWGqCc
	xKaZmQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse743ha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 05:23:35 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f5319947d3so6507365ad.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 21:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797485015; x=1798089815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbnvsoRe1m8H0bFLjDDUHjvabEmPQ0wmM/RU3xVHoz4=;
        b=PocwO1Cmc6ghKnY8lGNujeL6A5Vek6C+3OGj6RVCHM58ZddEpDMs1J6C5gCPmlte8M
         BdsCGjXCTYAO1W3U8bOIwqLnxPMXHv7OXhGQC600lnoqPt3IM8zvi1Fn091pmaH6ULpZ
         SfnLh/LYzx61/rAnv7OXat3EZulexrB5c0e5qV9IZ/UdyyseNQmh8JH2GFculmR5lVOY
         4T4j0P5wTMqBlcDSjSY4k9spxl43cQuC/+RQn4nMw2fXJv8I1R09RJa2SbsEHDQMIHyE
         7jgStxxK60C49WMRc85IZJCelPGNHEOSYRJd1cJXjnwQBvYJYOlb1BT5/AEe4vN1utis
         ciPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485015; x=1798089815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbnvsoRe1m8H0bFLjDDUHjvabEmPQ0wmM/RU3xVHoz4=;
        b=Rl2/VqpfP/PN6/XcrxDtwvwsdMGw52YHSeVQ9vSai5jvt1D/VYBsD5AAhkRKqBgKUF
         gRWFgJ4/SNfRQTrKuqgVRNPVvZ+5R13GPw9wLhtYHIt824QQc33xC2w6dP0SuPDDggaA
         YQmwf8CwktnqY07nOrS/OF+D15fLU/wCzezH5kkNgQlUzPPaLvn6gVK5+w2BmYBYhsbq
         wMSu48PWvuh2xaszsyneWJXljkp1eR4TVeZ3oK6qfIqgh6YEtGb8l2oX7P6kNOtUEWTH
         p2yMUSGd3l5xAmRyN5HtIn5KNQ4xuVJ21fPnMvnuJEiV9st55PxX+HBrXvIooh30kNMG
         TI/w==
X-Gm-Message-State: AB4q+uG/RN7S8gHUxtS7KCdJPJOYC1HDHYuvj6u8FK9/C390LZLGhqnU
	sHaBqHZ3+iX+2himYIpza1hABGHC4Q3WJUuoPX79c2Yt+r9y/gxqTBBGz0qmjBMHrATxp/5wCwx
	pAlFhAgNjD+Zy8Paw9ISMWufAFv36nJBxqHxzme8KEAX2ywpGTSz5kS0WACD/Ck3ghpPHmA==
X-Gm-Gg: AZFdTZdwBYwGUlTIbxJu/RhHAVXBCyIp9LrAHWC+Z1dTfCCKB0slmCa+wLglS0MoAzh
	DEVTY44MachxUKsdrPT4Gy5DHjPehl7LIthOloT0Xflgfsr/LMvKi3irrfAlzVfPf0OWklNWHGa
	ooj1RI5UqGMzBrfXL86ya+TUrvcdIRWwXeLTPnRZBDGanADWG3C5+xxuKkfkcYtschb43o+XOTh
	dl+w9N2J8kK5dEBbVSWF/rKFBqI9QuE8XvcmVjJa1gGNwhQSkkv5no/7J7WYMyf1fK8XggRShZn
	eafnBfT30cRnrID8llqlp9NIu5ZZHyfFeEm5osBSDNNosNPyap+t5b57MGYk0OU9BdUVNpWN37O
	9e7eg/OLAzkQDn/FpmfO+gdJf8w5KBMRxwmelCjH9K7+6t/2ktuvKJxajAwiB++glVyGxeZZvhQ
	5tals7gnR8v2iBpikcU9ptItMMxWngpJwj
X-Received: by 2002:a17:902:fc4e:b0:2e9:4175:3079 with SMTP id d9443c01a7336-2f548b6e921mr7608535ad.21.1797485014932;
        Wed, 16 Dec 2026 21:23:34 -0800 (PST)
X-Received: by 2002:a17:902:fc4e:b0:2e9:4175:3079 with SMTP id d9443c01a7336-2f548b6e921mr7608315ad.21.1797485014426;
        Wed, 16 Dec 2026 21:23:34 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm62858655ad.26.2026.12.16.21.23.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:23:34 -0800 (PST)
Message-ID: <e1357fb6-8f00-42c2-b182-a9036b190b99@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:53:31 +0530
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
Subject: Re: [PATCH ath-next 0/2] wifi: ath12k: fix DP setup and recovery
 error paths
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfXww3KQ57K78la
 yRTeu1pWTb/MoenoQ8m1l0S+ngQvgs7uLKmN/7bYwoz2K5LdqUbNq+dtzsRQPcBd8q7nOt3L7JN
 mnMvXmbEZ6ua12UePgW5Fx47v55PL/I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX6U8pOPFOppNL
 pCWtKfVvnyCifKbK5kCsR4rT+8qyFanI8nfS/m9gmwKJv3zM3hUht2D/p7+9CqUeQc1fYTMfiG9
 VNnZYhFYLM58dTUqnQak17oyWfyMa25NZknTeCQ0OojmtP8nTl7djN+gAkRvb4DEM3A4ZhMIG6W
 qrKJxzJOCu0ketZ/dHFDxiGzj+5b+OoWGSqR2ke87seUXcVq9VkxAI7tQO47iUmlMnBWMuDPMkv
 o3jaxrh3Jq39uUk4nOuEKeKk0hsamPXsRrDuLhH9LuP9df+0hluGt6lhPxKUW78UjOl1H2GMaHG
 gTgqzZ0cO09bk6WPTg/Ee5AiBp8LBfwBp1TuvCuCZV7S4rIdmGCSnC6LJaldPgHCYL/NrdFuD9B
 ddJSbEs2SZhxJonZu5vkyhFwQoy4nW8T0+MiQy8v1Z41XD2mrUgmnkq/VjauZi3LUKr4oPGsl3Z
 PiEj+SSlanWja/mQloA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b2371d7 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=y35XAQdJxAkfyxMN89kA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: EQrp3N6uSUfLeBw-FR1y9JG234kH5BvK
X-Proofpoint-GUID: EQrp3N6uSUfLeBw-FR1y9JG234kH5BvK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170021



On 17-12-2026 00:48, P Praneesh wrote:
> Fix two existing error paths in ath12k datapath initialization and
> hardware-group recovery.
> 
> Free TX status buffers when DP setup fails after a partial TX status
> allocation or a later RX allocation failure. Share cleanup with normal
> teardown and clear the freed pointers so subsequent cleanup is safe.
> 
> Clear hardware-group registration state before unregistering and
> destroying MAC hardware when MAC MLO setup fails during recovery. This
> allows a later group startup to allocate and register fresh
> MAC hardware.
> 
> This series was rebased onto the master-pending branch.
> 
> ---
> P Praneesh (2):
>    wifi: ath12k: free TX status buffers on DP setup failure
>    wifi: ath12k: clear group registration state on MLO setup failure
> 
>   drivers/net/wireless/ath/ath12k/core.c |  1 +
>   drivers/net/wireless/ath/ath12k/dp.c   | 25 +++++++++++++++----------
>   2 files changed, 16 insertions(+), 10 deletions(-)
> 

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

