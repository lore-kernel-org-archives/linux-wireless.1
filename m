Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613179;
	b=YXEgUoBhmfhhf+Y+8fVfH9WnXAe7Itq5Vgfgt0Qt368V+2htqYKChpLp8bnjREZxwsjN
	 U8VCC00J3wHA89eS81cq9bEbnscsTYTPXCKLHQm32ic2+lurcKf/9LqSYLcC3/ULPgazT
	 93e++Ko8TVc1/ElsRUi19vu88U90IkGaRZh08PVTlcAUB4dXVDkKnHWD8RmvLc6W5jvct
	 O3RSG0lrPDURIgwYkFTTf/4OZLWyrrdXNx7H7MpDWDicB2s+cMZfaTC5KfCx3zBRo3hSh
	 SPCnmdKAiTmSVfXFi1rSfXEWfcmj/mH7XXOto7mivAaXXGfEQAr9Bndrzg7vZ4Fh2ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dqyaCCO+8gRcoxXzayPHe56+Jg34BhdN0QAjj1ZJjQI=;
	b=hvIAyIBr32oEwYt61ApkthpjzDx3potUIM2RKUWl11hPz9BituF8L9A/KBj1TYEHf40x
	 nNSlYOIDhhmlTGx2XXUoh8c/eHBo06e+qvxyG1LLTDRgu5/lJEWu0ao1B3+3hbnfvWywm
	 BmlVM3jYWur6us8O78saidLxlQtijVr7v0aUXXrDON78uY12z+5qVaYUSuxt2Vwm1poln
	 oVU391R33+OTTwjFfuZeXLOvWlskEpiLzjqCBiimem683Th3zjUfolbXymBUi6fnS1fxv
	 sTFbZVnXkLbNedu/kxY6WXV/YTkFGWWDpu5cbQkfLLuD/KQfKs8B/EYYQRQiKn+2lPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3JtNGWI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjgHa1i4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC88606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC88606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3JtNGWI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjgHa1i4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtohr2659396
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:59:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dqyaCCO+8gRcoxXzayPHe56+Jg34BhdN0QAjj1ZJjQI=; b=Y3JtNGWIjbB8Ipcr
	S6RfbSEThYLBA8Z9e30ilMyzaNqCQrcLj0H6noECFEgFZoRonUK65dt3gUr9ijha
	PhEexXTKFFsoi2kl4gzznAdE9nHT3AWiNyo9Eiq5Q/R6zaQeKT4kHchvaqjK9De1
	RKybt1QCAWZT/BOtYL+QJQ0vz7maWLa14QSSEb4cHg2JmlTKUIrNBH3IIfHCPlNX
	dXgGO8csUaz8lr+SRUd1Sfj2XTPkr36WVptl0FNebY/6xRBQFjxzLA5FIaJlXyUT
	b9OOfqfFfWjMCHWPXMzSY1FjcAi6AUr/iR94VEyf/EzVYCxylSmhR/f9gYGgRk+f
	9YU1/g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5bbp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:59:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso338273985a.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 08:59:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613177; cv=none;
        d=google.com; s=arc-20260327;
        b=I24fjhxopfy85ctND9EtFNFKOiKz7zzJ55DhGVR5Qj/Ezm+8TRWsaORSyVgKo51IKc
         +VW73rOh1NwJf6I9BqhVu7sq1+YlLxxoETz00yGqh/jE7JobEAph2YsfpYdOUNN97PC6
         mtTx5rNfnoCRImYhf5Y3O2y05JNfrDimpFcm3ur5+kK7rcEUEPX53OMR6Yz//cxDzI3L
         7/5R9wSx0P7pwbCRd5Ey5B782PIf10f29aHE4JSC4TZ97KWs/ecKFJUAlaSQBQ90drb8
         bnSimg1YvLBsFrpfPW+zs42CikpoMqBHjgUZZ6lRQPpGUwHSFWIAL9mMNMa3v6pvk/fI
         O+rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dqyaCCO+8gRcoxXzayPHe56+Jg34BhdN0QAjj1ZJjQI=;
        fh=3BBUqzAwiHL7ntlSsjgywRsp4DGGvvsgZ2GCOnLWpCg=;
        b=Rq5cXhKDb3U8UYSioOi7NNlpmT2/cNg2UGUuLRmjnzo0reNIynylEVPD3YgZ8foufd
         1pPUTxGLObzFnQqhWB2cd9rUQsYAcN6enOR9JfFNv1ZtWzsgIOrXF6kphO5uaKAlmMgW
         +ruyrP9KEUXq2TuzwUCJodKMME40kbnWi7AClDaQ8Q5qM25uJEAywsplcLPK1KoJspV7
         X0lVa6ffILR+x03FyM5XaXilAaKgBedNFFiy187vfgWaysNpMOEUTw7gDGkprtqEJW6m
         Ho3aSw1M3aqwrMBX/OlnjNM+WaAmYqEFJTZZo6xPYoWu27D2c7h3b259UrVzEDsloh/s
         ZTog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797613177; x=1798217977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dqyaCCO+8gRcoxXzayPHe56+Jg34BhdN0QAjj1ZJjQI=;
        b=SjgHa1i4SynAj9FYcyd/19Jl3I1Kyzl9cUYV41szwPMtYo9yeb/QSquj9ZdR+PBk/e
         3A5XcOfEADqCVTqdnCwzRK8nOdN/efKXW0raJa5QcGj2tcy4YjEzxhx5Hdgv10hKRndR
         ymyWIB3EPHlt2Sx7R6AvzplsKLTt3q+/jezoTiIIozcdUGPAvNlWv1e3NAGy89iEH8TK
         ZHnobWijKZN+x5/ILozo2ftjTzQ/1ihuJtdlciRTyLpRFm1QdRNxrXz7uhD1Dj2WCGow
         ENn3huS2mtKzjH2NiDvErnOIaE4NS/MCbq7esTg5hMq7HBfZRyduTZrgOjk/F8qPMuUo
         Q9xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613177; x=1798217977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqyaCCO+8gRcoxXzayPHe56+Jg34BhdN0QAjj1ZJjQI=;
        b=PABp8uyuK8SwEU4TQob1TkGFqpa7dwX4HtCQEQO+KL7Kue6nUSwBGawSE291a1jmie
         p4AVaDRkBaGa/aUoLFVxiz6ZZvFJYDScfY5VKd1WZF6ka+pT1mTwyCEtEBcgh0dSPkv0
         1W1VN7xTTpK1pU5cIX9NtD2TXYWF6jzDb5XVvYZKmdiFvio7xhu111sWouY4kHfRPzoS
         5k5YRxb1N/cQJZPFPZhWEcAHnKNlxn9rfbUcU7BiOwQGflDSc3i6EF7nfsa3uffZRhXl
         DHO1dKYYuaR5EbLrr1yG6SAI+e5DMlzwz6AHrtuGsGZ/uKv8uk7vKPwwt7EH41YgOQ3U
         ek4Q==
