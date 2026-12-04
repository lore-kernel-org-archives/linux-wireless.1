Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401733;
	b=2f36RnCxZNvbNCIZ/KntsyT8CZBAbJnSaDtvHd6N5AX6SwNK2wDJk/cd9hsn4tHqSL5C
	 2eazUF4wYdmlBlAutmcq1Bgt2BYXWSriDKnxq4oZXqTzoU1C2ufyMxqT0RN3K5OvRX2y9
	 krJv01ILaBQBwrYbQLDb7yE5N6yCSKKcj/vz/mOFv2NBvWfAVWW2xN6He0F75S3vd4XSu
	 i8WGvFGaTSg0H/sqpkzeeJ59jfR8Bun+EVqZEgJvPr01XWa5wUXL6bwaX2b0h22Qo+GXN
	 yiFHmKxXe/GHqjQ7BtuPmxzdso7jRjOwd4u41Y/Q8JxdxZYPLo7RBTmjWckJ7awNphw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
	b=2+c8TGGngJHoce7C8wHk/X/Gj5dQ01xo+ccjQ/Pl8MWLvC0XMUqKoq8Qj6FKVL4MxXzE
	 fLMvBa4bpoBR6SOZUqiUUaCd8BV/I/QpYAe2J5NKtT4pjtzM59J5D2nF08+Br8qLO41ch
	 pyYomnfPyGPc2IzFHFWSIH9BwFv2Hrb8FRbhedrnFNLRSoBr7g8WmSi/OnHqOIhwER127
	 DcMKjBcx45t3M9plGhrUv6Fa7wvo7cl9s7QBg8AwrEbFR8HWYRiD/71I3MZT2XpLNtJY9
	 zysnO5r4owc+MPc01xoj/Yrm4ORFuZn2ZedrYim/ulPE/vOSQsTknhmymXtdJDCZnxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VyhIqRna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A964606A691
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 16:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A964606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VyhIqRna
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5c0d8a835so12877977b3.2
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 08:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401731; cv=none;
        d=google.com; s=arc-20260327;
        b=ARpSF6nqhhs0wjL9MJfTF4nhpULSNzyRA9Eip0FsbDWOtmOU5n1+JPGRfmcvrJq4Eh
         oQMiiMNCGLChpOM67z5OXd+lQpK+c844WxMQ+nhMKtlT1JxkmkNj9km2NgT1cxhwGJKP
         8NS/6aCV7AmTqgVLsyNF2aUx74+X3YI+LtfNCfI3ytQlXqSO12mhU2jjZgTbEZu1KSIA
         55zkTpXCMakdIllFnuR4cUTh2caVDtFScNCVQaklOyxD4qKEq6F2qusHhDaDF0nHcI93
         FpMq6w3JdSY6At3YVNHw6P+3a+ThhuWVswuKMP1mjF3gQ0R8cl7FQZ82AoClJnaOBT1u
         BiAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
        fh=cKxKtjqwKNttdj1+pi+Owns46z7/akk3rfjGgnS++L8=;
        b=Ebc4j25icrkSCyYZO+QtjQz+E57qmA+7gjX4rkloIWZT+BCokqkl1OJa4f4SC/sBwI
         iqlBj2nCYxXYfRh5G3tuJOEbK1ztyRlCMvuyaCxfDV+LxK1+eVhPlINt9Q7BSKKsZvl8
         a3dM95a5Ig91+03DEqnLvQKA7aSLFWUbcj5a1mwz+D51yamraPEmMvXQPpIwRUDz5u7/
         8EZtmGO1ODipKP5WO3kBQhI6RhLNipzktT3+sOBdJeqaRiE7unL7g+NEBaYXwCfVhnbF
         phCYXkQJ7Foq2HcaV4n2hfv4xT8swBXsJUbJbgDU0ypry6ooBuy7PgVTcHyCaKk1irvA
         BQ3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796401731; x=1797006531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
        b=VyhIqRnaLVZMkOaPW0Iw6VS73CGTGA3eHhGSyv0MJhzQq6MXU0JoweBq0YyHnyixu9
         W8lhgI47TiABNcB+a8TraxLjIV3+LdIS6xVcCUy/wq/ZYXlo+Vp3x3QD69jAUZAku41z
         XpZT9MO6BLjebk92KvHxJLisujpDaipiZ5qdE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401731; x=1797006531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
        b=XRbdWBOXl/bFCI7LadE+1PNwr/UGFm+hEaL14bAvsf1Js+Fu0VGabXf7stIj4JMFW+
         Fo5plEZeIjAyT/g1jXsE6H3FYfsRT5ir1jVKjchRRsXjS4j9Q87a4ovqxOabpkwut7Tm
         LtQNLpkz4qdcCzPkH9ZRl4bSHztgtWfn3l4f8OdAPanxWf/1QYuKENI8AoiFmn9FNctO
         dCquv4S7TqmbTzqRM5QGQsCldamExkRJKi53zLDvgEmSu0R3IdT5zysiP3rOTH0Kc5PC
         GLs3kyqz23K5VSSYYqZirq4gpjSuiejJ0Qrh5UqvNeic76D49IY7bvfc/N+0GZcVYSO/
         fHcQ==
