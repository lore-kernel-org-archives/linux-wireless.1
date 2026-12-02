Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205103;
	b=yRUOAjznXzalRr4jXFjaPRgMy1lE76cdyjnvbQnN2jJcPfwQWOUWSBs4WANsIVkexTCu
	 9G3bXwgRdsaPj3UnRPqFGNwgywA57M9w1PuCDxcPRnd4fprifYZRoA1xlHWA5ZOv0IsEI
	 rDgNUX8yz2A3SJztUFzzNP6pJQOuh+TAJ9oyYjFf6svKkjCLzApzI5aj5D3e3TImcqRqn
	 UdItz+i/AzhNabiS8/iobwBHXGhRI240cQIH1cb8nNdhBfzDlgWzvukY2H5S+JAOJinx8
	 dM373Kj3C+iscjZ+Z6ue7XJVNFbxgzem73Hoy/HDrHqSCm6oXv6MlI3BSbPh5CZvMww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zIBDG5KS2tgP3syxG2GVcPbYgIMuBQd9CjSEPAzsqXE=;
	b=T/XuL5VJLht5ioibJpzNNagu+cZI/qzuuXb95YJ48Y3W2UdUbB0Xpsqt2N2E4txQwTc2
	 b8WmnQj1dEdbZbeIsDzQxZYXwoyAypPbAAsE1+y7QKatHp+1lBY75L4ZB36Aj/x3heTgv
	 s29hhTNsmElyP6X7btyHMgosiYyC1uE+VKzcs9OgOk39w8dxyg4N40+8dDDXdgldrqppX
	 drdN3iDMId88AoGwWV8WUEWiZslFK5TmO7L2dOZ8n8ep2lqSBTIj2bfYBQrXmNWWSrad5
	 Uwt4Tq/g2jRCF/8xsOaIK2b3AgUeNTK3o+PygnyYR+ZGB8ku0qf1Vx4V8IF9XwDzKVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXPm3CwU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JwKcDNNl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D208606A336
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D208606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXPm3CwU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JwKcDNNl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pKSa3193146
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 09:51:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zIBDG5KS2tgP3syxG2GVcPbYgIMuBQd9CjSEPAzsqXE=; b=mXPm3CwUWiqb+RUv
	J7t13VaV8gP96rwQK5rZ92Id5zlloZqw5PBd84pEOpL/RqGMrzxglN3l59+yX5Ky
	DLCiyHKzXT9wFabEYWcaGlgkqRwEfAqNJNUL4nLZl4jUiUZM2FHbqTbsAAdiRfMc
	HXRNlRcET88hTlCPG5DkkLrVSfhSuNBnlA99/bb3quNS2gu5W+VXmMn93MjS+wBF
	v9UosZCzQZN6w0GdxgQqkUsPFHzBNmIPmYy0BTaRiJxOZKNi/+kqOO1GXaINNVIJ
	j8TRnNo7j1HzNlAFjuL4zYUL2KqyE+o6iTuhp2DBahpxMLjYzFM1ns7BVbjwEO0I
	VW5MFw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92xyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 09:51:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so1369645585a.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:51:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205101; cv=none;
        d=google.com; s=arc-20260327;
        b=NptyzsSSBRzBma5lJWnIyEJFWzWaJT7UUwLTtSS7iMP7BVgkRTEan68j0ulP0CH3vG
         Z0UUWVNu2/7kN6ugOhVbk6JRRDDHXpGnubDb7fAsQrOxJIlhUrEDakkkkfg/Wo8wRxua
         sE7hhuVdRh/u4MwlumjSDFfXMvVaq9POqg0dO0XTPT3qqCBwzsfRUL9+6HxcB1u5jiPB
         qGs2Sd6zyGhS2y/ZjZ8S5J3RwmjKwurktLMtsegScKRfh2mB1dijkWW9erW9/GJOOs4B
         lU6Ob5qZzlxUoB5WIyOb/YA2L5H23Os5XE3oA2NXGPIu8iSsZ30wL3h/wzEew1AHfm+g
         lFCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zIBDG5KS2tgP3syxG2GVcPbYgIMuBQd9CjSEPAzsqXE=;
        fh=OdM+hP9m9MwEwSenNYDmmJmX7vsWj+V0ORVOZDyI1io=;
        b=jpFOMA28MYvOZnFQI/VwsQqflykmi3lOgSbv3I7mpssQkuf+3Z2rZTApqUhYVP7Hzi
         rxC0WWqrAVXUztmJ6oXFVDZV5MmAmdKUB5JJpm8TZd9R1aqilP8r0XOc4MV0nqIExmuy
         MRXhTDLa2nPoTcQoagH/aOfcLj+O2RnepjkNU1/GzUz/YJyqcJoVp89VjS4aIRh75ZSg
         QLF2uq/XC7++1AQWMl9H3X7k/zKlZlEgMEFEmMn4ABXk7PAwKS84E2EXEwB+DaQRUZLg
         rTMjxLJzWhfsZSOHocwXDk0K9gguxuiIj3FHFlt4fF4wmLWdW7ks6JvKZvPXONLW3L3Q
         IAgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205101; x=1796809901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zIBDG5KS2tgP3syxG2GVcPbYgIMuBQd9CjSEPAzsqXE=;
        b=JwKcDNNl+mDFwmPDV9vZWOUhKx7+AEQVmHDUXkiu+e8/7yIXKc40qm1+1tZuyWBM89
         ixgoxvx9jNgTp6jIkEfwMAHqAMJwbtaEh1MNYrMhErXoxNatglgg+mDK9M68o/B6rKFt
         JTGZUeSBS5Npe4ehglDd5LVLefuY3ib6vQ0x6/QeRud99Kpo2ZP/DchlduijhnRhIy/s
         10nTpc0OlmELyaE336gUsrAfRBXUM1rhnG84+YCMka5vlQv+LQ0lCFBnrlka0mqCbsKa
         tKzaJxwZvLlhbmoxh/6xS85dRbb43w6e+6Dc2+RdfJKKSFLlSiPXDHzX1ul3FZs5Fhki
         oQRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205101; x=1796809901;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zIBDG5KS2tgP3syxG2GVcPbYgIMuBQd9CjSEPAzsqXE=;
        b=Dqa/eCQdZ6r7mWMwZbvnIaaUXAaza91wSrcEefXFaO2CgrPIyYnq7Upnn36mTOou9z
         Ml89b6bMC1tOoIWpzjCQ0u4QxdrKRJ2PQEWIIdPHQvSEt64a1AjJXXCbiM7VOZNwoLvo
         JyozcwsTQEK5Q3VqMllHNHpcUxNY1R5f18Jh6BL1jONBYyEQnjv9pboHwzKpgtLjgYP3
         UzSJhOjtOsqrE1fGvA1MGNcRRZV7eTYvL5lzOIVIafDFfL3ZOPmIcs7oAMHdhG+DSmt6
         V+7l9rlja5lfZJcumSFsZWGeib51tx6brPgBpv+2BsCd2xdlnfszUdri6q3/3zewVhb2
         1atA==
