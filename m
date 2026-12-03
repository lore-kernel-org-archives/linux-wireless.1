Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316039;
	b=t2mIIAcri4nU2cmAK4zXNPkGJ2EkOCu3PokG0RcBGhE+DHu9Ap0XmDv1QSd8qLuO0Csc
	 hyYHtXDwFDW/QpfsspWsMIbXZNs7cX1T1S43F2NoEzZStRwhcMQibBG/M7kkQ4/kP3SiU
	 H5fJCpDT6EknQgpvkPG2cCNzog91qrOAI8CPBcuyCQR0KTkb/oLr7LVvENuRPkcbTm88u
	 Hzc1/LfaDh6WwmTqE4HxhQEzzeawf6HoNVP0D3mQGkvCj0fW1OyWOE6Ewz+XuYBs+eX3b
	 iksgiV1Okn/Md0I2sd6pk855bvOvt0BpCyHm9HlowqSNwwVl4UWFDDFav9xpsU6SOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s0KxolOL1x+4orDJkLc2YVOdMTF5IcW0pOky6giTkiQ=;
	b=qHYjJl56xY+yXio/I3ayH2MJ96ezPk1LUzqNVPU78raZ8uHZa2fgW3UcTnC1TIC0tul+
	 pENuag+gD7ljK+xeQgLcHoVQjFHDK/u/Fje4vPo38loP+iZwIlcsQ/CH/buinfId5PQWg
	 eBG+prOCeHeyhRIpmCyuiUb4sHsXxFLDFuZ2G+LiFTDNatXCaPBGK18F88LVCj2M6Qpmf
	 ukSrdTpJu3AVujfQnOG4aHBGW5bNTmFQx7l35qpzmp8mbpS5zhpuqU5/v9PntPQSoYHLf
	 SD416RLocAwu+uR8hgPNrmtWYdcpKG10rHz5yPgos693SldFK3uDBJ0FFeriyHRF+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODdns4N5;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDF7606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 16:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODdns4N5
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f05bc71e01so600005ad.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 08:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316038; x=1796920838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0KxolOL1x+4orDJkLc2YVOdMTF5IcW0pOky6giTkiQ=;
        b=ODdns4N5MdgqltAskElDK1zNue3ErzyFs0K6Xf5bpMC61Yj1g4quaT7aNhvR+H3FSR
         57PfU9PHJ2g9hJ193IKwaFC0B1XAHEFatjAtoCPEfisjBsOATGvOHXXyojOZMHhgWqCD
         2LzuvaUoDJN8ycKiMqlQ6X+lTPRnFZ0uSKoAMAvRgNne5juvt5Slh3IiiSR+ORGB8vJP
         VkwMgrk+G4E1w9m2R8X5/vdWdTmR5vMiOJNT+OE+A9Rifl1tn7shdmHOyk6bS39CuIZd
         cj9CSH5+mqvYMG4eeRguw2h5CUATTBuaz94pov4RqwvWH0cFyVnaPXS07LRMG48xpGcH
         v94g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316038; x=1796920838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0KxolOL1x+4orDJkLc2YVOdMTF5IcW0pOky6giTkiQ=;
        b=vTjYv0aePODP8caYX7AM+Wfg0RMQ15oDxFgmH2OYa51e5WLuqi5QiSPpnjf1uaBAFn
         +J/b8vauIC/A7YZ0oYqvwftbYDGINJgvcvdSiu0dYqkf5T3hS4D5c0kCE/kNa29fOC2T
         OB7KJkWXCKWo9Z6VwuoSCxHvGsklX6fIF0s+YsqS0V8mXY+i0l8x8Rg9HTUQBkzWn+/5
         AG9KnHP7JJPWxg/I/7A57xbsmzQ0qBSO3ZsBtck7+ImGgQy/aGAXlBfUpxEQfwo5Hwj7
         GnXNfJEzblTHQuKGxMM3LRvi+QqRJpuUSpYLUZvMv8h6aG4xzwzUeVW0z82nMpEMOWZv
         W6UA==
