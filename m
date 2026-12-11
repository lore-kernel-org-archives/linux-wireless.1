Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970113;
	b=G57e5MHAcPJjJZ36we0x5FuFfwB19mc/5TDjP2d8kysw7aGLxb+FF1irJTYBdww1ef+v
	 e3IqmDaKnofKI9bZrnY5CbbW7NsS39af4ssN0UYRA77w5lPyjv1iTEeMh6RwgMi04+8II
	 dOZFgbsu1fFmMw/C2OV+xM9OeXBccSvGWhRSR0U2/05YUb6qsO2tfR1ulshHu5hL6qSuf
	 0h8YYVmd9kE+ZAmgfljQVvqfTF4i+KX0fdM2MGXtnXI8Y5HGBD+2z58oxF1WpIeSehO1p
	 FkRGnV5+OWCZA0u/BxAnkdZ98XzqbRuKWRJO5H+RRBvpwrQIGmXmN1+699YbqNBfAsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970113;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YPRPYsrTl7UVyjSD21e2Q8FEjE69wrF+CHvwSLSB0J4=;
	b=qUDKvpdTsunklNwxzgmVJFceTT6ejwEIB3LJULqpSy5/38g59eA9wdWhSboPG7AVCnvW
	 HMcoF+iCmr3UfmyU/fNLgKaCB7/4WWdIN0ri4yVyPqTp91kMapM8HSCr5jQQPWUbmUExf
	 wkYjkYbRZJhm4LHxNZvtYGY9l6dDsnrCcoT2jJPzq45F+yz94Sow1Ie7LVaRbqOod8iuo
	 kL5EumbpclrWiGE++xoLEM2Jfd6rO1xdPA5NjGeGEbAIkLX6LXdCn1Grxm4ZlO/WqvpMh
	 Evna3B+j6RNVDI8LtvsROi7jziPQWTTnB7LktskvLPhM+3xfArSkxFWWRdMhwAZxm4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l5aSJpIm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6G5jngv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68008606A681
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 06:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68008606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l5aSJpIm;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6G5jngv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JGeR3980569
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 06:21:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YPRPYsrTl7UVyjSD21e2Q8FEjE69wrF+CHvwSLSB0J4=; b=l5aSJpIm46VW54uv
	Xiu3ULDbP9j6464p9+qFQBGOwo5Kiqc7obzHipr0pgjRJ4TLslSiRmeVOYUBCzyx
	RE4qhpkNOwkbnhsOEGWRG3vv4j8bqQnXjTCKP1ftuMhPzUSLTkBE3XwfJSPgbj/C
	O6NQTWPpTr7GR/SBkKq+Y4BER7nxwySdFBw79/Df8CEx1BMgPLAY5oM3njbPkgT1
	XzY3DbRMRYkrozsVjmbe3ECmE8Gk/nrA8x4JDUcH9ihjCebEyZDaNytkqr/ZzVhu
	gbdYiHtiCld8WrESK1g1vpevt3+zU1Lt74AIy63XNWkf3KWKDJfmKIfhoNgxalLc
	GySkWQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8g0ay-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 06:21:51 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so585300a91.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 22:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970111; x=1797574911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPRPYsrTl7UVyjSD21e2Q8FEjE69wrF+CHvwSLSB0J4=;
        b=O6G5jngvYnDjqjd+WVLgyufNSBfSMvhuJJVhaWl412aMeg/xag5YzQ2D9KR57dtdR8
         FkbL7JspkUAg3uDZIcLW7Yl5pl0y/FSQ7LAhGTxMvrKX6p2ywA14kZGRT5rJaKWWNDE4
         gp10YfvTuJJh8wdnRxzDtG63JP7As6GLi6yVyDRIbn4LRalbvTVZfxPbJugPat1aiQrF
         HpAfUx+SF+YT9+qA3cAnl66gEsT3tlKiWVNwLMNgOqVHkrCUEf4E+D3wPNavRCjPuWl+
         N6l6tK1hBBD8xU9W4AkFtxjKUQcGw1KA+EDYXnNuX3g3k8zhEwSDka8SpuE/0+fNE0bt
         HFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970111; x=1797574911;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPRPYsrTl7UVyjSD21e2Q8FEjE69wrF+CHvwSLSB0J4=;
        b=zn6uqfwEJRU+eEFPm1ii8BVHbNCgY64MtRt9Qe0BNILdxdiyWHPt7tyYlPltLCy+u2
         5yv9ddWR9BTDAk5bAbKlKecMqEKjzpzh5NgrymVVAHQxdplOcKrgP4lgBXdDtJKTbql8
         ptrH/W1P0NfsMRql4P2k1v6yPOmZR0pLDUTsCOFJM1dLT7yh2lPBvSfhfgnS7iY+vHQU
         8qzKsN+21ZcWmnF7oOhO0/JJx5BO9qRrLybr9TqT39ugXCsbPnND7s0oGo52IFQVWp+7
         e9of/lfnbzzm5q2urIE0Unwr1FGkSW+9f0/VBXU5a00K2XI9K1KK9MqwPEln2AWxBLTZ
         eKJg==
