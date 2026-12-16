Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417941;
	b=vdAu98knLqWFmyhcpyRdB5LoqXzA3YffU/YP9Ibo3c8/uoiVgCSVuQu3pslRzMvaNq/+
	 KH1X7fPjAsUFenaeT6dSig1XfDyAVl1iiNye7RNk/QG/TuDmlabCDlAWr3l07v+hnxq8O
	 PtPQHEiQSYw77v6IvXD4SWWAYOu/dPwQv/qOgxHPzqDVtQacElSzHtTtHLpCrDwa+w+jL
	 NlEuBinVzXENldzfIfwN8t7Yy5p/2CskLHd2lgj/6eKLa6bSCOvEkwgp3SpEdPnF7QniL
	 ECT0Mn2CoQZNy5ZvTmuG1SqwAEQlHNaDeR4KmUE0pR7Tjb2IKUVNLfHEMlYSyKthSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417941;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ICVfitPgMCdfKx353IP0ioRLa/9feesPsp7o0zwqi0M=;
	b=QJ3wXtH69g2M4/RrMQrRA7FHgDHtR7vYhT+jHnIaNhbYkrUJdHr07oGo2xnENsXuxEGF
	 t7+lBc33NzNOU49y6p6zpb0Anc6QyV0zs033R7eNH3LCZJl2yii8aPSNOPHAVryryoX+z
	 9QJ6sEyRMiBs8xkMh2aLaNa9pX9KO2OSbWTT5PIg0+/Rw7mUEa3+L6piCxTO6yyxokk8I
	 xTqDCKNv0wHVZPNqmt7VcRLgGqwhKCvcE3o5LAq0z6TKDlWX7UxVxwwQWPgMN93lKfQmC
	 f7fkDEekH48rlYhnPJ2aUr2jo4i5u9oJOgb9ZXcjaqaRAs0ZK3CSiNTSA7KWnRjA0qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KYZrBXY2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=De3GMi0S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0D0606A321
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0D0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KYZrBXY2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=De3GMi0S
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XIMj2646125
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ICVfitPgMCdfKx353IP0ioRLa/9feesPsp7o0zwqi0M=; b=KYZrBXY2KD2RgwO0
	65NDxM70qEDWw5Wyf7R604T/7a582HY1MQgcH/ofrk+CuKUlmH/E1j9TA0ycr6b/
	JF1BnfwsyWpqGGBdm3atRvpsUTJdveFUfT3u37yX1uEL6ZgjW34Dsx4wT0dHuEh+
	NH7dSzeK/kL64fbgxdVE3H2hGe7u9fpxXN3TjCT4xyQJuLqslvO9j8rhG8C4uEhD
	rIBZHJ0UTCVEz98Mf1vYmv8S5u6U2ZyBwDTyALLU/+y5m6aLh/CwlxC2muFggp9m
	W/v6siQCDXSQqYLVxU62/OHcxZetWBQx+VWAREJa9LELNQoNpzaVV3neuQ8fW7gP
	1etUng==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gdqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:45:39 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso2249437b3a.3
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797417939; x=1798022739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ICVfitPgMCdfKx353IP0ioRLa/9feesPsp7o0zwqi0M=;
        b=De3GMi0SJAQ+CgGVklRjhBZeaxS3VEEjkewAEKOcroTyzPug+N/lyuYignOKvQKJF1
         i7CnFGnZUbERfyQnDm2gPAEcqlundGMvbTuxQy5sgpgGW4O8ya6z/jK3JcY+qhFxC+Ge
         gwGYYLw3gDEMQ9rBHmJduL0PTAzMLncD1CAraw94JYu1BD+hCMFnzHASnNnC58rpJdxu
         yezOhWZtTVvVss1SerdqDnyRHAFgE6NtLfVwhheUhj4r7D6T9BO+X80OD2gDjo7f/T05
         PRPl/5qs6AKu/QbGIT0nDpIX9ufK3AfKVtCdDnuIkTqTq0Qnb2iHukRfvRi23ovgFDEZ
         PY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417939; x=1798022739;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICVfitPgMCdfKx353IP0ioRLa/9feesPsp7o0zwqi0M=;
        b=j9f4Yc6cUja1rrnYikBFYoDPfyP954OquC2hLfiALOnYRIyE5dZVVa5Mibvxn2+DAc
         R3Qon8jBgVdSEocKRyHbUCfMnlh8Hj12//KVN0kAUjNKqyCPGlRRt+gamJSyEHO733Cu
         T+4aKrq6U84DNpp9BSTi+QEKVVNK6T7cpjonVtaGfqX3EE9RfWndY+3LXOkhy00U+d1W
         vBeuKhINe7tGQTFmuWe+/Rx2Hye9wUDdknkfO3zAobJsEipNhKJG27uisB26sxPrrPw2
         sQHzkvNqXMvLuf8Zw/Dzyd/SH5iQoduekWmBc6/GXJrXwY+e/zvlsUdIVqP4DtHhullg
         snEA==
X-Forwarded-Encrypted: i=1; AL+hErFfUsdBxlcSDmCbBiFlKWSUTRUUUveGuWz2Ht7h9N8kNhrHWPThD5whrfWl+NSM5rVFTN4D6H4p0VfxWG8wXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWh7PpBNzVq/HMNpf5mXW/ZmE9xv7HvjIbTOyOqRVezN2tZSiw
	kMXPn9mZzG14jZmuwZH9/TfuqXYPBRVcY6xWlGijRrq7v0zx01Q7uMlqxyVZr/i5f80daYEwPdL
	7eV6Jd+7OBvjjqkLkJroBH0/CRaJ6N7ESvstLbRCBIo84JsTm/Q7M7Q1PAX4WFzDCFegAag==
