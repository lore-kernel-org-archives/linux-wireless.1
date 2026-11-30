Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045451;
	b=fvP+A1jUz47CbRnSYK+cPO/t4m1Y/S6plERihvNiszN3U12KmSmKvSqcuMW8RdnfSCQw
	 1HSOYgXblLjNBODcS2ytdo34DA+xkvXdA0o3jAL2t7FGfuxmrAqCeJd0vVB/B6gOUIA59
	 I+N2RxlM2NgSYkzYMKFX9CSxYDwGxsIngrclpy45LyZFd2n7XEX+Ryt8DEIvd5sNLrACT
	 jGMAf0+84jT1XudduCJe6HCJqgf6IE6tKLHE7AEMxDgNxYEiYN1jN+W/IHLAI7sskrd8D
	 xaWr+O0fJMqcQ7fEfHzzdf6V5njkY8ZCj3PXDtR63N1w45yfLp5X3OahnTXDWoAxebg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P6/UYLiutKVVmv1IoIMWrm2fZBilVYwUnmAjYRfdflM=;
	b=KhlzYx/zDF19bbSAlB04kYifkNxIe6LUXYzlOI8Gx6UjmnidntAhti6fCrM9GXFMlSYo
	 R6LI+JgcVT9uXdaj++TaOXmJMasNR9noExGwLdku+G8FX6n/Yd/PrZDBc9pN07ilAawxy
	 YXLQ0vLZwcSEWWqsl93NPaHn7zJbvaZybb9q4Xc9YvnMpqO8UPGnOu9SWUwR/AfxKhcYy
	 lXvWx73af0IwxkYOSVxbgYAK5qPYxwjgxB6MIXggFPpKoQkEn8p1A/pBtHUXvTj1rdf2f
	 G5posQvmDL6a7aNFVLzNjlzU+6ZFRjCfemhp4DO0k46B9aacI6jVK0/mtROTRcqIatw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IaYtQWBr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=If5yFQkS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C6A606A325
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C6A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IaYtQWBr;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=If5yFQkS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Kdl2764095
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:30:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P6/UYLiutKVVmv1IoIMWrm2fZBilVYwUnmAjYRfdflM=; b=IaYtQWBriO7jRfhk
	96DjvRz0R+g5RzntbQNXg27NzYvYGpsMIqPQjBLIs9SrihdoU93Aoht9xEc/TVD5
	rJHdvQgfnt1CKf6KoNGiizUQJ/pziJKPrVk+SL0+Xgd1domC/e+NyQoQj4ciCsL7
	0jpGU1Zw3co+sK6cDcuQq4NUCBEPhmUNKurjmDvGrf7AUM93qsZny3H0I9wMmUe8
	P7oSo5Wvtk64Ud1qdsQtw2aiZBlWyCyEbWSyqma+f+YK9zR21HRfGTPWW4P9KivV
	o+bhfXNzAHBKloIBwk9te+vQeml0BuwR53BI9NcUZPeBTAhyfR9rTUJiqmH5zwxA
	T9sXug==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95nds69u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:30:47 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-869553205a7so133574427b3.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 05:30:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045447; cv=none;
        d=google.com; s=arc-20260327;
        b=NY7PxSDOgik/qti3p8G5eYE1HgBSgsrLsRQWPER1OfLokVJzIs58+KyrilTsFmiaJX
         vArHdMjyOurW7NKoPsRfgRgVrYU+rigDO9pUCitJYC/o+7v2F6uaBlJ6Blo/T7PpfTR6
         cge9IfQxZqEID9jpGfqkQcXhLk/MqrrCsARWne3GXQiWaJBj8TwQrKrTpvPVy55QV/1D
         I6mDaoRQMwCJDK1ziABVHjw6+JRDuEzSGg9kYE38Y5QaOSOqs+d/c1+b4YH4Gw08mu34
         mQ0wDKgqZ97nV7ysIu0iAlfoKJR1KV6rGVcqas7zd9QQHuhvCJA4ax5CZIdnK3DV5lft
         QkGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P6/UYLiutKVVmv1IoIMWrm2fZBilVYwUnmAjYRfdflM=;
        fh=QgKHEjf1kqw3imJJ0KGw+xo33vGs/QDTJ3ltOxbJLwY=;
        b=HGntFkcdlvE7AlQ4uzXD1dFlqiU+MPWv/h/abEhOOJgrn/EtRT/NCRg27Sjt6ludK/
         sVngzGdrVy7zEsJJ/70tfrtnIBxAB4DifzdeFJWL/A0974oRlcAD22pb7Ur9QxeS8zTH
         epAIM6+EiKabnlz6cMR0ISeZ4F1DwvXCXUssvsZqs2aZHxMsD6dpJXwqrzjUWHJhOtHZ
         Py7b99Hv/SqsLNMcFXN99jfUSX+ZPdcz5lmqC+O09f+w2Tooxkmv0OgHf78uZViyJwIs
         /xoIdyZZaTFH5O7mOo7cqoJpPA5Yb1QAKT79QxnwpQJJRazvA4IxxRVqII3E2H1aSiYI
         PXxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045447; x=1796650247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P6/UYLiutKVVmv1IoIMWrm2fZBilVYwUnmAjYRfdflM=;
        b=If5yFQkSyowS/T1Cn7+eoHfweqQLibPg3X04TIC/dpto3Ykg/caD2DB+oEO4z6YrbV
         lVmtvvGhxy/CyFjtDOBpH+JYaMJToNFbhJXv7cwmgV+ejtzsHoyyGaHAOJIi3tJBWLgg
         Oq8g30yOFXWG2lWROZDuQsrF2CNyML2IpLe75JK1PaHuhgSod0EjDQIRuGmL1GLMc+MS
         E2PcQLrAqXU/C9T92rELz5kH1mlIOf/xRGjdB5C9eGWaK7+evJffdfLFmdI970PHTiFC
         2mPQwDK5si2Wr/DkJwKADO3CkzyeCjz0dU+LYWbDzJdrEKMIWKCnaf1w/3xS7NgOwZ8G
         Cukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045447; x=1796650247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P6/UYLiutKVVmv1IoIMWrm2fZBilVYwUnmAjYRfdflM=;
        b=LZNaiq3Tw0JIpWpBOYKVWPE8Y7NpGI2xXWV3CsKqe99MdBsz2gv797Q0fZMKuxy4Kx
         peqGJQTiWSeSlbWxfMvQDMEOb4XXKRskVezmZn5jeThB2DYIJ6r1+rX1UBjuQ9HIBtlN
         /eY34YclnKW7glBXi+MM/dpKGmydgCzuEZbE20O1f8gmNv5HNVFc0Aq7GMqVLv89wez4
         ZkWfqqN7TOV/vVgOyqlj8gQx9sWaHuxXdvC9bAOGmafXhV6/fnBI+S4rdDUCOl+j/y5w
         zUELsaqvpgjbjBdYYN3elQWmbYEwAJ1Bq/d5O1+rn33em7OB+X+3P2XQaIN1D1q7Q4oE
         A+/Q==
