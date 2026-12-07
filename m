Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662038;
	b=RYNu/XxAfSwNAC9lXLm+Cs7vbtcvuT3nCw6rBDXnPpNtKKK2aDXnADeui8LtfX52gSYm
	 tsa8Wqtr1d3CUo5GLqqI2WqrID3MEdRX9dJva3BzHFMgRx2FvMjf6LgnCdFKKRk68Gqls
	 YWgy4C/Ajhrz9rCOyu7iDNg5/YuQWixAiYRkHQZtU76FzSYIopS6ZonD/PtwWKaRrYoGX
	 JRC5KyleWwLJZh6cH0VUJ3pGZA5ftPnzJRcLM4NlKdSmRTXAs2Y5S1imS68QOEP5GptgT
	 RKuxnGzDS+noZFTf2kUc3JVBv2TCcUIsUsRkTqR+g/FAeslkXPKn1OtwYnlbcH8gqmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jbw64D5vZ7n3fBC5HgQJE4p9xTGgQYk+K84L2+Xq98Y=;
	b=Kooghz0MAptexsb4cohkC90Z/zvdin3hgUXN11u81JLBIauVqppEH7cvUev4z0qiLfTT
	 wwsxpJ0s/gmyzYAl85EUOlmvEc1JjFAzPuk3agoyi2E2wr2msRFeeR0SCESskBXIvmHZ4
	 HgUIbgqsMEi4m7F1gpJx/okzez6jesYcRShhUKcEdGROS490/rj9A1tFrED9lTeouxUph
	 rU8Ea1lhvvVK+zuBG4zhyQ1XRwblXaQwZLYgj/Jk0FctMPZkhJJyE4c+gWifHroLWTd6U
	 GAy4OtmT8MHvYCIO8OeLRivoKW9wRSeYrHXGsdh+acaz07Py/WlFx6r9bGy2EdHu0Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnRLJRQh;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8FB606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 16:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnRLJRQh
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso30214195e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 08:47:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662036; x=1797266836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jbw64D5vZ7n3fBC5HgQJE4p9xTGgQYk+K84L2+Xq98Y=;
        b=XnRLJRQhzYCxhMWwGA7cf4ajhkeWD+AGVbgrnyLrgNq7KEPOQmpTNXHoUiDM9i0/h7
         ivz+cOeIq9xjOe1qAXiNznURM7ipO0TRaWbX5He4rp6rthsilTsoi7OAADEhtcsT/wRU
         VaIAUHIPNJEycqtLS6SD7HcAiV6F3RQ7TWnHNX8b5fIZJcQeJFBzg2YyqoJYK/QBkpwx
         xDkC0IsOooJ6PSImejUdWYEQIlQPmwUk3bdD8a9dXL+EMUKlPmfp60ZFtU5ZnE5NtinI
         ysptoX07rJcQ0tNwSCmzwiai5rm63XKJOp8HyAmpr5sz0OhObAZZNsjehFmcd9GJZWtT
         QOBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662036; x=1797266836;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jbw64D5vZ7n3fBC5HgQJE4p9xTGgQYk+K84L2+Xq98Y=;
        b=uGIOW0RN3JBsoItg4HM+CcCVCSF0g0i4YrfHD9W9TcJLGO5cRHZFDWUeAahmQrJDyU
         +gs7QIM5c20pvhuG3slm1Szp4fUGWOssKe14JbTyGY8pgGcTKaXa9kGlnAyH4rJV3NH2
         86oNVMooABJlUgYvplAb81XAxsJpTvZn6aqGgELoV5gAPe0qynGy1GShGE/EuphJcvfn
         Y9S/zXfU66QIMAo0lniV4VWGHhTwYg/iL5fSMdcaXjpMGlb7x5Cw1ZV9yoncXAHbJgYq
         wXUhnK7e2Lv5fsryv+ytwYKppFHLn32sg/GmLCwwTrcQ46obQJ7sdJAq+iZzHlsRi0jt
         5F0w==
X-Gm-Message-State: APuU4Z9wAQcVUbo58yGdN72r4NElmUZQFaTdO95A30ZVrGx8wGzsgG7s
	zGiZSC0Y61OmYRrm4URhlrzVrsSsRrE1unO68uKg3TeZOVyJb05GwoN2sad4GA==
X-Gm-Gg: AZFdTZcKFFTZmKbglo127d+ofRW9ngZaH79JRrTIYq/NzYBh7AGdZH/PrdsYhS4l+rq
	L4h6j2D+W2aWiz03VdYW8j5EL10V28anBwrsBAH0ZkrvMgTi1TSj20r64z6ZT2EDN4D/pyFIEXQ
	s4cAL1fNR/LaXdZRV1Z6Ia6RR/lJQOg2xDv5GmpCRchsiBRFUaUmIBWymnS4y5sO0/ZW8Xv94RS
	YVctopFMBVQbARvUs/bh/LbE1CK1WK326tm65a0xtD6lGI6Yw+H14t3MPpU1/+JmDm1SfzZAxEv
	fbTvgD/FLIdvvhMIgGzyiaoF4Gsf0oLZYSNof/TNc7v4C98Tj/u+V1Ag19e9ipmQSogrcE+729c
	apdyGpBdMhzY4fjBdWbEoInWbKKOd6YS39pk8kZtJALwp9EZb4MtAhXSl9UiG1xjPEsdGkzPsxT
	9DTvi496dn8OoBAFzNHzkeGM1hHsKRhZSIvMLW4g1YsxaI4yqp+oXUjhr+BWwn4gYpcuibdjEt0
	cLBw1LjtH2Uw8HBW5CYjj+zHnxtOeDvBGCxmadYMyQT0qxowNEW3/CpeEmt+qoa2ctBJs2FMrqZ
	MIkBPmRBzV/3+VmwAjo1tm7tYy/lz9Sz1RlMrQ==
