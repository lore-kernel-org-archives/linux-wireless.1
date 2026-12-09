Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836740;
	b=D9zPrgdWysq3KjF7EAAiLmton2fNuCWzI8HfDwTuE846/lk9+G2s7zTZTzYN2rGz7TP1
	 Z4mQFFybA4Q+Fb3bOzyB2OINNXfojVDADpuRQYYHgwXp7CcWVD9MFyEVvwZDIPRnHoiMk
	 +zXyBBwHNk/LVIQ00gqyqY7Qkd+TbzWLHAAogOvFnjhd4JzKK1Ve4q90JtOzmiqQDp4t9
	 OIIhg5EKVbkaVxwo20CJuND13DGLo9mTWb2mGLMGji+dQOjygDsTP2HqE/v0PUOh+o0U0
	 4oO0Jrh/O+A7OK3PId5tLQgyPnDCA9g1gVLDcUHYYXDycsExszoEnG1m3J4+F+792Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=97Q8Zl+Y32ZHu2geqNvDzoY8Ixiaq0J/dCnlsBiaaCQ=;
	b=zXEEtZ/wsRi1KSprekCGwB8SufTlj+0BjkKoVq2QEoYrxHkjxj3swur1hVcQZQr/soGB
	 OEMT5eUxYixuDUgi4/FEmwSonB8f0Vbta8+yi0FbR/I42N1jb1nqJIBdqzWlYEKi8DyjS
	 tn+gr3+mW35Gg3JHW0A66Q9YQVf8VRnOHP/QIziq3Uaur/KFchpTMwktwiZgaR5LbTDS0
	 yWWdmv4+BCVxStS0Q+20EMfuiCOJsXtX0y3JJ4Iuq+pQA34pOhTifpMIg8B7eHLIHNdqj
	 PSMKn9yviUB7aL8A32lG58yYnUmpsU1m38A3Xb+76TOD3AEWHOQbbd2HciOjSwsXByA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBkUJaKV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0894606A330
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 17:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0894606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBkUJaKV
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so497753241.0
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 09:18:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796836739; cv=none;
        d=google.com; s=arc-20260327;
        b=lRkco7tUyeJYlCKsxfRAW66QUqhl8X/dDa7VlyE82Y3GNJSO39fPq3gQrUGj1aCXUz
         dssXXK6kPt2sGDjwJrEL+lLQBIG9cppz69XUKZnCEC262GC4NcFr4Z/ubGDFN1tCFa8p
         rvktInUDb0ySlPdM21kjdbd6ug7UL0d51a+ttx4cmk00DAFyZRoeGE4mxCl6Niq8mzUX
         i8Oih/klydGUF+GMDFVzJLiyOqw6SJaZCR5yAeaKc+OTFRfOi96es74SgFtTpgZ4noL4
         hgJ72ja7249N7j8aD0Uu15dsHgwrhkfcShksHdmDHh2Vl0grP5xxkuWst9DQ+aHAg0wA
         LvCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=97Q8Zl+Y32ZHu2geqNvDzoY8Ixiaq0J/dCnlsBiaaCQ=;
        fh=GkxEHk9ltuYdOQW/HOkMqZ8cCHSfBrbsgEd9jJUQfbc=;
        b=RJE9H+MX+jhb4v8XxuWWsTzo7u1jZzwDZT6l35O8zbhivcvYlNw/kJ76pmLHCfe9NU
         vIPFxwWGjfiFLWoZKA37kCF1y2rf/mnFQAAkcqoySR6+LM5UpDJwC6LRBCx8/a57WyEn
         cK/CYa0+iPQoY2JAcq1qzmz4l//B7rovBOv0QbovBkyGtdQ0KQ/hwDlxIkF32yiW8cfU
         YYgPoGiHLm2LjsOWPCiqqIBCOVWJl6Z9Ofvcd1oQm5OvsCkUpcqlRUI4/V25WUarHLuI
         y/gbAIFprNRbQXz+eKjRLrS/qAo7pS1mAqEm2OYUTZ7YG24ruMu+9HIrXaEt0/WUps2v
         B9zQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836739; x=1797441539; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=97Q8Zl+Y32ZHu2geqNvDzoY8Ixiaq0J/dCnlsBiaaCQ=;
        b=bBkUJaKVsry/WfqbJWk4jSlMYZ+6Ko3OjEUggXS0CSFseCs7DDCRKIjv4Y5C5ntmBK
         lgENj+HhEkDLyUsWmQS8Kmh9UBz/vyfosewleHSR4RM22A33RbFoFkVTCLU8t2sso9xI
         8cRr/5MZ/lZ/n59Li25LyA1nzEvh6xate4ZWRUiNjSia+rt9Szl+jBXNfzfrl9TZd8nw
         ohqMbAIyN6GJnTap3QyX5fhqZOPACqEJ2CbEq+eiHaFh6va8FqHD9mXBuma5odBur+rg
         B9JaX/ThPXjb2UV78GgkeHCH4C9jMmcUha3aTZkGbXoSeXsDcwObXoooNJSBAlO6Mp3M
         ZhBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836739; x=1797441539;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=97Q8Zl+Y32ZHu2geqNvDzoY8Ixiaq0J/dCnlsBiaaCQ=;
        b=ZgbwpclGg+QpXsiKnWRDvWDVvgfMcrBPt3TP/FYonRzenzHRks7gRaW+p1eVx/DrFF
         GXVSkR8h86RR5Niek0gwW1AsrnfafXM8MQsO4FQc0FFORtUvp+28HbmY+Wm0RjlQ+40e
         7u8NXgL34SwrjZQdU8B5OfQgU59V2YGFtYo1VHTe38e1mPuU5DUVGUMfmqB8S3Kuw+3Q
         QLxCX454HSZdbyPyLh+ulz5tbyDZT5W73ZYBaKiu9E/IHyUKdnAc5P9PPGIHhuRvUbHC
         rfq3O11R2pafVaW/RdFcynDWuQYdRQkNjzVgeixr5Ase7ppF6uJ6baurJ8hWz4q76R9V
         5U3A==
