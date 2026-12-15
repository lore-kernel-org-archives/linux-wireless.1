Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331594;
	b=ioLRJgSwhrJQuOVau59Gl54G1z6z07XSPNwlg0w/Ix5Aa0GEzuQxoxtvaNeiRSwkKtJO
	 VGiJgrgMibEIcLUtw463m9ZwSQMv17793ZoNiLQk32Ksksbdm4zcrhNdQDJjqAsnpWu1t
	 Gvc5t1KTkYLgdLNq4qp3ivFcVkPOUMm0gEBwa2cCpGxBgW37WQtEuH0LlmJPC5+UUpaQc
	 SOzBqdgme4aZmWUIVI3YF/gj1jP2KjKauAzhUT7mIr+/nuqhpQ+SJxvlxn/LGAiJ01Grw
	 o5fw5fX3gRpczat0VNnZcrGOSxpr57UhN1s4vLCGbkHFj55HiBqG0cqXV3ZJi3Pv1oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TFvdBBRTvHCNk4N9dWna0iMZVULGeU4humqqK9Dr5hs=;
	b=S8N+FvEfmezGTms3h9Z/WPs0QCSt8/i/TCnlJ9QSQ/rbebPUe5fspfhB3tEWoCF5xPIQ
	 btkyGq/TGW6huIMcsIpukZrCJhYofYtcCwKe6l3E3O4GIuMSxFeuqeFhEXgp3SJ6xNUi2
	 Xy8ey6WKhyGY4UaCDNU3Jpa+hWQUq9XcLLGRz/6wZU/ZYgp/SGabsraqt7YPctvaV9g9l
	 9r/4O9MlDvpeJOhIUgBH9pxuR1cZaL8v3RIA2M7UISRwmHWO8xeVpjiaMOs8bPqRBaNLL
	 r3k0tDz0+ylbTf+OtkvbxwwMVOYFCaNzGhlCAoI528c3t4ugLR4NV1op3kweA2zlg3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C26Kb46i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EQKD9EKp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD91606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD91606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C26Kb46i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EQKD9EKp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF93jQM3215748
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:46:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TFvdBBRTvHCNk4N9dWna0iMZVULGeU4humqqK9Dr5hs=; b=C26Kb46i6aeBJI7f
	HCKyUvwggEEf/CzUuP4hvE5EsUVSs598XEY9wV/YerHM2w8niE+HA0ZTodjqqw1X
	wk+CRXYWwtQlqIvhl6IrqKVJjO9uNP1XlNo39ssNBCAMc4BzG5RE8C88OnVsoapN
	+gr/u2LkAuwwx2i4GjE4smmUAXTNrVjOjgJV2SsiqIppkJXrZpsmJBPCEIDpe0CK
	pp8uEXuNGsomj2t2GtSI7APRjXTUU3+RmOL+neH33Xrje7AWlg1wG/HXCpFZPIpI
	B4GJj8GnRlZWdJUyU7scVSQem2ofayVHiHaGS9XGKBiljhaBMYY1js1mswuIaXre
	rLxiPw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtvhr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:46:33 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b08031759so131106885a.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 02:46:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331592; cv=none;
        d=google.com; s=arc-20260327;
        b=DnxwxiPpV84DujpmvSBg29P1FDeSqxe8Mn6jnTDhzqDnv2hSwp3ze/LrTHJD8aqSHl
         5ag3kqwNmE8AKEA8Mha8XtMiv96I7AZRLPOq374tISR1ssK2pzluMZXOMmmJlXcrdCvK
         DkW67ACYrYYxE5qvVWPHAH4gXwJ//lwHREpDbp5PeZvEgGJPVSw/NwzUSM//qtuGjqQ6
         aR1vnhkWGkgL43jGgRLjOINFZMnBcik9UbxW+Ex7VBSHVzXLTrhrmFuGXnn0hubFCueC
         KBLcd0Tbkrm/nhUX1tHbeoVZrYGHw0At2yrVutoa3nBhJbZm54SDtUQ+YLDEBwj0c8eR
         8CMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TFvdBBRTvHCNk4N9dWna0iMZVULGeU4humqqK9Dr5hs=;
        fh=5/smAr0ebA7D3mJMDhr2+UvEFmNFCKc15VfHh2WNdIs=;
        b=C2QxbLtCu+Q2UxqOcb/Dj9xs9uFNIiPa9Xgcjx4uEKE/Ak1Py8LBKWnq9R7PAFq7Vy
         UdJs37PqpN5Ur8CLTG1xiLI9fJib8LERt4OQ/i6JTP4k98l6L84ofPBOI/9b0v87mNFJ
         qE2NXvqnRxRSOrSXqsXhdsH2/4xCRHpM7giKdJ0HAYRu5rGyX+P20wW/7cA25lieMskV
         gX85VLPKHFMqNTOuHsv9leNLy+2mSoVXE8ar4FndAK2t7cQaW5EE1Vsdeeaeq50AmDAY
         +kDaFYLm+IR3Y/gHui/xQi3OtdY5auXZKhpY2vz4P4VJpztNgIn5CA9wDOshbYdFTQlW
         lKQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331592; x=1797936392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TFvdBBRTvHCNk4N9dWna0iMZVULGeU4humqqK9Dr5hs=;
        b=EQKD9EKpr6DRGbjAesNCjFofYIqd3SZ0/UefsUoWLwehB7Iq+kSHm/i+jkowOOr6wA
         ZxPlufVU4o36ef5bvGjKTRBkwEdzNDPncfkwnzFmOemxLbSiitYodl5rwrmHXb7FUZHv
         18V3QowrZ9c4AXprleSwav8H82PvVcwONTNykNNMNImPj+0bH7EvOTscqVbgKK4wIgKH
         qscuxO0PGNPWZwbzjrb/bNiJdFZuzyDDpjsbfBzU3vnHyTv45s63HFfh0TwpaxImYmzL
         8K7Dje00WtV7nsuHC2ytIS3+42hK0vVowKtizPLt1+8lL2lsAj5l8i2cQWDr+8JZ+h4x
         QnOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331592; x=1797936392;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFvdBBRTvHCNk4N9dWna0iMZVULGeU4humqqK9Dr5hs=;
        b=pmDbqln55zD/W7bnhiykql7ECheLT9yu2e3hZTmtogtZP4oOZ4LxZ9Hm+GAZNdpOYt
         wgvQmebBFPARLkUUF7I3cphZHISrUwQBcDevsVI9F+R3ZTys6lgrTKtsPv98yJoK3XK1
         CCQ4aK6j0ksFir1XJsnl84U1nX0QI23mfxWzwHiy6es2uUuTZCIvxf6Wob1ochwchno+
         vCIZfpe1huvApM94Y7mllZQ7N0AuKSfcf8a2rZTJUFdToul2SXB/bRI9OUQKV7dgk2aA
         SFJK7CPY9eLt9NtEubKEI2FDPNSskebHOtcs0Nq1pbQY5gf/7OhIW1OmAG+m5rcyEYc0
         adaA==
