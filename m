Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029211;
	b=OuWJEvsV61R+BzXZimPSMrL5yzve9mRYNqe/02BKIMJDNKIR908FwPqtCu2JLKCINuzw
	 9V5yLoOfL3Gb35x7+3w5mnN4f3TWav/toZV8pFKkAc+Uve71klnp9ZNjQwIHJZMwc6rZV
	 itX02zFaf2S+CxCtyMdv+wLSAQss0PSw7qrdru7upsUKEUa+nKr7Ze2RHmbQyqjHMpmkb
	 6RE6XlStD/cWh86R85fa+46efpZTofhBh9KZsvpl0QKfHSSnbSibNrkQkE9nzpAOiKahh
	 DRapf0g/4Ma36pwjcbppVsVL/5h+3IZGpg8jOortn+U78VfffRPMiiGBpcXcR7nfekw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WKSUqNQZBi2P8UQdVmkvriXxetneaJTbBP0Gc+mq5bg=;
	b=kCuHbrJ2zOoigNBgm43VpLH/tz8ntrg7EOHK0Wfrvs0LLNq5ibOWlONi/H1KUMF09hRN
	 secywM86tuSGpE0+4z6uqCfOXYnTFx5Phk1YikNoGA7ZLC4cEWhr1ZhMlIexwT4WK0eEG
	 zp8ABVOxMbsj0Yc0tU2h36gQw9OJorF/suKvvgEJ0GhvAaeUFDSdDIi13qY/0eFm81P0t
	 SnFXN0/mCHquvzY58UksQ3pw4cQH/rM9vVcq+ANjBtBsNqJs+JGqqgP2A+RYC678CagYb
	 HmI6ou2Ez1Rjcz6rV0OkLIWya/Nn7iSEWHYKvCfFYjv+Q98THsraR32KSG5L/yKj0SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LS6osyz9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlymtrQq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E09606A32E
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E09606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LS6osyz9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlymtrQq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GI363991725
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WKSUqNQZBi2P8UQdVmkvriXxetneaJTbBP0Gc+mq5bg=; b=LS6osyz9caHyuG1T
	0LQUAV/C9eyChmKUk5ePLzrYfeRr2OqCTW++d1L93lwb2k3nmiBEXr0FiklFnpCA
	qx20PyJx+fuba+GNGsTXHhqS7FAlfdtMiv97W9vdjHH+d1xqHJ4MNXYkhI9046Cc
	dMk2Ojxke5REdpVW7JmH0Lif0DBh+Hf5Vs1RHli885qPXWx0Wvd1AatvyavhUX4a
	xWz7QAY9Fx++ZIzwnO/aJ9omUT/4Q/wew66kA+Y34iOn2Bc0CvAxFr+sG65OBKvq
	hjH6I4klPhsE1FzMMe9Ps4HF0YlW+5ylq/+MYp05/VfrKrSpTLvL6THQU+C6970y
	dksu1Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1s8ms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:00:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495c71055bso988222985a.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:00:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029209; cv=none;
        d=google.com; s=arc-20260327;
        b=Wtf0FjiZV/FL11qND7C83t9AEaere/YiMfvReObasdTUDcXIgK+ae+qKhKNBaXnE16
         BvbY+nlCwxCsRyw1T0XvrFVkHpDX3Ux/CyxIl0c6A6Q92HVBtTfASkn4W+628COxblwa
         oT+4Q71fmCu/fQrvgOe3Yu7ASEG2LV7WTvAY4S4a3yJ7CvG+yryeKGh4417O5rruSiiZ
         TgWS5pZJVJVDpSUo6uBvXp3PVV+9yFF8Zh4diK4Uknluv4K+OYMYkYaZOhrl1UFKo/xw
         8CMkJUl+NaNMSvB8S5Y/FGx7tyEDvTnZRzdtsxyobdYMVo+1s3h7busxQ1c0VDma8Hkv
         YwTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WKSUqNQZBi2P8UQdVmkvriXxetneaJTbBP0Gc+mq5bg=;
        fh=rijMvTS2dm6cXGz41nV3bAsV9jnshyt7PcSxR8VxRX0=;
        b=UUuKghS+QVsOH3wlSBq49WMqT1xWIgPmI+hu8TamtH5W7umQESq1LnO8gJlfZCOlx6
         uUAy2uZObQ9H8FKFqTdkcIlzJCBqDa+rFpXf4ZZI3kaES0JxYdRVMxeSIy8Leg0qc1t3
         qZFwE+A4FrhxZa0caglGCnpzNEa+qCfL60XPLdp958GiFR5GwFU4wx2ORSQB9BMdAcID
         2tvMeRAPOfX4crP3FBlvsAvpknQ9cwWgPxb1mVj6nHNVA3xIifIctVv1ZhFB08W5Zyxi
         nM9puw/UsDi5UILZO/21BpLPdDw4HDtkppSmQDP3F44d4VTHyzNkAFWaTZnZVIG5fbDX
         kv4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029209; x=1796634009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WKSUqNQZBi2P8UQdVmkvriXxetneaJTbBP0Gc+mq5bg=;
        b=UlymtrQqiE8DQuDzbz38FJcidt9nrkMZiu3bkfZITPrdmSQm3B6cH5HG1w/DGhIyXC
         W7/bOOBRVcheoWIkg848+cSFC5j1rwQrMKQ4uwrKamLcWWkiOiG7mcUXBex57UFfVx96
         gXHNs0URAyFwKc5r5ejhaCmGCDzDcJIquD9nAzbd9pEpADldX3iuZn05PJhHWTJypRko
         sPjIYGDKTTyorlqJlxn+mLimwjUbbDFrpBqZ+VYsNBElHOs598T0MRTuDs2RRqNtmMCA
         5KI0yz+z8YEyJ9RIfmUgiihcJNnS+9wJWEB03Owtga8vV2DC/bbqBg4ZK57ysJ5EFf2N
         qHJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029209; x=1796634009;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WKSUqNQZBi2P8UQdVmkvriXxetneaJTbBP0Gc+mq5bg=;
        b=mL55iwfk/EfYyAlycR++hJzQRIobRHifCdZO3UqMSdrUMpyXYi+KpQ0hebN9jIR3I/
         VPIqzAgJOZdf+1KbyKi5UHv+f8MEcu+Z8GGh+lj01zpJqsVCc8Ca4l4vWyw11z3KG3y8
         +FGIA/OHMDZxhhQuAQIx8DJK2jwWdxyubDZbn13hEMLMD0grklZmxbXBgYIzCVjEx7kl
         VvXtK5ahIzAChV1wirNbwo7yPuV44Cm/SOBxdWDzqwLjFllNJgolJmCcWIknmJ3e3b+P
         rwzAYBmT8L5JYInixKZFLB6M/Z8hnxe6wudhT+trGH3pPC1Q7PJAWsLkKQm4G2mtYLTa
         ChsA==
