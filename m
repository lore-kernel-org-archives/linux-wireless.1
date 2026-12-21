Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853528;
	b=Rbf4pRctHVga6sOxmORBTwwgQUEUQ6SkWWfqTgLWkNC9wA94cY9ylUKqJsXlUmDNvvsh
	 iKrGw91/RhbesBA2GmM4fbPILPoykyCpEGUIM/l3kWkS/NqmjJ9N4Po8kRgY7+R1488gG
	 QwvL9o8gmgF9+AGLGVYl5zQ8j2nN2AjPfjo8/Zo90zJy+gyNWlmzJLPYLcrkpQZdvQrAy
	 LJalan2wKUkjIEc1qCxvVYC07odf21IYmVgP91g0vjjD1i4+YVseqqs/qvhBfZs1Qjlkf
	 ocs7b7cgteiTuKFjNQ52KRo4xfdUiEBYh+aGC8YZRHsnzj8yi7j0vHaaA/ntuY8OAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853528;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2OHplrgZ+P7Aa7gQU96DXGwU9+4PaIYE4pYeralxRZM=;
	b=2tXztADMD/QS7KbzM2N57HJuKI5U5ZgUkQcblvfC4Z5VnS9XBVsAWc+gRDa3LBctg45k
	 OIcIjMXBagbWG4uvk35hn2VREqVknTBqTExhHIWH+4kL46yz+RGQ0SvZdJRBiJAScru1v
	 6TmM0jvjaDSz7jEELA8GhVGAGg+e75u99SgCOaHJFQVqtzHG4VdlQGPLhzdhRAj70Z8Pr
	 Fe4+vkifH69+kQf93Cef4kfpVxHFRLHWwRbz1xq07E1Gi/9XvG3h7SDlt0jxEMmZrX0QX
	 nY9cAtc7x4aPGJAhJ/8Qhmco9RLD4BUzKohn5UPEkelL6nduupGcShV0W1FKy59fw3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WItS1SGF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0v4IciU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8998606A335
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8998606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WItS1SGF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0v4IciU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAxK2349940
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OHplrgZ+P7Aa7gQU96DXGwU9+4PaIYE4pYeralxRZM=; b=WItS1SGFTrBzwYKf
	7Nsd0HaBlqMXfVeH65u/GAQrTpBps2bUdJKYVztqRj/iHX8FP3G6jH7cBAS+af/H
	Ekea+mGVnqyfOpaFIK9qlW4qrfu7SLV1x4Ed6vP50pzGSnH4VfXx/FBMbpabHkEK
	x3xINYOypLllkB6LcL6sz/6e9EHJbI2FoxPiwSEsSgUEZPAw6JkdCYPt1xrnwURQ
	DiEkTvgoBMXQ2NVGjPl0EYFICjSbsM6btyKfxtW3k4h5OubzbvOCqvaEvv618L1n
	gbS7jawx+gOI51BZqkKPcneFXUZ0phggAVXux3TP+DW8QYVxheBAMRvIqFxKjAdL
	yIx2xA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j91mf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:45:26 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so5759005a91.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797853526; x=1798458326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OHplrgZ+P7Aa7gQU96DXGwU9+4PaIYE4pYeralxRZM=;
        b=J0v4IciUNNfclQTMtxx+3/1rQi8GzE9UY+8Irra94o87BgG0UZ6sBjeWcbftlVOuTm
         wvl/owyFUBtQndvHh4lXScc4lI0uLiH2MXl2ObomyhkfGD5Ju9EaKWUcNySLRbLysIsr
         eS1uCUJTjj0n/VKPrHPiIOSalXWMbMsp7IY1Qn10qIB3pZDSKUvXSAiVtIXSEZVyedLp
         Ia/fA4j/c4krJYJ/S89tcGrPDjJ7564fOQYmaVQEJCOToNPyl9cZ0Kwhq40AuWmP0OoU
         XSvbOwQ9Y1jqKxmSfoIUjYgH9vdiaLRZwbutEQB9ZWn5WOxBYSi+OGdKSBVL/t7TaHQg
         CeUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853526; x=1798458326;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OHplrgZ+P7Aa7gQU96DXGwU9+4PaIYE4pYeralxRZM=;
        b=1YYtXDuNfxP3T5pYEOQSrcgzhsOM7kR5PCWW01CSgfRqimOZ6nnLEh4NmoZE38G5No
         nIbOGNgZGjNfO/1l+25SqeQ+dD2Btpje9R24CYt6iS33qhH5t6udD0b11mGsim+q5Wt8
         McFrKLKWOMSIVJ21FfEm9I4LC+6GvXYyTZtiXqJ6xGC4irHqIcHD3pBe2WLAhUEbZ8tx
         ZBc3rrOKk4YfS9r+BUNCNjQNYeIOxQTIUUbeO2IBKsFHfET1YseZrB9T8uErQoPU0tJQ
         RVrtqC6NU6OJ/eznz+G9V6FIlG86W7FZe859oWmJnixm5I/E+N+DtQMKbvv2z3UZRxVt
         9IXA==
