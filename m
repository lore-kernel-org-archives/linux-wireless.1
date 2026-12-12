Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063318;
	b=uRTvSgdZ+TYGhQpsvnQGOuIjvnMVkLADjGwJ7BvFfE2Sq3HxWvYVKSGxx35tKLE9HWaB
	 NmPZRa0zhdbFpVy2gBzn7tolOsYo5/ELgUsjCJ+gaNvT7HnNrX2iK9cEN9HUaPScTmDLP
	 3GECI/l6/L5RR/utbImVQ1QZ6XDcuWeDJT08TqFuYONfUOiEp0tuxjbQzmKiJj22S5mXC
	 JU4ba7B66gE8A5DnIIczqnyrLNCxYXqWN5jDt6zXx1k5XsKME+Y0ZlfsMW9MpXDSxgSDV
	 Rdvei4tir+BVFPOKGNJEkSsX54WZU5sqlJGk/PsiCZ/OnY1+vDRYJLYwDulJ9K1hgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HkZHHTLV/q85h6qlC/ifCT34C4rNLWXXaNvITpnsHJA=;
	b=B2nNoZQ0OP7RlSCr6e6tATxkYqgaw4bRCm8AjdnvS8L9znw8zCVLImSGvMNtUde+2SRG
	 n8FBax+zRdg9Gutopr6fyYEBGLxec192sN2zL4SgKJQ1KYfb32lqv9vVMan1G19mZXXeK
	 DxZA5jSerUoO5qOvIpogBbSdNwYfUTn/bVA6XKYcJLca45BBThc3j6cwQQREiKPkDm+gL
	 1T8nYApKZUGgbQQpeaZXYsbOKeHobraZD0Stc0lSG2/o++gJg7S/uDZfl1saXozVc9KGR
	 KUXHeLw4PiCWWUDQ7HZVp7FipVe3pa/AwBRQYWFYQVrTHMqCxKLuwTWyJkLJS65sPPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MNxV41lh;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CBD606A31D
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 08:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MNxV41lh
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1030554f8f.0
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 00:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797063316; x=1797668116; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HkZHHTLV/q85h6qlC/ifCT34C4rNLWXXaNvITpnsHJA=;
        b=MNxV41lhKMDfgyF5/4XKvaR/ChY/ny63z1GIrb4l1FlZrrYpwr8Y7U5w6iHcweva0r
         2iy/FwADpNVV2E3f1iIgEosJ6iZ2QF6wWPI1D1jFZTNe6aFcgQA4gfMgplfdZ7wiFQbH
         7ixlULZTonGa6etOUcLyquDL1QR7Lq6Hi8Ul1vDt71AmC47HhYcoMaZ8TB5KuMlFdqF8
         obxQo8LBW7stXCX6hjVCyQKPqpAeAw8Gv5FajVGljERN4CSHyJlmkrlN5sKq4XhfK6a6
         GQ4f9wTSYKUC/IJ/9rRL4Sqquh1xb7QMxPTiX+GPD0gUpXBhDYDIyH34/qa4pgl0HRoY
         Lp+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797063316; x=1797668116;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HkZHHTLV/q85h6qlC/ifCT34C4rNLWXXaNvITpnsHJA=;
        b=oDpFUpiHFerwMLx9Zfrw3mBbLOAIBvSR3cDwgdrY4IKxDqy0AqXuNYLYwz+EgIIKJC
         v4cNG6tOeLI+UDA+UGJ2obwMymnsSkEQIK2rTsSV5+jjZIxFTodkTPcbdk2s9vspN4Ww
         pGCqu7ThljGJOHSleamAgHmuoW1yU+h0ukv9mXKoHeTShXvm5Vqsw6Rf3XIwf4Qv72xp
         sFlpDhPRzGn57aE8c+k6koteSqE61UnbPYgbv00iecEptnT12lyZjaC0qi+SvePTM+Fy
         U3jH6daCb2R1r8NnhcK/Rmbem1jXRdDwTa5QMB3lTzXvyA0Gqtndu6e7CaJKPX5Ud9Jv
         XHiA==
