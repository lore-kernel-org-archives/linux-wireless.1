Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405162;
	b=E+5QhPGeJdfnRdxTC0Bl5jU7v7oTWbZSEEY1FPa0hsuzmnQ5+JsA4ltN45389PrDwL6A
	 gFG3CTyUlCBUlrmMFi+KdjMcHuXStovJzZHej4XJw/3VcAH8FCY7nCLSMxjwlN/Cxiz9B
	 NgKW2uogKJpvb9UoMgibEYoeibi+xblsVfPNIpWqLsQGZjSlMYRj0Vqg+w5QFPyZHkYvW
	 dtnd0Jw/g7vQC5aR04YWHDxwZmD62rv6XALacwdh3NUoKAFa9/Tk5gLva8FVkHiLXEdBR
	 0JMtHTrwvJzm0x5WOQ4i8NbwWAlkjP1UVnBHdPZcgn+J9Whu7rMwrc2CfJfRoKE5RCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ti9x33ZxkccJuPNMn/wst8qgmVNyWST5yBLRll5OmYo=;
	b=rwdphi0Lgdk60Iz/CNhatVf72wH5x0sc54xa0gDsI3DEwghB3VreGVtJT40YrQVBrHSe
	 3pK45Ccxv0kwvrhFVYuIdb5heSBzUQOfKmHXsWiMztt2OPnNlCgmDxgUBoOUZY4oTMBJr
	 50tVGLT48I8B1/0Yl4vEtGxF0TL+T0S4wvM8lYlCMUWF98lSeh6EeFPUbxj/tjRAvUWU6
	 4v11w4uUUWvtHZrowy+a+tmJ09dfcUujb0MaaKN7Oyihv/E/xlHoYF94EseBsL6+SvuFs
	 DZsZfmyhrLlDWL/86TFOM/ZS7DNfnd0WAfxqP5nyo2AZCUER7GRSGWA+WZDLcIshzeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl3Ycm8w;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7F4606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 20:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl3Ycm8w
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3c33b8374ceso29627111fa.3
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 12:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798405160; x=1799009960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ti9x33ZxkccJuPNMn/wst8qgmVNyWST5yBLRll5OmYo=;
        b=xl3Ycm8wUe/i+ZsGLOXIRBzc4lZJkjtWKCT297/AVYDWLvpwOVp6aTYI++QcVGReII
         LB0Tb+3FbOkr+M1olKIgUHeqbK67zVUVOGU4+Ww4ACZaYYmPrzVqdtFGmQmnkY9grrBu
         fbGz6p7UKr9E8gDn20X6mYy0mnmEfw2CbCaCeIL8M/ToDAOvfThj0IX+CXCWPsH6WYiM
         W8MAlfGwLdNB9o4iRstFJ3UBS7eyoGnQbwQgF+z2EU2mhIUzpb6sVHWVcS5jS/LB/Km6
         bQ5sg9g3eUxCQiuP0N+X6XqYGM8mhDNn+z0GatzG1819EGr7pIzZvFxvW+Vy5tnVbMNJ
         4iFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405160; x=1799009960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ti9x33ZxkccJuPNMn/wst8qgmVNyWST5yBLRll5OmYo=;
        b=tax2nf03NAzHXX+vHbV7pKLpw+nkZezVzAHLAXA+C8twWv9dS6gWpEBuHPVh9LdYPS
         RBuDjJLQ1SUhenZBpw+6ovNbzY8RC647ohlGO0EJB+fx2gojJ1oOiZNLqJ43bu8hgheA
         Q9Y9MiAleQTSOIH+jJ1y2i0swSmeAcueLdKs9bsGwCh45fwDUBxg7tTPeXzhHt8m1bWx
         f3evLNDHzakdBn0bJ7fnn5M7mRgVj2MWer88OqAgHQOHnCvbW6fHXiBX3FaDwGIq4LIg
         Sz1XTw+BwT4op/GGkLUBDcddauPpzJFcDIRLRQj15nPB9Ifuww0ctkTiNwRJl6K0NiLD
         zK2Q==
