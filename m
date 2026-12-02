Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208290;
	b=xP4fu1MMJ5f8W0MXyggccJHWoGGIGutS6oqZc/Oj06lZAZRop44eQixV91QtOBK7G9Jm
	 XueuHHPCaXFkd+d6qhcdw6WD3v7rq3YWYaPR1FRBhR4YmEBfj0yrJbH0ijhXy7VUkevHe
	 B5JdcWT62EOypLB2X8Byybf8URw8o6/QIvkU+lXZiGO+9s4aC//QvxxOmBBuB8PafZMLk
	 DLO5Uj35rd5Q++X9v5HdeaM6mYzsDKuWxRwWJApp96WOzV9gace+X18cLiwC51zrwT8Ps
	 iI1eHRCJTkWoL9FYyGw0tcKMS7RKqnXvd7d5guxLI2dPUsEk62+0Z9HXoiyrMfKRiWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Ps4MPYpLn5RETAIkGVeiNVb5lOg1bYw0FMfBrKrN29w=;
	b=bzC19xIwswgQRt5qYT3E6z2nloQmQ3Pa5SSVzrkdH4LDmDjVZA2ZbjwasjnJXmNTs78Q
	 QWRnuc3XOtboytJKp+TR27byuwBCfxJTc5kR2vnX2zgPBK4iBMMhzEd/NJuzKkImIk88R
	 DxCjaDejDREKlQ/NcWtCIhJtjjkfLGPHWOKigPVzNePVROFQuQd5b5mvhhVJdniZlmgOe
	 VBVYEAXMDeGGnaCwkZCgdpmkFtKVtM4H7bF8lWeMP1wE65jIESC/JwCvLA2eWcZ84VPaU
	 WQwSWdq7g4dzc1SOJZwtJAelmJjFUrSNCZkb2u8IDqwAnZ9v//JAgvOMo/unPAYJpyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rubOZVJO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95159606A337
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95159606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rubOZVJO
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-46556b9e02cso9478340fac.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796208288; cv=none;
        d=google.com; s=arc-20260327;
        b=Vd9FP34J9dvlJeSSlLQY3i626Y3xZb7nZ7FPGiiTzz+YLg0jORQLaPyYGjstnAsPvH
         twsV1ebkWzeBHx7FWhbgRcFCHcnfepGRIRNdUV3v8egHkLJvCOAf7jG7wJuLmQztKp0s
         BlnLv+FrGXvgMcEmNYc+n2IDOHMHBBj848pNvkoWENn/clExYdwAP60zjEqkYGKsIOSO
         7lRIq0FVteC1gXbnYi2bUz/za9htw4TAjmez9AwOX7rwTKGG2P2eb7vUhYvlB/b1fQ8t
         BmAEVpHrGsF26zUuKqRBS+xVKly13tfHJjGvnj803zC8OO1TJjMCG6x7jZcFXp/1ZDnO
         faJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ps4MPYpLn5RETAIkGVeiNVb5lOg1bYw0FMfBrKrN29w=;
        fh=HO3bNZ4bO5cY7/jGYcf05M2jIdI+Izft8AYIEv5JPw8=;
        b=kv6mgVAdaqx4eufsGK2IppTeKW1JrytdgafTgaUEtpWJe4YDtURvJvJPSiQLdA2BHH
         XEM7bOqm+XRTIcC1+lTd/8fuUcO3MhtTYCns0NJOpfSe4yv/87kCOxse2OwahTWexSQ2
         hAO38ZpfJpAWwK9l7med+Hz+b9ouB8DjKzN+VPJUA1ngERsmf8y0rf9EjtqUIp5nj+kZ
         EIIIGRGlvU6hDuRwrRuHF6YMuDWe8CIADKxfncvaqV7JH8CD/IrReiZviaMZWvjDKG7/
         uWWhN3UoFyKvBy/GctMY4RnpVHpgO9gHfZPUCwtr2vS6GI0f9VIoeGhaxbZ/fdZUuRR8
         mHyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796208288; x=1796813088; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ps4MPYpLn5RETAIkGVeiNVb5lOg1bYw0FMfBrKrN29w=;
        b=rubOZVJO9uvlH0jganNiQNVOPgBob5itRjtfmrR/H4mz+jCWJ4Q6b8PH/1VopE8P7W
         li4olWi1K8oyrwJmTQxT1KV9rYNkuYWByrAdc4KVcZckQ8H8Ka7euQM3X6goV+XOolem
         ZBgGrUvb7pi7z8g4mf3mvJotr39XBtC7DKLu9klO1DN7+Oae35HVGyJpcXeNx3+X7NcM
         QdlBGO/0AbppktntwpIj7xVHL0ihZyNmoYbtCfp9sKxMdg/3lw8AS4B7JH1E7ZtmDsQs
         h3mc3X9fXIXzcNJMOzDSCGeEoYRnfFLCLjNuaOfkobthErepR9g7470StrAZGg467pn2
         dzJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208288; x=1796813088;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ps4MPYpLn5RETAIkGVeiNVb5lOg1bYw0FMfBrKrN29w=;
        b=iqC413E+Cp7t94AAwBLNAg5aJmIoK4U/WLEjSOMtZnjzuVYEiXSsVa5e9Yr9Zv+NBP
         +XxkuuLbngxpQbpDYPzbh5HQxUwLCAOx38NPdDEelzJyXC+m9aQu/A7IUD/KRcWv+sag
         yd6lc2jhJVbqqBKNLaFLc5+21BA+XnT2GP0y+iy/ombHovZ+MAaAg8VI28VX38KYeQRE
         OUT+c6okN3mbJv/ljo44FFUmV6hAW2PumWA3bnr8x5xR8OOLru2xtNZe4xm9Tm4iBdbv
         4Y7WTM5OssDLHT+B+WUsTD5O0BW0JBeIKjkATPNo/Ta0Qj7bnfJMqv4vEyn6Ulnku7XR
         GGSA==
