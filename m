Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207661;
	b=mWIINXnuDdvSq4tLxy0D3W5CDaF7eAWaF/qvXh2k+d/7igN06w6Mtz5x2LmWJLrPZNMD
	 dVtmze7QQXUgdn2INukV3LQKJ6XXjlUfCHJR5ybDavMp1DZCfFtHhlzjQHjTgsEUvGdWO
	 4esnVr3XIpmXy85OdUrM+tjp2DpTD5y3Bk+tqa7e+ESbGJI1whA15vz1tU+sZvrx9OnJr
	 JCmCRWpDRYnUCwfAvjwlARBt8nJtQsAEB0Lf0cEge2mstz9dkvI4Z+ME3ctXP7UP42GBP
	 5yrtzCHbvUBPf0irSEXzAaFNbxnkQdJGK2ollhDkwA+JTGZMcdlsmzXpBU6cI2y8cbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
	b=nKGUaW82r0dk2Yi9UwG2vEpLI8oT8faML58OKNukzlgXUXAGDhpADl7VU/2dI4o9+byx
	 TCRvrTRwdgAvI7D63RU8+slmdx6OLR48jZzKu2g2LpXWM1z7nt8Dv92l3GPl8SsCmdy4M
	 Gzhx8Ljhk/pJFGl5Vm37PaxxaYneAtZBotC2g+BXzd2085jzfJTwCzPfstgmU987TnwPS
	 HD9KMr5JDopZfXxjJcT99CqNQ+Nf3H9xPeQEfm3Fa6rUWOjRGe22dH0iYDC59LoLpSrRE
	 Xt97JVWKOLBg+QqpgL+4xK4/7tY5Vp9ODgENtvska4txQ02PbXaa7/m6JdMxccRHqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lJAAuUfj;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AE8606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31AE8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lJAAuUfj
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so9056524f8f.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207659; x=1796812459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
        b=lJAAuUfj8gLH8YA30yD9/KVoSRzUCE/lDOeaTp1adp7LUZb0QLMBU8eS692r+h0jXz
         avreXoWE5xqKWss3WADQn+Qymm6ABoyr9yhjQQrrzrnUcmpp+0VwrgT8vLyzUN3tQ1Qn
         InKWVJ0u5dpW5BxigLZn9H68+noFDXEYxX+w+uEaZgU8PoRfjVr7tioSV8suK4k0ZdTl
         pKc4pfMgulsLJu/2nOqvr5sDqTdAqNGM/ARVGyv47wYIW3PNWn8TC087vKg9I02BB5HV
         bfT+ZPgozMkHWIFrWXZvFFm1elMccp64VoqssQlR245x7GzgUIXKoYNUw/nEWN0F4OnO
         fXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207659; x=1796812459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
        b=JD1oKARCGYWNZ71oX7AH0eqhIba9LBICNB81KtxlZq85EKj6MsFkdNdirSfAQcj8yj
         AGgYvJWGsVtR6RYx4tYbZ1uYOEeRf2OGj3V3SGuPr2byAMpIwRfXcbbhJit0knbojYBK
         fCwlm+Bo4svLp/Go0eYQZEFhMbd2G4mW9Ze3kQ59/zeLuLQ78LZTdxe+we1OaXXvg0A8
         CeX6hGVhNZCuXoKZTIbz0cBFsTogz9LeFEX6c1hLeEfuLFVaGKBk7k0CEGvOjBiXvFR0
         B+oOm0UMOgDWI5T9lscg+DwXOXNt0/19IsIgzTYgjnrnX4rd/WNlYmShGboXFKk1Dfzq
         rkpQ==
X-Gm-Message-State: APuU4Z+W34+Ae9RCj9uCLDhMWK7EX7phhYzNN2LxG2dnb68NsC7hqGnY
	nwbMGF7+ISxzKvPxC0G1Gd/qGS50DU/BNemc9InP4t/Mqm4x78MrooaMcAdoJiGDr0w=
X-Gm-Gg: AZFdTZc4Ky5/7WtJplCC55EGx8vxadR1iV2/UMSnwsKnfUSJ2PxS+m5ZfzV5G6TjlZP
	S8wl/zQXruqw8vTxLUWvidf8BeQT51MyOT+/w7rD9gdwiVwVtqbRT7yDpOw6B5bETyzeAJjVANr
	3DLpBWaCvfJI2+CwPBAOhgaeghTax8mnDopzX3osCk69OJIBJZ5NZvi7FTqJYZCi8aXzsNJ3S9I
	Ny7M+FPtR+huf1ZEnYj3qBBuVncxX3RpwdERVAJr0HJXlvp14sdPECq87wtfxGu+g0efo8uU+Vm
	IPqK0i6cGeVkXo9OMWn9Vpy1jQJjxtgVQH8ieqGOTSEeLheYkUoECKHE5DuRHC/gJPU+e+5grxy
	j76HSLAyrZxKKxABwXEINDH4SZFSKH4kNvi/3MOdU6Ft6WbMCnxYMSAEqLHyaYJxT0jJSYxcxUG
	9K5CHxm29OuT/qBRnUhUyJJiyAe7qDFBRewZwusUcV6RjhtULml9OYZ/aqniDbrNaFf7JWsYNlu
	roeij0rhJkdFvehqIJo/CH6UmR64UFaIHkq8gewyPqSqI8EXPsubzfn/CPxKt9TrdbywG8NX0v2
	a3BNN/XCuxC2uts43YQMmQGoDCcA62Tq6k2F21f9xsrJAlTTN1ffY9dyLQ78lb4at/kowEUiN4w
	osT0PsDvAEDFpnGn1pnmsEJJw80QFaGBPIoBb1kkE+BoadT0IkWz3B/XXggG0Mjlw8Ka9lox389
	IU6axb8f3abuRUwsHCe5DVBbLCnXf3hmcMn8Qmt47F6d4hfeI2WnJJIhXiB2CmD5wY5Q==
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id ffacd0b85a97d-4abb4c7ac0dmr88885398f8f.53.1796207658881;
        Wed, 02 Dec 2026 02:34:18 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78473354f8f.58.2026.12.02.02.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:18 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Conor Dooley <conor@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 07/10] dt-bindings: net: wireless: add XRadio XR819
Date: Tue, 02 Dec 2026 11:33:30 +0100
Message-ID: <20261202103330.1-reply-conor@aheymans.xyz>
In-Reply-To: <20261201-stoop-dilation-9eb0563bdd6c@spud>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-8-arthur@aheymans.xyz>
	<20261119-cyclic-shoplift-fde1709c7180@spud>
	<20261201083900.1-reply-conor@aheymans.xyz>
	<20261201-stoop-dilation-9eb0563bdd6c@spud>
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

On Tue, Dec 01, 2026 at 06:20:57PM +0000, Conor Dooley wrote:
> > should the chip's supplies and clocks still be
> > described as optional properties on the child node?
>
> I think that's probably a good idea.

Thanks Conor, I'll add the optional clocks and supplies to the binding
in v3.

Regards,
Arthur
