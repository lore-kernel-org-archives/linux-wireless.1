Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205318;
	b=YThsXIujvSaqxmxDt4VdJV6JwG4dN2CEqcfSqudr2SYPv2BpPjZDrL5zxjq/EB4zq22N
	 2LmB1M93R2FJDwKlX8zX+rmzUmxx97FKeRnMxxAo65J4+hl/mjjbzd3DqEWQlWcTigqtu
	 DfRkNsnhaof0zf+3u9JWKtiInpSj77KAR0mW1AN2ulAfyqbP9A8NokSq1LyDNjOx0y+Oi
	 BwrIYwhs8IuRYkrSqOfbEXKj+P3IaQqaXYXzTC8pq+PSTgCP2lfVAOvDbcTqKKf/UWdPo
	 BsD7owoGjUILmG1OTLgCSZrKRQnjFFwKvtk4J14Etond4YfLm+zyxyDWWEZimPb2TUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
	b=ACQu3nJ/Hilhw9zFfCt16xt+a6REZj78MFXKrQM8VhK+GD6w2FpzITA0TwWeAkdJwzry
	 C9SaAeu6H/ENvCim1uyTsO8gvIsQFvxrnOSmxDsZRFF1tsa8DiwgAMeug4XdZhrXFz227
	 jJeCVDAZBtGNhf5Ac4I7i1dBNRfEDI5+etXCJSMSUJXg28LEOoWv5QNgiZrd57mbJLtgF
	 3lDxqy+jefzJcWbQ58NNtcn76GJK4z2bD12HgyiRsEhZ3NaD8ZFH1/5niwIgrChmESvA+
	 Rkui4N+XT6PvhFHD/3ihgV6lMc9EysUc/86u8M1sz1ToSB8qCmf4LeCG1E6IHQJ4ymA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjOHveFT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iOsMBfR+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CF1606A323
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CF1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjOHveFT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iOsMBfR+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5po2201517
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 09:55:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=; b=GjOHveFTZGNd8YL4
	wRR1mAkT4rjTa4xMDPBfKSMgcg63ootrpDpEhLOwsPIxUd6UJppFLwB91oktcZ7z
	/P1s293c78MMV2SyWuu7TSymYFQp39yjMSAM766xJ43AYd1w6q+Os9COw1l2P3vW
	LuKvXmOM74CfK2r9CeAUguGf/PC1RXpQYq3zvgN0QCI1DvBMBVV0UTw+p8Re9fsx
	ZaVeD9Uj7gn4z57CRgtAeZV6jC0Y9riWnYqYpkJZarji0qIllLqbnkYu+HgseO+h
	wfBcBTnNgpT38qYwFf1UsudophbNvw9pvMhHiBY/f82czTnnXtHg7uiRgVUCGHtQ
	ZR2Xuw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3j6mc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 09:55:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f26dd2165so3112489785a.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:55:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205316; cv=none;
        d=google.com; s=arc-20260327;
        b=gP4W6RDOzZp5SiweV+vqZNGRDQwpbfvm5x9Zv7IGJz+PZvHbWP25mJEU2iCkNejrjh
         TlS6OYqY0sRIq1D/UOx+usqS2gzcyardLqpsu4Khn4Ndhrn41N9ipoRpECQvGFjLLizP
         I6b5ufXSrRL8+0AW1IVnULTVa40l+gPOi5wd6NbRL0kZnPodnTUkJNRQ1xpDspRd7gyr
         JU4tCccPo2o4ro0RUhIVvV4TdCRIfabE5kJHwQAvslwZr+Ta0b537V9vLQ0zs7croIOW
         yCh2006XGB51cKUUyNpaYXrEneIFEo4EDiHV5Ton0fETYDnCGaXll28kv9cyLIU0Y9VQ
         7WOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
        fh=zRpm1Qv7DjZ+Hh4NFysQhaDC/C64FXTUVW2XBukiQpo=;
        b=n441argjKl8pmxsvJFone0IWJMa08Rquo9vKFn7PARtXvnEE9DrhTJ2g2gI0pJhoEV
         0e4UeYwF8khNRxz3eDQfEFr0JYWh4URa2fkliec7FrzQP047pqB0XxqcvXLPVsgwr998
         EpylpErCHMPtyhWfQOOlqICDt3ScgnPe6AQfbcOS0oaQrOMsepyoL9ZBxbJ/DQXkeQN8
         5j6KRD3QW+8Z72hN+mElxg1/NpW64fhWLvyEWLR1e42WUC11rr0nSEXGdhnJRsUwJPRu
         feuGi5jKUkXSoK+ac+OYHliNtwnhWfi1MmCRbfPxTKTNesPJLKvDY1HCN/jeiZ0jbWjR
         Wtnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205316; x=1796810116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
        b=iOsMBfR+4xSVtdFW5JvEJm8/7Q/G1tX9pjwVEjBBIdCxvZBm1+8vFgNeYn4lCcF9pk
         aKcUq1dO/sKH00EzxDgm9XeR1hH6c6ducHmJ5HL9Kd0uq1P6XmiAvTrAvnknpV2hvElN
         nYWZKcy9yFGnXatfobh3JJKsJovPMDJmEkSm/w9EDTD9gPQPcb3V2mVklCkwZGsI90sm
         KdVNjPtRUUwv7KAbvgXRWwT4ZgsWARbNFZT0Y+7/9O+fayobGG4HVJmz1svi9AjPnkvU
         +YHnbmLf0O72k2I397jYgF11dvDEzdmQgWoWLXIRbymzCPFN+nnCvM38LyJA7FWaF39l
         NHkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205316; x=1796810116;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
        b=D99tX7lQrg5xTsDUuuwLljaCJo3yYxVUgmAo6NSWjJWLBT1uAZ3HmSE3Hs/TxzrDr5
         jggnaZ3pdUibqLBphMdcp+2UNXCEnKeAtAtknxn5T0iVj4XPIqc05HRhYPgTdp6U24WN
         Bg4eX3KcWowoUqBX3VNyad4fJdPtatd0ZYQvwyxPYgT8PP/cdVxRnFWQx/mrquWK8ytz
         /d4GW0hVjVQ5ezll1MY+OHs5UOL+Pn+j4ezfcoWDYw2zxOvER8atKhGw1bLG9u3GIlQi
         FJOpQQmSRISxEhQKyNi5xTX+H6pfgdH3fNiO/j/ADQuwDojQvMQEqLebBkgCTBAFq+w1
         0P7Q==