X-Forwarded-Encrypted: i=1; AL+hErHD6B3EZBHLh0oeR4wJgA+bnbxSbVtTge8ie9nmmResKrSDnmKwnlDhLxPMCr2HT0mFr93f96Tjeigs3mY2iw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6IMWQ0FElYDTuHXv9IbvXSt33cwFja7cZ7J6lbW2WT4nWvePu
	l+0kJjT8P9Ie9ca7Qdvk3UDiikIJ5x6yccr5+vZdHhIai8sf6bgmfCNO8B+OjD2yHt3kmhKZJ1g
	nifg64CO3qhITLHA7e86dj/+rm7gE2m+AqSCvucMk/GanlEM7KMpopjWP9OchTqARFQNO8lATzc
	5M8MRd25ncfSdSwB+BuEqlb3Kn7gvrOcBRuDh08KQhSmA8
X-Gm-Gg: AZFdTZczgNhHOmD7O8CjigYKMKEo4GYNYGm+dp0iqY8hadyked4evzOgsF7Cx3/hJA8
	vVe5zjM7YzRjg1DECDtieSE1E4Vb72vEOQRUv3PRscpGT7tJ1WUc89G+U4cVCjhhCiRHGkIK3vp
	2g7C2dqG8rzYMhASd4OiYZXQ8xZB+dEF5U6U/8nk1qsE6l/RXq2g8Z2ZZAS89AUrE4Tuysr9Vfi
	vvjhAkm56/sVhJTuwsJwDBav3ePishQFDj9luj7LfAIuJD9rbIYrMHVkO2/IXooVAKOzw2+9x+i
	wIk9zbvS9zagvOGZ//VlL3Zj68lxui21vF3DjuU=
