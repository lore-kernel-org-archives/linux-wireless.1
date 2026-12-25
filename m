Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798238894;
	b=IqMAkwHyrWmbU+XStfLUlwIL72vykUKu7CffOroBrDs75Ux3OtNt7OWR6fnTVWw+Cx0Z
	 Efze6Gy9GzYa7GGJ8OA7c0Nrv2S6RhutE5n64KT40D0rR1a6RjOSLLZjNG/cSIVamkQcM
	 qXs+2c4g5L23IR3WhK6ThLZukp2wIjHFCjIqQTVkm2nYSRqIYXVsXndbE4gZDRqecZtaP
	 0CasMyhV/kaH/3haZmxqheNb9YVWhOzAuXSWKRF9EyZ3naGHXYnUIg5EybL1SsYZh0fAJ
	 oaoft4ysyvt+k7yDndDT2qJMJBSSEAjaKiQsptXoEIpewCtE3JI1KcDMvsqESY0GEtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fA6EOxn1O6xAu/AG/TW4ZpBwOtdB8vy1dkvHH8gpwD4=;
	b=mOv6c+25HhVJ5Cu4quEh6SKg/n1FdqSZoOaOKunZnrB03igH8ggVS55Kt93x1XWwnYgv
	 DO1NdsJeq0utglliOOAvT8dzQTHSC4DtyF6wzLmragQXPr5deGit6wbdEjWROh7chHCCy
	 ynlOSMFfXycJarKxaxS3UyaTGrzm9MvodRURRghUSxngdI+vmkLsEKPZ9spODX1YgQ/e1
	 lsWJm4+3n0G/ImwLtRTwo3FQiZQhYc0cvWcp192L4ekdokku/euktrLFAYMckLJEIL8HA
	 JtyYJFapRh7vKG3CV1tlA6/rRp9W+wvRtXS/wGzhIq3LFBG2XWTXY8rAu9JJpyYZZgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dlEgodH/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292DD606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 22:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlEgodH/
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c3506ec257so22922801fa.2
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 14:48:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798238892; cv=none;
        d=google.com; s=arc-20260327;
        b=XOpQRk7bjqePcQsX8WcVPytX++1EMUzRMOO0t+qfsR0vb5KtQCMqE1QvtW33rQiFap
         tAlRN9TECT0ZU1bP84Xtq/B804K4YETEcEjCaXL3USfynevAos7WdLGEKZaGmH/4wI0N
         ZN4Hzq2Fdm3AFGejTz0M2a5ajSGMD9Eyjpoj+Fh3aqZDZxKQaE/PwwB6kqjZAYQbciYa
         xVeamBky/CBQSXq90mT0F9K01gpiIQ1JFGOkEOTV8uRh490Lw3I8Jvt9qDhgFiFGGubh
         pG+E+FMfu+6psn/x6evS4vHWxcrrtz1HnmgR+6JKCRVM26NChurq9cSHMHrtWKhMlxp0
         DGsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fA6EOxn1O6xAu/AG/TW4ZpBwOtdB8vy1dkvHH8gpwD4=;
        fh=zFCB9yj6tbPtiNOgT9n/qK9LnQKfgtX1AWhCxXtoerY=;
        b=hkzBpSyWjVsMTg8gKO+43XyOwI5fHBjDt3ETCc9Vsk6GfUsCikGQXM0eMtUfB/+Yn3
         wyioYV+P7IzZvVNWMou0caqOgXQgq8cqG6/0OFbJD8mq55FlGrmlfsoQRJ4VM/jk0IEr
         s0TE5Bcbdk3/nvJqWT27ypLQw1MFDz4ekAYBW882/NmTtQCWkV13Lw2EzI7A5z06HP3E
         yejCdTn0/4eVkuIjbbkAxcVzi8rqeZeMO7lGw5fc59mmpCwE3+SUtbK+mefSheHWPL5s
         3ffJqoGQe69jdC+CvV/gEuBbGcSpWbn3sNlVh8cKjxjW4cHryLdJd27pZB2ySCDoO5l0
         5JLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238892; x=1798843692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fA6EOxn1O6xAu/AG/TW4ZpBwOtdB8vy1dkvHH8gpwD4=;
        b=dlEgodH/4RUUMOvI28vwNCyFfuONpdgc9z56xh1L0+U3T14EWUs/RM52yX8/DmnAf3
         EFoq1bi5QuRxBJnIOQYWMR58IYe+1ANV88upGIbU7TpBxx+p7gV27+V2UhSfJY4fBjjt
         G5QIDtqdR/sIH4M0pOJIz5L0piS3YqeE34uUbWwYyg7RJvJusLt8he+4Uk2paSW28yrx
         7MxGwys1J5CPDlSMEJkAouPX+VAQVPaIuQi+0yhhZpiMJTEtlCkY0CL9XMAmJxDkpSRa
         w/rsyvTj8Aea80vqPSfqz7W62OfcpBzEIzyl9T8xbYnZ/sE80FfFoq7Q1fg6GND9SEZP
         w5Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238892; x=1798843692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fA6EOxn1O6xAu/AG/TW4ZpBwOtdB8vy1dkvHH8gpwD4=;
        b=rfQrx6xy7+V3VXiZNqL5e+aaF5PW3gaDsqiOkYdOra3DJ2LRlRknXqEb6MDSpj7lRw
         agL7Rd012AuKuMpWrLhpbiquegBg+10ErMxQOMb4bWb/X+xIiLxVNm8cpKkS7t5CWHLi
         +pY3o/kdM36QHjsgaEXmSMDNjFeJNm/ZTGSIn6TeVLKgYsH67nNHi7y/ab/CxIrFm0zV
         GQNH1BwIOsyGCTjneRED4/1h6AmK0YknEfuHuTcpPGv+FUywp2Z+/UkUkewhcGQPHkkR
         BRTpq8k0H8kv1jVyn+PNojdoh4OiQxiKNyM5llw4PIoknGL23s6gaW60FyQY0rDDTqZE
         BHpg==
