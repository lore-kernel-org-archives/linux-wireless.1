Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205925;
	b=YGj/O79No+JXwoCyYfZ7xGysYTuLW8bgyaz1h+lExmbPbrwl719XXOcOXHgxHzvGZAF6
	 V2rd1gKKuxd0pSZiG7Phg9apIUYZAEtLj27ngDBuB8loumcGEQY9Cvx3atIX87quQl9Gj
	 YEh6aeO0o7cXU8JxSV3D93GZ/MpkDOkvJHtsxFgLOdPDFp4PqxC8lNuMuEzqQMf6VHa5O
	 EinbS5XPncGDE/jtGqTlRoC569yVPslSe8xRg9UpkJsTpe08yJLksbd1slhfh06YJIXWq
	 2aZyXlp8k9OIl2zbjLMwIv0jNUu1sw1JS8j5/Aaaz1Sp27W+8gWlXy4haUdd5Jk+diQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
	b=kiPNbcH7NyJzqanZVG8V/gUxmomy3rEylMLgQk9ZhZgWsG7slq5h7+T0w0SO4i7gnh/5
	 HgwoRaZXmOnwsStDcDG4muERPswFNfL6VxSUK7yEBpbh6mfxGP76pdQ+3w4GvEbD7UoOz
	 hV8SjkwbitUhOODJJTr4tDa0Gm6Kst1p+877Xp3GZjni9Tn+3ObL8PexvdtWGst/e5Wf9
	 vV0Cq0zSl6TQUAay7PFBf1IfhMVMl8J02nwzpKb9zoFYq6AXFVuSow7xuDkXKrcEvYYlp
	 qHoPm8nmB5Gm3HOj9D1EDsLhvNoxEaJmhZNeEjHWlc+Us8goYBjIiAQAsAQu4bIvDdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MFZFyT/1";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRnizZOF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD1B606A32C
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD1B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFZFyT/1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRnizZOF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMi1672626
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:05:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=; b=MFZFyT/1cDWp6NdO
	hLxgp5RtL5PlcKJplIRqr7l+h6I9ehmMMYMp6W5/BT30zG6MHCHaLSPkmtaOPfPX
	y9UgwZwATf02QNe3AHSk7DYJYEqUxbkHUaZm6TxzHgaF4Ib9IOjLVxBebXnJ2EtI
	xA4PkxkRuC22nr9FnXbYthUXyVHJUBTS80BYRAe+2nE+er7OCYbBO4VqSkkirhC/
	G2FCS+0gFg4pEsaaavo0bntqSLy5RFpG0IsN3JPP+TYjGvC1Cdc21cuq6rImxNpd
	2u9F7DfhxK9WqjGDU8GsRnI03zNy+Trnrsz+S2mGsdhoYAEBwD/F89LcMDFv890M
	8xg+SQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3038-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:05:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94975041698so2761015685a.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:05:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205923; cv=none;
        d=google.com; s=arc-20260327;
        b=NWrwK4JnN1RwPc5Y7s0R4xD3AuYCgdPI4/odO43tci2nkZ0pHTyKmqPF9jvg6XZP8Q
         KgUd/DDb7eEvVYpigF3Vxm+e6+4C829y4qJaZamIbmoT5VovPE+1bWHwtj7zzZu+KVN2
         K6dhGEi2Abd9x0lgoZB8koRMKtNzpPtMS1J6adDjTdEC9gBfdFXOsNmRQqGtEZjd/Uad
         oftOfAM7Z6/p0HFrg0rjrhRRsR+8p0gLLe8nW5M+tpEanhwI/sKm6gtiwUTo0f3s5L+u
         Ez2fTNXjI5l8PAUMoYfrAzZnrOea8ROQR/1kU/1Lx30AH3/fMlzWKdsDW5gp/hPzG6pv
         475w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
        fh=Cp+6LXNQDXtB8OPl/v6Jmz/YQ72OG2jWzssNoVEEqhc=;
        b=VzNxIXi6O+T8EyHR8rhJhh3rOxGowQ1vBS0TPWb0TzCddQ6WmW9fWugP/LK0IRlATv
         Qbd4XsOv1lHanATQu1DCxTaEbnW/MNI66XPBftlEvS+NZ4WH7cb9HhXK4MJcFeiPmmIp
         mrTZ1WsjaCKsXBlFA2Z1oCHsdPNUzdJhu2EHtK8zV2kwCoq217LvQUvJBaHEEzjku4ce
         r9OPSQi/3Vbbm7VpEX/0IZodo0KSJk/Q70qplZOO/JRPvyh/TyPwv60CEQvjJc654iGg
         IfiaGdzqP2KEE30UFZQXfhrwA047/xc4507XrcyhJfwSgtsII4NUOuU524nYFcee8Oap
         dPmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205923; x=1796810723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
        b=WRnizZOFij0inht7SQymdIthsaDzI0pME3KOdoRM+BH06y40Wy9K5yOMh8BKmnXrly
         4t6daHvX4O+WNSIislbSaD367nc1eQiS9IlRI2fE66NAMqP4k/YFKXqSsbGCSrzev52h
         h2+cYwiaAggRi4jEKiF7RXNcCJsc5eu2cRs5c2yrF67G6XMKwGMJVxR/wRq5JbrecPin
         GqCGn7NCSleiSwbJaSaOp6hxhwxvW3XkQWRvcKu0w55tXk8H21kE/QxjCDcYdH8HCbxC
         FMJfxP7wQIJK8uk9QsCx4uWbo8plsCouRQpFg+LZ2dbBByVJ6w6lRPlUQAGgLo2d5YXP
         2+hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205923; x=1796810723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
        b=VRbqzWS5gSsmWHzxRtafD2GWBwqfWfupmE9DQFGABVRnDGzkOMsIBT8Qb8QAYVyM8I
         ocSYw8z0gkj/RDGByTY9XRT2LZt8KJRvuq8AyH/aoBo97oyzKMRz4yS1eqK5m4p83THo
         d1YdSqvriq2/TaPdR7/I9daxbv7qezpJmaidDOBzgZyrxB/hx/yiP1vxK5YnWHamuwi3
         zzIJkw2RBJNQV8wu0aXmdDnHwRJSxiTKs+JCpOuahkhzrXD92tofag2RsNFvw4ohYuqd
         ATFF7oioHbSZJYl6ZUVdwfM/qptLWsLMqoV4t8UU1P9L1o4qoDEQDiT2/daj+VFK+1YS
         w66w==
