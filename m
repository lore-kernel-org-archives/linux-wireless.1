Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429401;
	b=eByvxO9E4cvKstlQyhlBbULTQSh6yaLpvvKVX46HzHlrWyAXdJeRpdI8TaRvOJAs5V3R
	 18I5ke3C7GRYwpVO31FVGP6z/Uf20zuHp43tDqROWZg+MyEp8xrRXHBqA0cSrHF/dj28s
	 WCNP9xttuRo3y5eatvXJQsPwj8F9zenXaedcwx2/q00fizPHRHlCaY29N1nbOVDyQ9YGG
	 FN2yEvhWUelAsFzSF5ieE0o6zZbyeyf3tJRj8yWclPB56e8drLYdeCq+7KykxWgEwPG/r
	 nq4UCgg7LYYB0/rCbglOOGytV3yp7kPMG96tKCWgI8FqrtR8UNjwjUvbXFYGg6ZXEWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6kAibQN4+GYUzha1+oE6w+sYKNWqYE01syAiVB85sKI=;
	b=RRWqvpFeCHCtB1pw1qJoNUo4j18EE7CxBoY6OqDN8MTnvSLnu3lt3XjL8v3vJzCb6Rjt
	 IZ0HvJqx1Mh3sGZBxq77Rb9vCbwvVs1f9TPlr7WZhCKyasEGr3AKV5Je1zuB0XwKIph/v
	 yH4Ux/kQK4cOt1nTHGAy21S5t3szcwa7mQ62utJ5I9P8MZlHU4660yya7MB/uPS7psP50
	 YTAv7tC3Ruuwx35v493frIGIeflX+kDHfkxriRMKstvHx+0KfERJRZBoS9STPV11O56ui
	 AO+vc3VD5+oUqzBGwPJKoLmPCbuw1q5hSKq5AHiNY5DCjJWjm0l3P5DNek9yaFs56CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JT1QgfyW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E6E606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 13:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JT1QgfyW
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-4b190cdc9feso1293062b6e.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:56:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429400; cv=none;
        d=google.com; s=arc-20260327;
        b=sVwF1FN4fLGsOdKkiSGeArCNop8DXkpUqOxL48MjoIZYr+vS0AClhXxGJIQ9XN96Tf
         //H+y/HWgQnBM7lR3Z3jEqEXJ71DnbYga73w1KCcTwzVFrQrF1pePPS0kO18Af0v1Omh
         QWLeMAVgfnPFPidyBrB8/zkQE/a7d8n+xoEeoOF8kuuHAanqpWIfZPLZXudMJhnhAHm7
         h4BQvR5/JgSmorfpx08d6iDGaJuOWewcl3KQVyx3tJR/0+Psh7dLvbBYa8C5xksFtuk8
         6ufjM5XB2EDSpBaZs+IT2slBELGZ+qYxKjFO1b0+nHimOfZ2+drn+outE6J+4bdllkOO
         KTaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6kAibQN4+GYUzha1+oE6w+sYKNWqYE01syAiVB85sKI=;
        fh=NSLgfT4c6VsuI5YerP+hVQAr4PvSBraZZvJB3XkjC2I=;
        b=l+qNFFZdsnjrodVdf+1e9tpi94Cg9lkf12Bm/TQ7EAb8pN3QQdYtCCfFR1VzEWMOcj
         lYpqXtgt+bU5j924Kbgso1lLDOHf2P3CRPEh1pRUI/9bIJ7thrS2xq9CEMaKp6ecUOEM
         PDF49hi6SLZrdXRC7cxO+hOnyJ03T39PVZkygHY8EZxmYaxSGP8Fas180c7wiAKd1DKU
         LAlFh+W4P3Ah931tCSkJIHOFBWBUFQ6aM70fiA0bJ8mWC9ea4ayowCcT5LO5kaDfL9cG
         DDM1acHhVkDAvwpqrloo5NOVzPT3d60ccmTgZUJRklfZooBA5xHQxMFyC+YulfIXo5qu
         gftQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429400; x=1798034200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6kAibQN4+GYUzha1+oE6w+sYKNWqYE01syAiVB85sKI=;
        b=JT1QgfyWlBfdE3yJpPr7nYn+FuarJcNViSNHfejgrh/xQwdXba3V+FidCKpTNmw/LY
         2FrR7cPccJZbJ99USImfJj6IxeQd4SWob8nZxwo6ej34PYRuCr0Vc/Q+1qf1mQhZNutD
         mlXAUs3PNRGR4uzaDNV5InoRFFhsVpvrK15QexMXsyCfWOuLu2SijEdm9oAiYnP2/CnT
         Tn3pZLu3Vb+gx5FXWphXYwPXazjKhORUlZQe2bF99883566EqJC9Ia4j9B8iLNHfCdFi
         QSweCy7uFweQixAg9x3nqtmvojYpTjADOxExuvM32AWXIYxvl8SGoyDS2yPylZefENzT
         T9Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429400; x=1798034200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6kAibQN4+GYUzha1+oE6w+sYKNWqYE01syAiVB85sKI=;
        b=tIE2m7qfe4iAGcthHxs4G9JshFUN1igwFX/rssUXCblaSWO4UYHiDZmC1DKhQv/Pg4
         d2pJLQeLM2F6uPL9pe2s3HG1U0U6SJION+F6UHNx8plMENP7NfclhiLiBlrWz/hJbiGx
         7PPZX/MmRt6c/yN61s0bax2m1IP6H40AQNxrE2fa1PGBD2RyEJ4Wjmuxn51pFO08Eu27
         BTVB1YMpQhpJC0BAbuw4NrFWVvMwEmqkcxh/yClAVTnsRG5xRZK2is9WAsADDp0HHfGy
         zYNEhr5VpR/0ItAxHJg3PtYw9MFqT3AxQnBzGgcPH+dyGfrqDpclXL2lloeQHxbp/USS
         oyrw==
