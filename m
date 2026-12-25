Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798239049;
	b=lcNhWaMmjMipdOV+kbh9KEn/wme6Zeb10Td7qfRUDSOsz6FLnZnqOZmYbSy+MkMFT2YP
	 ALhD/oDj52ko0YAuXBKq+Wgt9LrGK2ErwxkOr2AjcNrxwvI/zooJ7UnI3Tl3FO9fj9CkH
	 dYwXDpSqYrIKk5Y/N503VBQPu93TZmS1uatuZr+xAtnvQUbpYWQVzBgZfk76CjfZ0FQrN
	 84Mp42LhcaxLP21SzohUPFMc1apu+I2tRu+Oz8LVIbSCJtC3VmgPNKZ2Yujs4d205JEml
	 XrIA8MpdBj5HFpvHAwY2Y+uHWyTKVfpEsz0kFXGi6BKM+TtqnRyuKVbyA4rk61uc5Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GR8+z7nYfDznA3F5Zwza2MHel8JVFgwbOQl+lhjFCoc=;
	b=T3g2L0GAv2y5OwuZ5/TCc52/WlxF8fnc/Gga73u0IMSVhHyHqeXt/4YK+yQBpWLlG8C9
	 8cmbXpjSOQrLESAcU3aUiQhZPscCPUlv5ADOMS7FOuqqb05eafHUCymVvpG2ycIShmzFc
	 CYedKhk9Go+hRiNmqvOc9gvMR72uBgkYv3mo47L9yUXOcsDlRxJlum4GOBa6FjREJDVD/
	 NdgJqnkyRoXcSffP98D1njnAkzZjiazF/D5Ci7cKPqKRIhWv/4mDHtUEqH1G/JjCQeG8g
	 qB/uEpeSgDD7u5y2JMAon+mfnj1UUv+AwnZXHsVRuuxCwUHHFJIPx+62UTUhGu61frQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B85L0iE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75850606A329
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 22:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75850606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B85L0iE4
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c5aa85545eso2555081e87.3
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 14:50:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798239047; cv=none;
        d=google.com; s=arc-20260327;
        b=QBqi3m8gXmhUeje6sjDHUACxfYOdWtHMzlAcRKRQM+D8tjrJlX5ejszyKrwuvOy08D
         dxu+5wovRLVcG40tA5BZhudyoMmERAwoySNLYX/4pzIzdhM3IzNRV+sXc3kEHf4XU6fO
         rajjfvTcut1sBdysICaCuL6hBMwEtUnZz8bzCpj8TgWhpVs3nR8H9b3k3zgOoziaTIOL
         1R6oQ7blsxOP8UwLsPogYuvuu+O66pi4eb7BbgBIOQ0PT6KAI26Qv7xo5SyCcJMtVo7n
         wr4PKFgznjL0JwuzcgYXyAihizjqbxu8ciXRqnO9eqxLvzdb+XBdaDMmYW81xSMKi/0G
         TFZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GR8+z7nYfDznA3F5Zwza2MHel8JVFgwbOQl+lhjFCoc=;
        fh=zFCB9yj6tbPtiNOgT9n/qK9LnQKfgtX1AWhCxXtoerY=;
        b=AUY/3hIcsz6+CHBE62GC0xTIHhd+OZLhLoXLPdWkJWhdsmNbjVxCY+a8Q9CKK/659N
         8SPlmjfgAi5Vp3gMQ3vrQ2uqMf8wNBtbJ0E4ELxqpbQcjei+c+44Uis1MqF7Zo+RyaJ1
         dKJagabpyUA0dFhXF/a8oO8WHQz2vQTVu2cgq7W1TxbLBJ6kuCg8EhOnTVTEGs8h8P3O
         Wq4FwWlPIEbfD7ggJTOoxfzxkRSZhHvojDqsazRMVMSQq4VsDFdaFzPT35aAdiSM9Gd5
         yFY7e0uOk9jI6Y+JfUWxifTHRTgiYu2CHrebOtGRF4C5aIqoHUbH5QnhUSliscSs9JIr
         tYQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798239047; x=1798843847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GR8+z7nYfDznA3F5Zwza2MHel8JVFgwbOQl+lhjFCoc=;
        b=B85L0iE45ACOrxbGEVYe8TC2Ha6Gp2Oso0MNRX9uVoBd5YVhqBev14UfXJuL2PbS6W
         ghkO/3EdSBw2AsmcK8us0gNhcAPX/wLo2jWOrj+9tTdQlPOk7vdRvLPU7b8ym9fhnABL
         mA5FCKDz4wGJ2XZ06h44c4kWQ7jVp/HbpsCcB3/QhLZFRZIXFok449LyIfgizrpjFY9O
         W8TjD9kozeqodaEsJs1cms4C0rTKdfQ29AMRd8a6QeqQFQMBaVZROAaNlVxjgz7FPeDH
         7r1R2XaHiLVungdwY+P6nOVVa4PTd7rUTBZq++Z06UHwqjKRhLcGNgrjOerMdl9DSkB2
         5YLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798239047; x=1798843847;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GR8+z7nYfDznA3F5Zwza2MHel8JVFgwbOQl+lhjFCoc=;
        b=lwc4YGplEV+kTmUNMLuqidUlrr3xngKEoU8vzWYufH2If9GDlfbbq/XPlar+5xcokj
         MBeeSRHpXh5jV2jCBtgCqwXEDAPEyJv52qTHsOQYIQfHn6bNnsHd+GgGm3d6Lm/szkPt
         wP83LdrZ9+eQ0qCyIfwj7YsfvwsXG716pbb+SLz1SfxC3Tf2OxPdgEjV3RF/iDZhufBc
         IhkuWfy+tZoF5ORIAsHJ+tmmuFxXUN06BcM9PXWUdiSzlIDv62Hjzb/8oYonYdpyXFro
         jkdKp1/RsuUHWCRR711eDBbCNDf25dyuqX2Gz7RrNiO+qKEctHSU3COiRRZgjVemeb6h
         B8mw==
