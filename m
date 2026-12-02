Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205193;
	b=jP/iIa+HeI15iGyKcNWN//xacZ8cC9/pY1AWG/kIreePbKyhunuYa6aVewyf7d/zY1R7
	 391v2aQcUVwFRtdZyzd1nKZYOhcHOSPWiECr2tkik2XF0zplM1y0zMN6ohJEC3Iay0QId
	 3Xo9TrRzbh3j4ASQHmIuqPo/XV+lWbvjevpnDKD9uo//z7FQaaZfVNfnjnUP0kPpsQepw
	 i98RLTB1MxV8GsRcbaE8zCooKUz1eWQ3xXBb5GqXDKsf5Wv77CAttBy7gg2yg3NeOqL2K
	 VkRKP9ZoiGW0VZfYfyF3W4hIo5GSFMPIFRwQ4ICtaHHSsUV6X0anTjH9ijvGejKpZbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205193;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yAGtxNS+5/HVtaSydWsS49IEqvsDJv7fyRiqPGTZ6dY=;
	b=CabKoy/SvQSe0d57tlBX7CsxKG8FlCREp8yh9ckN3VlW4m+9FH6iC5Xa3cvVNx1DfEJj
	 6cQ2AncRu+CGDTYOzQrWhXySEn1Cxy2cRwd0xEi2C3G4epx2XiS8f9hHLBLJ1nAyVQ1Ob
	 eD4ryVZyTdfDnJ93XvBNITiDupM8foEapvqTWYGWiAVrGb50QYi7td6vuXZzo3K7Jm+2D
	 Le2cvoUw3ZzhIsq307DwK5n+3XJy7SAUyVAIQkJlq9Q5tuwSnbU0CNa02nLchPeVh8Sg+
	 OE6tqXeRcwPttdLgg5ZrwxMA0V4peANbEweTjuS/ScSy+FrAKcdm0BjIG84G2O383vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k+5Z+k5y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IwE3aP0i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15B0606A330
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15B0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k+5Z+k5y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IwE3aP0i
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p4iE3576197
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 09:53:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yAGtxNS+5/HVtaSydWsS49IEqvsDJv7fyRiqPGTZ6dY=; b=k+5Z+k5yfM6IzM8j
	1zxoIpIqLgk4jEHGYOZJQmGz1wQd8eBMIXr83w2PtXzvv17lkwADWLdYeeoMAaKH
	WJq+qvPhchFYwWT0XoAhid21Bs+7s8jXt78l8VSCQ+FT0aV/Wk2xQ/tp+Il+LbNT
	wetlsj1nPfD2u6BQ7FKMAWRi1habvAROYH+EPsJ/QXfVaOTqD+AZZkQ5hcTxxjj6
	MJMfTwhvpjfCfogY6w51yOrdCX+9BOIJjqWtbv2rPNPXudsCuGQK1cRk3UPiWVs7
	jrDsdfOitli6TsgCViBJI51EXV0N14Fmu7qZHgx3+i6G5nSSe9rgYYApKCsXMxR0
	iDydcg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj39pp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 09:53:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fcso495496385a.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205191; cv=none;
        d=google.com; s=arc-20260327;
        b=Ov774m7C3pqi/l7RRwMabgb0tWlvDR5pZvUj9LozJhGV1xefo78zZyyxlYIvW1ahR3
         I+DCGew6EVSEpbeDq8HLu+kuoi9F6f4wjM+UfmYIFQ1MMfQPmO8xvIUdX6jWOD8oZon0
         /P0FstrK0rl221sEbffJyudbJ7cfrkISBFUtFqK8mBRTHIlADk21a0gZBwpN7okOkvt2
         anUBZR5R5+zZwnKqob/AAuhU39noMfcQypdVYzL+MSPjFuyawF5OiQvyMuOR6oLGbc+h
         kexR88jk9G20nhoodOIVaReJeSrmij76pT7jpkSrJ48MKrnNZRAIt5g6/2Fc+Fvj1YXc
         A7Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yAGtxNS+5/HVtaSydWsS49IEqvsDJv7fyRiqPGTZ6dY=;
        fh=9IRCx+XGx+dSw4WOFL16OBH54l0XBRJXoT0QvBCNMmw=;
        b=SEHD6bKBydXz+vlt3bjb9+J8/Sc1DL/os+ZP6xX/1LvPOr4uc+zziA6B0w8AK1TEwt
         g8i4KQxy6SRWh9Gs9E2m60MWI2xiggDpQfJWbW4qFk89WSkVMB3ewf2hWxzFYIk5DbzX
         lbmev+f1ORgQriLmsZIGabqnjpXN2fda6GuYmA3rkb7I9KpIX/lubE2Vu15Sb1DEn6Ct
         EkSl9RuQMIG7QW6Y+wQs5ksfrdBsqeZBpA9FVdTojAyb5mZNge1RxrNsmyjvuLGRv+z7
         VWhlCOns+PmZY/AIluGOtRwojD4wTwNOuQsUDIgi36AMNhZq6fgZcsf5TIx0xw1hoBv7
         p8JA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205191; x=1796809991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yAGtxNS+5/HVtaSydWsS49IEqvsDJv7fyRiqPGTZ6dY=;
        b=IwE3aP0iF59kDLux67Yk5XbhZump6jayF2HXsiALuNRu7tsZuvrwaEKnkOMY+S5kHD
         bfYmFopAlbiTCElOe+hGA2+rtMvvCrW+ms4/tqPZ9BrCJhAk9qzvuWndFxL8XprtjaWi
         FIqCCenE9UcAno3WgbgaMAcV/SWivhfbBtyRlfCvDuGoe/fKBY9c2L0BlM0FKQIlgOq2
         lzUZDEezXF+KT3Jte80/Xo6QNfpahAIwa8e05rR1AFWoPeAHfToGua+/d/qcMHdOeso6
         thutazEGwOjQQTNjxjVRf5KLkMptpZdvyE9KFjXdwfN4eXBAVgcF893AgZMlkk/dZYnW
         jaKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205191; x=1796809991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAGtxNS+5/HVtaSydWsS49IEqvsDJv7fyRiqPGTZ6dY=;
        b=u636BU95Bl508sBSiaDNc254fff/7lqKBt9Fazqz+tvmLII2hs54lvtUuN8eGFSfe/
         TKMEYnxizXRB0k4zXFKhsOfueQKv0yTW9gbVQMtCLsqY8HqJ11QG1dkKlTl6wl70Zhxz
         VD9XUxru+LELqIsmtLcO9RHppkzcQLJ5VFOIDd1uDunZ5b4iCUSrFkRik9Fq8SEV7JhF
         Ae6+RX1Ojr3HR6nuWewl8bJTpWwV1vaTqFVWMUIA1AB7e7cdCibCRBw0QhQwEY81xVxx
         iLzaIqcQEn4XJ4MG8B4al0Xee/3R66CF8V2XUUtS07GVhM/FXbM/Kg+luhj/AAqhmXNt
         peZw==