X-Forwarded-Encrypted: i=1; AL+hErGRpPfYBWANwucnzs5I820R3ZyOnLutWQhVq0yozHtJzibvNXsbqSoTvioAdd97RsrvhvyH9g082/GpMGTejQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/9riB5i0RYdPEIlunuPzplY3NfBNBv3wHc/qTpVS3urTT7BZDx
	fwOAakykIEXYSuPq8MkgbKRvb3vY7wmfNCcZTIkF1OT0sNZV4l3deqLU6daFThTct7wcu72RBuX
	tWSPDogELXPRLCnTbZXr6NsYsvnHwSC96qVRB5vtsuz3XzNhHdD7QPH1/+gkAU2x1LetIU3RjkQ
	32vHBytUIrd70B0rJAXd1Qyl7mWN3RY+Y4jvGtcT3ZFht6
X-Gm-Gg: AZFdTZeoJ2xT/ydKQa0xkSg2BTxz7kC96kAtRlbIf62VpoGm8Qs5Hkxu8W+9MWDJwFn
	nYBkbrfR1oE1LSe4AHmF9/9qq6yLqxaHWnkwAaG530+iWz0dtfy8g4ApkS1mnR2JjHqKlidz1M+
	m3s7wySuO7iY48xqnmDgwYCeqU13kcPa4m3E+6vmn3ZfcLvzKKnS7wQQGuvf+pmHfJQvsDzdWIp
	VOmwJ85jHjhLXeA4nIfcMeIcXGruy/sc4Rkz0AIvlQPz2DUMHV0YcjW6vc4tG9n5ZzCm94MGWs=
X-Received: by 2002:a05:620a:130f:b0:93e:95ce:5394 with SMTP id af79cd13be357-949ba81953fmr7087101785a.2.1796205922936;
        Wed, 02 Dec 2026 02:05:22 -0800 (PST)
X-Received: by 2002:a05:620a:130f:b0:93e:95ce:5394 with SMTP id
 af79cd13be357-949ba81953fmr7087097985a.2.1796205922477; Wed, 02 Dec 2026
 02:05:22 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-7-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-7-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:05:11 +0100
X-Gm-Features: Aa3M54pt9PbeCjsJerIHI9RQEBCmuLEZVXk0BFLxajNHGStCGMksZvsaGEBRT1g
Message-ID: <CAFEp6-1GgNgv4CDJK62LKOmGMp04vuCs5Tiy8hE+9gviSndiyg@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 07/12] wifi: ath10k: remove now-unused
 driver_recovery completion
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXz6prs+qiYS0u
 Iz6ZEQj4Oqzmq5hCtK4B/0/78QWtGfernHUMW5PD/vCF0MOy/rzZSvvohXQ5ODXBfIM1iJ+dVFO
 EZDYz7ppOpQ+tWobNB1d4HiIcXYorcI=