X-Forwarded-Encrypted: i=1; AL+hErGWaVZXGBVjCJZ7q1qreHz/ebEKzx8gDXNnAtBP4Kl9Vgw6m9kluT9W2g07NlC2KqOm0ux17GEhxSqPHB9UpA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/kyza4hBVS+/s7u0tPebc0ON1Zcl9FhA1MJeevPF20hyrxXUNG
	2jc+rzzCrVYA7xqxOrYIPHcrHHgO1qBsm4r7MmWbvJgKCpT+Nv4YF3YF05GZ72NDTcgEFQWmzj/
	kok6wonokihStaUap7BnOaVfboggIk1qoP45EUVOFFrU6/hLTc1Qivo+5FGpT05yBuAJpgSVonJ
	g3gGSEylsh9DP36McWzjlB+7tVd/NVOpSCnxBn7BQ3+Rq3
X-Gm-Gg: AZFdTZfiNYCy8OynILQ/ELcz7zm56LlPtX0LlS+rVlqW6gqpjMyj7CDShdVNgO1T/3K
	z+DlXY90DkxQM1TH0UCOPMswWcX0IwlSPaVlQjSVSoZUqYD0hG6daH3/KSCMpbJdLzYrPpAMaa8
	3Yk80xZYXU/5UVdmdePTH8GNcrhi+JrmJ56r+QpNiUlDcK33gLzWQIDoIB9iqSwW3MtQvHlXbSQ
	aZy+2PF9efFArGz1uFwTNK+cZgae/NEnyMijg7f7Cr6pJ8KkEIlqpAlIf1Qa2NPp5p11RDrDuWL
X-Received: by 2002:a05:620a:2886:b0:93f:707f:28d2 with SMTP id af79cd13be357-949ba9b83f3mr6098111085a.26.1796029209440;
        Mon, 30 Nov 2026 01:00:09 -0800 (PST)
X-Received: by 2002:a05:620a:2886:b0:93f:707f:28d2 with SMTP id
 af79cd13be357-949ba9b83f3mr6098105185a.26.1796029208995; Mon, 30 Nov 2026
 01:00:08 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128233157.966718-1-vlwwwwww@gmail.com> <20261128233157.966718-2-vlwwwwww@gmail.com>
