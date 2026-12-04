Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796376985;
	b=YFrBE0J9Ff0C8E92Hb7EM+mCHpTB7uk50etgZmbzfnileVGX4IyGZLwzIoCxpph1Gy/l
	 a4KIWUN8WC69dDcKNo7w3kbJ6mulYZ3Zr59VgymuOOKP7502DPkT/xn8yI+/7jidhpUfs
	 6tfEx33y5x+5f68IHKemHCnEQViFm5Utw3X/jKzAhrkU8rn8UyBRiqn2q/lL8HrZQYHI8
	 X2FUTRqA50TXil2EjBAv65fqyCK2yPoMmCUhdEwepPxFfVqkeCqdzarxVL/oBiSRuxwG4
	 fW2xyAFtoLcxJhg7H39pC/oJ+/tm5afHsJvvwByatCRqmATXjsDjvd6Gkrr63JN9hXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KEoUxwoU/edz7sfmEFG078gxwI5loKR5hwEQoFYfRR0=;
	b=LuqYAgnqsdrJ5u5NGH7FXAxyj/KKvsqpexLlhtNj0+OSD2tZPJGKUjPXd3UzJLw3BiiK
	 Q2xXJQh4L2cPVX08bXUr66uRggCzqPMQfX+2WMXfHWoz2kYYbhrzjA3aGuimSj41ANBdx
	 ZvgByua+w4rVCCyJvLBaF99+vMd+iMJ7W0SCi/D8lXxhRKzatYx3Hx3846XHos4BAbnEy
	 lBqtkWuoDF01y4AP4sFYicZIj0bNVjrYKyt2bIO6xqskwd5VPfQmHezKoc01T35ME0yV5
	 KlMdOWfGWOMPE3093A4CUH4JAlIOaMVp/KAmSR7d0+9RcOgd6b8PwAangaPw7JYUctQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2vjbipa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB6A606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 09:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB6A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2vjbipa
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-717080a2d50so533690eaf.0
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 01:36:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376984; cv=none;
        d=google.com; s=arc-20260327;
        b=mzeOmefzYdz6BPwVsHyCTZTVIW9QKFPyL0e7j+eko7h/immf6W9pt0IGKEtSjzra26
         pCsrF23R4NFxSjRsWwtm4bjzrHabbSzeblj3Tp8vM9rnS/noBLGVoFMKxVkzM/3BM8aU
         sPXUMfEquVQqBVncE+MmCv43EWhzg/usRCPG1IrPzCwnd3HDA4r3VI3G1jhZ4vcQhQZX
         /EjeoMvD0JFupHR0zagYwgincsh9CZ70pKfdtvtJedjkbZkYYx7Ce5kjIBKrfcJPy1gW
         pfksO6wNp2Mln3eNGee1UPsjO6mvKLm6kiWajeiz3TbgSOtskXI5/sECdafPO2CF4vxb
         P1Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KEoUxwoU/edz7sfmEFG078gxwI5loKR5hwEQoFYfRR0=;
        fh=3Z0z2WpyOp6GQGEI8bQcKOgFxtG5JzcEXoci1apaGCU=;
        b=HbIr1hMitajFBQfwQ5esEiVIu6qlBRfwHLp7Wmscs2s2cWfBSlmA8/IF7I401Nd2gs
         JNazQMmLa+a0d5+2BWvtjplHwaYP+Ah7JLpDx1IsPi1p4z2vWOHFB5mtMl7tl+XOovYJ
         AiqnHwwgy6xyOn5wfTCohiwnijage9+8F7z8o0jbyDONU36kXN41qE7Die/Mys+c6n2Q
         sroCxtwdHJs5us3gMLFkvZRRrTP5NsqSQHKsrPMtY8KE5UPJ0SR7W4z5bDGIIUDDYTGI
         ox8x6hOIndff9dGYGJAoJ9WlGd36ZQDrw+yz7rXGYSYh8kl8da9ijVScpSrPZVp9zrk0
         gkGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376984; x=1796981784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KEoUxwoU/edz7sfmEFG078gxwI5loKR5hwEQoFYfRR0=;
        b=v2vjbipaQuTIVQzWwRPODzOLuvUN27G+MvAwWDqOB63bzSnRvLYZyh7ZIvVTNEKC6q
         wEahevVuxLMSEDfxCBg/59b/fOPoffuY8tw8Sf+iK9IjW3YiKb1xEbqYARqAuMSx1RC5
         wEepkJZRwKVlN6X4yHBa8QH8CxRodTDB/6r3ifyKn7CK4wp37Zi4q7SkS1EvczMdlzk3
         VQ1ZsJKJW5zSp4uaHBSDt+Lfw9Gmj4I9rHmqfpqyBAS8XhOGOPYoI5XesbBxRNEPRlnY
         A8HLgQ2MN8N+MUW1GYGbLopMWkukRVSoO8Cj+kamr3Gi84+XkBBwu2eL6WBZSm3wNE2Q
         RA/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376984; x=1796981784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KEoUxwoU/edz7sfmEFG078gxwI5loKR5hwEQoFYfRR0=;
        b=vu8C3rVFqTYoqN5ChpRUJJwOvuXvYisATU9iBTC/qCXkHSZ6Bk4V/KBh/hpvsOoDFS
         2rcU5b/oGbSDnzwOCDTX4DpIoHWJn/5l47giD1h4q56DFR5XgScVSNMaiPah5MBsY7O8
         t7q9OHX0x5VlZaO41NK1LczCA204hL64EIy6gzgAO1aGpOxuUu+63QTPTPoLaN/WTvP8
         BfgeMcSNo7hQHyVXUzHUlw+eUjd1aEXt8+eySaIcfH7li2+06QHQMJxGZBpU7Juo7a8L
         9yfhF+ny4REMVY9bwq/3Reqb8efMuhwaVYQYqGoOnkV4RSSXY6HZJQFc42GfUhWSRvLI
         peoA==