X-Forwarded-Encrypted: i=1; AL+hErFjckJgM6uDJfz7OuJxrw/fW0nOja7Wk+YCdfpzU/x5D3NepPtF2YHw/oOyow4VOQhfbc3JkIiQmOI6Oh4Qhw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8I2/K/RhyStmQp6XmwJ/JUOBMajZlDHITiRG+Cn1fPU/3WxP3P
	mYB5l8RXIjozpJak4qA1GWbN1962acrHlgLfSAvXAaVrIA7IlnuTHDumiGn1PA5c/0thdP8TjxZ
	mGcutcAHvM0jksFMgg6Ui5EvONAuiH/Oxj6DODKl3R90qOds+K+/1YshMqn/iMf+MmcDDKbHrop
	RQIEmNcVcTT9mroWFtCfdcE/dk71+hzU0VUQzTc5ClohnX
X-Gm-Gg: AZFdTZfOx2JmyiTPV4a6pqh9zbjnirxh/WY0P1JOqkPhwyNwuC76FqwPBb+aI9F+tjz
	B1l2DdWaGrDQ+mlk8d89S/20T23ymXGOW5heAqCU6MuxiGaokAq3lIp05fIfHEXCKuWV2oB6WDv
	lV0WyGlrnvXCGf8uL0Nok9TCISa9DIgXcsPHE7KUL2J/O8yM8X3FPLpqlN/MjmjcGJsePMyRK61
	rwlPoHd03vE1ILIoCdWOfNVb2sCkBz4o5wGnJg+ZJtArrhbwzy6SpORq8erNLKSHkPmanG7vcdu
X-Received: by 2002:a05:690c:b1d:b0:8b4:dcd0:c84f with SMTP id 00721157ae682-8b5204eac4fmr149516257b3.47.1796045446320;
        Mon, 30 Nov 2026 05:30:46 -0800 (PST)
X-Received: by 2002:a05:690c:b1d:b0:8b4:dcd0:c84f with SMTP id
 00721157ae682-8b5204eac4fmr149515797b3.47.1796045445596; Mon, 30 Nov 2026
 05:30:45 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