X-Forwarded-Encrypted: i=1; AL+hErH/zRil3darcBcWSl97WuIVbsadsVEBatSgA9u+JAoMo5werz2QPyyafRc9QFU8VcYE4ElefO/8MQAFG/MUMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7J+9GEfB3+kH3lqVX2HTU3OllOUmHhyertbAlCXLnXsoIsS3K
	R2SQtS5w4R1hDebjOBsS53CHMdvBONiyvQ9uy8JOddCaQw16/EUi50fgZdDAqIP0WUO6jfOm/Go
	7IEruhotYIR/X7BJDmjLAm4KPni3Kq+8=
X-Gm-Gg: AZFdTZczFgi/2pAjiEJvC8qduMKv7DFn4gOwg+VIT/y8Ahs4BW3pdNceYMEa3Tnmo0p
	bGGxaSxoAjxH/iJFTR78dMtOrgtYOq0iYS0TUbMsGKc3ARP+YGalIlCyhqz4HL5nXG3qbLqpvHI
	yn+VpEacmNdX18a1EL731Lv7tH4qXetQVyBSM/GU2YK1vC/WUXY08TBeGF9OjJZqQap86mk9xU5
	qQZkJngZdjUWpGXqBld9UezHD6RpJcY6BYpiKQDhAB6JrR2/zAfKpD28zrNDycoNYh8YTDbchPE
	+6L6YTIvXiyvoEcagC/JbPEs6cVRMb/1DxhCwMhPQQh7CRB26Wj0b+aYth77o3AFVebkiAmvJYq
	2UWx63j7BnHYq+GzVCIHIZ4fcXvag/qlVp7A0P4gReNWU2feRlFMT/z1DYv8MxcDe0XeW9CSDaj
	vErIVnG8JJ0yFHza/ZOUq+Se9FM7krxV1gNdnWIbY=
