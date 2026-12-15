Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332576;
	b=EFnVgq9sHE55uPs1wSgANl77uDDe8L/rf6c6/yuQmV4qYwyzcVoCf+pKHivACvYqoT2t
	 8yyeN2r0gWTmEBbmYhwWZ1tv2MBmfjsYKBzoY3EhvomZ3rGufl9pzZWh3z/frIV0mFQD2
	 L91Ty+T1PcIkmr3ysAjKnpReR3pUlfLvMPdsxDI9QvGOe9H8QhxIJbkZJ0LYYQqPm1JE5
	 L4lBCH83wAbdyEVy1/bLyAaF6GClM8ymOzWTTjaAUHqfQiEzekdnhiLSZFUYntbmM2iM6
	 huvPeVIMnS+dulAMWwqfi+VmlTzAT/IXblUwHrHwIxMkI8g+ql+jPRnGyNCfOU074rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1MlQQZ5fTurATIPS0eBNzQGIqYC1WeOWvEgPnwC/Lwg=;
	b=3AFejVZf7E6QerpstnOVqRjtovPQxjmaBfMSYiC2ycTFB70y9SqiPNyN0GfhUdyU8umR
	 /2FNqE8hktfzRqv7Gzkrqv9yMi7JYA+MyVVLEP42YOu3DVpP5o1wq2rMyAK7m7V/miT+i
	 nRqGufIvF4/xo7fn/CixeNcw5dMOFGik4c00vN9piMIncw30EpR32Mw/TAKyRLy2ChSNr
	 CsHuzFsNMBykbm+jtQzws+0viGW0ektZw6MMd8c7nB0uvzPAxAubjDFS4bNSMNf9Cx54/
	 2TupHYtcKIy1m5Z+CxX0fHNeuNgGcPoT607tez0SEUCSiSTOVYoUSyQWcUcTh8xQZFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlXQkXXG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FBYpyNVi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583AE606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 11:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlXQkXXG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FBYpyNVi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA2bD01465256
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 11:02:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1MlQQZ5fTurATIPS0eBNzQGIqYC1WeOWvEgPnwC/Lwg=; b=IlXQkXXGM4t1j9SQ
	Jsrq0bNtkIOrl5GKrmfymZghxt1sebALdQd1TSSYb4hATVYun8rRlUlte9o4jG0m
	TJ5VxuKID8aQ04035+SqIuoOW3QI9jBZyt7dRYVfqUuBxPKlU/PngA/BCXtzTYrm
	aKzuWQIvn5LHOZMC/t5rz5dgpRdWTMOkbU6C+7nQ1qadetzsaibG/0hPiKcjTCRy
	JegkgiQgYOro7QINC0CiGOuQbPFn67cW26/e9uerhV6clZptAyq9homvKGTmQFIX
	KmFYxNj/4L+9lqoo1GsWT0Pycry1eBncY4dCgK7aFdqQCth+zO7rE1UlDbvvDisk
	sdiT6g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41h8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 11:02:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a759abf35so149459385a.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 03:02:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332574; cv=none;
        d=google.com; s=arc-20260327;
        b=peP/eyh3f1/3CxEcg/dTKEXaEj9g8otAKP4u5N9RaLtRWKNLqEh3fDlE78VJwbnTe4
         JgKqmyG59oLyAgoOqIvAg+Zq8PiOg4TWLTXNWj9SZkM2FFp39LBMeXCfbefdTC5IEELW
         7feyNFWkSbaoqwvXsudNMfUirnygmG0DrAdkzNveh1zG6Rqc7NKA1wCZ2Ca5jkfgFeKc
         2+CV3n3susfXlgWCMgNRhwqTMwJznTz8Tx0NZC08iOd5qsOokI8bUDMXNTqj/AL/rlQy
         YJfhKeZEfdo1NKgTjcCk4/y+iPyLZVCsnfs7HgDPJ3wGxznX3qby4/evkcrUDY0/Fhcw
         0/GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1MlQQZ5fTurATIPS0eBNzQGIqYC1WeOWvEgPnwC/Lwg=;
        fh=B/Hax0VLoJB9W1fBCScm7AGe9OvImiOawccU3tjVmHs=;
        b=c97wtY3WB85ptbhVU3JbShDbNuGTY2UozZFcIPShXaPFqFdniLvJF3Qo417QFsK//F
         WLJDHGV/Fsch4R+7S7RPKt2ye71edxp8VmYaQAmtYROiZ119u813cUpsiNZQZAOkictY
         G6TVuLptusEIQ3wpe/w5Byou4kG7+82vbIoBsg6BFrGETxPjsWQQoAjdi+hnCJXVLFtq
         7rUOKyLOwjt7+3/ipOCQRYsg3CYLTLR7C904+lHjSWtuEeld1FE+ffFhPvXfiwE5XEwm
         5scCsoVPG3jdcVbxsvk+/WLDJSV/u3IPfNmgws4uTnix7v1sl5wFbdafFYXXVgSBJq1K
         DJPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332574; x=1797937374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1MlQQZ5fTurATIPS0eBNzQGIqYC1WeOWvEgPnwC/Lwg=;
        b=FBYpyNVieVNM0XbfG0z6/zwqnjGnVLtnX2E9TvnXbUYZ7vmqU9U+QfXc4RswhRQau2
         TBgTibpUqd53D1NdkV0khhCYlg24XpeNiYnpJ8jR1W6i69IQ2wYkh7k2EgpYPiA/bNpC
         WH+duA5yMj6SaKVs3bqi2PgVwp0/Hq118n1iajI20BzcQ/hbR6NssyvAk8ca0IolkjaK
         lmoUKmMxW5bPQQYx5qePyl2jAcGVB3HDx9B+yIy64OE5XGptEnxgQ96TNAUA7PUaI2RP
         fVfnvpNS1YoOvuhbYOlAMTrACfhHn2IFnzPOzA6P56xkeZho7E0PFenPV20CrnuTkdIe
         6G9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332574; x=1797937374;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1MlQQZ5fTurATIPS0eBNzQGIqYC1WeOWvEgPnwC/Lwg=;
        b=UDjGWOsFfmm6KalkffdjFAqviDVWkBsNiCZvlT9OdVwHqO8hZvZYwewWxKXBrHFM6z
         OsSkWQAa2pvat/R+7JUSSMr5/Ocz0iBQnznZzlP/ChpaBIoQAk+evLpHg36DufXtJIcM
         D6mAQwkeyLq+n7n9hgsSFnZLwbDB2B1OmzcHvJH6pnuqH6W1oHGkhB+6ndSECY+wqY0V
         iTfNBSXrwHOa6eTtOQy+5yYlxQcOJvXzW8E34mQeFPodlJ6icMvb7Ajluqe0EIonvh0y
         MX8fd9wgvN8IB+4nXmX7svczbXHvR4BdyUGAuSQjLz0/ddn+JPSDPcbuPpvPMQKlcgbl
         vMBQ==
