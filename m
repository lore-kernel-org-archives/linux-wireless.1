Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796179944;
	b=yHmGeTrncSgg1rqPctmLtlTj2Ejjbbu0pKqBA3ECMh17aGUmCgK79KUFiVhzmRZrcFCy
	 aUT7qf83O0fwD+Q10Rvv7mUAoljWeU7SSWBOqmPa4/PGvLpqQMC9m3xlPBzsZAAqtxMzU
	 xMS5hXQsmxIw1CGAUqtgTopayBtq+8SM7na5Bcz1mBk4hjD7u1ssN1JJzunRE9JIi/fhB
	 k0rs6EivoLBtDEufOW/vb3p6PssYGid3Hd5ON17j+480vVXi5Z38t2PtSvJolXluD1cOa
	 omiXct6DQ3APnRmPKVFbC8VcgZTxyvvAr2U1+KALG8Xqp+8Y3K5LRO4lUUOU+EnMB+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+yazu8zbJ9b93r4bz10QcfsuF+IAmBH5EKwbgaU2v/c=;
	b=BOKyIUjOSR+cWKeYn3ILtghg9MTwvvwYH9KMq1VGBUK+t+EbIXjP43h61BTd1rPjLsFY
	 qLQ+sVgc0I0HIwOwWbNCqwctuqhkBM4ci8WRTXIK1DX71V/JStC+DvLQjVV2eRF/p+zZW
	 ABibsovoqP2zGu9ySS+PET28BjgLHbGU9idznNd/OLqiRagL+aeB92psSO7bZ3lrhejX5
	 vYybDVyDKAD2ssubsnyLy01IZSYwEpQOo8rtEqN8jRI5qN/TTB/Aj6w8IXPpCgqP26sHV
	 2Q7XocUL1t4KWlNiuEDouOuBvg4xGq+Lj007aBZ3t0HHM9IcDT2AlezKA7+7WL9fOjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vABwnut6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66509606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 02:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66509606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vABwnut6
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-451a49abd8aso11695926fac.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 18:52:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796179943; cv=none;
        d=google.com; s=arc-20260327;
        b=a3jF8v+RYcKQFXCxf7xGD8ptc6uvjy9HMJJu4j1GJId8P6QnVVfYyVde3QKbcG5/Z4
         PW1LDwgRqih7BjCQg6RXshYTiLCa1puNYrsYLLJ+2jvhBX78SNTw2TMleoeiw/nwJhSa
         mL2uyo1fOz6yuWL13ESltbqzSz5JX+ItFnV81PAY3Vyq3zc95Fxm1wQo9qD7SfuaAete
         q8Ax45yI1FcOcxkjBfBL1aErYL6FGxMelh+5f85GZMjOIuQmq8wSHWdYbS9RQ2gFs4UX
         Kldv2GxMUiyqHh0Un6YEzr1sthyFGR2bwPfeuxrmELmqgxAE0bA9JvPj30tXK1yIdCn+
         DPWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+yazu8zbJ9b93r4bz10QcfsuF+IAmBH5EKwbgaU2v/c=;
        fh=O4h83sYLFyAJEkSqdOlEfM6CUXzXYDQSG09X0CQoFas=;
        b=j7fNf7L4WRMhBh+sClk68atsU3lNEqw+/fjOOzYXWr/9zqFvOK4Wi2udnoIeVENdCi
         6UgMtv2jRAZJzGSbR9V9uTqmGg7LE8LqaRaMgmJ1jM+982NUbDk7IOmZhiylFp3N9XQr
         k+3qD9rUTmorM1XlStkeT8S2LHgHKPZv9BblLEZA5/hB/6q9tMMIiCTEABS22VyLfOgQ
         mnrbv1W7TD5EzSE3Blvm3qxdp98l/ZRElgUHqZiMU9WS9TYtL2bsEzWAJ0QYcrbSiZ+G
         yp5aoRxEPpuNSFW38UXXHDeZtkFZ+CX3k/0pY494z5glQ7RqEQymMtv+J9cVZ7XyEKuK
         9nVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179943; x=1796784743; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+yazu8zbJ9b93r4bz10QcfsuF+IAmBH5EKwbgaU2v/c=;
        b=vABwnut6x4n7xttaLP/LXwqbLgkQ8zRxSUvUv0Xqzo517CDeq/oRSw3JxkP+1QUq8D
         qbevmrHbNRReno5XJQCBRErRikygefo1rOkZQwJt9iiZVjCCCd2cLWrdFrGni3ZA2VEv
         WRf4kzT9lZFnEWtBCRBzwQ9SGEfK2Xs+izja+O8QD1T4Xi3Axh/r1bUIM2fZoLRDjB1v
         kEzzDNHPZhBBf5Y2kuINFnIMaL+P7Cq5AVHH1umMZgvNl854muZ9eoHEoRx/p4tlcy1K
         qR0vRQXRqV+RQN0gyvVm72pBxp2ORJoP8Hz5FNbxK+94auplw/97+lnwNk54TAunD1bs
         nReQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179943; x=1796784743;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+yazu8zbJ9b93r4bz10QcfsuF+IAmBH5EKwbgaU2v/c=;
        b=XLhoEQvdJknm+drLkhbLwMzrJbFiARJbPwcLRySdYoGA2wCvUuiwMMWOMA+ZKKCqiX
         A7uQYR99ErpxnU+YpE7Nk86LriO7zfxc8PMEjCYUSX12RAzSkAaoU3eqRbSrnMEjL5Ju
         wR4QA8rFlt6X+w+mTdWaljOBtI/F0zRKOuFHyEUKWoBvXP+SSgNwKTvRUM0o8ZoWxqSZ
         6zp4kQM8WL3dfDyz4/rzYx3OUQCnEtHz3Y6qUS3OiThoDrH48qr82P6/RwhAMWhIr0w1
         rO1NGBvPLUY8h+yljxhEEzQsPot6x8vc/fJ5K2gk77x5l3i1/hjuJX+4eq3syc4L/zWq
         pOww==
