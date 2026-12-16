Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437775;
	b=PTPkRHSwFRo66BLvX0oCHblH3t1rQ8QOLCMlJQSjFN7NtcHaNJSCGS2SjSXULOsQ8nFu
	 zn5rna2oBvFY1RArAcVD5jc80cKqSGGdSV9Lrc7wDxtTaZQaFefcKhqQvYIuzzkcfyQmh
	 3ZL/81ZE1jz/ZxQK22aozaBMInR6IPE/qLko0e3/CSRSHuT0KpGHs8t2jbt6BL3TcOUuT
	 lf875LxbxDcJJwpcLFJ5T38Z/M+Bv/xopsRpreKNYc/FHDzAbvVqMAuNaKUAFAlaidnI8
	 k9JbEOHOhQ/8wKL8Bos6tFHRN1THufx7RVzrJtDpgMZH946r6oI9WmSXtaMqM7sQJcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
	b=gt/E9FiC1PpaQ3LEmy5M4axBT3rk9EBRp1erXfOsQhLWY7u7NcfSxXA62FX6qLlK7k+M
	 XKyOezCLgkWdNSkH7N8XdCnEMozVG0TI+7hC5plN3na+YIyIgwqolee2Gk+xAKxoZaj7m
	 SV6/hcNtDzUPael0zCIC5Zs8hn2XALw7JC9NVEDdomEzOwdU1TBD3JswOITZ4qH2LNHcG
	 XJcEZAjxCu0nc1mZCjV7MNfX3yFDcCUZ4jYoEB9R60wY0520I+n+n2K1NcrvAFin5SD6i
	 KGTH3ADie8RAuv5WkrajJh0VSeY9Js6Vv+buEOtlvcbE3Z/9IbklLWH2dIL+voqi35g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ex7afBzl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUAA98Ej;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663B4606A320
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 16:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 663B4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ex7afBzl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUAA98Ej
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp4pG1970303
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 16:16:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=; b=Ex7afBzlm+zracIm
	wv1wQmnzCPTByCO9s89fUa23kFQqQJDQnilM0momcXorGQn5Mt+7PUr5EcyfFCZP
	39fNHvW04QTHtKBnUYAwq7zlo2WKa39XWpVZPbOTL9zPtDi/+pKW1uhrQyBA9QDm
	PpdZB/0hEFqmbZbaZfYUk41MjMXkUUoye0pK1wtBo/A9E7/B+jdYhkMOew85uFee
	oT/OQtG3HLv+m1PnDTR0uYXR9L86lxj/8uHjy+tjYUFuGundmL2iJxYksndd/lX1
	EOD3VzhGPEuKTVYZMQr4ssnL0aJJk20qGNAz81g6mcvKn9O8pm88/j2RDldb8Nf6
	wybL8g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h0fp1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 16:16:14 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a603517dso222661eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 08:16:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437774; cv=none;
        d=google.com; s=arc-20260327;
        b=VMhZXW0iESSLTsc80tMx+tw69GpsuPqlOxH7HSO1IB7hZ7I9pvAfYsz7TyA8WtpIMY
         uNh/0i9gcQD/4azBNmhtvO8ncYtJIAliLAkrDFccUkXRqsfv+pmlvz4v/pQEsDenXmuj
         R3yUoY6CNHjpIJsWWkC7meeRkw8If+cK0fSKFjsfTCQpCmzeGreGvrQo8L/WB5l80dvG
         Cxwx55JZxecuw42MneOuJma+jqMUfMzosaXUbFgJU4lwBl2NAEhjjVfuc/Q20RGQyt3U
         o3TXtUuPVDh8iagmKuC50uB7hfLnGB8V7u0KTQwh1ZXmOjfjQHBKLMCAWd+WkWGJRZiT
         In1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
        fh=5oO9H6VQYUxfuIasdtukktF14FxhsrB0JthSwXDbmBU=;
        b=O98h0/YpFjOiVemm4WSGeQc5mMEPTo/gqAN+ScC5HaEuAvfCg5ZFaTh2+0qNghEqE1
         7twDZkoNOTziULhXHqPmXhpaDtpZ0qExi4mPhv2iUWJIK50JgrjY+eG75akJDKX7brHS
         eOnKlL+OZhl2lXeiwIahts8+9N699IvCBt6EgM4ca3m89AMBaXCQK5ulLPWAdzS6c7MT
         Ouwa+Pgb/mjXck5zhwfczwPFE9IdeqhyKkSXZKM3CtwthgNdOA2M3NjeQRIvKeZPvJsb
         KCPn9rIWLBESyFOTcpmC14zpkrplaIiJHSZHFc4dRbxRg4R1L6QV1X8nM9GxxQgNdJCN
         3sFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437774; x=1798042574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
        b=OUAA98Ej+StcvKh98Ww/HBu7pqJZgaY8VZLwh4iiCN6P28A5hR+84AJFCFkB9j/peD
         3e7knabJ9puzO+P9INRpUWdX871JDdX+oI0vL7vpzWgIWLVAb7bdaNdL7IAKkFtJwIAj
         bY6A86bbdbR657j902vYfpv4rucrzzXamUCNZHorF7PzX3YtmSlnb17bzBByzDteHFEw
         PptvhTITuCjyr9ynGoiYODru/FA4tBg9ejEMnhyJEWX5OUZKUvijWnQdlBWPg3T517cX
         da3MhGYOtETKFNzweeW07Na2QgRdTE1xxjd/lrXW0UrU7jCsIHddECyUfYXw2NX9PWUd
         9VIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437774; x=1798042574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
        b=FX1aIa+boLnCYtNvK9zOnIchvN4GHOhd6RbzOf9izHcGFO1lVHo9gQpVCqi4csgIh+
         s0SLjNbzTMcbID/uZ15w69SeZrKbQqhqIxK9nCKr6MwYarzp4eIwCp+JuZIZn1dbEQCl
         gPuJp402kZU89+ddtuNCimGQEXW70a3VxVkRamUpcNtnPwEhhbWactMhjxtZVhDYd0eR
         mmbGHOhlyDrHzn9BgE8veaUvYJmsqxH919haUcqt+9JlnlFcHVar/dotRef3mbjJLNAH
         ZjdoHx1IoKLKSi0VsX2hIIjubGkR8tcyn5WEgkDQHjrkVkyl5U5+mCNbEOGtxIRciYfm
         trIg==
