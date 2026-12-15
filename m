Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355265;
	b=WCHvuUiqX15CHmTjyC68KgJb98AXMKbdCmjZoTrZ5M8jk6NjanUslYviK9eH5cZ91Js9
	 7Y3bvU5omviViqq/lR3xSKBq9R/YPIXD+sevqOX6y99RrVkSHKwim8qBEIZCfBKEy9qJ0
	 lPL1IG5hHyxjSxQoOlrg53zy/xaGBY1yI730kchqxebjsCdzs3Nx1L5Ij1p8i8IHnekOh
	 INlpW+tKuCWFC35v/SgFi7t3bZv5jeq+eNTYNfS00JCICSqlKrdVbo3ldE35o95FxO3fW
	 yb5SHtZDhmP4JJMVmbPhD1ga+O0660Tj48Ap6ybRip5YJUe53Vsyz6Fm9lRqoXNyzIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AlB/+61jF3K6sZevLUHYjgxOJ1hvWVsAYvBMKwh2o4E=;
	b=WqHG4PMQtZPeKLWImWrJLnQTOLW+3v64a4YhPgTgLLLeXDAZHR9+llvQ6VUXfBL8DL32
	 RBvscYMbW0dXPOPMZrzwvSj8q5eHdE42Z5DLKV7jAzqjSBTF4xOfVCZZFoKoJLudHh79G
	 ZvzoBWkRedVRIpUmdNCoxv3A7ZoYGI8lxXQtnd1EqilvwMyQl13tODH4afGjaczEh5Br7
	 PNcYravGFe9tcwmUj13qeTIOfe7lEx/7d4lhUQNyb7fhdg9OiCkoLmwHoHvZjwnVLMPsI
	 THAvfl+2APHELl5klRAM9vejS8bZtB+Pkp45LSJeHF9Obga6HlXTk30zD114dd00PsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jjdev.com;
	spf=none smtp.mailfrom=jjdev.com;
	dkim=pass header.d=jjdev-com.20260707.gappssmtp.com header.i=@jjdev-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lwMNxdiY;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10642606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 17:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10642606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jjdev.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=jjdev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jjdev-com.20260707.gappssmtp.com header.i=@jjdev-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lwMNxdiY
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1816687c88.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 09:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jjdev-com.20260707.gappssmtp.com; s=20260707; t=1797355264; x=1797960064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AlB/+61jF3K6sZevLUHYjgxOJ1hvWVsAYvBMKwh2o4E=;
        b=lwMNxdiYDSPZgKj+lTc6AcayIWtDM+QLofXk5tje8LIFCL5DG26iNRfd//e2qF8ewG
         QCeYLjXRPJ9UXIXAxm8n/pY6xo0+hJ5f5RPYRks9rP4BOG195zgtbB+lykIZM7oRZ6hH
         IzyNCbfC0kUdlBeU+86lEvOSC8lfoUrixEkcr1ZSSRxEXqjzgSYcy4zKfWXHqYyiqt0Y
         mcw6+Xw+2fXLtJj0qymEjGtYqdEIwcRev2nJ9xhLLVDOfyZhCmvY0goP1gvI8k1KoHgV
         j1dXBsTSJ2eo7mA2ycIStoda1dEWk7crKMK4vb4xf1jYD1cfIjkzAPycZztprZS9gIj4
         ybYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355264; x=1797960064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlB/+61jF3K6sZevLUHYjgxOJ1hvWVsAYvBMKwh2o4E=;
        b=UBbAp5aUEAdRFXJBsFwyxX4xh+mZoXncpSDJDHnxwhseScbw42dB1CFlb5NRaeW0IC
         wNHMGt9739gcCJseTCZezAH+wJExIvPeoeAxo+hnflCnn7XuEZFAO35zXcVcX7SFbk2n
         6hdGpUxM1yiWMiybbFu9FURRAORuRux81LFDEqZrotbWP1v7H/T77gpXdWNMKWPsKrEG
         E2JT9+wtb+N4sjMp5O5cPn9iKVKjiy04KResYE6hVl7HpWVRzqpyw85igZHuYShFJ2xu
         8hE9sALU6GaBa5TMXmjhzaVzbdBpkCNhuOJpIiy9tTQRZ22YB79UiritNjEOYaBTBJlm
         jy9g==