X-Forwarded-Encrypted: i=1; AL+hErFz8GFV2RaOq1EgdDkW4KoR2AdKjq8xMnPQ2shYn32IBVpIDR2g49ApZHdfp/daBOcEidfGFepigF/LQdmVeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGb5bd7jSJ4YpqGf8B3qawL0MVPEn9dDStYcYaKZXTAFTukcAcm
	mPqLOMXw4ayM7epH2yQgnBgPEqec4Coh+wizV+izQDG0jHvKkGtCbg4FV+9zmldQgvH9ib1IDYL
	+vKy4388=
X-Gm-Gg: AZFdTZcx99z6+GYgryKwAE6U0EEAtcqRvwcK3lJdWssIngdZT6H8yZCUJ8C4MJrNUps
	OESR+ohO/MkqL8JFLSO2Kd3lFwYqXHvV2kCC7ORdCRMFN7TcKSGOCn4O6fCDQ3vMYl7Cm4Ep1FG
	EoT3MLPRQ5kTGUz41ni7PzAis8qqqePbLwPFgBjBEYchfQLi/0MRMja+sbaep+hCkU809bv85pG
	FhF2TJLy9eVQkWym0nhmW+NkU6TGsKr8IVbKklx7WbfTUJQnYv50cME1DfLjPhHYjIrZ0EPhYle
	RwfOs1WmSwmfdFIV2kKRF6aJUTxxTAMnp1MeQEHQWOiHwFgrVIOTdEsRr4MiVHh1UNSPv5XUAVY
	Z5ByaWA1+EpUe25R7k7qVhghmA5WO/YvP50pR8eOPhMm8JH8hdjEFr/Eu8SvvWSwaP9Ty5Htug8
	GDKPPXZW8jP0pebdBxmV+CjugGIRydXcJzJIUa6nbs6XxXLerKbZtGCmJjGuA4uneTLFtCW8d0m
	en/T4oa2WdYUaNZvJ7gVmIh417wv99n+RQZ6lmeSN9gP07Jkn7cSeyN/zsEBuBVcixGCB3FFhZ4
	5EO3gnTrCeWhUxFl7lrQCfsF/HBSfB4+PNNca4xxYp7Q8jgOWSgY1R9i
X-Received: by 2002:adf:e00c:0:20b0:4e4:7bb0:8ffb with SMTP id ffacd0b85a97d-4e4b5617f27mr2093677f8f.16.1797063315583;
        Sat, 12 Dec 2026 00:15:15 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79951sm10986590f8f.21.2026.12.12.00.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:15:14 -0800 (PST)
Date: Sat, 12 Dec 2026 09:15:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Cc: dan.callaghan@morsemicro.com, arien.judge@morsemicro.com, 
	linux-wireless@vger.kernel.org, Sam Chapman <sam.chapman@morsemicro.com>, 
	regressions@lists.linux.dev
Subject: [REGRESSION] Re: [PATCH wireless-next 4/7] wifi: mm81x: mmrc: widen
 attempts field to hold firmware retry counts
Message-ID: <ax0BNP7t3aPwinl-@monoceros>
References: <20261104012756.510424-1-lachlan.hodges@morsemicro.com>
 <20261104012756.510424-5-lachlan.hodges@morsemicro.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ay2klvq3nmkebe37"
Content-Disposition: inline
In-Reply-To: <20261104012756.510424-5-lachlan.hodges@morsemicro.com>


--ay2klvq3nmkebe37
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [REGRESSION] Re: [PATCH wireless-next 4/7] wifi: mm81x: mmrc: widen
 attempts field to hold firmware retry counts
MIME-Version: 1.0

Hello,

On Wed, Nov 04, 2026 at 12:27:53PM +1100, Lachlan Hodges wrote:
> From: Sam Chapman <sam.chapman@morsemicro.com>
>=20
> The firmware reports up to 8 attempts per rate, but struct mmrc_rate's
> 3-bit attempts field stores 8 as 0, so mmrc_feedback() ends the chain
> early and drops that rate's attempts and success. Widen the field to 4
> bits.
>=20
> Signed-off-by: Sam Chapman <sam.chapman@morsemicro.com>
> Signed-off-by: Lachlan Hodges <lachlan.hodges@morsemicro.com>

this patch became f8db8817e9579a89282fb6fc6e5f75a4a02c45be in
next-20261203 and later.

