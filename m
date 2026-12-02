Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205737;
	b=os6sHlQwfPcoAmEE4JgWidLn+PMWfPzI1InBX3NC8sHtjCwaFL1WR9X9XDxe75WhRZ6S
	 Ja0Gef64RIxqbIJj8CWrGy2et3t2snBKTjjTdaBkYRtGgO2YU7CBLk0EA/396lP+H9bK/
	 lJywr+jZyEKt2zJ95USVsJlnwJ2tMFtj3OOws8gkQjytSK2QrL4qJS03zK0Btgjq2qvic
	 IfkSbxb31fP/YkwTjMXe0aaEvvHwVJxsTH7V77g/99jADCGq9pdRMnRqfpX1rvrfJ2aVx
	 zcXBw3m0xvevNRUQGX9b3V/T6FyclgT/AE4EedfHI5I8+r8fp6KMg5jxtQMrUVjn7+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
	b=flVitHe/LRtga/36t14MiqIphF84hZxkwQEcTJEc5xR2UFlc7VWUoMrlNmPYFjOtFdCA
	 7Vl0sZf8I/Nv2fO+f8LIkycI4+Z3n2pZTsV1PrGFDq/4VQfC4qh+h30OIkVR58hI01Y0i
	 13kDtSZH93R2Uo5OcrHpc9m/63YTojCnPVU+PQfFPnpDCt+7I0IuImRwMX6PeivdqwiSK
	 +PQTSezN4ausCBNhjR/L2W5cSUMA2jN5lsTDTnTRJ5KMkuIi2ScouueVKEVAwS0Z3OC2P
	 EiYroOQQpYDd3PMWN/OdK+jeGJFWggf9XPRPio/QOmMzlROKMaPI/YlqQBmgMIL/82w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKlGtRBh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Liddpth8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7161606A325
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7161606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKlGtRBh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Liddpth8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26orkq267533
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=; b=NKlGtRBhi60e70O7
	OYC4iom8IBVYv94Roay+cjgXmwaaSin/K9jSuAHfT3Ol8kaFi6z6nF6iqNbdmoH9
	e4CfUckK977q7vGuDUznBFryyk946aHj4CjaXh1ftNCsXRMx39LDcjTcqaXKwuWr
	9pZ9MsS6ZEXw3bDcywsoKjALtbMqInGuNh16lNfoQCDmHz0r8DF7cXa66+gxKOmc
	34qWIjz3XSoUIJc9B2EFSZGSeIqrJaHLVubY4kZ25rxq2sJXxz47qVTfAD1DUnWX
	xN90NVPy2T/a88ATBoNfybIipBJ74riiZCRbc2GKgwp7vUXHr19PRRkuXgpKrOVP
	aBviTg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3csq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:02:16 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so2096739785a.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205735; cv=none;
        d=google.com; s=arc-20260327;
        b=jXbE6pT0cNejTqhOx1EYZFzBLe9zkG80yAK9UTc0besYj0KPTFib9I4SAfzsuKDzBF
         o1TbaEhGYeJvxR5ncMBySDv/NTy2ozh4/uiTrMjyz4kSanG2ihwhvN7x3NJSJqjpUa5P
         vUYzW4o2ROygoOgKkRHF9LDP24J91V1ejFDZ1axv1pqNMhVNmrIW55PBOBfVS7GGrslc
         vIvG45c3B51pXAplLCpOndMdHmrOnX7iag262zQpv8Sj2awAUPlnS0g/yKyovqUgfH9G
         zKesXF3sQXmenPbeyZl1RBYGA4JLTzxcySo3SIgXUIrVKZ8k2+hHP612AP4BpXgPE8FD
         PTxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
        fh=1dLHsBjdm7OpBVorj75ADlXAPmg+bHzckE3Kn6rgHhc=;
        b=p5Vh7pW8dGdpxZ/M3KFDokw13foKr7dntm9eYvjrPI/t2plQXOZ+QQXfzh47j9ivl2
         eJvAXoIHUFODQmAjn3O/5dDQnlhu9H2BGSXx23NiUaJC/YoSfDEG/7BRuH4OUye8SV0y
         gXS9ngYgL0ePiEIXOozc0MunRGG7+ZlqfvqdCNFFivFPGq6EBFJS1ai9IyA6P8AJ63Kj
         mSKruI+JntjMwBx1ahCYEQScdXihLnI0jt76sdEYYryfdsW7OBuEYqcos0YMU6SnY29t
         22sReoaqW8n/G0RthBrq4SRtODf7QumQxiItN4nfH8tOLgjB0vNBR1s0QKXIAuaoVDVI
         sa9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205735; x=1796810535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
        b=Liddpth8ObEZnAYStRkIPv9x0msbHzOH/iNBkgEI3tgu1qdjHT48xEiSovCLJmPcnP
         x3eBjp4ymdrOxKV/MimBqNYharVI5Yq/n0F6b+zS4mohvekSiREVRx+FZUYvqyjDHgoR
         /YqGIojk49mKr08IOLSTQqiiddz1YRXxgLTsd/F95aEpXx6oxWWV1YPAWq9Z3Wu2niz3
         Gn9X88dzw/XJIQyBRFGOCUGrQaBCeaLfdfLT6m6og+QRKya3lRmyVYMKA/l7c0lHeibM
         NFQBaSa9dfwG2Hoou9GDkjM2qucTuqKd6goRkyDFhRApfXt1siasLycuR5qrzqP/b1Mm
         sZHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205735; x=1796810535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
        b=TOzQypEgv4cmdqkwvzNP/ENUT/aFnLkMQuf3Lzv3x/kE7QfunsA1meZQAK14Q+sknP
         K6mn9qNyHwsLduM8+oPoOCN/37XpvD7cvBheW7U0L3jOZhaMZydqZUNeh8vtQB9qdMvr
         syHYgVhBqanr7BC6A2w1Ezj4GYVS/Epa+M9pSLK62XkhJ3MwGiZTQ81RaM/s4YttN9Oa
         QYpk5aVsEW333xZH1+3bs1C6gpCEUYnFLLXJyHHYa2nvkAt+urQwJlS7Yo0dg01f3U2T
         /OrTLxQ+1RaMdbga0x8d3nLhF/D7bK1W0wtWzeXxvdXScM3mKnooaxNHAwAIqyZQ0EzZ
         1xbA==
