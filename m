Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954135;
	b=RB83sFbmkioByRfdh8NOoj7gkIM7ZjhVKVKP+Xk25PPRSrGyLjcBf3FibOKzcwPCCEVw
	 jkoyRU2/bSTGGljfB7MQ0kFXhQH3ASYFS68jGkmJtpnNgZb8Z0XdPqYu3HVnrTaXNWnbK
	 fpgWTiCuOPXa93i+NgRKIWnSvYv4p+LtVtGiER/k35u8s0aaDGugtUV73ThtPwP5U0qO1
	 0s3q7aUZ0JVSW1fUmTJ1e4A3ZjYaGCMDQdg/omGJi7yOWxOVKtls296Vop7e5XyxgQID0
	 dB/m0Qqwcyo2zzciMtYMmblMyLoEaBfjGj8LFpoCqjzDevc4EtvfVUGemK8URXG8Eqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P3S6wv/PX5KBhJ7AnHVCHaJ+nbKLF9gmFl3kUT8P0Ok=;
	b=hAmdb4viQB6VhW4QfEnlI0bPnV4wk7eV0zeek4/yV0wl0bCzJOo9yVOGL1yx90BkthLU
	 EvK07xlRvXv6gyfaUkVoBE0NrqXhFxS8o2g75mDBAkzWlpJqeLhjoJ7PJ+K5BoXBHt8g0
	 smL+U5silWZBvjRbpvPiRMNNN8g/oHOwXojE4weBI8dbqTMSdqnTNuku09fB2Sl0Pu54q
	 aHTLdVhC2qgdrp5xgOUhU5ozFykh+cAPK8EZDbI4zyYDWN8jXWL4xcjkEo82UJjFlfP58
	 6cxdW69pwRC2+ciSoR+vuMGjBBdNwbl5jM+l6iYVzxEO5tiyPAh9bnl3GMPwvssQAeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=remarkable.no;
	spf=pass smtp.mailfrom=remarkable.no;
	dkim=pass header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=TP5sceqS;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30146606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 15:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30146606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=remarkable.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=remarkable.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=TP5sceqS
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566cf8359cso157779766b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 07:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=remarkable.no; s=google; t=1797954133; x=1798558933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P3S6wv/PX5KBhJ7AnHVCHaJ+nbKLF9gmFl3kUT8P0Ok=;
        b=TP5sceqS3wgVkBQMyO75t0S3II6JHtrkVc8ixBxkluHs0ZGBrSMOG6KC9gT2mGQvrF
         DOz9Ob6ynDw+vPrhjS4WMKmsvVOoVyAg1J0CU2A9sjuHP+8jSbRMIQ7bb9lYRgXALv+q
         OKBjJkDInhQVw3cf//HxqdYfIaKA7SkoRFtfMp7uSvqV2C8wXUA0v4UxAW+yVCHBHc+K
         XbXnYYRiXAcUOABvgJd8J4P5VgnHVlksOECvlzkZseKbXo9hdEShEuN3Mqw3De55Da+m
         M+2X9ATPkYXGq2p9ayczNvo5wcRsq9LyEPZ2ES3PWXh1Y0IMX1H5U7XfHBaoJVAmDPyT
         XLZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954133; x=1798558933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P3S6wv/PX5KBhJ7AnHVCHaJ+nbKLF9gmFl3kUT8P0Ok=;
        b=S0IHKzPFMi0DwEUwxAUUZiEc7d7VKpdr4cTvg94+6+cTP0BNYC0+QlMbxdr4ah5S1d
         aCF7FTfWen7AJob/ogn1KU5E2g4yVXkSR/YH+tCgo4fcacaiC2HwORuser4JNdAPDgXQ
         Up2sQ7g1WtEkXkL6Q+1CPJoXIDCFk25R/owZ/O8H0MMVf0npkepfeCS5vevdi3Ghkgm8
         WS4xTsE0kpSskdxBPNyw+kISgy8CS7bW1uXVGhe4y3Z4MK+h0MWY1iRKs1TBxBKwtMVs
         hSSNNg67jdPUWKSqYts9XI9gTcSuCCHTPS16DGUx3CgBtwOyatwu2rwRuJ8w5xbjtTo3
         nkrw==
