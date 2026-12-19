Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676891;
	b=n71ulJxWz6L1SS4+HT6jyCQUzuLkeBx8ms6Yo82kQy3ZOlheibgzlLs1t4g1GkDIs/DC
	 o10e8NM8z4MSsMpVmUerlJSEGnk6d8I7Ro/lBjsHegsikBv+iAUvhr7J5gJlBZP+ukcXk
	 VefJHP3UDLYvTjiHe4Kho3PFYT/eAewOUh5th6NRSANPfImd8r7sZ2d5I9TmgOQNwOdmP
	 L8AYNWDHdZzK79v8NiIYje4AMEr/9qoMic7Xzi+A0MljkuinkrGlwRAOdiLgTEdhw+DWz
	 56jyDg8e8sEANE4Pl1iWtRWQMcfN+KrE3i8PNkmhmDvHTf8I1Le6B/S3jEb+d4kkDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676891;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JGDUsiEsXnJi4c9FS9G83evHhtPCD5OSQR+cPJ3DhCE=;
	b=KoXBokI8QTwKrMRsbI7WhRTIxfI/38tbzC+cuO/OjhmQFyZUZq8tEgY4A4yOd2/uAIZd
	 kvEwCRxOV3Y6rqa9duQSgbp88PepDNpohhWQkPEwoe2BCPV21IztByGtAUN1P03kjH7tV
	 yXctfFbKGMVfkkqRPYlGlibZmTt3TGRJN0nKi2KS0zxa0a7C2dHRKbIZqSTWVROg5v4Ke
	 VBk7m3ppITOlckpZav9mRC3qHLK28x6UZ2u2BMgcaPzjGnS8aQLD0QFAtKMFfTDJzJ5Eq
	 HcveGM5Bu/8NkU1CaimM1BZlTpsbK8zCKY2i0/CqzG/1UilKSMC9eVhy3D8VG3RGcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo3l2FLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA34606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 10:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo3l2FLH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44971F000D9;
	Sat, 19 Dec 2026 10:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676891;
	bh=JGDUsiEsXnJi4c9FS9G83evHhtPCD5OSQR+cPJ3DhCE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bo3l2FLHlKglUss7YY8WmUs0nzox1WaGcGGGzk5VtsF3lY8CzMntLlz3k/fVqu28v
	 yAnGParxh4ExPczk77QmH4nd31Q4jnsTe1lM5DfG+qyxasXj3uv7TwHgqlIWB5aELQ
	 CGcDPXXv3s7vCx3HVANUllL9gZNY6h6PO607+9WskfWRqqHvBNqKQo6xtyVmoZJQtt
	 PHOKi4Ii2G7feo9RS5teIBulS8hfH32InrzzZB2p6CK0WULQFEV69CjHk8T/75g2RU
	 6cW6gKlKSA6Epya/RZPYvw06OBGIiwSeHxd+sMmj4C71wxch9odOhfJ5p9JkO89eXY
	 Ruo8mbSTEKF8Q==
Date: Sat, 19 Dec 2026 11:41:28 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Felix Fietkau <nbd@nbd.name>, linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Shayne Chen <shayne.chen@mediatek.com>
Subject: Re: [PATCH 1/2] wifi: mt76: mt7915: fix division by zero in TWT setup
Message-ID: <ayZfWORhmjbd9ECo@lore-desk>
References: <20261218205245.4102121-1-ryder.lee@mediatek.com>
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
	protocol="application/pgp-signature"; boundary="Nvrgbp1v7PCRtaAq"
Content-Disposition: inline
In-Reply-To: <20261218205245.4102121-1-ryder.lee@mediatek.com>

--Nvrgbp1v7PCRtaAq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The TWT interval is a u64 but is used as the u32 divisor of
> div_u64_rem(). A station can pick a mantissa and exponent that truncate
> it to 0. Reject intervals that do not fit in 32 bits.
>=20
> Fixes: 3782b69d03e7 ("mt76: mt7915: introduce mt7915_mac_add_twt_setup ro=
utine")
> Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>

Acked-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7915/mac.c
> index b3d4abf6a9ed..48b247244fa4 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
> @@ -2258,7 +2258,8 @@ static int mt7915_mac_check_twt_req(struct ieee8021=
1_twt_setup *twt)
>  	duration =3D twt_agrt->min_twt_dur << 8;
> =20
>  	interval =3D (u64)mantissa << exp;
> -	if (interval < duration)
> +	/* the schedule code divides by the interval with a 32-bit divisor */
> +	if (interval > U32_MAX || interval < duration)
>  		return -EOPNOTSUPP;
> =20
>  	return 0;
> --=20
> 2.45.2
>=20
>=20

--Nvrgbp1v7PCRtaAq
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZfWAAKCRA6cBh0uS2t
rKg0AQDgnpsOj2M8USxJ9GVy9bxOSdbRJCcEJUNy7N7/DYw91QD+OhsX9YPOJuUB
pIjqIOtC9rHSRUJ0B2hxmVE/u8RF0gY=
=2yg2
-----END PGP SIGNATURE-----

--Nvrgbp1v7PCRtaAq--