X-Gm-Message-State: APuU4Z/2OZTVQItXpv3JlCxAx2AuY/Zv3wPiqmrADOKHak9z0pQZIvYj
	/1dz1bO3EDQYT7rjqg9d2WkBzaqzqrI3xV2r4G5BHOZoUQNyX2TyFJXzm393fgl7U+rLK+0x6Cw
	otG9weL8bW91pppI2I5hJdtZqexMyebU=
X-Gm-Gg: AZFdTZcxl7uEWyLZqSMo66eRpBc3IW+V78sMgDKBTz62QkUwY8BEkrZOw4UaX3Vqnih
	LXSeTmLnkg9bf+66UKYAzAoJ9aiHi2Z3NRRU8EGhgdKGCqSoBRxm0k7seyp825H9dlPG/0zZ7I3
	lEYH4HS029pmI1ly/rTht5bFuBfSBN44+CYIHdmjaFr6T0yM0/tiOlAJKDcje0rDR95N/egxR0s
	zX7FNk4ivUbY+pgQUVtZWHu7zz75RUQPlW+hXgJemQHi7rfH0L1LNd/RuejqccggHpOaEw6LA82
	26mbDjLqq75F82wR9o83eXfmMFkS0kA3KfsBfMcGEpz1Z/6fwnzZUdpLrhOfcvncNmVC8WZlf1A
	fiJsPzHCOViEXfuBGzKDA4zrZj4FN07sLgtGKyV4aEbA1R6OS9b+ZZCLt9zXRa3QyPVzp7K1L3Y
	JrMwKoka+4uNaMsdyMP/ixwYtTnEGtCVQNvAFhVEsWAAhdyTZrLJ1uxdLJOfC+3L4rTsGeIVZdl
	iVsGyitcsqM
X-Received: by 2002:a05:6870:3516:b0:4a6:d389:ea78 with SMTP id
 586e51a60fabf-4bb3b977e65mr27885200fac.34.1796208288493; Wed, 02 Dec 2026
 02:44:48 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202095833.1645785-1-hjf3108@gmail.com>
In-Reply-To: <20261202095833.1645785-1-hjf3108@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Wed, 2 Dec 2026 18:44:12 +0800
X-Gm-Features: Aa3M54rI3jgcftRgGTl6dq5zkjWEoM4cJT50BBzwr832jojVFNVhWXLFNFxAke8
Message-ID: <CABOQOSUDbWW5xsXZ6=cFXvmpQP6R8w-Eu+F0SKNG6DhwMg4Vow@mail.gmail.com>
Subject: Re: [PATCH rtw-next v6 0/7] wifi: rtw88: extend 88xxA support
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>, 
	Luka Gejak <luka.gejak@linux.dev>
Content-Type: text/plain; charset="UTF-8"