X-Forwarded-Encrypted: i=1; AL+hErGLv5d5bR7WnRHILzI8p3/pC1vgf6LyPHT/RlMeMqJlwnqcM3DK5kOtxRdETfC25oe0Y5jxqaEyjOTddVplvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzoK+eXADMMXxQZmPofpAsmM8srkVF8G0cXV4nMTwyZ8uhXXi4
	E5pIZcI1gEo+nKj04J+yW7sIzrV1xddugj9VWsMsb3oydSf+EiwTmxZstjIliDzOeHqoFrIUBrk
	aWs93MJ6ZFv38tRzHlSlQAwBPYoZO/ItXE10u/PfVzOhABU9MeBAmGCQIwWsL+h3C/j5IS5KWoB
	p6GlYl5Izo4uWoJzHCtqzfl/vqe/gmnbRqAJOChGR+2wKO
X-Gm-Gg: AZFdTZeoehHz/x/XD7Lih0tiFFiu3WSzGJvFNf1H3PgVbmZ9jTGvvVCmB5qnocbdm0W
	+icyqKZx6ATq/hNpRrRuMW2d+Y5d7Ve34sGnSjKaOznnxz6JmtsUQvqjDYO083jdFsUKRg+XqmQ
	KRnZDV8qyxlHGAWSKFkZ8g4HjL1U3yeXLsdbHy81HXdwLybLyyb9o1Mq6y6H+Fuua0FzJTuryMF
	/QYonbyBz4k0JQzhCU02dfOBtGsY3RiHJhyU6caCD0NAsKeR3/WdB/ubXoZIRpkhub8tqjNWEml
	kJqwDqlHt3F0Zq35ThQOG6GdORIBkfQATmgzABQ=
