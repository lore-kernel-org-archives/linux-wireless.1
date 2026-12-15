Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374428;
	b=5HXcg3zkTaxFpizTHHW5YXBIqD9K1UyWGZdInI8ZtSRLXK/WzX+l7R3H08lFdBp3RLBs
	 Mbj/cBE7OgfObe51tb74xQjFdav+AHtqh7/ZGdSZB6rgAnLYxaD0QCPVjbWMhCtMv25Ez
	 KXqB7FKNXGb6zrVHa0VrNrFVIkDwps8fZChvlf93wW5MaCr5gsR18+BFUUG7QqWJyZpeD
	 bLiNUh7gXxzVf5eCanVzFlqViET7l8JlNUSoMm9bQK5X7qEV26ddyaAgVBeuo0FUzRr3j
	 pYh8Tv1/pSUjvTA9ymNJOj5RvaIsDJTj2u7YwObRxwmJxwCXKAKPYMYoOj1PrcNcsVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+vN4OcMH/4xNZ/AgJNM7MtcSYsDnl/hBD5cIUKl9bPE=;
	b=PaLto2RNjsWJMvYOwMRfcThe7jIt5tsdMXXO/ph+lwRJGiNe6OP2TTjSYjuIGTWhIfck
	 D7kIhG1SQtA4bZaIQC+I2RG/niytST6wxOoGAKF8HwRosSvz4In66jNeALTvnqjndQusI
	 jXwSWOlhY7qOI5dKKF5tLRQsse0PmFjpD4rXYpgBgov8KnRfDy4tMvENSdwOX7UjkfuKJ
	 uxLuRa5FoA/5sauzQL88ZJ2iArt/fBH/XpEr1ieF0R0wzBAyCdUxkSK3/u3oDE4paGtKf
	 mgVUgvBRnBoVxNIpv5mA3usLGjDHVtTY7cueOQ1PJkDH5SlCPJ8FzcApC/V6fwmxy1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSCb3BSX;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B316F606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B316F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSCb3BSX
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so823284f8f.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374426; x=1797979226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+vN4OcMH/4xNZ/AgJNM7MtcSYsDnl/hBD5cIUKl9bPE=;
        b=jSCb3BSXj/ne0AnT6G/ZYgnFswjLDHKDELncsrcu70L/bUQBRyPk69xr63J8DgN/Gp
         JMyl4HT7hQW3aRac3ELXdTYcOgm820NNyCPA61xOASXOLrtIjvZVsqhtD0d4ZJbOv4Wp
         lku/7kSCV8jKwYKDrDkN6uKor7tIibF+Xvm/7K+rtCgqyTX8aNp7V/fCtCEHvwwlwps9
         Ztoje22lF1tHTeAIZAMmh3FhneACV/hEuXq/fKzZO2IvhKVUuW+7Y6x8V/X9TUPXkzuJ
         G4tOwu+fv3S0h9tNp8uHpixouTmQx8AFq1wZccxG5MqfnP2v3zYuJpcF40WxvAdymnNB
         Pbdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374426; x=1797979226;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+vN4OcMH/4xNZ/AgJNM7MtcSYsDnl/hBD5cIUKl9bPE=;
        b=pqjJ/cjvlvlqf9/uHXuG+RpgrskZNFkoF2k2mUomJMCMb1Uh528Qnc4gCsv3o7awd8
         cCFbNVPnk44lt8t/E6KzBFGCUhoBBplxE5r1pe3svVL6hnB5Hi5w+mzAUKLXOVUrzHk+
         UXW30s2q36E6Dx3Y2M6CNnjd7l9qU1aenDuJhMTVeKF+ro9WSO3uvw0OCw9WxoZamLsr
         9rTwt9Jdw/B9JvPe9WrLU3NYATX2V/3dMlNIFzh4sYAAMeAClvNAE5y23lYVGGPpKdwm
         mZoEOPYnXFVS+X3zFwkG0zJAZkpKtpy2lo2pNYxkdSyRF9s/jnpqaPs4Rj34jnsQqvBZ
         b27Q==
X-Gm-Message-State: AB4q+uE3OIBdYd+1peKT55KztefNxaH85BBXmjt11b08H6xKr6jmpYcN
	6Zm9xsaxLElPXXHn40zOQkG/o3uWaTX3TO7u1JuC9lR2J+LZyxz6a/Iw
X-Gm-Gg: AZFdTZdLmPwMPrViMeqjouVPG7u4dooQKsWUKYw0RRYQaORAY08atwuwx2pb8MxQuNt
	kM/ClH6uO9Ly8I1Yqly4yrFT3lMZeTRIkdsMJJgnKXenYTDAn05LgojsbtMSAafQmQvbyxc4nNZ
	FcUgsKzyluJfN7RaVwDC17MupLGSqD2wCE+JTNiT6qjvotF+9ahxdfZRFilyG9y8MEc90z5h5rH
	Ak/t1UpSJ0Y9zHeB8yh1gwenzqimEa7tU8w5LOwcz589J+wvllbYBDp9G0d9ykhK1qvGDc+W4BM
	1ioy0pwFrhrWhOlLHWW5n1OyrhhgV6LRzCt7QESjFkbYaXd2UFN6ffjyzoPDll3UTFOF3/JzJSb
	5qYF3M3qsQFkhTnHbRGtFYn7eMx0R/RxigY3XDJ5aXaYCXUJIxjF3ejf4nw6U5EF1VHI6BiSyj6
	jRwzObY1+qE+Vm82hjaar8wgKtZunxXzz5F2/JibadecxSEfWzS6w/gpRUA6nflq99/wVG3GwCg
	EAMa4gimrvbaizt15jxS7tKSZUluoR4wdk5Ie7e/yGe+ck6DiGrmRILuqsFCoyk/+IwDUg4bsdy
	CbR2+BvDcHknbJ+h5jO8UXyp4Q==
X-Received: by 2002:a05:6000:40c8:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4ea5cfa0fd1mr1399107f8f.57.1797374426231;
        Tue, 15 Dec 2026 14:40:26 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm1545027f8f.29.2026.12.15.14.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:25 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 19/25] wifi: brcmax: add RX calibrations and noise measurement
Date: Tue, 15 Dec 2026 23:40:23 +0100
Message-ID: <20261215224023.182441-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266747@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-20-wafgo01@gmail.com> <sashiko-outbox-266747@kernel.org>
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

Thanks, fixed in v2:

- brcmax_c2c_dac() always runs TX2RX and restores the AFE override on
  the error path, brcmax_c2c_setup() clears it on error too.
- noise: INT_MIN is the "no result" marker inside, so -101 dBm is a
  normal reading now.
- brcmax_rxiqcal() is dropped from v2 (it had no caller outside debug
  code), so the two iqcal points are gone. The tone code that is left
  is in tone.c.
- brcmax_dccal() stops after an rx_part() error, before the pulses.
- brcmax_dcoe_done() masks DCOE_ST(c, 2) with 0xf.
- The RFSeq and tone polls use read_poll_timeout(), they run under a
  mutex.
- div_u64() on the 64 bit sum in brcmax_rx_iq_est().
- D11_MACCOMMAND is written with read-modify-write.

Not changed:

- RADIO_TIA_DC2 bit 12 on slice 0: the vendor driver clears it after
  the DCOE cal on both slices too (it sets it only on 5 GHz). The end
  value 0xc00 is the same as stock on both slices.
- noise and rssi files (late completion after a timeout, bx->lock held
  up to 1 s): debugfs only, it happens only when somebody reads them.
- Plain read of bx->intmask: only the GP0 path and irq_off change it,
  aligned u32.

Wadim