X-Forwarded-Encrypted: i=1; AL+hErFIcMKvXRbAfWhCYokRxIkJMVrLG+xy7JcRhZ4DMx2sCdE9zqKKIH5Y0cEUo8sf+uE38+DfyWPotCAP47bv2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlO1Y6zUmFj2xTkzQ8PvndUZeLjn8NV1KhptbQ/A3sPxfMQsy4
	ulaXI+Ra6peHaWREzo0Hg6MmtAQJxYkQr2rgdoCAFnU2YeDapJiPWh1Y+m72F836nL4=
X-Gm-Gg: AZFdTZeN4lD9d97OVs/jan5WXdF62ECffNnYa5fDlFkWALzV2PnaeZWv/klEdVOagyw
	AnmyZon7bD2SEE3ACnB8PHrtjnhr1btwUHs/Rvw5I27hSO1Vy4FkG46tN4I8gDGgRSHi47qyaQz
	UkUhSS8Am4Dm2/VKWkmT8hYM2ld3/XnwaYeFnWdNkJt9PV933bSh0cjdQR/OPbRrY9UZzuhfpj2
	qQ60jO2qfdJYRipBgtYLNAjuRcDhLSlQ1u5Rx6ep46+CrTjfqbXgDnmDDoO5Q58p5Co5mqQ57l7
	OT14yGgwlI8k7GPhqxxnnxEDVy4wvFLB2+++V/b7zNZR+BE8d226Ue9EU5h41BP9ydwNvsU5pVQ
	EUZpK2NsjuAoqdrTIKGjlAFxAiUBHciKbI/gMQ24BhrFfMczLCSO4UYIADaQxf87Z61IRyrWW1T
	VAm7b3WN/1YLlO+aI7jUUTQO56mVWtNz++HnWkq2cPnqC/8IX2PlPTBq4KnTi/rR+SGteSCqz5A
	pGuw3HwReo9EjV238CDZ8ANgc2HHJALEPv2WcohixseueLUZKnDgzRTLuKFVBMT/VEmASF1rqSZ
	IYkA9jm9BuTyBpPOUQVmhUfId3STGq+rtgO5Pq9Qc6M6EWztdhpFjwHe1jaCWGJZH2v1IlOXswI
	AaE+mcK5+FTuvEY1fdj+uGjUUloJH2hZ6i/cR17ARDjwRmQ==
X-Received: by 2002:a17:907:3f87:b0:c56:6b7d:e619 with SMTP id a640c23a62f3a-c59ea826824mr171203966b.43.1797954133400;
        Tue, 22 Dec 2026 07:42:13 -0800 (PST)
Received: from viktor-ThinkPad-P1-Gen-6.home ([2a01:799:c11:700:ee79:c6ce:2a18:60f2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6327c2sm259819666b.53.2026.12.22.07.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:42:13 -0800 (PST)
From: Viktor Korsnes <viktor.korsnes@remarkable.no>
To: jeff.chen_1@oss.nxp.com
Cc: Jeff Chen <jeff.chen_1@nxp.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org,
	Viktor Korsnes <viktor.korsnes@remarkable.no>
Subject: Re: [PATCH wireless 0/2] wifi: nxpwifi: fix SDIO card reset issues
Date: Tue, 22 Dec 2026 16:41:56 +0100
Message-ID: <20261222154156.296819-1-viktor.korsnes@remarkable.no>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221114811.42407-1-jeff.chen_1@oss.nxp.com>
References: <20261221114811.42407-1-jeff.chen_1@oss.nxp.com>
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

Hi Jeff,

I tested this series on IW611 SDIO (i.MX8MM, nxpwifi backported to 6.18):

- Repeated debugfs resets while idle: passed, firmware reloads cleanly
  and scanning works afterwards without deadlocking.
- Module unload racing with reset (rmmod at 0s, 0.1s, 0.3s, 1s, and 2s
  after triggering debugfs reset, followed by modprobe): all passed
  cleanly.

During testing I also tried triggering a debugfs reset while associated
and after passing RX traffic. With only this series applied, the reset
itself completes without deadlock, but SDIO RX ends up wedged afterwards
(re-authentication receives no RX frames). That turned out to be a
separate pre-existing issue where card->curr_rd_port and the MPA buffers
are not reset on reinit, which I sent a separate patch for:
https://lore.kernel.org/linux-wireless/20261222153021.290374-1-viktor.korsnes@remarkable.no/

With both this series and that fix applied, repeated debugfs resets
while connected and passing traffic recover and reconnect cleanly.

Tested-by: Viktor Korsnes <viktor.korsnes@remarkable.no>
