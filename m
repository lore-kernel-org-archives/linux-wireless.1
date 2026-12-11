Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977774;
	b=DFlGM514V2emiU5p80bcLmMk7CuGU+LZ2uKt9gG2QITMcPDTZdZciXQ66O2EKu5SiPQ+
	 d/jG2FxaloIeRzsUyGqkCsy8mwtfT8IhzB0LjNxgVfmUE4WP8ptPxaok5ERFMCGYUd+pT
	 ljFzBvdcOzM6p3Pziz3nVkhdhuoi7qWZMM3WKi3WvIzHSt3oq4T5mNWUhfBBqMuovRZNm
	 PhA6xYEFMvDaZvyk/oZq2AJJi7bh40Dn9VtGha7OFtJZ5EMOm1PpJKgcSvkotdrW8q51M
	 4xs1IpbRwZYOd8cxAga9mqDtQVLBBfKwjgRezvpCwrCNUdcG62W47QctVeVEI9nxWpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7cyH9Sr8qqvA786DC4O2FpjvwIhAihQPSxzaKsYOxww=;
	b=SC6biuAkRmHb09oBkeTjy3a9XnIBMPcFLOOSfC1VX2UnSi+ChoLEUO2+uIoCcZzI8biC
	 ulY7iMX2M9BwBEcgaCtb0ybnAQGcHUoWKgJzsDpGxY18N84QhpnW/qtZ/BO/fe10DuC31
	 fOszms3bcVGhEk9q2PhRRSKqer2MN7guaEuUAWuBLrH9RTJU1jtYSIdJMDGLqjrVQJMxi
	 kVpqDM2LTjSzBV+WR+KKa5x4hnRp2DpH1wa7hQebaOTCv7IQbA+Z75cLZPLpSPbmkfvp5
	 35K8jIOw1LwiV/KgW0VVW8rUkr7gZNYIwdMymS5kbnHISUSpPh7ux7l7ZFXYSCQzDWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDAQ1n0p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ahlsclyg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA71B606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 08:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA71B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDAQ1n0p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ahlsclyg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uLUU2421397
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 08:29:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7cyH9Sr8qqvA786DC4O2FpjvwIhAihQPSxzaKsYOxww=; b=bDAQ1n0pUhxJWCLg
	9JotLoyKf0TfP5LqKTbNUz1RgYeEQzhrBzKovXk3UJudcP7MVlmB1GJey5OpXhnm
	/5K3xfPfCIAsrSJ0wRr94xRhmnvwTTPiiBkBOrUbyLo/rxu3d7hWznYQ/7w3Ga8E
	q8l5wYYht14BEBth9190U0NxIAjXDIXCbMunuyT7ho2YoycMtEhIJhTaALkpW+U8
	n4tpM7vNZjCZ8TkD8dvrb3cd9pLojinTSNg0DfGj40TXgqY8w4TGb/qo1E4yAA+p
	Ojvar/BhAqOUMqYX7mcjOa2BFYxZBk5jUOHYexhFq/MCthhZxw8Sh3LVscdPNjS3
	YS6iDQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw24pk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 08:29:32 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921286add9fso12725926d6.3
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 00:29:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796977772; cv=none;
        d=google.com; s=arc-20260327;
        b=Y93i4zcmIumkixEzAEgFy0wNlCnRj0q/FxgKwm6eZXDXK4QmniAMxkMyPXZlZitkU2
         4v7vDsX/1JkedsrU++l+rGS+51hqZliRdLgjxcJBcUGL8r/Y8JD3WvAO3sWXpWi0J1kJ
         JJyZCeHcnkhO+tV1SevHAUTJdjBrDVUjbOlznb+/dTiHnd5aK1aVcOxVNk9Dh0mE1dCr
         X7uK342il4XlAfMiLFhVr4f6hulmQXS2M49PAyQtag0Yu4rpL3LOx58WBiN4ap17sApk
         wJQ7qhDYeOSvRF59IMDuS9uhhOjIQhftrKNdQvM2zBzvU5MyKKHuhEPHcFkKFRXExb0Z
         nFzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7cyH9Sr8qqvA786DC4O2FpjvwIhAihQPSxzaKsYOxww=;
        fh=qw/SeV1QTBLt/iUZlkG4Q1zD56sVDh/E6J+OZNAjE0w=;
        b=cdSXv8xaCmtwqSyBlW9lcdhb6n+5nK2YcMTRu13Do/WHrPR1sm6Ngdf6eh9Rl+hDWM
         p2Wo8+NoRRTKpUtS0wxdJ2Qs22CU8qLoWCjrM9Fe7tXRNG4rd8OVUZv8ZugyaJr82aMd
         4awC+clH2RuRnPqa2dwdYJ1S6HFF9WW6CyXucgXIXmF6rVYKsrbQIIzhuPvP1Cjg1rAT
         F+gjvnYgsdzekNBUHbqm2oUK/wxD48Y5XsYsSne2pBJvYBf2CnmhLuRFN8OPBZKgWDyu
         O/DVZsnVQKdp0meyu4wchq/yPznPWEWAyWNM5CQIi/xJXqXCO2lXHa9t2FYqLjf4ocqE
         Ljfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977772; x=1797582572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7cyH9Sr8qqvA786DC4O2FpjvwIhAihQPSxzaKsYOxww=;
        b=Ahlsclygfwijl10n7yabno59ZUdMNtYxWSTMFEhy93AzOuw/e9gzFMv6iUSODiHgEE
         zDViIwK5u0jQIQnaBokrefurqaNx7KkMOk7zaLf9GLNmsdQQ/pFm9kHN6xQ/QTfDiL48
         2z+HoNEw/FhJ1QRL9WzzG+8jmhJFfl2JfQ2kgs8w7f3eB0pAMHeuo29SFn0jcE5I6b/i
         ucv1R0ilHupE1U9Gv4s5D3HZT8k2LG0UdAISr2MTfR24X4P4o/o70UW+wW/XoY5aiOhR
         ESLBEJyG/AJ7M8tDnzZ3B51I2NnlOoYdpX5Abn+3U4DQXXtbt1HHNFhyJLnEM0cIJJq/
         rz1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977772; x=1797582572;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7cyH9Sr8qqvA786DC4O2FpjvwIhAihQPSxzaKsYOxww=;
        b=XgEeTknNzQwzCX+XdrVQLskSjNzE8ylLYlOgYWpjwXxJG+lInZF0y0Zwcop7M/bOSY
         BIy4Xblv+esWi8mf/Dv/hk1RylIg1h6YeoTjaDZqWrH36qJyhwvkeFo7I5FoSuiROCD2
         SyLvuZT8pFXgVsE0KOkw39FBc7Feav2abBDoFX+Svj0ftFIeFIfz2k9KgDC0+KVaYBhB
         0FDT1DhzLhRSHZV7xtcUqeLIMzy3irvKCV3Kh9aM0mB6b8PNT9vcdRQxcoM77Qv0ICDQ
         lBVLLQ5yntIuZjiTTnGUQA1cZkBxOx5jtX0j6lNRuv4i1/krRonzGKOVAww1WGBT0RAv
         hVyg==
