Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497731;
	b=hChQEQB2Fk0q6iqtssHAmHkRB1qz+kY/JPa+rLGtaeExsEK+cmd1bZ4kO6ZAn43RIsSu
	 UR5x2lQOdoR3RsDr/h/PD8FGpeltMl+bRoiLirJb2sppEMQkUpXJZ6LYFCZ7Q5WyUVR5O
	 ReC/Aw7FklMYDSAHktNrDueiupUu+2KKuURc8DOhBRFKSoljpe0sO3aCF3Ho9Lr0DLT4m
	 uRvTBtkoXBLS4LbCh/ZLchol/ZpFz6f+j7ECDCIRcq3P3kJDr6n/Wdz7QR6UkPU4toMuz
	 vT59T7WnlhaVbwv951HIPvjmY0+W/fMidQe4jjYYiWygG7wYiP5yhi5A3+62469KSwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497731;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Cc:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LtknnPfKw1aymKZQriryn24SK2yAFDTJbOluvpdryT4=;
	b=zjeioeGNbuU4BWb5TifKaDkaQhwLdoSXHMD7aZmKPTeXBJUqhI/aYb4Ijj+a09Y7e5yj
	 3n5Gio4Hced4TTkkfuTXQPjUlcqyuNkG81SS0/VRXqzWXSkkH+rfc7B9Z/9lr9fGGGe0J
	 D0dxEmB943quMnPbroIeyjcdujN12333gMIzRqN6q9fJniY+++Ml9KFhBIjLrNGHxR2UB
	 aXHixm7RckP+1M++p6Jz8GYGbls1BpFKcVM3QFM9OsKWfw/6yYz1lS2h2OOHKWgjqVygj
	 6nR4P2AkIBlCDmtTtV59VhhV4+ap/UfMl/C7japkUbNEzy0fRQf7ZsNjodFPKiq21Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INdhTdDd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CjP1iGEB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A482606A691
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A482606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INdhTdDd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CjP1iGEB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bl611859710
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 08:55:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LtknnPfKw1aymKZQriryn24SK2yAFDTJbOluvpdryT4=; b=INdhTdDd7dMygJ+H
	j2n7pZ6YuJuuEzeoIGQTTZqgvn/6sNpXf7+yp+ePc9D9idwwNbOZfVDr3aY0h4hO
	0IRdas3aekLK4l8/RIPv1int3Lw9zBioB9KSM0t5Pi+XbXmjTfJ9jpmHZfM/G3qC
	ylhUl03+5ItAOq2a5EkOh6/i/yafXtshfv+9ywJvsgmScIbPSYhI+GvZz1QjayYG
	sjaxw9iH6FRTM4HJcFVh68cRdg2gpSWhhx/gkElfZH5bCmyXGyXGc3oXkK8pMoZr
	iTuDWN1H3XrELVJ5fg+84UvicXtqVApYbc9ENU6yq8IhJuIadb6JKQL/lbSUCLZQ
	ray+kA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51chteu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 08:55:30 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so650410a91.3
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497729; x=1798102529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LtknnPfKw1aymKZQriryn24SK2yAFDTJbOluvpdryT4=;
        b=CjP1iGEBN3RiSInf4md80Yx6eSsGoAhlB0nefNL6aq0lmHg8Kw5FmZ2few1WHMwIE5
         NCVnPtdmPn0Ur5Tjj90l/NAwC7vihFXymlgWcoo5Yix7d0+joKi3VJ7qpvKYCSc2Y4hU
         +A+hHIPKH2eX8tIQjzTOYsqceuCVbZjnIr2Gsygwn19Cain7NAkXPekc6x2tFck1Tuw+
         k0NutfZknjg001/XW+il8POKCTlhq3v5frMCYL11Sbvp0xqZWQvPLAtlnypkcZ49b6s7
         Ni/sZXrZbwJlwKUnLwSNIAiBagvOro3NBgyZpxTouHJxET1arcvxUR5m/jQwISAjzh2a
         1H1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497729; x=1798102529;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LtknnPfKw1aymKZQriryn24SK2yAFDTJbOluvpdryT4=;
        b=Y236QMG2VItUMKHmr4nQitbIyXygLbrob9BOsxUVrBLmBfhO057HIGxmz2QaB0aGrb
         3s8X6CEBzKekJap/6Au3IMhAcJLhe4bTL3stxXj1VakPyencwd4EgvWRszF4UvJh03/W
         6JUvUUltdjFS15dd8ylcipl6rjQhMsMhUu5ZfFGae4iVNLaFg+NJI3peDhFuprX035Qr
         ic1dDL5IbaeZMRe+VCRJOZutmq7KfQ3LbhxvRmqcC1Qq6NKKLX39BnUeKPOgVbdt/QtI
         x5o/kb7DI0fsPzz/LPmwj25iBiUH8RScxgzfQCPbV9XV3SIHmCTjUpjVyJKhxL/dsPDA
         Yefw==