X-Forwarded-Encrypted: i=1; AL+hErFxXll+l+yjZbU8WT0vVZWuJElYY6ntNSz1ZXDA/Y9kSBCPIvEZM9uLJhtxk54vr5X/Wc5BGYaAMm2GWT/DCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/19O9kmN+4oLxIN+ksHFjpfP19pOsfxjE//fgKweoNSlWGmk3S
	4+j7RkgXOwUAMXdkFckILQvy5DbulHyz/MCEEJPMeA9OXu6MPq1X4lGzvix6IHXmVxvfhZpeRTs
	0Bae8iFuvDMtEyB/0yFFh8mYg5Ub2fm852QM9a6+JJzQejJjhZAEOcvx2FF6OJom4DFnkBxxHwS
	bHSOcwRzGI13CDYTME3NwoE/rlWX3/0JXRpKZL7iWu4ibY
X-Gm-Gg: AZFdTZeaWGtrc6qN4F2VICiRe4qDw27s3npAMOd2lmJkgQGosFOAWSdYS5zabmyU+nH
	CG4u1fK4kcY0w7qPjupgn7LiCcNo85u+VTX5bk+TTUBKmaQkRTXUedl1pkMUbkBJPI0ZXnHBIfP
	kt8jL0FKqDF/Nqc5Aq2be1aci72/u35l+bcU4m3wClMh2urHmoedyDIMJED5z5XnpytGXi1jvu1
	2LzqUVdqYVM6t2gbvkFMDfeL9Fz3tN2duE39DF4ng8Z8JE66PSmC4pmkHStx32lMwnwyw0aQ/A=
