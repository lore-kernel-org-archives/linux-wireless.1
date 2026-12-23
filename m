Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014637;
	b=O7ZAa0iySgJC9jtuupyPJ0zPxQBeMrRnJ6xfKYhFisCi3Xmfd8DNkng4LUgsPBYlxT3S
	 Ib0gsfns5BlqjRSAkppsP1J5i7ZLJQyvVI2Dogsmyi9UI9ZSytkxCnAK5rUigkM8YaUM6
	 0+6vS4sWf1EL7r/EIw2ZRaMRLrNivzVaLZ7PvXJLPXakkJItvvMDrLCJdGziB4uQS3GFi
	 T6IFOykryv4OwlVf/Xe5aePpGfhTMfbmofgzeYnxUdhnAIxBuQexhuCGyIlPUeL+k2tnj
	 fxj3lxcvzVlTmEsu/GfGPJFjUGOTw8a9+sPCSUmSAbhtxq2NqpN+ZXPJdlOAyP/Z6Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w520e0WCX42LHo41cMZ5DTBGhzAdWEAfhgdHL07zLtE=;
	b=bVbSX8lvhogrEJk6PzyVS0GnXRqh/qV3ldjDoEG9CvRPzv5oo50PWdI3mZKlLEjuv2Il
	 1HCnl/ztOKqZr6zvW8Ub7Thuy4JgugSNlN3INllV31nw2HbpcEczXzdAMvbJ+RO7/4MMC
	 SaWmWqelg9Z+iCb8SVSBkOEzJBRJ/4/zH5p86bj58AT0d5+jLd4Ggs9lq51QkOxkxg+KE
	 npj5K+EyIWOeI7Lxe8PDPoRPTOHocwS7NwKz45LlE63MXc5EK72m3jnq5wrkGWXdQZaA9
	 AZuv/k++SbswZEor7iD19Ta3UBd0WXRcgKzLKZwxxVs3sW2OI82w0F+e8+F3T6/bR8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Skgu8wX4;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B258B606A333
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B258B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Skgu8wX4
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59f95a796eso105441666b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 00:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798014635; x=1798619435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w520e0WCX42LHo41cMZ5DTBGhzAdWEAfhgdHL07zLtE=;
        b=Skgu8wX4QdGA3J38LQmeLfEuk9GdqMKtfWuL9MbuGyLv3tAtcPtDAjCXWHAn2wISVz
         lC+Z8D/lXM2ce7ZSKjkeItsFijYvUPohEKEBGNYDdKXAiAQW/fJ+bfDdiggsBW8eltTL
         lm2Eld7p19PrlPTARXJW9kXgfWRSh7FONYPyc/bLkXaJ5Rtenrez8drRCAX6JEyiQUMO
         t+2ZLCNnn7guumn4pdrQiI68wVH57FLg/j5npAanJHwZh3B/JSTzrDP4WMM77TtyRhjT
         WfJd47nACVg9FIBi9m4M1O4uw3EvCIMgQbKUjzA1nxc1MLNsF3X1mFpRF7IquAxi5UIt
         BnTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014635; x=1798619435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w520e0WCX42LHo41cMZ5DTBGhzAdWEAfhgdHL07zLtE=;
        b=dsgZon75haYNVLEWxjAT/eFoegCUXnlKRp8T87F4pVYUnIwHep/Afj8Y0V4GD2BCA/
         8o99KLslNi6UuDxvcLELSiG0aVqDA27Co+8BWITIH58yfnrqW+sRPun7WXcokzRsm/ve
         xrkCRlOnWL2z+L/xqutAHH1V104vyRyxoPYrPUOI1ZfI8qVlXmzZTv9jaqRfg0nQs0FT
         EWV3g+TdSeccb1477uAiu3e2iDJNY/AN9RJWQfTIRm/LiRIcn5GssY1kIILdvZrmS/R9
         57s9MQLfK3pQK9JGehCUWP71Vr3NhyMVN4MPd5wENxeJ8tlyubzbsp4pJba96h6X2Xp9
         wLDg==