X-Forwarded-Encrypted: i=1; AL+hErEhpdp2wRsrv4mKoetOELr7nMlAeIWjvK2adEJuLsR5PnUUHKbyXutBGb9j4og5brOEDInd8w1N3aPRH4pojQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUubp/PNZlo8+yv+2miL6oSR8pMNUcb+SnejbP+ntRLXiQDutR
	syoKX/3bPtOQoa8WGMusuEb3+HxmZE65sB983fMTS45PuSVcUU03ssh6rzTYrAmoCeHznibu3ND
	9Q7iXeS7zi9x7vnDBufXyGRneK3Y4VoMcSkwsX8zz8+Wtvx+tCyjFfsY8alQ9xYsUoEiBOQ==
X-Gm-Gg: AZFdTZeJlwUN2WEJ5M3nw59JDbPtwbqUyLYIuGLFemURPL5aItKUsUyqPqxh3XnfRhb
	pTCAvyzyVmORQudXkcPgAwE6xu0VDaSnZ6jWMlX02iridWYv1VMUyfwkxSUTNaBfkkfo+38f3Wa
	IF8M6eKErdkZX8pCo6IyeXVlt2mqLBsxu/qogpD9iyZjMMIec2LjDQX2uXvyUbktEz/n/SbAuxO
	dARNmmG4UM0rsBHVQJe+tpzUFwAuNE0o5EtoYdtLLQCaB/iDAHdzbfKfVz18I6YP9q5dbqtr+Iu
	9O91ifT3INUSXXv8LMid00pCurvMTwYKjdkXwYF/YYe60aBXzY524Fl3+r0/tpc30uQETsuqQMn
	spx89PGLSGG7fI3QZCOK0HclLajPnzCc9n1slqeDd50uQVrvYpCGCO+wkzv1Od/VsN44ldmLEdf
	O7mPjwz/7hd5zISFNz6HSIkBFhS/f2L+fUdqZaH9c=
X-Received: by 2002:a17:90b:5805:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b9b3d74ee3mr5284874a91.51.1797853526048;
        Mon, 21 Dec 2026 03:45:26 -0800 (PST)
X-Received: by 2002:a17:90b:5805:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b9b3d74ee3mr5284850a91.51.1797853525457;
        Mon, 21 Dec 2026 03:45:25 -0800 (PST)
Received: from [10.133.33.187] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a9a72c6dsm11895098a91.11.2026.12.21.03.45.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:45:25 -0800 (PST)
Message-ID: <dd1a9dde-7af9-43db-ba1d-c87a981a2fb9@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 19:45:22 +0800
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
Subject: Re: ath10k: QCA6174 hw3.2 DMAR write fault on RX of 802.11k Beacon
 Request (fw WLAN.RM.4.4.1-00309)
To: =?UTF-8?Q?=C5=81ukasz_Budzynowski?= <lbudzynowski@gmail.com>,
        herrwaldo@gmail.com
