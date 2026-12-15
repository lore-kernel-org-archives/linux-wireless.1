Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316920;
	b=27+NgDx6FYJHnNIIaMb+xGabX1J9uXwxuzwImFOuqOaHzhcAvLePiY2eJg41ud+Lrwt4
	 nKChXz/nG0i++isWlUN8gmnFh/v6K7kn+22tGRK2gaiYsUHOlV/+pYdtr9CNpKVhLWBKb
	 yvY3bxnfR4s9bYi+xuKopI1U8mgnC1EbHSvUUHqRV81qnxknGkoBwxdXyQDDi4CDZxTvz
	 C7oCll82rcbZ8KRjwysGrjt0o3M2/vtrpYrRbojCjq2WcSiwtdwqZqlfInbeSg0ZFgjKv
	 Q2AYmDS/I4u4iPNZ8Qyz/9dzWjmupAHfQI02gwD5Q47F3vKQjZpvxzZUDcxQyOID/gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=73TqZK9loBXKymHWRYe3WFiu75mC/+IthKt56yM+geE=;
	b=pJGPHK4H2NG+2tG2DlEW5nuoC2s9telV6jPsUTXXpC3yJQffq5uQV+3Jw0tlUa7B6jyr
	 T9TDl5r3WLgJltNu1ok95OXpd5j831XS8EGu2lZQ4p7FKdMiP7BfesBvcNlbSbYnCMWap
	 kGmyYCqMVDQJ1lQ9gRWGAUNx3HAQ0dKia4Vo76BvW3qh4PRZIpsyekQ4LF0fN8RFTDA9W
	 ZrbYvOIWZkt3G32DyxJelBsK1Z69NGP3o3+VwiSDKptLb1EwkftI/olJiUFBdJzxyhSBN
	 nSLB+AKwJ+m6Oewg+LyfXdH6q7CfV0yWYJ3pPXE4HR/XL75NnWosFiLO9ZVPbcp7reg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HHySuD9C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEUh2PtG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC43D606A337
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC43D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HHySuD9C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEUh2PtG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GIx92932543
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:41:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	73TqZK9loBXKymHWRYe3WFiu75mC/+IthKt56yM+geE=; b=HHySuD9CyNYz/uWV
	p+Mam5wix2u+27+/P7HxO2XG8YoGuUv+F+IMH/0aHjo1zLcfdgG26DX0oNTiiKDh
	pVg8KDf0JQGR7nlS/xM4O3BhuPeI5yp3YBQuIj1W/LWcR4mxENlXLBrJ/byvaOhC
	JhCz0vohUL0g3jPyQj1sMwURkgg/mGY2hoTF1nH7pV8JOXDjkDtl1JQMcT3sFmwl
	s6YaUMjMsFXIor6PeBI5WErqVyO4WYh6vSGSCoTj5MecmBa3TQuwOTIRJ7pViOs2
	+Q4FSgax+HuNWmW4p7iRQTGJ5P7LjWOQxkxP5KfYdoinkEbye1CDBr3i4z7zODSF
	gCsVcQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50nbr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:41:48 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso435254a91.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797316908; x=1797921708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=73TqZK9loBXKymHWRYe3WFiu75mC/+IthKt56yM+geE=;
        b=AEUh2PtGL3dG2l3204277Cd1uhyjIgkEkDOQYYWqhBehWi2Sj3iaWstvzIjvgOQ6WO
         ukXw7IwupD0Vtzn3ninMoF/PppJz2nPeqfZLiyjyV/oR3WZFtemnRXxSpehog7bhnR+M
         hZKIMaY8V0cm9RzwEYKh5AIFJr40iNseo9048xN9C/CXRyMxwe8Q/hcjxivZYjN4sNk+
         cNkza6S6NRK8Is9gyxwzOqYd6Tq26ClYlyZX20KiDFtQZBxFm4+Q2x/d5sFnJ1c2rId+
         wgHfmSS6ByYFOo0vglEPgStGtK0q85RyUBDIZbtjYCu7bfD4RLRWgBTtpXp9AfqhRGpD
         gCmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316908; x=1797921708;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73TqZK9loBXKymHWRYe3WFiu75mC/+IthKt56yM+geE=;
        b=UbSaE+s2xuOMNJTd5VjT6+l7ZjYRceGT6/zvc8//kAU7yvqaRaTyGIo//WP1mmFnxP
         +yZuFfS9LelQXmacH7IKj4EsYuE5RAkLaSuhZurG0GO77BVVK4g7X5qvK1S7LGqWn8Nb
         Xjy06vVxeaFXkiz/IOMFbv9Q1m8BSvOQ1FRDHGbgBu5Rn6RfV08lY1mKnc2dZn6R22q6
         AXeMlfN6jqzwOnPPIWy9cXrhtH/JtGsvaIER78o3Je7b0/lUHTbbAd1FvyG5kIwZAa1I
         hTHIH21LUELYE9fw/D61/T3xXbff3gRyv+wr6liC6flL842GZQhkm5t3sPBQGNW+ruvi
         7VTQ==