X-Gm-Message-State: AB4q+uHMct5r48C+wLZB68OHXh3oFiJYuU68kn4K559tgOUBmqbR2Yi1
	blkUEhvB0DI6xSzIgCvloTOhmmqhJIemwKXv8ANl4/Mvzj1JW8Jk+XmntHQLYm8PG99UpS+/sz0
	iHPDv0OII
X-Gm-Gg: AZFdTZeMP0eQOu1t7oq0Jb8LNjVJaNxHe1c7o0ZEw6mAFeFC1lkW4BcygN4wqVwz97N
	MKqijU3vE7kXL0Urgi8X/v1Ld7hRrkiIWBqHfup5fAA2nj8MZKOTQnc0Mi5tFt13ymfCN0tyGZD
	8RBhcKsi9+31Yk9W1t+loKeMIUuRGRCp5ZepfrMJkB/ENgDARLvcmsBgHjP3va/ACNpNofIinM3
	7jh+clcb8kQhOopRBlE5YPenfdkOGcSFX/te6BR2Y+/jG0wn8vFF5+0jn79+8KJyXO08p9cxyFA
	W9NshvjSinknThPFxVeeHuuQqTwtQHo+2zandhwA8jqjuw6lIG0qH6a4UaicBDV/QWGJ+XpNUai
	7ujzm/IAQDPE/bRK++rqsOBC+rtzpTwguuS70x7wM0z544B0uXOXBd2Wl8+4P4jkEZH5y9ePg5c
	5X2b1yW35y4o1IXEUTqhmaXAOoxdsw+dLCa8kihiHm94tI5RkofEp2SLIW7KjnSEDaSbdGEhnqe
	Mpljt5wDvs54RZVTwmQ1g54jMsIyrdA1FTk+TZ67XrkTqjfUv0c2pxhbfxw5dwFjFkja52YJMbF
	zoC+emzMMNEYrU4BHGnCet7AndCJKfAziuvt3Pi65PrLzWsHiqCluk+uu7qxkM78FFnLqObZtDV
	pyQK3tWEPP/HMS2DV/rMqpJZa3UPtWZGSQhsa4VhMfz5ou7vbtQUPM+ZBXt9015g8nC1T9annIM
	PIcNZxEMiboNFjzbFa4UQ3Cbo0spOi9r0Yb30IFoNBFC6z+Y+LD5jDld36NZ6CqvvVTgm5Bx8wX
	dZvhV+U/HveXb/so4R09V/NQ1mQ11RraRL/PCiml7SK3zx0ETiqpMoZSXVIIDF7ODgTGvw9Yt9U
	W6WosPkxr5iSvwKTFYPwA9cMfdmKxjONNA==
X-Received: by 2002:a17:907:e8f:b0:c59:b602:7c94 with SMTP id a640c23a62f3a-c59ea81622dmr322161266b.22.1798014634982;
        Wed, 23 Dec 2026 00:30:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376f3sm311144766b.64.2026.12.23.00.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:30:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Janusz Dziedzic <janusz.dziedzic@gmail.com>
Subject: [PATCH wireless-next 0/2] wifi: cfg80211: fix the per-TID rate and a background CAC race
Date: Wed, 23 Dec 2026 09:30:31 +0100
Message-ID: <cover.1798014513.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

A fixed rate for one TID never reached a driver, because nl80211 refuses
the attribute. I saw it while adding per-TID configuration to ath11k:

  # iw dev wlan0 set tidconf peer <mac> tids 0x60 bitrates fixed vht-mcs-5 1:1
  kernel reports: NLA_F_NESTED not expected

With the first patch the same attribute gets to ath11k.

The second patch is from reading the code while adding background radar
detection to ath11k. A background CAC of channel 100 still completes with
it on IPQ8074.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  wifi: nl80211: fix the policy of the per-TID TX rate
  wifi: cfg80211: do not complete a background CAC after radar

 net/wireless/core.h    |  2 ++
 net/wireless/mlme.c    | 12 +++++++++++-
 net/wireless/nl80211.c |  3 +--
 3 files changed, 14 insertions(+), 3 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0

