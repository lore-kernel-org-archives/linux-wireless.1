Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798906348;
	b=18PX7O4cJWY+Iw85Zs1duuUho23g4Z3lSDPoa7NDJbcNDSDsXwXIDh43DjW7yqfQm8Nd
	 5V97W+KlN/HbmXSYXNOAyarMJlF6zj3gADBIKpsvDona7rQfU497+9HFnTBRupn7k3lkP
	 djzDoy2Z4F4AfFU92L4JJyR54kJ2BvNzv8cuVkWwoeMgE9qyScQyynhlw8bnspEf7hrfo
	 sYqNYgnpVdGUmjIukr1IsU/A5UTeFFh1R2VaRPVW3D2z5K2GdjT7r/IMiOvEF0O9QU3/2
	 pvVXlZSE0OapeP5T9O+dHU1ezbJEYWhwjUjs2v7LAZBSE/NY61qT2NlRWORSfwZer+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1Yr9BA/6nrvaqnoepEBW8HHMzv+OgUqNNTY+aCIplVs=;
	b=taa5E4qsF79Grtx9vC36LoK4n/w7Dihlqvj6GEeyPiQBUeuGIXrdf8TpM+EmrnB6IY9D
	 A5BPKo49alnA4rQZq3zXKlB0WaoXT0CjclSGRFcdg3QgOQu1ru42Akcewyjagyz8BMN3b
	 G2JU5o7lKoJi0wdjHRrT9IxqQTy4QI5elBYGyUGmAV4D1Fp+bsa+qLWsufWLSDbYM/y8d
	 M2LJXDVAeEt1EWqVEupWp2teS7uzllcmCS8xQkYXV9oWXCVTzTxWdkL8soKqtRdXIG9sF
	 JI0w7k0pu9n0UTI9XEmKCpNqnWtPHmZmf0alaVVzxwFi6RsyFRH0s6jjdAwDbQ389og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKaCGgdq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B78A606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 16:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B78A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKaCGgdq
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-52255c64a19so5230514fac.1
        for <linux-wireless@vger.kernel.org>; Sat, 02 Jan 2027 08:12:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798906347; cv=none;
        d=google.com; s=arc-20260327;
        b=JWYehZWKW5CZR1Q4kqkEB+4+PRHYYnAyFCKDJ8pt+X9gtkB/9AI3tDD6gkaYMKQhxU
         edyY/k7zch/Lo8kOdW1V/jnVR9lTlCwraq7lEPA1lnjO6Gd8rD2WJGcdqYwqA11yt6zj
         OjuihpXk5MgaIx/2H3mi/PQl8ZCIqZ8gLtb9KL/QMxwxbD3iN8aXbfycdOuwwINV7C7/
         mdabaMchjh0XsOSQxqA/00QyBo/4iA3APSVtGpk7b5qpRvFxvZsWwV9F5Px4LVnWVJcA
         SCWjG7SFQ8rjXppx0xqT02N4ZIdYPcfxmNVfGAYMI6snAcUE9z2+e7MwQnGs+9NKwoEQ
         kk7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1Yr9BA/6nrvaqnoepEBW8HHMzv+OgUqNNTY+aCIplVs=;
        fh=8LMbKSpsTPopwg5qKfcGzPp9pZATWDOKGTkUMP6esKk=;
        b=bc8p5wGFCUpQ2GKjB5WWpyajUW/rDHioqYsqSCu4SIs6QxyAfmoEk374uve8+OgX0W
         qwop4K2v/IX+rk/6dGQMKGd//ZjB4svOLLA3J4PsA44VNrG9nihLhcHrLsksTNbipGMD
         yPNZIdQafSvirGdziyJpCy/z+pfJ9HPhNu8q6+SQ2Q28OfB/fMISveS/Zbn9+m5f86Im
         AZN5mlNpw2I0VQqIFMXYWyrkbx8Ze0z2alfRLL1ObJ6NjNDpJNDUJn2yvUzJJrFlyBAW
         VWfnP9yKj5oSnEa5/CT3gY1CU4Le6EAyDyXYmFCElL9RdxDn8ny8Suy13F+4K/alAOQe
         cMXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798906347; x=1799511147; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Yr9BA/6nrvaqnoepEBW8HHMzv+OgUqNNTY+aCIplVs=;
        b=VKaCGgdqJYz2YclSxEaWe1uOuRlUts6IULESNoiwE9H025WcOj+uhHrONC4HXDgM7u
         NtAoJXgAdAPHtJ43queaXuszC4kFSwl3+M2ijNDIFayBEklV3c8+gJIngn2pZr6MPjGS
         xWiHJv3dVxsXir0gClhGjPPgCZ1H2S7B2GTnhAIuKRr+CCkAUbnT1hwSgtc+/2ejokmk
         NZScqjLWMNIJWqxC8EEgLwaVUGQe80Wm3OjIcwXAb82/89W8FHcZj7SX+tdjyJ1aKzsR
         jvGP4JzEFKdyVItwqt543LAH01cuy1N6jtwae4YxTTDevSpGRvJrvY5ft201Q0Q7kWGZ
         GFyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798906347; x=1799511147;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Yr9BA/6nrvaqnoepEBW8HHMzv+OgUqNNTY+aCIplVs=;
        b=22S+0rLOI7CcdeLIXO1AAq8tPM1ZFC/OSkGbPH3F49Ax7N5DcRcS63hVpjtWO+YiGk
         hc4XxthivXtFScwBa56swx3uda6GQFpuXOEFLXRKrSG1mFKhrrar50rxw6P7bMPX2aYR
         ykyxVxqsLuNRpdkbDTPQqNzKYU13i+iuGsPA8vMYuWJcuvMd/YVBElDlqDQ0gidY2Pii
         AjR2EGN8Scxg0wz+egH+nzcS9cTGo5gd/t5KtZggAnZrLr8rduBfO5YEdF4VpkOugQO/
         vU4W27tDHQV4cYxVKM9HyuF/qUUfs3fQH9b6alBjtYbA/+KbFqv9C/0vZLaZaDctjave
         pbHw==
