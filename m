Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368583;
	b=V/komm6NoTyioO/kb7qvdzUpUVNeas+rYr0RK+zWh81w7wNdWABJYr5z79hZ6t4J7gGd
	 i+qy5aVwFMnXLj6lklvcq3UTgVXNrFK3RSwV5OqKTSjn9SNGcVYLlSagzYOphJ4f/PsUm
	 LJXuSw2Rj8OCMmscn8j4nYwQipx3L9g2IxFj7S2w8JPfm4tfem+oFtzkFHGlsI56zXJ0Y
	 AXMH5zMNF8vNQmGXweL1N8s5gA6nHdkaAZ8egGFRSmJZqa6OTm4AGaZBgO23PAQQtDNpe
	 nCDv5Gyh/eiKOsuFv9WgMGuboMMQd25MbkzPK3j/VPJ3RBxzgliBBzpEX060Xg0iCew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RJacFeT4x7CYzTQYOxDzouOm8JZM6PrisYK7yRBNQwo=;
	b=jjBqu0QI2tTYwVpEJvjkCgQ6MBf1Avo31VZ8l9j3NWUXgD2yRkMPiyGfsU+Liimx3l+3
	 1XtPy8p50d+u0Wgns/neFHW8kIN/x8Oamvrr9jNApHhbbJWIxewW9tZlJJ0FGB0M3Bv5A
	 AxRBSZGa8t2qChUsGgmcxUstpMrSVpWGkKfvVwXd26ecKRKxXKL3qnSAQGcox+Mja6ire
	 TWsNjR65FYxIjFgXV14ll9zL4saxqbVsdVkjq5kc4jkl0Z0EKwXxdFcY+lay5c37mDzcw
	 Yb18Os1QF2YoIeWd7E8Yp4+E/Imh3ffrUyypdL+Lq9lMUp4Sh0f7kkazye6oCT4R4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dHnYJFw/";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227FB606A337
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227FB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHnYJFw/
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1020776f8f.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368577; x=1797973377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJacFeT4x7CYzTQYOxDzouOm8JZM6PrisYK7yRBNQwo=;
        b=dHnYJFw/qoIPNQ5hkWpFXArZmiXgRn+E7TkoJuPgvBkA6EDpIE1Uox472oe57n01BV
         0yZfValfFvx8zEJhhrw9ViW72TMbXRmyYnlBsSZr4bCSEU5ppHuZcbn0Y04o+cw8i3E7
         tny8dSLihLCRYvfAZ1tqs26eyFy7aBFOdMS+XZb160fFFfGRQ7XFIIyCcXAFVnwsgnsx
         rYAvT65dvSSupEkss3iDcFcfSVmrADhT6yyhhKJOPquOmBCGX+/MJIa6nUq6Vv24OZEH
         AoklCiC6+vtrbWxKSPnlkhdbRu6Os1Obv2vUS5QXr5Frz/mN2TQMK/kRbN1D5hJvBevT
         Otzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368577; x=1797973377;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJacFeT4x7CYzTQYOxDzouOm8JZM6PrisYK7yRBNQwo=;
        b=cGPvbRcbrIfxqs8eWHEVrdnCjuCfnrhBGwsTZpBubUeq3a8BC1ItWrSB0qha+y/K3u
         /9oY2aBc/2aUivf1/8q+yDMj895UZ9t1xhp3/c4iV8Bfip0EAIztkNOoL9sWet41eh1J
         kox4nOo5ed3OhUA2Wj681lX7/dA1FFXqWwsxSApAmMl76bJu8AuOmWr0zd5vTUKLRkhi
         xGE8ZdmortGYaRR91NuoWM1jTLuqia5ji1ClSjuVk7s+3kZk1N4gF7z7iy5rBA6kZpYD
         Iap9k+4XDcPYnS5F6U8rmGAIKVppYAztATVfK+b5o/0h1wrcuwiRTLjELDnUAJf78BQF
         kQ3w==
X-Gm-Message-State: AB4q+uEAKtUGQf0rHEnmaYKdBqLgRAyNdvABDGjpwJmk6KIwj3uj7dqN
	LBVr7N8nCpZLZZBdIhny0mPHCyHqRBcCrIbUiuWzJAY5FfFU26b7jSRqFapjZw==
