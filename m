Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363915;
	b=bi9q/ACbEoqnHNV1PaEGiLwm5UlTELg4tpXa5WzD3jHCnxHdAUELMunMM74UbND3Z75I
	 QigjEDvuHfeXwfx+lZFECzcbtDTKyxlUJMAoZiCwmJmSQfgzqQBJfwbM1poz+ccYf4NI3
	 D19eOs0T14g22fp9NiJx1kgl3PTBfeWTShHRYPsUqM4S0/wyO9IfgNZSWTg8o83bbCpJJ
	 U3E+oi2BxDPDTmzQnZ1/cDYJFmIs2ek+HsIHGvq4lD8VpeL8xa3vNr7+2F5wIPMDcBz+n
	 uwpAdKye9nTiqduwVzqOaPWvljefiP0YNNrIgXhrCH88s7JbscW9ZT6/uVwflMoUYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=;
	b=Pker2U9pQAITFbj3VfOw0GIlP8SsRZPYWhCYEASgQ3b/eJP3d/Q6s1ZA0f0g6QEPgGjh
	 L46F0KSIfvXFFFn0Weva1gqQARfdvNzvzM/6L1P89qK5KmekUGVQYA/DAyrnOiQ6fZx3J
	 LW6uzWSVVRE0hNoNaN3UOjhDafSRL59BaS1ayCntCpeb1lpQ+ja/atvUiM82doNarUqsT
	 09+FMfHQRL4h3Axv10A/vhmH0l7AprhZnWCoeBphkXA/Xfb24qwN3d7tqJMJIOW4AY74b
	 5iHBrBhQp8k31nIfyEgu0LmCG36XnIG13tYknohi4X/LrVpzr5v+RcK/qq29HW6Whtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jf0lJGoI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMyxnro3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD49606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 19:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jf0lJGoI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMyxnro3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxded3730655
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 19:45:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=; b=jf0lJGoIkLPyBRFc
	NWPwHe5Y5ByqhGv7jxposHUOAlzrpmz9tPcX09rqNFruyhO6ZWsgjYp/3HwT1KDn
	ChbZvFwPlpZetmEgm99VvJE2brS6KNG3gpLYy0LSUcf33N22jBs3z0CbQSFvdwmA
	ZhxT2uaC+Bd5J4RCpQA9oMeUNu5vFnA43PxCrv27BYhMSRG21qrvPs47rY2mX0+1
	+PeFmJ5aw5Ca2UOsj4A69+V/VscYdsS3svRyhl7HnthBCD/kljwkzwkE6QwA6XQz
	aBKkWI+7bWIA6qvTQr1bvPLlVGXC7q88Z1Wx/sVhQ9hwXrOd1yOBAMhaabB/T3TV
	SGGpNg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3569-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 19:45:13 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso1559424eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 11:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797363913; x=1797968713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=;
        b=DMyxnro3SgBzuScK6okK0xFPRQn1ApK/j4yI8cFHRfzFohmhkQheyB3/lieWFFVUEg
         j2B+Pz/YpLpIaBEBWKVIR2RFTnfK7+Slcwh6VwwkVgfEkBZ12vA99ws5XCLEI8ti8BOz
         C8ZFE7L1nMVSgM6e6GuOvbi5pRcEmDwym8WTzx4C+Mu/Sd7YsQvNuOro5E+dEUXAyfQF
         q8uNjKSpoOWCYqa7uX84aS/6RQKaX4A4g4T6L7oFftSbrfO18Rs1H2nZH6ZEki2MWnbM
         5XVBAwZYha7kON+wZUx0p3VRWNGf9DkqUWtAcnftvOe+7c8CjivDxMl7CWXD1OWM4mrH
         2naw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363913; x=1797968713;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=;
        b=vNbZfwbMjtTWssnU1Sg3G6xYdX2nHVo73Y2NWHFkd0TKqq/SyLTZ1W5x2EghArPpnQ
         3Zkh3qgqvDyfr4jX0flt2enkth706CsAGFzwYHeEKVrfKEKAkd7Vpzfk7jHxN9HhVtGb
         +aUVshXv+2mld69y0WI0aFbkaWYn7CKmQa31CQ069dXuAHfCNWOgA1vUZjBpoGWnfFke
         dnJ77NzkL3tqA/ABHnnc5jFOFEh3PQAxyzD5NpbJuaUgbuJfcIcIIFx05LRUcyxqiLtJ
         GqcrRBfEUcChkXdyCwmwf7nognTZDUJ0Z1qjuxJ82YcXlO2stkSuywuDvwWn7GuieVp5
         SOTw==
X-Forwarded-Encrypted: i=1; AL+hErEJxRNYMoqqO3QMoavC7gmc0xqukKlJ2cD/GLbMhjkJJ7f0A4oEscIiMaDz5NvbALljPe65trJqay6lUhp2IA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXmp7n70sGLV5zntdaSL/6Iz1yeiw58paGOmSLvmvB5colFJdi
	LODUaR7InfLrxW/fkasAMrVnDLfv0cINDXzF7LMokZbebrV8GdgPVsSB60EKcwQgtqVp5y8Zt/S
	yhjWaJNmMM+l0podSsM1xgQoflhcIb4YXo89GcNRx+4fuF1/3TFdtRQKHYqQ4ntDZ1ohRH8xawP
	QdaQ==
