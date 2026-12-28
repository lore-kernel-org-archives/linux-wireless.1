Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798439106;
	b=rKw36AgWMA2TT25F05lGaRvSDhAOJwF9NBggRyEGbI16syBvCoEFzFBC3lqxuK4nL2CE
	 1AUY/vZVXCXbIv62FdmzuX8hv68Xf4uBftXxa0zE25YK55GNbyztS9cy2jFdEUUgzqL21
	 y88EVdHyzlFlC5yob6E2c1IEXlHRHmKA5Q5HMiRybQ6GVMR4uL/NdbRjxxja2dxuoU4XE
	 iiyjmETPAlEgsYT9tXrtdlHMgcxeUAYmjT6Kng7XX6MtdB0/oP6nfKxvwVSzxgpt/15Co
	 umqLmNVR7JN/lg1OmlWi08C7S8khfInaHuR6t+fU8zhqoEP0j3RjmkkLlJTuNlPJ3lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2w0OsYynPOuf0yc+Aj6V9HNl97HCJ+HONlpOFYJP5P8=;
	b=LO9kTwHNulnS+8UUNC/62bNU6G8kcF7WkWzTCuY6qdC5NCnX4DprLZiqa5HAPrbS8DRh
	 SRvPHlFEeNFr4rzfNj5IzoBedV6kA/xFb1I7oy29oaURWqwuh2rdm0879cmQ122NzoH+H
	 +/DZ3am4opuqKlANB927MjSIsDQWfrVkc5PRzspxIGiuxmZDD+di/pg27jfT3SAJpHivq
	 okLrL0YVhUEtLkyJmmmbfQyPbg6s0GJ6eUBI7MjzGZ+IePpWbCRqIVXzcU7WnTL7VYze7
	 Pk4Vh1VOsC1gtQj+tGh6R0RphOTcz4KmBhAgOD5YDNARLq3zdYTxnISdbx6XzfnUnqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqIsquw+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F12606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 06:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqIsquw+
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5aefeaf05so3696271e87.3
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 22:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798439105; cv=none;
        d=google.com; s=arc-20260327;
        b=GHCdfeRDwQm/iXqcN/IOUdjs52zfAZK/LE34U3Tu2Pyt96N0mjcQ0XVrhI/8FdF57y
         rQAXhNNBKxCD3pTaI2RpGFX7aPqYyU77F5fgJYxdM6BqDgWwoUG27ERID1RwGJ5TFWJK
         farCKrexhCp0aogR1j7GQ7TmwrSIs62RpaCYzk8lPQa/qo7I6deSwG5IcwKlPlN6TD6a
         OrVOhBAXdZ6BR94DjIXelUNfLDqMGc9YkTpflXs0RA6PcRU6H3GbA/F1Ta/1ZUGft81t
         OBN3YCMWXJY25Ja92KyfBL+vGA+xlGnW/p9F60eMWvtjmsqDwF9Jt3umFt+SSxDknwG9
         S1PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2w0OsYynPOuf0yc+Aj6V9HNl97HCJ+HONlpOFYJP5P8=;
        fh=zFCB9yj6tbPtiNOgT9n/qK9LnQKfgtX1AWhCxXtoerY=;
        b=mFhVNhE+5QaN4Fy2qdzhlolYG6Z6AY2PE3GW+R8M8a3uPM8nCBnPoxTuss16Yzg5z3
         rqId0puM/Cat97UbPm1sGfB4wL6yrxMSpO6m7oRWxsNIj1MFtmsEr9+i/nJkflqWsZI2
         22EHX6EDsu4BUxa4/xDj0M8O5ls0nAsKA9EV2U+gxpx2zPkcNa/S2VmMDgoCkcq+YMOk
         tiPazE9vQ3z2mteTOQlvvoYfOkYbK7vOa5wzCkq61pDnK5soZVcRyU1e01WqIjBvBkZD
         vguiYqsB1wW2vRL8CEygWtxmKCbFpxmygZ/nQFg+nXEazIJUTl1jkBX46Jfaaqe+VNSF
         g4sQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798439105; x=1799043905; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2w0OsYynPOuf0yc+Aj6V9HNl97HCJ+HONlpOFYJP5P8=;
        b=fqIsquw+DeAc2yz3z8heXlnSEbSr0OUSSePj4mzWWTdPp1RLYF4FWPivPPSBdbgWOP
         ULGM3ymbudDShQbnA3+UiPAuoH4ZdTxWIZWMPMivPtnUIudVJUwv0r8alnsykDWuAYR4
         6prygbXTvnNZMlLCijAy171k7O9eIbIirXXDq4gEsfxtF84Vtm5L1DltQC1TQ80uyix7
         RBpT3pamGJX3QTh7hXzz01Knfeqswj8QDLnuSFzNchsOHljdWabtFwYvJn7kJeCkZ24q
         howQkRPPo2FsAnQ7i6YGYw4nC8QrloMaxJhYUHeO1v57teSjqmR9AXR1kpvw2ONLIzDt
         4B6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439105; x=1799043905;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2w0OsYynPOuf0yc+Aj6V9HNl97HCJ+HONlpOFYJP5P8=;
        b=lfzDXieFLt9mW6zQ/I4nhdyNHpybu+28u55lzdIW3HzADcaFOUCrb3jYfHDlOcBga9
         37tozOQHWXFxPwbowSR3uwpfl9OyBIq0XvbVLZgXNXb0q778HyRw0SxblpaEC/gpvp8n
         6xVithBOQLrl87q/Z7ALJi8q5Ao7jMZrPueHcSIbg8j0ccXG1flbh4h8pza/oihVxJSg
         rKGnSg9sJL233EjPdhWbywIHBnYBJY1fNFvNh32ufLaGu08F0duGUSno/ZCu9NpQFMlt
         bgvsSQGATCnitF+K34oO4mL6YfgPHvzHMbydZRlZvly6QZJJzKztHldttpHDfTarYOwJ
         oGxg==