X-Forwarded-Encrypted: i=1; AL+hErFFKyivIgx0SfLO67KkFiZUjAYcWfQr1Z4G9P2psTfzQs4y82p4YcgZXnZ3F+fY5qq3coclueQdVVrg3QK6lw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/toiwgjM//f0/6+AiO2EnC1S6LFckN0A53vEDwe43nwqvjmP8q
	wb/24Gs9H+iWKGhtro5vr7EPd/ZkF2pv5eFV9ohEdkQlViB3uC0D3Yx/I0b0xkFqpCFbA7ojMFx
	cXbf9SPK2RHSJRLD0XxUnIef5LuQurfvd9J9n6iTgPvaScJYAyn91n/EwM0C4VnpEtkHOHkmQWr
	m4HQ56fAKdY5h6ek9sRsF52pEva0R77sa5jkPnx4yrhcOa
X-Gm-Gg: AZFdTZcCA5dyBpQEDyv4sOfi7BkaBh4LJWq6MpirRm3vOdbsfopJhFKiK0xF8tJsNql
	FVy1dSTVqlNtjHnml/cbYms4Jn5LGJ0EpvVAq+HfMjr83sOp5badTPwcofv3u1TaHf8E5P2xUyJ
	Nw+1mBtdAEvGhyqqBHq+4yyvln5dDXnVFq5kqnjreG4f7pib+/P6rN7tFuztybW1ZRA19WTIETb
	MJOjZD4dwnV03CwjJPcyL39UTsInTyDpcKoQ7ehx+/fOm/uyQ1TnrQA/M17O6/kR/6hihzysfs=
X-Received: by 2002:a05:620a:170c:b0:945:f5c0:a630 with SMTP id af79cd13be357-949bab34e4amr7318292185a.40.1796205735107;
        Wed, 02 Dec 2026 02:02:15 -0800 (PST)
X-Received: by 2002:a05:620a:170c:b0:945:f5c0:a630 with SMTP id
 af79cd13be357-949bab34e4amr7318285785a.40.1796205734512; Wed, 02 Dec 2026
 02:02:14 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-5-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-5-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:02:01 +0100
X-Gm-Features: Aa3M54pN6Pvka9zpsgcjtCnSajvuC6zn-p-VMolsIPupnXiOIDzvpogaOZKoIMw
Message-ID: <CAFEp6-3=yYjeQqZFHANDOrCyc__qi1yCjtd2j99Nj4=DJV1n3A@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 05/12] wifi: ath10k: also wake remaining
 blocked waiters
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6UWG9Iu8RwLg
 pDMxKKwRQnU/GrgVWn6dDdAoZQLmTleXGKhVlXHa/yaCUfw9/jzMBXsc4DhgSlNd3YRcKTVMY39
 KWdQfIrgLuEeZqjKkAJv/H9rD3JETWI=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0feca8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=HLf8MSmgsh8yFXrxHvsA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: pZTlAP4W-2hHvRmLRrkTn8QG3rm41ze9
X-Proofpoint-ORIG-GUID: pZTlAP4W-2hHvRmLRrkTn8QG3rm41ze9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6ytLPJEJjUsq
 AQbykw4aaTXRln9pmVb2rGagYWIHS8dFyYoj9K0fZXTIKvE62rfUcfZJiyTcy/LAG5Cf6MMpXmk
 /RGi48vbOOPHzSIfHqhF5rXa2m9K0yowMSvNnlSyOpRKgmnjxIBTIvvA+k1z5CFIs14he4LCcd4
 4J8gBEvuHThENaNIiZDlzwATvxg0FtxkdvSqfdWqTFZii8OqlsR5RlTZrTJ5QTrRwqa6GrVjoXc
 yUGe9dgFLq/X018153Bo133fleJy6gpSNMGwXDcV7XzoH7HXgy3g6v7wqErw6b9czRWTbi7YcFU
 KIlN1/br0eSUuy45C32fsdzUIErLDSIldZol4zqgF8FtfdUoPNceVa6s2LopCbTwKyzqWKhmPM3
 o8D4Awa8eu2yNId1FjeR84mhprw23f6Pz3n4MDw+K10h/Fuo4XQsTjgavnFB4RB7s3bc7CpLT8T
 43GqUlVvr3GnnOvqIvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On Wed, Dec 2, 2026 at 7:09=E2=80=AFAM Kang Yang <kang.yang@oss.qualcomm.co=
