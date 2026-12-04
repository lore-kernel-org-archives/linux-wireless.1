Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421534;
	b=bNhm29iSuhOzC5tRKP4OJKrwTxvZwO2QJTrh1++0At4fN6wxDv1Vm0dyZOYqk/jXuBzy
	 WtGDMGCeSofKqd8HfaeLaN2ExpP/s9sHbHn2vyQi22Tk8BQ/ZcGtOYUK5kUcyBaLoSMyG
	 cHmjbZA7RKk7jvtnU3/8VQ8Ctl9k3vZJwR8jeltZYlDZ4D4iI2sF4BQj67ORVrCO2UP00
	 2Rnhr7EhhdfuFN+2FPG6alW1bxfR+zppSCN+hpzCQBgsau23agCoPp/NSuhWj0TkpD7BI
	 367/VhEgc6KbVpt8aJzkHF3JyfdHTAYmHBaBMnkiSJB6Rck9TOxtYa1yRARpftM1l4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=OJXjILBxlcOgjkCE2PQ9lkV/E6/1WxSueG8FN/aICBk=;
	b=KB8JZLQQ+CH3iszokpKjJKZWK5Ka6CZFOYhppZONZ7+kw5ywW0cJUfsEYd5wNX82s6f0
	 L8x7TG5O0eMOT03uQhWXqbk3iXmz9sWXfNLiL+OKfWoiJ/odl3BgTBGKh4TQ/5o8l23dI
	 X9nkFkWY3u2legj83AmDy5zhLGpK/6aff5s99ldWRDKExVstB6x1e+Ki8jbJMKe/akGMH
	 OAWJ+UU/6O0MNrOos5Ze1FhBlQw9RYWIkFXMYYcXSlzdTzTa+4/us3xnjJeBnRnGEarSt
	 yuavhSpx9hf6+cWXsZJKiXOIn0uMpSBJYwC3/FUgMYq9XzWuCV4Kz4xsZ5SIkH8hBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5JIvgCr;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA470606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 21:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA470606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5JIvgCr
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1225365f8f.0
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 13:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796421532; x=1797026332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OJXjILBxlcOgjkCE2PQ9lkV/E6/1WxSueG8FN/aICBk=;
        b=K5JIvgCrD8rkWqcT+nwetXxrXhg0CUc18ZEAORSY8TlcqoUtBUIeSTvhyBJFyZfaqa
         wZQ2gm24tyLiYL2Olkx9o3ivz0QFJ/iVoPJUljeTIDgwQGuQ8mhkjkPqKSmJ2ucjQwqB
         dkP2P/xj9z7JlYNRgK6iReMsODF/p06nqexEVHuMEnjKjNZQAg4rZKqcNPEQ+gkqNSnB
         iG9oS0FtIiOT0NOgRsvdGMVu+2ibk9DX5vWP1l+ia5tEslzLdHa0yTcH+W9LrwnlZR05
         cOkithBdLVtbdX4MR1kheCzGhOdrnHNjTpHfXx4dnWey4+YU0gmes6XZGG4y0Y9EnjKZ
         N4Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421532; x=1797026332;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJXjILBxlcOgjkCE2PQ9lkV/E6/1WxSueG8FN/aICBk=;
        b=BhM2ORZKF7kRisRvmBZJJrYoqFQZVb2FPfeECTfZVw5G0V8TW5He1mgfSk8g0j3hE4
         aDRn3Wph4Kk1SUCR6kxVAD+RwL48/U4k3k7nNVW5At4YwWDIFT6wPmIIEBsqafdR6Ciy
         NYxsPpeAp0TMbRTkT1BsSRkHh3SkM80Gfk8OFQ12e28BJ/Z8w4KjealqmmqoXCts4JAs
         o+4JyKBllWaU0W6Cu9jR6sSLsWKt79G1HQAPeSbv/TJfVj7/kPNealx2atvc5LUJIpQy
         s0ClTHssJ+H7Pb+2NdW88fG2RC7uID3cPa/2J7UOI+uvgxPaIfapHlzJ41qppnn72jjr
         v3Yg==