X-Gm-Message-State: AB4q+uFW2uR+VNzlqLKGUb5uv96CRmQek83IwWq81L07Uca4YNOo7WqJ
	rURcSptnSE9t3k6y/KY+LeJfG/hlk5a5pyg0NTdIcg4x1ECknggqWvdBuYW0nAA1Pj+NgD5urkw
	OPOrobQJwMvqXoUIfi3qUQofkwtD8OQLvPlS7q4Q=
X-Gm-Gg: AZFdTZddlUtQX4gh6m1mmRT0nDJC0cDOJ8xSkHmsWjN6uvbHpIVxCmNxZcHKwSQK+sh
	qoKXPBreoeL5TnpABT2V0GHf7d01q7wb3tKUtEfavqfJbQLL/4C6/mFSMMjMgc1NGE6b2uBzqdI
	tw/X9SV1yDpXaue2Rx50DvA9jrF6EqI9PII8lTjJ0nCODaAH5lDT6iOZAHrYECZJJ4LA/LCk/BP
	yyXFYiuk4ch/tK0eR0AoS7w6+6csJ4gi7bvclcsuBwlATYrj85duc9itzZKxgl2yt2KviEJQ80z
	eJXjxOS/MjBxKGyvLjl0KiozjPdyhT+t0dEZqg2ZU2rRusSIAzXtc1Dr4BOfqoKEjomYlrXknJ3
	XvJzjg3P5glFoggiu+vyPOlYd41qWA/iAAunCLyHLPN5vpOpyXIY8PP0mmvYWUrlOCWjXqKQ9l9
	s+2XV66j2n3TXH
X-Received: by 2002:a05:6512:33c8:b0:5c5:52d9:e36b with SMTP id
 2adb3069b0e04-5c5a3ae57c7mr2885431e87.3.1798239047445; Fri, 25 Dec 2026
 14:50:47 -0800 (PST)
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
In-Reply-To: <CACzZ0QGL-Pr8Mj_JqACgLUexVCw4cms1ysJZz1L+sUypFYnhuw@mail.gmail.com>
From: =?UTF-8?B?Sm9zdcOpIFJpdmFz?= <rivasjosue3242@gmail.com>
Date: Fri, 25 Dec 2026 16:50:35 -0600
X-Gm-Features: Aa3M54pt5WwZamFdv8pkHxelijfLlS3ldpcchnqS-u4h2FixOylWunFnovmn2Oc
Message-ID: <CACzZ0QH9uxpy+GRFEo_-qqupDB0e1wZ7qj_K6Tjw+5neCEiDFQ@mail.gmail.com>
Subject: Re: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops sharply
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

One correction: the tests after the firmware update were run on kernel
7.3.11-300.fc45.x86_64, not 7.3.10.

El vie, 25 dic 2026 a la(s) 4:48=E2=80=AFp.m., Josu=C3=A9 Rivas
(rivasjosue3242@gmail.com) escribi=C3=B3:
>
> Hi Ping-Ke,
>
> Thank you. I installed rtw8852b_fw-2.bin from linux-firmware, and the
> kernel log confirms it:
>
> Firmware version 0.29.29.19 (b65396df)
> Firmware element BB version: 00 28 00 00
> Firmware element radio A version: 00 32 00 00
> Firmware element TXPWR version: 00 43 00 00
>
> Results on 5 GHz (5260 MHz, 80 MHz):
>
> - Download: about 81, 94 and 128 Mbps
> - Upload: 202 Mbps
> - signal: -42 to -43 dBm
> - rx bitrate: 325.0 MBit/s VHT-MCS 7 80MHz short GI VHT-NSS 1
> - tx bitrate: 433.3 MBit/s VHT-MCS 9 80MHz short GI VHT-NSS 1
>
> The rx bitrate stayed stable in the samples I took, so this looks
> better. However, download speed is still variable and below the
> 170-200 Mbps I expect.
>
> Please tell me if you need logs or other tests.
>
> Thanks,
> cofue
>
> El vie, 25 dic 2026 a la(s) 1:00=E2=80=AFa.m., Ping-Ke Shih
> (pkshih@realtek.com) escribi=C3=B3:
> >
> > Josu=C3=A9 Rivas <rivasjosue3242@gmail.com> wrote:
> > > Hello,
> > >
> > > On an HP Laptop 15-fc0xxx with a Realtek RTL8852BE-VS, download speed
> > > on 5 GHz reaches 170-190 Mbps and then drops sharply, sometimes below
> > > 50 Mbps. On the same laptop Windows 11 gets 200 Mbps, and a phone on
> > > the same network gets 180 Mbps.
> > >
> > > Hardware: RTL8852BE-VS [10ec:b85b], subsystem [103c:88e6], RFE 41
> > > Kernel: 7.3.10-300.fc45.x86_64 (7.2.11-300.fc45 is also affected)
> > > Firmware: 0.29.29.19
> >
> > Please update the firmware from linux-firmware repository.
> >
> > I sent another 0.29.29.19 with rollback parameters including radio A fr=
om
> > 0x44 back to 0x32 (check the version by kernel log).
> >
> > Ping-Ke
