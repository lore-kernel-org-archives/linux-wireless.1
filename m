Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183638;
	b=DhhJC6CTxqjwamUaa/+0bfvRgc+t2sj8V+i5Ux5ZOjRwpAneYiWhgmTFwLhKeUIyHujW
	 UK5ia125LYTeKoL+/jAcNtwXHXqrSJ10RyWrz4Su+zToEimkqowpWb1Sbf1Hs3a9v5bgG
	 XR8SNyaGB0IH0XfLMBoaK251D3YgLIaZX26PXUEFIqXQGg5L3/PPuNUL6H08Gh/51x8kP
	 HGRHBzh1Ia79zCWyZH4Aby0TE3Rzeh1Wbchpfxh6vpkB27L+d+XOw9NyzAuuIjZJTKYGC
	 H0w0+Hrv87P4yMl/FEDwirBrmc68Ey6+5bY1KGAVs2t10uk21Fm+WGp1nDmMEsf1Iwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BG+ra9cnTm9v5QitEhybIMQhPlZ/taQkTEwi6ANfwBM=;
	b=0EAXc3nMBzIm6KYi4KM2JHDHQ4AfocvZi1bifGJrYouD797nsP2tWYllOaGfNYFf9xxd
	 2YgKAvnE2ZmifAJYdshyzMz4UENiosL/z9faH7OLoY34mzyIWyRoEaP++0IoPRSNNIx91
	 gD+y9eCzrW83Yrvfo8kBKDYNgoe2Yp4h5ms6jKmgeHks6MmXbhhwuEC4V9HcgO0fBluwF
	 3XhsxIxOXvgP6Dj03fhuZz9ywAYNTX0ogWHB5U2ClphIoiAs/qocjjfnc/fa8YHrS64vT
	 fZJYBw2PaaBQQObZhpP8adNVD4JXwzBsIaQknX0tEUxlhXdWkJPqcP9irII/RWT2M1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BUOhKHEo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JNQAIidy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92077606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 03:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92077606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BUOhKHEo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JNQAIidy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uCe91675532
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 03:53:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BG+ra9cnTm9v5QitEhybIMQhPlZ/taQkTEwi6ANfwBM=; b=BUOhKHEog2i5tx+y
	n36yBk/RVmWr1QVXGYw3VTI2rpUzQm6N+NqKdm6ZrX+NPLT0YAib5XptLrRHMsjl
	E3b+KyMY5qPoi0hFiGUbLOOGtwY2Iq+eHQ/Qksts011auUZ19nBRhLt0jLQA0KAN
	h4IQW2iCpioP7zuDbcicUj4k4w+JZ8dOEa8ERswXAciDsNNNSZsZ2APMCmP6JaZy
	b4lYv6R3F52kwDw81h6uqpmbxZBDO/jHH0t86dCpklYRF/kZ9efxBy4AYzzdV2PP
	TXzpbCjDT52HzbZAivuLpx5b0yl+yUUIoZpmWaBDSDUQn6GoMhoNfJgPa+2E0M/a
	Izq4CQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3gunh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 03:53:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so8194267eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 19:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796183635; x=1796788435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BG+ra9cnTm9v5QitEhybIMQhPlZ/taQkTEwi6ANfwBM=;
        b=JNQAIidyWHmLTztNC1cJq5tpKdV0VAJJOCOXmNtLj8ApVGPgCFzVz6ugglo5TZXkO4
         ti5zv19ZakPIUYygregmPf3xBssdvaaRbBHlXhLoUabeySuBC5nLEJXg+nCaVwRK4aBe
         d1Rgjmw5yv9sFB4couWjodHXdmJX9nrcEUZ0S3Wj58bocVhE0lzxUElkQ7p1DM3AGfei
         37IpQTy0xBQ8oWfBkZ+T2lml0vjqIDQ5M31ScNNysvda06lW8uTpRho5NGBZP7qdw0U0
         GCTLHT/v2N88Kkf+SeA2jYDMhJI6+jTBASWZwpEZb/9ZF4xEuj18XVr/tiSPI5oCWIq0
         30Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183635; x=1796788435;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BG+ra9cnTm9v5QitEhybIMQhPlZ/taQkTEwi6ANfwBM=;
        b=r1Y+FXE72kewSNTMhOOht6Fa1tJ7bI/lqued00Wvn0MBbdvGHGkujwQsHnBkVx1YcC
         Z1CUHiHA0abJzbIiCyi1RIOWNw5zog7b+NIEFqcmlDl2dyp6SUTZfE1ZLdfqPX3EutAM
         7udOdBFYYU++Xtn1/O3e3tOLqH6KzA/wcldFnEDd49Sh6gGhsttYIEd0eOO8kCjXe2rE
         beVLnSa5rcbUbfeBW1KPmtZl9kmTgitnZrFQLrHTlWn6t9o7URBRTOKOIM8JT3jhXWfA
         qn1mXmMEhUKZy8SOvryIsMkfxUgmo7arKAByHF1vJ8gjQ3fGQCYpM22dQBIZaytWveJR
         UvyQ==