In-Reply-To: <20261128233157.966718-2-vlwwwwww@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:59:58 +0100
X-Gm-Features: Aa3M54rNQ5V-wLIZP6j8uZouVvVxkeh-C4QjmoaqPTREv4WCV1oTYHmITsy0A-o
Message-ID: <CAFEp6-3t1sj+9ASvTX9pNKTEtao9tUMCZ7aYNZ8S8sG0NG+j-g@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: wcn36xx: set RX decryption flags only
 on encrypted data frames
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d3b1a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8 a=cqn5ng0cSB-77C_hsDIA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: rmKx8fF2inYHD2I1p5OBkT25GQXP7fNU
X-Proofpoint-GUID: rmKx8fF2inYHD2I1p5OBkT25GQXP7fNU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXzfSARzK9mF96
 M+4xjylCCx/VzA7JeUOO5OCGbs8slPfkkFhs/TWVhQ9CG19vM0HIGVbpYfmjtw4Lf4uCixMc/Dc
 WZYCF68bjz0Hsv0wsRKgAcCk+MoPBk+sqfLsnfG0x5VVvY85PFe4gEIsscLEogtRFMukyq2O2br
 b8+d334cSvgCiAgUpQMVLP25WA2XAxHB+j1sdKor8zaH3QbQf4MQBB4ttOAo1AEsH7E0mfu+bUe
 bTY66mVfNZdWO6crUqUyeJGgjfZBH3w3/G1grQUjuEl8+rVXFmF/2G0L5vt7AOnstnmCqvvZIeE
 479tIuW9tnX/L6+aaXLcZN7f/x5wffb3lcGkqkktTeeJc4wcq/po7MhQd2Lcsl7qWSjAxqZon2M
 zZ2ouDoRb5fMi+yxsanJGyOj7WgGv8el2JP7APxj3TUQm7FEQ/fOGt9JaXJnSKwvp6DwGp9r8Hx
 4hTV57ySUP81QleuBJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX6VHbJyYHDEnJ
 H8bDtM5CNY5UfIjLtNiYjU3EoBNimdhtG1BMu0TPGC2RPieWheJil+oDPiobdVtsQQFRTMMLKvx
 yaELsvfIvikpiaLGxbcXIdU8v22+MUg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On Sun, Nov 29, 2026 at 12:32=E2=80=AFAM Vladimir Bely <vlwwwwww@gmail.com>=
 wrote:
>
> wcn36xx_rx_skb() unconditionally sets RX_FLAG_IV_STRIPPED,
> RX_FLAG_MMIC_STRIPPED, and RX_FLAG_DECRYPTED on every received frame,
> regardless of whether hardware decryption actually took place.
>
> This causes two issues:
> - Management frames (which WCNSS firmware delivers untouched with
>   bd->dpu_ne =3D=3D 1 when rmf =3D=3D 0) are falsely marked as decrypted,
>   preventing mac80211 from performing software decryption/MIC
>   verification on robust management frames and bypassing
>   ieee80211_drop_unencrypted_mgmt().
> - Unencrypted data frames such as 4-way handshake EAPOL frames
>   (fc 0x0288), where WCN3620 hardware leaves bd->dpu_ne =3D=3D 0, are
>   falsely reported as decrypted and bypass ieee80211_drop_unencrypted().

Does this cause any user-visible issues, such as connection problems?
Should we consider it for stable, with a Fixes tag.

>
> Only set the hardware decryption flags when bd->dpu_ne is clear, the
> frame is not a management frame, and IEEE80211_FCTL_PROTECTED is set in
> the 802.11 header (verified on WCN3620 that hardware preserves the
> Protected bit on both CCMP and TKIP hardware-decrypted data frames).
>
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>  drivers/net/wireless/ath/wcn36xx/txrx.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/wcn36xx/txrx.c b/drivers/net/wirele=
ss/ath/wcn36xx/txrx.c
> index 882699879..a554c59de 100644
> --- a/drivers/net/wireless/ath/wcn36xx/txrx.c
> +++ b/drivers/net/wireless/ath/wcn36xx/txrx.c
> @@ -355,9 +355,11 @@ int wcn36xx_rx_skb(struct wcn36xx *wcn, struct sk_bu=
ff *skb)
>         status.antenna =3D 1;
>         status.flag =3D 0;
>         status.rx_flags =3D 0;
> -       status.flag |=3D RX_FLAG_IV_STRIPPED |
> -                      RX_FLAG_MMIC_STRIPPED |
> -                      RX_FLAG_DECRYPTED;
> +       if (!bd->dpu_ne && !ieee80211_is_mgmt(hdr->frame_control) &&
> +           ieee80211_has_protected(hdr->frame_control))
> +               status.flag |=3D RX_FLAG_IV_STRIPPED |
> +                              RX_FLAG_MMIC_STRIPPED |
> +                              RX_FLAG_DECRYPTED;
>
>         wcn36xx_dbg(WCN36XX_DBG_RX, "status.flags=3D%x\n", status.flag);
>
> --
> 2.43.0
>
