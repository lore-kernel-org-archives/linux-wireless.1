Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374418;
	b=zFxat1bm0eRtXoEqq/mEB+DMoRv7Gej9kLWe7I2FABrJSQ0TdGdns9TR/ZamYnxwyp8j
	 I1WEzffW24hrn/h1NOmP7mDW/RGm5m8sj5K0JMWDIm8QJ7kA6n9xlYWPoMor24cyIxgDf
	 Wk2d4FGsrux+x9xBDYVKUmYKJ7IOPSaKCIni0u7noniQ2RQ+jmkGmNPQfIun6VyrnUVK4
	 J9peMA6luk6ORlJcXIpDus4aw9isyjpD83pGEaj4RM0bbf3l7Vt+otY+tZvUqWUFTE87n
	 2w8jrIezZx+jEbYf8yTXkusXLO0ybvBXLjxeXcksQ4mO0NqYOp0tUJF7ic7wVkaU/7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=k3xS3+icrx8KKMTPwCUhLlLjHdc+e3sESzPMWX5GrJs=;
	b=cbUFV77D6zbZt0U6x7HgSVtAJBScm2CoLmD3HFWrf+BenzeIXofnJo1VJUgOj//gVMhF
	 N8MvRZzpQOJQeCmrBf59TEvXBb/aVknuvij6cnBc/BjEXrRaVD8T7VxQI0tIbmNlh0t1+
	 N3ZFXDeTuQKr5EEtFIEzOf+ZNdjyiRI2Xam4O9BjtIhrtQwharlGI5ZFFnqKnYi6xizbf
	 tvWJX/yKc9dcGbHiMz16yTUAbu2t7oeuWV43DgBi+vlXbqGupIQMwZw0XrIhpsFoFVlLX
	 Ap1/fzsIioomcOxCAWJewxWYPzLlDr16MGPIjNPj6NNA0Fo09jzUDDD4oxdw90bA0IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDvq4uCf;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C1A606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDvq4uCf
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so9885225e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374417; x=1797979217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k3xS3+icrx8KKMTPwCUhLlLjHdc+e3sESzPMWX5GrJs=;
        b=lDvq4uCfq/dOF1lnRI2Cy8lTjM+kFlmmKmFwEaRFAglFfzxyIazmtRoWWJv0rxLK3Q
         L4idQaghTfUTelORPyqmK1Nqi8zbdjt7byvWukRrOd/qmmKstgpKiX7Ay2wHjtiYJ0J/
         +Y9F+dKq7CHMJFEbtAXsOew40ah+eZgJe9Emrnaw7dNnWHSGnqzRJ7kgAIkKSxum8wlc
         xlGi2sGLIySZN1cCW3se9iEONY1v5p7DkHawlVCYvDR0ocWsBKZYmbZlHe7kDXqdUESJ
         D2yTqEQqxACaBcdRiftCu/3NlGNwmKad80p5rv7zGjgxBlWitlBlu1cttPcFfHn8gYqh
         RO6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374417; x=1797979217;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k3xS3+icrx8KKMTPwCUhLlLjHdc+e3sESzPMWX5GrJs=;
        b=hXtrU82aFFpt8HD3gHhzPI0+Y1SFU2pV3BKatUvWu/B+1lTzZrifIDI1qjEVNMKOkI
         qDsuHOBwylKz9VUEWf7/DJc2XIP1UUBkt0dGwpm3lTAZIApCTsyPjMKNH8eQQdh2QQKe
         23evUpvuMKlQ/n6WOd4vAI5lAK6dVZSrVwHYrNAXtBnqvx3ErQgeZuKQ0EXDe07crDsj
         kxxRIbFrlEm4rAOIj79X/tEZbmJT2sMY6VcLlG6YHAS/e0yBRYDsHL7Moda/gXOomDJT
         DInP8ef0QOGXx/vUVoXcYLNhv2ud5W7BcO3t4eRFfNl3mWFHepN2RYLnafFhVZTP+PIB
         xwIA==
X-Gm-Message-State: AB4q+uEcksbw5V9BCA8be9Ll1WXdnRSxb/q8iRIRI+NHrcBF3qldITzp
	L9j0SaoN32Lg6SYOW9C5ezX8LKCQz0R5r1UTnwpVsJrIe6uMXw+cGLRS
X-Gm-Gg: AZFdTZclL7U/nDt4HNAPVBZPYDE+sfN38yoR7aVc9hGO+CHAoP4liS5iDOALIzU6O8N
	gGzLrwRr1VRJjyTUipAsSaRywL0D0VWJgm4D0gwS9eJvTY8ZCFScLpGf/PHTEokf5RCZ0gu29F0
	5M1q6ctMN8IBBa1MN1SoUqyZgpD/uh95nRXBiD1bKd+YffcLIbUzz6IZL3JUMQP7OEVbwkp9Lc8
	XuXTD8QiHnd8x51OYZ2sjHoIgTEfCSoqyzQEKHZxvYVzf/XP9w3smSIloePhObCbYBicubFMfzx
	hrtm+F7VYwNGXiMJnfStxVOYu+JtHNuQJnuFuDIKLM1Z1CKzYYvX56ePRtc7ZxfC/nosWStNPSI
	abmVyMysSbte9a+fIrlMi1cUBH6NDO2J+6WTL8awJU+YDV/SsQp2Wm1fG9wBM3ZauhBoz+zyzS5
	0XeP/dx8O4EbpEQWir/tGbGu6XgnZ/wVywCWTp7ggnbzNpixIyY8Sprgm4UWWpW9jW9Qn3AVfoZ
	b7k2XyN5sX5q1kd+BnNNzhZKon03YibRvImscaWiCR/ndM12NjVCfQKS9ICvCdwSmVCgKx/QVb6
	fpfQm/7rDp+ksjeG8VNFQQgYamA=
X-Received: by 2002:a05:600c:64c7:b0:4bd:8c7e:736d with SMTP id 5b1f17b1804b1-4bd92e519b8mr13174745e9.28.1797374417137;
        Tue, 15 Dec 2026 14:40:17 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm96934595e9.15.2026.12.15.14.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:16 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 17/25] wifi: brcmax: add core, firmware and microcode loading
Date: Tue, 15 Dec 2026 23:40:16 +0100
Message-ID: <20261215224016.182380-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266746@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-18-wafgo01@gmail.com> <sashiko-outbox-266746@kernel.org>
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

Thanks, all fixed in v2:

- NAPI mask: the IRQ mask is built in one place under irq_lock, the
  poll unmasks only if NAPI is not scheduled again, and the GP0 path
  keeps the NAPI mask.
- stop() disables NAPI, stops the TX DMA and drops the pending statuses
  and frames, so no TX status reaches mac80211 after stop() or during
  ieee80211_unregister_hw().
- The commit message does not name the SMC download any more, it is in
  patch 18.
- MACINTSTATUS is read back after the ack in brcmax_isr(), and
  MACINTMASK after the write in brcmax_irq_off().
- brcmax_inits_check() checks addr & ~3 against 0x0, 0x4 and 0xc.

Wadim
