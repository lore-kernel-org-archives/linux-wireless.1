Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492681;
	b=Qyc+WD7iBYpwQXgJ8d6RovF8oLHxWRzaNS9uTPA9GTIOZ2PWbwUvCYs3jVr+ztXoLmqJ
	 6JjuO3PWs+CkOOtNzWaaPIjk5yhSE8vemy8mvKq6jExmO+dRQSTv0LKkgzrSaF3hOzxft
	 ah6NzQNL7CrDqQwvMmsGI49SKpfXdvmYxBc1ZVCfp9BcEdXBs+ixKMc9A73WSP5ob4kee
	 lhHDG1pp8itis3z+kfFV5pPalZq+NzPP4T0R2A//oG2Bqn3xTQEX0YYamU+GjODEr/yJo
	 xfqMj8xLPYUpXWQ8eCeBpxihsWT18LgQYs2jZveeh+Sq6w7Txq9+yBSh+Cr7WA4OLjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eHHfm83kcuBS07kCog0SEjaG9bcqJnib0K+GH7mFrdA=;
	b=nhxFRklyPIUB/ZST88Y5FuDIZsU8JZTr16NlxD+YrzgMi217ZEaQ8DeLsWwsatXwOXBq
	 59uDpUHi1dbUp5GTcyMKDB3YRn3sjSH/MMKnMiEqf03TRYZf8/v/fSC+rWkyulhZ6A1by
	 VrVforVriZU2UHFVGSz6vq88yfEBS96/Q2zqP/5JnVJinxe/hB3OcANKixRFp2nEdi6H0
	 W+exF1QAYT/autRL03qiOlAs3Nl51fjpyg0ccJpexd8I/efxuKMtGobEs8v3lM60BVsRn
	 rBk6Gt89CiIk/aynzaxlpvDW4CtUuRE0HpJL7ZnTKzqh+aYiPipEPYpI45aG5VMz7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBcZNEra;
	arc=none smtp.remote-ip=74.125.225.135
