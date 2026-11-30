Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032254;
	b=rbHT33s0uuCf7RSZUt4DXQPO232LCyzB8uBg6uaXqXmTO7Q1lt8xOHl/oAy9cizCpycz
	 JiO9ybfIKTaFCPaRXFO1ywQWIUf0e8OHoWSxOe/8FXJzr3XD/o8ecUv5aXpMEjmExtgbi
	 ZMEyKDQuhoSeUooOwo8JC+Fz73RkdBZybHrwGlsBYiEfe59AIdNf/gNgKQjK/e1ZXCQ5t
	 HBtWZgZdfv8qttCzma1YGPX82wgx+5VQyfxM0w0wjaIzjlUlZHjp8dWIpGLPaIreSHOPL
	 Aw0uET22G6TIOrKY+Hhdgqmzkma5rgL7XqC2NLb8H6iS6km6uBZSSL4ohe19FtO9G5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2V5zfqjwu845ceQR+iRFwqwDNx1JmxUZwd7jjLEONPI=;
	b=ScgoT/OQISrV/TruqQcsiQeEdMZy5yVags2kMRs9bkZZpWUtrad3pwOPlpqp3fJbHSkq
	 lO31kExBtetgxbVMpPvkoItvRn6HK+mnYPN2DVfoc9StKMe43s4QLtqB/4/WCjjds+bIP
	 hjSIArsTlfJUBxnIQ2eIMV4NDs/bpr+TCRuZrj0SS2mmOSlsMxayBfRde/3AtiJ89XMKj
	 OCWGjAEAg1UwEIoNNNpUyriTcALudY35HJDw779kcCDz2bokUsZdbaeH4qGzpC+oPkZ/N
	 vv61lxymiHKuJf8h5NhQrKQNg9ccGS1Po5a0PJW97CQD+77CfJYNm5Nthg1/fNT9Quw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUmi4LDJ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A579C60A2625
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A579C60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUmi4LDJ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so83161945e9.3
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032252; x=1796637052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2V5zfqjwu845ceQR+iRFwqwDNx1JmxUZwd7jjLEONPI=;
        b=JUmi4LDJ2Pu4bjDgvXyJ9tBGDjX8jU7wjSOOds+2lIsAG5QuqYg7t9F5ofNxFCvM5B
         3lggbbMzgVgCE63UGOUIEl7c5MVCfnXLpImE/f8Kf9RMdJ4shKoxvdIwjZ704l4JHWCk
         wFAgem4CRs7qgfJ1SJwHqkATzFKeajWh/TK7HaJAniBMesawQdAXHrSigBiypffZ58fu
         +oQaNy81uI/MX1Nybk9zG3PvewcwiKww8xLuWdqK/mBpeqIb4egWB/9p42VlCh06s9q4
         frWuZg1PiHNmDNjXzJyRElGHomKKS5Xhe/4W9Mn52FNWUKBjRM+bMq4qe6OXCEX29NVh
         M7+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032252; x=1796637052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2V5zfqjwu845ceQR+iRFwqwDNx1JmxUZwd7jjLEONPI=;
        b=z8sGlDPZyEJsftVTk+HPf+BnnuPg3ViT2UbWnDG0M2VsUwSUyrsjLKv1RPSupeBdIc
         SUcQBDwINoJ4da35spVbaVMIryhQMI3BV5pLSoTXq08SIX5NBxDT16fGrmOdMVrV6I/7
         bQt/uyvrLtnjFLbywHFuPQRq86yijMG/hcNa9DN4PqVHYmQecGnZbB66TwoFbjIsHskH
         KhqVL7Abmos+GYR84x3NWjTiohD5ICBC/KjDLtRmd8flb+H9ccPUnoVk0cypoGRojmVt
         LQvfxuOEBStjtjD2PzPqDpX+uLWOheiiWPWpt+NKKfldCnYJeBc8N/junClRnZDc4Tw/
         apDg==
X-Gm-Message-State: APuU4Z/i0lj2La59mbI0VqmJ8ijnXbGvXL/stZLatIqafNVV3Ue5Q3gC
	ZZfB1B8XqbpCR+foLoh9vtd19YjO47tbFyHJOgSWglUQKUFDBDL+Us6COC9R0hly