X-Gm-Message-State: AB4q+uEZ73p1Un7lGlLiRZCZjjiCZ1koYFC15HONUFdiTCAn8rZkkDxb
	ocbC+g6RSQY3PVyOjuARuhnvSaQODaYG2eJmCBTfkqnlHy1Px9/XjarBgztSKpWWluhiBgXquaR
	eHPrnn9up
X-Gm-Gg: AZFdTZdTEh/HA+bVBUDv2SIZz0dJTweo75b+RX3q1MARoIuPMnsIvMDNbixnqVb+BqM
	rR4lWk9ED6cTLaqjFoPZGM0olQC64k3Z4WIvJz+Tu+4PTS/awvksMRcf0Z3leK9/EpHydLZu/GP
	zkgiNfuue1JeNoovWY+N0UmtXt3lkLE1VczNXAYGM+ZTSEJUcmnSVyizqpVXNjw5J6BdWwyq6/z
	dzPzpJEGE4qkuG7j42xAuDNZpRI4HcdDxbBDnJtamx/E+u0YIcTrVubWEmqauZ2q6PuMqJmY5Xt
	rRd3WL4vB2EOdJJCF7lbceVRRb+KKSCrZa/FxzvjbVIr7I6Tsd1Wr/eOiAi3bhvVAeMa1VL211p
	lIN4kX2DLAqtLPJcS2AbSlCMsy3xsOJZdziLg+OUXJ/NtbWcNgK0ygXIEr0WuPcwBHySE7PtIuE
	8AMlbpixVtu8RkPeGtzzXtY957lLaxWaVllZH/NIr9pjBds+rSIf6c5r3560i3VUOOfaGriR0By
	53n8Hf5cOhlbYr+KZ6S/LJM/hW+zJalqItgQoTAy67LRytLgAs92GMmiRgmiwMb6h7oPhtce3/r
	w0Gc/2Fr3Z8nr7dQpLfMSMt/QAtxxSlF5+s5ylYZG4pBrkRIOqguee5WG/tWY/1MdSOJWayt3Pk
	HlIVOXIhkjUcEWurbx0aaG0Wc
X-Received: by 2002:a05:7022:3b89:b0:1b6:2693:9d52 with SMTP id a92af1059eb24-1b85c47ad8emr138119c88.15.1797355263830;
        Tue, 15 Dec 2026 09:21:03 -0800 (PST)
Received: from jjbox.local.ftr ([47.151.9.201])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm5104667c88.2.2026.12.15.09.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:21:03 -0800 (PST)
From: John de la Garza <john@jjdev.com>
To: linux-wireless@vger.kernel.org
Cc: lachlan.hodges@morsemicro.com,
	John de la Garza <john@jjdev.com>
Subject: [PATCH wireless-next v2] wifi: zd1211rw: register the link LED as an LED class device
Date: Tue, 15 Dec 2026 09:20:24 -0800
Message-ID: <20261215172024.3121900-1-john@jjdev.com>
X-Mailer: git-send-email 2.56.1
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

There is no way to turn off the link LED on ZD1211 devices.

Register it as an LED class device, so it can be controlled through
/sys/class/leds/zd1211rw-phyN::link/brightness:

  0 - off
  1 - on
  2 - shows link status (default)

Signed-off-by: John de la Garza <john@jjdev.com>
---
V1 -> V2: Use an LED class device instead of a module parameter.

v1: https://lore.kernel.org/r/20261207003914.68815-1-john@jjdev.com

 drivers/net/wireless/zydas/zd1211rw/Kconfig   |  5 +++
 drivers/net/wireless/zydas/zd1211rw/zd_chip.c | 11 ++++++
 drivers/net/wireless/zydas/zd1211rw/zd_chip.h |  1 +
 drivers/net/wireless/zydas/zd1211rw/zd_mac.c  | 38 +++++++++++++++++++
 drivers/net/wireless/zydas/zd1211rw/zd_mac.h  | 24 ++++++++++++
 drivers/net/wireless/zydas/zd1211rw/zd_usb.c  |  6 +++
 6 files changed, 85 insertions(+)

diff --git a/drivers/net/wireless/zydas/zd1211rw/Kconfig b/drivers/net/wireless/zydas/zd1211rw/Kconfig
index f9da8c0685d4..f98521e9f6bd 100644
--- a/drivers/net/wireless/zydas/zd1211rw/Kconfig
+++ b/drivers/net/wireless/zydas/zd1211rw/Kconfig
@@ -10,6 +10,11 @@ config ZD1211RW
 	  Device firmware is required alongside this driver. You can download
 	  the firmware distribution from http://sf.net/projects/zd1211/files/
 
