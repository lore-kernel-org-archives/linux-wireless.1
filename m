Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676906;
	b=5RxAQpTGsaf/OQ19lcTNhWDpstvLTUlQCZzY2hsuD31V3nDVFETfcv//ai+3rCYrHQlZ
	 eCZn0kWcN4wCUNeP5rh3lbXgHGMQ3R291y7cO98PIxUu6MUmZBe1AXKSfMxTtsgwJYraH
	 2MZkY+w7nBm/+KCqojidRDPIudDSn5Lv32aCsNIotbPysx9j8H39ssRpweTiVHY/ucqPr
	 fvMNMirlXHL7lp9Ne77eVPRgjqvDb0gdBQnrWz2Z6fNOW8fAJ0WXBf4PSv7oTTUwHW7Yf
	 zoaz322clCEMzLwFwfxQ40qOhPhyy8VTosx7NOjssJIRUQBC3Emgmqn8zW7M5q7WPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676906;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eyK1pm46mtnyucox/DROqY3/N2iDOizXq/NSqt7MeHU=;
	b=vQCVi+7cs5xtjW9kJ7Z67hVIZoI1EQuvqdz5KfJCNJchUdsGmf8z9gVkSZTZFb/988ka
	 ZUd04lkXeOcLqw2FqdV1TiGwgOx2KyNDUh6Qgg1PTBm00J0gi+wmULowkSpOem8r6sPfW
	 VkHWgZLRnVuBaHveX3/XeLMOzzvcklZNX//0M5b73HsHRQOzYDIkl4OEhqARx/5Y2v5j8
	 si/I77qSyDXoAfLx6lJlUf72Y7GlEiNFlrpad0r8x8FIJ4tcyCcWYXHaBsDFMLuq4r3XK
	 nM+UDdcTlsXlWAooRGo2nkFh9G+s+UelHFO0ceRdrQOIGJyshYmw1UGaA/rArf3Hxwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IghNRn3j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36DA606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 10:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IghNRn3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE31D1F000D9;
	Sat, 19 Dec 2026 10:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676906;
	bh=eyK1pm46mtnyucox/DROqY3/N2iDOizXq/NSqt7MeHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IghNRn3jDY0iXjUov/VbR5fjh0Ks82ljQJwxqeKRqg0ooGuiY5nWJeqCUWB5rpopM
	 1/qo8cLBbTTcWvvNX1xSNTKZP11OS0vyPVcsg1go1CYonrMnCJSrQjpRZWSKCQGSYL
	 Dkmd1dpvU7Yuc1mCu5JbF1HiYBMhZh96KX3M5nGZov4VffZ6A0eigBh78Jt0Cl152N
	 N5G6Q+kPJuv0su7gXpdG+Am3GZUIix0mqyMJOL5ziYR+0jsimcn/jC94dLLr5Kp1JU
	 QMkBcPVd6EsrsJRuK5SPyK0ku9I1PnwGiWBeDKO7Z/JNMqGCfRjXEtDGFEvSxkJ2wb
	 tOgf72ocQFRTQ==
Date: Sat, 19 Dec 2026 11:41:44 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Felix Fietkau <nbd@nbd.name>, linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Shayne Chen <shayne.chen@mediatek.com>
Subject: Re: [PATCH 2/2] wifi: mt76: mt7996: fix division by zero in TWT setup
Message-ID: <ayZfaI6n7zguRoUa@lore-desk>
References: <20261218205245.4102121-1-ryder.lee@mediatek.com>
 <20261218205245.4102121-2-ryder.lee@mediatek.com>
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
	protocol="application/pgp-signature"; boundary="RcMqcfiI4ctE2Drt"
Content-Disposition: inline
In-Reply-To: <20261218205245.4102121-2-ryder.lee@mediatek.com>

--RcMqcfiI4ctE2Drt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The TWT interval is a u64 but is used as the u32 divisor of
> div_u64_rem(). A station can pick a mantissa and exponent that truncate
> it to 0. Reject intervals that do not fit in 32 bits.
>=20
> Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7=
 (802.11be) devices")
> Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>

Acked-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7996/mac.c
> index f36da545045b..8b238f51027d 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> @@ -3179,7 +3179,8 @@ static int mt7996_mac_check_twt_req(struct ieee8021=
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

--RcMqcfiI4ctE2Drt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZfaAAKCRA6cBh0uS2t
rBjYAP9Z9pv74cmlOePPpyWktk6OS4VnHbJrhPRIdwTbg0ymLgEAw4KPl1T9shqG
QyjIB1guRiJRZxRw6gJGoPZBXirlcAE=
=KCCa
-----END PGP SIGNATURE-----

--RcMqcfiI4ctE2Drt--