X-Gm-Message-State: AB4q+uE45fzzhQrRN1DLHqD8yHQgWKmdOIXvfxovxlooniNYYScDl8Jd
	sdrRLsoCHlYi2Cxzrubw8nvJERMdbTjZFHWZtW0PXkF31MPFq0wBzHP66wfZ1g==
X-Gm-Gg: AZFdTZcYJ1tRYdKGIioFbx6O8i0RLa13vSJ8zoC9AQ0YBqUjTD6oEmiMYmlAHuPYfqn
	kKG7obYPROX5CRAcP9uOQzNYpBxy5h51Duv6KSiBMIns+v7YbNm6X62yGJptTfKMTYaNwf9F9tg
	9yjcIMZpxrAvk6zvUlMZcAcWFAD9EIERp497y5sSi3xQKh6p2rzrfCQ04JNoBTl3jCfkZQS6zIa
	3IXdxushEzP16MRSHV0+1zuGg/ymMA2Q2Zqk27Ksi7WtQRH3kFtsPcbO7EPhpyhQ9ELFOlvjXWG
	WwCr3Urz9ujTyg1/jgQtnHJEI2JO2yhIAqnbWivT10ah/Z8ygvfdtyG9y20lDDvSiUNJrI+sV55
	2gmnm+AjZ1x9fp16pDwebUCZUi3qL7Pe45w6ybm2fu05oQkJzSaDIndmaJ3H0K9GNn2MSIIskok
	HbXAY1mi3o0BlK5affykjIZ2Wpg1YziqHUIT7zOkCI928ZgB1aUB074nZ7vVNiZAfx9641K3gbr
	zAcKuu9HM60nyJprCmfbXfcPJu+D789zHbrAA5yJ4XF7LPbxyzL7JmDc23sy1JH79ksL5FjY9wU
	l6tIeA9vlKwdqskXlSV4N9//P2+TxrVty9/x
X-Received: by 2002:a05:6000:45d3:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4d1e291e120mr4520240f8f.6.1796421532075;
        Fri, 04 Dec 2026 13:58:52 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm7844218f8f.35.2026.12.04.13.58.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:58:50 -0800 (PST)
Message-ID: <f7775613-a4cf-49cf-9395-5c548d93d9c4@gmail.com>
Date: Fri, 4 Dec 2026 23:58:49 +0200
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
Subject: [PATCH rtw-next] wifi: rtw88: Print the logical efuse map for all
 chips
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Sometimes it's useful to see the raw bytes of the logical efuse map.

Some of the chips already have prints for this. Move them to a central
location in rtw_dump_logical_efuse_map().

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/efuse.c    | 7 +++++++
 drivers/net/wireless/realtek/rtw88/rtw8723x.c | 3 ---
 drivers/net/wireless/realtek/rtw88/rtw8814a.c | 4 ----
 drivers/net/wireless/realtek/rtw88/rtw88xxa.c | 4 ----
 4 files changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/efuse.c b/drivers/net/wireless/realtek/rtw88/efuse.c
index 15c57203545b..82ed72e10fe6 100644
--- a/drivers/net/wireless/realtek/rtw88/efuse.c
+++ b/drivers/net/wireless/realtek/rtw88/efuse.c
@@ -81,6 +81,13 @@ static int rtw_dump_logical_efuse_map(struct rtw_dev *rtwdev, u8 *phy_map,
 			phy_idx += 2;
 		}
 	}
+
+	if (rtw_dbg_is_enabled(rtwdev, RTW_DBG_EFUSE)) {
+		rtw_dbg(rtwdev, RTW_DBG_EFUSE, "EFUSE raw logical map:\n");
+		print_hex_dump(KERN_INFO, "", DUMP_PREFIX_OFFSET, 16, 1,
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