X-Forwarded-Encrypted: i=1; AL+hErE2S5RAR3/5164dNeYO8GLdYIqZgHcdbA/s69Ht0a76aDC34vcmFLJWpZ7HKpnt6VVt3cZ3hyiXBjabilOhAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGcfICiGjMakF2YcQ8revB3BptTbsVRvHF7tpgmDEqcvO/5AWs
	NVBQYb3pc3rEDfzc7ZzU3VNuEAXYH7sv6hfSTAefxNHPskASJJUZkPUr5aJqXBI2xG6gMo37+Ab
	xBUfDb4inNV1ca7Q3KppMGZZqwiS/1pc=
X-Gm-Gg: AZFdTZdjUjkaeQSnVly/Xyjt6oD42sXW/Rs1K2ZaiaL7AqfhKz9yIXYnRe9Pq9zqJAB
	wGuYE6bm9tegnyHLdFuAA0dfcpCVgWqPscoLdKSiSX0KBHGSvHyNo4IfsGeujhh78Kl2LvuyjW4
	Z6Yr+Ydno1BLpAUA+l3v33BMJ/pjCa9pKLvYz19VThio1YVsF5RhqbsMJQ4UMXlbS1tRrkoVGDO
	Sybw++Gpwhn5+Qrg7cjezO7L1zxOAa6ONuX+MiAmJSzlLu1mPsxdl8PXHybduLWMg6iXjquMfGa
	Di4coIYR38eV4q2VcSNUCEmYlp8KhliMaJVjSnd8VO8jseFNn4HoRfTFea1IyVhxWAYCvTZNaWx
	Z/RExrc1+SJrDtAP3eQt6C2wb63lL3P7q6p9k5fZqXmEuAah+zhqXULpTZz4oQRrsrRnyRtgoXX
	+Q6tNGXfeXFLOccUzt+A==
