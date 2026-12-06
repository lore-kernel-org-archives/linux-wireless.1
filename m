Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592878;
	b=MSSGk7oRZu8TbnKm//vUhVNJ75vmBMkaa8Cv1giTXSdQX4ctpRb9o2dBZi/iDtmlCqCb
	 UsBgPDZ+onMq4VqLzWYjXC794VhNn+eijujUFWUr2C0OJudL8SqUFqZKbCfwRNWOJ5OIH
	 qHUwu7SVdGOXHuHO0Pk8shQwDtRmtMhB4D/aNZBO3wIPWA2dhGBYE2PJcOtHlCiIxUCT+
	 ek3bIDZSB6BjGYDuIHRKFRD08NZ2/3Jsz8/SFgDkVOfnwFAkAMgXw9zlfJda1MByNWaSS
	 2THxPIQYAexF+8z0MJHkDXkBFGB8arhfDZW1UZF54B+PtFUbQ+Q6G5tG8ygM8Bqbsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=;
	b=1Fju8Q6VrMctA/fKpGQj6A/1os83HyvM1ZQNlemmOC3tEY0sYEpWUeYJJqPfrlW3fNGJ
	 dX1MEtKD9/axClUUrsYdjMrnRo90bRUpXGeWQAvtwuCdlaOuLYIjcxN2B+D2xxUw9RzFq
	 orX5K9ZWnBdcldUwvYaytXOCHLC3bkgP8pFl/9sJ+JULIpoVTvpXmcNVHUzJeWgYaKLkh
	 N6k/CLO+Vtn92Jf7Tm0t19YBloYCF8BJot46Pf0OWPZffR1aGQzx0uBCdYtYFWVQIw7pu
	 B06JXn6ulLD9quaYXIqHv2SW3nS0Q8RjyS74S230llwqBwB/lwwwT/RaLaqDuOFGhFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P3ceSUxw;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F919606A338
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 21:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F919606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P3ceSUxw
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso3291816a12.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 13:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592877; x=1797197677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=;
        b=P3ceSUxwYktwcKAEQuj72EXRdXjBProq1ddCVbbQb155UtZOJuyEIK7cPKGeTy3x37
         9SIzKTmwtdMnw/rh2kztVaSc6eOxY4MYB5PUfSdDWeLasJorwmrzM5HsEwIPUkOFDtDz
         SQlKZLZ9ShQJcK5SQem1kXRnjpj3uwUin3wyT8lfHAKk+FBfML5FZ0faf2mYSzw7hwMn
         C/NVbX+Soy1UTs0A1q9govrvziUpa1ojUpV6q/RQrAtlbJVls4eszqul0TyEzQSYrJ+Z
         +wOEN0XeS6NwF7e8TQxVpSmcbQ6W4MYA/QJYNF86k8pyhi8p9V4MXUvaSmhaggrRLWnv
         9+Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592877; x=1797197677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=;
        b=kxBRYvisJKaT2hjkhxutg9NXi+xYMYVhXWyaVBfYWXczuxY9VDM5wjuQYZdv7bKtrl
         irmwXDCutH5f2OFvngcTjC+ehJzHrMxzynhJH9ebr+jUvguwpEcVcndmPDWYKWU21Gjf
         dEM6sgxqg5UdvRhrv+hlm0gZHnknS6lsziWxXSyNzXg95RJptm183ecK33ATJUxlMywQ
         0KhILFDiXNZi/R8fWE/ZssUUKipd97sbikzg6p+OMOK58nq5LUuyRmlM3Av/3aS6y5LH
         uIJg32ZhQfIucWIHIqqwa0Ckgv6jRnMwFYUnfr1dNrKDj02fYhlQeuButaK1CRm6FQIB
         7rww==
X-Gm-Message-State: AB4q+uE1CEx0rGWBoOhE6ESLkJf9DqWTy2Zkit/Jc0eOKvIXeLkhhszf
	VtJBzKooXgynvvZT/zAlNw3CYMUDTRmwy7F1aKGWU/ZiFCg2gFmNodegaqHFe+4b5A==
X-Gm-Gg: AZFdTZcAYq9U5bZ318TTJyt6W5fhLSokknkdQCB4pzOW0rnwVSRWMQ+AXyLkf6RU8yq
	um2EIxB21oJZBp77VLxQLWNhq1F26bM6nOEivRKWlTMy+IaQgiuqfpNMQeSxVb+GrgxhvK5ESgY
	/J1oL9Ha3QrtQORc80WQq3EyKQFhOR6bDdsz3zqDQV386+H1a1m97Oz2gpJ+TDIR5Qg5PKb+v+v
	m5yNe1Tq5tSxQ7R5OvQtdDRQpL4mVoNYqMKL52YM7QFx37GdQtoqcTg1i2QMxRsppE+1dFMjHG2
	KkJMAixVx8n0/yAKXALwJIHgQCVvpz7uoAsyjutcNary34vMAxIDzIP72z0WEEio8WNVBDfyJMZ
	YEjWw3DVVDI3sQemSolhX1vIJ1NQoO8WeAH2NBBlM5Xl4FZqXxTQEU3EXobsTCi/z4hGSjXlSmQ
	IEYKGBGxehrZn684yMyTikl7Q/ldorMX6/VYOlHozda1PvOkSvnvEwyi+wkJ3PnAjMA1RpvYLtn
	0A0B6JQsPEnKQVRvKKMvqEqpuAqcdSAEGq0R5a7twnAQUNKtkfQ1IhwOWo/T5iFYlvpQqJDLq4+
	NWmPLQ0BqTVDT4zXImS03bTVI8Vsg4snQF+H/932/+I92UKv6lrHlEJwC3+TIhO4L1Fg/WtMXVw
	dbtUcLH41bhsF+3VDge9dW36baZXFL459ZSaK0UElqDcqCkDUxPaopUcc4uvEwwjpg1Ij4zhrBD
	sD6WAtyWmo7fFditNMK0AdZFh8EZJEnowJhNAr5ouj6G1EtBjQKMcWl56l2MmycyeteZKhD6HuM
	2s1ohG9XpmDQMF121Xvyc/Yvs4tS7PIOBopouAkHUMGI5UlvinzBzz/V5gS/YKC9V6NoNrMTmKe
	I9RztruqaLtdAWyxwXUDZZ7sMeRLgmw80fNsKZHeNXQ=
X-Received: by 2002:a05:6402:e06:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6bcc0c4ff83mr4954613a12.21.1796592876877;
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 2/8] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Sun,  6 Dec 2026 22:34:27 +0100
Message-ID: <20261206213433.2093409-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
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

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which AQL is then charged as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Found by an LLM review (Claude) of the airtime code.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index 55bc451d4a9de..d3b911fb711af 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -843,7 +843,7 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 		u32 duration;
 
 		duration = ieee80211_rate_expected_tx_airtime(hw, tx_rate, ri,
-							      band, true, len);
+							      band, ampdu, len);
 		duration /= 1024;
 
 		return max_t(u32, duration, 4);
-- 
2.53.0