X-Forwarded-Encrypted: i=1; AL+hErGmc6gfzeG/Dr3r6ArbpOPHLTRvE/QFb2aDhGEeWECQ8WFT0s9AGHjMYptiAKrtz0LDTF2FMDJ3AFWsR+wDWg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Pkf+i1yTgSbRpYaYECvouNSnxncVnClMz2rI7x30sgSMKUiKz
	IV2s4XUIHOHKfi/Sp+9Yh2yLFqRlmpJgnuHiCumkbLZPb5jP1YjaRbnUOWM12yvA5Tk4trCVQTK
	5IG/XW0hGER0MAwY2e5BwTNyE+S542g6xwbKFl7HF8Q8KlqxvllNkrG6rxqY5WcKVwYy1+xiVUA
	mVo7xmPQ+Eeti6n+OKSwnk5RC+q9E8n5cvrLysxrwH292cFDEFlYvHsgI=
X-Gm-Gg: AZFdTZeG8WpKTRK/+1rsdfxzqwr3gYOKjusDoIOWkz6b+rOePd1K2/RGGJd9jJ1xg2p
	/irbAHdeHXSzqsylLcRGXcNFMiZc4hK1r/ddOn/HI9L6sk3++2729+fN/5GV9AalNnZF29IxX4v
	plWaOtFIj9KT1wM/cXk1kms4uilmtDPmMOlz5eG8LJgvAk2UZ4LjRMEhhXp0xaAxc1cNKyZavBk
	YpwMljBv80WHVh+Bo6mFTmwvz8aULL5jv5ypmdLny0bvHJg8bbeko0tyB+cMxGlgvjZnqRQKtc=