In-Reply-To: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:30:34 +0100
X-Gm-Features: Aa3M54qiR19T2_HnjA2VRy4BxeqMZUjUTEneB4li7aOsYWYiInBsexG_AJ3LmHo
Message-ID: <CAFEp6-1qo-72SdHaYENZbCfb3eW5Yb2gUUO3e_4P8vyjti-CrQ@mail.gmail.com>
Subject: Re: [PATCH 1/1] wifi: ath10k: fix missing unlocks of htt stats buffer
 synchronization handler
To: Morgan Wong <pbodq2@gmail.com>
Cc: ath10k@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d7a87 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=S4714KZlsFzFBFEp2lkA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: bp9q4rBXi0JKJxG6W9IISeWA_jGs_-EC
X-Proofpoint-ORIG-GUID: bp9q4rBXi0JKJxG6W9IISeWA_jGs_-EC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX8QZG98aH0TQE
 L8aRs1AcSjmANSlkznMtzwak6+a/AMLcISYxmA1/lkIMTRdR5EJO+z330OVURvgpzz58OQAeF+1
 bZqCtGJfVfrrDyI0p2jzVYtVd/Vo7G4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXyF68HeLBt7Cg
 3Ey9iBi5sOvOyHb25Nq7nKTlPsZCQcavFvNSfm2ToroqJJ2NW6uruIdP1N/dTSGcQf/zLMbSPVm
 SyE3BMJ7HvC4uLnA8VJ6UiOh6IEuC45VHnjdVtHBuXG4PpCdo2XhqwzlaAs7GFzhqr4yuVqYppC
 meYtzjb75Wq27w+kAS5lDxq0hYrZGtl2VUkwL6SEVvDM1Tdsr6viUcltBjok6CArpYAf1pWkTbt
 gAvdTe7RBgYvuKgrAISGQ1rr5IjJwMcNYdVvKdLVJ8QcxFnMFZz1pDePfOTa3bsjwYxI5gDGLEg
 L6Z9yp55Io3rZ0Nvk/LK/nqoBc4vlP7eyH3iBkBpEf2HX8jBEdb/3aPdrjaEMIoQpGR3V8mOpMR
 rnL8Xsb1RiBB7UCXYtkhbRTdPEV4u/Us1XdM+4Xw6PRxfN/DMur2blaUoVkTSMvORCjlJtDkHE3
 zknpuzCdRezvdtxjeTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053

On Sun, Nov 29, 2026 at 10:03=E2=80=AFAM Morgan Wong <pbodq2@gmail.com> wro=
te:
>
> Unbalanced unlocks or repeated locks in the normal path cause kernel
> stall in the long run.
>
> Tested-on: Linksys WHW03 v2 with both radios,
> IPQ4019 (qca4019 hw1.0 with firmware ver 10.4-3.6-00140)
> QCA9886 (qca9888 hw2.0 with firmware ver 10.4-3.9.0.2-00157)
> on Openwrt 25.12.6 (kernel 6.18.60 with built-in mac80211 7.2RC backports=
)
>
> Fixes: cec17c382140 ("ath10k: add per peer htt tx stats support for 10.4"=
)
> Link: https://lore.kernel.org/all/1475852332-18217-2-git-send-email-akoll=
i@qti.qualcomm.com
> Signed-off-by: Morgan Wong <pbodq2@gmail.com>
> ---
>  drivers/net/wireless/ath/ath10k/htt_rx.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c
> b/drivers/net/wireless/ath/ath10k/htt_rx.c
> index ab2d373b4750..59b575dd5776 100644
> --- a/drivers/net/wireless/ath/ath10k/htt_rx.c
> +++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
> @@ -3942,7 +3942,7 @@ static void ath10k_htt_fetch_peer_stats(struct ath1=
0k *ar,
>   spin_lock_bh(&ar->data_lock);
>   peer =3D ath10k_peer_find_by_id(ar, peer_id);
>   if (!peer || !peer->sta) {
> - ath10k_warn(ar, "Invalid peer id %d peer stats buffer\n",
> + ath10k_warn(ar, "Invalid peer id %d in peer stats buffer\n",

Unrelated change.

>      peer_id);
>   goto out;
>   }
> @@ -3965,6 +3965,11 @@ static void ath10k_htt_fetch_peer_stats(struct
> ath10k *ar,
>
>   ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
>   }
> +
> + spin_unlock_bh(&ar->data_lock);
> + rcu_read_unlock();
> +
> + return;

NACK. Have you actually read the code and the patch? Please explain
what happens before this change.

>
>  out:
>   spin_unlock_bh(&ar->data_lock);
> @@ -4017,6 +4022,7 @@ static void ath10k_fetch_10_2_tx_stats(struct
> ath10k *ar, u8 *data)
>
>   ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
>   }
> +

Unrelated change.

>   spin_unlock_bh(&ar->data_lock);
>   rcu_read_unlock();
>
> --
> 2.56.1
>