X-Received: by 2002:a05:6102:1610:b0:7db:ea6:922f with SMTP id
 ada2fe7eead31-7db48f27aa9mr1523429137.20.1796836738643; Wed, 09 Dec 2026
 09:18:58 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Wed, 9 Dec 2026 11:18:46 -0600
X-Gm-Features: Aa3M54pWQsJuc4n8fLVZCQ9sdA4kwT95YY5knAad7s_mArbH4WUivO3C0_coZx4
Message-ID: <CAKobHXDVFkG6skadfJ-s8Ws-YpiO1c_GYQxapnQvJOoPReOQ9w@mail.gmail.com>
Subject: Re: [PATCH ath-next v3 00/13] wifi: ath11k: firmware crash recovery fixes
To: julius@bairaktaris.de
Cc: Jeff Johnson <jjohnson@kernel.org>, ath11k@lists.infradead.org, 
	linux-wireless@vger.kernel.org, fmaurer@disroot.org, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>, vasanthakumar.thiagarajan@oss.qualcomm.com, 
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Hi Julius,

this is the test I promised in my ath11k country patch [1]. I ran v3
on an access point with an IPQ8074 hw2.0 and two QCN9074 cards,
OpenWrt with backports 7.2 on Linux 6.18.64: the same firmware and
kernel as in Florian's Tested-by on 01/13.

What I applied: 12 of the 13 patches. 07/13 only changes Kconfig, and
backports writes its own; the Kconfig hunk of 08/13 is out for the
same reason (QCOM_RPROC_COMMON is built in here). Three hunks needed
their context adjusted, because the tree carries other pending ath11k
patches: 03/13 in ath11k_core_reconfigure_on_crash() and the ahb.h
hunks of 08/13 and 12/13. The added and removed lines are yours,
unchanged.

The trigger: usteerd and a management agent poll survey and station
data on this AP all the time. For the test a shell loop also ran
"iw dev <if> survey dump" and "station dump" on every interface, and
then I forced a firmware assert on the IPQ8074 through
simulate_fw_crash.

Without the series, the same day:
- with the shell loop: 2 asserts, 2 times a NULL pointer dereference
  about 80 ms after the restarted firmware printed its version, and
  a reboot;
- with only the daemons polling: 5 asserts, 3 of them fatal. Twice
  the restarted firmware crashed again by itself within a second
  ("Excep :0 Exception detected"), the host waited 5 s for WMI ready
  (-110), printed "failed to reconfigure driver on crash recovery",
  and 4 ms later the kernel faulted; one trace was
  ath11k_dp_rx_pdev_free() <- ath11k_dp_pdev_free() <-
  ath11k_core_restart(). That is what 02/13 to 05/13 describe.

With the series: 26 asserts on the IPQ8074 with the shell loop and
the daemons running, 26 recoveries. After each one the mac80211
queues were running, there was no warning in the log, and the
firmware did not crash a second time: remoteproc handled exactly the
26 crashes I forced. A scan from another radio of the AP heard every
BSS again after 25 of them. After one, six scan rounds in a row heard
six of the seven BSS, and my script did not record which one was
missing. The kernel log of that run is empty and the firmware's
beacon counters of the six IPQ8074 BSS were even afterwards, so I
cannot say it was more than the scanning radio missing one. 16 of the
26 had [1] on top with the country set to DE, and the radios came
back in DE.

One thing I noticed, not a problem of the series: in these runs
"pdev N successfully recovered" is usually missing from the log.
ath11k_warn() is rate limited, and the commands refused while the
firmware is down ("failed to send WMI_REQUEST_STATS cmd" and the
like) use up the burst just before it.

The port of the series to this tree, the test and this report were
made with Claude, an AI coding assistant, on my own hardware.

Tested-by: Christopher Griffin <christophergriffin05@gmail.com> #
IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)

[1] https://lore.kernel.org/linux-wireless/20261208-b4-ath11k-recovery-country-v1-1-3b7971706f24@gmail.com/
