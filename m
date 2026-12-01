Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117062;
	b=f01/EO9bIyhWy9agDGjUYTaxU9QUqXc+aTiuOLEuR252/ykvJvsy4vHT3jFR3xrlDfRD
	 EZvwu2IZsH6eSstt0pRGaLczAeGjImgOTJMgYdMvbSmXIlcQRW8mXn8QReRSjv+UmyuZU
	 0XDQ5dgEed6HtJUJB6Kb/8wEcB4GgU7odCSh98zYrFdr5rReXaMgS8qsPbRJ+2BhfD7Dt
	 JkiX3AhaD+Mwo74j5dtZ+9gbFI1SOS4l0VbZtExNMGf8ZYtKkX+8XHi/nbGvVu9KjMHbg
	 E80h0NQ7BpdNGWwH+IoU0o3uxUrhkpixlp3T856aaogdKHAdmu3Hp2M528xqPTdJtzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wbNIWMIJkBNZTw2lOjEP0mPTpFXtbg/bz+UKbZSznwA=;
	b=k80BGhYqU7k8mwvTPyWNA/U2N7rGIetK9FneV+G/9j6v8ee1P/oFuuvGhB9IGF1PPxdy
	 s2BdzanI58bFhEFXgX1aqmdIf502m6PXF1iOVpg2xJIEP5dR6owrdXe4xfDaOBOCuQEtu
	 Mc/fvy9wRw91ghJxqrSn9u+LU/ivE8yXbXIrZ6W5LZ4Zmvrxw2l5tswNboAazu/2lrH0o
	 PQNwa0a8ddiGDdNcR/q1F76G6hnkSf3+KEsMoEntCid0lt3jWeSxQbQ02bEs3Q+v1IxI3
	 7eMlxWzzxVsYRxnl5y5xPivoGNpueERydkaH95UkE/8nyAf//Kk1jDYF2SC6LLniLow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eb+sZGUC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c78rc0GP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8D3606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F8D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eb+sZGUC;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c78rc0GP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157JGB3936021
	for <linux-wireless@vger.kernel.org>; Tue, 1 Dec 2026 09:24:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wbNIWMIJkBNZTw2lOjEP0mPTpFXtbg/bz+UKbZSznwA=; b=Eb+sZGUCQvrTOhgi
	+2uh9+gSpwNYZFVRnQ9b1DF0+YKmxEgTMGQjWwa+PloqDi64NTG+1xMZMl6bL2/p
	sUn03uhdY42gDIbyjco7CQ5NojBMiptAzqfIvRySP6LCp0LUF+EUcSDAw4qPugCy
	N+OfnIPbEY89l0T7jrEbsx+HhatOX3EZGohLCjSoGw1CzlKMTv5Po2vsxszWpMEk
	QU4KiV6bOv1uydvJNDeJQ3x+Gg6kAhvT99mI3/uDimI7eEO+IclTE6Ko5aRxDHA6
	N0R7OsEawq9LTZCKTY1gIDiE9lo+NW4/HDe/61sqbr4XnxVH/5XhmtrdrvYbQKCH
	TfVjTA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth112r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 09:24:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so1336505285a.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:24:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796117060; cv=none;
        d=google.com; s=arc-20260327;
        b=VlyjbH0wksAcrehL0q8FBVIo/dhryuGvSd5MUQz5JmDqXvpeuM9+6WcvBUYWCMrLYd
         yyXtkmOR6u+EXZo4D9UxVnqOX3u5ec5DzkwJKD+jmW9NeI0b3m6e8JEYfWKfVXJXpVfg
         098e2IYxP6DBm6u/ZxBLpfpCVAR2xSKRVj/Gg7wVG4XwDGR7Z0EDzFNbc29ut7w07vTS
         YKSdJ2eLT0g7mAJFei+8/v32TZD4WYIK2121uS/WIBxPROaLpj45xp5nyA1ZvH29WM7l
         ZTLnawScvJtdZnUl2IXJRCCJh8CGHc9lUKHXSEOWgKxhOPq+ZW2mHbLf2S4bSloInTbe
         zEZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wbNIWMIJkBNZTw2lOjEP0mPTpFXtbg/bz+UKbZSznwA=;
        fh=EtCP1xlPXofQ5/4YOhyZgB2Q1W9t5riBKzwj4PRM3Po=;
        b=oJWKHEarmfGiXu2GbUqdNNePDg6jrb88qAz0new6Sse+SpfSn2adWwoISv5Y5gHaoP
         HOVxQAmJmBPE9bbdE9Lmz3UIKRrWxRaXVPAI8LMGc8jNL6htzUG02q7ym4DxB+65i1az
         fCSJ9q9NteEpBlhRcVAddiHpkGfALcXIDgHvzQEthWwZbERgTp1b1rS1IofDyBuhNnc2
         ermNe/lxLRQMEW7EU3TveuHPC5S+bHpzt/K5DYHweovfXE0nGFLMaJ+egDBxulN8ESwh
         qrK2cCNXJWyBD2GeajVR+KJnih3EMLSdEXQoQwfq78Hm/JOF7P9r13Y0+zHxC/oO0EqW
         yBbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117060; x=1796721860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbNIWMIJkBNZTw2lOjEP0mPTpFXtbg/bz+UKbZSznwA=;
        b=c78rc0GPEz6R5MuPP4X4gVHeu2pduDoKD2mI1mv2v3nyCYzZ4EqBlLZONIbSmDJ3lh
         XnIpb4Ys6riq9flWwzBM/lx8R0x0hyjnwP/CvS9yVR6f0LkfMtIgMZmwZLb6F+3mHD/N
         Ze70dKsmf78Fv3mM+/X4aobMnGjgkd9kd6sH2vM6pgxk8sBvyR9BotEIFClz1Z3nZjH4
         PwwaTZZPKD07By62klPwWDefTdWsh+3DadRHDCOH+DE/+ii7HzZUsjBScvRl+lyScoKv
         JhORUM4Py3Avnfv3ADFGTKRWvU6iElVB4QMmuQyVCgMZdynQPML48D2ilrsJkL4e5n6j
         3eeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117060; x=1796721860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbNIWMIJkBNZTw2lOjEP0mPTpFXtbg/bz+UKbZSznwA=;
        b=Yt/OpS/G+DKoL9MyEiZQHsb6pyGW+bbwoeToL6qNLkP4KYEXyGWYYZCQcgaMql+rBF
         NVhX3gP8lEw9dklxosgtPTLhiD/6QtXEowSnPIpfDwDH8fO1NtZgu/d9E0bCIGSpijZj
         7tF4W88nzv36c1rK/SAxBLVqMvY5CtTg2CuUQLwn0eGIr4lGdeeuN2gylMPgtP/P4nC9
         keOwzfGVU/nkfgMM1kuKto9InrATtbMdl6D18rGHr88lVYdbLww/+XCL6BeWt9JGhFLH
         ilr+vF4wyc5l2/6+1MEWeWhzgAaQgu00q/kFZOf3TvjqG6HPH6oLvAKP99rbX0PUgL5z
         wpmA==
