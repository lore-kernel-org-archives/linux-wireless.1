Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798904599;
	b=X09Y67fUJ8ndr9R3TfH5XzMyhTsHnD/UepJs9IPnU/QQH5rGhfatCJXwicjGEfU24fmj
	 TtiPMeml0l/bZQL5muefS97C5cqtw/8cnUjGNAIVZZFjaJcnhF6P7aeDYyJ8bD+BezGIq
	 5ZJvamoAEYG0VC29ONJ7qh/mJSyEExM5FVtmxZtCf4ATCZas5h28uDr8pLqgXwGY2i/Ki
	 IrnkQiJ7YoJGMyMtPLXif2OUMapER5alwRQ1TmtawLshS0wYRDiIKC1ZLU7Zw9UM7UVpk
	 l8sye48jTWTYukykENMptX0ajq6j6s74lMKJkpsOjHILjgfHPjYGuPLR1APh/TGgstw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=fr3sp59F+OLNoFY0Io/vcDwbUWUKvl578WYKZP4fK5I=;
	b=l/XO51VfYx32TUO9N7BNN1EywnTAyRe5mCR9W3afwJpSj1v+NtNFszj0PyBdbtwk5TZf
	 Tx8KSAWrAUnPFDzEWoWzhr+Cnj/2JOLEWznGHykLdoKwVKnoIBvluSXdHTBG06TxB/jaz
	 vxBFGtXyO2xYurzoSJqc+8F5d7rOJ90kitk1RNmJPSuJ1Pj6HCqaM1JHlelgd+mawxof9
	 5DjMb/smufxnwBPt5j/RF0W6+uxrjFKBjl3H4YTW49+1h/7eSBdd4XyLrUT+12z3PoV7y
	 8X/lpW3oNrfpRGDECXjVtQ6G+Cw9wJoQ5swVmzHgiDSMVfZE+P+MYZfCu55DMQMFX9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y143ygA0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFAC606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 15:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y143ygA0
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71dfc4d5104so5291544eaf.1
        for <linux-wireless@vger.kernel.org>; Sat, 02 Jan 2027 07:43:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798904598; cv=none;
        d=google.com; s=arc-20260327;
        b=RaBuxFL9h/nDNO/E63P0WipUBzmY6G6eL7qd1NeM+g7tMT7K4HYRI3ItMo/9MxcI1E
         2oqQRo3w80nVZbXz9BfYKZ5PgjdYaVPSSlAWgPNTYp0l64pgPWwHS1JPp43Gso+gmFZ4
         KeGQa2rTuWlp3YQ9ioGCajBWdU2H5CJsu/yaDG/coVC9T829NV1O7ufgv3iTqavBgaiu
         r76FpSoPMxeKmKWzxJO+4O7ND+heuBkl5sqZgbqtTQjl9+Qy3lD4pAODY4aI1bErGIKE
         T3OcoFTIZI7q0f6AJEwZeosxH5siedn53bT/4e8GYsrCbzMEWxGcLX1aGqRJRW/dHYTp
         eKdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fr3sp59F+OLNoFY0Io/vcDwbUWUKvl578WYKZP4fK5I=;
        fh=8LMbKSpsTPopwg5qKfcGzPp9pZATWDOKGTkUMP6esKk=;
        b=Gn/yGXcbLVJ02166+W24j0QdcCNhjn4yIQJuq1B3ajz7jISlGKj5J7qvU12LjdJYAV
         D8ek3JqYmFT9TTs3WEdpf5PY0dr2s/R76SAuRa8XKSDnPiJFcdI/nfxEqZxwe/N0IsgQ
         NTNhhbD+D9sq99muNeCv46PtQAaboA5GP6hDN+e58gSc1XJiS+B/43rn4dvCZthbmq4b
         ZD14h5VTryWzZK1iX1PrYvAVTjOWoGbdTQDAfhcGtnmg8Xhse6zKrGs/V0+n6UvdkOl3
         Si6LLWY/3AZjwskNcDfVyFlazREJ5zDr+zssBUOI7OnvdDfqG33kl1wTVB9DwmR3Df4I
         0WAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798904598; x=1799509398; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fr3sp59F+OLNoFY0Io/vcDwbUWUKvl578WYKZP4fK5I=;
        b=y143ygA0Eza5amXG+alippnPukw3WW1CAi6Av3szOqrFKNqHCgI5zelYYB18qpdWH6
         X2JILihv94uGPpxdP+9U4klmRiKhus5cNV/DRXe+ZABVVzNnMib2u/NX9FE9IXAk2+B1
         iPvpcoZXQ+4P0vFQp6ZkEiKSme8Hq+C13DQoW4z5J5api1Yb8vcsA0iGVWjyy39HP8tg
         QYoG0Koy9GquITQDg1OHs9eOQQ9l7x2RDFqH/5SWBWOJnX8tqKb/chwDmAnf5nwIOF87
         NfugDYrNd4y9uQE639+tWu/HUevA160KCwChr941K+kBSbsFf5F1hE4wTuYrd4F77VLD
         PTOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798904598; x=1799509398;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fr3sp59F+OLNoFY0Io/vcDwbUWUKvl578WYKZP4fK5I=;
        b=B91g979HJ2itVN2G9Xlb2cvYnu2QjQkjmefTWBZTILwYmwRv79zofESHeUI90XkB6E
         mfrZCLM1rEkqFhyjZ1hwDgMKr0IUTrZzYhrEgG0/Yy+GTLi4xNFkDfUYH+edQgma7cMw
         3sxfnvy76N+JVuC7/pFr2d905sJHIPv7iHo9YD8pgsxB5Wzu/oBjaATmr0OCYxCfGxYA
         Gucz0ILIpfSHzYgI/XfCbNqVVHj4DyImkuQikDFtbrmzddD0amLhtAoGJB7pbW+XM8HE
         A4TZsJoGlIkZMHC2Gkrumg9RhuzZv/uhYk8gHfYX4Uv4afHR6GmF/uvHnmtZqEumgfDM
         /Jyg==