X-Received: by 2002:a05:620a:3f82:b0:949:6ec7:68e2 with SMTP id af79cd13be357-9504f23059amr399576385a.79.1797613176694;
        Fri, 18 Dec 2026 08:59:36 -0800 (PST)
X-Received: by 2002:a05:620a:3f82:b0:949:6ec7:68e2 with SMTP id
 af79cd13be357-9504f23059amr399572985a.79.1797613176083; Fri, 18 Dec 2026
 08:59:36 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215204826.32040-1-tomaspaukrt@email.cz> <20261215204826.32040-4-tomaspaukrt@email.cz>
In-Reply-To: <20261215204826.32040-4-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:59:24 +0100
X-Gm-Features: Aa3M54pgBI_Gu23pUIgQSXOz-FNcxhF-MQY0FpHoG7Cjy8j9R3IC6Fcvp_AjoFA
Message-ID: <CAFEp6-3DL=OH+=_DrfOZrvKSq6VK852Lr_ep3bJVkkB7fHNTpw@mail.gmail.com>
Subject: Re: [PATCH ath-next v2 3/5] wifi: ath10k: usb: start the firmware
 only once
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, a.bondar@8devices.com, felix@kaechele.ca,
        david@ixit.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX4xvDfl9uTWyj
 Nf4spYoGvApnAww9wfIrRDXdgURLIt095RzsODhXUQiL8c8C1CjkXv2k8lM14NsZPJx7L11PUJW
 YmkSBuy9SdF8eAn71VUJVWTofVlkaJ2SpylAUZqh57aiLWOOEZKBChjgf0oaQTf3YVEAspNmR/J
 Mb3FS0Sgl4U5LHaRMMWWvjUS6cJn6b4zTVJVoe/hXsywjA4MXkuDjrif3WUHgPDUqMUFdGAhByo
 RN3JtOqJQ0Cztgl+k9ASw5MzsbFMaYWKsHnfJFWTUacnWl3+/xsS8ze+VeusqKiujrIYHdXTwMG
 VbVeVkdVHam/PZh4N/X3O71Eviupjk/Lhk8XzRAXKdU+EpMNy2IFplIF0VYr0sFFX7yOM+sPLGw
 d33ZF7lKHQFE69ACqHXAkbaeU8hZFb4MW7zrjhTFaGJhVS7HbFeM8W4rFnHQ9qBU7d5K9wDw4U/
 uTgOZf3qESfUPmpDRzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX1Op89+WnXhUe
 NmYQ3Z3kBrSs0BYjD7auVKtYX6NQv6CcDI0/A2F8DguztincBF2wPk1/woF9bHJ4BTJVdLYmRFx
 qK7W17syMN31mVI7qOdV8NFFSXRCUp4=
X-Proofpoint-ORIG-GUID: xpc044kE8VyhKgPaX2lvSshUZ5SWCV4E
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25667a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=JozA7WEfs8kbSnDcLJ8A:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: xpc044kE8VyhKgPaX2lvSshUZ5SWCV4E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180067

On Tue, Dec 15, 2026 at 9:50=E2=80=AFPM Tomas Paukrt <tomaspaukrt@email.cz>=
 wrote:
>
> The ath10k core starts the firmware during the registration to read the
> capabilities and again whenever the interface is brought up. A QCA9377
> USB target cannot do that. The running firmware does not accept BMI
> commands and only a cold reset brings the target back to the boot
> loader, but the reset makes it leave the bus and enumerate again as a
> new device. A warm reset keeps it on the bus, but the OTP program hangs
> when it is executed again.
>
> Keep the firmware of USB devices running from the registration until
> the device is unregistered. It is not suspended before it is stopped,
> because a suspended target ignores the reset.
>
> Reset the target in power_down and wait for the disconnect, otherwise a
> driver loaded right after the unload binds to the stale device and fails
> to probe it. As the firmware cannot be restarted in place, reset the
> target also on a firmware crash and when the interface fails to start,
> and let the device be probed again. The same applies to a failure during
> the registration. Refuse the UTF mode for the same reason and reset the
> target on shutdown, so that the firmware does not keep running across a
> reboot.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c     | 36 ++++++++++++++-
>  drivers/net/wireless/ath/ath10k/core.h     |  8 ++++
>  drivers/net/wireless/ath/ath10k/hw.h       |  1 +
>  drivers/net/wireless/ath/ath10k/mac.c      | 12 +++--
>  drivers/net/wireless/ath/ath10k/testmode.c |  6 +++
>  drivers/net/wireless/ath/ath10k/usb.c      | 54 ++++++++++++++++++++++
>  drivers/net/wireless/ath/ath10k/usb.h      |  1 +
>  7 files changed, 114 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index 25dbb418f49d..20dfc23ac91a 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2628,6 +2628,12 @@ static void ath10k_core_restart(struct work_struct=
 *work)