X-Gm-Message-State: APuU4Z9MPw5iJpExdk2TOOF3VZypdruwbkn+jl5xs53Sp6Yu3yUOj3Hl
	lsBraA1/v3XueryAFumv/rhHpB1eiNAWFeHWj3z1vrSDbPWD/82uIyFyGF0JqHaPHMmNedE1a+J
	ne7HhUPLN+GBJX/WOdx8wqnsF+gcQw5w=
X-Gm-Gg: AZFdTZeojxOwx2Qs6x0GIapiWR4gL+I6NqYM843bOrBKhfpil5rEpD5a6vltg+22AsE
	uXkqJjfCMV4bGALJ1ECTvyR+hAMyG6MLz4q5g81+al3nRG3gHPO6l06p4sSeDmGD+6+YMe4JKsj
	thCZQhhG0+sAvL9xQXfH364jXvgeurFraArUGtzuyfOjaf0BF8v3CqrbMPyibNovyhtYTMaGqme
	xc2c8N+6y25f2Sv2PBsGmksB3IytIgOn30mBfHB2LJvpOhenzi+zopeZ51Pvl8MM/Prjykyf5IC
	LkGcad3ana9DK4VLrVXYyiYMROwxLKIBnES1QBJsUKgp7bEkdUwAbsHLdSUYandm9VHRDq/UbCf
	vtg4iTjLV7MEtBcnHwNgxDBY2jJ2HIMlXATJ3TfePu0hFQRXKEesVAIaMLWS27JlIy4lMT2oxvm
	kHIUV7Kg2RdvyUPoMxNhuxtCA6kCl+W43/03b5jo6VkdhpZAdEXH8E
X-Received: by 2002:a05:6870:6b8b:b0:4ad:813b:4abc with SMTP id
 586e51a60fabf-4bc84b1adb1mr35238096fac.47.1796179943362; Tue, 01 Dec 2026
 18:52:23 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127180034.1058591-1-hjf3108@gmail.com> <20261127180034.1058591-8-hjf3108@gmail.com>
 <16c1929d64574a2b9b753f088bcbbaa2@realtek.com>
In-Reply-To: <16c1929d64574a2b9b753f088bcbbaa2@realtek.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Wed, 2 Dec 2026 10:51:46 +0800
X-Gm-Features: Aa3M54oO0iuIEmC_2JZu18DPU2plHA0fvETeHakUORysjhmGYGS3wvXEPeGsg5I
Message-ID: <CABOQOSWra2vdMOqj3QtZ-j49sC_W2j5LjES8Us+3hNFG5_VWmw@mail.gmail.com>
Subject: Re: [PATCH rtw-next v5 7/7] wifi: rtw88: 8812a, 8821a: respect peer
 A-MPDU size limits
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, 
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 10:42, Ping-Ke Shih <pkshih@realtek.com> wrote:
>
>
> Ho Jie Feng <hjf3108@gmail.com> wrote:
> > +static void rtw8812a_set_ampdu_factor(struct rtw_dev *rtwdev, u8 factor)
> > +{
> > +       factor = min_t(u8, factor, IEEE80211_VHT_MAX_AMPDU_128K);
> > +
> > +       /* the vendor driver sets the undocumented BIT(31) */
>
> Can you share the link?
https://github.com/morrownr/8812au-20210820/blob/main/hal/rtl8812a/rtl8812a_hal_init.c#L4269
> > +       rtw_write32(rtwdev, REG_AMPDU_MAX_LENGTH,
> > +                   ((8192 << factor) - 1) | BIT(31));
> > +}
> > +
>
>
