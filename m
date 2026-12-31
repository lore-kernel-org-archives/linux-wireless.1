Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798714276;
	b=IhkK0rMtfBfVb2jw6lJbH0FaSBZ5SqyFDfBolu4w2RQWwBRyZB+bI4Bf8bK5KjOXkJKU
	 d0GXZGSqKdAmb1rSNlRlEtvBvR3oeMETpJfe1xkL/pyqU79pDKcFNGUq6vjc9QIllz8M9
	 VVPF81B5nEYdXqFlVCUUDf+UMIb8ZZA1SGEHytns1uMdE35GPMrdkgZ03pkhcWYVILvEP
	 g2C10og9B+gqV+47kTVCRXu1ChvmvwFmDexwxZvKulwLD6II2YiI1xUQS3voJPqK0kQdm
	 I8ygUmNoZpyDwdNzJIQJqFEBThiwtbhLqwiERqsD+1gm4usd7rdV917FnBtwAYB+48g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pLK36sf99+qZl5sJyXYlu0GHL3DnlRIjFXa45tVxFKo=;
	b=ppxmIjvIfOYuLpkfbbjT8ddLPYnOJG4lSgNwK4Ln79I/6nfQ9Cu4iEApA94KqanVKoGx
	 48c6VnxwbwyX8Jbrk3plMZQQTXjRAvb3ZxbkGI3UeYmAydDmbpGsCWcRu+8RoPSFXV82e
	 pFBbzjecl6AGALUgoCxQT6kZ0Glbq40g5EWEJe1/8dmvPk+sbXl9jMf71YgqAnZ/7B2G5
	 5qvwZUpWSPIjVgjGQ6+HkmKJIky0UT/SZKjRS0lp11NFvyW2U8kEoX9WW2dprZ2vobzG/
	 N8RZrfhBA5ARCvtiftb6M+v/0Pda70jWDrI6bL5yyaQzP4hwU4ALIQb5ZriEJKbm4Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFnYlhSA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD658606A68A
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 10:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD658606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFnYlhSA
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so63597855e9.3
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 02:51:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798714274; cv=none;
        d=google.com; s=arc-20260327;
        b=iWWUSeaKab6scbU2J0gQyz9t3WFeyAi4jH84pr3p759zyvh0Ltb4dRr8dZ2NnDomhx
         2DHoqbGp1kAs1gX/62b+roLGWeRocFs2GOlEZuX5owlRoXaI5IovJvfR8cElx0cPZ/xj
         QxzMLLH3SMbhSjjopxFJbXkzJiqe28l6Ub6r4ahE13IXOtKBu6O4W2nBN2szra2T/TKv
         iaVzF6mux3+Af+1tGLoop6QgaF6h7My0v8WA2id8A2ny8JfD/mZVkOKiq3vHHblLQKZI
         wiRcT9cvKEKrOoBBTc3KIXjTa1FwyMemaCppbDdCxfhIwb+Xf8wZxajnjV0FDpGoQqp8
         ALHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pLK36sf99+qZl5sJyXYlu0GHL3DnlRIjFXa45tVxFKo=;
        fh=QyFa8gcE1ab+rvQrHhPT53DOoY4Z3EyTO2nFXGeK6oU=;
        b=rOVF3V2HhTgN8Q3efYLpPSuyFzarowFkPgXnfqcZ2Ew3CpQN05ty5ryF1PRBHRMWnW
         OECcdP/Opd9FkYcN/hXyw2bDBc7n0wYTBbx2tmUhf7m1waydEj0fu9qIs0eqURZhA8/u
         DUw7q9CpD49skBhcALKk0waiYPPSeVue13IbMZ4ZMuVhjafYpc1p4CK9q+X2HMBBMqj7
         s0zWU7dpZnpHRySmGsBqtaQQVd8iQ19ED/DXEymU/qWzpMLPWAne+ENZ9toQ592BFRXn
         oUTG2kOh/2WYdAlfXU3CvaskC7OIm1bSeENrZL5cJtD0qAlwW/Xb3M+/8ajH81V+j9el
         fdhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714274; x=1799319074; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLK36sf99+qZl5sJyXYlu0GHL3DnlRIjFXa45tVxFKo=;
        b=HFnYlhSABWpCp4x2GHyilbGckIcd1LQfDp0UzRiI9qDLI3iDm/rNDY6kvlwnAN5xOL
         +iETWjZ8v5f4EwZ0e30TAsIwKgiC2iifRHyiQ/MMmawFpGUYenPMW1gBNnWde0Uyw0Hw
         RIfkd+78h+i3SQhcdgv7g3o7ep71L2wRaJkbax3EimZ5cLjPXMcVWEVFs6v95mngV4iP
         mptnmWGA8FeZwVvG5vFPnFnVDDu+PCsuId6rmPdZ8Kixb/DXnjRPLF/03Glw9G8PxfGL
         /PQZg18z8QeGgHeGtyE0dgjoSpr2G4RuC9us1s5T9XPcIMKn2FNFBUOo50CsPA6O4+QA
         eQmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714274; x=1799319074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pLK36sf99+qZl5sJyXYlu0GHL3DnlRIjFXa45tVxFKo=;
        b=o8UUBjnLDIkSBMvyCjYow9JxCJSPilw8iZAcANHbf7Ok3lpOxpjFOSo8iRk8MUpFtS
         FbCsmvrn27BxDRQVZyZQtGyLKXSkzUw1S6JBMpS23Ihumg1DizeBv+V6P7FGUMQkc7oY
         tBOowbXbYyDWTLW0EMkbU8nH1Kggx6F2fgvut0TkTCulSbxMJXhqp9yocUaY8A3aVQrf
         H7Befq3r94X6eP3P6IlI6xp8yklaswS+0zLT8l//ptmkok0xAy2jtHEo6TudjY+yUsVL
         Q8GOvzXRoPvDLr2umimv12MAC/G3zO750r3nZK7S5Api8PUmvvX6ne3lruGc9jlbSG12
         ZeQg==