X-Forwarded-Encrypted: i=1; AL+hErHsXtEzCZL7R65ZfaenFZX5pAOnvFTJCDl1QvzOJzstcwWw03EKzUvygwiExYMziqCvBX1ZYhtXCiBPd9Kk4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHAV2sRL5h6KgfGqCfBkCJ7thQyY7YkkzZhlvHCwEdemd4aWdHi
	nDNIWB+Irdb3X1b+js5H4oLxABTcu7H/YMrbiYnU2DGncvXSpOKEXbx5dRFvKWC0Digm9fmHxKW
	xBE1FDePId59pmNWkxqTgkKQn8dmdCCB1txZ9k+2dd8kiN9sAK/U/OpIgGeoNUVQBjujyuiNSah
	U7JJoeaYPQrOaf6y00GV9eCiK1180WkpTob8br0Y7QRoMo
X-Gm-Gg: AZFdTZfeaAq3xuV24r99kHqM8KwZRlAs61alCtoZDLc0xTlA/M/GfWA1es8/6GZRbCI
	pngI7zeifkh0fnWidrPmQTwBYm2BSfwbxaGJqKzq+UnjiwEwvYqdaXAHrckvCwsPsDhmstjyld4
	s2Ex6hAj6OLa6i8a4tWWEPLuXFaZjMKHkLOibdA1cnM52ETG33IiVHZOcJV1UVFZSYYmpbelm5M
	O7w85vhzYbPev6IVLYSPXABrtlX
X-Received: by 2002:a05:7301:6910:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38a53f47a88mr4253158eec.0.1797437773601;
        Wed, 16 Dec 2026 08:16:13 -0800 (PST)
X-Received: by 2002:a05:7301:6910:b0:386:a8e0:ac22 with SMTP id
 5a478bee46e88-38a53f47a88mr4253125eec.0.1797437772852; Wed, 16 Dec 2026
 08:16:12 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261018171803.1545946-1-julius@bairaktaris.de>