X-Forwarded-Encrypted: i=1; AL+hErG2sRy8P76121BIlSSTPkP+PyXva4gdM/ja7pVJr+cGRD3AmcKN/uwPIzH3Qwdl17SXovYqHS5u2XwgbBBIxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGF+Xv2B07WykmJYDY4y+uFAzYX6S5wCbc1l/nFcY1ODMOJbhzz
	X2FEBdJAe9iTflYphyeBt6i3HyhPSK4cwuHVhADc27BtFfdYxUy5Wwr04xFsH9qb96BIfOuAvz0
	c5VaH8bu3CDMD0CP/ISekQ2lgMhBVehZG2dss3xoE32BhO0lXZUouW0DYcFHEvzx/XKuaVS4hXW
	eOsMqC4D319bX1F4tYF57BS43mciDBiZ9xxNCuqp7WJGX3
X-Gm-Gg: AZFdTZes5MBi+tJVJqdTv6ActeK9O2D/wAA4ErYP+ak3JBlthSmHt/UMZQxRqOuN/gN
	tkuIFGdPtE4FcGwN4mUlBUawPgOPpDYu8MYjcJ1F/rR+czlq9HHza4IrvnO/jQB5frIcg0PU5Jd
	CEJf00tanACUadu3MoOsvegi8ekHj2aWRNhDswKJAtgPOjoxvzbSBk18fK7x9LcpRa8tvviasUJ
	eoF0pXyGu+HJSaGNLHdoVliSMBshsDx8JbC/OfTXCVA+s2EDiaKFqC0nd8Mfn4p4V8mtJrr+Zrg
	Uwm1IHvg9FS38fWpXbYO/mGxsdkhY0oGde6IL8E=
X-Received: by 2002:a05:620a:3181:b0:94a:d2a3:8cbc with SMTP id af79cd13be357-94b003547e2mr1929269985a.71.1797331592358;
        Tue, 15 Dec 2026 02:46:32 -0800 (PST)
