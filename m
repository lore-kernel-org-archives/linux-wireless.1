Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797198046;
	b=FGg724jtr/uFv7ryoNMbQ/eOhdFO8ezPVYZ0D04DvuW8Ke7GFrohlzlx32Wy7IOW5yOH
	 omfwmjkWpUfey3rX5GG3n1pAe6LH+Zgo52Q4iJLjQMY5ghJ5wDF1yt57GSikdi/7r98PF
	 bLWhkbghuVskI6rlHgIk/PL2INXKyO44TgbmGG5Ou9rh7S3ufVJTz+x23KzCEx6gznic5
	 m6ZyWoPnDHmLH+Dx+PlHFxF16QU2GZ8TDa53P/QjTxFPowhv4fbqIwt01vPTGUCAFrqvF
	 3sm+IaMVm0KFmpHruXXVFNAi3mc9uZVyWOMeBplv/G8TSxNjzvrmGr6I2DRD5rKn2hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hpt3vcHQ91lxAcJqfZT2HruPxSERQ18618LsSAgPPUo=;
	b=v7sEGTT2Ln1BCxja3AdkaUogbPwbNS/KFwiJbpeJSy0vjh+LUmdheTcXYujRgWfOxvjH
	 mNU+IKbfpyqTpjhSHm9h9lKtw/RmRDISqK4fcCSXclYqYuFKD//xqym4Hwed2xMLeb+A7
	 Ciat6R84ajDmFBB2/smVw/LbsFHa+SYfdHYppPTxuZjSJMxixsueWcfBy5T/YJtf0jfL+
	 60xdlbe0sdjavIMUptE7NdOurQyKfUE1wbyl22YvVA5yT4Lz7PAjfb08q4K9tXwpWQfTg
	 ffg+BEHhA0QN4B6AWI6t0FJpISVJaanfHrVtUePGvyGcE4IWz3vdDiD2FAggKYHeHJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ut0h80jh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96D3606A329
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 21:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96D3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ut0h80jh
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso3931779a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 13:40:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797198044; cv=none;
        d=google.com; s=arc-20260327;
        b=mlFV61K6DNBiqgXzPQfGE2xs003heObOAh+vpU1zOLGBrQi4F2sedJYYVHhSEBnh10
         eDFqszbYRRoGxf1DzoPin+inBUBbwjv/cnp+OHslkJ4sfVcjV5N66jyueksHmGXk6fmX
         vtP7FsgtClolWn+ObkcNjjS1vqwkS1y8OKaZSXsRbXfDuDW4jnY+8NGbaf8EdDeRX3zd
         5js5tLY6Kd/lkMVW/tFwS7wVzpZH8gLXl+NL4kuy7hGoe7evcaQ5HHsJaY5ky7JRZxI1
         LovN4UZFeJQxGz63YD93Jf/E0suPkSm/shEIDbffsN+UBoxa1RZu7g1QxSL4fkwZ8UO8
         IiuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hpt3vcHQ91lxAcJqfZT2HruPxSERQ18618LsSAgPPUo=;
        fh=N8k8cd6sR2j9qug/7v626uDZy2pAy0+ZVpD8Xjt/fYk=;
        b=Z8ZqCv+aptZOKZH4PYZ3F86/hAqVNqX7T1oSLo201UbBRTrro5uDkCRY52uRkaKWym
         Zz5SPdM6gNFnsEcHjOueMGuk2qwGgb/QnCEQwZnYyL0VqkeFFvyatNG5S86yPMmAd55k
         Y/QULw4aD9gE7iJL4dfvkoD58OPjLlFpbKaUExpJyYAOsKitQXGXm4CtE4pC3RPhBRzF
         V+9/FNGAf3cliBoiic7EcSwIWKHqVriOiI8qVVFvUpRerBAdC9CbnA0OufzNW1iPuwWq
         SQPtcgcUlN4DezqorlNbF8jrU3zk74Vpe6mLlpKE7P8sbkIdM1dtDcK13F+c+DUK5hIw
         fzYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198044; x=1797802844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hpt3vcHQ91lxAcJqfZT2HruPxSERQ18618LsSAgPPUo=;
        b=Ut0h80jhIRBYD3kHeCuYkK7BMNG+zJAC3ucDk2XfN16OZth1kwL1ogOqSpxYrww58q
         U/ljc5WIzL2iDijKtSDMtUGdwGcxlIWQJaciD7+QguoBjLo8EBFccMtPsqfy0qd5DCYi
         K+RTSL4Yoeqi+iYFaYl9FlyMPJn5a8qCPHe+5MnQn8MbHEyM1PHs66K4TnztwKBSqUNo
         XgoL+hFTOyGgDN0fQdp+qSwKF8cG2ZCZI3gM9gNVyoQFX6DqpHlZe1uxuuhV/TVmnQi4
         wC7oq5QdmlEFmOuxJc5px8RxE8jxsZhwLK+pCuXidXaGvGX32ytTWhIqf1B+Ruod4QTN
         o7NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198044; x=1797802844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpt3vcHQ91lxAcJqfZT2HruPxSERQ18618LsSAgPPUo=;
        b=JgH0l3UMSf4kJpoYFp4WLeCEm8OUCaHgJ9OSTDf+BguKNj0tuyQRfos8JaqK/uyLkq
         PpA0y8WHmhvSMlOmTtpAoyPGrlCwBLP3lfxFic5O9ktuCLB18BvYoQHalr6Dj17qkLRa
         CputOrMz3b4GO4+YE28kQhwtY3FjYZWztySeztigVqGl16dAFoZsNtmd1QZfhktvhus2
         0hUHdEPC4mhWlhNG/H/n8cqQgkqwCGbdjFmt5CE+u66s2ZW92bhxOKy8RzPolX4ct0dx
         wsUX0hDhNqB0nU7m06Pw/1Xo8eLoPNIwjn05scLtq0/eNvZ4vYPXD0+RZxSkCuW7APRE
         6O2w==