>
>         switch (ar->state) {
>         case ATH10K_STATE_ON:
> +               if (ath10k_is_usb_bus(ar)) {
> +                       ar->state =3D ATH10K_STATE_WEDGED;
> +                       ath10k_warn(ar, "firmware cannot be restarted, re=
setting the target\n");
> +                       ath10k_hif_power_down(ar);
> +                       break;
> +               }
>                 ar->state =3D ATH10K_STATE_RESTARTING;
>                 ath10k_halt(ar);
>                 ath10k_scan_finish(ar);
> @@ -3007,6 +3013,10 @@ int ath10k_core_start(struct ath10k *ar, enum ath1=
0k_firmware_mode mode,
>
>         lockdep_assert_held(&ar->conf_mutex);
>
> +       /* the firmware started during the registration is still running =
*/
> +       if (ath10k_is_usb_bus(ar) && ar->state !=3D ATH10K_STATE_OFF)
> +               return 0;
> +
>         clear_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
>
>         ar->running_fw =3D fw;
> @@ -3358,7 +3368,8 @@ void ath10k_core_stop(struct ath10k *ar)
>
>         /* try to suspend target */
>         if (ar->state !=3D ATH10K_STATE_RESTARTING &&
> -           ar->state !=3D ATH10K_STATE_UTF)
> +           ar->state !=3D ATH10K_STATE_UTF &&
> +           !ath10k_is_usb_bus(ar))
>                 ath10k_wait_for_suspend(ar, WMI_PDEV_SUSPEND_AND_DISABLE_=
INTR);
>
>         ath10k_hif_stop(ar);
> @@ -3370,6 +3381,18 @@ void ath10k_core_stop(struct ath10k *ar)
>  }
>  EXPORT_SYMBOL(ath10k_core_stop);
>
> +static void ath10k_core_stop_once(struct ath10k *ar)
> +{
> +       if (!ath10k_is_usb_bus(ar))
> +               return;
> +
> +       mutex_lock(&ar->conf_mutex);
> +       ath10k_core_stop(ar);
> +       mutex_unlock(&ar->conf_mutex);
> +
> +       ath10k_hif_power_down(ar);
> +}
> +
>  /* mac80211 manages fw/hw initialization through start/stop hooks. Howev=
er in
>   * order to know what hw capabilities should be advertised to mac80211 i=
t is
>   * necessary to load the firmware (and tear it down immediately since st=
art
> @@ -3504,6 +3527,13 @@ static int ath10k_core_probe_fw(struct ath10k *ar)
>         }
>
>         ath10k_debug_print_boot_info(ar);
> +
> +       /* keep the firmware running if it cannot be started a second tim=
e */
> +       if (ath10k_is_usb_bus(ar)) {
> +               mutex_unlock(&ar->conf_mutex);
> +               return 0;
> +       }
> +
>         ath10k_core_stop(ar);
>
>         mutex_unlock(&ar->conf_mutex);
> @@ -3589,6 +3619,7 @@ static void ath10k_core_register_work(struct work_s=
truct *work)
>  err_unregister_mac:
>         ath10k_mac_unregister(ar);
>  err_release_fw:
> +       ath10k_core_stop_once(ar);
>         ath10k_core_free_firmware_files(ar);
>  err:
>         /* TODO: It's probably a good idea to release device from the dri=
ver
> @@ -3630,6 +3661,9 @@ void ath10k_core_unregister(struct ath10k *ar)
>          */
>         ath10k_mac_unregister(ar);
>
> +       /* stop the firmware kept running since the registration */
> +       ath10k_core_stop_once(ar);
> +
>         ath10k_testmode_destroy(ar);
>
>         ath10k_core_free_firmware_files(ar);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index 1d325b4e4203..eeb7309ee05c 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1337,6 +1337,14 @@ static inline bool ath10k_peer_stats_enabled(struc=
t ath10k *ar)
>         return false;
>  }
>
> +/* The USB target cannot be reset without leaving the bus, so the firmwa=
re
> + * is kept running from the registration to the unregistration.
> + */
> +static inline bool ath10k_is_usb_bus(struct ath10k *ar)
> +{
> +       return ar->hif.bus =3D=3D ATH10K_BUS_USB;
> +}
> +
>  extern unsigned int ath10k_frame_mode;
>  extern unsigned long ath10k_coredump_mask;
>
> diff --git a/drivers/net/wireless/ath/ath10k/hw.h b/drivers/net/wireless/=
ath/ath10k/hw.h
> index 91adb8bcdfa5..c6cdc7dc3bca 100644
> --- a/drivers/net/wireless/ath/ath10k/hw.h
> +++ b/drivers/net/wireless/ath/ath10k/hw.h
> @@ -898,6 +898,7 @@ ath10k_is_rssi_enable(struct ath10k_hw_params *hw,
>  #define SOC_RESET_CONTROL_SI0_RST_MASK         ar->regs->soc_reset_contr=
ol_si0_rst_mask
>  #define SOC_RESET_CONTROL_CE_RST_MASK          ar->regs->soc_reset_contr=
ol_ce_rst_mask
>  #define SOC_RESET_CONTROL_CPU_WARM_RST_MASK    0x00000040
> +#define SOC_RESET_CONTROL_COLD_RST_MASK                0x00000100
>  #define SOC_CPU_CLOCK_OFFSET                   0x00000020
>  #define SOC_CPU_CLOCK_STANDARD_LSB             0
>  #define SOC_CPU_CLOCK_STANDARD_MASK            0x00000003
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 9501aa15fcea..a6ad308333ed 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -4817,8 +4817,12 @@ void ath10k_halt(struct ath10k *ar)
>         ath10k_scan_finish(ar);
>         ath10k_peer_cleanup_all(ar);
>         ath10k_stop_radar_confirmation(ar);
> -       ath10k_core_stop(ar);
> -       ath10k_hif_power_down(ar);
> +
> +       /* stop the firmware unless it can be started only once */
> +       if (!ath10k_is_usb_bus(ar)) {
> +               ath10k_core_stop(ar);
> +               ath10k_hif_power_down(ar);
> +       }
>
>         spin_lock_bh(&ar->data_lock);
>         list_for_each_entry(arvif, &ar->arvifs, list)
> @@ -5379,7 +5383,9 @@ static int ath10k_start(struct ieee80211_hw *hw)
>         return 0;
>
>  err_core_stop:
> -       ath10k_core_stop(ar);
> +       /* stop the firmware unless it can be started only once */
> +       if (!ath10k_is_usb_bus(ar))
> +               ath10k_core_stop(ar);
>
>  err_power_down:
>         ath10k_hif_power_down(ar);
> diff --git a/drivers/net/wireless/ath/ath10k/testmode.c b/drivers/net/wir=
eless/ath/ath10k/testmode.c
> index 282ae6e20c8e..48d0ef43ecc3 100644
> --- a/drivers/net/wireless/ath/ath10k/testmode.c
> +++ b/drivers/net/wireless/ath/ath10k/testmode.c
> @@ -353,6 +353,12 @@ static int ath10k_tm_cmd_utf_start(struct ath10k *ar=
, struct nlattr *tb[])
>                 goto err;
>         }
>
> +       /* the running firmware cannot be replaced by the UTF firmware */
> +       if (ath10k_is_usb_bus(ar)) {
> +               ret =3D -EOPNOTSUPP;
> +               goto err;
> +       }
> +
>         if (WARN_ON(ar->testmode.utf_mode_fw.fw_file.firmware !=3D NULL))=
 {
>                 /* utf image is already downloaded, it shouldn't be */
>                 ret =3D -EEXIST;
> diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless=
/ath/ath10k/usb.c
> index c1ba30a1437d..45807498c433 100644
> --- a/drivers/net/wireless/ath/ath10k/usb.c
> +++ b/drivers/net/wireless/ath/ath10k/usb.c
> @@ -707,9 +707,46 @@ static int ath10k_usb_hif_power_up(struct ath10k *ar=
,
>         return 0;
>  }
>
> +/* The running firmware does not accept BMI commands, so the target has =
to
> + * be cold reset before it can be probed again. The reset makes it leave
> + * the bus and enumerate as a new device.
> + */
> +static void ath10k_usb_reset_target(struct ath10k *ar, bool wait)
> +{
> +       struct ath10k_usb *ar_usb =3D ath10k_usb_priv(ar);
> +       __le32 val =3D cpu_to_le32(SOC_RESET_CONTROL_COLD_RST_MASK);
> +       unsigned long timeout;
> +       int ret;
> +
> +       if (!ar->bmi.done_sent || ar_usb->udev->state =3D=3D USB_STATE_NO=
TATTACHED)
> +               return;
> +
> +       ret =3D ath10k_usb_hif_diag_write(ar, RTC_SOC_BASE_ADDRESS +
> +                                       SOC_RESET_CONTROL_ADDRESS,
> +                                       &val, sizeof(val));
> +       if (ret) {
> +               ath10k_warn(ar, "failed to reset the target: %d\n", ret);
> +               return;
> +       }
> +
> +       if (!wait)
> +               return;
> +
> +       /* wait for the disconnect, the stale device must not be probed a=
gain */
> +       timeout =3D jiffies + msecs_to_jiffies(ATH10K_USB_RESET_TIMEOUT_M=
S);
> +       while (ar_usb->udev->state !=3D USB_STATE_NOTATTACHED) {
> +               if (time_after(jiffies, timeout)) {
> +                       ath10k_warn(ar, "target did not leave the bus aft=
er the reset\n");
> +                       return;
> +               }
> +               msleep(20);
> +       }
> +}
> +
>  static void ath10k_usb_hif_power_down(struct ath10k *ar)
>  {
>         ath10k_usb_flush_all(ar);
> +       ath10k_usb_reset_target(ar, true);
>  }
>
>  #ifdef CONFIG_PM
> @@ -1071,6 +1108,22 @@ static void ath10k_usb_disconnect(struct usb_inter=
face *interface)
>         ath10k_core_destroy(ar_usb->ar);
>  }
>
> +static void ath10k_usb_shutdown(struct usb_interface *interface)
> +{
> +       struct ath10k_usb *ar_usb =3D usb_get_intfdata(interface);
> +       struct ath10k *ar;
> +
> +       if (!ar_usb)
> +               return;
> +
> +       ar =3D ar_usb->ar;
> +
> +       /* a firmware left running would fail the probe after the reboot =
*/
> +       mutex_lock(&ar->conf_mutex);
> +       ath10k_usb_reset_target(ar, false);
> +       mutex_unlock(&ar->conf_mutex);
> +}
> +
>  #ifdef CONFIG_PM
>
>  static int ath10k_usb_pm_suspend(struct usb_interface *interface,
> @@ -1114,6 +1167,7 @@ static struct usb_driver ath10k_usb_driver =3D {
>         .suspend =3D ath10k_usb_pm_suspend,
>         .resume =3D ath10k_usb_pm_resume,
>         .disconnect =3D ath10k_usb_disconnect,
> +       .shutdown =3D ath10k_usb_shutdown,
>         .id_table =3D ath10k_usb_ids,
>         .supports_autosuspend =3D true,
>         .soft_unbind =3D 1,
> diff --git a/drivers/net/wireless/ath/ath10k/usb.h b/drivers/net/wireless=
/ath/ath10k/usb.h
> index 517afbd73764..47ed1bad81a6 100644
> --- a/drivers/net/wireless/ath/ath10k/usb.h
> +++ b/drivers/net/wireless/ath/ath10k/usb.h
> @@ -13,6 +13,7 @@
>  #define TX_URB_COUNT               32
>  #define RX_URB_COUNT               32
>  #define ATH10K_USB_RX_BUFFER_SIZE  4096
> +#define ATH10K_USB_RESET_TIMEOUT_MS 3000
>
>  #define ATH10K_USB_PIPE_INVALID ATH10K_USB_PIPE_MAX
>
> --
> 2.43.0
>