Cc: ath10k@lists.infradead.org, linux-wireless@vger.kernel.org
References: <CALmxZEMKtR-A467EU2dzYODt7hkij4Sd2t0Z8En=LsJZFsoedQ@mail.gmail.com>
Content-Language: en-US
From: Kang Yang <kang.yang@oss.qualcomm.com>
In-Reply-To: <CALmxZEMKtR-A467EU2dzYODt7hkij4Sd2t0Z8En=LsJZFsoedQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX4YudmFdZ6xiT
 vJ5M8B4Fu0q23ed/sfkCaucbXCuDa5RoZhto9P/EIQsfL7VWnGfvgNvSn/WfKt7vxPcMpP0C+d4
 90A+V42O0PAPoU4Eqiv+TafLN3jZ3Kk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX/mNSFeBtfdWy
 0rjnnu9BwLy/GwQgckgaBHR3UPncOINhkDRD+rVQzBj4hpbZRJ/2pT0JPf0zDWlu3SjtZG+MoPY
 JLg/HWYKjA7vaZui1PVYhFBkSnVIQLezyJ9djdXAyDcFjYyPyjWDgh4GS6KUkcHbm+9WWZMH8Px
 QNH2g8imenUtCUkpG9XULZ/tHHyj2rVB+b6lSN9cRoEbwBPyBeW/TNEA+Cb32Wowx5nvohh/7Yp
 XgCQt4g2uLrQHvqyrR5czOLKurqhPHkQLKy92I5Tmg1F2UHLgaJ8UQGigNG19sAQMeELh9b00S7
 Baw0HPapJ0FONZnHFbsOyX8OnTxR19z5VheP9d39hn2PS/eJUnOoWpGwrwP6tNlKEgym+3/lj9S
 WIGuqG//G6rOxVK+XbdTBTHarS4nMH+OlV4Mw6Ki4lzKBPnM3lvHBT+emyE3cW4lME8qZr3/dzu
 SDH8nr70zhFJ2HMEyWA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b291156 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=NEAV23lmAAAA:8 a=vliRpCxjAAAA:20 a=Vt2AcnKqAAAA:8 a=JfrnYn6hAAAA:8
 a=vF7HM7XGAAAA:8 a=pGLkceISAAAA:8 a=ycB9A3lDSo1CAwkvFmwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=v10HlyRyNeVhbzM4Lqgd:22
 a=1CNFftbPRP8L7MoqJWF3:22 a=bNn2QJc11pDkoTYzAKk6:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: qx9wNVf7CT2tXmj709prfksoJN-DpONd
X-Proofpoint-GUID: qx9wNVf7CT2tXmj709prfksoJN-DpONd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029



On 12/20/2026 11:09 PM, Łukasz Budzynowski wrote:
> Thank you for documenting this issue.
> 
> We investigated similar Intel IOMMU DMA write faults affecting the
> QCA6174 hw3.2 on Ubuntu 26.10, kernel 7.3.0-15 (firmware
> WLAN.RM.4.4.1-00309-).
> 
> Our experiments identified a correlation between these faults and
> protected outgoing HTT management frame transmission. We developed an
> experimental workaround using isolated, bidirectionally mapped DMA
> buffers.
> 
> Repeated reconnection tests and subsequent operation (over three hours
> of current-boot filtered logs on the same laptop) showed no matching
> DMAR faults, while WPA3, PMF and IOMMU protection remained enabled.
> One peer-stats timeout was recorded at startup.
> 
> We have published the patch, diagnostic experiments, reproducible
> build instructions, performance measurements and rollback procedures:
> https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/tree/999e9d083819976c85dde390cfae199e08db1a88
> 
> Detailed evidence:
> https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/blob/999e9d083819976c85dde390cfae199e08db1a88/evidence/followup-review.md
> 
> Independent CI confirmed successful compilation and on-disk rollback
> in a container, not hardware. This is a local experimental workaround,
> not a proposed production fix. We have not established that the
> trigger or underlying cause is identical to either earlier report, nor
> that DMA quiescence is guaranteed during reset failure.
> 
> This follow-up relates to both reports:
> - James Prestwood, "DMA write/fault when 802.11w is enabled" (23 May
> 2025): https://www.mail-archive.com/ath10k@lists.infradead.org/msg17088.html
> - Tom Janssens, "ath10k: QCA6174 hw3.2 DMAR write fault on RX of
> 802.11k Beacon Request (fw WLAN.RM.4.4.1-00309)" (22 September 2026):
> https://lore-kernel.gnuweeb.org/linux-wireless/CAAsBusP02gPx6=i6rYqGr71xkUuCzpkG9ujE=DfuG2Y9qmPfXQ@mail.gmail.com/
> 
> Further hardware validation and maintainer feedback would be greatly
> appreciated.
> 


Hi Łukasz,

Thanks for the reproduction and evidence — useful independent corroboration.

I'm sending a fix to the ath10k list with a different approach: map the 
skb DMA_BIDIRECTIONAL in the PMF-protected mgmt TX paths, instead of a 
bounce page. It fixes the IOMMU permission directly, covers all three TX 
paths, and has no per-frame alloc/memcpy. Verified on QCA6174 hw3.2 + 
AMD-Vi: 5/5 faults without the fix, 0/5 with it.

Janssens' RX Beacon Request case isn't covered — RX is already 
FROM_DEVICE (writable), likely a different root cause(Don't have the 
log, just a simple analysis).


> Best regards,
> Łukasz Budzynowski & Athena (AI-assisted research)