X-Gm-Gg: AZFdTZf36EwT8zf5M17aWy5el4V3dGmGOCfc2GgY+g1YXqWvGwS6ChoZYi6cE+jvnz2
	pPZrsrXfeCOWMIiRlGZajpkSCLMcFku/B/LmGnsiwvzZq9it2ATfsTyJhYdiEhIDrKn+EjqSHcq
	KZw8gsL9HV0cgBosGiHBJhtof0kXcPnOwDDGE9xAOsQky37lt/kIC49hG2SUVQBfoK0Z98xzM/T
	1an3rJVnMvXwU7khwsmvfP8jw5MOMSw43f3waobdsuF9AwDJYTH4l/r6vCJOb+ZYc1kGtZamxOl
	ENArDyTjkgExMhwueROgu7OxYfJMFagCTn7ELTzOYVJtZiSJ4ww2sMakoKuUVaNRaW371b7gNmF
	B3f86p+AfWByoSdbzi4AuhxK/BDEZ5K93C6vKstW0Jr9TIdPoA/PhD8eWMLAQ90hmki5ele6nkl
	CuFuCyoe4gq+vsYwaQEwLZHNUIBL9Ln3SfLtKJZa7qNXXVf3b7hy1aSxqYsNK9fm5FgAk24jK3s
	qtxpnJ7HuYvY+gBcIrK9R7xtpPkTp1xaf/aEcaL4f1p6LQMDsnLEG5tCspurpmGKxGs5g5SNZLz
	/ETMqXaOIZTm1snTCoRrj+uWTDLGtY1T2Gyk6XLReCgmMUWeTvyIzRaGlvJw2VfUTMPCPfKEYjB
	kkRMrj1sdRByBi244IniOUvbntIYn8rhSnt4YxOEhcXQvouP2EQeWH2jtMGiqIs2Gbr8wJ0E8FM
	SUl4fbMB8eG+mAFJHjK7hboLdAd36FnI4EJAifb/9swpvIoWumPiwh
X-Received: by 2002:a05:600c:83c3:b0:4a1:7e77:c382 with SMTP id 5b1f17b1804b1-4bb8880ad68mr648501385e9.5.1796032251900;
        Mon, 30 Nov 2026 01:50:51 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm59591566f8f.34.2026.11.30.01.50.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:50:51 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH ath-next 9/9] wifi: ath6kl: add QCA6006 USB ID
Date: Mon, 30 Nov 2026 10:50:42 +0100
Message-ID: <20261130095042.41330-10-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
References: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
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

The QCA6006 is an AR6006 hw1.1 on USB with the ID 0cf3:9372. It is the
third radio of the Xiaomi AIoT AC2350 router and its second 2.4 GHz
radio. Qualcomm's ath6kl-3.5 driver lists the same ID. Also declare
the AR6006 firmware and board data files and name the AR6006 in the
Kconfig help.

It comes last in the series, so no bisect point binds the driver to
the chip before the MAC address and band handling exist.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
The series ran on OpenWrt 25.12 (backports 6.18.55) on that router.
Station mode joined a WPA2 network and got a DHCP lease, and AP mode
associated a WPA2 client with unicast data both ways.

 drivers/net/wireless/ath/ath6kl/Kconfig | 4 ++--
 drivers/net/wireless/ath/ath6kl/usb.c   | 3 +++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/Kconfig b/drivers/net/wireless/ath/ath6kl/Kconfig
index cd96cf8d9..e68beb00f 100644
--- a/drivers/net/wireless/ath/ath6kl/Kconfig
+++ b/drivers/net/wireless/ath/ath6kl/Kconfig
@@ -4,7 +4,7 @@ config ATH6KL
 	depends on CFG80211
 	help
 	  This module adds core support for wireless adapters based on
-	  Atheros AR6003 and AR6004 chipsets. You still need separate
+	  Atheros AR6003, AR6004 and AR6006 chipsets. You still need separate
 	  bus drivers for USB and SDIO to be able to use real devices.
 
 	  If you choose to build it as a module, it will be called
@@ -28,7 +28,7 @@ config ATH6KL_USB
 	depends on USB
 	help
 	  This module adds support for wireless adapters based on
-	  Atheros AR6004 chipset and chipsets based on it running over
+	  Atheros AR6004 and AR6006 chipsets running over
 	  USB. If you choose to build it as a module, it will be
 	  called ath6kl_usb.
 
diff --git a/drivers/net/wireless/ath/ath6kl/usb.c b/drivers/net/wireless/ath/ath6kl/usb.c
index 2f08dba57..7b6520985 100644
--- a/drivers/net/wireless/ath/ath6kl/usb.c
+++ b/drivers/net/wireless/ath/ath6kl/usb.c
@@ -1217,6 +1217,7 @@ static int ath6kl_usb_pm_resume(struct usb_interface *interface)
 static const struct usb_device_id ath6kl_usb_ids[] = {
 	{USB_DEVICE(0x0cf3, 0x9375)},
 	{USB_DEVICE(0x0cf3, 0x9374)},
+	{USB_DEVICE(0x0cf3, 0x9372)},
 	{USB_DEVICE(0x04da, 0x390d)},
 	{ /* Terminating entry */ },
 };
@@ -1251,3 +1252,5 @@ MODULE_FIRMWARE(AR6004_HW_1_2_DEFAULT_BOARD_DATA_FILE);
 MODULE_FIRMWARE(AR6004_HW_1_3_FW_DIR "/" AR6004_HW_1_3_FIRMWARE_FILE);
 MODULE_FIRMWARE(AR6004_HW_1_3_BOARD_DATA_FILE);
 MODULE_FIRMWARE(AR6004_HW_1_3_DEFAULT_BOARD_DATA_FILE);
+MODULE_FIRMWARE(AR6006_HW_1_1_FW_DIR "/" AR6006_HW_1_1_FIRMWARE_FILE);
+MODULE_FIRMWARE(AR6006_HW_1_1_BOARD_DATA_FILE);
-- 
2.54.0 (Apple Git-157)

