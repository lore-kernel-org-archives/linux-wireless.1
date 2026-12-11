Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980863;
	b=zL/q+nYjpWmFlflH/dMzlB7/dax2LyllktJl9RjGprLlpj8OqQCe9vbTuAm0WmhHwBF1
	 KRdWtOA1TQ+ZZLl9oWM3gqnn1j+kne7VQ3nNKCmaGY0wsj2R4K9FISXszBSZs2IdRP0WL
	 IkBT5idC7XGtwjPNwGZyxaNL1ozM6bhIHKutoWLqQLNhb/mE2DWOvVrbpN73gAFxTEXsT
	 LtJSOINj6LY2ZepTiMbKSzRn4Zs9Xwhs8ncCI3B1p9oX3vF3EhnmcUO2HNJQG9jXeS1y1
	 yu07zspd1JHPSFVdhAB4XUtQMRJ+96nkBZciJ9kQO3oH4qOCCvXJnT6DNJxUBZhafsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4oDu785aMQ/W+FpEnQs4SEamqkUUnGSrcQn6MpIqZZ0=;
	b=OooV2unU6J4eJJ5DcyBhFPufmyRBWwhRkOyzlW+7ZaCKGYUN8Mr6X1Ei4RvPV/HodvM1
	 l5m63ag4aCif+m/N2qLZSsXkXN+SAHz08xio/8fEHsR4PEY60pCU6ZxP+z9YpJsWuwIcr
	 77pwY2depmbwrG2t1cPhNmnft0aetZOELcIhT+cuqJii3hVh/Fi8ivqZhN7zv8D7j5Lzr
	 o3uJnSjcPH213ba6ji9MMHKXFhFpklt+/d8AfpV7YLNILJaiyCCfLmSGXrxkou2ktQo5k
	 cves7l7HLg8wnGIS/4jkAjW+Gu1vbevzTfeURyi1Ro/6rSRdy90pGh7ZFm/40WSxVmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcjUAUy1;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE03606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 09:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcjUAUy1
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso100042f8f.3
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:21:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980862; x=1797585662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oDu785aMQ/W+FpEnQs4SEamqkUUnGSrcQn6MpIqZZ0=;
        b=JcjUAUy12Ag1KLmwvF247/Qs5LZYuYxHNHLSLtTsBTPSb/sEoINhw4zmEKZkZouinB
         Q7F1d+MRSDY/6/Gya7Fwy4PoGZwBpZ82zSfB0Jyi9C6HYN+6MzkbuFl5K7BKPA2YZt/N
         m0nqRXihG1ymTcxRUXk/SKmt8HI7wZrtltO3sdxpLSWbry7USFpNFkgMeJfk0brTOK/E
         GtRlz/bmZKTYUAhj2UYS37q2EIncXWOB0lci/i/Po6xwQhkH2UvullpDW93me1om0l6f
         etKE5CcStvXvXBNhxXcZf7zX9YzRr3Yqax0QC1T/ep7k0kXSYdma48ty8mANPQG4wyTm
         1rfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980862; x=1797585662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oDu785aMQ/W+FpEnQs4SEamqkUUnGSrcQn6MpIqZZ0=;
        b=idUysD1CaSZnh+BknL9CQeJCeC58flHo9hDGFARRrXH3oAUTWHiZ5A6ehXjL74xxzu
         BSebAczvIh7CZUqPUg2jI1N1LLyfOmfop/hj2GlSXgYo4R+2zglbikub812iNZZ7gdNT
         SUCrfNeqo3Va9LiAIBYZBlzg8Sk3u5qZp4Xa8YqoAls/y89X84JfIVbp+RC4jf/2u2+V
         lLNXsfhvZbxGm5rSlHugwMuupkKxNNKjTS63BDXN+kdNJNYmj4ocSt2QbNgx53Ct5efx
         mPjSCBGduiK+OxpzRUWAVCksSgp5H6SEGBQPHCtRJh+PmARDlVZfOw/a/je7riQiW9na
         ODrg==