X-Gm-Gg: AZFdTZfPRyw9Zh6DVfoBO/aKI+wyjZ/zfJGocwiPq+O+ZZPCaQaIIX5Ve1uQaHv/lme
	e65aizdZzL7+0PuJbYCKTd5Lr7WHPvtxiMthtiFwaF8TzMJrCHt5fY2Uev86dwOL0GUFsws8zb9
	pWUmabxu/A8uZokX9n4DhEhcmQLRNjHN9K6mhfexIex7ZUFyogbiCc0ushcFLAhLEE9XeebKg3g
	rCjRJ6TCcvn5p5jgfWpQzxZThECWUixmuRJu89o+nyaKX4GNbEFicKn8KfBaDHuxOXzUodz+L2G
	0h6d1J25bV7tIFboDCh7FYJbs+MiZvggATQqpf9jiEzRkvcDRe7MWogijJcCinZwQvdOznPEuW6
	HAt4FWy72QDxp1I13Bw91hWowE13NZoT/IMm7t/HfRHKTgZ8vx0pfCRFVRcXI1yeIQM4fZpXnkl
	W54HFboMUA2DJRH8c9MtexbbVIzSTmT8UeBW3jtcY=
X-Received: by 2002:a05:7301:1f06:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38a543d5c6fmr490228eec.22.1797363912769;
        Tue, 15 Dec 2026 11:45:12 -0800 (PST)
X-Received: by 2002:a05:7301:1f06:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38a543d5c6fmr490173eec.22.1797363912084;
        Tue, 15 Dec 2026 11:45:12 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm7236005eec.9.2026.12.15.11.45.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:45:11 -0800 (PST)
Message-ID: <9f5e052b-363d-473a-9263-cabcdddcd659@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:45:09 -0800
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
Subject: Re: [PATCH 1/4] wifi: ath12k: clamp HE and EHT PPE threshold numss_m1
 from firmware
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
 <20261215155950.95803-2-hujt25@mail2.sysu.edu.cn>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261215155950.95803-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfXzN2XMJoeXPGl
 sxqypenebg2bD5HQRNTw1Ap2zf/SN1daiC8RIf9G8Ob/m1tvzmqPXJSFC5jnPDpC86dddoEK54b
 HtxZjynqu7IRmTIdRmz3rD7SKUZR9e0=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2198c9 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=BqvoM7BlXwY68YTemhsA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: Yp20_j8GDcBzjsYmBTUKBFo0NATVr0I2
X-Proofpoint-GUID: Yp20_j8GDcBzjsYmBTUKBFo0NATVr0I2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX4wldB5WcsibZ
 sMHT5MAbKN/Rzw4ZcaBVlZq4qQlHOxkp2LRxuYPRyU+htbHxhDq85a1SgyhL1EUFnleRGiHuP54
 YfIAZvkilLUrO3uVEAMCeiH4Oxvaf1ItavvEZZmF/hRSh7tTtwSPETbTw+c7A8t/j+APcA3EcDB
 1/roKzh5rWGZ0PcgS+e0a6+kRQzj/N7Nwrj1qIPvgvhsdYA4WVdeNCtUDcI9LZfwi9lUHXnUCtz
 I+D1oBVoqWlL3/pjJMhlmPlc8YJ4xkAh+tvTEPwx3tG8ZhcJxNhi4qZHXveBXbNSiWLaXjeQ62u
 vvDVEi+6aHOKzS1REVoaDMqVNyPwjE/LifYJ7gY8S34fVrMZHWwMSXc2XMvlyuoVUX0ApPnMx78
 n+nIXLSl9nftky/7jrVusb94nOGhgV/in3PcwD1bUB81QFJaLcnu8U447Zp9MITlv62HZLlMHcQ
 bErxxByhA7nFPV4Yj+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150078

On 12/15/2026 7:59 AM, Juntao Hu wrote:
> In ath12k_wmi_eht_caps_parse() and ath12k_wmi_mac_phy_caps_parse(),
> the firmware-supplied numss_m1 field is copied directly into
> cap_band->eht_ppet.numss_m1 and cap_band->he_ppet.numss_m1 without
> bounds checking.
> 
> Later during MAC band setup, ath12k_mac_copy_eht_ppe_thresh() and
> ath12k_gen_ppe_thresh() iterate from nss = 0 through fw_ppet->numss_m1,
> indexing fw_ppet->ppet16_ppet8_ru3_ru0[nss] (size WMI_MAX_NUM_SS, 8)
> and writing into cap->eht_ppe_thres[bit / 8] (32 bytes) or
> he_ppet[bit / 8] (25 bytes). A malformed or malicious firmware message
> with numss_m1 >= WMI_MAX_NUM_SS triggers both out-of-bounds slab reads
> on ppet16_ppet8_ru3_ru0[] and out-of-bounds writes past the PPE
> threshold arrays.
> 
> Clamp both he_ppet.numss_m1 and eht_ppet.numss_m1 to WMI_MAX_NUM_SS - 1
> when parsing WMI capabilities from firmware.
> 
> Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff
