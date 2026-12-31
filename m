Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798701887;
	b=MDHGuqIdkgfw0YUxnpIiLiLWke+PlqbilpupFAiwC4SGqTle4dyIHF5QMCEpSH/QVoCE
	 sPOM18rVC7OrGleNgt0NbYXhF4KA2sRnPhesW9Aq2zm23nlRRBgpXbLBbTudNT68iSjVj
	 3z+jwjq4cZarT9jcDkSmoj7O6mN3y+55Q0luQ4cBnAIFAGx8LQOrcypNPMbkxoxZx3PRV
	 RrTzmhfUuSTSnGBHlDslOudleh0m8PphtL97M3TSab1aYpMr5IYKQUZ1U9rHuDS4Z13xO
	 hFTZz4slNUUWkx50OOqfl3BdbtDse12D4ftURet0N4k8mbJHZp+rZfpO8X/gvwCKbnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J18mb7aXI5rl03NSF1eQ4wB5qdhRi7b1AUXfBJwlH2M=;
	b=wZALp8iC2+HJnpdN4HrjhAfOdgw08xLXmo6p8sPkzRl5UcgP6vEjUnc96tfF5HSSO9VB
	 WG8FzrKpZm6UZ1AkRcrblnRoXaftXBVK70/350+01N6Tc6E+09jmIbzg8sn8MI1AHb+7j
	 RyHCCXzXtzVTQ+jnR3XAFqEMMBd2FOu0X74DuXR38R4lQwYRMv82xqOv9f/x/w9otcAzB
	 VZTnPiD0t1LMZofvNgEEnZqMZFIwCLsY+azatPmjfUY4ofdcE00mgjkXmwaLY4662XKL5
	 GKzQ75wD0/ZMInvKlTI0c1mnrXfRFTdPo6Ai7e4y6oihXpM75BltiL2Ej9qXC2gnBbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OznA9rNu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE70D606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 07:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE70D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OznA9rNu
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so8553603a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 23:24:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798701885; cv=none;
        d=google.com; s=arc-20260327;
        b=HmBuJmhRFZv9tkt6NP/6lqWppbrE9RAH0FoXpSj6uVwgRwaHzUEg4RNCI3DomF5qNp
         EVwqcKtDO+IF3WEUq9hj4K47DFqLsI/rxgUvz8y8ca/NjVoSgjz2ZwR0aleEkrCK4B9b
         O8AedN8O3sfQZRtsOoRB//TGM7wEA0xDZoPkg+P+JBQ+2x3kh5hJNs2/w31gi4WOfAoO
         gBO4unWwQ7yFTGgM6poNkbM8FPPkntCk8LUSgnA+rXyXP3bxenziT2fwFIIZlt7wgRgL
         sCtkfGr3kERDq8AkgK0vplquQX18LvnzUCr1LUvlwik3m1v15hLU4nh0qCDrtisp7FaJ
         T3Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J18mb7aXI5rl03NSF1eQ4wB5qdhRi7b1AUXfBJwlH2M=;
        fh=QXaJVicfkm6yzmgioL5jsiJrEC3s2ivH2mtEGQX0nNY=;
        b=CXtd+Pwi6Gy0zVAMe12VrJCC9V4JO7z90Nl0ED+KBt5W6MlkxaEyMW2unhMSLdKgUl
         Q+rnvXCmtJpWv6oU/aABee/p6WKx0yNJvc1WuQRYWK/As9YU/3ruUR3UgsGCRIVaZms2
         Hs9BUMrXtidFvIKkncUSCf+ZTAjbfieY3PC2kq+maV99b4BgZWfc6VOhB61H7qD3iCyg
         jl4A76kFc+Br+7GtNOtuOkiFQFBxQ87js25Dy71dJqC2FoBfA1hfReMS+++fx2CCiSrD
         StXG3D2iB+a1jSCJY5wUr0A3teNIey2plCfHe5iujEiwzXXQFCwS6V/p+Z05SOhHqSEv
         PObw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798701885; x=1799306685; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J18mb7aXI5rl03NSF1eQ4wB5qdhRi7b1AUXfBJwlH2M=;
        b=OznA9rNuoiwvX5O0S9ywfCqnZny5OxEx8Z+D0aOdzkWziaKqgmBEUT+5rOnIUxWWQh
         rHXo8MFQwxeBn31Le5qFtwWP27CRMK7jzi5pMtnKXlmZn5z4xQ3L5NQtF3dE1TF54c51
         PdKeE34Ehs7vqILhFSmMUX7HSe3XMxsBKNeR9awSiI2Ptgcsdut5SqBumlZ36RBK2yTz
         YoCbIz0sGHeHK7DXih87Y3PnXUCrs8MaZeCyy16WXgF4brR6wbBj72LyGMkYep/w/aoJ
         g3ixORsXTNu+6n9Fmj29m02PvL5zs/UMTp+KJH06YAYWpDHjjhjMMMyU1ZDEdsgpgJRb
         OhVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701885; x=1799306685;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J18mb7aXI5rl03NSF1eQ4wB5qdhRi7b1AUXfBJwlH2M=;
        b=TNR6SQioPJeE6RmXxyHbB1GFHwcpfC/cGURSa5QvJKKQoOBVwNG8kra1N0Lb4ZMFrS
         Xl8YypW4RWMQetSsE6l3qfYUFyhwlfHkiKBySpMvga0QA5i66Zoblz4jXJXS7MglZ5s2
         lzdvhxWj6/puZwfloBvrDgde+JD2try0SZXxEKJDLE5WA81E2Jh6y8dAHN6QCKxkwC/0
         Dl+vjS0f5836rSmnR/bfl42xBV5N4QGHYkzcSdpaaiqjTRHUxED35X5AHAIHgSnMd8N6
         maFzym/pvUaFbAyE+mNUgJBR5bj1T+EcetdtPtfga64v2p6i+Ora0yJyevq+ON/MECDk
         UqVw==
X-Forwarded-Encrypted: i=1; AL+hErHz50DTdsMJFLNBccsG2S5/Laje5s59ef55D5B72Wu4+wABhKFERO1QFzV3/XJ7KgwmHxqAbOFXStFxeVWlVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFo5UTAfo00mUuljsAeUhTzBi1tug6SqEj+hfQImatf2MN2/aR0
	6Y60KLuADgK3+n91j+ex6MnWRgLBIXQYMb0oJW6y5l0glk4IhzEV/EW10PkfRAlt+VFGVe44Dbt
	ZwnZDBvr2sA2wKJjHE4Bm4zY8jQyDtEU=
X-Gm-Gg: AZFdTZfL9G+JHzy3eNnaRp0OxmUUYJkmGAvhbr8KwLrPLnXr1uzI8rgSHKcEvDc0gNm
	rbORE3+sAv8iQM/z2lzRFW9J/q5bw6wldFj9v1jnY1idKemcPrAeIZVcs0CFcEwS5aQmM87U4WX
	UK9TWuJcKh5aR+GLjOnWTVHyMd6scsvgMY6Cp4HlsI+PRHfBG1P3jalXx6y15qdr9qCxD5BwpWD
	rDEXIuUk63324AqTVllEF6dN44KlftoKR+d2hKcNIzq2CoOIN9xMYo76KWvO1aNimpn3rhekXZx
	s2F6soMiOlJ+XcrVxDBd8By/lP8M0eQxVlzXJY1GS+lvqTLH7g53z+Y9042El2v275yMZNyx6IS
	lUGvSotfBKI95LE0dgWZe/mWNyOIgnXhVEeIINELvYxGv0U+4Kkg8PDhUoERp91aOhLd9duZVAK
	NPhiI=
X-Received: by 2002:a05:6402:1d4d:b0:6d3:c664:4b0b with SMTP id
 4fb4d7f45d1cf-6d3c6644da8mr14381990a12.42.1798701884986; Wed, 30 Dec 2026
 23:24:44 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229071909.3793879-1-wens@kernel.org>
In-Reply-To: <20261229071909.3793879-1-wens@kernel.org>
From: Ping-Ke Shih <pkshih@gmail.com>
Date: Thu, 31 Dec 2026 15:24:32 +0800
X-Gm-Features: Aa3M54rU05ZO0aJUnSzs1r4z_IKHGe_LVkSxtKefFdTsa4wladupMa_wreqaSO4
Message-ID: <CAHrRpun5HB4MJ+BE5gP3B00Jj9khPwpcx=9tkH-+2rmDBc14Ug@mail.gmail.com>
Subject: Re: [PATCH v2] wireless-regdb: Update regulatory info for Saudi
 Arabia (SA)
To: Chen-Yu Tsai <wens@kernel.org>
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org, Mohammad Alhomoud <moalhomo@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Chen-Yu Tsai <wens@kernel.org> wrote:
>
> Mohammad reported that the country SA entry was missing a rule for the
> 5725-5875 MHz band.
>
> Besides the missing entry, the existing 2.4 GHz and 5 GHz entries are
> using old band ranges that line up with the channel boundaries, not the
> actual band boundaries commonly used in regulatory text. Also, some of
> the power limits are incorrect, and indoor restrictions are missing on
> the lower 5 GHz bands.
>
> Update the rules to follow the regulatory text and references:
> - Band boundary frequencies and power limits use numbers from the text
> - 5150-5250 MHz bumped to 200 mW
> - 5150-5250, 5250-5350 MHz bands gained NO-OUTDOOR flag
> - 6 GHz band reduced by PSD to 200 mW then further reduced by 3 dB
>   for lack of TPC
> - Missing 5.8 GHz and 60 GHz bands added
> - wmmrule=ETSI added (per EN 301 893 in RI117)
>
> Also update the URL to match the updated domain name, and add the URL
> for RI117, which gives the technical restrictions and applicable ETSI
> standards.
>
> Reported-by: Mohammad Alhomoud <moalhomo@gmail.com>
> Closes: https://lore.kernel.org/wireless-regdb/CAEAEWWvOXxk=Bu0=F233pDiOQh-Yg7upu4d8NrcfyY2DWPKf=g@mail.gmail.com/
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

> +       # Client max is 250 mW, capped at 200 mW by 10 mW/MHz PSD at 20 MHz;
> +       # RI117 also mandates TPC, so 3 dB less without TPC
> +       (5925 - 7125 @ 320), (100 mW), NO-OUTDOOR

Not sure if you intentionally keep this unit in mW? Other rules with 3
dB reduction are
in unit of dBm. (Not really matter)

Ping-Ke