X-Received: by 2002:a05:620a:171f:b0:93f:1dbf:6cec with SMTP id af79cd13be357-949ba9f9892mr6936547485a.36.1796205101144;
        Wed, 02 Dec 2026 01:51:41 -0800 (PST)
X-Received: by 2002:a05:620a:171f:b0:93f:1dbf:6cec with SMTP id
 af79cd13be357-949ba9f9892mr6936543985a.36.1796205100533; Wed, 02 Dec 2026
 01:51:40 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-1-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-1-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:51:28 +0100
X-Gm-Features: Aa3M54qzEsm-Wyek8cYwwWSplqtvCX14HD-8y71ZsNjYxU5F_byawFLi-fSmWqU
Message-ID: <CAFEp6-00VSLJVu5a6Ngy=Gqs-Ls_6UeWJaDegDRnjEi6TT1+nQ@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 01/12] wifi: ath10k: fix SDIO aux workqueue
 starvation in recovery detection
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX60fD82H2pE4c
 BmD1DrSrg1eZko+OWwxLbJea42ukSDm/jKAC+FVYV1WGFallfF8GHXOWfeac42x6eqXr7exXa8t
 J0pfwNbSLaumoksd3ok2iSnPojBJfBDDKNNZ14FkFAHvvuywQHwddShI0u69/6k+hE56S78nLQQ
 APLzZZgFiMmmSsFUhnpk3XRCBgqTluuFcGau07q147leevDjfgypTC/CRzwYKkTTMq+ruTFuIlp
 ZZoZuhFbW+pW+Nn+zz2UG8NAKZepL9fez7zfYbdNZh49qJ4q21r2OjMIL+yK0Z/3M0kiM5HeL6N
 fTqPL2LULlteIeCgjF46q18GK10lBfbHD431GB40v9/yi5oHAefGd+pmDcWclG3iYy3giNUP0PI
 3PvQbpEeC3YL0PZpKp08s2G9yxP88meoZueCDfxH3Z9+SE/i7m8/b65xS4780ZcgoEFP3/AYVdQ
 DtbzF0yjA3mpS661Row==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fea2e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=pNWYgUX5bEfxA1nOEJEA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+dL3PdL0iRyd
 xN2TV7LX7NNP9WjoUreN05WK63Q6yTyXlvqfx5cqHeAxVmdUipm7oMWmkIvv+L1LHuBikHUgHhm
 eDANyEogG9mVag5ByNQ/mO5A+9yr92M=
X-Proofpoint-ORIG-GUID: h7sIEeIhQQjIXLp5lNv_HZO4P421R4X5
X-Proofpoint-GUID: h7sIEeIhQQjIXLp5lNv_HZO4P421R4X5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