For me this introduces a build regression:

	  CC [M]  drivers/net/wireless/morsemicro/mm81x/rc.o
	drivers/net/wireless/morsemicro/mm81x/rc.c: In function =E2=80=98mm81x_rc_=
sta_fill_tx_rates=E2=80=99:
	drivers/net/wireless/morsemicro/mm81x/rc.c:271:32: error: =E2=80=98rates=
=E2=80=99 is used uninitialized [-Werror=3Duninitialized]
	  271 |         struct mmrc_rate_table rates;
	      |                                ^~~~~
	drivers/net/wireless/morsemicro/mm81x/rc.c:271:32: note: =E2=80=98rates=E2=
=80=99 declared here
	  271 |         struct mmrc_rate_table rates;
	      |                                ^~~~~
	drivers/net/wireless/morsemicro/mm81x/rc.c: In function =E2=80=98mm81x_rc_=
sta_feedback_rates=E2=80=99:
	drivers/net/wireless/morsemicro/mm81x/rc.c:370:32: error: =E2=80=98rates=
=E2=80=99 is used uninitialized [-Werror=3Duninitialized]
	  370 |         struct mmrc_rate_table rates;
	      |                                ^~~~~
	drivers/net/wireless/morsemicro/mm81x/rc.c:370:32: note: =E2=80=98rates=E2=
=80=99 declared here
	  370 |         struct mmrc_rate_table rates;
	      |                                ^~~~~
	cc1: all warnings being treated as errors

with ARCH=3Darm64 and aarch64-linux-gnu-gcc (Debian 16.2.0-3) 16.2.0

#regzbot introduced: f8db8817e9579a89282fb6fc6e5f75a4a02c45be

I didn't try to understand the issue.

Best regards
Uwe

> ---
>  drivers/net/wireless/morsemicro/mm81x/mmrc.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/wireless/morsemicro/mm81x/mmrc.h b/drivers/net/w=
ireless/morsemicro/mm81x/mmrc.h
> index f4a90a50e4bf..f6106384b1ea 100644
> --- a/drivers/net/wireless/morsemicro/mm81x/mmrc.h
> +++ b/drivers/net/wireless/morsemicro/mm81x/mmrc.h
> @@ -68,7 +68,7 @@ enum mmrc_guard {
>  };
> =20
>  #define MMRC_RATE_TO_BITFIELD(x) ((x) & 0xF)
> -#define MMRC_ATTEMPTS_TO_BITFIELD(x) ((x) & 0x7)
> +#define MMRC_ATTEMPTS_TO_BITFIELD(x) ((x) & 0xF)
>  #define MMRC_GUARD_TO_BITFIELD(x) ((x) & 0x1)
>  #define MMRC_SS_TO_BITFIELD(x) ((x) & 0x3)
>  #define MMRC_BW_TO_BITFIELD(x) ((x) & 0x7)
> @@ -76,7 +76,7 @@ enum mmrc_guard {
> =20
>  struct mmrc_rate {
>  	u8 rate : 4;
> -	u8 attempts : 3;
> +	u8 attempts : 4;
>  	u8 guard : 1;
>  	u8 ss : 2;
>  	u8 bw : 3;
> --=20
> 2.43.0
>=20

--ay2klvq3nmkebe37
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsdAowACgkQj4D7WH0S
/k5nswf/UiyYu8y0xtFwQH0dRD53FBlsHSqPZ0AIUsgcWleOC2axSCiNYyN940b4
hVHM6TB/uGuVMpo0OkQZZSLWSl8FCyOfY9HG/pjRNWKmwWCIz6XA4Px9/pScB52I
tkxhS6fZSdjQTo/0IN+JaczXA+dJ7WqRjGgxOMqCPSj6Pm8JpS2xQxvEzUVy756t
qsC/9iJ1arjebBuxQOu/nN1weI294N5HVEwKxfYEJMej3tJrhae5j0DC8jrPacJ9
ZYxR4oLCxB8FmxlX2+DOeVOmM2rJ9K5xt6ZbHwowFCzD7tgVQ3YsreR845LsaPwv
cPezwcq0wJnRUqsn5cPiPZ0weUePGw==
=5qfT
-----END PGP SIGNATURE-----

--ay2klvq3nmkebe37--
