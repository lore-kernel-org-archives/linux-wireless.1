Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953760;
	b=VMap2Kz2UU6VQfuaddUKqvf32uTkn93RG/+D93m7ubORzBCH5GX8EeIAxkvnDAqwRJbF
	 MkOCT7N8jB0uli9yTAGqu1aBd7V0NyQjwz95Ct7M8w6i5XWGQagZoh5eoVqFqTfoPGpub
	 nwmRlyCY77uvOi9B8xfYgslkRHdwAjew2l1GWiLHcI/O3zIq8DzcrbINoyhysy+x94ofN
	 2EcjjUxlfcEwwufgj7msRr+aAMrnoRHJOI8mYf5LaOMbagNfOAEbWbIQWqhaOHKBoQZko
	 r7c0Lj4jq6EMRn0PChfKFGkRdXnyVIA9M6NLyNOSwobD05QFuETo2xk+40Ph0ZC3pKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lVp0L7UN2u46SBJZE4tVYGxrltBW2NDkZV7FEO4cRuE=;
	b=tyBUV0ZKQ5WRINGTAWVDxpsqzpTQUK3sgiPQl7UwtBzWtTOTl1FWl8azbFJH04Ebn/Yc
	 fceqyIM7BGX9X36O5EAC3dw2QNnk1Qk00byZvw2peL1ZmlpqRwaRh9TUYhZh1ftTRXT0f
	 AtE42nexCrn2ck46bm4PKwwVTdD9f7i5NU5R/6X8/pioDfYqbDzukyeoxIAdI1Snq9o3V
	 9F7Acw0xtRViRa57GWzngDhQUF6XVVgaMasD9zFlAQ2zubqWa8trsymCOTIeW0jZ+d119
	 FmKN6RmjM1BMlnINuWPPT0hRQyeNZ8Quoi0IZwBgj/ByQTyH0EEExVI9P36tTkHvUjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=getfabric.com;
	spf=pass smtp.mailfrom=getfabric.com;
	dkim=pass header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=F8R6iFk3;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC922606A333
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 12:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC922606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=getfabric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=getfabric.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=F8R6iFk3
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so121155515e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 04:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=getfabric.com; s=google; t=1795953757; x=1796558557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVp0L7UN2u46SBJZE4tVYGxrltBW2NDkZV7FEO4cRuE=;
        b=F8R6iFk3xJpnGUAB2Zrob1bSTy44WzAPjaEgHFn1DbJSmEP9pEkPpcnF9TVrOuPg6F
         4oX528dLu/AuOFmN/V8i6KqTIi7tMimISvzFYTAM9fPiSywWArbqYpbNoqzOOMLvCvHC
         HFJ+3IJRZdvBwG9DuqDSxSVe2SycoLObRcyjEQHvSni+gftd3SMofUMjxnG4c8/NWJeO
         kOqbH1+LopLMfQpYvTR5vZGfYM5jjeTSpU8S5tc5s0cL+kV52IS7iKPGUU60i+on7o4j
         zrU1ud0oPbqjaEcKI57wgUTQndCSwB3vUYri6MlSmRDnA5lKsGjEjH9Wi6sRptH8EKaH
         XnAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953757; x=1796558557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lVp0L7UN2u46SBJZE4tVYGxrltBW2NDkZV7FEO4cRuE=;
        b=BbK/SZ5ho6aesSVjJrlatkxIC3bVcDTSqKl0v3Ke6HhZHs0ajlBtpBFdCJJTjyhHN4
         afQ9aHHlS1jS1lrqjKziNpJ63NuFhaiRzokpV0ID7X6DYQCbpqcjrzWYTZ07SHon2JKf
         zqUfTQKIjZ7kzfEtGMs758ZFVFQoeEb16lb5Hx5TevfwWdPlpy7BgTIOOASlGTqET2l+
         LtyabDl9BlfVlD2JBGGyDLRRDHCbCZtw8C3YtfwowrS4QObYaJyk5lIdSBiKILFmE8Id
         X0quN+9WmyN8K3uPIcO1zani+1W4pWx15zbBcsUEaVzBVCucw9gSHHS0LvpeX4j2MX0t
         93UA==
X-Gm-Message-State: APuU4Z+v0nXLLTVkqa221/xMcq3HakUQtckqmlfgBZuZ9b0CXnemMjO3
	EeE339rafhGmAIzWXGDygQlPwSniylfrL24t+cP7XOf8u7Hdz/ZqRntvUnS8m9v0EknqUGNHPJQ
	uOMXW9aY=
