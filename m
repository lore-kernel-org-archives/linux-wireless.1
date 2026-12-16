Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453512;
	b=MZ5XJYoXgvdPKs49AxEDDsDgyfHyh/gd8g1k6LHOPBdJ4E63EAnmfA3VloTT/NsyD8n5
	 30oKXEB9FPJSkVsrMctODZgkBEGYX+qMufB9d3wPC2rgiF539gjayG5yUv3AT1CX5lKtS
	 EV/puChR3EZJ8IhGXOjCzVWcCMkXHckDOVlTJMqNakClfptd3n+wPxVQRZ89JpfOoOeIc
	 R6ToLXnUvBz7hzmVegejn2PvgOgHHZiuqZwLH98JiOEdP/Y9mwQngpvp/btQxAxdA9Aaj
	 DtAuwdzrwPTcAaxqWEDaordmhT7IrIDUtTujKyggGmmTbiTd8XjWoSWuMZExotrQX5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ChBErLpFkwzppEfme5nNT940EUq1zaXkK2LtpQonL4A=;
	b=xoGJUQCswiZcsdyBtIsKgsx226btm04xCk0pTd9ibPHwg1/qOe3nilEMnN1ZyitllGln
	 68IB5JASA+OKwZYRaQa9+MVs6n2tw2lYfi/SAMpg4RUqf5fPWSq5yUHAivO4EkOUqCYb5
	 d/7Yjc4+webrbyK/tHyGC+nnXgqlslZaZ4ufCWG1UvaRZSU8+OasvBV2nnZdQlCHa+qal
	 EAPfcXPevx5QGz/wh1oBwyha95oHiy5PSUww+DiFNa7lwrPh5mSafSuMY8CzYOSTNEgoh
	 t8LBMbm63wMgM59iulMZwAAw1W/MxWwlMJi+/NzdPymrMccQzO3CtD+lJBwGQvncjcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H9Sq7v5c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K33h5ZKw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7795F606A33D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 20:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7795F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H9Sq7v5c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K33h5ZKw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6iOp2540305
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 20:38:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ChBErLpFkwzppEfme5nNT940EUq1zaXkK2LtpQonL4A=; b=H9Sq7v5cLJ5glPms
	f+nY1FbZ8HBIDAg0TwovoI4t+ooYgOhFFdxy7gqon6j720fwN2eqL6QwkWneiAja
	N4yWVBrh6Cn5wm/YCEpS9gLqPg//BN0EbC1rk9EYEdVW2qYtwbn8T4LsOsbPtwgq
	bCX799TJ7KY6kfPhaQmRnKkUTLvmIIEoLAHePn/PykyNfdBfpSzprrGLshzqd2Gq
	r+pbaaIXzP/4Q6tfC5qNR/mxsWu/DLGNGSYyX7PAU4NmUXfazSII3QDqd+8us/P3
	GF12IHEiiBVoAUM9lF63+9N/za/YAIfuHVTPNs5pC5uxm7eUY+xOm/Yya9dyhaul
	7WJsew==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h1n0k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 20:38:22 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd4a2so6046725c88.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797453502; x=1798058302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ChBErLpFkwzppEfme5nNT940EUq1zaXkK2LtpQonL4A=;
        b=K33h5ZKw8gm7Y0Dm0y4lnCkX9XS09jaQHcam3Znc7bNyI/69gr36UcVBUESNxUkHAS
         MHrTUZ9L8W50QFpRKPeCk0dhd9H33t6dyVUa9p7ISYWguuRncD3Q7akOc1KID3dVGuP9
         Jj2C4nQ35cQXuJjdSlxRk+lCytt5QVg/zvLmYjGTLliaob0qUlGFbRdvLQIXuJVRArkL
         09YrQxUL2cZAHnDbJj1DssWyqPUKi0JNfiDkUCSIpU6LvX0Jh0eE0S2+yEF3AV+tX12s
         6+2WCxRA5sWAQsnjgrYVsUOHEF1d5Wp43SC1ViEmoNcxo3IS8cWSLUCVafv11qBnMkTO
         794g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453502; x=1798058302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChBErLpFkwzppEfme5nNT940EUq1zaXkK2LtpQonL4A=;
        b=qr10SoEnj70BlwtdqlhsDzkWRT22w+6+1JYWYogqhu678eQ1kj93XW9NVU0nHz5+ck
         x9O/5+WeWewVeiaPYAERjrtZCtdeDW6u081HAa7I5AjdlCxmjAny1kL+mvIKeuTL2/5I
         ML36CZ0FSGQi8r9XfADuKc+fCV2MRNS89n8dAbtCqeVO0HsA6tar7dMBuQQvXXwDoBwj
         UXyHznzCqn1WlJ/+ZJkSrXri45ZxSGY/HRZkOkKifUt/0287CzX5cShW85IWLYrXF2pd
         /9NWQhbAWB/xbaPCYdtLmdX3H0V29joOjJeu5dRveR5uwmxoLfbNbGmWUfgR1HvnI096
         odOA==