+config ZD1211RW_LEDS
+	bool
+	depends on ZD1211RW && (LEDS_CLASS = y || LEDS_CLASS = ZD1211RW)
+	default y
+
 config ZD1211RW_DEBUG
 	bool "ZyDAS ZD1211 debugging"
 	depends on ZD1211RW
diff --git a/drivers/net/wireless/zydas/zd1211rw/zd_chip.c b/drivers/net/wireless/zydas/zd1211rw/zd_chip.c
index 3bb51dc8d035..747501da6310 100644
--- a/drivers/net/wireless/zydas/zd1211rw/zd_chip.c
+++ b/drivers/net/wireless/zydas/zd1211rw/zd_chip.c
@@ -1312,8 +1312,14 @@ int zd_chip_control_leds(struct zd_chip *chip, enum led_status status)
 		[1] = { CR_LED },
 	};
 	u16 other_led;
+	unsigned int brightness;
 
 	mutex_lock(&chip->mutex);
+	brightness = zd_mac_led_brightness(zd_chip_to_mac(chip));
+	if (brightness == LED_OFF)
+		status = ZD_LED_OFF;
+	else if (brightness == LED_ON)
+		status = ZD_LED_ON;
 	r = zd_ioread16v_locked(chip, v, (const zd_addr_t *)a, ARRAY_SIZE(a));
 	if (r)
 		goto out;
@@ -1339,6 +1345,11 @@ int zd_chip_control_leds(struct zd_chip *chip, enum led_status status)
 		ioreqs[1].value = v[1] & ~other_led;
 		ioreqs[1].value |= chip->link_led;
 		break;
+	case ZD_LED_ON:
+		ioreqs[0].value = FW_LINK_OFF;
+		ioreqs[1].value = v[1] & ~other_led;
+		ioreqs[1].value |= chip->link_led;
+		break;
 	default:
 		r = -EINVAL;
 		goto out;
diff --git a/drivers/net/wireless/zydas/zd1211rw/zd_chip.h b/drivers/net/wireless/zydas/zd1211rw/zd_chip.h
index 70a1548eb48b..56b14bdcf628 100644
--- a/drivers/net/wireless/zydas/zd1211rw/zd_chip.h
+++ b/drivers/net/wireless/zydas/zd1211rw/zd_chip.h
@@ -918,6 +918,7 @@ enum led_status {
 	ZD_LED_OFF = 0,
 	ZD_LED_SCANNING = 1,
 	ZD_LED_ASSOCIATED = 2,
+	ZD_LED_ON = 3,
 };
 
 int zd_chip_control_leds(struct zd_chip *chip, enum led_status status);
diff --git a/drivers/net/wireless/zydas/zd1211rw/zd_mac.c b/drivers/net/wireless/zydas/zd1211rw/zd_mac.c
index 03948f0b4628..8c4ac2fa190e 100644
--- a/drivers/net/wireless/zydas/zd1211rw/zd_mac.c
+++ b/drivers/net/wireless/zydas/zd1211rw/zd_mac.c
@@ -1538,6 +1538,44 @@ static void housekeeping_enable(struct zd_mac *mac)
 			   0);
 }
 