X-Gm-Message-State: AB4q+uEcu+uTyugrLuAVq8L6k2sR4FtZj0Ehgkt2WCCxkUJ3qHyGsTyb
	oUnYVo3sYONytQdUD3Akz58MSQrPzp9w28ELf5pYcNWp16HL0n7QsN+ihUYS9YuqImtp2HP7h7C
	dkX6dJxBKgheR5Xm7n9Cjt99BrVgcCDoj+EExr88=
X-Gm-Gg: AZFdTZcN3XfM6vBwDG0vBK6bgM53oqnnH9mumBJa4ThEd/mDIPH1TmL1IUxmKNYuyQq
	42SseFvg4uAK51cJK+CIVdZvlA5uA7+h8jDrWeDnOGLWNMxQ1L+tlvTuyN9H0qlLdsEDPjnCg85
	/AzvTXw2Zwznr9YLcGtmyXhCiesJf/zsNefbJ8XhR8d6m17XXF3iN00GOfp6iL3tbzBOlm0yvXv
	cjYcHXaOevwPUAs3mOGP9fOTrfjLVQUObsiEQyvgZF7x2I1L0HXKkaIP5sPbfGyazsLU91ThRcu
	EQDuLzMGkJrgKE127+BOC54la4VTCfmP3mFDnUYvihpqVkj8XFjKIwh0uj7JmxHfa4wvO0wltwt
	EVlyWBBu+exyW7H4AKtkImSUHLpUiTDbBf5sdqu5FtViV1huu6EjuIkYv6BohgHY4KPHpoS/xLq
	waDL3v1XAW1fZLvr8bbzBKUlVxQrAyUrAYYw==
X-Received: by 2002:a05:6512:3e28:b0:5c5:834b:903f with SMTP id
 2adb3069b0e04-5c5a3ae5c4bmr3005235e87.3.1798238892042; Fri, 25 Dec 2026
 14:48:12 -0800 (PST)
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
 <ef15a00f38ef4e51bc742faaaa8ffe8f@realtek.com>
In-Reply-To: <ef15a00f38ef4e51bc742faaaa8ffe8f@realtek.com>
From: =?UTF-8?B?Sm9zdcOpIFJpdmFz?= <rivasjosue3242@gmail.com>
Date: Fri, 25 Dec 2026 16:48:01 -0600
X-Gm-Features: Aa3M54ocPAhKOnDAIo_DSRBCjm6YUbtUr5gGibWeL7iOM7t6rZospMFz2ppXLVE
Message-ID: <CACzZ0QGL-Pr8Mj_JqACgLUexVCw4cms1ysJZz1L+sUypFYnhuw@mail.gmail.com>
Subject: Re: wifi: rtw89: 8852be: RTL8852BE-VS 5 GHz download speed drops sharply
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

Thank you. I installed rtw8852b_fw-2.bin from linux-firmware, and the
kernel log confirms it:

Firmware version 0.29.29.19 (b65396df)
Firmware element BB version: 00 28 00 00
Firmware element radio A version: 00 32 00 00
Firmware element TXPWR version: 00 43 00 00

Results on 5 GHz (5260 MHz, 80 MHz):

- Download: about 81, 94 and 128 Mbps
- Upload: 202 Mbps
- signal: -42 to -43 dBm
- rx bitrate: 325.0 MBit/s VHT-MCS 7 80MHz short GI VHT-NSS 1
- tx bitrate: 433.3 MBit/s VHT-MCS 9 80MHz short GI VHT-NSS 1

The rx bitrate stayed stable in the samples I took, so this looks
better. However, download speed is still variable and below the
170-200 Mbps I expect.

Please tell me if you need logs or other tests.

Thanks,
cofue

El vie, 25 dic 2026 a la(s) 1:00=E2=80=AFa.m., Ping-Ke Shih
(pkshih@realtek.com) escribi=C3=B3:
>
> Josu=C3=A9 Rivas <rivasjosue3242@gmail.com> wrote:
> > Hello,
> >
> > On an HP Laptop 15-fc0xxx with a Realtek RTL8852BE-VS, download speed
> > on 5 GHz reaches 170-190 Mbps and then drops sharply, sometimes below
> > 50 Mbps. On the same laptop Windows 11 gets 200 Mbps, and a phone on
> > the same network gets 180 Mbps.
> >
> > Hardware: RTL8852BE-VS [10ec:b85b], subsystem [103c:88e6], RFE 41
> > Kernel: 7.3.10-300.fc45.x86_64 (7.2.11-300.fc45 is also affected)
> > Firmware: 0.29.29.19
>
> Please update the firmware from linux-firmware repository.
>
> I sent another 0.29.29.19 with rollback parameters including radio A from
> 0x44 back to 0x32 (check the version by kernel log).
>
> Ping-Ke
