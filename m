Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776833;
	b=1lsWOhktIQKBO73I84vIOMdwXSZs4terhLlNBLEzS6flv0wOVJi5PYJVLjHteFQ4OVRL
	 baSTaWwILeF+DE4stEKr1EaWi3UbbLyL/09OInf2iu3MbeanSf1NJLRGwRXsMxTBg+HB5
	 tv7bfAADX2Oit8n4sam/L1CnwHAiPsdGaI+IZsyqvm1imlc7GAmR+nzqed0rINUr219Eb
	 fVW5qO5Z6s14hi2NFt27vJ/khTQ+kpxLb6ll8FfepatS+0UFEMF0UMcvchkOJefTJZOXo
	 SY1Nx11B5bZWFysKEicg8Wjqx49ESVHoRdE1TUxg21f6OONqYDfCmWbbTCZIguT2Ghg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ToFmFsMex+PRnejtchBPT7M1fp5T9abbK9+KXJz4YI8=;
	b=Q6q8hSduAEjC8ZOBzsicWZYSQfZ7rfS5/swepbC2fxMAVMYkIk9b50Ql7CQMxpu+ZbXM
	 pf/tjN3F1uHdMVi22u1HDWCZ3KuW2r7xgtdF3fTj3Uxr0QgFwLEG9KTa/SzYt10PJDJht
	 9Kil8i+jst+lOFKPEGq7CRBHZ7V9aZPax+5yhUK7gftUaOAaxGUdiP3BKYRhhoymrJAdN
	 jaceaHyHDbkW1g3QORSmuw6bETNvCRnOQ6o7m6nzbKnKH66PW9Fp3lQK2JG91Pmzn0Umd
	 um9HZ8iyTqYTjflI5e4ZFGDmwvXfXfORCJfQHfMS9mXdQG+v5V1oM6n77DoS04+BwIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3PK3oMh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EB5606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 00:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66EB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3PK3oMh
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c530a7692bcso30812766b.2
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 16:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776832; cv=none;
        d=google.com; s=arc-20260327;
        b=nGSFY1BvXsLfZ28uvIXL7fIz6NqhR3L5x6ETWA/vnlcizZbBGrpU+28O2mzQm3/cy0
         3BP3h7JLR5pRWZEkjOtXPM4I5rEaAjY1bSrQdo0rJTd/ttPKRqPxj9gm/yvlvTkKea99
         uiOElPS5QYrMbP8jIy60BLLDwV9Ok+fxl8mTt6cG6rwcoBhYdXk3Zy7Q67L9OB6u/cv+
         oTDsQivU8tzYsfL5bZcBM/8WW/M6NaGnmJZUolh6MMJWk5jBQGahcqkx3l9NZhy84Ka7
         4dE7DTtCOP66yXXEEjL12k+fmGks/78P7BQfXVRyz6iLoSBo1KeirgNFKYgX+3hrID2r
         EcFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ToFmFsMex+PRnejtchBPT7M1fp5T9abbK9+KXJz4YI8=;
        fh=TmK0W+0+VNIcl2RnYbEPq0minMM2WnWJIkBOV7UwB4U=;
        b=O1RRCZsZOz1pk8MLsZvyFWgIV3ynQ7mzK+R0IvlPTdlbEEt14B/XrQoRFSQEb86z9S
         J/XP1wb3FNYBu0bQB6vWV0CcCa/5vlyXSo5rdhjw+itpN8MIixs/RHqrAeqSpAuoNaLv
         z/62ejiBNeSY3NZ19u4+PVmVw9OrsIZjX9ie065xShP6jU6wvEhb1E/GDxsCYjCxHwzo
         PSI4xUrHSk59WHHTkq8nV/PX/y3OrMV2FJTpDNS20f/tNRJa5ivlzF2w6FK/99rjGMN1
         cmScERDsxpS9ryFWLnmsu6S0pfGrE8uE0q+mMg8u75xRSH/BBqQcEfCQGpTxOhwqW4EK
         F7Ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796776832; x=1797381632; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ToFmFsMex+PRnejtchBPT7M1fp5T9abbK9+KXJz4YI8=;
        b=P3PK3oMh1OnUvvvE0TqWyKFAuvMh3i6YivtQnlmoF04qCIQ9icL4KJV6NgYhi+goAw
         lEA7vXKTdNSIQW18dwioyZXgmKUH2RO7flAzBj/EM+XEnL46yf32rVcbNAMx8g642aeU
         HShwIeiKUIlNA9uaFlZciq8QZQrrCZeN2XVbOHvr8PAvwhDjkgSkjH5tKd83HM5GnC4O
         ZafrYcaQasj14oO9u+cjAlZvRfTD+YuLjzLGP7m4CA3cTtc8zqV3zPvttdRQShAYSlaR
         FdupPWaf6glyOCEf36yOIEEJE2mrjTCAYXM1AgL9hKLptElQhrg95djBioYF6gUOBonG
         K7ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776832; x=1797381632;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ToFmFsMex+PRnejtchBPT7M1fp5T9abbK9+KXJz4YI8=;
        b=SZOU7JC5e1o+rs34A62ENv6sln4/3MKnpgX1JKFA2IYoVzIY9sKV8iHcGlTRjJc27V
         MzJzrALi60pHDxkUorSinbPXQmBfS2IdKhrormpqRQB0H0sIKAnB2ERKRmLs2mML4vyc
         3yaM52Y5K+Bn8GOIRuP6snVAKvSrYYot2bs7OXXgPsBeEbAVL+Ujhxy4vA/k/JYkPvCZ
         ncY69OIaXVD9zHtPnGujHD7uK0wlqUtZKvVu05JjIKVBNVCQdJzrp7XKhipIgacU9csK
         P41ORR7PWPwen38LF67i7OlYWFR0VMrUWFvkGU6SD9nShFjxvKkCfIsm+TrM62RlPhiG
         hQcA==
