Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610325;
	b=xn5SEpHjCZ95qUkgqf3kAXC1jp1Fl7XYweyt0rs/T7S1ibkHoNOJ0VkKr2AJLAnqmZnw
	 uW0v4jlC0Q1UNcEPhL09gElCciuIYDBVjqRv0at4MjwK32OPzoDj5oBRQIXSApClV/lNy
	 vU03T2JB+PlubObsQ2cfimvXhHgnBF/FG+wNmElhl3UfnfLwh1PItGlYV2H8ateOM67hy
	 Q3LFkEn+GMnktHGRy7Lo2VWlibo1VMkfXbN0FBowTSP2HVLMvUgR4K1NdHKHtixh2SeUI
	 cg4sjz6xvvB7wzftCadlhuGkbtiYfDJMJ5C+GWZFVuFMEdsSTg7N6v4utVdhd7jIdyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7S7STPVTsWVqQts3Wi1OQGLbfTgeahd9M8AiIXXkpV4=;
	b=ix+aMO5iPdODRdUxssz+lPxW5M5c0KJpSw8zLWzswcHAQ8+Ptbuu0z8JCR5U46EA9bgw
	 w7cPS1oP8iRy70eY1T6e5LNLESIIh7nJyjB9BoYMYBTG98gGR6ixpPH3Yh4Peufd1orcd
	 X/rZORIj7f50+a2nwt8V+tPJ1HCmyhAcSj0ARet4Ii1Lq2THCk+xUCA29tPCvpDWKB8Y8
	 lHoTuUROKwPzeDZLBw4yGFA3ND/DPQVm+jWeppdNuyzdFlqOsWgyvw3YxK+5PCZQ9rq++
	 DUX8x0hrAabV6M0QYX2wD9/hHPqyXAnub5JYkqakdP5uLWsPIh1qGlsBoGDwxuYbG3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KPsVougo;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F6E606A338
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F6E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KPsVougo
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50aaad19fbso252998266b.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 08:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797610323; x=1798215123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7S7STPVTsWVqQts3Wi1OQGLbfTgeahd9M8AiIXXkpV4=;
        b=KPsVougoiWVzTRa+DJ4CL3kAk57v3uEZxQJhtrohsbY50kx4matdm2SQ4YLliTtvRx
         bCsdlOZKaLrrsDGls06RRJOHMAPb2HFsIfRPgKeXHSZ3S5yWDTVnUGJpKU3bGKs5NS6C
         b4diDMbvQD3Ux3ICwVlbr4hoGWOYzpD5iesvLGjxbSqO4E8s3/dBEwaktaMLYl4WKKpI
         nxA2rj12ryqyUoPrS8J9aRARgQfWqAGa37DlAm6HT2s7UQOv6myesy0tv662YqYdQV9u
         aYEVQljSoTrNsmGScjylFsmkitR5Uw/+QsTLxwy25CmcrIGDaL9LPDd4k7Tnyf0i/A83
         ZIZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610323; x=1798215123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7S7STPVTsWVqQts3Wi1OQGLbfTgeahd9M8AiIXXkpV4=;
        b=bZ1V6+EwSdFKrNlLov8l1X0F3Raq4iYOEA1DEv/EpBU8vjpUyTsh9642zczbx2yrdU
         dHTL0ik6LeNtWirVpbzxN/ijj1PZs2ahBaXXIQ+3GZpbn1LDzVQvPeOV4Vj6uIHkZhBm
         XdafgZ7J0c6m2bU06icyy5+WeS6jkFwMjmVCqyKj4cw+dzwyxaooUvX2h8KkEks7nVWM
         RbcAsiQ/IF9qbJwLhH7S5H3jcAaAGk342iBfRr6CxAh+c9eecHx07ZvJN8jeoA4T+CKN
         /6BvvtEEY/Gvq0pKzQ0e4i8E2ribVqDQIA/4Qp8Y45aLBUrnhJmimIMXFiMMgVYi2gJW
         Ujfw==
