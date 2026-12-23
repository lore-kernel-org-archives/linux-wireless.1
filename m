Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014005;
	b=rCCKOAVpZZIeEB1S1Rp8pxzLR/lA77Q7mAoYMXonWlbOMYE2UiwwKeIjKVXaT2/uTbUt
	 VHjUzYHRKilzESsknUyNxy/P9vDjt7TBrmCU9ERzJ9d5qJYcJ0UXERqLbZdnOWWTfMREX
	 KXjQothzJZcZaW55/fdtzVdjswemjIcEz0hYtaZXMB2B/hkYAu/mxb01qwb3wug8IelQI
	 of1SDLMvY0IYJYvmKTPbhFjcUFNIOsBCiFbBR2aFnuBDWInqIQE6kydaPLw486gKUYDJJ
	 u99BjApZhHxTxfEJA0R36EKsBah78kwY4qwUSzLlsE8iMtviXCNW7Ior5LPlwB3MdHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=iFag0w8a+XnWYJJ3I1KYxvmm88h1ZbE+4fSANLXe2ng=;
	b=jW0G9RNPQwfhnzdly5+W+VkICAGUxMMF0G6wIAnTz5HU56JmfPIZikObyEDRYZUEJDtV
	 wX0LcjP9JlC708psb952tS6NX3wVHTXQwM66mjPeiN7hjv9m9r+64ul1ymiUg6xTyhyVt
	 F5VTSYpBZIibi7jqYyg/EXt2YoYh3pwDoHbqPnnJEFUk8IGrG4bqKjG7zhmHT7HTA314A
	 G7w5yZzrRy2WB9jVbmZMMGjGGO1qFFJD3SNX1xwWxtidn/gGkNDtRxKUC9mZKYYtzj2QR
	 vgzVcyPQpS++fIHI/A3hu09i6e7Z2AFYoo/8sUEjGvp6lEVTvXovDZhcTRorWxVtzyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9b83MyT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862F5606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 862F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9b83MyT
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so614851eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 00:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798014005; cv=none;
        d=google.com; s=arc-20260327;
        b=EgL+COl6NxJSL55TW0moSvjmd3bbyghWD2ov+oFtW/+S/xqyFHber9GP+Q/OsBv8f/
         2pRXit4tXsUX5W0RSnKugYbwvZqWwOTQ1w34fUgdIZ3v72QOeNdiyN1El1le3vJlkVgq
         kBiLGMjJPLaoL5t0oMeR+r/vzL1ya/wtLeYNajseuudCSMYq7tD67KVTccHNbcBHYbiI
         L1ukhOvRnzWA3Hp0/Vqm8RpZvz6lbS5A3Z/xtbGnqPdmWYMEdQ/vziE6NPkyl+o146qk
         HyU5QiEtOWwgtm9x4uIr/uY3S2s4xuLJIYwYoiPl5WWStojia5SW6S/abWXBNHHotlao
         dJ1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iFag0w8a+XnWYJJ3I1KYxvmm88h1ZbE+4fSANLXe2ng=;
        fh=fjzKtothT82XkrGL+FCjwcJhDK7U9f8FUCHsj47fLo0=;
        b=alvZxPshDhUze0ZeHNnGp86yiaoJcicEVzcqWUKIgZzyHZZbJBWZ1zfo/TeqapQra7
         6cLYbdwmzyRYOvxlNOQxs08lod8xsHl42ZWzop9vPZ+EdAWmjHypwpsSAGbqM72rMW8h
         UqQ4FT9Qn2vw6L/w1FlpCZRxJKNYG8hNXmMT/GoWZXprSvF0VzvkCFzUG2BP+BQbikZn
         /j9TkXAL3ZUG74VG8gogxx1hDTGNziGaxEj0ihR88TRePMA0tYoZONrP83bKbeb8PJtZ
         5e+W/WsBxg1+JgD7c8ZcOH84VFR+xdJuKaKDcXiEGBwuiOk7e9H4JrDr0F6tcJA98JSY
         vIyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014005; x=1798618805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iFag0w8a+XnWYJJ3I1KYxvmm88h1ZbE+4fSANLXe2ng=;
        b=g9b83MyTbUBaS14PKFJyiaF8HoGnD3f4vceq3oNCaHu/BhjlX7lsM49kZxjsam2p7s
         nXBKRk3oMz2F1JzX6ZplE6NqYk44iOs3FqzmNrPlXaq7UkXjor/OTtEouQ/Vjnx9OFmA
         GHIrrFNnaeGcHJkq2AARhQPPvwtIie64lNHV4HTTD9BFdBqPWjOhJKGfMkHNMsvLE1u8
         5rAmhHf0IYO3K67JAx0Y71ROnCpgTf8PfNrY0UTIVwbuiGrmEVMwEMSqQoH8FXuAs+jF
         /XgMCxT69qGZ59LWb1hctGW1cUOGtY+jlEyeWUmw3XzQVTtUpK1yiJFj4xHQtjZ/FMHv
         /Q4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014005; x=1798618805;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFag0w8a+XnWYJJ3I1KYxvmm88h1ZbE+4fSANLXe2ng=;
        b=JBt0WN4mDtw5S22VBdZshNuTInKfZn9KRynEKWzbVY+mSr34S+CMQFQsKMDPIWb8ON
         Uy6fzdh+BSRkdoC3+h30/9wVUXJ7L8dU/yiQ5pB2xeQXkY5J5CKobmHz1s51MB8M3b1t
         n2DQDeNpO7PZ6Tkyra7Di7JP+xbbLRa3GlBwRI/y947txsMkL9M8uUHxpTaA24DNCk7r
         q8ERpGUQXaE9LfNRlIpMhCzhyRzTFvuL7+rNcKvu7jt+VbfwWkazDaBOnCjGxEWIktNc
         rulBc3JXmfmipaa1F6oAe0hY6fNTKetbG+Dbk4HfrtD3AG516dYKNZcQ+XUAjLaA9qSV
         wf7g==