X-Forwarded-Encrypted: i=1; AL+hErFOPYv2BiRGfvgYdNzdUW1yLtsWiKcliRr/fLXSOVmSaXhMyRIaIi+SUoMBTK+7QPi9LqUYw8/sSGuT0flb7A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGe5oJmNVuYLT6gDpzXH9M1cWSNdpbPQAj+Nfz1KHqPrkUHldC3
	Mmc9uD9JHp9XinLPhoHt8F8VAvFBZJLjMt9j9ucmqgcX13gRa4b/xUobW7qwWkKCB8YQsY/g7hh
	f7rd2+DqecvNep1oajiZRt4QH1MSPnNQ=
X-Gm-Gg: AZFdTZfC5GrZb5vz50tQacTEHkUPHwGINdWw5Bk3oL5Pm+VLS9ZnMC01zV0w+WfhzQw
	iPrmi0Kis7Hap+CLy33ZEQmR/o25qEn0aB5cB60DVtZI8ZRCBrRMdjpjfP3ZFEVSMDT4zs8pul+
	N9t4zs5MGsI74pUpG0WIH4uC2beNtG5hbpAtKTo5oy8xkOjV8wzKYJAmuqwi5RhXuyk+fazA6sy
	a447HBPGkXct2ynXFSb68mtqvkgKOG2sHNHjwuHeK+XoOIHno+aTpcdJQgwhc2J0pNVQLZYjydD
	HIjr80cP6QHOB/HZXtfVQfo7qVHSuCCY2emMN+xn5wx3+9Hv/AarYEQtpN+DOdKKpFiwwYlvqmz
	wYYNNGuwkUxDd2zrAfPuiLHy8/Ej/09IyeMAe
X-Received: by 2002:a17:907:7d1c:b0:c52:55ed:709f with SMTP id
 a640c23a62f3a-c559598e5c9mr90712466b.5.1796776831700; Tue, 08 Dec 2026
 16:40:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 16:40:30 -0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
Date: Tue, 8 Dec 2026 16:40:30 -0800
X-Gm-Features: Aa3M54rh74WusLXGw6OkHkvJamiRTGJDTM4ZGiQy7pJXTlNNR1Xe7Eu90bNNXDY
Message-ID: <CA+7HbhKiPK3BtUwiBw9LVAFGiTbryb-17J0_jVKKG1hSfBy4eA@mail.gmail.com>
Subject: [TEST] ath12k scan priority: Surface Pro 11 wake timings
To: uriah@uriah.dev
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Uriah,

I tested the one-line scan-priority patch on a Snapdragon Surface Pro
11 OLED (WCN7850 PCI, 17cb:1107):
https://lore-kernel.gnuweeb.org/linux-wireless/20261208125130.274961-1-uriah@uriah.dev/

Both builds used the same 7.3-based kernel, firmware, NetworkManager
setup, and 2.4 GHz access point (2462 MHz). The only driver source
difference was your patch. I verified the active modules and ran two
s2idle wakes per build.

Wake to NetworkManager connected with IPv4:
Baseline: 16.663 s, 16.419 s
Patched:   9.507 s,  9.505 s

The first scan took about 15.55 s without the patch and 8.61 s with
it, so it accounts for almost the entire gain.

One thing I noticed: when I checked after reconnect, the baseline
radio reported GB and the patched radio still reported 00 (world
domain). Both connected successfully on 2.4 GHz. I didn't measure how
long the patched radio stayed in 00 or test 5/6 GHz in this
comparison. Have you seen the country lookup happen later with the
patch?

Thanks,
George