X-Received: by 2002:a05:620a:40d2:b0:949:7c8c:54d1 with SMTP id af79cd13be357-94b003e5c9dmr1887059085a.52.1797332574237;
        Tue, 15 Dec 2026 03:02:54 -0800 (PST)
X-Received: by 2002:a05:620a:40d2:b0:949:7c8c:54d1 with SMTP id
 af79cd13be357-94b003e5c9dmr1887049485a.52.1797332573378; Tue, 15 Dec 2026
 03:02:53 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-4-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-4-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:02:42 +0100
X-Gm-Features: Aa3M54o5yFbxxeE4zMt9lhD6cuTEFJ3nLCMZNW7cn72lK8ZsTDfoJ34jZZ5XUcs
Message-ID: <CAFEp6-1eT=9jfkxUqEGVe-nTbqts3oQCnz=H7rUaHMp_yvQWpg@mail.gmail.com>
Subject: Re: [PATCH ath-next 3/6] wifi: ath10k: usb: start the firmware only once
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211e5f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=jXTV2P7dOH58MDJuLy4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: xX7gIS0wR3JXQYTY0RZPSr-y3DnmPICz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfXyiIIoklijk4i
 Lbyi6shaYGsz9SIX8kcEWKraiIbXRwgbr/0KbGdns6AWtjUVXvvbHZXSJj8AWq8My18JOY/G1uI
 b+fM1R8oq7PG4ZwAD+iZwtlTI1jqSE5C1cAIeriXr0Pp2WbdpHefZrJ+2ySqx4l/vSVbxO11+Si
 SiSvawBbpfDeiHpst48HPAs0PLyQrxlrkZkXBJGFUCn4EGLKL6f5SzR6gG4E/N2qaa00ja4YV1Z
 IoG59TN4wWltEO/qAyhHkUrIl6AMxcPPFRwgZNb8LRDPbV8Wil6LKu7fK3j6D48HEBURJ41UsMV
 Zdthann6CAVCIMWWeaq/6BIrPWrDnDmWnJyOounOoudOnjyV+d5JO3Tb+Df9ptrfzpfj2SOba3x
 LB617eHVpsbKIyQ/FpjzTvMsyXFa9aViFt5SofzaEiQf1uhHF88D3G6LiCp/BbmYcQHHt1BMykT
 uejyWYMdUP2LME+hL6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX+6sngKYUrHI8
 LvfGEjLAdnIE5Ys0lF2YB4zIPeRl4eP+G3rrKf1MMD+KPk6ty/GX4B956l74mc4E2+PcQh925f+
 Qe5e1YjjuNDb9j9HglXCtrAfcQx0ZBA=
X-Proofpoint-GUID: xX7gIS0wR3JXQYTY0RZPSr-y3DnmPICz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150043

