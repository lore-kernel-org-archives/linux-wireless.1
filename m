Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797370788;
	b=KTdjZrnIRfewjs/gJU67YDInKjjnWrqwCoi5+5z5F3/7rX85XPkjccAO1by0e9Wwsdtk
	 G0X6I+HuPLkY9VFH51TVGtmDS/ny91P8YzWE54DkjPX2oxp1TMK/YBTjyDLFzXKzbHgNd
	 KocMDa0YqgpqUbxwkFyqjY+wk9nXY6+r1Ziyx5LOueIMyd1GjeDEEWU70ogaKFPZzLPJk
	 fOG7DPzCjCtfce2E+xmENeiCK+4mHh4VO2CKgTazF3J1O7Mv6rztSs6S+g51yae2gcxPP
	 rwH9tIPJlBxRw8kLKr6vuL8+EXJHz48ggVkxcIFNBJM8zpZoms86AAYkdIvL9vIsEZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5iDSDwODl2M5VcPWpwYpM3fnfw7tkJ2ZH5oJYIPUD/k=;
	b=YhHlYubAQoAdzkDMM121rxhQnuvKYv/7G/iutWKMfy8N8OgVe5X3iJObyD3YsqWw+G+T
	 NNoTz4r98cCwxcKbOoW4/vnm9n02f022LkBSvvgiRcO99lHhtnvAfegyOKvR6XZosYrQ6
	 9iz4fjP/dSDkc6A6udca6hU4s5eVmPAKNqBFbXsqnY/xpkw1vSNosAp5riNLxCQ+0PcHs
	 J7uLndHUpqpa/3UvLweyNlkZdgBvEfEWKDdYoUzIRUY0YVFg2ZX+RhAT8TlHvOI3OVsD5
	 4ykeSrFfBpvqYQ0nz9orPvmJ8u1Qz65SBhh/BTy9ffN5FIAWHTMbNKuJ5hh/yFQEzag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S/4GpJpz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B53606A321
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B53606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/4GpJpz
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-53dda625f63so790766b6e.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:39:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797370787; cv=none;
        d=google.com; s=arc-20260327;
        b=Kmjr7BmcvXUqkYC7++HJfaNlmAisK3CNa7XnV84cUujG5VPz0ZhhVQoejYRIMP5Yn+
         j276kdXVOjOxeBrSKDMU0NbF7q3w+HkiV7xAJvE/heEf4ljE+HgAxfw1f5xLJBfxI3HI
         cvCkDfz/FFTxeG5tXdu3ECjgbZb2UXyF+jYTjJsJQpI15ulRmbMocdKCDdKonzl49KZj
         bbC8Ms9SEYtyayLSn+NFm+2goAFPXGVPoUM8oYFiBzf/U6dCMtzHtcj1ulaiqXwBVjMw
         DbCbKMMP3uUC5Tr8DJRnDW1Tie5q/rZ0i8JhnRzzzavkTLdW4kco1bsKPqRTLadVWOJU
         ++ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5iDSDwODl2M5VcPWpwYpM3fnfw7tkJ2ZH5oJYIPUD/k=;
        fh=KIyyyZxorty7mdeoH8XMFnGZ22YuVmG14vOGOuKAVbU=;
        b=bZTFHF3OH0ndVlnCNjiuUeGvLQ35VWko1YeyIxqMWGTxjYxExs6d+TdL+29RuiR2XP
         Kr2HLR4iQUmA9ROovoKeqrvISvSSGyQlBRGOe/+aaSkfmTH14FSGt0vQPwtLHw4uw+UN
         SdtrliJYhhcojcmPJQLy2JpoiNOWOao3HzTg9LJrYizCQ0/iqXhPuNAYlMlzg9MUpqpg
         4MMkRuXDlGGZFOEs7jhJ2x/5hPUH4NW2dlOFQEjWu/mf9/8QGVY1qVPWIArV/EeFvljp
         rqltWqMOiOVWszy+FXzhhlS4y46yJ4ftvkwF7YRurOOM0iaXRlr8/mtYVfY17dADnq3R
         Fk/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797370787; x=1797975587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5iDSDwODl2M5VcPWpwYpM3fnfw7tkJ2ZH5oJYIPUD/k=;
        b=S/4GpJpz6D1TaIsr+s/HF3V5bZcxRNJ6BKNXeWn0we+d/MjwyS/i7875ataonREN9W
         ibs+3sWb174F4JXwQhgZIbrfO4lOmZSFyIkWJdsfcnAAwp0fmZAH3WIeeOKMJJ95SjnV
         /XrxjRXeSex4HILb4XY8ycKKEBJJGVNnAWW1EKew1uxPOkGth2m01exYYKZf+zOwvoKQ
         +psr2mGT8uj0kCvna+QX3/ddG4QKETgufthiNwT/FB2b85lEtzMAiAmMOtgV1J93/Q9X
         Ed7G3vjZkBbODsCP5bb1dTMUBNbF8x631hjL43de6v+w2HGHeoiVb031LanQHFX0YrLI
         qbVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370787; x=1797975587;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5iDSDwODl2M5VcPWpwYpM3fnfw7tkJ2ZH5oJYIPUD/k=;
        b=W+/+PAkrGf6RPIka4+zXOYQXPeoVSG/YVDEz31ExJE96M/eMgHRpAys5eU2oc4ZddW
         9TyFjuq0/Y+pcmDgyG9nb9vOvOKwo17WNj+X6l+XU2ZnQnQsrhhF0QuoUfjTQzxqzOTU
         VgGHAJVZVuqY2NDHh3a+uqCf9g9sBUoNT/Z7gDe8p/gYtRV+qYdLOaEBEzCr5I/zHBbw
         Lze0S9tGP5O04143V2XCcpTrgHw4QYhSX/7qWJWRnk24M7JSErjubUtnd8LF03UO8zW5
         m0HS83Cg2SHkIjq1V1TtxM7MoKAyKQKx/wWyID816jRSBCkO46PUONe4pR4MlOhXg2dY
         OMVA==