X-Gm-Gg: AZFdTZfsh5s6d4XovSvNV4dRlLnDl6Vraf2qnfFpG1IEj3CAeQVuEQa5wWndVa/dblK
	1ogg9j2CGa6Zw8B7VqlM2+iY0E7PtHrJPuOeFngb7X38CY/S0U6iznk1zH7sTB1vR5fKgKxE/fv
	lTwlqR5R7Xm0+kjmUAsMBkT8uVh/nHg9AO7Ge8qYRDFf3ivyG3yjccKmo2IUwLUIraO7X7OIGJa
	5T5oAlkJcRJSiXjnS1o8u8VSqWv91SiKbpWZljfXjECJBnNFpAdUpDt5k4n4hB9CgPNcPfyGg39
	TNyGZduyj3uHyokfsxGZgi7RWCETNmmQ1w6ncYrrQz4a43eClchHU9NZ7pG2kPVaMjrH2M3aC+V
	b+pnKXyvU25XVQrACEvrdoxqkQXWX76F8SfLEFTLsJr/uxT6oAz6svZq0vPp2OnAj2O0BvOx2CZ
	RNc03uNCcYy93KYsgLkDRl1pTTTEU2WITW1tp0Pydi01qyJrjt54C7pOX+sojHCWrTalnXwCM/Q
	w8Wus/tVq0296M6lgvvWmP4G7c52Q3tbzbjSu3IrQE9p8xSL68VpD2B85YL0beaaTUiEYU7LEup
	OqpnQflyP1u1ll5ZtzYejQl0wwvqMuCYlgZJ
X-Received: by 2002:a05:6000:2086:b0:4e3:326d:105f with SMTP id ffacd0b85a97d-4ea7f94d18emr151487f8f.24.1797368577522;
        Tue, 15 Dec 2026 13:02:57 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm801766f8f.48.2026.12.15.13.02.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:02:57 -0800 (PST)
Message-ID: <7c621101-9659-4acd-89c4-4fb026b89f60@gmail.com>
Date: Tue, 15 Dec 2026 23:02:55 +0200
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
Subject: [PATCH rtw-next v2 2/5] wifi: rtw88: wow: Add firmware status check
 for 8051 chips
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Content-Language: en-US
In-Reply-To: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

This is necessary to support Wowlan with the 8051 chips. They use a
different register to check if Wowlan got enabled successfully.

Tested with magic packet and disconnection with RTL8821AE, RTL8812AE,
and RTL8811AU.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
v2:
 - Create BIT_WOW_ENABLED
---
 drivers/net/wireless/realtek/rtw88/reg.h |  2 ++
 drivers/net/wireless/realtek/rtw88/wow.c | 27 +++++++++++++++++++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index fc717ff603e3..7be5320b4106 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -574,6 +574,8 @@
 #define BIT_RFMOD_80M		BIT(8)
 #define BIT_RFMOD_40M		BIT(7)
 #define REG_WMAC_TRXPTCL_CTL_H	0x066C
+#define REG_WOW_CTRL		0x0690
+#define BIT_WOW_ENABLED		BIT(1)
 #define REG_WKFMCAM_CMD		0x0698
 #define BIT_WKFCAM_POLLING_V1	BIT(31)
 #define BIT_WKFCAM_CLR_V1	BIT(30)
diff --git a/drivers/net/wireless/realtek/rtw88/wow.c b/drivers/net/wireless/realtek/rtw88/wow.c
index 9de9144e7e04..7d5070d6b56c 100644
--- a/drivers/net/wireless/realtek/rtw88/wow.c
+++ b/drivers/net/wireless/realtek/rtw88/wow.c
@@ -309,7 +309,7 @@ static void rtw_wow_rx_dma_start(struct rtw_dev *rtwdev)
 	rtw_write32_clr(rtwdev, REG_RXPKT_NUM, BIT_RW_RELEASE);
 }
 
-static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
+static int __rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
 {
 	int ret;
 	u8 check;
@@ -342,6 +342,31 @@ static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
 	return -EBUSY;
 }
 
+static int __rtw_wow_check_fw_status_legacy(struct rtw_dev *rtwdev, bool wow_enable)
+{
+	u8 status;
+	int ret;
+
+	ret = read_poll_timeout(rtw_read8_mask, status, status == wow_enable,
+				20000, 500000, false,
+				rtwdev, REG_WOW_CTRL, BIT_WOW_ENABLED);
+	if (ret) {
+		rtw_err(rtwdev, "failed to check wow status %s\n",
+			wow_enable ? "enabled" : "disabled");
+		return -EBUSY;
+	}
+
+	return 0;
+}
+
+static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
+{
+	if (rtw_chip_wcpu_3081(rtwdev))
+		return __rtw_wow_check_fw_status(rtwdev, wow_enable);
+
+	return __rtw_wow_check_fw_status_legacy(rtwdev, wow_enable);
+}
+
 static void rtw_wow_fw_security_type_iter(struct ieee80211_hw *hw,
 					  struct ieee80211_vif *vif,
 					  struct ieee80211_sta *sta,
-- 
2.56.1