X-Forwarded-Encrypted: i=1; AL+hErFybqhTYu13wSjvC4hnIECK/ht7vMdblK6qGtcexszfaEN6FnZC7JPhTVaHpuZG28llaHppAtha06/He8Dp5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEinGl9Oh4+iquCNvcPNXTDM4tzHlT5iuGDnMt3L/Nkz/JywPuY
	U+6GKJ61RFjyPzvyvMe987tIkYnB6ZZ5HG7/5/ueiV3KOQuO8MuARdqZszFTrkVnVK1EkQRng0e
	7+KgBkIU7ZHh8s31Nl18K6Yft3jr9BIcwAUEPpybLZ2bf+aHr/dry1Y1rlbMTQ60YcFSL1uj/77
	pSLdTdlcdF4/MlkZKi5MPPwUPVYL+UpROzlf+YtcjJO3Sm
X-Gm-Gg: AZFdTZeHduI/FaxvfDeCX23mkbjeq+5gp4kTnKRFF7OI393bQV4U7qfncOSJsZnZGkH
	/HX2tPlzVN9G9J/9v9OhwQzFe6Jty1HMFJzHYSdIPNtdwQU1eW5gggp3v6Jx/NeIcXcJKX59fj5
	2fTio8K01/Eiie74BcZ7reqDF/QYuISHKg6aVF5eie47GSYlddG5PoL5PtlI8ssokJb5b+QsMkw
	zsRLxyBTndtmHEWNIJ3JCr7wqQEKt5dVMnSAChTu9V+khOT7dyRRgNuSn8+svRRn645pt8Ur+Oo
	xFHsPpM/Xg==