X-Forwarded-Encrypted: i=1; AL+hErHc52i0l/bTu8vnbKpB8ohHgS0eLM/cpSScCApKScr3f522tKJWnMBAL0BmAYqth3AgpbDJlqd5Fg8wZYXcbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtIvsI0BKe6y0wEs/q3h6EtJ6uV2LGv6SHMn30a9FEWT+cQavY
	7yxfiVSmZdXMSq0kJH/4JViX6pduBNR6v8QIXlnvkXJ9EBXqHsdePTNtJHVT9Y9YTWUAiJ9IWYz
	NehMxkYvml25Swapt9F5HWkwoRz0xGXU=
X-Gm-Gg: AZFdTZdPjjHkVfcS8qMYKM2jMAKa9M9J2MNEC54/59RBqwijmicS/JW4ZxPYVl9lV9R
	FK/nhGX1t+g9/5Ywdx3jXPGBbUJ9JaXqxbM4XN3FrywwX1iPoBlDBgWOqPTszSHv3pCmVClH1Pz
	3wOCrbQam4Ln4AoFUPsLrUyuOabkiuqlRpcpRoQdmUWivQVQ/Z/j/V22UwHSyKUuR5WQ0lhVmcP
	azCruK0vWNzvDzJcakB6WHYYWAv6LSWQ8zDHAhdwwqAA1bZ443n/pS3c6ZANHRO/27HS5/+9lpN
	y0Tb1psUjiyCFnhx0ObndSX26UUnHSLtl4yHOGEZEVbX1omRLHpUNzxI7L1X3fAWdGrWgM7TmIZ
	nfGU3ZZXSxDVal04TUVqGxeYL3lpQZpYHZmcJJ7mBvIXUKBGFj+uAbuU2Li4gTmutuakE0g==
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id
 5b1f17b1804b1-4bdcf8bea62mr443865555e9.32.1798714274159; Thu, 31 Dec 2026
 02:51:14 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231080504.1061191-1-MeiChia.Chiu@mediatek.com> <CALSZ6VZEdF5yu6swRwCihDUeTWnVPbo-eiFkGDZtPJvfxEK9oA@mail.gmail.com>
In-Reply-To: <CALSZ6VZEdF5yu6swRwCihDUeTWnVPbo-eiFkGDZtPJvfxEK9oA@mail.gmail.com>
From: Christoph Krapp <achterin@gmail.com>
Date: Thu, 31 Dec 2026 11:51:02 +0100
X-Gm-Features: Aa3M54q0vvNssRgZRVliEjfqPVXvw6pUb-cPt1bCVAV-Q2rCdpuoIjvXbRcztGc
Message-ID: <CAEQ_PoyvkT7qxAFHje2sq7iwe0b3o5+q2Qyn=NGvZ5jroKkJvQ@mail.gmail.com>
Subject: Re: [PATCH mt76 0/3] wifi: mt76: fix the per-band LEDs of mt7996
To: Petr Wozniak <petr.wozniak@gmail.com>
Cc: MeiChia.Chiu@mediatek.com, nbd@nbd.name, lorenzo@kernel.org, 
	ryder.lee@mediatek.com, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	evelyn.tsai@mediatek.com, money.wang@mediatek.com, 
	linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi MeiChia, hi Petr,

> We are currently developing and validating a version for the per-band
> LEDs of mt7996 internally.
> [...]
> If you would like to try it before then, I can send you the patch
> off-list in the meantime

It is good to hear that you are already working on this. Yes, please send
me the patch. I can test it on my ASUS RT-BE59 (MT7991AV, 2.4 and 5 GHz),
which has a separate LED for each band. I will check:

- that both LEDs are registered and follow their own band
- that the LED goes off when only its band is disabled, and comes back on
  when the band is enabled again
- that no LED is left behind after unloading the driver

I will report the results back to you and am also happy to review and test
the version you post to the list.

> I have read all three patches and have no objections.
> [...]
> I have not run your patches on hardware yet. I will do that on the same
> board in January, including stopping and starting each band on its own,
> and send the results here.

Thank you, Petr. I have no hardware with three bands, so a test on the
BPI-R4 would help a lot.

> There is also an OpenWrt pull request that takes another approach, with a
> separate software trigger per radio.

https://github.com/openwrt/openwrt/pull/27398

I have only read the code, not tested it. The main difference is what the
LEDs react to:

- In my series, all bands share the mac80211 trigger, so the blink rate
  depends on the traffic of all bands together. The hardware does the
  blinking, and only when its own band transmits data. This should also
  work for traffic that is offloaded to the hardware, but I have not tested
  that.
- In the pull request, every radio has its own trigger, so the LED follows
  the traffic of its own band in both directions. The bytes are counted for
  each packet in the driver, so offloaded traffic is missed.

It may be possible to combine both: one trigger per band that takes the
traffic from the counters of the firmware instead of counting packets. With
WED active, mt7996_mac_work() already requests the tx and rx bytes of every
station twice a second (UNI_ALL_STA_TXRX_ADM_STAT), and they could be summed
up per band. This is only an idea, I have not tried it. I also do not know
if these counters include the traffic that is not offloaded.

MeiChia, do you know if they do, and how does your version handle this?

The pull request and my series also name the LEDs differently. The pull
request names all of them mt76-phyN-radioM, including the first one. My
series keeps mt76-phyN for the first band, so that existing configurations
continue to work, and only adds the band index for the others, e.g.
mt76-phy0.1.

Best regards,
Christoph