X-Forwarded-Encrypted: i=1; AL+hErGC+8d7O6i/XSzlsuya9RnAzdALUyCAZtk+cmL7QVX5yqXPBDPpNKdKkGeSRRFpVDV2/RvIhdd82p8UClR1zA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/cAE+HnyeTqjHVMZSSliovOl/tZWht+dv6UygZmut1SWV53ddG
	ocp8eKhpxJYDZhmhrZr7BgMKrXDmINRr/PzU3Cc+bkieaOLZFsCkEDn2
X-Gm-Gg: AZFdTZdk0Ra2PQSi/XAmoN4fPDJR3IzLYsu0mx//P+om+S6Y924Y6rFBo9p69hya9N/
	Fv4hUK8qqNs13F1fAvXOmnwt/F67d7W5x4uuletUXRvwaVEUSz+E4i67AJE5WYvbDqGgtFQUjqQ
	dLmpln2qcJgG1+WJHsqYjnCY3NFqXYctxvX89wEcJFdqt+RMQ0MKHLM2+BoP512eRCbw9uaziTa
	Wu9xw3pJ8sgABHwhF5KJHLDVuxbnHGy47UTGYL9IGLYQ0S7L7OonloHZ7juNZ6LubBv+VQ24IPT
	iyWgbXQEvb1rB/U0IU4H+pFv+w7JTmzNpKVy5fPlhG5FP7MR5wmMe2BCacBWDrd4UKpq7RNW1Y2
	pPbB4z+XBw86tfAhCafHr43IGLX/Qi219k6wwWK4O58boSAaTUbfSnWL00pQdvOl0StsA/0+N2I
	ZkuetyPb7GFsS6Iap5DYbfK402Kv7WOK4rY+uwUI0alTuHp/F0fhcB4f8HnHkPFekya3G4kSVJv
	TibKeVeyun4sY4MTaWCLlp6AqWzdZ2ByKGBUy4DMgsLC27h/LDqFktepT5KtV9go/XCQdFUAsMr
	jBLpgnrP2OGzy2Jp+rmAeVtu/tObMzDi0NJ28QGjKO1Hj1y+1KI=
X-Received: by 2002:a17:902:d507:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f1a82eeafamr14229175ad.8.1796316037840;
        Thu, 03 Dec 2026 08:40:37 -0800 (PST)
Received: from G7XWH7K1F3 ([139.177.225.224])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm229475305ad.1.2026.12.03.08.40.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:40:37 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Brian Norris <briannorris@chromium.org>,
	Jeff Chen <chunfan.chen@gmail.com>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] wifi: mwifiex: validate event lengths before copying bodies
Date: Fri,  4 Dec 2026 00:40:14 +0800
Message-ID: <20261203164014.62652-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203031152.46546-1-pengpeng@iscas.ac.cn>
References: <20260731141600.2-mwifiex-v4-pengpeng@iscas.ac.cn> <20261121142254.99326-1-enderaoelyther@gmail.com> <20261203031152.46546-1-pengpeng@iscas.ac.cn>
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

Hi Pengpeng,

On Thu, Dec 03, 2026 at 03:11:52AM +0000, Pengpeng Hou wrote:
> Separate RXBA_SYNC fixes for mwifiex and nxpwifi make sense to me.
> Both mwifiex event handlers pass event_body with a length derived from
> event_skb, so changing the SDIO copy alone won't fix that mismatch.
>
> I won't resend v4 or duplicate your parser fixes. A transport-side v5
> would still need to preserve large events parsed from the skb and handle
> a rejected PCIe event without losing its receive buffer.

Sounds good, thanks for confirming.

I will prepare and send the standalone EVENT_RXBA_SYNC parser fixes for
mwifiex and nxpwifi separately so they can go in independently of your
transport validation work. Feel free to Cc me when you post v5 for the
SDIO clamping and PCIe receive buffer handling.

Thanks,
Zhao