X-Gm-Message-State: AB4q+uGB/9hFukTAYW0/rWvXLIIyGQlrUT8tzm6rTGz6ipyEGYVr6Kzi
	ZrN2I9ni4PAqmY0PS9IETvNICF8gvBeboOWihmMnCsSgWYzkdYFWaNGswPmE8bMD
X-Gm-Gg: AZFdTZfn0DP1HlQDiJUV62qBteokA497IZNe5U+jBNVaeBxGxNYK+34ufuRe+O8Nh7z
	gsY+Ioji5VTep/K1k9I9ZYfgjrrQ6qNXSA4673mjKAGkS5Anp1GXseL9CKwTPMuG8W9HsOjWcNe
	2nXP7lvnrXL8rrXfF5GoFnRwFQwYshWYtLRGYwFlduuvo8dzyDMbl4xMIQK/camcwZVpKMwFKgG
	bR0OhINpabUbdpvdPFkneXeyrqZa/7HKBwgq5dJgSLzQMzVEA4skVBiYU55+KlxQQmpaJn617wu
	RfeG9mMQmnQmSrjaEk9OMxlFMsnwjZOcxigsNkWIigq8ilcUvxYr6XKUs3FUUlnXy3Di5GgQCoJ
	6eVsUztSosgOhR8Z+BOPMvClch6NU3TZqGfm4tRU13y6qoRm95YzMIY2K4fMhK7IJR/qSUHWG3H
	1IluuN+cl0FGPcMSiytaCp2BIcA8y9TF70IRkoG48PStYpHehQ39ZeLBtW7rUYhINYzS3ztgsag
	ZMFmPpc8sqVpv+rzZ3hM8kxMQ9ccoa3UGnGp5i6enxMoJ9Cm9PjxdyrduP2B6tBr28Zp27zkYPM
	8hlFiKviPSpE+BQKnO4+uB7SSb9Gkyoo2sqy+UhDI+mzwfbeu3vOQayh1QGValMIVkoKFfjojdV
	lAR3J+hdO8vem
X-Received: by 2002:a05:6512:b85:b0:5c5:dfe4:fe6b with SMTP id 2adb3069b0e04-5c5dfe50056mr1397087e87.1.1798405159690;
        Sun, 27 Dec 2026 12:59:19 -0800 (PST)
Received: from NB-PW0860Z8.ptsecurity.ru ([185.169.100.78])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d8c3764fsm1963856e87.20.2026.12.27.12.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:59:19 -0800 (PST)
From: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtlwifi: rtl8192ee: read the frequency offset as a signed value
Date: Sun, 27 Dec 2026 23:59:16 +0300
Message-ID: <20261227205916.6023-1-i.t.akhmetshin@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

The PHY status reports the carrier frequency offset of each path as a
signed byte, but path_cfotail[] is declared as u8 and is widened to an int
without a cast to s8. A small negative offset therefore turns into a large
positive one: -3 (about -7 kHz) is read as 253 (about +617 kHz).

rtl92ee_dm_dynamic_atc_switch() trusts this value in station mode and moves
the crystal trim to its maximum, away from the frequency of the AP.

Cast the value to s8.

Found by reading the code. Tested on a router with an RTL8192EE
(big-endian MIPS, Linux 6.18) as a station, together with other rtlwifi
fixes: the connection is stable.

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
---
 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
index 658591b..9652da6 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
@@ -191,7 +191,7 @@ static void _rtl92ee_query_rxphystatus(struct ieee80211_hw *hw,
 		if (bpacket_match_bssid) {
 			for (i = RF90_PATH_A; i <= RF90_PATH_B; i++)
 				rtl_priv(hw)->dm.cfo_tail[i] =
-					(int)p_phystrpt->path_cfotail[i];
+					(s8)p_phystrpt->path_cfotail[i];
 
 			if (rtl_priv(hw)->dm.packet_count == 0xffffffff)
 				rtl_priv(hw)->dm.packet_count = 0;