+#ifdef CONFIG_ZD1211RW_LEDS
+static int zd_led_set(struct led_classdev *led_cdev,
+		      enum led_brightness brightness)
+{
+	struct zd_mac *mac =
+		container_of(led_cdev, struct zd_mac, housekeeping.led);
+	int r;
+
+	/* link_led_handler() picks this up on its next run. */
+	if (brightness == ZD_HW_LED_CONTROL)
+		return 0;
+
+	r = zd_chip_control_leds(&mac->chip,
+				 brightness ? ZD_LED_ON : ZD_LED_OFF);
+	return r == -EWOULDBLOCK ? 0 : r;
+}
+
+int zd_mac_led_register(struct zd_mac *mac)
+{
+	struct housekeeping *hk = &mac->housekeeping;
+
+	snprintf(hk->led_name, sizeof(hk->led_name), "zd1211rw-%s::link",
+		 wiphy_name(mac->hw->wiphy));
+	hk->led.name = hk->led_name;
+	hk->led.max_brightness = ZD_HW_LED_CONTROL;
+	hk->led.brightness = ZD_HW_LED_CONTROL;
+	hk->led.brightness_set_blocking = zd_led_set;
+	hk->led.flags = LED_HW_PLUGGABLE;
+
+	return led_classdev_register(zd_mac_dev(mac), &hk->led);
+}
+
+void zd_mac_led_unregister(struct zd_mac *mac)
+{
+	led_classdev_unregister(&mac->housekeeping.led);
+}
+#endif
+
 static void housekeeping_disable(struct zd_mac *mac)
 {
 	dev_dbg_f(zd_mac_dev(mac), "\n");
diff --git a/drivers/net/wireless/zydas/zd1211rw/zd_mac.h b/drivers/net/wireless/zydas/zd1211rw/zd_mac.h
index 053748a474ec..291f880ef0d0 100644
--- a/drivers/net/wireless/zydas/zd1211rw/zd_mac.h
+++ b/drivers/net/wireless/zydas/zd1211rw/zd_mac.h
@@ -9,6 +9,7 @@
 #define _ZD_MAC_H
 
 #include <linux/kernel.h>
+#include <linux/leds.h>
 #include <net/mac80211.h>
 
 #include "zd_chip.h"
@@ -148,6 +149,10 @@ enum mac_flags {
 
 struct housekeeping {
 	struct delayed_work link_led_work;
+#ifdef CONFIG_ZD1211RW_LEDS
+	struct led_classdev led;
+	char led_name[32];
+#endif
 };
 
 struct beacon {
@@ -298,6 +303,25 @@ void zd_mac_clear(struct zd_mac *mac);
 int zd_mac_preinit_hw(struct ieee80211_hw *hw);
 int zd_mac_init_hw(struct ieee80211_hw *hw);
 
+#define ZD_HW_LED_CONTROL	2
+
+#ifdef CONFIG_ZD1211RW_LEDS
+int zd_mac_led_register(struct zd_mac *mac);
+void zd_mac_led_unregister(struct zd_mac *mac);
+
+static inline unsigned int zd_mac_led_brightness(struct zd_mac *mac)
+{
+	return READ_ONCE(mac->housekeeping.led.brightness);
+}
+#else
+static inline int zd_mac_led_register(struct zd_mac *mac) { return 0; }
+static inline void zd_mac_led_unregister(struct zd_mac *mac) {}
+static inline unsigned int zd_mac_led_brightness(struct zd_mac *mac)
+{
+	return ZD_HW_LED_CONTROL;
+}
+#endif
+
 int zd_mac_rx(struct ieee80211_hw *hw, const u8 *buffer, unsigned int length);
 void zd_mac_tx_failed(struct urb *urb);
 void zd_mac_tx_to_dev(struct sk_buff *skb, int error);
diff --git a/drivers/net/wireless/zydas/zd1211rw/zd_usb.c b/drivers/net/wireless/zydas/zd1211rw/zd_usb.c
index 98102c663434..f19c5439efdb 100644
--- a/drivers/net/wireless/zydas/zd1211rw/zd_usb.c
+++ b/drivers/net/wireless/zydas/zd1211rw/zd_usb.c
@@ -1400,6 +1400,10 @@ static int probe(struct usb_interface *intf, const struct usb_device_id *id)
 		goto error;
 	}
 
+	r = zd_mac_led_register(zd_hw_mac(hw));
+	if (r)
+		dev_warn(&intf->dev, "couldn't register led: %d\n", r);
+
 	r = ieee80211_register_hw(hw);
 	if (r) {
 		dev_dbg_f(&intf->dev,
@@ -1413,6 +1417,7 @@ static int probe(struct usb_interface *intf, const struct usb_device_id *id)
 error:
 	usb_reset_device(interface_to_usbdev(intf));
 	if (hw) {
+		zd_mac_led_unregister(zd_hw_mac(hw));
 		zd_mac_clear(zd_hw_mac(hw));
 		ieee80211_free_hw(hw);
 	}
@@ -1435,6 +1440,7 @@ static void disconnect(struct usb_interface *intf)
 
 	dev_dbg_f(zd_usb_dev(usb), "\n");
 
+	zd_mac_led_unregister(mac);
 	ieee80211_unregister_hw(hw);
 
 	/* Just in case something has gone wrong! */
-- 
2.56.1