X-Gm-Gg: AZFdTZcoqn2pwvv0vjcK//kWn1+VzKOTGl90607MttQ2XK2pDYFY+yjtil2us6KoN1g
	eEmb0oKbBh+yR6NQ+mLD3oF2YhSmBJG6jKTjQlkcQma40H9+Cwo7tceymP1NWnjTP78Hivvpxlg
	kNVnLi374Yj1p2pJz+Mwp3YdauyzMva/IzAOnMFGhAzgpm6boXHSaIUTgDvNfvvaHaOdgiVSKuU
	PYOt4AWm0tZ+IbpftVpPq6AtgZB6EL/GRbDm6Rc58SYALsWcvlNxBvwRkCOJ8oOy/Hy8xy/OQGo
	hOTPQPA5/7r/8sRvB8+NRT9l8cbHTrk2v+EhHmDBO9Loco//qxyHT6nrmDcFkxU/TCysUSrmBtW
	MJSMAFh0XVT1u5ke9U5ggMTih0wfIkBa7eJBXDFZ/D/+Fo5cTooViVYZiscDncrwSMZNIa7UiYK
	930uNAJoiInPpWdt4=
X-Received: by 2002:a17:90b:52c3:b0:3b9:4990:587 with SMTP id 98e67ed59e1d1-3b94ca0b1d5mr1404724a91.66.1797417938362;
        Wed, 16 Dec 2026 02:45:38 -0800 (PST)
X-Received: by 2002:a17:90b:52c3:b0:3b9:4990:587 with SMTP id 98e67ed59e1d1-3b94ca0b1d5mr1404713a91.66.1797417937662;
        Wed, 16 Dec 2026 02:45:37 -0800 (PST)
Received: from [10.239.104.253] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm853515a91.12.2026.12.16.02.45.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:45:37 -0800 (PST)
Message-ID: <2daafb27-3b3d-4fec-9ddd-7881bb705be8@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:45:33 +0800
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
Subject: Re: [PATCH ath-current] wifi: ath11k: fix mon_reap_timer
 setup/teardown mismatch
To: Gaole Zhang <gaole.zhang@oss.qualcomm.com>, ath11k@lists.infradead.org,
        linux-wireless@vger.kernel.org, jeff.johnson@oss.qualcomm.com,
        vasanthakumar.thiagarajan@oss.qualcomm.com,
        rameshkumar.sundaram@oss.qualcomm.com
Cc: gaolez@qti.qualcomm.com, miaoqing.pan@oss.qualcomm.com,
        hangtian.zhu@oss.qualcomm.com
References: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b226bd3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=b3mHnLxli88V-SqsUroA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: 8AqFMn33aY1geiQNMma9MXRGrbNnqk2D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfXwuD7PXzAXBTR
 0ZJE+hlw+M9zF3Xi9R+VbBDo7iOo8KUOCon1DarUZ9Owh9czl5W9ngpgnqmqUe7bt+1WNyTlDAH
 gpxZY1M533MaUNEOim+DmDJY5wuHc7M=
X-Proofpoint-ORIG-GUID: 8AqFMn33aY1geiQNMma9MXRGrbNnqk2D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX/srUAvqDzbMX
 IZW+VYaHF61KW12/8eY+qmOv2Qt7ioSXjsGxNlXYRALGlotjzdxJxCi2TksKT4Ukd6F5Vatntyz
 5rHmP+XBeyhyxoDzR87UZblnaTnpjicV40k38bYcCHDE+qR78YOw+Z/wzjE2dGJTIgen80zV1lv
 hNAnB/9QC9pEx3TgWa3qEA0M7zi33i+jreRzTT4ZEnQMzbj7UTeKZEja3cjTivlC0rjuUMzLPm7
 wfulpRgNzdJN9ZnBSSPgfpH0Hg2H2W9McZfiY1ek3iqxkvPz5k9SCxgU3OSOQk8Hu+uNURUz/Ms
 /qnCeQDKl7cbWx0i4LCC9lpLfsWzbMoLamiaCNuXCvq4Xs8bPx0mlSUXatGx3GmSHTbGBElFNFm
 cK6M0D3CoDACEKSd9U6kbacC82XMuQNh/jryrAUCAN2gKHPvXsHVvZhymKuYUCdFsvv2h/Dw2Th
 0ejQY+FAQ9+9xjHyItw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160042



On 12/16/2026 5:38 PM, Gaole Zhang wrote:
> From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
> 
> ath11k_dp_pdev_free() unconditionally deletes ab->mon_reap_timer, but
> the timer is initialized from ath11k_dp_rx_pdev_srng_alloc() only for the
> !rxdma1_enable path. On hardware where rxdma1_enable is true, pdev
> allocation can complete without initializing the timer. Driver removal
> then calls timer_delete_sync() on the uninitialized timer.
> 
> The same lifetime mismatch can also be hit during ath11k_dp_pdev_alloc()
> error unwinding if RX pdev allocation fails before the timer setup.
> 
> mon_reap_timer is only needed by chips with rxdma1_enable=false. Move its
> initialization to ath11k_dp_pdev_alloc(), before any RX pdev allocation
> can fail, and guard it with the rxdma1_enable check. Apply the same check
> in ath11k_dp_pdev_free() and in ath11k_dp_rx_pktlog_start()/stop(), which
> also access the timer, so the timer is only set up, armed and deleted on
> chips that actually use it.
> 
> Tested-on: WCN6750 hw1.0 AHB WLAN.MSL.2.0.c2-00204-QCAMSLSWPLZ-1
> 
> Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
> Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
> Signed-off-by: Gaole Zhang <gaole.zhang@oss.qualcomm.com>

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

