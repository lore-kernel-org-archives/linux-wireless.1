Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717183;
	b=eJnKjQxtgbXxFf+LZe2KhTpRxveYklbKQHmqcJEp87xNH8nMX15eTsZoFmeaKcPXWs8I
	 WqwGN4wTq3oe3McJB/Ao1/g+wynfzyuigos+EESMvAep3H/pbL76/WiEhplaxOm1oh/ea
	 nI87yBG3WnZGOTvzMdyjNqil7EHklxscXBNd9P5y9OE99Jhoi4XAFPZMJZhajJ2/x6Rxo
	 c2d25KGM97VlCQe6vf446Av2LTMGVdKOY306OHfImEdrzx0K1GuI0tY8wL6qsg0VVYAgG
	 Eth2sBr0gzQQkxpy46yaDiZQleTZR1e7/dfUMgz9ATNTFzD0+hMlEkJhhcxgVzAhlZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717183;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4DZpuQwOw85QbOThydyQ8xOpcxsXLkLD454N8W3pCto=;
	b=EvhdcDDDZhsNNOFbXg135/SM489Oz6sjp5Ge/MLmoWnW6OmVceHjpQnwFf66x3WpgwCC
	 +LnOU8dUxhGTnlh+KjkKUu4tvspdvO6H71eWwMbF0nIiLWuiz/KNT6l3eOmmOjAcKNww2
	 FK8kak9KFoujpj4KuRQ1OIO6/f/AIS452nNuLXuTjYFLoGfw9LEFTh6/9YYjzf9vCfYqI
	 LGE9pVGLBjUl02qFPkEZ6vzukHv1aYrkVNVnH8IgUuU9qkB2T8+93IRWP+blWe1DNIifC
	 xA27XSQGrkyBFUfIL2kY4NsW4CRvg1nflB1ej40XGYwpnBLy/XOu/2fJe5H+BjlAx9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQKTo67I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FEF606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 11:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQKTo67I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68AFB1F000E4
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 11:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717183;
	bh=4DZpuQwOw85QbOThydyQ8xOpcxsXLkLD454N8W3pCto=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=FQKTo67IQaP81fwo09kgx3d91Ry8ZcnRU7psaacTxh5XBfKbUdOQp0lAoEolwXbVe
	 YpL8ZKvMsLeAXKwuyN4byyChQJUVLvFp2CEcB2IzNOMX1sPqQSkr18df8u+vAthdQs
	 gPCc9J0cN3UXtmGmVGgVA1mQdkwi4zc9pPtFFUOXaAwzgt3f7cRetYh6r+X25vMcBw
	 P6GTCO9yfqozJM6zc0FCUSrGQF844Mn/VMFJ+PgnXPI8p2mNFYtevi/rZeanZPNcAC
	 mwQwZDcQ4HD1zE5XjOowZFXWD/YAd++AAMgBKd4EL2FBcdPJ1bb65FAkWfWwrCffol
	 yEe5+eVtA9nBA==
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7dd7535c137so2083136137.1
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 03:39:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHsIT1NWI6ApCxJ8tiMrg/n3i/EnsDG1wyXxc4DFAEAeabEq6ikgt6o/xA9gI95BY0Sd2/oyEhyBOauhhL0Sw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGBZgEc3BUWI55gmSOujrQUcCzwprpq6ZkgpKIWxpCsbJlFBEY
	L5theewNclunIqVdfvcElcWwsOmnm0GIjBlML0c0iJoLVNd29W4dLQ+LGeXW1Jo8/uJlQ2BoLjI
	uUZ9i+poXUXEgpHvUbWbbLwjGKNwC2q4=
X-Received: by 2002:a05:6102:3f55:b0:7db:d7c:d5d5 with SMTP id
 ada2fe7eead31-7ddbfcad0c1mr7263930137.0.1798717182610; Thu, 31 Dec 2026
 03:39:42 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229071909.3793879-1-wens@kernel.org> <CAHrRpun5HB4MJ+BE5gP3B00Jj9khPwpcx=9tkH-+2rmDBc14Ug@mail.gmail.com>
In-Reply-To: <CAHrRpun5HB4MJ+BE5gP3B00Jj9khPwpcx=9tkH-+2rmDBc14Ug@mail.gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 31 Dec 2026 19:39:30 +0800
X-Gmail-Original-Message-ID: <CAGb2v652MFedpSavUOcFfQEVsWSKCp5d9dPj=DiG_EZWNJGToQ@mail.gmail.com>
X-Gm-Features: Aa3M54qEI8DflDzYogcjbtxaLDNVvcjwWn5D1IigdCFMp3JCj6NQi6eeojf3I2M
Message-ID: <CAGb2v652MFedpSavUOcFfQEVsWSKCp5d9dPj=DiG_EZWNJGToQ@mail.gmail.com>
Subject: Re: [PATCH v2] wireless-regdb: Update regulatory info for Saudi
 Arabia (SA)
To: Ping-Ke Shih <pkshih@gmail.com>
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org, Mohammad Alhomoud <moalhomo@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 3:24=E2=80=AFPM Ping-Ke Shih <pkshih@gmail.com> wro=
te:
>
> Chen-Yu Tsai <wens@kernel.org> wrote:
> >
> > Mohammad reported that the country SA entry was missing a rule for the
> > 5725-5875 MHz band.
> >
> > Besides the missing entry, the existing 2.4 GHz and 5 GHz entries are
> > using old band ranges that line up with the channel boundaries, not the
> > actual band boundaries commonly used in regulatory text. Also, some of
> > the power limits are incorrect, and indoor restrictions are missing on
> > the lower 5 GHz bands.
> >
> > Update the rules to follow the regulatory text and references:
> > - Band boundary frequencies and power limits use numbers from the text
> > - 5150-5250 MHz bumped to 200 mW
> > - 5150-5250, 5250-5350 MHz bands gained NO-OUTDOOR flag
> > - 6 GHz band reduced by PSD to 200 mW then further reduced by 3 dB
> >   for lack of TPC
> > - Missing 5.8 GHz and 60 GHz bands added
> > - wmmrule=3DETSI added (per EN 301 893 in RI117)
> >
> > Also update the URL to match the updated domain name, and add the URL
> > for RI117, which gives the technical restrictions and applicable ETSI
> > standards.
> >
> > Reported-by: Mohammad Alhomoud <moalhomo@gmail.com>
> > Closes: https://lore.kernel.org/wireless-regdb/CAEAEWWvOXxk=3DBu0=3DF23=
3pDiOQh-Yg7upu4d8NrcfyY2DWPKf=3Dg@mail.gmail.com/
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
>
> Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
>
> > +       # Client max is 250 mW, capped at 200 mW by 10 mW/MHz PSD at 20=
 MHz;
> > +       # RI117 also mandates TPC, so 3 dB less without TPC
> > +       (5925 - 7125 @ 320), (100 mW), NO-OUTDOOR
>
> Not sure if you intentionally keep this unit in mW? Other rules with 3
> dB reduction are
> in unit of dBm. (Not really matter)

Fixed when applying.


ChenYu