On Sat, Nov 14, 2026 at 10:09=E2=80=AFAM Tomas Paukrt <tomaspaukrt@email.cz=
> wrote:
>
> The ath10k core starts the firmware during the registration to read the
> capabilities and again whenever the interface is brought up. A QCA9377
> USB target cannot do that. The running firmware does not accept BMI
> commands and only a cold reset brings the target back to the boot
> loader, but the reset makes it leave the bus and enumerate again as a
> new device. A warm reset keeps it on the bus, but the OTP program hangs
> when it is executed again.
>
> Add start_once to struct ath10k_bus_params. The firmware started during
> the registration is then kept running until the device is unregistered.
> It is not suspended before it is stopped, because a suspended target
> ignores the reset.
>
> Set start_once for USB and reset the target in power_down. Wait for the
> disconnect, otherwise a driver loaded right after the unload binds to
> the stale device and fails to probe it. As the firmware cannot be
> restarted in place, reset the target also on a firmware crash and when
> the interface fails to start, and let the device be probed again. The
> same applies to a failure during the registration. Refuse the UTF mode
> for the same reason and reset the target on shutdown, so that the
> firmware does not keep running across a reboot.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
> ---
>  drivers/net/wireless/ath/ath10k/core.c     | 35 +++++++++++++-
>  drivers/net/wireless/ath/ath10k/core.h     |  5 ++
>  drivers/net/wireless/ath/ath10k/hw.h       |  1 +
>  drivers/net/wireless/ath/ath10k/mac.c      | 12 +++--
>  drivers/net/wireless/ath/ath10k/testmode.c |  6 +++
>  drivers/net/wireless/ath/ath10k/usb.c      | 55 ++++++++++++++++++++++
>  drivers/net/wireless/ath/ath10k/usb.h      |  1 +
>  7 files changed, 111 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index 7c2939cbde5f..0741b7ee073c 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2603,6 +2603,12 @@ static void ath10k_core_restart(struct work_struct=
 *work)