X-Forwarded-Encrypted: i=1; AL+hErG62AIZqUxVzkGaSxsVLbs2ET2hZniMdqnOVkrATigCiLxWSm/MEMvSaNWBaU0ueodRUgkVqc8sjS68DE6Cog==@vger.kernel.org
X-Gm-Message-State: AB4q+uEE0qnqy4FTT9Dvtgrpsia0TL+fiugDkGAaVduERA4VjDCEnJy/
	sJhZd61zThvPH2WVjwYC7xJu1Okv9tIku3Cpc9gkvrxm63Z4tABJ4kl94YGEjW+nhM9pmRh6+tq
	jfEAn+X30hbUvC5QEjN8iZtiWuOMANprjLyhO2mNwqg==
X-Gm-Gg: AZFdTZfXHjz1hTFjq60T4X5eadKrKejGpFNUEoKgRtdAXP7CiMNrCNX7o0dDZooz38H
	uoySoTCEmrunyjn1ZV1hxHtRgpwjJ+ZZb/AVj60m5GEi+v4/Wq9kDRdkSLXt6lIO8WN8t5ba2LM
	G7yg0sRnYUbAMtr3ItngmDoE3mHRqUElCswgEXHFMoW0R+youJ9Kryd4bpjtcZ2EbYNgHB0gNcE
	MBry+CH1cqsEDTQdnyPBwuZU6P7LskYwh+NXOrt9zGMARhyaIDh5y+O3h4sZbOXZTalYqb3rs6N
	End4k3Ky0pqy7oalbrxvlgqHgSQHwTStgUyZSQCOgBUZ3J6wd9TGJ7Vt8r8+9XNWVytdfolnmKd
	OHKYZHtx8mvOxci54TWTJZx1L8vJpwRGKyKbcEb5we3u/gfAfJI6AGURT67C+4CEQX5Q=
X-Received: by 2002:a53:ea8e:0:b0:676:7f47:5e19 with SMTP id
 956f58d0204a3-67f724721a4mr1021898d50.93.1796401731150; Fri, 04 Dec 2026
 08:28:51 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120174231.2024897-1-dario.binacchi@amarulasolutions.com> <20261124201357.3497730-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261124201357.3497730-1-arend.vanspriel@broadcom.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 4 Dec 2026 17:28:39 +0100
X-Gm-Features: Aa3M54oXtM4wuAprYPgrBsCBdXsJQ515gDqLYR104_T48XLGi9wSYILp15HepHM
Message-ID: <CABGWkvo09cN78YmeW7+LVuHEs0rzV3GiWZCyQwug8nrh2p0KFg@mail.gmail.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: fix use-after-free of the
 watchdog task_struct
To: Johannes Berg <johannes@sipsolutions.net>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	stable@vger.kernel.org, Abdun Nihaal <nihaal@cse.iitm.ac.in>, 
	Benjamin Drung <benjamin.drung@canonical.com>, Fan Wu <fanwu01@zju.edu.cn>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Matthias Brugger <mbrugger@suse.com>, 
	Runyu Xiao <runyu.xiao@seu.edu.cn>, brcm80211-dev-list.pdl@broadcom.com, 
	brcm80211@lists.linux.dev, linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Johannes,

On Tue, Nov 24, 2026 at 9:14=E2=80=AFPM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Fri, 20 Nov 2026 18:42:27 +0100, Dario Binacchi <dario.binacchi@amarul=
asolutions.com> wrote:
> > The watchdog thread exits as soon as it receives a SIGTERM, also from
> > userspace, e.g. when init kills all the processes at reboot. If the
> > driver is removed afterwards, the reference taken right before sending
> > the signal by commit c623b6358088 ("wifi: brcmfmac: Fix potential
> > use-after-free issue when stopping watchdog task") comes too late, and
> > kthread_stop() runs on a task_struct already freed.
>
> [...]
>
> > Take the reference before the thread is started and drop it with
> > kthread_stop_put() when it is stopped.
> >
> > Fixes: c623b6358088 ("wifi: brcmfmac: Fix potential use-after-free issu=
e when stopping watchdog task")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> > ---
> >
> >  .../net/wireless/broadcom/brcm80211/brcmfmac/sdio.c  | 12 +++++++-----
> >  1 file changed, 7 insertions(+), 5 deletions(-)
>
> Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Thanks Arend.

Could this fix be picked up for wireless?

Thanks and regards,
Dario

>
> Regards,
> Arend



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