X-Gm-Message-State: APuU4Z+cli9gTE88NRqbAUvZDUkHOJFoMVgAV3sTCPgWsVWz/fI04ibE
	cdA9i4vYmu5TEU28jb883t1RjjaN9apHDL8WxxiSp6xeSrucg+efSifNHZRBRI9or8kR4cpRJ99
	8XzgZzoQwOJAH9n4nL+tf1WGijYk4hvI=
X-Gm-Gg: AZFdTZfxVRFhKBwvl3VXoY/AN44ZNeLKZZgGnL22/K/qSmLDE3tUtJ2ZN5ydKqhc3Br
	5D/WDGKfSoOEIQ1MaZRm5+ABIkoAQ1fcb+t43AItsJ6b86wsuuv+vzRfWZcaCE8aC079VSNSC2H
	f5Z0forzLk5rBqhVZ/HxifIai5HucDTHNx7mG69MQGO0vlyQUP3GSeKkx8yfGnOcy/Iua5CnuCM
	oPx3bv84kV12xM/Tlc9zNEnSE3hEPXm18rmOHTMrJ28ZqqptvVsxWoi3ZMvbNh19dx1Xyxcyal5
	qgQKoG4KBl0MdU6WprLfpQJlKlH8ToM0DJfc0jGrY1Lx5jUfxVH26lSNMZecJAsW0V30dTlAMt6
	5Axct96eYunEPc8AYxTsC1e2k3xW5s0vsvi13BWw=
X-Received: by 2002:a17:907:a30c:b0:c55:9199:b501 with SMTP id
 a640c23a62f3a-c55e9244136mr340705166b.0.1797198044150; Sun, 13 Dec 2026
 13:40:44 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261001184529.502048-1-hoopyfrood42@gmail.com>
 <CAHaeJsTsCP9SEejH=RT=9vu59vqq+iFXaOUYAo75UXpb0U6qTw@mail.gmail.com> <77417384-ad63-4d95-9384-d9d09e38b28c@nbd.name>
In-Reply-To: <77417384-ad63-4d95-9384-d9d09e38b28c@nbd.name>
From: Chris <hoopyfrood42@gmail.com>
Date: Sun, 13 Dec 2026 16:40:32 -0500
X-Gm-Features: Aa3M54rgxRwp2YUw8eQW7gv2apFvKcSiKXRw6KBT_8krpJrWjmrqQZtifP2Ziqo
Message-ID: <CAHaeJsRbYCDM1fpXiPgS24jn5j+d0uY8bsFgsKGNocvY3vexpA@mail.gmail.com>
Subject: Re: [PATCH wireless] wifi: mt76: connac3: check headroom before
 pushing EHT radiotap TLVs
To: Felix Fietkau <nbd@nbd.name>
Cc: linux-wireless@vger.kernel.org, lorenzo@kernel.org, ryder.lee@mediatek.com, 
	shayne.chen@mediatek.com, sean.wang@mediatek.com, deren.wu@mediatek.com, 
	mingyen.hsieh@mediatek.com, lucid_duck@justthetip.ca, greearb@candelatech.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 2:17=E2=80=AFPM Felix Fietkau <nbd@nbd.name> wrote:
>
> Hi,
>
> On 22.10.26 21:18, Chris wrote:
> > On Thu, Oct 1, 2026 at 2:45 PM Chris Kelly <hoopyfrood42@gmail.com> wro=
te:
> >>
> >> mt76_connac3_mac_decode_eht_radiotap() pushes the EHT and U-SIG radiot=
ap
> >> TLVs, 64 bytes, in front of the frame without checking that the skb ha=
s
> >> room for them.
> >> [...]
> >
> > Gentle ping on this one. Felix, is anything needed from my side?
> >
> > It fixes an skb_under_panic in monitor mode on mt7925u (and on PCIe,
> > per Devin's check). Devin's Tested-by is on the patch, and Ben agreed
> > it is sufficient as the minimal fix for stable.
> The headroom check works only as a proxy for a missing C-RXV.
> mt7925_mac_fill_rx() passes rxv to the HE and EHT radiotap decoders
> whenever group 3 is present. The decoders read rxv[4] to rxv[13], and
> these are C-RXV (group 5) words. Without group 5, they are the start of
> the frame.
>
> If group 1, 2 or 4 is present, the headroom is large enough. The check
> then passes and the decoder fills the radiotap fields from frame data.
> The HE decoder reads the same words, and mt7996_mac_fill_rx() uses the
> same pattern.
>
> I've queued a fix locally and will send it out soon.
>
> Thanks,
>
> - Felix


On 13.12.26 14:17, Felix Fietkau wrote:
> The headroom check works only as a proxy for a missing C-RXV.
> [...]
> I've queued a fix locally and will send it out soon.

Thanks, Felix, that makes sense. It also explains a mac80211
warning I saw on 2026-09-29 ("Rate marked as an EHT rate but data
is invalid: MCS:0, NSS:15"). Please consider my patch superseded.

One request, if it fits your fix: when there is no C-RXV, could the
HE radiotap field still be pushed, with only the C-RXV-derived bits
left unknown? mac80211 adds MCS, NSS, GI and bandwidth to an HE
frame's radiotap only when RX_FLAG_RADIOTAP_HE is set, so dropping
the field would leave monitor-mode readers without a rate for those
frames.

I'm happy to test it on mt7925u in monitor mode when it's out.

Thanks,
Chris
