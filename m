Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796488062;
	b=01scJQwtX5848cuBYrwmp2HC3HuvBrCzhjrvP6XffmQD8BoWioPmdJjp9uHVD+t4gddl
	 6SRtzgrFV0Yjm0Q1A98VgweUjXFKUvmXI4z4j3LevcQ4K+CVbhejnlgmkChe/2SWfYZZU
	 r19qfgZDi/Nme2X1Saqw3E+JBUddydlhbzKaonC7eyLP7EZYGdPvnG6UqR8TcB5eUnTyC
	 Zab/imzxw2n3LTJdOkzOGKDwYoF7dzFMzfKCz8UxQu7XrL1YjxSyvYSTxdr2PJ4R4ogu7
	 BoPa+TCzGLcWbMlvOzO9hWfZxPQXZgXP1EVXrr3BcJbrHFYYQLLfjclCuPfacfB7qvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
	b=F3QSi9gfFYetiwtRFneZ2Pxnqf1MjGoMkkzAxvhY2IZvMy1LRrD7zGXU1qoRuEbHzX5a
	 6363bYbKauEqwAMH++M84M00zjTdXvigoWithFjBOv2pG/ByHamhSwBDOOKuY0cXS0xi0
	 HUYxRQlPrwRLcFefw22p7ONo9GkGId3T+g832OYPRCOvGCodfgFTarXQCElcnDbwxUcEK
	 P/Spou56KCI0Hc+CZfWbWkGt+IMh3X16iDhiDd0/pEkNmLzjTpAc9yHdu7QJNrLLFkKyo
	 LM5B99mXXpI6IuR6HdSyeLT6S1QUrpSuLhznkHg1w7rTBBA70ISyd+LdkfjZzQhBYKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXkUhzY7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B38606A322
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 16:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B38606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXkUhzY7
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-53dda625f63so1293520b6e.1
        for <linux-wireless@vger.kernel.org>; Sat, 05 Dec 2026 08:27:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796488060; cv=none;
        d=google.com; s=arc-20260327;
        b=DX9D9xYRO8MHqWS6rfxn2aCpDTRp0qUHbhM6TanTLrAmKHrdUdF2rf+sctrG43sx4t
         0n8MWy/TiFiCgVpfzJSQAFtyvT3cXV/FPOcBoQip7V9/212OXOw5xmedjfqCv7A5Ox9M
         kOFEavNpb8HqAncHOKRBEM1LD3RgMxLyXN7ha9yQia6cnsQqOzYozm55nwYFBzTqHEIi
         mXeFaRtNF61RSXx4kF7CxHrtwwWo3eVwEsZgKq2+6Nzcv9kD7yaKYVJ2Wc3plHMbFroq
         6oSUG5sylGbnv57YSJDytxcz2cgz/YtipINWIqXdjPYk2ZTduHdFzmZAOY+qHOOLeLQc
         q5VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
        fh=0cgRBoGz+wF91f0g3FPaM5GW66mhqXdKqEhnpkZBvME=;
        b=lKV1nORzOM1GNd5ZIgart/RYXN1g9kkcG7XTEtzS2+gLB0/LaKYtqhvoTZP41bSyZS
         bMdB/yfbLTieAxrmPMJX3Ow3YuZA2Y0R6gqtUuJos5EI9LOKVR8gj26clf65T9xUTHDZ
         60EYLcML2m3pRNMg87JcbmfFgpH2r+CjNwDt2DrRkKiEhjWJ6kysiDHCXfBBXlywEBZ9
         Ckycgnc/0GEAwDAvWiB+Z5I41HFVDafTIWqn7X05ldKhvU3+zG22uWmP8/GmX/k1Tkyt
         s7lCrneknXq1tEsbgxHWLDkYNk+64Tcz+6wMF8WmKh+ZNvSxnotgln7fieU6f/qU4pWl
         ALjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796488060; x=1797092860; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
        b=gXkUhzY7civ/gTjLDOZykj2vzEJgn0nTwpCIa7FHCsJNdwdxRic4X7idq0xD38sL6E
         c3ZjyQFmJxe1/pQ2yaTqtAxMj/vUUbdep6+faduH/+fkjVfujAEKBJSxX5gO9WfBY6zM
         CMTde1oAjhvcxJDPrU1NlB4Wlfmiv6fAqskrBV+cm75F8Wec408eejq8Sdrbqu8pkbgI
         12mttzgwAtVI6vZFBrTn2WOahdYrsgZ1Jny6A/7FG30wk5kMnR71UERmFeqvNpxReVDR
         pQlmX7mP6qP7JhOacXXeKYUEcWqPDmwmwaq913q2D2reNOvGchOibLpiMiYXDY5nheGA
         wh+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488060; x=1797092860;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
        b=nEWP7GMRabutI3lAb5dKc2u2Rz6OLguP1IP1y83BhFQiuzEKenPcefuk6m7rHvY1Ff
         BG53GkhzRvxpSZUmFHEWctAZGxQOYxYdPJWqXA3AOprMVOh81QRWrG5Dz/EHVjabkYKJ
         2TYAQY8QBDydfeR4aDD+Hb931yzAG6Zd4wasSjLlpjU2bjD8s5YweEUydOJcCPUuBOQw
         Nw92PqzquJI4QMiGJTgoS7Vf6+5nCvjX3HxeqZOQejQGm6G21YYxcMglGUZ3SbcDA0Or
         /Hkaxq52qwCqnIfnwDxmLth3/r8zkn2s+c/GnNYnoM6N7J7+Idt4V5iPuDF6f5rzOARa
         iReQ==
