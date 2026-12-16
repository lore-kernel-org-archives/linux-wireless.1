Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455807;
	b=D50MeYPeHrD5VjSFouwutbBiv8l0LoQh0HBOiRv94WC2+xO+oCivO20stIy/5Q1MncdM
	 hJM2Bv4LsVEgTLoN1I+l9YweKAAt8n5hR/e5Nqo+89QjYO95i1PXxIiu5dIEMzWlWkbo3
	 f7Y2TAwnwkajZSYKE0yPScopz8nh56YYbq7l04Vs4XIiq4NnyRgYzU3Tw7NVKu9CNoO2t
	 NW1tE8dFwVGQb++MBPA6DhTCM/YFuKBM6Kjj+dW8lGkh00ggoSbC74Nqr0vvEjBc1CsDj
	 ckoBPOa2uprdlPvIgrydrtRL3kwCyH+8kg4WM8FW4YugAFQpfoHWjT7p+m7/2aOsjkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RV0O3dgiYEjjO2T8CVktoE/wlB0kdD0eXrZktOwjdY0=;
	b=MXAtmYdePrQ5v4JQeHJbtlyeEevrR7pn04H6+pEAHgXfa3xV6Qk2WuZTZWinHJACDcrN
	 h6vv/sc1TO2nCcQYQWO7N/HnMb8Zim+HA1sB0xhCkLNhrvIrU6BnamWROXtKwMLoq70yF
	 8t0Ocvd3WCF1ffjJTchua0ju7sqgD6TX9ikuk2egA0Nq+Lh8soghhsdkUfxYvMK+Cqli8
	 H/pn7OD6FRaU3dbt9oj3zMilGgK9mIHae3pIqehEwv4l2B8thyuduSjmo1aEkmy0cM1Bt
	 NrDUUrUJ0Sdpx2LG986tT6lVOvDsoL49Ij1c28iq7/A3R0bqAsNmJPPgsYeKdQg7kKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rGp/WcaD";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51162606A336
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 21:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51162606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGp/WcaD
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ceef2408so13689666b.3
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 13:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455806; x=1798060606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RV0O3dgiYEjjO2T8CVktoE/wlB0kdD0eXrZktOwjdY0=;
        b=rGp/WcaDsAnjc41Xk1YNYul06E1ywq5coIIHyRpkxfwSkp5lFZeCiysEQavwuYfO0r
         HkcJmm7FNSZEwFpgxOnxsfVo25BqdZtSBp4vFRnnnKLanERwRyZojORY0CXhDZ6/GFDL
         Lwe94h6yHL08l1vUZdNG9W3lI4asTKEBVA++TpVVeUkJSWfwNTyOQFyPDbzfm3IZ7GYZ
         qqCPp2UERtwq+JqfkDsZM9Awd59iPQvhjpEp9L01Bbts5pmkhcIavVyF2rz1aaLngdh9
         Ih/ZqeKp0oUJw7XGkNavblEii81oQ6r1VK01pgMpE+Hr/kD9z9zSGD9eO4fp13TBgG/s
         lLjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455806; x=1798060606;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RV0O3dgiYEjjO2T8CVktoE/wlB0kdD0eXrZktOwjdY0=;
        b=GiNY6Zm0vzXYZXp72vZKMxl4fil5P7GaGWW9X86rO0CksHkgtO69LdOAZoMH7O0T4U
         8p0UO7K51H/+QrVGK5dW8uR0oAQdBWwmUOQ6Kbt4NZdNy8gXaiqeZd9SqLdEIm1B+CCK
         acZ/iKp3kt0qz9sUH1ROAi1lw9RHcRul9F5Ya5a9POF4/EMMNqdmjTKEHLurW/POU7I6
         QL3Xt3fkeZ9r8MsS3gDO6jX3jMBX0wXpH327AA6dlGEOXoJd+XdaltruFqDJoeel0n+0
         Qpz+9F6Xb5mov/kT14QL40FCext15e4SGGDu4j4gJscwVZMOr+IvpFOTm5rG6+tFEvWs
         TgaQ==
X-Gm-Message-State: AB4q+uEwd3MWrUfMceH8orRBtN8OufBhErYq6+BzNHiEa8AZrmK8JPck
	koEM6FXUCcXJ5KCHp8LEDD9/Gp5zEK+gf0pDzciKA8yIx381I8DigRgB