X-Forwarded-Encrypted: i=1; AL+hErHwJUszdKAqtVevJZqswzLIaVCab7nAqPEaMnOtyr/iwjfP3lduKaOfFX2J2M0UlUc8hIinSsP4tYqzXmEzWA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8LEn8qYcq/Nw7TFOh9kj2mTFT085ydypUcVkeNuJ3d8+kNaOus
	WbU3srCsO47AMoh83rjRIRuCLhryFy0klSdVwADW5vMDGMsLa7leORovNQKYBEKsrDy5y0Pweel
	l+r0KVoTgKcRD+2c0qZHWWnQIA5V/STYBPv5Jq/CXnzH4k/94RmWfWxuQF61B21SD9g5K2JK4Ja
	+mAU8oGAYR02dDM3yLVG4K2v2x8CizYTyEgC3EJFDM3BRI
X-Gm-Gg: AZFdTZeeLd3AQ/7jrtVyK8ptNmDlouPRmS0+evLwELVwdvM0IxfvPX/xVg0R54BBUGZ
	JtuwOJr1wO452i+Doc7mR98UySAKGAqeEfB08bsjJybmQFRtv1Hxxp9/V6t1qtmLujdWtG5d+Li
	3966QCxBzSTCGroaLfMMmzoYkDAI0qNlG2hn9n1PLHL2uEEkIi7IWbp2Ry9It3EWcColr+JVrul
	0YCt2n2wKIBxq0PyASkYnxDqk7ujuLGtoaT3lmgtR8I85/dFRAWM79KyumdySiSePbnWYJbtkF6
X-Received: by 2002:a05:620a:450e:b0:949:8901:dc67 with SMTP id af79cd13be357-949ba9b8cb7mr7004371985a.29.1796117060466;
        Tue, 01 Dec 2026 01:24:20 -0800 (PST)
X-Received: by 2002:a05:620a:450e:b0:949:8901:dc67 with SMTP id
 af79cd13be357-949ba9b8cb7mr7004369085a.29.1796117059982; Tue, 01 Dec 2026
 01:24:19 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201065117.3097669-1-fuwh1120@163.com> <20261201065117.3097669-3-fuwh1120@163.com>
In-Reply-To: <20261201065117.3097669-3-fuwh1120@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:24:09 +0100
X-Gm-Features: Aa3M54pNIwPXCGldHt3yfhVBF2j5lVKuaSTBy2MgAL9F3pSBVtySVQdqnU8rTqU
Message-ID: <CAFEp6-1OXMaW=ty2puvrrsf6+JUbZwkgk-p4tvWm=0NOmO7Psg@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] wifi: wcn36xx: drop SMEM state references on
 registration failure