X-Gm-Message-State: AB4q+uGGFjSl+yG23EbZaO2fyeb+o+CtaXlD1MKJDMapwW+CQaTCQXd6
	C1eLe865t2AqTF0hRx/ACEaMK7S6Yg3HylvbDzpl0tnHs+04VOfEr/fL9yuLeCemD6iJOSfjgb3
	/rFV5HpTvo3M4p1cOUyAN6Bf5j4xjEiQ=
X-Gm-Gg: AZFdTZfz5XvhkII9L+RuURPOJzCz+SMW/flcMKxUDSbFJI70v38IcESFg0CkV749e8z
	k3oEIH76RP4yflw/ISnrANqSpJsiyNVMRXMMSwknmwf8Poan1k1T369HwhRBGq1bEHuErTIXn/j
	8EGLdDudZPF+jnpzWUGjMbKNK/CteFaVnk+oqp0wHjIaPdn3L0AmB2Lj3hqPD/zn8xe1BaBdycT
	FpLpeYssWCacV3QAL9Hb71CC/jTZjCYXuhRit56+KCAsUr4RDrZA++nPQumQUUBcXxnFjr2yYvz
	kghKkAOJ5EcpudHDPPVQvjDDjbmhzLKB1apqyIr7y2p/FZL8Upq2G6o9DmkxU4nbQNV/BLUInXo
	FZh55IsnssmvolMXpS9KLZPPSlsWgYRi4T+f/kR0XWh2hoAepgRm3GJKeOTg=
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-38b2783ccdfmr6763514eec.9.1798014004574; Wed, 23 Dec 2026
 00:20:04 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212174154.16163-1-914fabian2023914@gmail.com> <20261223071809.3032305-1-naveenhardik12@gmail.com>
In-Reply-To: <20261223071809.3032305-1-naveenhardik12@gmail.com>
From: Fabian <914fabian2023914@gmail.com>
Date: Wed, 23 Dec 2026 02:19:53 -0600
X-Gm-Features: Aa3M54ql5kqfbFWco6pehM22SqbIOcDdVuZN0dQgEP2p8b8mqmYl5f8qPodIegM
Message-ID: <CACe-oMbCuV9QykrjGv+z+2HEK1mW2ko4h_xutgfam1XwZtfmWg@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7921: disable TX A-MPDU on 2.4 GHz for MT7902
To: Hardik Chadha <naveenhardik12@gmail.com>
Cc: linux-wireless@vger.kernel.org, lorenzo@kernel.org, nbd@nbd.name, 
	ryder.lee@mediatek.com, sean.wang@mediatek.com, shayne.chen@mediatek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks a lot for testing and confirming this on another machine and on v7.4=
!


El mi=C3=A9, 23 dic 2026 a la(s) 1:18=E2=80=AFa.m., Hardik Chadha
(naveenhardik12@gmail.com) escribi=C3=B3:
>
> On Sat, 12 Dec 2026 17:41:54 +0000, Fabian Alessandro Amesty Tiniacos wro=
te:
> > On MediaTek MT7902 (14c3:7902, firmware build 20251212032046a), TX Bloc=
k
> > Ack on the 2.4 GHz band suffers from severe BA misses
>
> I ran into the same problem independently on an ASUS Vivobook X1605VA
> (MT7902 14c3:7902, same firmware build 20251212032046a), kernel 7.4,
> against a 2.4 GHz HT40 AP:
>
>   without the patch:  firmware "BA miss count" 6026 of 17196 A-MPDUs,
>                       449 tx packets / 1121 retries / 47 failed,
>                       14-24% loss on small pings to the AP
>   with this patch:    0 A-MPDUs sent, 0 BA misses,
>                       930 tx packets / 192 retries / 0 failed,
>                       0 of 300 pings lost to the AP (56 and 1400 bytes)
>
> I tested it applied on top of the v7.4 mt76 driver.
>
> Tested-by: Hardik Chadha <naveenhardik12@gmail.com>
