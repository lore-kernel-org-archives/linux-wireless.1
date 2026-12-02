Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211663;
	b=sO4a2J6xOms2bgY0dHGGf++g+DgOXBYEr3ROWDTeskBYSv8slVoH6vGZhlf0SR9UGSVv
	 14AosRQ5925d0Hbmw6uRxuBAgTROKyvW0Rk193xOe6xpYLOwq9ad9XjkWv/cVcTL20UDg
	 vfDfKvdI+V4AyxvtVSrod45K+/oLY8vtjJZFvWWn0/Jq3oCkcpvG8rjOKOdJbI9ucqkE8
	 gzV6MrNbRSDQNFp2rK60xk0j+9+DAr1xu3vInjgyWphlB1wj7xYR+gd8MJkBjSe+PkkN1
	 /WHaSFHrcIz5yYTaLtIE27GsV0hFSK+1VmXMZjm6/e4xETvNrGH78Vx+84MR/KkROFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-PGP-Key;
	bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
	b=HrmgasEYZJnuP6jqx/UJm1hJd1+gOn3QmkVh3p/6i08mjNHqCRhDJ2kw9HzntLTHt2kO
	 awlmRpGm9iPlUe3yNN+cxaW4Hgnl3Eqt1OihEj40+oWVPPxGQ7pMEahlBv5a4Il4kQxcZ
	 k8/iNpJz1ZR7d8ws31OMq6lat4+P/z5UVcUnS+a0xw0O9yHSU78KnHSfZwa4y3gFPTAQP
	 fSCYXKjsuS/Wy/c/xq4dyKrODyeaehBQE3etCTJQ0yXZEXRbvDwOfcLISYV6GAf3BTJJt
	 R9IYPMeM2+J/8UJHee3HZRVFfTulVwLD7/KfEHruoe0m55i74TzxbRJYJOcGhsL/S+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4CfQvWz;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597A9606A323
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 11:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 597A9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4CfQvWz
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ccca948203aso8947797a12.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 03:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211662; x=1796816462; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
        b=Y4CfQvWzguYi/FjmQ1Zi6WQCnj5nLc5Y80SJ58HsUPiGdVJLb8m3SxRUrkyoYBOPyU
         YujPvj3xnrAjyndl58VdsaWwKxeDj/d1s7F/7028Td2nDymXBzmCQbuelrhtCGVaCzsl
         pgPTY1IDn6o7x9c/g0yWEFOi9OY4N/c7ZjjvDA2LNzEqESbebzX5i0lV2K9BUkfPQACK
         tuMb2IPxZ277JzzhD9ErKGEcB4+lVbb6ewWw0nqjywa2ijD+uIj9sEXT9dR1V9NgpsFY
         pEhIKnbXpvyrqgD/wx09X82uiJ2uMAAL5CtCqI6+HAgHCX2VSVgLdRGKX7YVxwpa0s6R
         DECg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211662; x=1796816462;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
        b=ypRkRTB0HJjdvb8/6Ttbgbdn5z7Ery072kzWrkeAZ6P1OjgFm+BirZragz7oxMrVPI
         m8Z6vwExIcb++ZSGCOHVXkVyEekQbMPslfopmaJwRlWGJ9HNkPYMsLsRtdNkORP46RYm
         WSwjAwkEUPUIreDg0EQ6U4MpScbSZJ7MfZpzXT34rPP4lB/O894RWAqAxRSlWNR4nadP
         xh2+GCwIahktCBBCMnS/jarut2YFP+Y+hBu9KWl8WTumE4PF3Jpothd9QV0k/lRJG5sp
         Kk/icSUqTIFNerMekMW5J6xtVUW64YpV2J8+dHOoQ2msf6tWDCYCyA6HqkJR8nxR9jfm
         Ur/g==
X-Forwarded-Encrypted: i=1; AL+hErG1gwgUHxjDY5d432rAjit6Z4Vy8DiOfZkowKKc68kgxmYaQzN8chu057fbO4AAkwON115+Qh2K73shGAnkTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+rAS2dk5TQC6FFORmR2mxR50OOqHEqE52Ef2GPnYKFUniVBEZs
	j+yLhkMANlqcu+fTJO3RQa5wBpyq+lCozkysKHqyj1b7OPM4La6pybJG
