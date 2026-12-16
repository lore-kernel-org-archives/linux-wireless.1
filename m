Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455809;
	b=l+HONwu0pmbN5d/028vUoNpLzq6mkma1oAkxatDZ92DAtK/yLo5a42A1xvKoeg2WIZ+u
	 5sdppCOjmISB1a4p/wBmgHFszqnpfA4n6T6X3NQMEvG9MHMXmM+38d+k83IOY0c1mrHbR
	 1GU+xDAWaKZhiit6mvVo4sUqif8OkE5ksC820uELpWOdbVQzv1AJnVBTSvmIkZGtS/lZ0
	 +DOkMcw0CcmdzyYOBOiR8eM8hmBS/6mFlG0ECILKLifLMhKybTUSnq9Q0EMB/PRlYG7A+
	 jU9r4h7qbUVq9LiHTyAMV5hO80dDCMJShEuVtTiulHWl3TenOSY3mE3lVeDG1HIDgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YgMosoraTxrZ17ZqcyOwLmXXm/oZKVpD7ZCsHOKe2F0=;
	b=NW4YTL/z1aqlbRI9eDoeJb2Zn8BmMaMbAflJJJq0DHs68O0aoaMZquwZig9AE6CXocqT
	 pymS6oZ7nObh2tf71VQo5h/00S1i7E34WXZot8ZB8j+prEg7raNK+oBp6KzC8V6gHFX0g
	 cNdolH0J1qaotqAytrPYghG7zcgZpSijWgeGcaDlQ/hpBi8I8QF5JIdGVbAU7L6FsHt0v
	 SmH9EvnKyOLEibF977eK9fihLPT0PpWdVgN6Cc2arL3lmD4sdaAl36etcWHsRuZ1GeBm6
	 +6kjVY3dO1owTQHvvSYl7hmHROC7NwPC0BEH4A+taxpXoyMmJrk1L8rMR5SNGkPeuLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPLuH0EV;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7F0606A68E
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 21:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7F0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPLuH0EV
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so26741a12.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 13:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455807; x=1798060607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YgMosoraTxrZ17ZqcyOwLmXXm/oZKVpD7ZCsHOKe2F0=;
        b=ZPLuH0EVVW/1sJAhHQyySERLpu2wRAK4W3Bz2ND0HE3wWmaGq7Gnsf60s6ubqO5izU
         1sXvSMeqUNSEF64+9wgZG+C1vohde/PVOcyox/41nnTCsMruNVwRKf5o0nDwBp5UvNW9
         G+rOokRBQ2Gow+tpWhEGLtf047go8KlAqwoedCPwtnkFzmN+kIEgK/GKD2g7VKCC6K0Q
         pfxYfDg1JKo4dDy5iGMLlK+nmYedYaMIfLxgN3LP5sytwisSlQpXks0R4Og+SGDHhRCK
         wYMn0oxHSGvVHi8SE4gRdQA0LY8//mJCRea2Chjs/0wHkHuIVUktoWZTbs77wRHzyTFm
         hOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455807; x=1798060607;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgMosoraTxrZ17ZqcyOwLmXXm/oZKVpD7ZCsHOKe2F0=;
        b=IYeXyCQSX3Qup/7VyJ49264bFs/5ugb5UdBqutNmtCVTDKu+5ssrF//Mg1FeloMtTM
         nHaLxexPAPhmAAmsYOsyx6QbiOjsIRHEVm88AugUJLWMwrwjCc5AVO3Fxa431YaMxZWI
         lHrABt5QCYq/BpTIYO9xN9tAEdh91USHCZck3J8dIkkcQRSrcOrAz/Ivkj8v94zP5aCY
         x8GMPUQpbzlIzMYAb6QJXHPq+RhEwvj6tjPotYJoM466o+aNqprr/2zyq5ViAJPEtEOw
         KhbaZ+o+9Gj90cgws5Eyu7z0MBj8u+daK4VdepzJpjlSbQ7ABW04ptJHC+yA410TVj52
         WUsA==
X-Gm-Message-State: AB4q+uEqH4YbPt1m2PNykguypTfpmt9cp1A7uJaFwf4KP3m5qye+UzE8
	skvWlLKR8rYv1vhqIgl9Oarsdyhw3z3EGTMIsfFVRuSltoPfoUL+EfVzWIxWqtEQ
X-Gm-Gg: AZFdTZcgnOwsa1etZS4jCBWahiQ/daFjSGbfLoTw2sw3tkK05IfQ4eV8twOF0q8PLfs
	+HSct/v9/JivLNiKqisWSc9CEh88BRIr4p48UiaBQLtOBXH2vnV/M/psxvo+pRb5UDXaEL86KSz
	rUvB6crU+ligP+jpwr9CqNp8JzirEXFM6pwqOoP633ZMrvlEwPGp+K0XltYbgbYG+yoMd8REWAR
	joyajJ/E0rKBvr8BarGX+h/tAQj7ba2PdCINSEbrXryiCoeA3vXQsw5flLqgmI06yNPePxANzYB
	veM29WM87WYbvj305IcoUWKUmxMBe64zXXWhLODYLTFOMnfo0yA5knRlVMnZYX2nmkyjvQ8cZR9
	PIEDCdGU3PCMHp0pLK9Xwws0NOwoaAfPnl5340ZV7DcK8ZF/8iT6KQvH53hAqBooN3KfsF36j7j
	fpQblekBCNOhBbXSTGSgWw3XhxldnikAeKBrHrxyBKvq2KNy9zFNayDriUYZizWgix42y2jsBM+
	RhoPxGLh3/xTO81qnMU2pdOC0q9BDQ7eIiPjxUcdHbFr1po3vr+GTakLU36teFl8+EERaHPv8un
	gGZpajlUM7rcknS4nhW2N0N8c9S8xOYEo4t7FkKf0hc60ZEo
X-Received: by 2002:a05:6402:42c2:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6c961ea0dc9mr2689720a12.21.1797455807166;
        Wed, 16 Dec 2026 13:16:47 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2113024a12.20.2026.12.16.13.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:46 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	arend.vanspriel@broadcom.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 09/10] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Wed, 16 Dec 2026 22:16:45 +0100
Message-ID: <20261216211645.225059-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSXgp1RWbsW+JUeAUB6p1Wvk5mDf4iLoH132TRFjcYxyMQ@mail.gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-10-wafgo01@gmail.com> <CABOQOSXgp1RWbsW+JUeAUB6p1Wvk5mDf4iLoH132TRFjcYxyMQ@mail.gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jie,

On Tue, 15 Dec 2026 23:27:31 -0800, Jie Feng wrote:
> > +       if (fgc_pulse) {
> > +               udelay(1);
> Existing code uses udelay, but I think usleep is better to avoid busy waiting.

These are 1 us waits. Documentation/timers/delay_sleep_functions.rst
says to use udelay() for very short delays; usleep_range() goes through
an hrtimer and a context switch, which costs more than the 1 us itself.
The rest of bcma_core_enable() also uses udelay(1), so I would like to
keep it the same here.

Thanks,
Wadim