m> wrote:
>
> ath10k_core_wake_all_waiters() still misses several completions,
> leaving their callers blocked after the driver has given up on the
> device.
>
> In particular, callers waiting on peer_delete_done, target_suspend,
> wow.wakeup_completed, peer_stats_info_complete or wmi.radar_confirm
> continue sleeping until their individual timeouts expire even though
> no further progress is possible. The WoW and suspend waits are on the
> suspend and resume paths, where these delays consume watchdog budget.
>
> Add the missing completions to ath10k_core_wake_all_waiters() so the
> callers are released immediately.
>
> peer_delete_done is not otherwise reinitialized before every wait.
> A completion left signaled by recovery would therefore make a later
> peer-delete wait return immediately. Reinitialize it before sending
> each peer-delete command. Introduce ath10k_peer_delete_start() that
> bundles reinit_completion() with ath10k_wmi_peer_delete() and use it
> from all three call sites, so the reinit-before-send pattern is
> applied in one place.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c |  5 +++++
>  drivers/net/wireless/ath/ath10k/mac.c  | 14 ++++++++++----
>  2 files changed, 15 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index e907ca1aed3e..f47727d461e3 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2542,7 +2542,12 @@ static void ath10k_core_wake_all_waiters(struct at=
h10k *ar)
>         complete(&ar->install_key_done);
>         complete(&ar->vdev_setup_done);
>         complete(&ar->vdev_delete_done);
> +       complete(&ar->peer_delete_done);
> +       complete(&ar->target_suspend);
> +       complete(&ar->wow.wakeup_completed);
> +       complete(&ar->peer_stats_info_complete);
>         complete(&ar->thermal.wmi_sync);
> +       complete(&ar->wmi.radar_confirm);
>         complete(&ar->bss_survey_done);
>         wake_up(&ar->htt.empty_tx_wq);
>         wake_up(&ar->wmi.tx_credits_wq);
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index a51eb070d987..576262d0ab6d 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -837,13 +837,19 @@ static int ath10k_mac_set_rts(struct ath10k_vif *ar=
vif, u32 value)
>         return ath10k_wmi_vdev_set_param(ar, arvif->vdev_id, vdev_param, =
value);
>  }
>
> +static int ath10k_peer_delete_start(struct ath10k *ar, u32 vdev_id, cons=
t u8 *addr)
> +{
> +       reinit_completion(&ar->peer_delete_done);
> +       return ath10k_wmi_peer_delete(ar, vdev_id, addr);
> +}
> +
>  static int ath10k_peer_delete(struct ath10k *ar, u32 vdev_id, const u8 *=
addr)
>  {
>         int ret;
>
>         lockdep_assert_held(&ar->conf_mutex);
>
> -       ret =3D ath10k_wmi_peer_delete(ar, vdev_id, addr);
> +       ret =3D ath10k_peer_delete_start(ar, vdev_id, addr);
>         if (ret)
>                 return ret;
>
> @@ -5893,7 +5899,7 @@ static int ath10k_add_interface(struct ieee80211_hw=
 *hw,
>  err_peer_delete:
>         if (arvif->vdev_type =3D=3D WMI_VDEV_TYPE_AP ||
>             arvif->vdev_type =3D=3D WMI_VDEV_TYPE_IBSS) {
> -               ath10k_wmi_peer_delete(ar, arvif->vdev_id, vif->addr);
> +               ath10k_peer_delete_start(ar, arvif->vdev_id, vif->addr);
>                 ath10k_wait_for_peer_delete_done(ar, arvif->vdev_id,
>                                                  vif->addr);
>         }
> @@ -5955,8 +5961,8 @@ static void ath10k_remove_interface(struct ieee8021=
1_hw *hw,
>
>         if (arvif->vdev_type =3D=3D WMI_VDEV_TYPE_AP ||
>             arvif->vdev_type =3D=3D WMI_VDEV_TYPE_IBSS) {
> -               ret =3D ath10k_wmi_peer_delete(arvif->ar, arvif->vdev_id,
> -                                            vif->addr);
> +               ret =3D ath10k_peer_delete_start(arvif->ar, arvif->vdev_i=
d,
> +                                              vif->addr);
>                 if (ret)
>                         ath10k_warn(ar, "failed to submit AP/IBSS self-pe=
er removal on vdev %i: %d\n",
>                                     arvif->vdev_id, ret);
>
> --
> 2.34.1
>