Received: from mail-wm2-f7.google.com (mail-wm2-f7.google.com [74.125.225.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB6B606A687
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB6B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBcZNEra
Received: by mail-wm2-f7.google.com with SMTP id 5b1f17b1804b1-4bdb3e9cdfcso19082975e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492679; x=1799097479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHHfm83kcuBS07kCog0SEjaG9bcqJnib0K+GH7mFrdA=;
        b=mBcZNErakvZkYskaCYKZHbiJbfCdGLnCFL19hQmS0meyqcYR/hqHIui37NA9xsQ9R0
         dz/am0NZdgSp9A9bOTAo8hRjQUyNsOF9CifQAYNICw1qLunO2OluykeRpKt5ekDrmphq
         jnFJTP6LNzfdpYbiTq6B/s2I05M8fZ34l+C33afyns8S/TOhCk/7VvfYSqInGt8BaHrF
         qffcC9fm1KeJyyG/cty+6XjgIosOcecjMAuUui+yiFNy/kK7XZoFnk335VwcVsu7N3Uj
         HxhilClqyeE6HCw0wssIQDPZ6stLn+vm0LMLRjt8kN07JzwdipWVHEFt1gJ2Z/6wnzRH
         tg4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492679; x=1799097479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eHHfm83kcuBS07kCog0SEjaG9bcqJnib0K+GH7mFrdA=;
        b=1utaCzc4TxPzLBIuEHle4Fb4abaleEqDDQu6a6pibrk3XNdf36UQWXA05SX/n0e2UJ
         VXX6mG7O16+fUKFE0eyguHGHgs0aJy773XwAurC/UrJvDhK63xxURYnOwgmo7VcVkvwQ
         TCjWIqZKlpIu82JBZuZRokxtk22yR9QupQfmq/TBaVLM/yow2P7YEtGneg2DWJNa3k2E
         FvtTe1XbNAN0UvecsGDRNvqn3IVwS8KW3odYjPONjgAasQM+5So7EZ0E58/RrRRwg+bh
         Wa/6b7ueitWjHUFxVRgZYN6jJP6Ksu4khm+yBA8VEG32+qTojV68rBb57Lj8oaBLAuUD
         RyNg==
X-Forwarded-Encrypted: i=1; AL+hErEOQqdHPb4mIwd1+JiCLXQhG2rPJjhRBPeT5tL9xzTTDxmeKUfKWjX1UJtN3yU0IehpJPntN9IV4leCYgb6ug==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2BKYW7G7Rz1ksIb4Gi6+EAQuw43hX0HEM9RjOJtEW9nJU05yp
	yI0agSlpedJbqbMRDsd43eUAj1mDGPG3GT9IkftRkVlawTdPnZ2BbjORcTgN+J4rcwuz3Q==
X-Gm-Gg: AZFdTZfk7w4Hm663TCbK5KN/N+HGJTkJFO77m9it5z98XcRg/2B/uJEpLBfMwzq30AN
	NpgSkqmDHamM6R5lrPhvhvzMMrhbbjTSnIhy9WP7uSNjksECrhBcr5fQRfzcKhVqBIPEP0X2v/v
	cNLc4OGqywyzUlp2ej/2Vi0w51DmTHQ4FSOkqRh1R3P12ejSR942sVEHxhQU4yTw2NqCWnoPlSD
	F/9c4qOjhExpJAkG/53lhYGgz5UqrH1UDyF0hWtkm+nG+DFKYvP0cs5vKONTnJ4MNuO/ERDbmrx
	J3fmZyL016j/trYHx/F6d2oZu7FlJWGe2Y/+trlTkqaab+IRcWD2dBV0hG6UJCYtvw6z4BxTl33
	Vf+Xk4KERMicxGTf+V6Qrmj4M6UPb7giBkAg/SL1OjiPSLSAOddVTiCwEe5wnOFtKY20FuKRhKv
	c/bCNbhq9o4htVojboW9J/YdTqaJvg6fuANoki9m40x4RPCrs96v7MQC6RBIBBv9KkwOhr8XmG1
	JIuburHD28zyXoR32ULIMeu+WKskkzwlZP3ARHFlN2wHdWNJoZyCIlW/QRosh1sRoslFLB5YULp
	P36w9TlEbL5NSYYQesaLNBFgXs7Yil4jZa8gaEzptmQfvz7ATPSE+yxyl/rPIevpLSXk5921hB3
	DjOvLM5giJd7TWp0Jr2ficv6S+ss6EcUj
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id 5b1f17b1804b1-4bdcf8e4c44mr346823425e9.33.1798492678982;
        Mon, 28 Dec 2026 13:17:58 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm60222758f8f.58.2026.12.28.13.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:17:58 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: yanli.yang@bedmex.com,
	zhirunliu@aicsemi.com
Cc: johannes@sipsolutions.net,
	dijiaxu@aicsemi.com,
	chunqiuliu@aicsemi.com,
	zilinwang@aicsemi.com,
	cindywang@aicsemi.com,
	liheng.wei@bedmex.com,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v6 3/3] wifi: aic: Add the AIC8800D80 and D80N FullMAC driver
Date: Mon, 28 Dec 2026 23:17:56 +0200
Message-ID: <20261228211756.467514-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>
References: <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>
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

Hi,

I gave v6 a go on an Orange Pi 4 Pro (Allwinner A733, AIC8800D80 on SDIO),
built as a module for a 7.4 based kernel, with the firmware from
linux-firmware 20261124. It works nicely.

This is plain v6 with nothing changed. Loading, WPA2 on 5 GHz (VHT80),
reconnecting, scanning, two rounds of s2idle and unloading/reloading the
module were all fine, and nothing bad showed up in the log. After s2idle it
was connected again about 4 seconds later.

TCP over WiFi, to a laptop on the same AP, so both share the air:

  to the board:    37 - 111 Mbit/s
  from the board:  68 - 84 Mbit/s

Now and then a short transfer (about 1 in 25) hangs for some 3 seconds with
round trips of 250 ms to 1 s, then it's fine again. The laptop is on WiFi
too, so that may well be my side and not the driver.

The SDIO bus runs at 50 MHz here, so I can't say anything about SDR104. My AP
has neither HE nor WPA3, so those are untested too.

Two small things I noticed in aicwf_sdiov3_func_init() and
aicwf_sdio_resume(): "wakeup fail" is only printed and the probe carries on,
and resume attaches the netdevs before the chip is awake. Neither caused any
trouble here.

One bigger thing is Bluetooth. This driver and your btaic v5 both want SDIO
function 1 (c8a1:0082), so only one of them can bind and I can't have WiFi and
Bluetooth at the same time. How is that meant to work? For now I load the
Bluetooth firmware from the WiFi driver, before the WiFi firmware starts, and
use a small UART driver of my own. Both work together that way.

btaic v5 on its own didn't get going here either. It says the firmware is
ready, but the HCI reset on the UART always times out (-110). I did have to add
my board's compatible to it, so maybe my setup is missing something. Happy to
try things if you have an idea.

I also added monitor mode and frame injection on top of v6 and the firmware is
fine with both. If you want that in the driver, I can send it once this is
merged.

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
