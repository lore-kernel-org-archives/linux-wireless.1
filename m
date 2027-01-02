Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798904900;
	b=L1qhPmhTq3L9Amkym5AY3i8ZyyMl0BD86A0Si5CehmBMfcFSZkoTmokhiP4K9aPULlSL
	 p75ipKQ4YFCsGY0kgU7myrHT4jc4c5kjoSw6gXdEPoAPJeoqSORIt4WHLRQGpnJjo5h+j
	 tUuNdaFWJUE/6EJmfmijdNtl12IMnn72h1JVVsMtfnevuNhvUfbC7Vce1SRqUzx22czXV
	 RT7BWg3N3d1n+me3BpIjOwyp1FVI2Am2mil7Biavt1cDJOyut8Co2QNzfBjjduw+nzxhN
	 ozAApkGs0P/As/JAsgpGy4+AMvgrfN1B0s/wQViIj3Z5R56+NnOFTvz/o8hOaExV6WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=rVnZer2oV3Efra789DTe7348swZyhEUYMwxpS2xqc9Q=;
	b=e5VLZcLH0z/vGEHlFyVxhSVMeEthREizFJ3pndtLvAtKXQqEj9ENx1NwgYjZsIy8qHB4
	 xCTjcc+sw2d/3k8bchTvD+GOu/jEFLYew65AAKOSU80xgCrUJRhLDHzPhTqCFoIXtEEbi
	 rBPyQ+Xgym/YRfkVByU0WeNjDGbueTQ6lrxg51rFDh2WBnjmnN6o46N6gDkoArdtRTUce
	 Fo+i/TgPwxdzcPNxqw/PmWUK4ArjNrd3lUrlp8q7MY8gqcfCq3oDouJ/Dvxbs6me5vFil
	 ag6sP23QCSdY75COFlvuSaMa+008REucsfXDZsKTHDIhkEm5ch0gKYMB4u8s6qBfktQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2vvRVkv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F08606A683
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 15:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F08606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2vvRVkv
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-868a694e321so687558a34.0
        for <linux-wireless@vger.kernel.org>; Sat, 02 Jan 2027 07:48:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798904899; cv=none;
        d=google.com; s=arc-20260327;
        b=UVl3nsSxcbqX2DgmKBpKdbnI143EN76P3pOjUzoOfN4Rn1U7iadGYpJzFyJnZmH2P0
         fyl8NaSKR06BBt7q+vFOMABfF/ZHXDcNVisKnVUMqxvHFhrT3CcJJsBbVl/nbdcvDPqH
         Zrn/eF3tFAmB1xy9eoI+xq2QdQyBLQb+CrfVRpm6T3cyLA6Mv1R5mwTbxKZvsTS/Y0/1
         XdFH1lUosuQbK9eJRkUY/DVwk/dkJNmWfsiqkJZ5kiOglk8tatDUPt0QywV78ynJZZSN
         Pafstt+GNwtWEfBuym6tAe+8y3aQwNLkKVZ/8vvje6zzJOY7Xji40Rv4FhRxZ7SZfyJC
         PmZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rVnZer2oV3Efra789DTe7348swZyhEUYMwxpS2xqc9Q=;
        fh=8LMbKSpsTPopwg5qKfcGzPp9pZATWDOKGTkUMP6esKk=;
        b=dLLR8edXPdWnQuk1ODwI892jCNWYmDFnhjSzoPMU7SDhELghYf9K4948gMLzzJLCQH
         rgi42mn5AZA+dvN0LM4QsiGqWVSHxKbr7z1kd1fDlPAQsdepJxYBpO4+VNsslbi8uf3G
         H6Q1bjTTcV90a0Z60K6yIwKvb83Eg5qJ+ir+Vb3rS8mXSzQybPmXsDP7X7sD/nlXzRH4
         0qInntVkb52iE3C+9+kDAHFYXqg0ew53nuv5RfdynqkZvcwdL+tvFybxU2GAU51F6/q2
         FpClzaqSiCLrTEjZkdNfvyAS8HUK+tTzeUURupO8oiS56VJmb3I5PVsYdpv1zawxla2l
         3OyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798904899; x=1799509699; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVnZer2oV3Efra789DTe7348swZyhEUYMwxpS2xqc9Q=;
        b=P2vvRVkvdxPMXD9Guy0gmkuSKfyxKPpI90dS2Bzoa1qDTMYDU+Dsv1DooNfPj9ZVEI
         nQGQGBe+CsgEx6WUn9jn+7TvuY5ROWRHbZ2ljKW5nfIjKjMuohhNY357Xe09aO/msoR7
         CQFVP2pGzMwSyaILSyx3aHpuhE6DNWbOHDrAkST/+qdiscpTxdcYRgwyzB0aYYBIMBS9
         KALuvcxIrYdZgOFFFsStewEDS/dbfdab0zQhPdtTBTVrbPpMG0HwTwCt9d6XN9ZfC+18
         d9G49YCl241n4TuMUuxn2okcfJo/4tOtp3g/Z8a6CEUDx3SMLuMg5ngSOXLt+MLPHzOz
         Dtug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798904899; x=1799509699;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rVnZer2oV3Efra789DTe7348swZyhEUYMwxpS2xqc9Q=;
        b=Xs0zBgmdNGUgNfBHlt9E8oj2BMaLkIaUAaJVnYyo+MUUB1GmrtGD49HkQ6NvuT07Ge
         wv7DnSGwTTCNeNTPJcjIXVH3VEKUn/gxD/HhgdMIyxHzcazgTGqk/EcjH2k4qUPAIy09
         FcynfxqEwvMAJ+W46Eq0xx7J0kAatvNm5LnXvMBs9sPKTPuM297lleFy0hgH6sY8AeTT
         9nefkLYwP7sbseiWpV5R/4loGoWWFYcwPrpNnHO7ROyFXIiQHEionW2lFavpomQscrDP
         5xKs5Cx3JM7o93lvS13JmW1aA3N96KtXFGgR90tFzeA8nu3gOGwMdTpd2oQKmY8bjbvJ
         zrFw==