X-Forwarded-Encrypted: i=1; AL+hErEvtxF6BRjAi8hbPE+hX0O3Ls+2iCrX0ORW2n4KXcN0vYD7P5O6dxGrRRs2lfdUBKrOmUoLz0rAmkGWsooHCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Em3ksycK0wMEU/7HcSlPLI6EoH14Qdcubf3qgtpdSbxOOi8P3
	ky40GDBeuV88tFxwRiovg+KXgHtaIoC73orGkLVz0MFCeYJIZRE6AD4iutuFbIXLbRbMQNpDmyk
	vmdC6JBjJc+mxyZv0sNcP23TPmlhr0U8=
X-Gm-Gg: AZFdTZcB2LH/l/FfUr1jVqX8noSqf6jx+/e186TraepmuXvWVd++Bbsr4AgFh6FNrOL
	d4TyG/WxsArFVC1qnA1u2e0M6/jo5D5vck0eYth+9FYxogi2mn7pFnGwPJcNkO6L2AmVpuuwUT3
	5HC8j+3jnNaqeq2gxWr0xZKGgcVDqa4PKUUIoyDqbJU6S6cJm6MUKnuIFs+LIoeS+OLj2GJUDby
	r54uMtnUcKxWjzkNCLcGlEGRIG0K6hQrTAhMymIGK69qZds9iZXJbFUlLB3kCdoviXBZ0CuxyFG
	KxpRVWevm9B71E29Fue6Gsg/APy38iYsdl53FfnzpuSPud3paRCyg2VMHG7XlaTovjvlzniIdhM
	VR5YwNMPPo+OKMaKYcvxkKx0o0Ba0IGfdjEAfGukJOAsK50zT1vfcJ6mufWDNRiLibdLtugJ2IB
	BtTWGRSGuvzNIIkzAO