X-Gm-Message-State: AB4q+uGD7cygpkR8s85aG+rVFvzAeP+JHmVjqc+efR9YbOBEQK246Cz6
	Bd5/r1K3s6khsj8mVzbj4A+KS9PbsqQIbKnk9e6vO2vE8+zAhG1nyN0BMT9l87TDFVakL1uZv49
	OsklHA8Qzq6p8T5+7JSpQV7tdxAF806niUhecxAjjJEyxsBljU+S1ndUvzqezblfkb4hxPA==
X-Gm-Gg: AZFdTZfRSOkUjHYnQu7RcRJsd9ViU2M3qKeWQsrZVI0hAjVy/mR++9CPlBIZhUYicR1
	uuQaHBFcRXKcqHQdtkfoi9RifNn56IqBbPuU7DL9GfnpqKzBpHFWii9DKeIsbeb6Wn1TROH9WOm
	85egpJzNmMhy3TC0RSrZOO3U3Z48/i/PATiPJtr6yzhAb1jvvTgJnv7PojlFpPpghRb/gtG0dLv
	nFXolG9iqmgQxUAM3VCvIRGKfXn3Vh5AaPk/glryklaqZXu4M30YD/7DZ8OW+bh1u5EKXUTOB/S
	tsmrhOSz4/1yw13xYM2uHZis4JJbvwCoWAuxg7Uu8DYR/VyvfcvesZSkbGl33M06CmK0tbl5DDe
	TvvtkMybQ4LfyTOPSMsdNGPqVQOYhWckQtWLXyC45qonRZjY/VkiyDQyPhe+9p4qR3EmS/NnvIk
	1LKa10ER05TgPF6IWYNE0+VJmEg6+NMz2T9OyyXauzfprn
X-Received: by 2002:a05:7022:281:10b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b85234adf5mr4064116c88.1.1797453501868;
        Wed, 16 Dec 2026 12:38:21 -0800 (PST)
X-Received: by 2002:a05:7022:281:10b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b85234adf5mr4064089c88.1.1797453501243;
        Wed, 16 Dec 2026 12:38:21 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm13044835c88.4.2026.12.16.12.38.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:38:20 -0800 (PST)
Message-ID: <5ce2b7a5-6d71-4fed-999f-0d9551c1da28@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:38:20 -0800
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
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid direct reference with
 ath12k_ar_to_hw()
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MiBTYWx0ZWRfXxwtiMbLPu9nM
 529zb+gU0MmtsmR7WFUsOxkjIlflKq4Umf5EnQfr0G1mhy5gSRU6hq4gx6Zu0U+UO1X/0R9c3Ag
 pnbTkFrNRhW+sJZnwJUpa1KQpHPR23k5GdqptqoiHLFY29m9YHsbswxuVIW0WgHnDS+7ASsOS9/
 rK+Rz8SyzY/8nJiCINsKg4shLL2ZJeUToju9CLulFO/DCLAc2Z3Lfw1Z4z4fHrjhgkht10XEUL0
 ypqGqAQhA/CcX9eRnIQfk0LDmVAS0voS6OtWKdrmgza1BFrzglrKYUo3yWCJ1DZmUyLlR+Oa4iN
 /cdI8wPUzXv+DANBtaTxGhZqObbe/at89RoHGkV4hdwpnPkDkz+TpyH/hkM+ZeQsyLAWuyjxxxZ
 /KBmdlhKP1voVkFwAVePCy80InfMUpXsSnekYON9rskjvLG3msry0zJi0JMrMHHtdGmNmi2zSwa
 LrEqjzyT+3+f6S/0Zkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MiBTYWx0ZWRfX2zp+6WCyAH+a
 hViIrMLRyp8Lv05MgABg1YzTRUGRlNUl++mbUsYjBrC7AG15HjMlfULvvA3GLTsahVm5sbr6Mbt
 W4Yzd1ygAQzjOL8aAa0si+no80sO30U=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22f6be cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=UKmI1CXlLNW5phcSImUA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: dqi_5_pJW8T_hMj2d_mHd_TyTMcwcxHS
X-Proofpoint-GUID: dqi_5_pJW8T_hMj2d_mHd_TyTMcwcxHS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160082

On 12/11/2026 7:19 PM, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed with multiple direct
> references from the ath12k radio object (ar). Use the existing
> ath12k_ar_to_hw() helper to avoid these multiple direct references.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
> ---
>  drivers/net/wireless/ath/ath12k/debugfs.c  |  4 ++--
>  drivers/net/wireless/ath/ath12k/dp.c       |  2 +-
>  drivers/net/wireless/ath/ath12k/mac.c      |  9 +++++----

my review agent notes in __ath12k_mac_scan_finish() there is an unmodified
chain with an open coded version of ath12k_ar_to_hw():
		wiphy_work_queue(ar->ah->hw->wiphy, &ar->scan.vdev_clean_wk);

that function has a local hw so could just be (hw->wiphy, ...)

perhaps fix that in a separate patch since I already pulled this one into my
pending branch :)

>  drivers/net/wireless/ath/ath12k/testmode.c |  6 +++---
>  drivers/net/wireless/ath/ath12k/thermal.c  | 11 +++++++----
>  drivers/net/wireless/ath/ath12k/wow.c      |  3 ++-
>  6 files changed, 20 insertions(+), 15 deletions(-)