X-Received: by 2002:a05:620a:1301:b0:949:70c1:12fa with SMTP id af79cd13be357-949bab48b78mr7191484985a.72.1796205316396;
        Wed, 02 Dec 2026 01:55:16 -0800 (PST)
X-Received: by 2002:a05:620a:1301:b0:949:70c1:12fa with SMTP id
 af79cd13be357-949bab48b78mr7191482685a.72.1796205315926; Wed, 02 Dec 2026
 01:55:15 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-4-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-4-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:55:05 +0100
X-Gm-Features: Aa3M54ox2Xhr667xuwFl09e0x1CbHrZYsIGpQP6L4GsYMx8PoVP70rswNKWxYLA
Message-ID: <CAFEp6-0a7OZqynvqFJHb7mFWJLFr+-p5vX3ecJO325EqEpmF_A@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 04/12] wifi: ath10k: wake blocked waiters when
 entering WEDGED state
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0feb05 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=a4m5kgtdxY4tjFFkCegA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: CgumEP8BM17g38HWCRbP36aY7pMHYKot
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX63KYkLpfvx1q
 zMssWPzRNYyvI8B9obqwvCz4aM2jAqn2vvPCuF+JJ+9G0AUB2IhgE53qHSmQF7vRkIKrXTSX8VW
 QapPpQ2AHxxgL0crNsOqXZhuxrVfJiA=
X-Proofpoint-ORIG-GUID: CgumEP8BM17g38HWCRbP36aY7pMHYKot
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX4rsj6jn3TyYI
 lf1jkJ6Y6qWlV0LifYzQWxyUzm+I7GKhK6k1mX0zbyOee9c7JKy+O4exf3ExqV3Yi1YL+HYdBKd
 cG4zT2GgOFCayQbuFCPOS/BblVonfGJCVpJyV1Rc6orFl4opIzTyNsc6nke1oRjQf8xZ0D2BiA3
 Z7SU0pRFt8scKTdknlQRx1k6zzwjH2O5PTALgzCsNM7XqD+baWFYGjd4AYtIqSxVJCUHLdr/T/l
 MnKfpSrVoW8yQoxEh6zUduSnjeGyXRakG4Sf+JWtrchM+dDpxUrP2z6Cl9BFS22XBgGWwYbS42R
 uloa2Qg3rbWjbUp0bu+SWfdwV5Tpqc9gAXHy7+0RvbNJsRC2fGx8oy4HG3CXgoZuBOdCUG/UpDb
 r6GyXBBaL29o+DCHJulFPFLVZsqhgRKOxQA6Kpb3ISo0Oi8sHKetAccyvZ7NTEOYIMkTZXSdTcx
 b+e2I3ZZtXyOBQ2mMbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On Wed, Dec 2, 2026 at 7:09=E2=80=AFAM Kang Yang <kang.yang@oss.qualcomm.co=