Please ignore this patch, I had missed adding Luka's reviewed by, will resend.
On Wed, 2 Dec 2026 at 17:58, Ho Jie Feng <hjf3108@gmail.com> wrote:
>
> This series enables HT STBC transmission, VHT SU beamformed reception
> and carrier-frequency-offset correction on supported 88xxA devices.
>
> Tested on RTL8812AU:
> TX went from 136.0 to 144.2.
> RX went from 215.5 to 249.2.
>
> Changelog v6:
> - Add Acked-by from Ping-Ke
> - Fix reverse xmas order in beamformee commit
> - Remove casting in cfo commit
> - Describe what bit 31 means in the AMPDU commit
> - Link to v5: https://lore.kernel.org/linux-wireless/20261127180034.1058591-1-hjf3108@gmail.com/
>
> Changelog v5:
> - Rebase on latest rtw-next
> - Beamformee caps: drop the support_bf check, so support_bf can
>   still be enabled at runtime
> - Expand the commit messages
> - Link to v4: https://lore.kernel.org/linux-wireless/20261115114336.1739863-1-hjf3108@gmail.com/
>
> Changelog v4:
> - Restore "wifi: rtw88: correctly expose beamformee capabilities"
> - Add a patch to skip the dynamic CSI rate on chips without a
>   cfg_csi_rate op.
> - Describe magic numbers
> - Link to v3: https://lore.kernel.org/linux-wireless/20261112173246.3201729-1-hjf3108@gmail.com/
>
> Changelog v3:
> - Remove EDCCA commits since it causes problems in some situations
> - Beamformee: gate on spatial streams instead of the RX antennas,
>   in case an antenna is disabled
> - Beamformee: writes RTL8814A use rtw_write32_mask() instead of
>   an unaligned 16-bit write
> - Beamformee: drop the chip ID from the debug message, style fixes
> - CFO: add RTW_XCAP_MASK to phy.h
> - CFO: use 0x20 as the RTL8814A crystal cap when the efuse is empty,
>   following the vendor driver
> - CFO: add comment on why min(...,2) is needed for rtl8814
> - A-MPDU: set BIT(31) of REG_AMPDU_MAX_LENGTH, like the vendor driver
> - A-MPDU: limit RTL8821A with IEEE80211_VHT_MAX_AMPDU_64K
> - Link to v2: https://lore.kernel.org/linux-wireless/20261031070950.425176-1-hjf3108@gmail.com/
>
> Changelog v2:
> - Split correcting beamform caps into its own commit
> - Adjust EDCCA threshold on scan to avoid high latency
> - Link to v1: https://lore.kernel.org/linux-wireless/20261029055212.84711-1-hjf3108@gmail.com/
>
> Ho Jie Feng (7):
>   wifi: rtw88: 8812a, 8814a: enable STBC for HT transmissions
>   wifi: rtw88: skip the dynamic CSI rate without a cfg_csi_rate op
>   wifi: rtw88: correctly expose beamformee capabilities
>   wifi: rtw88: 88xxa: receive VHT SU beamformed transmissions
>   wifi: rtw88: prepare frequency-offset correction for more chips
>   wifi: rtw88: 88xxa: correct carrier-frequency offset
>   wifi: rtw88: 8812a, 8821a: respect peer A-MPDU size limits
>
>  drivers/net/wireless/realtek/rtw88/bf.h       |   7 +
>  drivers/net/wireless/realtek/rtw88/main.c     |  17 ++-
>  drivers/net/wireless/realtek/rtw88/phy.c      | 109 +++++++++++++++-
>  drivers/net/wireless/realtek/rtw88/phy.h      |   8 ++
>  drivers/net/wireless/realtek/rtw88/reg.h      |   2 +
>  drivers/net/wireless/realtek/rtw88/rtw8812a.c |  16 ++-
>  drivers/net/wireless/realtek/rtw88/rtw8814a.c |  75 ++++++++++-
>  drivers/net/wireless/realtek/rtw88/rtw8821a.c |  15 ++-
>  drivers/net/wireless/realtek/rtw88/rtw8822c.c | 100 +--------------
>  drivers/net/wireless/realtek/rtw88/rtw8822c.h |   3 -
>  drivers/net/wireless/realtek/rtw88/rtw88xxa.c | 120 ++++++++++++++++--
>  drivers/net/wireless/realtek/rtw88/rtw88xxa.h |   3 +
>  12 files changed, 352 insertions(+), 123 deletions(-)
>
>
> base-commit: f496c65cc2870f2342ff37736dd31d0748588c72
> --
> 2.53.0
>