X-Received: by 2002:ad4:5f0f:0:b0:91e:b546:7b4e with SMTP id 6a1803df08f44-923e49d2202mr22013926d6.4.1796977771793;
        Fri, 11 Dec 2026 00:29:31 -0800 (PST)
X-Received: by 2002:ad4:5f0f:0:b0:91e:b546:7b4e with SMTP id
 6a1803df08f44-923e49d2202mr22013816d6.4.1796977771256; Fri, 11 Dec 2026
 00:29:31 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
In-Reply-To: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:29:19 +0100
X-Gm-Features: Aa3M54rM4TJ2l070HYNNXC-8p08BL3KyGTqqgaDWfdGws4XQj4PgXOls5ug-jdM
Message-ID: <CAFEp6-2m=B-5Fq7iEE0KDwM3BF4FiccBxnyUNUu+U702J4eTPQ@mail.gmail.com>
Subject: Re: [PATCH ath-next] wifi: ath12k: remove gfp parameter from internal
 dbring APIs
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfXxN8JspuNf+Me
 jB3Hu3C1gLhi4hyV5VmO1TPO63XNvcyjYOrA5+E/bl9rgqWySB7WOue+qxoA8qMM+cD+8Zcp65O
 Tr0gPzrSBbCxCqwPOPyw73wuaozTIRUTtBWdpJDbWYLvvLg7agqZdWMd/Rq0/JDU8F7/etxQxYB
 mlhvSkYBWU9fHofHtDkLVfPM4lkA/twKZsPBv74RUOlevd3t829AXm1NOqm68A7dRLlwuojW3EP
 ba2v9iAcmnywQShNU+zrjzTYmwmFJuGG1a1MrVu9IAyxg+meMn7EukTZGJBh19+Z8zwRhbTxyU6
 T310tqgIj7XdbJqtNKjsQtn9BRkvulZu6xlpNDfALZalK5IrKd73AjVdEBmSjepUC786sv/TALk
 UpJNw9lSRZBwYbnBcm7CdiPEs2JrrP7/oKi8EB5lQYKslkMnN+VXWGh8EiSLc9Ubh/YreHQS+lL
 1WR00tmgxcl2mUbOjFA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bb46c cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=F3euMUs-xCNkIXLnUBYA:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: Qaf7Z9rkki-W_lfMF1cmpbZYfFcMulnF
X-Proofpoint-GUID: Qaf7Z9rkki-W_lfMF1cmpbZYfFcMulnF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfXy9rCjBH3xFjH
 jH6+/ruOu0kaPU7/OuuYaUeiDluTLMGio9PFlb7kA+243U8l+K75YEGnhhgKex3vY4P6a1d531m
 7sme/8NU9W7FJTQ4/a0S/La+sd+1Z0E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110033