X-Received: by 2002:a05:6820:f035:b0:718:968a:75f5 with SMTP id
 006d021491bc7-71bf2079dcdmr1163460eaf.52.1796376984329; Fri, 04 Dec 2026
 01:36:24 -0800 (PST)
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
In-Reply-To: <CAD_8ym9gtjYJPPBRtm=birBj3CWipgY=k5=YwSqEMfaETkibYA@mail.gmail.com>
From: =?UTF-8?B?w5NzY2FyIEFsZm9uc28gRMOtYXo=?= <oscar.alfonso.diaz@gmail.com>
Date: Fri, 4 Dec 2026 10:36:13 +0100
X-Gm-Features: Aa3M54p71ImWqEr1QIp-chEj84BuFsRDB1dgtAm2a2Yfb03FHadiiSH1gX6xfm0
Message-ID: <CA+bbHrV63Kk_67NsJK3JHte_6-k83wyBayu2c02dJ7kZZsvn8Q@mail.gmail.com>
Subject: Re: [PATCH v4] wifi: mac80211: fix monitor mode frame capture for
 real chanctx drivers
To: synicalkid@gmail.com
Cc: lucid_duck@justthetip.ca, linux-wireless@vger.kernel.org, 
	johannes@sipsolutions.net, fjhhz1997@gmail.com, stable@vger.kernel.org, 
	Brite <brite.airgeddon@gmail.com>, Lorenzo Bianconi <lorenzo@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, it's been quite a while since we last discussed the
deauthentication issues affecting MediaTek chipsets following the
switch to `chanctx`. As a reminder, the issue only occurred when using
VIFs.

I happened to revisit this issue this morning and ran some tests
(kernel 7.2.11) to see whether there had been any progress, but it
seems that nothing has changed. The issue was fixed on the 2.4 GHz
band, but it still persists on 5 GHz. Deauthentication does not work
in an Evil Twin scenario when using VIFs with a MediaTek chipset on
the 5 GHz band (let's say channel 36 to rule out any DFS-related
issues).

Are there any plans to address this, or is there anyone I could talk
to who might be interested in investigating it?

For the time being, I'm still using xpz3's custom 7.0.0 kernel, where
deauthentication works perfectly on 5 GHz thanks to his "dirty" patch.
As I recall, it was a "hack" to work around an issue where a variable
was unexpectedly NULL.

I also remember that the proper solution discussed at the time was to
fix the `chanctx` implementation within the driver so that the
variable wouldn't be NULL in the first place. Is that correct?

I also recall that nobody with actual programming expertise (rather
than AI-driven development) was interested in fixing it at the time.

Is there anyone who might have some time to look into it now? I'm
assuming that the simple variable "hack", although effective, is still
not considered an acceptable solution by your team.

Honestly, I'm pretty sure no one will reply to this email, and I don't
expect anyone to want to take this on. Still, it's a pity that some of
the best Wi-Fi chipsets aren't working properly when it's already late
2026 and we're heading into 2027.

Thanks and regards.
--
=C3=93scar

OpenPGP Key: DA9C60E9 ||
https://pgp.mit.edu/pks/lookup?op=3Dget&search=3D0x79B17260DA9C60E9
4F74 B302 354D 817D DE38 0A43 79B1 7260 DA9C 60E9
--

El mi=C3=A9, 1 jul 2026 a las 7:47, <synicalkid@gmail.com> escribi=C3=B3:
>
> Tested v4 logic (applied as v3 diff, functionally identical for the
> real-chanctx path) on bare metal =E2=80=94 no VM, no hypervisor.
>
> Setup:
> - Host: MacBook Air (kali-rolling, kernel 6.19.14+kali-amd64)
> - Adapter: Alfa AWUS036AXML =E2=80=94 MT7921U USB (0e8d:7961), mt7921u dr=
iver
> - phy1: wlan1 (monitor) + wlan2 (managed, connected to 2.4 GHz AP on same=
 phy)
> - mac80211.ko built from linux-source-6.19, v4 patch applied, loaded via =
insmod
>
> Test:
> Injected 802.11 beacon frames from wlan1 (monitor) while wlan2 held
> the sole chanctx on phy1. Used scapy sendp() + concurrent sniff() on
> the same interface.
>
> Result: 3/3 injected frames received back on wlan1. No crash, no kernel
> warning, dmesg clean throughout.
>
> The managed+monitor coexistence case on bare-metal MT7921U USB is
> stable with this patch.
>
> Tested-by: Glitch <synicalkid@gmail.com>