X-Forwarded-Encrypted: i=1; AL+hErFqFFAo/r6p3lCPDspVhxcGqOz1Tn2yE3t8lKlX7rZhzMNxOCRqQ8M5L5LkPTvLFzlO8JPQ0h2rZvE7yFN8dQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1MBzCi/yqFLfxOPQAKXIkrrxaJ3WEp2kQbGS7K2TvufaeXepf
	z+VoAxmEsq+C+rosd6+BoSkwTdusip87gSP0OZIbQ/7Qe68t8hAUpOeGxxQ0FPD3
X-Gm-Gg: AZFdTZcc7OsFnl0SY/1A1GuSKBxxq25LWz7UD+5uWwofnIcs9XNQDQck9ifiroTMYPZ
	mq++HH+qe2Nx9gniY3M17AV9s6qTTWLtvZGdk77kFp7Wk7TUpoXpA2zInbMXOvU9NxsbV1lSwbK
	bnzRJxanykDu632CDUJqmQatPCW3PC630SAEsELkK4c7KHLvhiEwpHJmnYcmhXA8Tx6ZNhqYbNH
	nm4tnPqd6CSwUH/W7IGAhFwaFNwy604r6s87NVKVZLyyTAzp5umlDSVoOkAW0VzKg2AedgXU+Pq
	hS+3xDxJkf+odrrD7I28CyF2W/9F9PwuuyQcTjfl94DQjiPJdGU/rl6BL8UFjgry4gIFuw8vuUT
	0uiqnomeirpZ6pLsw93H6qI24KHWl1h76k1kjSFOD554HTdGz4If5QEhsNPiUX3OftWSjbjXcv5
	S4/8kGw9eMHTpqi5Hzr3lc4E29EgEPVxjtv4E6hJvk5P88Y6QYmVQpKegPbCAL2XNVhT0bzONT6
	kxmAxSRTULAudT4zJ6SikLrRO5DVLFjee6Eb+Q8AQgvlsUzAGjnlFP5OreZn/H6ePFltzB+QNTq
	Yg4UyvqQrzxPBgedLl7wQiYVDcH3QGK3Hz7jpN53QrCq/ihLYr+4QUYVNSEa8tlTZNAO4pPL7vE
	7gcqqwS9Q/HkviRsEVu+8sR89lFXDfnBMDYqFo99+/2Q6QK1HTVgpVw85FOTnb2F2SjJT+ODiHe
	mAgUDokQ9N4bk=
X-Received: by 2002:a05:6000:24c8:b0:4e0:37ef:334a with SMTP id ffacd0b85a97d-4e3e30bff91mr1261723f8f.3.1796980861647;
        Fri, 11 Dec 2026 01:21:01 -0800 (PST)
Received: from esteban.lan ([2001:861:8c93:c8c0:2cc8:b7b3:c821:c746])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm3996756f8f.59.2026.12.11.01.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:21:01 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Sebastian LUCAS <gomme600@gmail.com>
Cc: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>,
	David Lin <yu-hao.lin@nxp.com>,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 4/7] wifi: mwifiex: fix races between device removal and the iface work
Date: Fri, 11 Dec 2026 18:20:59 +0900
Message-ID: <20261211092059.525618-1-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-mwifiex-host-mlme-fixes-v1-4-ed6d16639549@gmail.com>
References: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com> <20261208-mwifiex-host-mlme-fixes-v1-4-ed6d16639549@gmail.com>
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

Hi Sebastian,

Thank you for the series. Your patch 4 overlaps with a series I sent to
wireless on 24 Nov, which has had no review yet:
https://lore.kernel.org/linux-wireless/20261124005935.290010-1-antoine.pichot@gmail.com/

Mine covers PCIe only: I did not port it to SDIO, as I have no SDIO
hardware to test it. I would be happy to work together on the SDIO
version.

Kind regards,
Antoine
