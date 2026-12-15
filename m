Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327457;
	b=06sNbBLFEULNjJWV+KbGSNLjSU9rWIJkflbbh6CcmJ5d91lWDQMqHo5wagkySfQ76B99
	 94OKoLqU0d0CEEBGQcEabxVXPHwtUCjWCCCaGDO9FotsaPS7epuCgv4MaY4wb64FALTmH
	 WeHDHRnaT1D256I6R+6222LpV0d1izKWsOD6cp0devIpBpFl/kUYU0V3lSQ+Z3T9Kph2l
	 v1Kei2kanIx4uOxCil2A7inkKW5HOXJms+KXQcQPR3mqQzTaoQ73PU6P43AyeuPgYHFj0
	 4Cci/4vsjM9vjFnNJHD4RYC7unbd16/dbYl9cQg6Zk+ZYnHJDcNs6D2Joq6u8QW8fZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XuLToj6iNmjv9fz/uoITeJ9/ejNNCvuRthfbshb9xDw=;
	b=uF37fb/gmPjr0Dr9hp4PYqP5seZNLkLkzc/sL6b7xMYOl1m0cR+Xf7vp8MPdspM+A9ph
	 S4Zn9rUySwPLhH5K1k8AL6FRDuJA3Sxw5fxP7/N43MoomFN4wReJ0b0D+to068NBjCZbI
	 CB0kNMEfm5sq/gh1lptocakMYsOstc0QMuUswykNstYSSvs0zPWQ+tPUS7FcXG+P8jQCB
	 mrz5UgXRyVIVxtwhuuiU/nhoo90c3y+rhLmEwRLGEHAJB3DNBg46ug8AYr7AEj4PnbcKl
	 st5ZhxGGtW8rO0aEklM+ouhNsUK7d2fkmP/7RjkTcaEiBCQwE/KkvAgO75ooumfgU1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZBSQb2i1;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92790606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 09:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92790606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZBSQb2i1
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so3825785e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 01:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797327455; x=1797932255; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XuLToj6iNmjv9fz/uoITeJ9/ejNNCvuRthfbshb9xDw=;
        b=ZBSQb2i1EmndANzTzckg1b3xB2jHve77FV2p3ZMw1Sm8WNCp9lDh5xka7H1h0rUrUD
         O7rD65TdYK1jAzrFrnbS9bHs4shS78w8bMCG0zMo14breYoiAyxeDqM7yixqaDoyUXCf
         EqmfXZUx7sNoGL5VydI8RBta8YQVRr+sQIc9f34LRVD5elGha19XdHdXX9qbd2Qguc/h
         I7IfcekM/y5+UcHG0Rm7+BD+cj6sSen1Sq8H8pL4qFlw6Q5xMgNPj/E9k/+blc/7dytl
         hvK1BAHouzvH9CkvbpJjjNNnhnpaCT1kgXDDEAn7JshPHFHB/hqRnZoV/REQy9qAtmZ8
         yhow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327455; x=1797932255;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XuLToj6iNmjv9fz/uoITeJ9/ejNNCvuRthfbshb9xDw=;
        b=Wa+nVqGoHMZunX7GJLTbA5hFD/Aw36sNj0jk6ckJDSOYt1zEc4lb2RTF8C8NVJg7Od
         gET07DqdyxNiMRnnkn8JzIBjlELkGFArKu8uvRRsfd/JJuYIKEu4e5WJ/6Mjo79eSsDm
         nBBm8l2HurCrb/0hXn6amI8KOOQi46w8VQaihzTYuZkWgXM3Ch5QF8cP11IF8TYNYMvr
         Q2SH3I8RNO1ZQlsmfXk9ygKGGWITZ4Qjh7lW7rKwI9SA9x6qkqvk0Bl/QUg51aM1Z0z6
         5wZXiBc6oJuGyK+APd1Gx7bHNbtDODiNjgMX3G/8VDuB0updt5jmni0we90OGkR+pC8Z
         HQEg==
X-Forwarded-Encrypted: i=1; AL+hErEB+s+vQ12pkm08fDbaGkBbANXVPn38zoFvd8lmcmwHjACO4uPCAptEeamWUulDGaOGdaK9jVFui4weV3/d/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8KzngqMLjuoUZfA5PvVMpr43GN8sajBEfXJzOy0MyhLVfKythw
	LUPDMvVgIFegz/Lh/K/tKoOHgGzvMsQnZuI4QY4/rum6MmWgdSmOVmlwF2M0ctT+E2zzDYfqejf
	otU6CcsY=
X-Gm-Gg: AZFdTZcmIbh6jlvopamseAZjfUgCWDI+1N6zo1+tTiKkzjyb5a/GZYlilczhnGD3NoR
	8Aq7sJSCBRwgNJX5Tjss2CAdp16YS3WZx7k4jKww6dVYVm7OLsE/YLT7ansyFMJVJYA/+HC62tb
	DjIpW/WVIR2SX/p/08M9NYqdH1wdRiYMBjFeqOtNZJcbbq56meZFAm7roeIrrMay8ow7Otq1coH
	0egf76mBBsFbMq1S2N/44jQ158LP5KXH6NLkOXeQesZBvAWMCTsku77/oh/HMw0P/SVuNj47EWw
	5JCh2Cs9jmB0AtFOAF3wwi1DwMHetjayOx44LPeuzfN5Z2cpt2AZ5W+EqD0pktOMP/Xx4+/E3rL
	7Ffu46pPax9Zt7/una/Ksvnb92Jto9WfUuvxiJnHulZ+9bist0NmQxgU8qqkaZg49kp/JH42oHG
	YKcwhZa4FCaYDFSZiar1MBdjIW8AS+niUW7hCSFYV51qs+3wF5A+bukmHWY2nVfEPV3VwgQfBWd
	KqaPpfz4DCYDk1wTLcjMcm14Iu5G8+PXtOv8lBBgdiZTp64+J8gAWC+unoaD0z73F0F6D9dg1Zc
	edjyvcL/KLduckpbrT13sNxukDRsm1lCJd82Z+4T3dFrsFAU+py2RUcrHLXlRPAjzHwylwoaJQu
	BBaucmcxgO6hZMFeX1SdwMY6lTQEIgkci+ToHuA==