X-Forwarded-Encrypted: i=1; AL+hErF2jTESRPhsKIDFmjBIc6oTawmgg3TKx7Y99YtNjB3x7pzayHRS1PIEqC4ImCSK0v4yNAnIFo6EZkbvNHUJUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uED1U/dUNelBYkmipgKNKqmjO0TO123I5LSvDghBwuJrVmPI0Hr
	XgqK7uN7RITcrxVgxCbGkjhxLmTdARVVCkYSi3tSwhfMFb50Pm0WXJ82E0u8BBnGKK9o16Fzn+d
	8gRMiFx2u
X-Gm-Gg: AZFdTZfNhWbyjEzD6wZlONJdLnBeRBNmRWyWxqhlHxSS/TEmGfTQqMun4Oo7XH3lVz+
	SLCZIQb8ezy0/Ph3nZKhNeRGxk3yjJQBGquTDsEfBBgQQdkWYzVwfJP8KpTuOayDmS4T7Ce8YIW
	jKXOx2lw9bsyZMnP4Ps2s/8gcr4Idmb5TD6xGZoKEt2IWPGrJLyn/vG7duZjhotpaZjA+1k9Nu4
	MhZXDq3bp5y5jQ2nKBNBDbEguKo7hFXGQA9ahf3vmve6jo1usVXZC1dV2ztxcPLr74G1PtDainG
	MvCDD++ERHe3tUHLOwB/HVz80jnJCK/8zIzG5dmoScTz+mbs+2YRkf5fhZzEKHBsCm3rQqMjUys
	dJCvFUn9M+joIpV5d30+xNI6kf6NC6qwoYM52Vs2mA7mtsKW3fS1JPrXOb1EGlWICZDKhbP1yaw
	fhAEZnT/fFJESygjESvcgZJmsdR+vJQB5PwwxXSBF7oRzS2w4bAo8grkkRCZ5PmzRygb6Yyq4l0
	MH0QeS/bTzIvyGClG/qOa28j+GCg0s4lTTL45VTsAt8QtMEk8yve0F2EzgqFOhx4ZYMn1FeD2oh
	TqXSDzmm5HV6/b17rTZRnASyXGt5XRqZvacwP8TLgrnPaWZTJsk8rRoY0UzFtZSLXmvGzDpgToT
	XKQsCMYy3mdKHJxiBq66EaHK+bDCb/p7hijYwRSKJtGo6Zcr9zS0o2YKKdZZM8BlnVx5b2jJfyP
	WT092IjYFBBqovHEePNr3IbjYE/6VWJcBOnQCliKueosa1kvikybs2Mzq5z0/ICWhatNmvXfdrY
	MHz2dYgvOpCKaXeaoZ6BZaka2mnLRgo52M7W/l/8mByjMu2C2YjMI43wg6fqZ7mKYDu78WtzDXW
	Mj38Dw6+F8s4pxNi9fDyj7Mv3CYEX9SoUz8=
X-Received: by 2002:a17:906:c14a:b0:c54:9fc0:dfc9 with SMTP id a640c23a62f3a-c56bf841999mr215310666b.13.1797610323515;
        Fri, 18 Dec 2026 08:12:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm271695966b.67.2026.12.18.08.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:12:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: ignore the PPDU ID format indication
Date: Fri, 18 Dec 2026 17:12:04 +0100
Message-ID: <20261218161204.1403261-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128172827.1168404-1-julius@bairaktaris.de>
References: <20261128172827.1168404-1-julius@bairaktaris.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Nov 28, 2026, Julius Bairaktaris wrote:
> Firmware WLAN.HK.2.12-01460 on IPQ8074 sends HTT T2H message 0x30 each
> time it starts, at boot and after a firmware recovery. ath11k has no
> case for it and logs a warning every time:
> 
>   ath11k c000000.wifi: htt event 48 not handled

Jeff, the patch still applies to ath-next 6c17058df513. Is anything
missing before it can be taken?

Julius