In-Reply-To: <20261018171803.1545946-1-julius@bairaktaris.de>
From: Tamizh Raja <tamizh.raja@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:46:01 +0530
X-Gm-Features: Aa3M54orp_r4M9OXcmI8RB-wPv33J4CS0gm-ixJH_JLvwl9ilQHL_XujSnNGz0M
Message-ID: <CABkEBKZ7JVGGJX_3w3UURwojdL-afTWn80xPypBr=MkhVhA=vw@mail.gmail.com>
Subject: Re: [PATCH ath-next] wifi: ath11k: report TX retries in station statistics
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org,
        baochen.qiang@oss.qualcomm.com, rameshkumar.sundaram@oss.qualcomm.com,
        john@phrozen.org, kvalo@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX2lD5swBlbOAQ
 4zE483s2zkaWR68o8vVN3tfz25cE87pibZHmJwSk5wO2Q9Lg2rseikW2oXl+ganN726wxisPGsw
 MJuJs2bqmyKTiBbFQ4B+OTTeESzc9W0VBs9v3T6qgqJVkG2HDiUZMitPr+wXrAxX/BTdDUZ4ibJ
 Kqn1iFf6UyMlB7qmiGknXRZtg5xvhfrthJgrscxrjLu/0ildZWonlJyDVIc4zwvFE/bwYRFzmUr
 2cHalBRKTWHKepfam6zgUPOUXLnGD81urMPZbFNdidvjfucybV16dNMJ3vK0JdY4zUyU7qMqdEX
 P2uXzwU8naGkb/qRqearUK1UptAG7R77BC/fyzuTVNRHcVt3rBieFdtlVhTGLLWZ0W//nNdeYLI
 j0xHrsBCxlSj7P30fZmDJJoPPeoymStTPHmzFVEixnVXipPrvYD1xPb0f9pBk4e8NFJN0iu8Qcd
 E7FZvGOpI62bxfbhCrA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX8YO6CitSmP1P
 1U5N/5Mk2ZQFDKWLf3cuFYhaTqF5XTkw0mW7jR1NR1VAZVgAsUG7WcuN2ViSOhkNUXSECcQg6Oh
 O5LN9BBv3GluXnLnKkOPivpe3kpPyoE=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22b94e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=RHWpWO8wlzsXRCjxs6AA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: El-wpYyIwmzF_a5OYNKEHryJkw0unar5
X-Proofpoint-GUID: El-wpYyIwmzF_a5OYNKEHryJkw0unar5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064

On Sun, Oct 18, 2026 at 10:48=E2=80=AFPM Julius Bairaktaris
<julius@bairaktaris.de> wrote:
>
> ath11k does not fill NL80211_STA_INFO_TX_RETRIES, and mac80211's TX
> status accounting leaves it at zero because the driver reports no
> per-rate try counts. The HTT PPDU statistics carry the MPDUs tried and
> acknowledged per user. Report the unacknowledged MPDUs per station as TX
> retries and leave TX failures to mac80211. Over 6 runs of 30 s the
> station's TX retries track the firmware's pdev mpdu_requeued counter to
> within 57 MPDUs.
>
> Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
>  drivers/net/wireless/ath/ath11k/core.h  | 1 +
>  drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +++++
>  drivers/net/wireless/ath/ath11k/mac.c   | 3 +++
>  3 files changed, 9 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireles=
s/ath/ath11k/core.h
> index a0d725923e..f7ba888b61 100644
> --- a/drivers/net/wireless/ath/ath11k/core.h
> +++ b/drivers/net/wireless/ath/ath11k/core.h
> @@ -556,6 +556,7 @@ struct ath11k_sta {
>         struct rate_info last_txrate;
>         u64 rx_duration;
>         u64 tx_duration;
> +       u32 tx_retries;
>         u8 rssi_comb;
>         struct ewma_avg_rssi avg_rssi;
>         s8 rssi_beacon;
> diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wirele=
ss/ath/ath11k/dp_rx.c
> index 6d95f7b343..726a9fc807 100644
> --- a/drivers/net/wireless/ath/ath11k/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
> @@ -1454,6 +1454,11 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
>         sta =3D peer->sta;
>         arsta =3D ath11k_sta_to_arsta(sta);
>
> +       if (usr_stats->cmpltn_cmn.mpdu_tried >
> +           usr_stats->cmpltn_cmn.mpdu_success)
> +               arsta->tx_retries +=3D usr_stats->cmpltn_cmn.mpdu_tried -
> +                                    usr_stats->cmpltn_cmn.mpdu_success;
> +
>         memset(&arsta->txrate, 0, sizeof(arsta->txrate));
>
>         switch (flags) {
> diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless=
/ath/ath11k/mac.c
> index 1a237adaa3..066a503d76 100644
> --- a/drivers/net/wireless/ath/ath11k/mac.c
> +++ b/drivers/net/wireless/ath/ath11k/mac.c
> @@ -9435,6 +9435,9 @@ static void ath11k_mac_op_sta_statistics(struct iee=
e80211_hw *hw,
>         sinfo->tx_duration =3D arsta->tx_duration;
>         sinfo->filled |=3D BIT_ULL(NL80211_STA_INFO_TX_DURATION);
>
> +       sinfo->tx_retries =3D arsta->tx_retries;
> +       sinfo->filled |=3D BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
> +
>         if (arsta->txrate.legacy || arsta->txrate.nss) {
>                 if (arsta->txrate.legacy) {
>                         sinfo->txrate.legacy =3D arsta->txrate.legacy;
> --
> 2.53.0
>
>

Change LGTM
--=20
- Tamizh.