X-Gm-Message-State: AB4q+uERx6965w2AkClC8vf3EoGMBFxv+O6RQDA0/z6YYy/a501h/hka
	RwMAK5adLYy4qSamsN2lPGHDCweLDq+zLKfKy5Ol8iWfMEKKp0t3Xuq2lCxQmxhPSe7r+8tMdb3
	wNpkLBfpwkHzrEQ2nrFcB8uPyOofdQR8=
X-Gm-Gg: AZFdTZc82sM3UHI3Po5XiI+d6r7Tlk7aT3GwDLFHjAURmWrBC0ud9SqpZUXLbq5jF7j
	6gJwcgQSYK4d89MCXkspZezkDAqWBOFxuAv+Q8o0iQYUtuczs0ZreBVIIwaT6ChNunDyAy4ODKQ
	g9bhCxKrRYsy6Pg6euOPprojkGugiE/asa9FT0I0nezq/YPGeJaQmOqIy0yGF3KDTrNBBAWE4cD
	VjhH9AE70X/B9L0Va2aRrJGuLowiOvo9oWlQqUTWfbfR333TSvSuoAQrADUUiRBOW7R+sKpBoSB
	iPtnVZWnPWNZswNlBX+kGANVkwjliaWZRhUNN8+pF9EkDCgpPN+NSqc1BIVoRW2GmfNxi9yEqVg
	gbHT70zezFd97FBBYdOuCkbKX+sZsDRikSbC/MFe5X3pgljeOqPw/chirR3+ynFhrABH9HMp61j
	Bld1BRviIJU5SpXuVSJHd/yDIP5TvR9YbDND5lZLX2rcOhypYRtRs1
X-Received: by 2002:a05:6820:2918:b0:72a:b3da:58dc with SMTP id
 006d021491bc7-73ac78caa31mr24099562eaf.67.1798904598131; Sat, 02 Jan 2027
 07:43:18 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229124921.699650-1-hjf3108@gmail.com> <20261229124921.699650-2-hjf3108@gmail.com>
 <79693B64-D63D-4BD2-8455-012EDE178FD3@linux.dev>
In-Reply-To: <79693B64-D63D-4BD2-8455-012EDE178FD3@linux.dev>
From: Jie Feng <hjf3108@gmail.com>
Date: Sat, 2 Jan 2027 23:42:42 +0800
X-Gm-Features: Aa3M54oc4jk1k429YWavMkvdLqnF6kUpVULPHifekThz18wA0YLyEcJ3A0XSTkU
Message-ID: <CABOQOSX8D0jam+RPyKh8Gc-8CZk3BUEFG=0RHYqjBhaX5i2HnA@mail.gmail.com>
Subject: Re: [PATCH rtw-next 1/4] wifi: rtw88: Report short GI, LDPC and STBC
 of the received frames
To: Luka Gejak <luka.gejak@linux.dev>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 18:29, Luka Gejak <luka.gejak@linux.dev> wrote:
>
> Hi Jie Feng,
>
> Thanks for working on this. Two comments below.
>
> On December 29, 2026 8:49:15 PM GMT+08:00, Ho Jie Feng
> <hjf3108@gmail.com> wrote:
>
> [ ... ]
>
> > +     if (rtwdev->chip->rx_enc_flags) {
> > +             hw->radiotap_mcs_details |= IEEE80211_RADIOTAP_MCS_HAVE_FEC |
> > +                                         IEEE80211_RADIOTAP_MCS_HAVE_STBC;
> > +             hw->radiotap_vht_details |= IEEE80211_RADIOTAP_VHT_KNOWN_STBC;
> > +     }
>
> As far as I can see, both chips you tested get these bits from the RX
> descriptor. Have you had a chance to check that the MPDUs of an A-MPDU
> have the same TSF on any of the chips that need the PHY status?
I don't have those chips on hand, so those have not been tested. I put
those in so that I can show that my implementation is generic enough
to be extended to the chips beyond what I have.
>
> I'm asking because the flags above apply to every frame. On those
> chips rtw_rx_remember_enc() leaves both bits clear if there is no PHY
> status and the TSF doesn't match. In that case mac80211 would tell us
> in radiotap that the HT frame used BCC and no STBC. For VHT it would
> also mark STBC as known and off.
>
> We already saw missing PHY status on RTL8811CU in 47f754b3f838, so I
> think it would be good to check that we have a matching timestamp in
> those cases before setting the known bits.
>
> [ ... ]
>
> > +     if (pkt_stat->rate >= DESC_RATEMCS0) {
> > +             if (pkt_stat->sgi)
> > +                     rx_status->enc_flags |= RX_ENC_FLAG_SHORT_GI;
>
> There is already a branch with the same condition a few lines below,
> where we call rtw_desc_to_mcsrate(). Maybe move the three checks there
> so we only need to test the rate once for both.
Good idea, will do so.
>
> Best regards,
> Luka Gejak
