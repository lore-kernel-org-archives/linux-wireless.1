Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458923;
	b=sMjaIcn6ax8bn8k/WD4wpS4lN8VSk2362wgXzegLmv+qj0pjeju0JpJoV9ArHtu7wu7+
	 1EjY/+xIc/1l9BEwBdTgcURlRTy4ZiYVZ1S3CEi5FvTPyG9OdIcd2QRq8ghRHjx+g5V3s
	 7Y+mEwwQT92OZqA+8rZrDfaiMSzhxDqJKit7p1XmoU2r9e3SiOIIIrvBHtFMw3qgagmZx
	 BOmTM97ztzxl8ZjjAdfDpCwZIybb/PftViiHYoNRjOZkVRFJ3T9rNk3JdXthtlXEanN45
	 S5TEv0rk0NqhMz29CtlUU70F2RryJtFABkTiEfhnkkTQT2VI0nHCuU4pWZFkw04aFvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wp78yqxosyTG2fkMmkqTZHUcIxWKB0HwCrZjt3QwgVs=;
	b=veNC5hdhIbTNgh0Bz9bR3vbjWOsKKw3z2wNuuHZaR63ZYzf1geQ5mJq/xD5RP1FC/elM
	 4wptnAweM/uaStTPWfSvE6ZFijybEP5CMmWxJnx7dEvgX0DbXYURMs/QlFv+BnKSoaq31
	 jTjTsRPvtMVHwS4Jb+lqd2XtYp30hRAWvZVx38ZzR3bd4B19rPXvZYRVh59yxse0Gg11a
	 8EX8ryTkgg1oR1+ZPf4I29GwJ+zA7HzmAzxOfxSM4Zo+gp1LYlwtNSUu4crVIw1ET+H28
	 eB9hTemr+5rWmQp5K1x5AMF8CinX/QlREkrHzh4Zfv7KbLoYObRd+4r2+bhd2F5HFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wz3uD19o;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E332606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 11:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E332606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wz3uD19o
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so44820605e9.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 03:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458921; x=1799063721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wp78yqxosyTG2fkMmkqTZHUcIxWKB0HwCrZjt3QwgVs=;
        b=Wz3uD19o9FHxr4pLhbg7qQ3OJ69vcB/1+qQrI0Vt41t5oMvDB5RsqcWsxUJbxyk9o9
         D3pKOwJbWsoLL4gu/LeyuuXoyjIoTJgcmGddCqpcT6h53sLTdzQkdqMLCPHuI4du6Dux
         x/n3zcxlOhI4famOkC36GrGRlQt4UNfnFrJYj6d/6Vnd80B4rSWrUnMuNvtdGCkeUiK+
         kuVqgk8OT4GUamF8MB0/ecDk1ice+0ndqjZzwLRga8u4jvbS671F0Xtd0H3KZwEiGl3Q
         wN4gG+MygnAtE1gyyQ/ZEdGuubCQzhUN2NQ7zmV/9iwnJX6aBDDY7/JhnQpRP8AdhlT0
         3U5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458921; x=1799063721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wp78yqxosyTG2fkMmkqTZHUcIxWKB0HwCrZjt3QwgVs=;
        b=lEO8+/i8+nS1hKRFLLbkQr0HmHFiSxLVsS1Hlt+8b54dAZ9oJLehzmLmO60ylhDgL6
         eZoVhwMdxCGjewh/GSfEqUvtIHxjtVQlB0v/ZeImKwwLDRBP5HUvGtoer453hEWeai4I
         gmX8LDAvJTER5eKH5gX+iIGE+O1DBHy32+iqrzInCCXEqLJxP0hEi3ZGsH0AdW1IPgQO
         sTasWRw/E9V4ali8j4DG7Tg6ukd2ifa4WbL+o4gsotJzAMDULNcW00FubPqbRPvJUAvL
         zwQ/5xA1eiQUH9HfPfABWHdxzCiW4AfExnY59DI366kbco1hmxTzYfSjOQs4Q/K8ivpr
         hMKw==
X-Gm-Message-State: AB4q+uFCYryxXVCN6HPDSWNxROoUpK1EaUtZENP8cF/6rUWBpWgWXpI4
	fHqzH5CluxkLs+pdIsX/DAoHrwswliTGtHlsMMd9zmK2ujExt2DkPvV8W+lGntsm