X-Forwarded-Encrypted: i=1; AL+hErE+nDfEK6wJwkG+iR+pTm9Hy21LPnaMteTd7E1xNCui0oOYH2xsm3gbmy5DiegrNU9HYM5Cw24o80MS52xKZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVqNs3ZN3Ac9pTBZxLZ5g/PM8Pg0yjAt/ncN7O/O6JWiqV7pLM
	354wtsgzOT3i+gcLBewFy6+MU82CviYFt6K2FeLJL7WBkH/jDWAFeo541jBamVzNFNNkecQh9A4
	68YfWT+QTBtUoY0lrJ9O4TEv5NgEHYn8=
X-Gm-Gg: AZFdTZfFfqMdPd9l7gzydOT8uaFau1F3tKcVPi9bJ2I2guY1E2vlAGwSokg/Td/D5rk
	W6Kf4aRkoQbhE+P0xEf4jqY/1A5ItlfzX59KMM85+sbCbMR8JRXXTwR7SDCF5MxHD6qnL5IJJ7w
	89N2ddnU3RbsxLNGqUO8royO3Ga7UjwXQqOy0N2ThGpsrx8tThTdZAzmgWFEZ8y+jppw/aK0EYj
	m8PQU2WJTTyMrw8wy+8G/v7S5LLTY56uWC6oRqIjw7bSd2e+bSv3L+j6f4aMT4LYo7HLdgJTm0p
	HPBrPE4902lWj7y7A+aNqRCFfFZyaWNd3Bt0ZTYhd/l8qPd5Q+QFsB9kNYzMmqOiVfxHMq1X72o
	J5McaekcIeUd7tqyV/0GaLRutkfnAyfSU+Us5mgCQrYnzFotxT28BhQFp5XDTWiZDN3B4WWPrYT
	0p0uThfB/VCyEuEHo1xdjQduVATdBulQr+vN1w6es=
X-Received: by 2002:a05:6808:319b:b0:53a:ff9f:4d84 with SMTP id
 5614622812f47-5824232d982mr128612b6e.2.1797370786986; Tue, 15 Dec 2026
 13:39:46 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD_8ym9gtjYJPPBRtm=birBj3CWipgY=k5=YwSqEMfaETkibYA@mail.gmail.com>
 <CA+bbHrV63Kk_67NsJK3JHte_6-k83wyBayu2c02dJ7kZZsvn8Q@mail.gmail.com>
 <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com>
 <20261209181516.18605-1-lucid_duck@justthetip.ca> <CA+bbHrWBrG0_8=piP4By=BR5_U+awxqokTVrHDGb=AayQYqRiQ@mail.gmail.com>
 <20261215211606.19033-1-lucid_duck@justthetip.ca>
In-Reply-To: <20261215211606.19033-1-lucid_duck@justthetip.ca>
From: =?UTF-8?B?w5NzY2FyIEFsZm9uc28gRMOtYXo=?= <oscar.alfonso.diaz@gmail.com>
Date: Tue, 15 Dec 2026 22:39:35 +0100
X-Gm-Features: Aa3M54qdpgOQr6oUxpiyuy-qjr9-qbqXMN5HeQjIOIGGA7OKDZO_bG9jWYKqU18
Message-ID: <CA+bbHrWZoAHK9Fy6vVNHD+GnmDsiRRa3iouJQNsAz=2sQUtDvw@mail.gmail.com>
Subject: Re: [PATCH v4] wifi: mac80211: fix monitor mode frame capture for
 real chanctx drivers
To: Devin Wittmayer <lucid_duck@justthetip.ca>
Cc: synicalkid@gmail.com, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Johannes Berg <johannes@sipsolutions.net>, 
	linux-wireless@vger.kernel.org, fjhhz1997@gmail.com, 
	brite.airgeddon@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Devin,

I've prepared a Kali VM for testing and I'm ready to build a separate kerne=
l.

Could you provide the exact Git repository, branch and commit you used
for your 7.4-rc2 tests with Felix's mt76 tree?

I'd prefer to reproduce your environment as closely as possible.

Thanks,
--
=C3=93scar

OpenPGP Key: DA9C60E9 ||
https://pgp.mit.edu/pks/lookup?op=3Dget&search=3D0x79B17260DA9C60E9
4F74 B302 354D 817D DE38 0A43 79B1 7260 DA9C 60E9
--

El mar, 15 dic 2026 a las 22:16, Devin Wittmayer
(<lucid_duck@justthetip.ca>) escribi=C3=B3:
>
> On Tue, 15 Dec 2026, =C3=93scar Alfonso D=C3=ADaz wrote:
> > I'm not sure whether your request was specifically addressed to Glitch
> > or to both of us. However, since my original reproduction involves an
> > AP VIF rather than a managed VIF, I think it would also be worth
> > verifying whether these patches address my specific scenario.
>
> Both of you, apologies for not being clearer. Your AP setup is the case
> I'd most like to see, so if you get a chance to try either series on it,
> I'd love to hear how it goes. Thanks for sticking with this one.
>
> Devin