X-Gm-Message-State: AB4q+uFttdrp+FPYwr/GoF1pRp8Fq4fP7RzlUBd5uJ0WcSzH0BNxqk9R
	jEmfga31sh8wuE5Ttvg7KFPFRsTzt5uSa39BcqLngoZ4OLcf2htdS7AfIW83/9lsUtOaiLKmvPS
	CB4LDbYmpcbKaWmj47gMOZo7rCCZgR9Bg4Q8lQSv79Gyzvz/2YEeweRxWvRlna85IY4ZnQQ==
X-Gm-Gg: AZFdTZdKLsGk+eZkFtoVX9aiiiwJeslwLjiNFDhA1dTDLb41Vf0FV0jrp3aCifmDe3V
	5BKLHgSQJTK6vNnROyjg6c+m6n1a0w51ONP9rl9VgZ6eP6xubodVWrCgNYKrIglocTPu1/ynpcU
	i9HXfhTWl284JJwlENlSO0sTAs0gPN6fMK18J25ZQId3BUvMHNgnU0vxP8nIoS8n73I/HwIDS8i
	XwA9sMGRFPZqYFVojfre5DpW2AddAxqbEKZCv4MzkrBxNjyBSLE02aJK185FdMSjszVGe4UUT58
	dqtuHrcYkedi9n686swUvN5qfzAaZLvET+wBaIaMzJOJGaYqkwqExtB3TJjIP624gmMLrkPDfFn
	AHC52hgg+XoqqwhoU60UXybrXXiVUhXoo28Emgz+YzcriueDBmE7ySX7nzlQPYEquYE5ha7aCCp
	c/0/2il9c5R1/wIuwuv0GGGLVxurFcgj56
X-Received: by 2002:a17:90b:5903:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b9313be383mr1250326a91.43.1797316907752;
        Mon, 14 Dec 2026 22:41:47 -0800 (PST)
X-Received: by 2002:a17:90b:5903:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b9313be383mr1250314a91.43.1797316907213;
        Mon, 14 Dec 2026 22:41:47 -0800 (PST)
Received: from [10.133.33.72] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm866550b3a.4.2026.12.14.22.41.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 22:41:46 -0800 (PST)
Message-ID: <70fac8df-9248-47e6-9d0a-ec40b0e72fdc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:41:44 +0800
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
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20e12c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=uNjrExhmF25XV3HYX-EA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfXyY5lBcGu5Nzz
 jHJq5oN/iqXcPoEUH3f9IR6B16IY4Q/6WUdfDGTE/IEwU7SCwvpNQUX34T0QvdPsuSFzeekno0z
 vRKg8drV+xzJcnKGPDgyoMSTIFEa2y6NtkJq33M4ttetMOkrTtqDX4kjj2luiJLkS6Rq/6OMzOC
 ySEy8MxFJ5FGLh4XaTIF/Zvsk6n7YjOhLUgZZT5QPZ4sy38AoxvVQtI+QJXaxJZE+rSgCCYTbw2
 xS2u8M2/7SBJiOufevaEAmGFtq5+a5tjA5hd0pzRVla60czz9Goq0Ccr3s3mY+dPOPHFg29jTlP
 jqRAuWPNG5G2chcdM7PvJ6u2xsdR9OZahzUjjg/5jdfbKV1s833jJisafsC9OWzt2dxpqt59hqX
 FjyvCu3/hIa8RK3KMEWx/I7c2ESmbJSLy2yOJI+v0dpg4vEN0MmsgmR+PW8bgFA5BK84rIWIKQH
 dwzEnoYfIi2LktPj7ww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfX0srdjvOFYYll
 HPI6mDRAoVulIPGboSEye/DnS+BJL77NIOtRDkAixBlBSegubtT16Lu4N5NMZBSylIjFa8rXQdw
 /Vn2gybCWihhESTXM5daqDteNoX+0gk=
X-Proofpoint-ORIG-GUID: jFPz1VW0B9l5Uy_wJKISpy6a5udOhG5B
X-Proofpoint-GUID: jFPz1VW0B9l5Uy_wJKISpy6a5udOhG5B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150026



On 12/15/2026 1:03 AM, P Praneesh wrote:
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
>   wifi: ath12k: fail RX setup when no buffers are replenished
>   wifi: ath12k: simplify WBM link descriptor helpers
>   wifi: ath12k: separate WBM idle ring cleanup from link descriptors
>   wifi: ath12k: fix MLO setup failure unwind
> 
>  drivers/net/wireless/ath/ath12k/dp.c    | 36 +++++++++++++------------
>  drivers/net/wireless/ath/ath12k/dp.h    |  6 ++---
>  drivers/net/wireless/ath/ath12k/dp_rx.c |  6 ++++-
>  drivers/net/wireless/ath/ath12k/mac.c   | 13 ++++-----
>  4 files changed, 33 insertions(+), 28 deletions(-)
> 
> 
> base-commit: 08b74cea6b1234f1bd23f02424322b2c23ea2bcf

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