X-Forwarded-Encrypted: i=1; AL+hErH3SpCcgrDZ3CCnIavEUMWKC0siQDEcz0cdwKrdMdhpvFIDPXO0KZd2zCe+f+X1uy47ACt/pCH6yzvu2JR6Ig==@vger.kernel.org
X-Gm-Message-State: APuU4Z/1SPf9P73FdHLPbZxsayJZwr1HWWC6pfIrmBy3ZfoaCSY4SkVQ
	ndocfeQ4luRzTBUXPOzKu9YmhIxvtUk9aecTdW66DD8MxAMp4nQT+OOCbforiNa2EbkqJebeUng
	ppAHmuJwzXxhPvtiqat2PJO10JyaJWfFEPCdD4yM=
X-Gm-Gg: AZFdTZf3Bd57EYjmCa+0NGB+yWsGE1HzyohkL6nVXWX8Te+3zkVOMEiv61r7DOi1Ju8
	SKn2m+bqYjhicSRcOMq7q3JqVuvpR/kMvbXXkSSqWL732PqUs33oOBLlnweAL/NnoBHOth1dZcm
	AyfRlTYBPeP2aMYX+234x9w0+HgBX5/ImSzeRLFi4oMNkfkVqIs4RZa38N8l+hPjrbk9rsRHoLM
	9ZkrVzUPRYbFJSPrIh/NaUvRa7PTMKp2F0DyzxeT2bSJkx5yNVmXp6wjGSrnzbNrCkEeMJLlk/s
	H0nDma4g1exYG1fF5vHZOf2Wnl22UTVWoKFvVOcZecwaOBXsfgAXtfEMxTJAiAm/ahiz0foygKj
	6SH0luXXGW26mFq4EIClA9d6JbYq46xhNz9o7uvLocUKucXtJMaQitjbDmUIYFGdO25+5owGvN2
	hmmUca2tVbs0tT6DWtkzfVJ9HjXgvpoAY=
X-Received: by 2002:a05:6808:c1a5:b0:4f4:9314:af39 with SMTP id
 5614622812f47-57f207f56c0mr5181884b6e.28.1796488060069; Sat, 05 Dec 2026
 08:27:40 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127061147.506129-6-ragulbaby@gmail.com> <20261203091446.3360602-6-arend.vanspriel@broadcom.com>