X-Gm-Message-State: AB4q+uHh+DppRnCx6TtaVlZXtcbMo/h72EksX3hd0vejDh6Y/d+/1FkO
	Zaf+qIFqaZF9DthJsQLilFTUZ17ZzJTNABE7xRDvIorKwt0HrE3D/yZiIcAWCZhGtVCjnweqsGx
	03K00SC9zP6VcGjRF9/rhW0VeD0+gmd54Fdi59+M=
X-Gm-Gg: AZFdTZegsHCxFhvLww/3H5bKwuHA7i+Z8Nr9MFGHd6Iwt6FbCPPAsIv1oLmIdFwsFte
	PekdIgI4nvDkJLzUNZZ8mqrrKGPhFZt3r2qwme9zVBv1TZZGThp5dZ/dCBx/WaDBDNR81efS3Cg
	Fxh7RwAoBfCfkjHdnq5gFxiAT2SkWvtZMd1bXmANKwodaE3N+b1jXCFsVSqw1EiHzYSVfhDPB/d
	+9hAKh1pTzXuhOEHfi3HJ4X0ZwFX7+jKzJ72YcLiQS5law/8LF7W/ntz3J1a/roTNLpXSG+QUZA
	YwBu7sMXrZUJE7LaSWo4oq+aO79ZVP+3OkJ3Bwu89qhh8pnyRbaplUKCnEVtn9/Nam42Jm8nUNS
	VHWm/6rrVNPtOuR2ETzhLQemy6Jt/WmhJUIUbvlp0kbn2Z0+lLMAASZhkGa2SshfTzRzWnn0bYZ
	8weugWR9upmpTQ0G8H4ub7pHx1VphAPQ7wcg==
X-Received: by 2002:a05:6512:3042:b0:5c5:57f7:ca75 with SMTP id
 2adb3069b0e04-5c5a3d2ca3bmr3745725e87.65.1798439104382; Sun, 27 Dec 2026
 22:25:04 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CACzZ0QFPsm1Zh3jHBo8Fmt0XzH0c4zc4iuabRx91-1oYneyONQ@mail.gmail.com>
 <ef15a00f38ef4e51bc742faaaa8ffe8f@realtek.com> <CACzZ0QGL-Pr8Mj_JqACgLUexVCw4cms1ysJZz1L+sUypFYnhuw@mail.gmail.com>
 <6e04766e45714dbf884e6d8a9765fb94@realtek.com>
In-Reply-To: <6e04766e45714dbf884e6d8a9765fb94@realtek.com>
From: =?UTF-8?B?Sm9zdcOpIFJpdmFz?= <rivasjosue3242@gmail.com>
Date: Mon, 28 Dec 2026 00:24:52 -0600
X-Gm-Features: Aa3M54rcBCkGtrMu437GKxt0p0wVxtG1aQlsLwFenRzJLkr8sKOLddU94BzFb1c
Message-ID: <CACzZ0QGj1eP_rZGCbSNDrwMqMrOZvJTOFnh2EabrK+KBaGr-+A@mail.gmail.com>
Subject: Re: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops sharply
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

I tested both antennas.

Antenna B (0x2 0x2): much better.
First run: 200, 79, 97, 165, 149 and 108 Mbps.
Second run, later: 199, 199.8, 200.9, 199.9 and 195.9 Mbps.

The second run matches the speed I expect.

Antenna A (0x1 0x1): the laptop often cannot connect, and when it
does, it disconnects after a short time.

Is there a proper way to make antenna B the default for this hardware?
Please tell me if you need logs from either case.

Thanks,
cofue

El dom, 27 dic 2026 a la(s) 8:58=E2=80=AFp.m., Ping-Ke Shih
(pkshih@realtek.com) escribi=C3=B3:
>
> Josu=C3=A9 Rivas <rivasjosue3242@gmail.com> wrote:
> > Hi Ping-Ke,
> >
> > Thank you. I installed rtw8852b_fw-2.bin from linux-firmware, and the
> > kernel log confirms it:
> >
> > Firmware version 0.29.29.19 (b65396df)
> > Firmware element BB version: 00 28 00 00
> > Firmware element radio A version: 00 32 00 00
> > Firmware element TXPWR version: 00 43 00 00
> >
> > Results on 5 GHz (5260 MHz, 80 MHz):
> >
> > - Download: about 81, 94 and 128 Mbps
> > - Upload: 202 Mbps
> > - signal: -42 to -43 dBm
> > - rx bitrate: 325.0 MBit/s VHT-MCS 7 80MHz short GI VHT-NSS 1
> > - tx bitrate: 433.3 MBit/s VHT-MCS 9 80MHz short GI VHT-NSS 1
>
> The PHY rates looks not bad.
>
> >
> > The rx bitrate stayed stable in the samples I took, so this looks
> > better. However, download speed is still variable and below the
> > 170-200 Mbps I expect.
>
> Since RTL8852BE-VS can enable antenna diversity, which switches
> antenna dynamically to choose the antenna with better signal, but
> this might cause unstable or wrong choice.
>
> Using iw to fix the antenna when interface is down:
>
> Fix to antenna B: (prefer)
>   sudo iw wlan0 set antenna 0x2 0x2
>
> Fix to antenna A:
>   sudo iw wlan0 set antenna 0x1 0x1
>
> Test each of them to see which one would be better.
>
> Ping-Ke
>