X-Gm-Message-State: APuU4Z94pmEeFHrOH07InEINaxu4ACWu0h0ACzADwltAirAgO423B6WP
	3XqQcmrFXUReE2xJZrQdDTHQpJkSIUct/McM3wAWS5wa1z4ihP3+Sn8BjbNGHKSqLYNk8rFmrLQ
	0Cd9sVtDO4Vbhpq69dF50jq6uWZGP+1un7BojJKUvtVKRprqnK1gMttp5718QlJkuZTBTdw==
X-Gm-Gg: AZFdTZeXsxuq1s9miWjWPX624WwrG2v/N0TD2RGU9Yvg05R9WEdGfAeYT4G0aBhCpy5
	U0GkKibjI4WoNJL0pHdVIXLvEoqyBre3Q/c0dFKE48eyRF/f6sSBG4A4BTcSJzxZy7atV/ET6hh
	suRIc1aYvL3wn0iJ07eStWBBvZNQZnToVKGdivT0Kaxdn9xv7xFwoRptfNbvvW01l7DJrWpBYQx
	sxfxmvFoXqQ744+Xk6az5BRlO1wDz++09euSm2rj2XHzkbJvN+8L1D13tinyNB+dwpTzQVomQ4I
	ZBB0hMMikdHSdgxKJ5+NYdoQ1/eVJI4+nzAGE4ZDFtfCoyQcQYt2mM/cfChr8KwbvP39OY508Yv
	eLsCBMIcKzbcCt0NHbOeNiLXNXR1FKT/RxEQDzYRdmIM3CFJdnQqxGWbHrB5+xE8sjGFzRL83LT
	QlQheXe46biN90NRq3iGUx
X-Received: by 2002:a05:7300:6b0a:b0:382:75b5:e77 with SMTP id 5a478bee46e88-384b4a80eeemr41062059eec.25.1796183635307;
        Tue, 01 Dec 2026 19:53:55 -0800 (PST)
X-Received: by 2002:a05:7300:6b0a:b0:382:75b5:e77 with SMTP id 5a478bee46e88-384b4a80eeemr41062043eec.25.1796183634764;
        Tue, 01 Dec 2026 19:53:54 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm75577274eec.0.2026.12.01.19.53.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:53:54 -0800 (PST)
Message-ID: <3631b9df-738d-4742-92b3-0f5c419233b6@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 09:23:50 +0530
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
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid using dev inside the HAL
 object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261201172547.1824986-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261201172547.1824986-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0f9654 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=0urlGP4MbRKKAlfcIDQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 7n38xSczY815y6cf-5wddRBFoNX9l01y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxNSBTYWx0ZWRfX0g2hN3utEokE
 nWPdtdxbdXRkDINE3V1AQWeB4rdIaOOnnyjqAoNl3j1vTQYjNnIGxzPh7i78TbEpmmViF111i+b
 bhcyFvuD3p80tqfEks9X7/0ZcD+xDJE=
X-Proofpoint-ORIG-GUID: 7n38xSczY815y6cf-5wddRBFoNX9l01y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxNSBTYWx0ZWRfX9Gm1/SEVIAbx
 QYHaIx1g3OoJRypbRgkKemAkF4fzKrHzNwO7GMpAJ/LzQ7ak4G9yHQH14GWxRu0tsTHsZe39Q/v
 FoUg5CG0jpwKAbQBXUXd5hNtensZYykTdUPmciSXjaJbuffJU0Y6pt05Kne04WCE8VrcpG7e2O6
 bmAwInyQa1lxOAqQjSsowu2DX1vPC7k2+QD+pxoRWxFSRsmZo5Xtxzylq66ttkZAI2bseTbtrWU
 vEo+8Pw3jVwdq9j21VbYkRaKw8SUtDv/cDP6la5QILCNSClmSmw7NVs+wsnI5UntPkQDy4yWdOT
 seXCc7ylJmJFizyFkzAGqI41LZcJQyH8iG3T0jljvwqINQRNp9Y+JtlJFsSoR1Lmu2egMHswVjy
 YjwDPEXwI4BfHKZ9/jLSiH2VkDE9XI2ILc6yyHUZghmIup0SnupQUWWR7BpPa+/fEN+gIgyGOs4
 in+wbAdMmftS8gZi1/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020015



On 01-12-2026 22:55, Karthikeyan Periyasamy wrote:
> Currently, the 'dev' pointer is stored in the HAL object, but this
> is redundant because the HAL object is part of the 'ab' device handle,
> which already contains a reference to 'dev'. Remove the duplicate
> 'dev' pointer from the HAL object and update any 'hal->dev' accesses
> to use the reference in 'ab' instead. Also, pass the device handle
> 'ab' to ath12k_warn() rather than the HAL object.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