X-Received: by 2002:a05:600c:628b:b0:4a1:811c:8078 with SMTP id 5b1f17b1804b1-4bbeb8e110amr225287915e9.26.1796662036399;
        Mon, 07 Dec 2026 08:47:16 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bae488sm1439915e9.4.2026.12.07.08.47.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 08:47:15 -0800 (PST)
Message-ID: <d53b0340-23ad-4085-981e-cc9c86105223@gmail.com>
Date: Mon, 7 Dec 2026 18:47:14 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: [PATCH rtw-next v2] wifi: rtw88: Print the logical efuse map for all
 chips
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Sometimes it's useful to see the raw bytes of the logical efuse map.

Some of the chips already have prints for this. Move them to a central
location in rtw_dump_logical_efuse_map().

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
v2:
 - Print the hex dump with KERN_DEBUG.
---
 drivers/net/wireless/realtek/rtw88/efuse.c    | 7 +++++++
 drivers/net/wireless/realtek/rtw88/rtw8723x.c | 3 ---
 drivers/net/wireless/realtek/rtw88/rtw8814a.c | 4 ----
 drivers/net/wireless/realtek/rtw88/rtw88xxa.c | 4 ----
 4 files changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/efuse.c b/drivers/net/wireless/realtek/rtw88/efuse.c
index 15c57203545b..b447f1e6e0ce 100644
--- a/drivers/net/wireless/realtek/rtw88/efuse.c
+++ b/drivers/net/wireless/realtek/rtw88/efuse.c
@@ -81,6 +81,13 @@ static int rtw_dump_logical_efuse_map(struct rtw_dev *rtwdev, u8 *phy_map,
 			phy_idx += 2;
 		}
 	}
+
+	if (rtw_dbg_is_enabled(rtwdev, RTW_DBG_EFUSE)) {
+		rtw_dbg(rtwdev, RTW_DBG_EFUSE, "EFUSE raw logical map:\n");
+		print_hex_dump(KERN_DEBUG, "", DUMP_PREFIX_OFFSET, 16, 1,
+			       log_map, logical_size, true);
+	}
+
 	return 0;
 }
 
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723x.c b/drivers/net/wireless/realtek/rtw88/rtw8723x.c
index 5dd306cb058e..b305be1fcebd 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8723x.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8723x.c
@@ -182,9 +182,6 @@ static void efuse_debug_dump(struct rtw_dev *rtwdev,
 	if (!rtw_dbg_is_enabled(rtwdev, RTW_DBG_EFUSE))
 		return;
 
-	rtw_dbg(rtwdev, RTW_DBG_EFUSE, "EFUSE raw logical map:\n");
-	print_hex_dump(KERN_DEBUG, "", DUMP_PREFIX_OFFSET, 16, 1,
-		       (u8 *)map, sizeof(struct rtw8723x_efuse), false);
 	rtw_dbg(rtwdev, RTW_DBG_EFUSE, "Parsed rtw8723x EFUSE data:\n");
 	DBG_EFUSE_VAL(rtwdev, map, rtl_id);
 	DBG_EFUSE_VAL(rtwdev, map, afe);
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8814a.c b/drivers/net/wireless/realtek/rtw88/rtw8814a.c
index 74c548cb5c1e..8e350580c263 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8814a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8814a.c
@@ -136,10 +136,6 @@ static int rtw8814a_read_efuse(struct rtw_dev *rtwdev, u8 *log_map, u8 *phy_map)
 	struct rtw8814a_efuse *map;
 	int i;
 
-	if (rtw_dbg_is_enabled(rtwdev, RTW_DBG_EFUSE))
-		print_hex_dump(KERN_INFO, "", DUMP_PREFIX_OFFSET, 16, 1,
-			       log_map, rtwdev->chip->log_efuse_size, true);
-
 	map = (struct rtw8814a_efuse *)log_map;
 
 	efuse->usb_mode_switch = u8_get_bits(map->usb_mode, BIT(4));
diff --git a/drivers/net/wireless/realtek/rtw88/rtw88xxa.c b/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
index 69582929f886..2aed9083836b 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
@@ -280,10 +280,6 @@ int rtw88xxa_read_efuse(struct rtw_dev *rtwdev, u8 *log_map, u8 *phy_map)
 	if (chip->id == RTW_CHIP_TYPE_8812A)
 		rtwdev->hal.cut_version += 1;
 
-	if (rtw_dbg_is_enabled(rtwdev, RTW_DBG_EFUSE))
-		print_hex_dump(KERN_INFO, "", DUMP_PREFIX_OFFSET, 16, 1,
-			       log_map, chip->log_efuse_size, true);
-
 	map = (struct rtw88xxa_efuse *)log_map;
 
 	efuse->rf_board_option = map->rf_board_option;
-- 
2.56.1