X-Forwarded-Encrypted: i=1; AL+hErHO1cLklWxKpZwGbWW1WwHlO2gd6WOtZmIBMIGvOm1eNZUSQd6k6uJrTpPjm3SoQNHWOxl6YfCbEK5OyDno0w==@vger.kernel.org
X-Gm-Message-State: APuU4Z90EzZWN9puANJeHyEN8UVoo6sPFZFRpjY/lLW6CGi0jZBgRugz
	5+5CPPwL2HKc/P2T3HaV0aH5whWz4HOdgMtpPz7pU6JMtzf1CJNDnXH9jQlgShhvIjkkVSRKnWF
	ABYlq6FGGc2SpLzih3Eu2H82512jYqnWOvSgNO15LNAzJir6CBoNCzhAekBoT+sHDxbDV6ylZ/n
	cXwKgRN9OAnBB2fYpUFPrENHSZwaKXBYk89hPDf62I/cpx
X-Gm-Gg: AZFdTZe5R7n5dRrf6/IdZ/vlvPHpJvmJj18Ex5aCGFf/iMzWpTZ1pZUchqP7JU6j03E
	Hrd7Y8FrsVqY9k1S9142nUW9BX0pmAy1G0C2PQ8OQDoLPAp9k54gYHc9PAvHf5qND1XjUVX9wzS
	ir137k7WNvCJ9Ka+3XoT3rB4lFSoEzG7aUNP8n1gKKDddvSrxkHULbxgH3mVlnKGfs4WPGR0D8Y
	/ZiLFQSAzYDPEUSAiOiUx2QnOHhnlCX5DZeOl3NuhywpdCicgFyMXr5SXQZVfLyPQnaUSoABOo=
X-Received: by 2002:a05:620a:1729:b0:948:48b8:6738 with SMTP id af79cd13be357-949ba823b91mr7007513185a.7.1796205190932;
        Wed, 02 Dec 2026 01:53:10 -0800 (PST)
