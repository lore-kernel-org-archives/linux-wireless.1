Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310823;
	b=VFdVZUuh6ZyiGIDGC6/TalF7GnIk+OPRG9LAQnlYJSUT4ZgHI35hXTIbMiVV2y3+noPt
	 YWbnKHfkJZ3WcdVLbsTD71f0t/k5DW6508YkfNwvE5QJ+OIPtqFPYVeRh5mAnUhbFPpZ2
	 BXhgS2CLxjdGrcvsYTk4+kPQVemnEOGae34Pez1lJzpdJlpNUPIVddRPSw/z/wythm+CI
	 xrV/qsSF0ItWtjhCqZXjPA7gBUp8Pvfhf0NMUP3cmUkBdEs2ideETmyG66F6SpQCnhemT
	 QIezCZlwDF/uco0sr2cVdWfOViC61FZ0++6bpvI/Xn8VNh5NaC5j0qBeYfwG3WUXj6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+0/S8qKo46TC+WgKlOgX0dW/2KW3l8I39Jb9oy3UGhs=;
	b=CJsDl36nO4n8ofbFdorGxHKKKew4xJQRFRTlv74KbIm56EaKmJbWRY2Pv5KqPZLbjaPA
	 NxqAlB2qmxpoDBmrxdygYiAcoI/Lh6hUu5ES+bMWHVFDoN8iOp1KnoQDfti0kw4CiNvBH
	 8QT5MhSt9JvM3lriFECvvy5t36osBEVtVsOBPfRrkBaQcfixOjPq5iXPLOA0KMwwy8LHC
	 5McXvqDrc2F2ZqJepi5YgFZyEMS6CjItynOb6y2Ze6B9hMwA6USrH5oNOUkHbFtAy6+Vg
	 wAmETZOlS2NpTHsBz1PmMLxX795fuY2F2/X3uKWvn2xYAGEcSH4CYyq5LCm0ahoUrGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M1QdSe1F;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4CF606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M1QdSe1F
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso786111eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797310822; x=1797915622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0/S8qKo46TC+WgKlOgX0dW/2KW3l8I39Jb9oy3UGhs=;
        b=M1QdSe1FEpo3RauIGoHXFHcU1fdsJb/eXaRFulkrWF+myK0QUIyjbnSVbakRw2iTps
         VZrLICDTJd8brbDWw3tTF3H6nRwyHyP35LFpG0keGMTI9BaRn5220/dUcds9TxNZjMrM
         I63VZVjz3vysu357x6wPcmpBfz5lhw+Tq+vD3vN5GJk0iwa9Tr/Eq2Kq1XeqKXpxxQvf
         Q47OcBHsBR1D4ul7/W/z6FMV9CFZDqi428F09tov4NRg+/D6AMq0rb2Fj8jzUuvwhouy
         MMigT0kl96BXmsK2f9v9Am3MubPtqEeCN39HNV9WYQdz0wzIZAeMTf6vNOybUhgw4DIm
         4wZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310822; x=1797915622;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0/S8qKo46TC+WgKlOgX0dW/2KW3l8I39Jb9oy3UGhs=;
        b=vZEecHKqJK+T+Irrz7UvpforMiKDUYrHNhywXLUUDmpqAYWybQd2e8P4QCoZbBOb0b
         8QHxc+tCcWxbYnybbyng84lebWCPreHHNXp/FtDumFwE7C0AidmEe7Ee5wFSkXxO/3vn
         4C6du/nnmpnqtqc+ljzQZ1pgFDJjG2q7RJioyq9beInas7pzQl6PoDzEXAGm5yR0/dHa
         YWRloMgbSVahDpOy3xkXk3p/9cYOXG6ZCcjdizQ8r7rbalMB6QxmP+IpWYrJH5UQi4c7
         lnnz+yecfdID7dj8FoVlLIDd4LDtO2rdjeoHl9bXVONeAvt3jnaPhx1nBfJlre7sy6MN
         oGjw==
X-Forwarded-Encrypted: i=1; AL+hErGOxy6qy0P9e7iek4bPHXTSknFHdHSXIyVQ/SSQvhrE70teTMt1CUH9JpXeygcnMSJVnpNGVrNkz+ZgFExUZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFvKvZsfEcAxF4ef5ZOh+gtomUgvC0LMuBgCv+6S635mRDwUl6
	o5yyL+jiC5Od8KfPqktFCJvVkHQ0CYnW97QGQYSMPmR6tKverGQLq+hO3u9TxgO/2rk=