On Wed, Dec 2, 2026 at 7:09=E2=80=AFAM Kang Yang <kang.yang@oss.qualcomm.co=
m> wrote:
>
> Recovery monitoring runs on workqueue_aux, which is also
> used by SDIO RX dispatch and WMI SERVICE_READY handling.
>
> A single firmware crash may generate multiple recovery
> triggers. Recovery detection currently handles each one by
> waiting for recovery completion on workqueue_aux. On SDIO,
> this blocks the same workqueue needed to deliver recovery
> traffic, preventing recovery from completing.
>
> As a result, otherwise recoverable firmware crashes fail
> with:
>   ctl_resp never came in (-110)
>
> Treat duplicate triggers as part of the same recovery attempt. Use an
> atomic compare-and-exchange on pending_recovery so only the first
> trigger starts restart_work.
>
> Convert the recovery monitor to self-rearming delayed work. While
> recovery remains pending, the monitor periodically checks its state
> without blocking workqueue_aux. Cancel the monitor when recovery
> succeeds or the device is stopped.
>
> The monitor is armed for every trigger, so ath10k_core_restart() must
> also disarm it when the device is in ATH10K_STATE_OFF and there is
> nothing to restart, for example because ath10k_start() failed after the
> firmware crashed while booting. Otherwise the stale pending_recovery
> blocks the next real recovery and the monitor eventually marks the
> device WEDGED even though it is only not started. Clear it there, and
> arm the monitor before queueing restart_work so the cancel cannot run
> before the monitor is armed. This case was found by code inspection and
> has not been reproduced.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Fixes: f35a07a4842a ("wifi: ath10k: move recovery check logic into a new =
work")
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 71 +++++++++++++++++++---------=
------
>  drivers/net/wireless/ath/ath10k/core.h |  2 +-
>  drivers/net/wireless/ath/ath10k/mac.c  |  9 ++++-
>  3 files changed, 49 insertions(+), 33 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index 2aa18adb31cc..ab461aaf5c01 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2535,48 +2535,51 @@ static int ath10k_init_hw_params(struct ath10k *a=
r)
>
>  static void ath10k_core_recovery_check_work(struct work_struct *work)
>  {
> -       struct ath10k *ar =3D container_of(work, struct ath10k, recovery_=
check_work);
> -       long time_left;
> +       struct ath10k *ar =3D container_of(work, struct ath10k,
> +                                        recovery_check_work.work);
> +       int fail_count;
>
> -       /* Sometimes the recovery will fail and then the next all recover=
y fail,
> -        * so avoid infinite recovery.
> -        */
> -       if (atomic_read(&ar->fail_cont_count) >=3D ATH10K_RECOVERY_MAX_FA=
IL_COUNT) {
> -               ath10k_err(ar, "consecutive fail %d times, will shutdown =
driver!",
> -                          atomic_read(&ar->fail_cont_count));
> -               ar->state =3D ATH10K_STATE_WEDGED;
> +       if (ar->state =3D=3D ATH10K_STATE_WEDGED)
>                 return;
> -       }
>
> -       ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d", ++ar-=
>recovery_count);
> -
> -       if (atomic_read(&ar->pending_recovery)) {
> -               /* Sometimes it happened another recovery work before the=
 previous one
> -                * completed, then the second recovery work will destroy =
the previous
> -                * one, thus below is to avoid that.
> -                */
> -               time_left =3D wait_for_completion_timeout(&ar->driver_rec=
overy,
> -                                                       ATH10K_RECOVERY_T=
IMEOUT_HZ);
> -               if (time_left) {
> -                       ath10k_warn(ar, "previous recovery succeeded, ski=
p this!\n");
> -                       return;
> -               }
> +       /*
> +        * Pure monitor: only ath10k_core_start_recovery() starts a fresh
> +        * cycle. Bail if there is nothing in flight.
> +        */
> +       if (!atomic_read(&ar->pending_recovery))
> +               return;
>
> -               /* Record the continuous recovery fail count when recover=
y failed. */
> -               atomic_inc(&ar->fail_cont_count);
> +       /* Record the continuous recovery fail count when recovery is lat=
e. */
> +       fail_count =3D atomic_inc_return(&ar->fail_cont_count);
>
> -               /* Avoid having multiple recoveries at the same time. */
> +       if (fail_count >=3D ATH10K_RECOVERY_MAX_FAIL_COUNT) {
> +               ath10k_err(ar, "consecutive fail %d times, will shutdown =
driver!",
> +                          fail_count);
> +               ar->state =3D ATH10K_STATE_WEDGED;
>                 return;
>         }
>
> -       atomic_inc(&ar->pending_recovery);
> -       queue_work(ar->workqueue, &ar->restart_work);
> +       /* Recovery still in flight; check again later. */
> +       queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
> +                          ATH10K_RECOVERY_TIMEOUT_HZ);
>  }
>
>  void ath10k_core_start_recovery(struct ath10k *ar)
>  {
> -       /* Use workqueue_aux to avoid blocking recovery tracking */
> -       queue_work(ar->workqueue_aux, &ar->recovery_check_work);
> +       if (ar->state =3D=3D ATH10K_STATE_WEDGED)
> +               return;
> +
> +       /* SDIO raises several triggers per crash; only the first one win=
s. */
> +       if (atomic_cmpxchg(&ar->pending_recovery, 0, 1) !=3D 0)
> +               return;
> +       ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d",
> +                  ++ar->recovery_count);
> +       /* Start a fresh failure budget; the last cycle may not have comp=
leted. */
> +       atomic_set(&ar->fail_cont_count, 0);
> +       /* Arm the monitor first; restart_work may cancel it. */
> +       queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
> +                          ATH10K_RECOVERY_TIMEOUT_HZ);
> +       queue_work(ar->workqueue, &ar->restart_work);
>  }
>  EXPORT_SYMBOL(ath10k_core_start_recovery);
>
> @@ -2655,6 +2658,9 @@ static void ath10k_core_restart(struct work_struct =
*work)
>                  * or if the crash happens during FW probing
>                  */
>                 ath10k_warn(ar, "cannot restart a device that hasn't been=
 started\n");
> +               /* Nothing to restart; drop the stale pending_recovery. *=
/
> +               cancel_delayed_work(&ar->recovery_check_work);
> +               atomic_set(&ar->pending_recovery, 0);
>                 break;
>         case ATH10K_STATE_RESTARTING:
>                 /* hw restart might be requested from multiple places */
> @@ -3769,7 +3775,7 @@ struct ath10k *ath10k_core_create(size_t priv_size,=
 struct device *dev,
>
>         INIT_WORK(&ar->register_work, ath10k_core_register_work);
>         INIT_WORK(&ar->restart_work, ath10k_core_restart);
> -       INIT_WORK(&ar->recovery_check_work, ath10k_core_recovery_check_wo=
rk);
> +       INIT_DELAYED_WORK(&ar->recovery_check_work, ath10k_core_recovery_=
check_work);
>         INIT_WORK(&ar->set_coverage_class_work,
>                   ath10k_core_set_coverage_class_work);
>
> @@ -3806,6 +3812,9 @@ EXPORT_SYMBOL(ath10k_core_create);
>
>  void ath10k_core_destroy(struct ath10k *ar)
>  {
> +       cancel_work_sync(&ar->restart_work);
> +       cancel_delayed_work_sync(&ar->recovery_check_work);
> +
>         destroy_workqueue(ar->workqueue);
>
>         destroy_workqueue(ar->workqueue_aux);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index dfee432615eb..e8fcbef38ca6 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1207,7 +1207,7 @@ struct ath10k {
>
>         struct work_struct register_work;
>         struct work_struct restart_work;
> -       struct work_struct recovery_check_work;
> +       struct delayed_work recovery_check_work;
>         struct work_struct bundle_tx_work;
>         struct work_struct tx_complete_work;
>
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 8e604697d6c2..c224d3db10f6 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -5427,7 +5427,11 @@ static void ath10k_stop(struct ieee80211_hw *hw, b=
ool suspend)
>         cancel_work_sync(&ar->set_coverage_class_work);
>         cancel_delayed_work_sync(&ar->scan.timeout);
>         cancel_work_sync(&ar->restart_work);
> -       cancel_work_sync(&ar->recovery_check_work);
> +       cancel_delayed_work_sync(&ar->recovery_check_work);
> +
> +       /* Works are cancelled; clear stale recovery state for next start=
. */
> +       atomic_set(&ar->fail_cont_count, 0);
> +       atomic_set(&ar->pending_recovery, 0);
>  }
>
>  static int ath10k_config_ps(struct ath10k *ar)
> @@ -8170,6 +8174,9 @@ static void ath10k_reconfig_complete(struct ieee802=
11_hw *hw,
>                 ar->state =3D ATH10K_STATE_ON;
>                 ieee80211_wake_queues(ar->hw);
>
> +               /* Cancel the monitor first so it cannot bump the count a=
fter reset. */
> +               cancel_delayed_work_sync(&ar->recovery_check_work);
> +
>                 /* Clear recovery state. */
>                 complete(&ar->driver_recovery);
>                 atomic_set(&ar->fail_cont_count, 0);
>
> --
> 2.34.1
>