On Thu, Dec 10, 2026 at 8:59=E2=80=AFPM Jeff Johnson
<jeff.johnson@oss.qualcomm.com> wrote:
>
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

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Issue found by automated patch review and fixed via an LLM. The patch
> was verified by me.
> ---
>  drivers/net/wireless/ath/ath12k/dbring.c | 16 +++++++---------
>  1 file changed, 7 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath12k/dbring.c b/drivers/net/wirel=
ess/ath/ath12k/dbring.c
> index f71ec2a58469..ae3413419787 100644
> --- a/drivers/net/wireless/ath/ath12k/dbring.c
> +++ b/drivers/net/wireless/ath/ath12k/dbring.c
> @@ -10,8 +10,7 @@
>
>  static int ath12k_dbring_bufs_replenish(struct ath12k *ar,
>                                         struct ath12k_dbring *ring,
> -                                       struct ath12k_dbring_element *buf=
f,
> -                                       gfp_t gfp)
> +                                       struct ath12k_dbring_element *buf=
f)
>  {
>         struct ath12k_base *ab =3D ar->ab;
>         struct hal_srng *srng;
> @@ -37,7 +36,7 @@ static int ath12k_dbring_bufs_replenish(struct ath12k *=
ar,
>                 goto err;
>
>         spin_lock_bh(&ring->idr_lock);
> -       buf_id =3D idr_alloc(&ring->bufs_idr, buff, 0, ring->bufs_max, gf=
p);
> +       buf_id =3D idr_alloc(&ring->bufs_idr, buff, 0, ring->bufs_max, GF=
P_ATOMIC);
>         spin_unlock_bh(&ring->idr_lock);
>         if (buf_id < 0) {
>                 ret =3D -ENOBUFS;
> @@ -74,8 +73,7 @@ static int ath12k_dbring_bufs_replenish(struct ath12k *=
ar,
>  }
>
>  static int ath12k_dbring_fill_bufs(struct ath12k *ar,
> -                                  struct ath12k_dbring *ring,
> -                                  gfp_t gfp)
> +                                  struct ath12k_dbring *ring)
>  {
>         struct ath12k_dbring_element *buff;
>         struct hal_srng *srng;
> @@ -95,11 +93,11 @@ static int ath12k_dbring_fill_bufs(struct ath12k *ar,
>         size =3D sizeof(*buff) + ring->buf_sz + align - 1;
>
>         while (num_remain > 0) {
> -               buff =3D kzalloc(size, gfp);
> +               buff =3D kzalloc(size, GFP_ATOMIC);
>                 if (!buff)
>                         break;
>
> -               ret =3D ath12k_dbring_bufs_replenish(ar, ring, buff, gfp)=
;
> +               ret =3D ath12k_dbring_bufs_replenish(ar, ring, buff);
>                 if (ret) {
>                         ath12k_warn(ab, "failed to replenish db ring num_=
remain %d req_ent %d\n",
>                                     num_remain, req_entries);
> @@ -179,7 +177,7 @@ int ath12k_dbring_buf_setup(struct ath12k *ar,
>         ring->hp_addr =3D ath12k_hal_srng_get_hp_addr(ab, srng);
>         ring->tp_addr =3D ath12k_hal_srng_get_tp_addr(ab, srng);
>
> -       ret =3D ath12k_dbring_fill_bufs(ar, ring, GFP_KERNEL);
> +       ret =3D ath12k_dbring_fill_bufs(ar, ring);
>
>         return ret;
>  }
> @@ -324,7 +322,7 @@ int ath12k_dbring_buffer_release_event(struct ath12k_=
base *ab,
>                 }
>
>                 memset(buff, 0, size);
> -               ath12k_dbring_bufs_replenish(ar, ring, buff, GFP_ATOMIC);
> +               ath12k_dbring_bufs_replenish(ar, ring, buff);
>         }
>
>         spin_unlock_bh(&srng->lock);
>
> ---
> base-commit: 851c0117ee50b0e5c417cb9f85f14b43c369fb70
> change-id: 20261210-ath12k-dbring-atomic-b686833c1ae1
>
>