X-Received: by 2002:a05:620a:1729:b0:948:48b8:6738 with SMTP id
 af79cd13be357-949ba823b91mr7007509885a.7.1796205190403; Wed, 02 Dec 2026
 01:53:10 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-2-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-2-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:52:59 +0100
X-Gm-Features: Aa3M54pjOck9OKZ11VvcnvT-FOFfuHZ38MNcj8eg89sxjUi9atpKQrfjOhxb8Ww
Message-ID: <CAFEp6-3YFDWxgJM55GB9SG-F9hyViXOR418ytkALbhniS6EBgA@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 02/12] wifi: ath10k: replace the recovery
 failure count with a single deadline
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fea88 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=ax6m1U7qM5dQBN_O3KAA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: tCNmoFeKcnubZO-Hx1Mj-hHKwNXPSVyo
X-Proofpoint-ORIG-GUID: tCNmoFeKcnubZO-Hx1Mj-hHKwNXPSVyo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX60T7bHSWHtzj
 0uGzUPZl4XoRzpxm6F2qxspMXsdu2zyiYTZF+51HaJbVX6clHFRnCSgkBB4oO1km3Miq1nzAI5W
 N8kbhn16KyTrVFGxuIs/wEF27RduP7E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3Gg0ITkZFKEB
 8MUPRm9kYL33Usuk+R1+8/xAGSIweEt4+BUiKkM3RRKbtLe2JyGJpk7P7N2OkjIwRwHeUkcopdP
 VezDdRhneXhaeVWcFb68vwsAfYLjtokTTlYquKgS128n+EtbKuu3b77cnlM+KbawxUIXukmt6bU
 FW+jSB+Ptk70uEG8cGcHefxJqNTUHB9BMEIxCQKO1eaKSgftWzJzdIuoo4y+y392ltd3keoA68E
 XOzXA6Hrwdnd/KX+vwA2xJhM2LXjpr2iPaPjfXcJKkjQgAo6GZ+O0mf3reZ9QW5d+Nq+uYJdwyE
 AuDM8wnbeXbYzy/PGY2+CY6RGclJWdx/mBsSWD9bRmzHBzLb0xhJWuXACs1oW9wofIVHY0MIUN9
 4fq9Z6h/2FLrbieTxsmiPCp9PioZ4Gc+CfvZgLOrL3Z6EGxD3KQ7owUdrTW3a5NP8nHjymyt2k3
 PhW6O6RZk6gTQo9zM1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On Wed, Dec 2, 2026 at 7:09=E2=80=AFAM Kang Yang <kang.yang@oss.qualcomm.co=