X-Received: by 2002:a05:620a:3181:b0:94a:d2a3:8cbc with SMTP id
 af79cd13be357-94b003547e2mr1929266185a.71.1797331591928; Tue, 15 Dec 2026
 02:46:31 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-7-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-7-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:46:20 +0100
X-Gm-Features: Aa3M54p6emXW_IL_gdZ4-_00KKi8nixHBmquwBrutHVbpJceXtm8dKd_pwmCcP4
Message-ID: <CAFEp6-0kPoyg2HJvAC+td9bO266NYFP=kLeSCBvvvLztU69VLQ@mail.gmail.com>
Subject: Re: [PATCH ath-next 6/6] wifi: ath10k: usb: remove the experimental status
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX3wukGEfsfDiP
 HoFX7XqiUvr+E9ii/AQWat9zcqUTW6JgPNVLJuk57d7bLVSJuhECWC2+6tMc0hCO1n3Ql6M3t+X
 0FDkqQv4ZsJeTiXwVQTfnZg4yMdl4JE=
X-Proofpoint-ORIG-GUID: C5pqJ1VHzv1RYi6f4y3iXUw9kAtC_djo
X-Proofpoint-GUID: C5pqJ1VHzv1RYi6f4y3iXUw9kAtC_djo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXzSJEMlwPHKvW
 RwQ3HrlyvDS+rb61F1mZB4rmKm/0wYWQMU+MGMCmpOH7x8/5aonjO9R21RZ3g6MyWvybE2LBlzX
 wHOKj7j3QNG+8yWTPlcDKqNcQtxkjgn3kddYoQQ1gONctkgsVmLppXcNYiHR3cKay/bxecUkiBY
 /v5hDiKc0fMU0FWAPr7vuWGsBgTrlx8DPpRLYaUf1yTgglAjIZAg04tujAMCqWt46BQeDEvzGWS
 kxwDs8DBW1p4mJL8yVfhFJNJtuel7vhMSdiNBHmVtxNWJMzNeEzHA19szI2ej63HZXkPnzVe1sI
 4ak0f7vwLXnmMYmaV6TGOxezi+pjcPzDa6gQw9h62Pz5MmMPJ53aBWvKCFFhAk4OZLzrED47e8/
 MU0ZAQ1UnXtfM8cC/ox2QM+qWU8P9lM8ujkIwG/2XHGESsLsKWZgmG2jkyTBkdb88Is6rqHXFV0
 0q0sPOQzAE6hBp2g9sw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b211a89 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=JirwKAUZC0CI7pKXUxsA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042

On Sat, Nov 14, 2026 at 10:09=E2=80=AFAM Tomas Paukrt <tomaspaukrt@email.cz=
> wrote:
>
> The USB support is functional now. A QCA9377 USB device can be probed,
> started, stopped, unloaded and connected to a protected network, so
> remove the warning that tells the user not to expect anything to work
> and the experimental status from the Kconfig entry.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/Kconfig | 5 ++---
>  drivers/net/wireless/ath/ath10k/usb.c   | 3 ---
>  2 files changed, 2 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/Kconfig b/drivers/net/wirele=
ss/ath/ath10k/Kconfig
> index efb9f022d8c6..a727cd73ec09 100644
> --- a/drivers/net/wireless/ath/ath10k/Kconfig
> +++ b/drivers/net/wireless/ath/ath10k/Kconfig
> @@ -34,11 +34,10 @@ config ATH10K_SDIO
>           This module adds support for SDIO/MMC bus.
>
>  config ATH10K_USB
> -       tristate "Atheros ath10k USB support (EXPERIMENTAL)"
> +       tristate "Atheros ath10k USB support"
>         depends on ATH10K && USB
>         help
> -         This module adds experimental support for USB bus. Currently
> -         work in progress and will not fully work.
> +         This module adds support for USB bus.
>
>  config ATH10K_SNOC
>         tristate "Qualcomm ath10k SNOC support"
> diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless=
/ath/ath10k/usb.c
> index 9804ea0ffacb..e23d87c84069 100644
> --- a/drivers/net/wireless/ath/ath10k/usb.c
> +++ b/drivers/net/wireless/ath/ath10k/usb.c
> @@ -1081,9 +1081,6 @@ static int ath10k_usb_probe(struct usb_interface *i=
nterface,
>                 goto err_usb_destroy;
>         }
>
> -       /* TODO: remove this once USB support is fully implemented */
> -       ath10k_warn(ar, "Warning: ath10k USB support is incomplete, don't=
 expect anything to work!\n");
> -
>         return 0;
>
>  err_usb_destroy:
> --
> 2.43.0
>
>