X-Received: by 2002:a05:6808:c122:b0:4c3:6c2:4f29 with SMTP id
 5614622812f47-581f1dda22dmr2716002b6e.16.1797429400237; Wed, 16 Dec 2026
 05:56:40 -0800 (PST)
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
 <20261215211606.19033-1-lucid_duck@justthetip.ca> <CA+bbHrWZoAHK9Fy6vVNHD+GnmDsiRRa3iouJQNsAz=2sQUtDvw@mail.gmail.com>
 <20261215225506.22058-1-lucid_duck@justthetip.ca>
In-Reply-To: <20261215225506.22058-1-lucid_duck@justthetip.ca>
From: =?UTF-8?B?w5NzY2FyIEFsZm9uc28gRMOtYXo=?= <oscar.alfonso.diaz@gmail.com>
Date: Wed, 16 Dec 2026 14:56:27 +0100
X-Gm-Features: Aa3M54o9c6p5IDzY5mRKc4EJad0E1BmyBaYRRj4494rECzGz5j2ukXLyG4S9jHk
Message-ID: <CA+bbHrVikapThJ1=eV1hNmPni8u2jzwgHHa0VssTnRSB4fQMng@mail.gmail.com>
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

Great news! It finally works!

I've compiled and tested two separate kernels using the exact base
commit you provided (afe54fd58a8781c1e96b81e42bbb67851a61ed18), based
on Linux 7.4-rc2.

First, I confirmed that the original issue was still present on the
unmodified kernel: deauthentication worked on 2.4 GHz but failed on 5
GHz (channel 36) in my AP VIF + monitor VIF setup.

I then applied all four patches from series [2], compiled a separate
kernel and repeated the test under the same conditions.

I can happily confirm that deauthentication now works on 5 GHz!

For reference, my testing environment was:

-Kali Linux running in VMware.
-MediaTek MT7961 (mt7921u).
-USB 3.0.
-AP VIF + monitor VIF.
-Channel 36 (non-DFS).

After dealing with this issue for so many months and relying on xpz3's
workaround, I'm really happy to finally see a proper fix.

Thank you very much, Devin, and everyone involved in investigating and
addressing this issue. I really appreciate your time and effort.

One final question: since Felix has already applied series [2] to his
mt76 branch, which mainline kernel version should we expect these
changes to appear in?

Thanks again!

Best regards,
--
=C3=93scar

OpenPGP Key: DA9C60E9 ||
https://pgp.mit.edu/pks/lookup?op=3Dget&search=3D0x79B17260DA9C60E9
4F74 B302 354D 817D DE38 0A43 79B1 7260 DA9C 60E9
--

El mar, 15 dic 2026 a las 23:55, Devin Wittmayer
(<lucid_duck@justthetip.ca>) escribi=C3=B3:
>
> On Tue, 15 Dec 2026, =C3=93scar Alfonso D=C3=ADaz wrote:
> > Could you provide the exact Git repository, branch and commit you used
> > for your 7.4-rc2 tests with Felix's mt76 tree?
>
> It was a whole kernel built from Felix's tree, at afe54fd58a87 from
> 22 November. He has rebased since, so the commit is no longer on his
> mt76 branch, but it still fetches by its full hash:
>
>     git fetch https://github.com/nbd168/wireless.git afe54fd58a8781c1e96b=
81e42bbb67851a61ed18
>     git checkout FETCH_HEAD
>
> Then either series on top, or both, straight from patchwork:
>
>     [1] Aaron's v2 first, then mine:
>         curl -sL https://patchwork.kernel.org/series/1201867/mbox/ | git =
am
>         curl -sL https://patchwork.kernel.org/series/1225334/mbox/ | git =
am
>
>     [2] curl -sL https://patchwork.kernel.org/series/1219771/mbox/ | git =
am
>
> Felix applied [2] to his mt76 branch on 15 December, so its current head
> already has it if you'd rather start there.
>
> Thanks for setting this up.
>
> Devin