X-Forwarded-Encrypted: i=1; AL+hErGvOgx8hryFRgQuC1LZel0cTBLb95VEG7xIEmWvkekqTegF8O5vZkvIYKRR4oMBKaQihJtFJU243PYuWq8U5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbSNZk7LaKGsnyUaA515Tzlq8saeNCQdvlTPIMtlPNzkLn3CTJ
	70fLSeJraygguXjg753Fc3CdBZBKyPB07STOu7wVDbQB+EUqwyBhRomXzKbpTwhC2ovplVNinyj
	Wil3dtiOIH2zHniYZg3ZBTluyTdhHZkcMM8Php/3KvU5uWI5fEkVFyTQm1CsZWkum1k7SLV72Lk
	vNSg==
X-Gm-Gg: AZFdTZdqnB5l9VWDxZqoma8DGE+NLR2oXTWiA6rmyTbJQzS4GgTeKRTMRdq7AYWwhHI
	mQZ9Ztkk2uERY1NIWWvpbENuwkc1YrW+TfZ1HV+YqZh9aOVlLoSSnMWrAIcBdWTaFXAO6gebK3C
	ZB3u4cBZkVvhU6/KN/YQzuzdtiDeFmTviT8FhExZ5Zl7ApzJnZzSlaaPcAlFiYwWr7e+Oc9Ry3A
	Umijwo5jpzNYVp1osTVSN88bdzmjlTAHuUpm7Yolgyusod7KveNozHUtk7xezqQKLQIXf83xXmi
	u6O5y6XHKSwWZzyInhuBwyKVi2GEEOd8y3ltFtcxtsQGNPWocCc+Cic9WSRfQPGvqaOm3I5Xkhe
	z69ahqYfKc97KsxzWGlFfZULdXk706Y0ghyrSH+HyCVdZx9dE03tHviC5HIcQJVlnY/2iA/OSon
	py49oKkye4LRDD74LylQAWb80cjQbZ
X-Received: by 2002:a17:90b:4d83:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b97001ea4dmr1068325a91.60.1797497729473;
        Thu, 17 Dec 2026 00:55:29 -0800 (PST)
X-Received: by 2002:a17:90b:4d83:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b97001ea4dmr1068305a91.60.1797497729004;
        Thu, 17 Dec 2026 00:55:29 -0800 (PST)
Received: from [10.152.204.133] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm9072278a91.10.2026.12.17.00.55.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:55:28 -0800 (PST)
Message-ID: <05d26cee-6410-4091-bc5f-963ea47cc732@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:25:25 +0530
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
Subject: Re: [PATCH ath-next 0/2] wifi: ath12k: fix DP setup and recovery
 error paths
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
References: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
In-Reply-To: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX9IbqpXZeb3EJ
 BfIxb9TrDv6RJ6mSWQ290A2DLK785d/5oVnnhvleOmeaKfRP3Wk58JUCbzStNh7l5SLaAcEsZOO
 J41xJLc4tYT1cA+tR4dfqSvzJUBqCS8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX3R7dqufQk07o
 gQig7dLpcb4DR/b/Tl7Cj46YG0t5aANKE7A+k7R7/7JiKOKSDE0ppr1rEqoVkMg7cyEcDYMWjsh
 xGjw03MH6HenNv5HJvSQY89oC8/6eCkq9MwYWMIJMfRw4B0V9RZ6biZALvlW61go+whR5QYue0d
 fFDPJP4Fm5NPwaucpuyHQsO+EFxL4KQ0fbdGhyZKSKI/UA9Kh7NVb6tGUHEUPndloK0t5Mcyp+N
 TWUgLrnO82Ia/AFgbT8xsKA1z+ue2zpMReY6FVk8G7oPJj2niCdnVLWzxqBK8JmCFK0RqH0M+JR
 hy7U0eg2Y1/3uARGzGsYdWtEUHphwNUaBvltnrnUAXnwcpOZjO5mr/w27I9wpnO9VuZdOeSb/u+
 RGRT1a0nlJFHZ5Ar9o6K0LeQY1uoHdHmrwIkfMvVZb+AAAIWRMdnnMx4URQz2GH4GRt0j5TpUQ4
 pPw5V9FGORquLq18oxg==
X-Proofpoint-ORIG-GUID: 06rQe4VfZL67UZVbuWXVWdM-kKAeNwdW
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23a382 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=y35XAQdJxAkfyxMN89kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: 06rQe4VfZL67UZVbuWXVWdM-kKAeNwdW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035



On 12/17/2026 12:48 AM, P Praneesh wrote:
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
> base-commit: 1336367a89c8868dd3c5c82cc44016ec5f4f4656

Reviewed-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

-- 
Karthikeyan Periyasamy
--
கார்த்திகேயன் பெரியசாமி