X-Gm-Message-State: AB4q+uF+m68hQRfNM0cXhyGscuxojgoZC79lI2+Fu/3sgfnEXkzzr+qe
	XUV+EpABhGaGgtMlnwV9fGkdgoKW3bkjtMP4xwTMvrKGVNo/2euMvZeLHIbW8ItFf+/+cPK3qwN
	IJGhxll/JU125WmzmL/t3STl6h7lZ2GRNTppRsUEpMQS3cFdavKqRy9/NoYcfuMVkmy1SihHL2g
	x4+w==
X-Gm-Gg: AZFdTZfvXuuTIFIs3wrCcqdGLPfQQjR+BART1bnmiUwCgxsN3ZYBBU8r+wXvNmUxZ8p
	WGAfq4kuJfDrqKUceZ+HtENEHTtIEpf88vqML00khdPp9cSxNS3+k94/+xOBa8v1MsOP0CcZVS7
	N89AJr0P+vVXjKY489wDWUnSEKH0fXcjma5Bdv7JworNX0tmYi/W54TyCuBKnPqXvycoQYH3NxN
	oBidAIsjApWdAXqg6ZE8mWYARcA0oTQV8+FcrUreojDuqfAUWaLzz5XOlj+CpB2PzD5GrjqiZP9
	g3qlIFj+YIt08oL1nmrh2gEJwZeVe0wumEinLq9gJ04rL4/mPFm6s5RZkHnH6dTiwIUQ/G/UTI2
	R3zrvre9jp8OrvT5dynk/vyUxCc7yN+u5tzbxwaDK+2K1UpHhNXO8CCbw0RSIwfyDCaRlwn+gYn
	hB9qc0egcYWTWSmHORcIVqu60NNsqdcXpuSRHXmM5v6X/w
X-Received: by 2002:a17:90b:2d84:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b8ba87b6eamr1356466a91.42.1796970110652;
        Thu, 10 Dec 2026 22:21:50 -0800 (PST)
X-Received: by 2002:a17:90b:2d84:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b8ba87b6eamr1356447a91.42.1796970110186;
        Thu, 10 Dec 2026 22:21:50 -0800 (PST)
Received: from [10.133.33.11] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm1765301a91.16.2026.12.10.22.21.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 22:21:49 -0800 (PST)
Message-ID: <46213d5b-47b3-41a8-953b-f9225066f133@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:21:46 +0800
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
Subject: Re: [PATCH ath-next] wifi: ath12k: remove gfp parameter from internal
 dbring APIs
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
References: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXweSnGNlvmrMh
 3N/FsEitS5LR1d0UIbf6V43PoIfp38yzecsJyfCh8NCjhaRYLoxSWe1B/yBOsV1GLRH4JSmikFC
 ncIjqY5bmiAtbdubril1euwFR1MOTjL+laChFCGORqaQRBwWpDxp9jWoIidggXpHVumBCgVK7OV
 CwfetL1cpKhtFCgErJbp7ZwlCPjYt99gYyu0n1MRl9zkuHPZcfYTVcn8agnPaUG+TCslgFBSLQP
 tdGKApf2VIew4Ehs6THb/Ha3n59bQWd4fOdSx3uDqd2RRIl+FYNLUXLBSHmORBD+Fq6DTSElzhb
 5bOpBjfCwPBP1iU08OCX1lYxbywZq0Vnuz0Xz6v92SazEc7i88ThZ7K5+lET2ewJU7ZQHFxsUwe
 sFoZ8jHwU525OR2ukkyPpNbCK4yV+uRXtHo2sLPjxwZUYoKpX2zGbBFOsGAR5MzoKTV08A9oQ3u
 QxJPxs2EppKkKCG8ILA==
X-Proofpoint-ORIG-GUID: VKdkbBhUcuk5Byq71OJzpglTjHNgoPcA
X-Proofpoint-GUID: VKdkbBhUcuk5Byq71OJzpglTjHNgoPcA
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1b967f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Bnjqwa2YSQr4WIdTgZ4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXyeM1+oBlGTCB
 /hyCike28YUcuuPcM3ZRC98CT6XowWBMUkEMK0j/anjQAkRoLq5jaLILQsDac99FsRS0Ecu/jRY
 RYW0pUxlrYXgyI0PwwO61TRUPSr5d1U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110024



On 12/11/2026 3:58 AM, Jeff Johnson wrote:
> ath12k_dbring_fill_bufs() allocates buffers with kzalloc() in a loop
> while holding srng->lock, and the ath12k_dbring_bufs_replenish() it
> calls allocates an IDR entry with idr_alloc() (and asserts srng->lock is
> held via lockdep_assert_held()). Both allocations take their gfp mask
> from the caller, and ath12k_dbring_buf_setup() passes GFP_KERNEL. A
> sleeping allocation while holding a spinlock can sleep and deadlock.
> 
> Both functions only ever execute in atomic context: bufs_replenish()
> requires srng->lock to be held, and fill_bufs() holds srng->lock across
> its allocation loop. The gfp parameter is therefore a false degree of
> freedom - no caller can legitimately pass a sleeping gfp mask, so the
> requirement for an atomic allocation belongs to the implementation, not
> the API. Drop the gfp parameter from both functions and use GFP_ATOMIC
> directly at the kzalloc() and idr_alloc() call sites.
> 
> Compile tested only.
> 
> Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