To: Wanhui Fu <fuwh1120@163.com>
Cc: andersson@kernel.org, kvalo@qca.qualcomm.com, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 5SYOzDnFFKZg0Ir8VRImLBYL24gW3cxN
X-Proofpoint-GUID: 5SYOzDnFFKZg0Ir8VRImLBYL24gW3cxN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX/ID4WcTg/2q5
 QNkhjF/LV1LNuhHFplfBFGqhBvGUCA453kWevsaL7rwq+Ikpi7BpS6AHO70Z0IW1lhSYzYe2aNt
 nDezUACWNRttBBgTvFMSYB6KuDqeX20=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX5Wi8z6ev8Zg9
 axeycCBcQiplFL/dy3KOff472a6Uoq+kThwHuGeXLhv6owg+sHEU1+h1uzoyFB4TiTGq9ZjNA1w
 NYlA8rEwO/tPlBapV9dmFkKosnTzXlkvfUEQ4bVsIhBPDQwdsWOJSfG1l2GsNplQWpMSyTAqq0p
 hrIDNf2HrePfW6HSUbqOlavrXufwViUlJI9utcL7e/hV35QlEkTPlQ9aKK9D1vX8jXTwtxWiBPv
 Hmgx6FvMvRqA57xdTHqJXo8Wsy123jD3mxJVVPLgXoKPIKseyHVvOKBAxMkHio39ccGJbqm1O51
 jbVXRnbd3di4UPDzVv+6PhKmSIknGeEcQzFQDrrZMG6snUZIDq7mmvrPdP9nzdtmmg30RX/PRLU
 mtg9jbzO56FIzmuxM3zTjOhrJFqPA+8Gydc2NpCr+Z4QfO4X6+3o49JtzcFZR+Vgt/qXIY85snh
 I65fP5INBkRGtXvHSZQ==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e9245 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8
 a=9iRdNHM-l0RghFDYJp0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010037

On Tue, Dec 1, 2026 at 7:52=E2=80=AFAM Wanhui Fu <fuwh1120@163.com> wrote:
>
> wcn36xx_platform_get_resources() acquires two SMEM state handles, but the
> probe error path only unmaps the MMIO resources when
> ieee80211_register_hw() fails. This leaks both state references.
>
> Introduce wcn36xx_platform_release_resources() to release the state handl=
es
> and MMIO mappings together, and use it in the probe error path and remova=
l.
>
> Fixes: f303a9311065 ("wcn36xx: Transition driver to SMD client")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Changes in v2:
> - Introduce wcn36xx_platform_release_resources() and use it in probe
>   error handling and removal, as suggested by Loic. Thanks, Loic!
> - Update the commit message.
> ---
>  drivers/net/wireless/ath/wcn36xx/main.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wirele=
ss/ath/wcn36xx/main.c
> index fa3e86f442a6..9d0408a0b25b 100644
> --- a/drivers/net/wireless/ath/wcn36xx/main.c
> +++ b/drivers/net/wireless/ath/wcn36xx/main.c
> @@ -1561,6 +1561,14 @@ put_enable_handle:
>         return ret;
>  }
>
> +static void wcn36xx_platform_release_resources(struct wcn36xx *wcn)
> +{
> +       iounmap(wcn->dxe_base);
> +       iounmap(wcn->ccu_base);
> +       qcom_smem_state_put(wcn->tx_rings_empty_state);
> +       qcom_smem_state_put(wcn->tx_enable_state);
> +}
> +
>  static int wcn36xx_probe(struct platform_device *pdev)
>  {
>         struct ieee80211_hw *hw;
> @@ -1634,13 +1642,12 @@ static int wcn36xx_probe(struct platform_device *=
pdev)
>         wcn36xx_init_ieee80211(wcn);
>         ret =3D ieee80211_register_hw(wcn->hw);
>         if (ret)
> -               goto out_unmap;
> +               goto out_free_res;
>
>         return 0;
>
> -out_unmap:
> -       iounmap(wcn->ccu_base);
> -       iounmap(wcn->dxe_base);
> +out_free_res:
> +       wcn36xx_platform_release_resources(wcn);
>  out_destroy_ept:
>         rpmsg_destroy_ept(wcn->smd_channel);
>  out_wq:
> @@ -1659,14 +1666,10 @@ static void wcn36xx_remove(struct platform_device=
 *pdev)
>
>         ieee80211_unregister_hw(hw);
>
> -       qcom_smem_state_put(wcn->tx_enable_state);
> -       qcom_smem_state_put(wcn->tx_rings_empty_state);
> +       wcn36xx_platform_release_resources(wcn);
>
>         rpmsg_destroy_ept(wcn->smd_channel);
>
> -       iounmap(wcn->dxe_base);
> -       iounmap(wcn->ccu_base);
> -
>         __skb_queue_purge(&wcn->amsdu);
>
>         mutex_destroy(&wcn->hal_mutex);
> --
> 2.25.1
>
