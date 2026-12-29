Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523705;
	b=DGhCY3n/04bh9zKw6AaNrPkoWKjzd8OM/3VAqk1y/4+V7MGL8s51a2wg5gVtzcPoJnYY
	 Q5WdHwj5uIveZJd77g+4o6rrXfcJpT/gs+OrYB7pJmnJwpStzyu0FYpEux6Oe2qR6/j0i
	 r7B5XnN3haA+yO3Sv2fzlRMzj34Ul3GbqrURTyseaYNebp+s02q/m1FjfP/4ujjM/gHl7
	 2C07g75KbbDX3xBKRq4BlXYhuHGisUHBR4huXEEv7tqeP0xuvJNkDrgJxijuf1JBMhAIk
	 t9J2MfnkJV4LZZ5tlEj/Jet2ITXD313w2grd+mrrghmfJYZRZ0Rfck71XjFLu2fGbTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hio3QIiUynbv2IalAd4bLGXwC7Th9s2xBcW03L1Iagg=;
	b=Q70xY216gijotoJwcA4pAjcNLou3DX+20MRmENk+FCEOSSVMxJwSBQkz2r4NFXmzQzI6
	 64N54CepKTjF61IlWnnBCoZmwUY4UKLqKYutB7GrETHliysLDcyVW2A1xVhuPdiIUfXWn
	 Rft76APtw+FxGH2MgZ2SN4Cg3Iq4vzzcyMrT4RldiDBM89avTZyMPm0cvLhuJtF9BYUcO
	 jOm2t7LS07oww2FYHATAkudy6YIj0sBkfqHP53PLUJdk5GOV/n5XKRA0tTyR6LeeZuRvQ
	 XkBBr8wqa/bU7yaz1xvHIts5rmUzFULPpSwxTUXl24FwTRj8coaBX/KQVgj8j4bbxBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVR95qd0;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138F4606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVR95qd0
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2844643f8f.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523703; x=1799128503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hio3QIiUynbv2IalAd4bLGXwC7Th9s2xBcW03L1Iagg=;
        b=oVR95qd0Hi86aVnRklMmktP90FK/o+QmrqjKGTwFNEHfA/T9mDVpIdTY3yEySeB7AC
         sAVoyh+IYVnB/6GHMLU2q+9GexPwwfKMq6hB+50aE497dq3LopLAFZlBHVGSLdjECoEg
         jzhh/4jNnwRTv5mMD8ZGQzqCL5vVgvMHf7+VCgTCT/WKhOiz/8eW/CWZnWBigminf2Bd
         3JW3BvmKMnm2LE3Cjl6fb/jhzaRIIvLn9E2DUko3noPdxQ9iGGC711TOPmy9f6wQTu0g
         +0VM0MHM/2UNYOBeJvRubyrslY/Hqsb+ambKIxIhEeTzcR/itKtOO9Gk9tMTgIEx1vDY
         ycDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523703; x=1799128503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hio3QIiUynbv2IalAd4bLGXwC7Th9s2xBcW03L1Iagg=;
        b=GZVew3xStrHuDJpF8gfpn65R0UWNj+b8qbYuUV5PESMFK7/ZMmm73euApQsn2AV1WO
         614N+qSVyLwqRqxdw48WXJvfopuPOG+S5++3fjAVnMLyM+1XYHhI8skMrOr2je3s5EZl
         LfyehGhnGk6TnPw2NgmpbAyGqbDJYCFvMdtGOlw6jHIx2Ok8uxZI76xsVocgwym5l2b1
         T6lANP+GuwhOm93KsFUVkYXCOi3q/MuVLVVRLzCcYV3Tkdyp2NyELSicIf5AIZYc9Zq8
         1yY/7SS1GDIDe5F9i1N68V+4LC25sxMm91cd8l6Hfhp/pf3h0Cr4NJujBF6IR09nBGkI
         B7zQ==
X-Forwarded-Encrypted: i=1; AL+hErHXxSDedMrGN6I2ZKBnDSVmgv8Y7EnNtA/PEGaTmmXssefT4z/60cvr1Gy/LqdDRVc5BXG8Thx0pRM0+TwW6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE6Wya38K28StNELSNMPVgAAxiOjK+82XYImpXA31MXNwlDbGCf
	tMu1nf6Hub+kxk0Bf3hGP72SXuoXazJDIldxtHZ3infSF6lHPTKmm38w
X-Gm-Gg: AZFdTZesuxje2fl8uaKzmfaxzmC9vtKN5tmfAx46Y0li+TUjl1enpzB7p2f4IGlsAyR
	uVVUPQjBxc8eEXrIzOqAjtF3mu5rZpFvAvj+ezLwZoFKYKNO0IZa+G3959o8Hge1O6mGQITpPjj
	VTv5h6lr22/mBYOX2LDNibGF1ExLTYk7IGZk3t1j3qkoml1+7PmSJO9p37EvzbaOKkdX/rHS+bx
	VEgfNxMG73S12QXQayQ/DeK7FsTLaLQBCrN8ysAvQgsTaNAFf6bhQ1kRuBHsf7ME8bUio8xdXx4
	NVbmqLricUHvp9HPCxUrNWFEP/5amBaTi9zg7oMAgAvb2zpqLr9EGfFN6KNAIzWgMC8IwIqIze2
	qDgsRfypUO0vAQbxsQJ3VpvR1hcmdW+OmyXXIKvtw6Wolc3WGSTiclB7YFJsS2u+jNDkq4D5blE
	5q8LfKxc+TL18Kp188/vlBIrFrkhzPRmX6pfpWGizR38NzOIuG1fts0RRjnjSOY9xGQnlW6elot
	IEzQZ1AWTmwfC8TD3RRjsPdDv2igbEA9y5aedmdLXhmAuXgoxzqI8PNG1ox526aUjykfQT1DLcK
	iP64jpyeNbNh6sQudpbSFlAOPan7/FmdT5n1HdxHtmhpdyPH2bayxk0I
X-Received: by 2002:a05:6000:25c3:b0:4f1:6db0:fc29 with SMTP id ffacd0b85a97d-4f16db0fdebmr5215502f8f.26.1798523703483;
        Mon, 28 Dec 2026 21:55:03 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm42191172f8f.51.2026.12.28.21.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:55:02 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v6 8/9] wifi: rtl8xxxu: use the vendor TBTT hold time on the 8188e
Date: Tue, 29 Dec 2026 06:54:51 +0100
Message-ID: <20261229055453.3496407-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <c5240acc91f842fe98b6fde43e1ab6b9@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com> <20261215125548.2635981-9-mehmet.fide@gmail.com> <c5240acc91f842fe98b6fde43e1ab6b9@realtek.com>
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

Hi Ping-Ke,

> rtl8xxxu_write8_set(priv, REG_TBTT_PROHIBIT + 2, BIT(0));
[...]
> rtl8xxxu_write8_clr(priv, REG_TBTT_PROHIBIT + 2, 0x0F); // 0x0F = ~0xF0

Will do in v7, the second one with rtl8xxxu_write8_clear().

Mehmet