X-Proofpoint-ORIG-GUID: bCTOi65NaeopnmHyYS9dz29S5Bm3Q7Ln
X-Proofpoint-GUID: bCTOi65NaeopnmHyYS9dz29S5Bm3Q7Ln
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXwHTaNiYwPxMd
 RCrBas+VsH7SN5TZeEsn9iOxuNe6ykXjl+MXmmCFz6FN5rrWqrcoD0OzLmcBSgf3warNNmr/EoY
 QmmGsh4mx4Cbl9yR0WMaZjXb+O5ZmJ1TkXw9WK+iMv8TF/9ISCGrIG1bVmPBhhAx42NvojCRajr
 Q7Jy5nO0llcbJbfYlbea/UN64d02MBtwJ8KysdVnb67uAKhiGosoOx+t9BijqgiWkMDT2mbIQOV
 5BnIJeIaurbL8lf9X3KOeSOohzqp/hPZswYwXfWSSPQlDI5uA7UZWGDUwoODXujQaOcdKRJ4A6y
 RpGX/Nk8Co5SzwfdG93wov86UI21ZpuRTc3pOM0xhBMnCoXF4i6yE/EN2KWTKOM9x6hL4uPHVo2
 nDMyAARY9dJrA/hToybLDbFiFLonA/c52wJB335R7hjkWvQqanmrcpi404QbAsNxWc9aqKHqlEQ
 tRjrtLujF/YnF4yNhbA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fed63 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=3EeqPOl3a0inpRUtf_EA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On Wed, Dec 2, 2026 at 7:09=E2=80=AFAM Kang Yang <kang.yang@oss.qualcomm.co=
m> wrote:
>
> The recovery monitor no longer waits on driver_recovery, leaving the
> SNOC remove path as its only remaining user.
>
> SNOC removal only needs to ensure that restart_work and
> recovery_check_work have stopped before their resources are freed.
> cancel_work_sync() and cancel_delayed_work_sync() already provide
> that synchronization.
>
> Use the work cancellation helpers in the SNOC remove path, then
> remove the unused driver_recovery completion and its initialization
> and completion calls.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 3 ---
>  drivers/net/wireless/ath/ath10k/core.h | 1 -
>  drivers/net/wireless/ath/ath10k/mac.c  | 1 -
>  drivers/net/wireless/ath/ath10k/snoc.c | 8 ++++----
>  4 files changed, 4 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index c3d1765e852c..6a6a5ea25cb5 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2631,8 +2631,6 @@ static void ath10k_core_restart(struct work_struct =
*work)
>         struct ath10k *ar =3D container_of(work, struct ath10k, restart_w=
ork);
>         int ret;
>
> -       reinit_completion(&ar->driver_recovery);
> -
>         set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
>
>         /* Place a barrier to make sure the compiler doesn't reorder
> @@ -3733,7 +3731,6 @@ struct ath10k *ath10k_core_create(size_t priv_size,=
 struct device *dev,
>         init_completion(&ar->scan.completed);
>         init_completion(&ar->scan.on_channel);
>         init_completion(&ar->target_suspend);
> -       init_completion(&ar->driver_recovery);
>         init_completion(&ar->wow.wakeup_completed);
>
>         init_completion(&ar->install_key_done);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index 3e4d19289de1..74a1a6567bbb 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1061,7 +1061,6 @@ struct ath10k {
>         } hif;
>
>         struct completion target_suspend;
> -       struct completion driver_recovery;
>
>         const struct ath10k_hw_regs *regs;
>         const struct ath10k_hw_ce_regs *hw_ce_regs;
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 576262d0ab6d..b79f12103d3a 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -8183,7 +8183,6 @@ static void ath10k_reconfig_complete(struct ieee802=
11_hw *hw,
>                 ath10k_info(ar, "device successfully recovered\n");
>                 ar->state =3D ATH10K_STATE_ON;
>                 ieee80211_wake_queues(ar->hw);
> -               complete(&ar->driver_recovery);
>
>                 if (ar->hw_params.hw_restart_disconnect) {
>                         list_for_each_entry(arvif, &ar->arvifs, list) {
> diff --git a/drivers/net/wireless/ath/ath10k/snoc.c b/drivers/net/wireles=
s/ath/ath10k/snoc.c
> index 8f171ab6f4de..1ec58ec1029b 100644
> --- a/drivers/net/wireless/ath/ath10k/snoc.c
> +++ b/drivers/net/wireless/ath/ath10k/snoc.c
> @@ -1916,10 +1916,10 @@ static void ath10k_snoc_remove(struct platform_de=
vice *pdev)
>
>         ath10k_dbg(ar, ATH10K_DBG_SNOC, "snoc remove\n");
>
> -       reinit_completion(&ar->driver_recovery);
> -
> -       if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags))
> -               wait_for_completion_timeout(&ar->driver_recovery, 3 * HZ)=
;
> +       if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags)) {
> +               cancel_work_sync(&ar->restart_work);
> +               cancel_delayed_work_sync(&ar->recovery_check_work);
> +       }
>
>         ath10k_snoc_free_resources(ar);
>  }
>
> --
> 2.34.1
>