X-Gm-Gg: AZFdTZdz316odVnE5a/mPoqhv1096OpmX4UVzMEZEU9UHf/iQJtCXWIMT5fcSC/vs9o
	IZkerH+SKF+Kr7uRXXkKMPMqLdyz25sqjXWGJHzZylxsW0c3X7HK/QvcwVRlU6uJ2j31Ix9CzKl
	Vku0cVj6qEW96l1yaWwK3q51Lf66L9qa75RkDwkGmSoanhAg013eUVkzh29LJlVV3g8jGpQA91P
	eumgOmKTtUcEpxXk4M7id1OljMo7ZN86ByahEn8neDZAWn/e5R9h6ng+cnhPSGFh8y5geOj2wne
	njRIvm16WjToZkhiKLdLXrZK506nksQmGcCMEItEezrH2PvDCsb3onJZP/d/hlob6czlFy/xhAz
	V4e0qv7XQeGbbKNxOLhIz11OlrbgRcZioGT2o4MZXkrQETBChV5O3hanhHduiT9Nr0ZQFN1pKdl
	FmwqXKYa9e+Hv3QRmdzjMTg1DTWIX21iKy3Q8eIEPjDg17KTQzWRKNM0rpAv92PjEmMdCqMUNhA
	w14WIh84tnBL4tbWTwsxXjQ/RI+0K1Qsh/+6VjT8vHETirs+rkfeZI7rPgOvtg5f3Tt3faWsf3m
	BV5gARLPl9VorZQ4Wy0EA4ofZ+y0/Kw70FnWKTheUsjEdVIk9R+XnwP4g9+rhL3MbN/qvdaAG+f
	9KYgwG/f/H53P
X-Received: by 2002:a05:600c:3e0e:b0:4bd:d23e:5aa3 with SMTP id 5b1f17b1804b1-4bdd23e5ed3mr298962505e9.15.1798458921310;
        Mon, 28 Dec 2026 03:55:21 -0800 (PST)
Received: from localhost ([185.169.100.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm490808365e9.1.2026.12.28.03.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:55:20 -0800 (PST)
From: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 rtw-next] wifi: rtlwifi: rtl8192ee: read the frequency offset as a signed value
Date: Mon, 28 Dec 2026 14:55:17 +0300
Message-ID: <20261228115517.667-1-i.t.akhmetshin@gmail.com>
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
signed byte, but path_cfotail[] is declared as u8. A small negative offset
therefore turns into a large positive one: -3 (about -7 kHz) is read as 253
(about +617 kHz).

rtl92ee_dm_dynamic_atc_switch() trusts this value in station mode and moves
the crystal trim to its maximum, away from the frequency of the AP.

Declare path_cfotail[] as s8, as rtl8723be does. Change rtl8188ee too to
keep the drivers consistent; it does not read the field.

Found by reading the code.

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
---
v2:
 - change the type of path_cfotail[] to s8 instead of a cast, in rtl8188ee
   too (Ping-Ke)
 - drop the Assisted-by tag (Ping-Ke)

v1 gives the same value and was tested on a router with an RTL8192EE
(big-endian MIPS, Linux 6.18) as a station, together with other rtlwifi
fixes: the connection is stable. v2 is only compile-tested.

v1: https://lore.kernel.org/linux-wireless/20261227205916.6023-1-i.t.akhmetshin@gmail.com/

 drivers/net/wireless/realtek/rtlwifi/rtl8188ee/trx.h | 2 +-
 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8188ee/trx.h b/drivers/net/wireless/realtek/rtlwifi/rtl8188ee/trx.h
index aae654b..0517bf5 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8188ee/trx.h
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8188ee/trx.h
@@ -568,7 +568,7 @@ struct phy_status_rpt {
 	u8	cck_rpt_b_ofdm_cfosho_b;
 	u8	rsvd_1;/* ch_corr_msb; */
 	u8	noise_power_db_msb;
-	u8	path_cfotail[2];
+	s8	path_cfotail[2];
 	u8	pcts_mask[2];
 	u8	stream_rxevm[2];
 	u8	path_rxsnr[2];
diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
index 4c6cf4f..2f070a7 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
@@ -504,7 +504,7 @@ struct phy_status_rpt {
 	u8 cck_rpt_b_ofdm_cfosho_b;
 	u8 rsvd_1;
 	u8 noise_power_db_msb;
-	u8 path_cfotail[2];
+	s8 path_cfotail[2];
 	u8 pcts_mask[2];
 	u8 stream_rxevm[2];
 	u8 path_rxsnr[2];