In-Reply-To: <20261203091446.3360602-6-arend.vanspriel@broadcom.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 00:27:03 +0800
X-Gm-Features: Aa3M54ru2EH-uiYblZ9OikM3yDDLEJ5K5LwTrdFoskn9b_fm_THXH8fY1CTKzA0
Message-ID: <CABOQOSXu3gkGP4GL_caT4v_LA0UmDDhiThga0rtOvLR2N=cgYg@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 05/11] wifi: brcmsmac: round short-GI
 L-SIG lengths up to whole symbols
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Ragul Balaji <ragulbaby@gmail.com>, linux-wireless@vger.kernel.org, 
	Johannes Berg <johannes@sipsolutions.net>, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 17:15, Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Fri, 27 Nov 2026 14:11:35 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> > The L-SIG length of a mixed-mode frame covers its HT part in 4 us
> > legacy symbols.  For a short guard interval, the HT PHY's TXTIME counts
> > the data symbols at the guard-independent bits per symbol, then rounds
> > their 3.6 us each up to 4 us units.
> >
> > brcms_c_calc_lsig_len() instead divides the bits by the short-GI rate,
> > which rounds the symbols down before scaling them and uses the rounded-
> > up rates of the MCS table, so it can count one symbol less than the
> > frame takes.  Count the symbols at the long-GI rate and scale them.
> >
> > Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> > ---
> >  drivers/net/wireless/broadcom/brcm80211/brcmsmac/main.c | 8 +++++---
> >  1 file changed, 5 insertions(+), 3 deletions(-)
>
> [...]
>
> > @@ -7114,9 +7114,8 @@ brcms_c_calc_lsig_len(struct brcms_c_info *wlc, u32 ratespec,
> >                * the payload duration calculation matches that
> >                * of regular ofdm
> >                */
> > -             /* 1000Ndbps = kbps * 4 */
> > -             kNdps = mcs_2_rate(mcs, rspec_is40mhz(ratespec),
> > -                                rspec_issgi(ratespec)) * 4;
> > +             /* 1000Ndbps = kbps * 4, at the long-GI rate */
> > +             kNdps = mcs_2_rate(mcs, rspec_is40mhz(ratespec), false) * 4;
> >
> >               if (rspec_stc(ratespec) == 0)
> >                       nsyms =
> > @@ -7129,6 +7128,9 @@ brcms_c_calc_lsig_len(struct brcms_c_info *wlc, u32 ratespec,
> >                           CEIL((APHY_SERVICE_NBITS + 8 * mac_len +
> >                                 APHY_TAIL_NBITS) * 1000, 2 * kNdps);
> >
> > +             /* short-GI symbols (3.6 us) in 4 us units, rounded up */
> > +             if (rspec_issgi(ratespec))
> > +                     nsyms = CEIL(nsyms * 9, 10);
> >               /* (+3) account for HT-SIG(2) and HT-STF(1) */
> >               nsyms += (tot_streams + 3);
> >               /*
>
> Please make the commit message more clear with a numeric example, such as
> MCS7, 20 MHz, short GI and a 1500-byte MPDU: 47 HT symbols require 43 L-SIG
> units, while the old calculation can produce 42.
>
> As this changes the L-SIG length placed in every HT short-GI mixed-mode TX
> header and A-MPDU, it should not be part of the shared-code refactor.
> Please send it as a standalone fix targeting wireless, with an appropriate
> Fixes tag.
>
> This change better be tested on brcmsmac hardware. Do you have any devices
> to verify this. I can have a look what I have lying around here and give it
> a spin. Capturing a sniff would be ideal, but my setup lacks it.
This was tested by me in a quite roundabout way, I managed to add
BCM43227 support to brcmsmac and tested the changes there. Some other
bugs were found, but only this one affects bcm4323x series adapters,
so was added in. I can send some of these in as a patch series.

About the BCM43227 port:
Most of it was adding register accesses here and there, and totalled
+422/-27, with about ~350 of them being lists of register access, the
rest being quite simple new logic being added. I can also send this in
as an RFC if anyone wishes to see it.

> Regards,
> Arend

Best regards,
Jie Feng