X-Gm-Gg: AZFdTZd8iHeYFFDQcLmWNklWJmoNnpWuXaF9DuzUlWCchfj8BuUOsqnuE1g5iDes1eM
	gS/4dQoMj9rjF3/+ht4W/MTyCgeiqb9Szl0Ke05UuNn0T1ljMfyXhrByTrM6HBZE3LvMP8A4cZH
	NYiqZDiFrN5ovPvn3EjuSCkbEZVA+zWRWH/N4rQjDTWa72WTQUvUSXCXWJbV/lTev912PBfFd2G
	pryAqNglVbP4Ez+7gCjYmrONIJ+sEjEpRtyyBzAI55CavomamN71tWq7DNWi6pEVqNc9EmjHnGV
	iAAAZbH+JRXx0+35vwLF819Ylxlkf8fXpRR2dVhNNfF5XO4Xs164N4sSoJNc8LcKKx4fftRx51u
	VLAP7RxGlFDsl3Tjn4gBb1hPkJyfM3KWThsGQPZolZJx/ddAEcxQumnPDLj+cA6a6NKVueiPHeA
	QLcYE/p4G1shyLr2yKtSQJsO8Rlec1Gns0Bw+GYqni6LSCuHEZibczmnWz7EqDbqcXwfmHI6Xfa
	sU2OIEPHlDnfUPZ9WXNicrRWniYrJ1qO5PxqnlTlYIB4fwroz3SYC7xnrTx9F68DK/lMo3dyKv/
	tS+o4B+o84IFQZOlhjXGAX1IG+mfAxGOAWSwajPP8P+g+bolMMejAf4oSSaEiI848yOaioz89EU
	H+txpvR5PXWzJNsACRqSy856xHnb6lPAlR1wEYM1py9XBrYiBeTbIEC0=
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr609126335e9.11.1795953757153;
        Sun, 29 Nov 2026 04:02:37 -0800 (PST)
Received: from LeavOa-P3591.cs-robotics.com (bzq-79-177-131-204.red.bezeqint.net. [79.177.131.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm947769255e9.3.2026.11.29.04.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:02:36 -0800 (PST)
From: Leav Oz-Ari <leav.oz-ari@getfabric.com>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Leav Oz-Ari <leav.oz-ari@getfabric.com>
Subject: [PATCH wireless-next 1/2] wifi: wlcore: don't report -128 dBm for frames without RSSI
Date: Sun, 29 Nov 2026 14:02:30 +0200
Message-ID: <20261129120231.255314-2-leav.oz-ari@getfabric.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129120231.255314-1-leav.oz-ari@getfabric.com>
References: <20261129120231.255314-1-leav.oz-ari@getfabric.com>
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

Some RX descriptors from the FW have an RSSI level of 0.
wl1271_rx_status() always sets the sign bit, so these frames are
reported as -128 dBm and end up in the station's last signal, its
signal average, and BSS entries built from received frames. Before the
commit below they were reported as 0 dBm.

Set RX_FLAG_NO_SIGNAL_VAL for them instead.

Found while testing the following commit, which makes mac80211 report
the last RX signal right after association: on WL1807MOD
(FW 8.9.1.0.2), signal_poll returned -128 in 10 of 14 reconnects
without this patch, and in none with it.

An AI assistant (Claude) helped analyse the code and draft this patch.

Fixes: 5d6af28a2d24 ("wlcore: add antenna diversity reading")
Signed-off-by: Leav Oz-Ari <leav.oz-ari@getfabric.com>
---
 drivers/net/wireless/ti/wlcore/rx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ti/wlcore/rx.c b/drivers/net/wireless/ti/wlcore/rx.c
index 4d6f5a047..95c7c00b5 100644
--- a/drivers/net/wireless/ti/wlcore/rx.c
+++ b/drivers/net/wireless/ti/wlcore/rx.c
@@ -69,6 +69,10 @@ static void wl1271_rx_status(struct wl1271 *wl,
 	status->signal = ((desc->rssi & RSSI_LEVEL_BITMASK) | BIT(7));
 	status->antenna = ((desc->rssi & ANT_DIVERSITY_BITMASK) >> 7);
 
+	/* some frames carry no RSSI; don't report them as -128 dBm */
+	if (!(desc->rssi & RSSI_LEVEL_BITMASK))
+		status->flag |= RX_FLAG_NO_SIGNAL_VAL;
+
 	/*
 	 * FIXME: In wl1251, the SNR should be divided by two.  In wl1271 we
 	 * need to divide by two for now, but TI has been discussing about
-- 
2.53.0