m> wrote:
>
> The recovery monitor re-arms itself every ATH10K_RECOVERY_TIMEOUT_HZ
> (5 s) and counts the expirations in fail_cont_count, declaring the
> device WEDGED once the count reaches ATH10K_RECOVERY_MAX_FAIL_COUNT (4).
> Nothing restarts restart_work between those expirations, so the count
> only measures how long the single pending recovery has been running:
> 4 x 5 s =3D 20 s.
>
> Replace it with a one-shot delayed work armed by
> ath10k_core_start_recovery() for the full 20 s. If pending_recovery is
> still set when it fires, recovery did not complete and the device is
> marked WEDGED. The monitor is still cancelled when recovery completes
> or the device is stopped.
>
> In ath10k_reconfig_complete(), move cancel_delayed_work_sync() and
> the pending_recovery reset in front of the RESTARTED check. The monitor
> runs on its own timeline, so after an unsuccessful recovery the state
> has already been set to WEDGED and the monitor may still be scheduled.
> Cancelling it up front also pairs the monitor cancellation with the
> pending_recovery reset so neither can race with a late expiration.
>
> This drops fail_cont_count, its resets in ath10k_core_start_recovery(),
> ath10k_stop() and ath10k_reconfig_complete(), and the self re-arming.
> The time allowed for recovery to complete is unchanged.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 24 ++++--------------------
>  drivers/net/wireless/ath/ath10k/core.h |  5 +----
>  drivers/net/wireless/ath/ath10k/mac.c  | 15 ++++++---------
>  3 files changed, 11 insertions(+), 33 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index ab461aaf5c01..b617066df652 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2537,31 +2537,17 @@ static void ath10k_core_recovery_check_work(struc=
t work_struct *work)
>  {
>         struct ath10k *ar =3D container_of(work, struct ath10k,
>                                          recovery_check_work.work);
> -       int fail_count;
>
>         if (ar->state =3D=3D ATH10K_STATE_WEDGED)
>                 return;
>
> -       /*
> -        * Pure monitor: only ath10k_core_start_recovery() starts a fresh
> -        * cycle. Bail if there is nothing in flight.
> -        */
> +       /* Deadline monitor: bail if no recovery is in flight. */
>         if (!atomic_read(&ar->pending_recovery))
>                 return;
>
> -       /* Record the continuous recovery fail count when recovery is lat=
e. */
> -       fail_count =3D atomic_inc_return(&ar->fail_cont_count);
> -
> -       if (fail_count >=3D ATH10K_RECOVERY_MAX_FAIL_COUNT) {
> -               ath10k_err(ar, "consecutive fail %d times, will shutdown =
driver!",
> -                          fail_count);
> -               ar->state =3D ATH10K_STATE_WEDGED;
> -               return;
> -       }
> -
> -       /* Recovery still in flight; check again later. */
> -       queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
> -                          ATH10K_RECOVERY_TIMEOUT_HZ);
> +       ath10k_err(ar, "recovery did not complete in %u ms, will shutdown=
 driver!\n",
> +                  jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
> +       ar->state =3D ATH10K_STATE_WEDGED;
>  }
>
>  void ath10k_core_start_recovery(struct ath10k *ar)
> @@ -2574,8 +2560,6 @@ void ath10k_core_start_recovery(struct ath10k *ar)
>                 return;
>         ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d",
>                    ++ar->recovery_count);
> -       /* Start a fresh failure budget; the last cycle may not have comp=
leted. */
> -       atomic_set(&ar->fail_cont_count, 0);
>         /* Arm the monitor first; restart_work may cancel it. */
>         queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
>                            ATH10K_RECOVERY_TIMEOUT_HZ);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index e8fcbef38ca6..2e100dd246e2 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -87,8 +87,7 @@
>                                   IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVE=
R)
>  #define ATH10K_ITER_RESUME_FLAGS (IEEE80211_IFACE_ITER_RESUME_ALL |\
>                                   IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVE=
R)
> -#define ATH10K_RECOVERY_TIMEOUT_HZ                     (5 * HZ)
> -#define ATH10K_RECOVERY_MAX_FAIL_COUNT                 4
> +#define ATH10K_RECOVERY_TIMEOUT_HZ                     (20 * HZ)
>
>  struct ath10k;
>
> @@ -1213,8 +1212,6 @@ struct ath10k {
>
>         atomic_t pending_recovery;
>         unsigned int recovery_count;
> -       /* continuous recovery fail count */
> -       atomic_t fail_cont_count;
>
>         /* cycle count is reported twice for each visited channel during =
scan.
>          * access protected by data_lock
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index c224d3db10f6..a51eb070d987 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -5430,7 +5430,6 @@ static void ath10k_stop(struct ieee80211_hw *hw, bo=
ol suspend)
>         cancel_delayed_work_sync(&ar->recovery_check_work);
>
>         /* Works are cancelled; clear stale recovery state for next start=
. */
> -       atomic_set(&ar->fail_cont_count, 0);
>         atomic_set(&ar->pending_recovery, 0);
>  }
>
> @@ -8166,21 +8165,19 @@ static void ath10k_reconfig_complete(struct ieee8=
0211_hw *hw,
>
>         mutex_lock(&ar->conf_mutex);
>
> -       /* If device failed to restart it will be in a different state, e=
.g.
> +       /* Cancel the monitor first so it cannot wedge a recovered device=
. */
> +       cancel_delayed_work_sync(&ar->recovery_check_work);
> +       atomic_set(&ar->pending_recovery, 0);
> +
> +       /*
> +        * If device failed to restart it will be in a different state, e=
.g.
>          * ATH10K_STATE_WEDGED
>          */
>         if (ar->state =3D=3D ATH10K_STATE_RESTARTED) {
>                 ath10k_info(ar, "device successfully recovered\n");
>                 ar->state =3D ATH10K_STATE_ON;
>                 ieee80211_wake_queues(ar->hw);
> -
> -               /* Cancel the monitor first so it cannot bump the count a=
fter reset. */
> -               cancel_delayed_work_sync(&ar->recovery_check_work);
> -
> -               /* Clear recovery state. */
>                 complete(&ar->driver_recovery);
> -               atomic_set(&ar->fail_cont_count, 0);
> -               atomic_set(&ar->pending_recovery, 0);
>
>                 if (ar->hw_params.hw_restart_disconnect) {
>                         list_for_each_entry(arvif, &ar->arvifs, list) {
>
> --
> 2.34.1
>