m> wrote:
>
> Commit c256a94d1b1b ("wifi: ath10k: shutdown driver when
> hardware is unreliable") added a fail-count based transition
> to ATH10K_STATE_WEDGED after repeated recovery failures.
>
> When recovery starts, ath10k_core_restart() sets
> ATH10K_FLAG_CRASH_FLUSH and wakes waiters already blocked at
> the time the failure is detected. However, additional waits
> may be created later while the recovery attempt is still in
> progress.
>
> If recovery ultimately fails and the device transitions to
> ATH10K_STATE_WEDGED, those later waiters continue sleeping
> until their individual timeouts expire even though no further
> progress is possible.
>
> On suspend/resume, these extra wait timeouts consume watchdog
> budget. Crash logs show cases where one or two such timeouts
> are enough to cause the suspend watchdog to fire before the
> driver finishes shutting down.
>
> Apply the same CRASH_FLUSH, queue-stop and waiter wakeup
> handling when entering ATH10K_STATE_WEDGED so blocked callers
> fail immediately once the driver gives up.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Fixes: c256a94d1b1b ("wifi: ath10k: shutdown driver when hardware is unre=
liable")
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 43 +++++++++++++++++++++++-----=
------
>  1 file changed, 29 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index b617066df652..e907ca1aed3e 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2533,6 +2533,32 @@ static int ath10k_init_hw_params(struct ath10k *ar=
)
>         return 0;
>  }
>
> +static void ath10k_core_wake_all_waiters(struct ath10k *ar)
> +{
> +       complete(&ar->scan.started);
> +       complete(&ar->scan.completed);
> +       complete(&ar->scan.on_channel);
> +       complete(&ar->offchan_tx_completed);
> +       complete(&ar->install_key_done);
> +       complete(&ar->vdev_setup_done);
> +       complete(&ar->vdev_delete_done);
> +       complete(&ar->thermal.wmi_sync);
> +       complete(&ar->bss_survey_done);
> +       wake_up(&ar->htt.empty_tx_wq);
> +       wake_up(&ar->wmi.tx_credits_wq);
> +       wake_up(&ar->peer_mapping_wq);
> +}
> +
> +static void ath10k_core_enter_wedged(struct ath10k *ar)
> +{
> +       ar->state =3D ATH10K_STATE_WEDGED;
> +
> +       set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
> +
> +       ieee80211_stop_queues(ar->hw);
> +       ath10k_core_wake_all_waiters(ar);
> +}
> +
>  static void ath10k_core_recovery_check_work(struct work_struct *work)
>  {
>         struct ath10k *ar =3D container_of(work, struct ath10k,
> @@ -2547,7 +2573,7 @@ static void ath10k_core_recovery_check_work(struct =
work_struct *work)
>
>         ath10k_err(ar, "recovery did not complete in %u ms, will shutdown=
 driver!\n",
>                    jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
> -       ar->state =3D ATH10K_STATE_WEDGED;
> +       ath10k_core_enter_wedged(ar);
>  }
>
>  void ath10k_core_start_recovery(struct ath10k *ar)
> @@ -2608,18 +2634,7 @@ static void ath10k_core_restart(struct work_struct=
 *work)
>
>         ieee80211_stop_queues(ar->hw);
>         ath10k_drain_tx(ar);
> -       complete(&ar->scan.started);
> -       complete(&ar->scan.completed);
> -       complete(&ar->scan.on_channel);
> -       complete(&ar->offchan_tx_completed);
> -       complete(&ar->install_key_done);
> -       complete(&ar->vdev_setup_done);
> -       complete(&ar->vdev_delete_done);
> -       complete(&ar->thermal.wmi_sync);
> -       complete(&ar->bss_survey_done);
> -       wake_up(&ar->htt.empty_tx_wq);
> -       wake_up(&ar->wmi.tx_credits_wq);
> -       wake_up(&ar->peer_mapping_wq);
> +       ath10k_core_wake_all_waiters(ar);
>
>         /* TODO: We can have one instance of cancelling coverage_class_wo=
rk by
>          * moving it to ath10k_halt(), so that both stop() and restart() =
would
> @@ -2650,7 +2665,7 @@ static void ath10k_core_restart(struct work_struct =
*work)
>                 /* hw restart might be requested from multiple places */
>                 break;
>         case ATH10K_STATE_RESTARTED:
> -               ar->state =3D ATH10K_STATE_WEDGED;
> +               ath10k_core_enter_wedged(ar);
>                 fallthrough;
>         case ATH10K_STATE_WEDGED:
>                 ath10k_warn(ar, "device is wedged, will not restart\n");
>
> --
> 2.34.1
>