X-Gm-Message-State: AB4q+uE2+n/j/55wrZ3gtVKJ7gWx2rFmj/LohKKw4B7y79kASxxeZbQh
	p7VW7vRLHYa+8r7Uk9JTh4vfWd5MIyw2RusqNR0wRzq+nRaCOuq49//iA5a/5YEhUS2MkCIL7hl
	tkhrGAtLm8j2ErsB5ygzhoxw/QOp9gT9EkpqGKkzaLQ==
X-Gm-Gg: AZFdTZcbEyuh3FfEZuEUpMjKlc9whJOyKksb0jF+JHZ8E85P8zCAaD1xXdisnYNf7u6
	6aTOY4XiSdzPmTsFW/tqhVkp2y/1bJe+SXt0e9Ab+0YJCoe6YgAV7iJcUXK2T1dHeKdaf8xNvN9
	QorZkqzDfEyDMJ1h0Va4Y7akzz3PKnjBggDLNbpoChUlNocGE6LLRhnvJLcBfrCeuG5sM8bhGGg
	uMEvmEZmSwBSop+0sQxvK+IRK5+I+Gk7TtRj8OQw4YSinoXpLEH4SUpy8bupdT0Q44/BAC+PA8C
	G3SCOn9G5yB/HWeJDR/fH4YXiZ/oNSY5gOxd61unTkT8ZeIHRx9kDyAE1QRCmnP5/5j244xKwnS
	Yjo+vauh0h01SfxLI7oXOWX3op/8jt+rywhDIJ72M9EZQA/K409spxxvM6JPXzSl7QuBxXAfTmQ
	OJrvxP0vCIUodZQyTYIzrxEEeIcS8s9TmiB9PRYqrmhLoGAGFS43V4
X-Received: by 2002:a05:6870:ac10:b0:519:137f:c257 with SMTP id
 586e51a60fabf-51a76637b08mr32382535fac.13.1798906347210; Sat, 02 Jan 2027
 08:12:27 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229124921.699650-1-hjf3108@gmail.com> <20261229124921.699650-3-hjf3108@gmail.com>
 <E57C9AD3-247F-4409-AD95-65E8C374E638@linux.dev>
In-Reply-To: <E57C9AD3-247F-4409-AD95-65E8C374E638@linux.dev>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 3 Jan 2027 00:11:50 +0800
X-Gm-Features: Aa3M54r_dON-BuGDvRVAvq1V5RMtzWIAvoP2oB65GzGXSYzXuttTHvfE94CgGiM
Message-ID: <CABOQOSUU=gvBjymjneTAZbEjQzpL4JdvuLtm96VPmbM9FXP8aw@mail.gmail.com>
Subject: Re: [PATCH rtw-next 2/4] wifi: rtw88: 88xxa: Report short GI, LDPC
 and STBC
To: Luka Gejak <luka.gejak@linux.dev>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 18:30, Luka Gejak <luka.gejak@linux.dev> wrote:
>
> Hi Jie Feng,
>
> Thanks for the patch. One suggestion below.
>
> On December 29, 2026 8:49:16 PM GMT+08:00, Ho Jie Feng
> <hjf3108@gmail.com> wrote:
>
> [ ... ]
>
> > +     switch (rtwdev->chip->id) {
> > +     case RTW_CHIP_TYPE_8812A:
> > +     case RTW_CHIP_TYPE_8821A:
> > +             /* short preamble with the CCK rates */
> > +             pkt_stat->sgi = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_SPLCP);
> > +             pkt_stat->ldpc = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_LDPC);
> > +             pkt_stat->stbc = le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_STBC);
>
> Since we already have rx_enc_flags in struct rtw_chip_info, how about
> making it an enum that tells us where to get the bits from?
Holding off this patch series until this gets in:
https://lore.kernel.org/all/20261226214603.244693-8-alx.linux.dev@gmail.com/

A query_rx_desc callback will make this moot, and I can just add the
appropriate code in the chip specific query_rx_desc callback.
> That way we could check for the descriptor here without keeping a
> second list of chips in rx.c. We could also skip rtw_rx_remember_enc()
> on these chips since we just read LDPC and STBC from the descriptor.
>
> Best regards,
> Luka Gejak