X-Gm-Gg: AZFdTZfjgfTOMvXhvgK0Hf8L9c7y3K7s6+YQJqhEqmSJuO5srrZz8V1F+OlZUbSPE3h
	9FQtLnRHqTA2K1aKONtLtUyRiU2dhkdgw1IlpOHHVt41XJ2i+DW+OuXg6z0n9u3k9Y82Lc7HhEW
	qaWPMpfpcteP/qpLYlbO/2HP4LdZKFfoE/Smq2+HFNaRRKTnLVCojSQz/P0rdxOXfNo1J+HM6Wt
	wa2uxmg9OgQWcAM9649ZIq/i/vKC/xBxl0aXHGTgOD8yizb782JR7ugmYRMF5/1lQhln99hpz5S
	UqURvlKaaNh57mr+Mtdm1gIJYaJl3zFlcl6B8Sj37tb7qxkOhcqAA2lHeZ1ZFR8dbcLjagslgDs
	k3rd4t/a2vpxFKa5CAzZC9CO4mvQrpla+/ag/nQRMGEwpJNgX70oeV0QiifZ8Vm1+1erpzz+TC/
	t5XKB7s+yYPMbBeLhkLGr3ll4XRdn+tv/lgY9Xky46QIv1Yop67achduIU3dGM+DXYS9rB4rcpu
	3MvgDt0jstDPhYU8lyhqmKHV570qzdZev4XxNxY8++iuAwa6/GNtyxFny7L1GVL+SchkKMfUYKe
	+Eimug4JmQtx49QG81bOCJEr79/Z62UJ19cdoAxm+1itXI0hwEtOBqTjpjyzdZ6hDWXecfSB2XP
	u0+ibK+sDtUej4Q==
X-Received: by 2002:a05:7300:2215:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-389fc803c93mr11339930eec.3.1797310821653;
        Mon, 14 Dec 2026 21:00:21 -0800 (PST)
Received: from mma-H9MHD44.sydney.mm.lcl ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm2075535eec.10.2026.12.14.21.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:00:21 -0800 (PST)
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: lachlan.hodges@morsemicro.com,
	dan.callaghan@morsemicro.com
Cc: arien.judge@morsemicro.com,
	linux-wireless@vger.kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Subject: [PATCH wireless-next] wifi: mm81x: zero initialise mmrc rate tables
Date: Tue, 15 Dec 2026 15:59:51 +1100
Message-ID: <20261215045954.3076739-1-lachlan.hodges@morsemicro.com>
X-Mailer: git-send-email 2.43.0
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

Commit f8db8817e957 ("wifi: mm81x: mmrc: widen attempts field to hold
firmware retry counts") widened the attempts bitfield to 4 bits.
This introduced a build error when building with
CONFIG_INIT_STACK_ALL_PATTERN as the bitfields now span 3 bytes with
unused bits. When bitfield operations are performed, GCC treats
these unused bits as uninitialised:

drivers/net/wireless/morsemicro/mm81x/rc.c:271:32: error: ‘rates’ is used uninitialized [-Werror=uninitialized]
 271 |         struct mmrc_rate_table rates;
drivers/net/wireless/morsemicro/mm81x/rc.c:370:32: error: ‘rates’ is used uninitialized [-Werror=uninitialized]
 370 |         struct mmrc_rate_table rates;
cc1: all warnings being treated as errors

To fix, zero initialise both structs. No functional change.

Reported-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Closes: https://lore.kernel.org/linux-wireless/ax0BNP7t3aPwinl-@monoceros/
Fixes: f8db8817e957 ("wifi: mm81x: mmrc: widen attempts field to hold firmware retry counts")
Signed-off-by: Lachlan Hodges <lachlan.hodges@morsemicro.com>
---
 drivers/net/wireless/morsemicro/mm81x/rc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/morsemicro/mm81x/rc.c b/drivers/net/wireless/morsemicro/mm81x/rc.c
index c1a334f7846c..d39290068743 100644
--- a/drivers/net/wireless/morsemicro/mm81x/rc.c
+++ b/drivers/net/wireless/morsemicro/mm81x/rc.c
@@ -268,7 +268,7 @@ void mm81x_rc_sta_fill_tx_rates(struct mm81x *mors,
 	int ret, i;
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 	struct mm81x_sta *msta;
-	struct mmrc_rate_table rates;
+	struct mmrc_rate_table rates = { 0 };
 	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
 
 	BUILD_BUG_ON((MMRC_BW_1MHZ != (enum mmrc_bw)DOT11_BANDWIDTH_1MHZ ||
@@ -367,7 +367,7 @@ void mm81x_rc_sta_feedback_rates(struct mm81x *mors, struct sk_buff *skb,
 {
 	int i;
 	u32 tx_airtime = 0;
-	struct mmrc_rate_table rates;
+	struct mmrc_rate_table rates = { 0 };
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 	struct ieee80211_tx_info *txi = IEEE80211_SKB_CB(skb);
 	struct ieee80211_tx_rate *r = &txi->status.rates[0];
-- 
2.43.0