X-Gm-Gg: AZFdTZd56Y4Oi0AGI5DFqt+2fn0wrYdLJH8LQ2GbGClY87KspndBAbgXYXhSIpEj/pD
	3Ufr4nv9++/5/+YHakwUEGRfC8jcCAzv7tKoOA10LYo/R2cbapwzbR48URIAMfWM2CiL/fIu8+X
	b5D/F6aMeY30MOLvuSMIuRd7IXF5s5rNKHygZjDLIzdsxsprEzswemsKjiFZ4WKWtGZUqqzU7FL
	Yaav+CH/1ncYWZEXqSpdZW2Qg7bKwIUu30sI4klUK03mpBPTL9P1U2928ocF5+NRac2k8oBs/0l
	tOw1uc9pTb73NACSJg20zLDrsyM7jUF/Mv+0VoF1zOHxL3TY967HBMec6FxHYAcaf1s6ZaOFXLs
	tDWEaryk2QNBcbgSep0KLgE/mPqhI8Nce0nnfDulBG2gJXKCaKsqtxQouwgbJHww/pYjuVpWiTa
	tHG/Rq2Q6OAs8zJhOe8F/i92M69Ib5rZkofZRLHds7PZ43V2LXrZnu5eAyBwpG40MjmMTu9Vith
	HcFxniHTk33CtWHrxp63yheNEpJwSqOMgbEzIrgNO9df6nPsOoAx8wBCuYAZcAWjohB1DS2kBlh
	m3KMjPJM7hkuUKzZ9ILAOK7iMwjPGKLLc9QagfNOtBLYXREcJpCdV9gNPGydIEJ+
X-Received: by 2002:a17:90b:5303:b0:3b4:41a8:7850 with SMTP id 98e67ed59e1d1-3b441a87c7bmr35543642a91.6.1796211662219;
        Wed, 02 Dec 2026 03:41:02 -0800 (PST)
Received: from gmail.com (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm65285647a91.15.2026.12.02.03.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:41:01 -0800 (PST)
Date: Wed, 2 Dec 2026 19:40:54 +0800
From: Gris Ge <cnfourt@gmail.com>
To: Mattia Rombi <mattyro96@gmail.com>
Cc: Andreas Haerter <ah@foundata.com>, Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	stable@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Stella Liu <yu-ching.liu@mediatek.com>,
	Leon Yen <leon.yen@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
Message-ID: <axADv8ay6IjAzhR1@gmail.com>
References: <20261025140123.12056-1-cnfourt@gmail.com>
 <20261106055710.222567-1-ah@foundata.com>
 <179620767096.34185.3417221790955648382@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Z2Z+q7R9NwzMhjQU"
Content-Disposition: inline
In-Reply-To: <179620767096.34185.3417221790955648382@gmail.com>
X-PGP-Key: https://keys.openpgp.org/vks/v1/by-fingerprint/48FD6FAE515A77B48436821C8789567B8715CEBC

--Z2Z+q7R9NwzMhjQU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 11:34:30AM +0100, Mattia Rombi wrote:
> On Fri, Nov 06, 2026 at 05:57 UTC, Andreas Haerter wrote:
>=20
> The aftermath was the same as yours: WiFi never came back, the reboot
> hung on services that ignored SIGKILL, and the machine needed a forced
> power-off.
>=20
> I have no reproducer and have not run the patch, so no Tested-by.
>=20
> Thanks,
> Mattia Rombi

Hi Mattia Rombi,

I have a consistent remote reproducer script using CSA(don't want to share =
out
publicly) and confirmed the fix of panic. And also have been used this patc=
h on
my laptop since I posted, never panic again.

Hopefully we could get some maintainer review soon.

Best regards!

--=20
Gris Ge

--Z2Z+q7R9NwzMhjQU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEESP1vrlFad7SENoIch4lWe4cVzrwFAmsQA78ACgkQh4lWe4cV
zryb5hAAy5nCsKnia7DWk+RQFccDftIu20cmprZKCtuLIDTM8kId9GEBSDMH6hNr
EfrZRGfqKI/iEBKvO6roOh1pn/knJ6LdaSGtCqvvf8yBxLyRuSeN5GJNc0xEEEL6
zhiSXJvCjMBHp71VYphV+U4E5jQJCTFYLFDVGGYLQWrUzZ1wVn6lHcbmLGU1GMOr
NrT3vcDlSpYERb1DCfK+u7plgk6esYMw+hIqG2p/bqclLs6EZbSGXcGrPxWsdeQY
GPg2slF51Pzng5ZSP/SWldD2z6Qz+teB0+Km+XN2GjBqFFDiioPwx1hjTtAaNg/Y
kvzMRzw7qDXFFxYZ3u5Qsj7c5v3J9iObG/D8/ar4xiNYNSlVz1xklAmFac31dO9D
LkDzraCxa32CI0GRZQZ7KaZjyHcUaaSKAieIITCyN0R4nCUFH/sNaNAPqdXpyZ9k
MG4xFzHqMhxqri9o7Nqda6Ls9vSlexN4Z/L/fJktBFauuH/6hwRDPhFt/NIB/Lfe
VkzjM2obk3w5tXUsptYLjd+1HFx/xPYoV7mVqeExAPWsi6ZtdWDigArZskgCfTPe
iSUCUQdfzsVQHSBAJa8NVPXZthxRjYf3pd9LdRfYrHNCvazMJRacpNB5FGUNNCM/
Ec2mxTUg80yYlkGmB+KdEKbOl1uXTSOaG3fzY4z5vWAmoH/mbcQ=
=pPaB
-----END PGP SIGNATURE-----

--Z2Z+q7R9NwzMhjQU--