>
>         switch (ar->state) {
>         case ATH10K_STATE_ON:
> +               if (ar->bus_param.start_once) {

I would prefer an explicit ath10k_is_usb_bus(ar) helper instead. This
would also avoid adding yet another parameter to struct
ath10k_bus_params for something which is really only useful for usb.

> +                       ar->state =3D ATH10K_STATE_WEDGED;
> +                       ath10k_warn(ar, "firmware cannot be restarted, re=
setting the target\n");
> +                       ath10k_hif_power_down(ar);
> +                       break;
> +               }
>                 ar->state =3D ATH10K_STATE_RESTARTING;
>                 ath10k_halt(ar);
>                 ath10k_scan_finish(ar);
> @@ -2982,6 +2988,10 @@ int ath10k_core_start(struct ath10k *ar, enum ath1=
0k_firmware_mode mode,
>
>         lockdep_assert_held(&ar->conf_mutex);
>
> +       /* the firmware started during the registration is still running =
*/
> +       if (ar->bus_param.start_once && ar->state !=3D ATH10K_STATE_OFF)
> +               return 0;
> +
>         clear_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
>
>         ar->running_fw =3D fw;
> @@ -3333,7 +3343,8 @@ void ath10k_core_stop(struct ath10k *ar)
>
>         /* try to suspend target */
>         if (ar->state !=3D ATH10K_STATE_RESTARTING &&
> -           ar->state !=3D ATH10K_STATE_UTF)
> +           ar->state !=3D ATH10K_STATE_UTF &&
> +           !ar->bus_param.start_once)
>                 ath10k_wait_for_suspend(ar, WMI_PDEV_SUSPEND_AND_DISABLE_=
INTR);
>
>         ath10k_hif_stop(ar);
> @@ -3345,6 +3356,18 @@ void ath10k_core_stop(struct ath10k *ar)
>  }
>  EXPORT_SYMBOL(ath10k_core_stop);
>
> +static void ath10k_core_stop_once(struct ath10k *ar)
> +{
> +       if (!ar->bus_param.start_once)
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
> @@ -3479,6 +3502,13 @@ static int ath10k_core_probe_fw(struct ath10k *ar)
>         }
>
>         ath10k_debug_print_boot_info(ar);
> +
> +       /* keep the firmware running if it cannot be started a second tim=
e */
> +       if (ar->bus_param.start_once) {
> +               mutex_unlock(&ar->conf_mutex);
> +               return 0;
> +       }
> +
>         ath10k_core_stop(ar);
>
>         mutex_unlock(&ar->conf_mutex);
> @@ -3564,6 +3594,7 @@ static void ath10k_core_register_work(struct work_s=
truct *work)
>  err_unregister_mac:
>         ath10k_mac_unregister(ar);
>  err_release_fw:
> +       ath10k_core_stop_once(ar);
>         ath10k_core_free_firmware_files(ar);
>  err:
>         /* TODO: It's probably a good idea to release device from the dri=
ver
> @@ -3605,6 +3636,8 @@ void ath10k_core_unregister(struct ath10k *ar)
>          */
>         ath10k_mac_unregister(ar);
>
> +       ath10k_core_stop_once(ar);

It's not entirely clear why we need this here, maybe a small comment
would be helpful.

> +
>         ath10k_testmode_destroy(ar);
>
>         ath10k_core_free_firmware_files(ar);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index dfee432615eb..7a09244bb3f2 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1006,6 +1006,11 @@ struct ath10k_bus_params {
>         enum ath10k_dev_type dev_type;
>         bool link_can_suspend;
>         bool hl_msdu_ids;
> +
> +       /* The target cannot be reset without leaving the bus, so the fir=
mware
> +        * is kept running from the registration to the unregistration.
> +        */
> +       bool start_once;
>  };
>
>  struct ath10k {
> diff --git a/drivers/net/wireless/ath/ath10k/hw.h b/drivers/net/wireless/=
ath/ath10k/hw.h
> index cd468b24bd33..6196a11b77d1 100644
> --- a/drivers/net/wireless/ath/ath10k/hw.h
> +++ b/drivers/net/wireless/ath/ath10k/hw.h
> @@ -900,6 +900,7 @@ ath10k_is_rssi_enable(struct ath10k_hw_params *hw,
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
> index 8e604697d6c2..65452eb258b5 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -4819,8 +4819,12 @@ void ath10k_halt(struct ath10k *ar)
>         ath10k_scan_finish(ar);
>         ath10k_peer_cleanup_all(ar);
>         ath10k_stop_radar_confirmation(ar);
> -       ath10k_core_stop(ar);
> -       ath10k_hif_power_down(ar);
> +
> +       /* stop the firmware unless it can be started only once */
> +       if (!ar->bus_param.start_once) {
> +               ath10k_core_stop(ar);
> +               ath10k_hif_power_down(ar);
> +       }
>
>         spin_lock_bh(&ar->data_lock);
>         list_for_each_entry(arvif, &ar->arvifs, list)
> @@ -5381,7 +5385,9 @@ static int ath10k_start(struct ieee80211_hw *hw)
>         return 0;
>
>  err_core_stop:
> -       ath10k_core_stop(ar);
> +       /* stop the firmware unless it can be started only once */
> +       if (!ar->bus_param.start_once)
> +               ath10k_core_stop(ar);
>
>  err_power_down:
>         ath10k_hif_power_down(ar);
> diff --git a/drivers/net/wireless/ath/ath10k/testmode.c b/drivers/net/wir=
eless/ath/ath10k/testmode.c
> index 282ae6e20c8e..10ebf3c1ccbd 100644
> --- a/drivers/net/wireless/ath/ath10k/testmode.c
> +++ b/drivers/net/wireless/ath/ath10k/testmode.c
> @@ -353,6 +353,12 @@ static int ath10k_tm_cmd_utf_start(struct ath10k *ar=
, struct nlattr *tb[])
>                 goto err;
>         }
>
> +       /* the running firmware cannot be replaced by the UTF firmware */
> +       if (ar->bus_param.start_once) {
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
> index c1ba30a1437d..71de38111c5e 100644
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
> @@ -1037,6 +1074,7 @@ static int ath10k_usb_probe(struct usb_interface *i=
nterface,
>         /* TODO: don't know yet how to get chip_id with USB */
>         bus_params.chip_id =3D 0;
>         bus_params.hl_msdu_ids =3D true;
> +       bus_params.start_once =3D true;
>         ret =3D ath10k_core_register(ar, &bus_params);
>         if (ret) {
>                 ath10k_warn(ar, "failed to register driver core: %d\n", r=
et);
> @@ -1071,6 +1109,22 @@ static void ath10k_usb_disconnect(struct usb_inter=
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
> @@ -1114,6 +1168,7 @@ static struct usb_driver ath10k_usb_driver =3D {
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
>