X-Received: by 2002:a05:600c:540e:b0:4bc:67b9:d1f2 with SMTP id 5b1f17b1804b1-4bd8c100b2amr23086855e9.1.1797327454832;
        Tue, 15 Dec 2026 01:37:34 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm67862635e9.0.2026.12.15.01.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:37:33 -0800 (PST)
Date: Tue, 15 Dec 2026 10:37:30 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Cc: dan.callaghan@morsemicro.com, arien.judge@morsemicro.com, 
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless-next] wifi: mm81x: zero initialise mmrc rate
 tables
Message-ID: <ayEIPa-iACRLcrGE@monoceros>
References: <20261215045954.3076739-1-lachlan.hodges@morsemicro.com>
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
	protocol="application/pgp-signature"; boundary="kqj5bn23sh4dhjac"
Content-Disposition: inline
In-Reply-To: <20261215045954.3076739-1-lachlan.hodges@morsemicro.com>


--kqj5bn23sh4dhjac
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH wireless-next] wifi: mm81x: zero initialise mmrc rate
 tables
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 03:59:51PM +1100, Lachlan Hodges wrote:
> Commit f8db8817e957 ("wifi: mm81x: mmrc: widen attempts field to hold
> firmware retry counts") widened the attempts bitfield to 4 bits.
> This introduced a build error when building with
> CONFIG_INIT_STACK_ALL_PATTERN as the bitfields now span 3 bytes with
> unused bits. When bitfield operations are performed, GCC treats
> these unused bits as uninitialised:
>=20
> drivers/net/wireless/morsemicro/mm81x/rc.c:271:32: error: =E2=80=98rates=
=E2=80=99 is used uninitialized [-Werror=3Duninitialized]
>  271 |         struct mmrc_rate_table rates;
> drivers/net/wireless/morsemicro/mm81x/rc.c:370:32: error: =E2=80=98rates=
=E2=80=99 is used uninitialized [-Werror=3Duninitialized]
>  370 |         struct mmrc_rate_table rates;
> cc1: all warnings being treated as errors
>=20
> To fix, zero initialise both structs. No functional change.
>=20
> Reported-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Closes: https://lore.kernel.org/linux-wireless/ax0BNP7t3aPwinl-@monoceros/
> Fixes: f8db8817e957 ("wifi: mm81x: mmrc: widen attempts field to hold fir=
mware retry counts")
> Signed-off-by: Lachlan Hodges <lachlan.hodges@morsemicro.com>
> ---
>  drivers/net/wireless/morsemicro/mm81x/rc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/wireless/morsemicro/mm81x/rc.c b/drivers/net/wir=
eless/morsemicro/mm81x/rc.c
> index c1a334f7846c..d39290068743 100644
> --- a/drivers/net/wireless/morsemicro/mm81x/rc.c
> +++ b/drivers/net/wireless/morsemicro/mm81x/rc.c
> @@ -268,7 +268,7 @@ void mm81x_rc_sta_fill_tx_rates(struct mm81x *mors,
>  	int ret, i;
>  	struct ieee80211_hdr *hdr =3D (struct ieee80211_hdr *)skb->data;
>  	struct mm81x_sta *msta;
> -	struct mmrc_rate_table rates;
> +	struct mmrc_rate_table rates =3D { 0 };

I think it would be more ideomatic to use

	struct mmrc_rate_table rates =3D { };

here. While this requires a newer C standard than { 0 } IIRC, we already
rely on that. Also the only member of struct mmrc_rate_table is a struct
mmrc_rate array, so 0 doesn't really match as initializer. (To
initialize the first memory chunk using the right typing, you'd need to do:

	struct mmrc_rate_table rates =3D { { { 0 } } };

=2E) But I don't care much, if the patch goes in as is, I'm happy, too.

Best regards
Uwe

--kqj5bn23sh4dhjac
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmshClgACgkQj4D7WH0S
/k76Jwf8DmD5ZSvvCM9M/o4SqPiBGAs3mr47BC0N7UfkanEyzt27i8mRIEj9zsXl
e7P3DGBmi7ysazQurzYkeatwoJtKXoS5oRo1TUEX5J8aiYerffZhR9baMlXBzX9q
x9Acr2bBhzrt2H3IvN6V5Y1bKh8cnCCh7Hl/SWch+6dnshXm1rasfnnnGfoKSFVl
A9tQc1tq7NLKbIJF9L9f2VPM8LDCTOnTRs9IVCdlPe2Hi/zP2IQPuST4W6I/PrfR
WyxxbT7JOOVLvoBsop/c4/25uz8Ce6znoiHUo8yptkUsX8kwk1mQ4pMTezlNX0JC
Okth/Axk/slsShFRaNpq5Kwji6pkDg==
=g3pa
-----END PGP SIGNATURE-----

--kqj5bn23sh4dhjac--