X-Gm-Message-State: AB4q+uEtVan147C2T4bWSOXJUGFMdEx47ydQFBwDImSAhgsNDrSRH/l5
	XvSHB0kZ4aRnxKGsflIfxXcJXgqj3Ow9ltcC5HtQ/GIS6LlfOGYVozmgkhuWd43zqPCkfHC/lNS
	naZvtE+XSBQVudHIYi5KySAEStO+zY6k=
X-Gm-Gg: AZFdTZec+D4zpAx02wxf98Iv2tY7dZgwLRw+63BBPbLg7hbII3lLGs8ZDY+XTosmIgE
	90NNer7jzf7ct8XQrkkh4psVefYYTDpCtGbQ1NdxmeXUwvbPI047LM0pMljQb6tErAyefP6gQnZ
	4BobWyQWKV8PBqS6fd0WLRU38BG+ebOhKnZiuFHYkhwInw+7OHwJBAUiZVM3jfQBKZQOkRWhtv9
	Zcn6qeWGBpatFdYmNempUCBp2dmXrQ4M+imxUt6J6GdJjtHhH5PKtK5tPjpHyr2oLxFdo/WKjCW
	lrJF/2UkHpZ9j+vJ8U/Jv3C2BoktEkAyQKAqkGfd/2/sOJsJC5WbgNSuj5hGZcuppR7gP6jYkWe
	2rsuPtCTP02sXZNLcKOD8w2CYz0LQwomEuVVNyOgRLXvzUFbIEfCFESrJGf9LSvzwhrSC/Yw1Xq
	9G+N/CPJzSMW7kCfcRpG623kMvfQnYkHDUzpbNwceO+I0pdYWdHKXz
X-Received: by 2002:a05:6820:200a:b0:730:f716:e8b5 with SMTP id
 006d021491bc7-73ac4002d54mr25518116eaf.16.1798904899376; Sat, 02 Jan 2027
 07:48:19 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229124921.699650-1-hjf3108@gmail.com> <20261229124921.699650-5-hjf3108@gmail.com>
 <711A414C-6262-4202-AE98-27D154033884@linux.dev>
In-Reply-To: <711A414C-6262-4202-AE98-27D154033884@linux.dev>
From: Jie Feng <hjf3108@gmail.com>
Date: Sat, 2 Jan 2027 23:47:42 +0800
X-Gm-Features: Aa3M54oRtbidBaLQ9H3SzCF-ZKJs_N0xKIJeVSvhWpW-WiTnIHclrSCABzBZ9Hs
Message-ID: <CABOQOSXPyABZ7sTNUctrBPA=QBsp-su76L-V0i7D3iEk_--hBA@mail.gmail.com>
Subject: Re: [PATCH rtw-next 4/4] wifi: rtw88: 8821c/8822b/8822c: Report LDPC
 and STBC
To: Luka Gejak <luka.gejak@linux.dev>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 18:30, Luka Gejak <luka.gejak@linux.dev> wrote:
>
> Hi Jie Feng,
>
> Thanks for the patch. Two comments below.
>
> On December 29, 2026 8:49:18 PM GMT+08:00, Ho Jie Feng
> <hjf3108@gmail.com> wrote:
>
> > RTL8821C, RTL8822B and RTL8822C have them in the PHY status.
> > Short GI not implemented because it is not known which bit they
> > report them in.
>
> I noticed that ieee80211_alloc_hw_nm() sets both of these by default.
>
>         IEEE80211_RADIOTAP_MCS_HAVE_GI
>         IEEE80211_RADIOTAP_VHT_KNOWN_GI
>
> So for these chips radiotap still shows a known long GI even when the
> frame used short GI. This was already the case before this series. I
> think it would be worth addressing separately. The VHT mask is also
> used for TX status, so we'd need to take that into account.
That is true. I have no idea which bit to read to see if it is a short
or long GI frame. Maybe Ping-Ke can give some insight on if this is
possible or if it is simply not reported at all?
>
> [ ... ]
>
> > +#define GET_PHY_STAT_P1_LDPC(phy_stat)                                         \
> > +     le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(29))
> > +#define GET_PHY_STAT_P1_STBC(phy_stat)                                         \
> > +     le32_get_bits(*((__le32 *)(phy_stat) + 0x01), BIT(30))
>
> These are the same on all three chips and on RTL8723D in the previous
> patch. Maybe put the two definitions in rx.h so we only have one copy.
Putting it in rx.h feels to be quite out of place though, since the
other definitions like GET_PHY_STAT_P1_RXEVM_A below are all in the
chip definitions instead of rx.h.
>
> Best regards,
> Luka Gejak