X-Gm-Gg: AZFdTZeE2e4e5BeEhHEzPsDYRcgsA4wsUmiuf955zvpXHSdH50ZLonLHDx/qrDon0UT
	cRpOyWsnLuDEORoBz6GqYKh4QZbl4Y2yYWDf14TO/cfOIBs3LBUZ4WMfNdazLJnglm3vcHiRRoQ
	Z1iRvqW5AB/g6+1gbzhdZsBReeuGXbXvVEWXyyrFNXFRznmPSgCZr3vfhVa4brfWeRMZFwPE/Z2
	Hx1KqLrwBWRpUWd8QL5aiyYmPBZtUNMSRjYH0zaP76Bzj0fXUZlVVwBN6vww4plScLDJs8XWRZY
	binbN2OnUMZXjcjZjg3jmtqt1GozlqTIW4OTZrRZ91GxOFlhP+++2AYZkZM7MJPPwLiu5xvtMd6
	p4Vir+XRwiPevtjUrr6jwc4bwu0JM7EcOqO/HhBnzuIo2KzZRnALWwYpytruG5ZP8R38sqLjXLK
	eCld1hl3WOOQr/KEnB92krrBbN7VU0de/UF97Gz6KVwWUFy1cub+9lqct6MuUmf8OLaUVbZA8gJ
	gOmXIPVfhcP5Hmk+8ORXtJBy3WR3323+8nP/GSr3m8iMem9LNUDDBtPTC+FQnWMLENpd0ZY1SnO
	xwi/64dXByU8kU75kYV14XXhxYINLczckAJLDCOEykyjGv0U
X-Received: by 2002:a17:907:7284:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c5675154ac3mr285570666b.31.1797455805670;
        Wed, 16 Dec 2026 13:16:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670efeab4sm109509466b.81.2026.12.16.13.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:45 -0800 (PST)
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
Subject: Re: [PATCH wireless-next v2 03/10] bcma: host_soc: Add support for an embedded WLAN bus
Date: Wed, 16 Dec 2026 22:16:44 +0100
Message-ID: <20261216211644.225038-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVEtSNQQ-F_yh+XT-2P9oEr5cGtoYo_xmqhgxhFLZVkoA@mail.gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-4-wafgo01@gmail.com> <CABOQOSVEtSNQQ-F_yh+XT-2P9oEr5cGtoYo_xmqhgxhFLZVkoA@mail.gmail.com>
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

On Tue, 15 Dec 2026 23:34:06 -0800, Jie Feng wrote:
> > -         the memory. This only works with the Broadcom SoCs from the
> > -         BCM47XX line.
> > +         the memory. This works with the Broadcom BCM47XX and BCM5301X
> > +         SoCs and with the WLAN subsystem of the BCM47622.
> This should probably be more generic, since the AX core exists in more
> than just bcm47622. Try to figure out what would be the best way to
> name it. Maybe BCMBCA or BCM67XX?

Ok, BCMBCA is the better name, it is the family name used in the
kernel. For v3:

	  Host interface for a Broadcom AXI bus directly mapped into
	  the memory, like on BCM47XX/BCM5301X SoCs and the WLAN
	  subsystem of BCMBCA SoCs.

> > +       /* BCMA_HOSTTYPE_SOC only: WLAN subsystem inside a bigger SoC. Its
> > +        * ChipCommon has no flash, GPIO, watchdog or SPROM for us.
> > +        */
> > +       bool embedded_wlan;
> Can you explain the comment? Other SoCs bcma could support might also
> have embedded wlan.

It is not meant to be BCM47622 only. The flag says: this bcma bus
is not the main bus of the SoC, only the WLAN part of it. Its ChipCommon
is local to the WLAN block. Flash, GPIO and watchdog of the SoC have
their own drivers, and there is no SPROM, so bcma must not set them up.
Any other SoC with such a WLAN block sets the flag through the match
data of its compatible.

I reword the comment in v3:

	/* BCMA_HOSTTYPE_SOC only: the bus is only the WLAN subsystem of
	 * a bigger SoC (e.g. BCMBCA). Flash, GPIO and watchdog belong to
	 * the SoC and there is no SPROM, so bcma leaves them alone.
	 */

Thanks,
Wadim
