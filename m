Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796503449;
	b=LhJnfYZUACZHJ366bYQ5iMG/+gtI6F/JRBfqw5/zBEF8Od4frNQkzyqD0xjfxUhALmuD
	 m/D0/2+Y4vOhnWj7ClBNfiyJY/G0SckxE9HQjvuK04ClLKA52RgwFHH8LgvyF9ia+NjpV
	 m0YVliwr1j+Iiav0DfIVxQdayWzNNaZUYtZ+eoTZ0bRA64FUy114dNWoHVLult+wC7Qhe
	 +X0z/YOp0AgtvQAP3mtu4GlCWzSttnhmgPcmD9h4gOrhHTY7ISolqlrUhnS8FSV99ospU
	 ri/WdSZq2Rt1i44ftsKk0QXORq10Tv0grIrZ/bb/ZpAVw6POTiE0q7NM7Sl8KFho2UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CiQKo1Lyyvi7tfJdi+xkBStneymU9UBsHrr6M+qSKaY=;
	b=YqJOf4oVcYEVNRvhMqk4ZxKL1zG7oyAv6SMC6iN+uR+qFKxP+tQOuykyfzAgSezILqzW
	 ZZTabv36+Wib4NhJR2R9FAIKHEicLiWBAz9+DhaZcx2+kPxpgimbISC1h4YEF/nPLwEzp
	 jwl7eoUzwZ0yAP68BuIlIIunPFlcGE/5Zgeu3fdp4p8+UfegjSki76N4jbih4+XztKiCu
	 1+JQBTerbpU23WkP4FXOQft5JRLcCj0EWiK1jKqSCVLb7X7UhZlb1ZWHeKmk2wIxw9h1G
	 YQVnaE8iC92I3EkeQi8lXOEpKT7EktNyr/Xh1jkGJIPq/czDW+WuWqd05tOHM0fUidg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyoW7oQh;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FA5606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 20:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyoW7oQh
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1321386f8f.3
        for <linux-wireless@vger.kernel.org>; Sat, 05 Dec 2026 12:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503447; x=1797108247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CiQKo1Lyyvi7tfJdi+xkBStneymU9UBsHrr6M+qSKaY=;
        b=hyoW7oQhNVed/oRNWwiAYZIapBKYLXpjtnmYgOSfoQBUNiw5IV8sP6pk4SPJdgSLLT
         O1PKyEm2Kwe9UscmIMD4MAIqk795KsFN1uVoexbpZmVfjzhh01KTnmJKYSx6LXJn3K2H
         ol7V3+7C7HTIhHaaNirl/YO3vnBTxxVmQpO++8F1ZKKh4kaLWNaBCvek/YPF+U0YBDwR
         ISsSysr+PAn62onrdNxj74UEMcwBDOHxNAZQ9rFM57vV/O4tngSq7Tf8JjBfX27e26Su
         OpsGy8c62MTwkS8r7DEdWy6MM1G40uzNr+SP8Vrn2dMbzkuYMmiOyJVF+3U7sRMcLkko
         PTtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503447; x=1797108247;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CiQKo1Lyyvi7tfJdi+xkBStneymU9UBsHrr6M+qSKaY=;
        b=KEAivjQYVwPXg2l97kSVZuPBWu8mZnM8EQfUgtuhhRffU/txuCktVaohjz5F10kqk5
         L1guKbVvp8W7NiLVIYknDZgNXKih7ZaPx2zaHoIEPr/YCilI/SUtZkzRRxy4OEE6WPlR
         sW62Xy4XL1p7JCsWDBs0nylmZly5aLw3dUQmoXlDCAlcXgfFV5lpTIhOt7uEUF1kulDM
         gywkeJm3fSZQBQLqcp4oSw99Yh5Ue/oJ6qs62oc1NcrnSkMUJ2GBknVq+pLvLAbaSg1Q
         4r+qV06swdglAkfDsQQ91NKZk0oU+ifcwHxqvWBTEIyPOrff6NmV4M9gEmhtUTD3wR6b
         +yDQ==
X-Gm-Message-State: AB4q+uFOr0kh/KWa/70YLTR/cYAETLcRi9om00jR/ltTeBn7kraoW4Fq
	PEnDk7XvkHgOllOBLVhCXIf8GomDm4/MReD8pm/AkTgOPjWj3K95TygisUoXPCJI4m4=
X-Gm-Gg: AZFdTZdqVaFkkon74/h0Lsm7GjdTv+8WjDADd+6hRakMjhiBk7pfCyjmCs8h9QZG4lA
	UoXm/fz93cf0v3VzL1htZZ8z4HY4tYIoPITPM7BVDqCD58/0rMr8ZCtu5LosV7KWrAMQzt+RHS1
	QKBYnw/CTK6OFYgWhQrA92ETLIPfU3JAENH4KSVfjF1ZC4/qidwapnqkJA0dBxI2GR3SRQv87kp
	kuQnzcxS41oStKWyqop2q6JSAlWBtQix2LfV5fZOo44UgiYpI48SDpBNl/d+MACbAmf6ARlBEA3
	c8vVtYJ2ZY5De/gFt4ac2kjwhYQ0QAUcr/VnF3dJsUT5dDcuvD++Fzu5zqw8RBeLihFP/1WwkSD
	M4aUMU+OJpmloUsLpUDWJdgslJMZQPOIUlW/j4vTxJqaMSe3aKUhQiR43ux1zwKAiESMfOkkc7S
	ryzp9Jt6p3+Wpzr3sizoucyA3tet84mF5v2YkLP4tXYRkR+ZYkvyP+IfOS5QP2bZm8ou6BL9ahl
	cVFRtygKcyE+bzXJh25DGwgoTSYzhs3QLh6EbvW9gOvrb1AhKCQhx/BsgPpo6EGxtQ9Bx9JyXBO
	m4gHlDIJ/wEAAMz+EG/u9t0znl8=
X-Received: by 2002:a05:6000:25c2:b0:4d1:41c0:23ad with SMTP id ffacd0b85a97d-4d1ea4b3934mr14077894f8f.24.1796503447069;
        Sat, 05 Dec 2026 12:44:07 -0800 (PST)
Received: from stargate ([2a04:6ec0:243:2560:fc9a:eebf:118a:6197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm13400736f8f.29.2026.12.05.12.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 12:44:06 -0800 (PST)
From: =?UTF-8?q?Sebastian=20M=C3=BCller?= <thxgiving@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com,
	shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	linux-mediatek@lists.infradead.org,
	=?UTF-8?q?Sebastian=20M=C3=BCller?= <thxgiving@gmail.com>
Subject: [PATCH mt76] wifi: mt76: mt7996: register LEDs for the other bands
Date: Sat,  5 Dec 2026 21:44:04 +0100
Message-ID: <20261205204404.3717178-1-thxgiving@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The LED controller of MT7996 has one channel per band
(MT_LED_CTRL(band), MT_LED_EN(band), MT_LED_TX_BLINK(band)), and
boards like the Banana Pi BE14 card wire one LED per band.
Since the switch to a single multi-radio wiphy only band0 gets a LED
class device (mt76-phyN). The LEDs of band1 and band2 keep the
firmware default and cannot be controlled.

Move the register programming of mt7996_led_set_config() into
__mt7996_led_set_config(dev, band, ...) and register one LED class
device for each additional band, named after its frequency band
(mt76-phyN-5g, mt76-phyN-6g). They use the throughput trigger of the
wiphy by default and can be controlled from userspace like the band0
LED.

Tested on a Banana Pi BPI-R4 with the BE14 (MT7996) card, on the
mt76 version of OpenWrt 25.12: each of the three LEDs
(2.4/5/6 GHz) can be switched individually.

Signed-off-by: Sebastian Müller <thxgiving@gmail.com>
---
 mt7996/init.c   | 124 +++++++++++++++++++++++++++++++++++++++++-------
 mt7996/mt7996.h |   9 ++++
 2 files changed, 116 insertions(+), 17 deletions(-)

diff --git a/mt7996/init.c b/mt7996/init.c
index 4638bbc..8bf38b3 100644
--- a/mt7996/init.c
+++ b/mt7996/init.c
@@ -288,26 +288,21 @@ static int mt7996_thermal_init(struct mt7996_phy *phy)
 	return 0;
 }
 
-static void mt7996_led_set_config(struct led_classdev *led_cdev,
-				  u8 delay_on, u8 delay_off)
+static void __mt7996_led_set_config(struct mt7996_dev *dev, u8 band,
+				    bool al, u8 delay_on, u8 delay_off)
 {
-	struct mt7996_dev *dev;
-	struct mt76_phy *mphy;
 	u32 val;
 
-	mphy = container_of(led_cdev, struct mt76_phy, leds.cdev);
-	dev = container_of(mphy->dev, struct mt7996_dev, mt76);
-
 	/* select TX blink mode, 2: only data frames */
-	mt76_rmw_field(dev, MT_TMAC_TCR0(mphy->band_idx), MT_TMAC_TCR0_TX_BLINK, 2);
+	mt76_rmw_field(dev, MT_TMAC_TCR0(band), MT_TMAC_TCR0_TX_BLINK, 2);
 
 	/* enable LED */
-	mt76_wr(dev, MT_LED_EN(mphy->band_idx), 1);
+	mt76_wr(dev, MT_LED_EN(band), 1);
 
 	/* set LED Tx blink on/off time */
 	val = FIELD_PREP(MT_LED_TX_BLINK_ON_MASK, delay_on) |
 	      FIELD_PREP(MT_LED_TX_BLINK_OFF_MASK, delay_off);
-	mt76_wr(dev, MT_LED_TX_BLINK(mphy->band_idx), val);
+	mt76_wr(dev, MT_LED_TX_BLINK(band), val);
 
 	/* turn LED off */
 	if (delay_off == 0xff && delay_on == 0x0) {
@@ -315,26 +310,39 @@ static void mt7996_led_set_config(struct led_classdev *led_cdev,
 	} else {
 		/* control LED */
 		val = MT_LED_CTRL_BLINK_MODE | MT_LED_CTRL_KICK;
-		if (mphy->band_idx == MT_BAND1)
+		if (band == MT_BAND1)
 			val |= MT_LED_CTRL_BLINK_BAND_SEL;
 	}
 
-	if (mphy->leds.al)
+	if (al)
 		val |= MT_LED_CTRL_POLARITY;
 
-	mt76_wr(dev, MT_LED_CTRL(mphy->band_idx), val);
-	mt76_clear(dev, MT_LED_CTRL(mphy->band_idx), MT_LED_CTRL_KICK);
+	mt76_wr(dev, MT_LED_CTRL(band), val);
+	mt76_clear(dev, MT_LED_CTRL(band), MT_LED_CTRL_KICK);
+}
+
+static void mt7996_led_set_config(struct led_classdev *led_cdev,
+				  u8 delay_on, u8 delay_off)
+{
+	struct mt7996_dev *dev;
+	struct mt76_phy *mphy;
+
+	mphy = container_of(led_cdev, struct mt76_phy, leds.cdev);
+	dev = container_of(mphy->dev, struct mt7996_dev, mt76);
+
+	__mt7996_led_set_config(dev, mphy->band_idx, mphy->leds.al,
+				delay_on, delay_off);
 }
 
+#define HW_TICK		10
+#define TO_HW_TICK(_t)	(((_t) > HW_TICK) ? ((_t) / HW_TICK) : HW_TICK)
+
 static int mt7996_led_set_blink(struct led_classdev *led_cdev,
 				unsigned long *delay_on,
 				unsigned long *delay_off)
 {
 	u16 delta_on = 0, delta_off = 0;
 
-#define HW_TICK		10
-#define TO_HW_TICK(_t)	(((_t) > HW_TICK) ? ((_t) / HW_TICK) : HW_TICK)
-
 	if (*delay_on)
 		delta_on = TO_HW_TICK(*delay_on);
 	if (*delay_off)
@@ -354,6 +362,85 @@ static void mt7996_led_set_brightness(struct led_classdev *led_cdev,
 		mt7996_led_set_config(led_cdev, 0xff, 0);
 }
 
+static int mt7996_band_led_set_blink(struct led_classdev *led_cdev,
+				     unsigned long *delay_on,
+				     unsigned long *delay_off)
+{
+	struct mt7996_band_led *led =
+		container_of(led_cdev, struct mt7996_band_led, cdev);
+	u16 delta_on = 0, delta_off = 0;
+
+	if (*delay_on)
+		delta_on = TO_HW_TICK(*delay_on);
+	if (*delay_off)
+		delta_off = TO_HW_TICK(*delay_off);
+
+	__mt7996_led_set_config(led->dev, led->band, led->dev->mphy.leds.al,
+				delta_on, delta_off);
+
+	return 0;
+}
+
+static void mt7996_band_led_set_brightness(struct led_classdev *led_cdev,
+					   enum led_brightness brightness)
+{
+	struct mt7996_band_led *led =
+		container_of(led_cdev, struct mt7996_band_led, cdev);
+	bool al = led->dev->mphy.leds.al;
+
+	if (!brightness)
+		__mt7996_led_set_config(led->dev, led->band, al, 0, 0xff);
+	else
+		__mt7996_led_set_config(led->dev, led->band, al, 0xff, 0);
+}
+
+static void mt7996_band_leds_register(struct mt7996_dev *dev)
+{
+	int i;
+
+	if (!IS_ENABLED(CONFIG_MT76_LEDS) ||
+	    !dev->mphy.leds.cdev.brightness_set)
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(dev->band_leds); i++) {
+		struct mt7996_band_led *led = &dev->band_leds[i];
+		struct mt7996_phy *phy = __mt7996_phy(dev, MT_BAND1 + i);
+		const char *sfx;
+
+		if (!phy)
+			continue;
+
+		if (phy->mt76->cap.has_6ghz)
+			sfx = "6g";
+		else if (phy->mt76->cap.has_5ghz)
+			sfx = "5g";
+		else
+			sfx = "2g";
+
+		led->dev = dev;
+		led->band = MT_BAND1 + i;
+		snprintf(led->name, sizeof(led->name), "%s-%s",
+			 dev->mphy.leds.name, sfx);
+		led->cdev.name = led->name;
+		led->cdev.brightness_set = mt7996_band_led_set_brightness;
+		led->cdev.blink_set = mt7996_band_led_set_blink;
+		led->cdev.default_trigger = dev->mphy.leds.cdev.default_trigger;
+
+		dev_info(dev->mt76.dev, "registering led '%s'\n", led->name);
+		if (led_classdev_register(dev->mt76.dev, &led->cdev))
+			led->cdev.dev = NULL;
+	}
+}
+
+static void mt7996_band_leds_unregister(struct mt7996_dev *dev)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(dev->band_leds); i++)
+		if (dev->band_leds[i].cdev.dev)
+			led_classdev_unregister(&dev->band_leds[i].cdev);
+}
+
 static void __mt7996_init_txpower(struct mt7996_phy *phy,
 				  struct ieee80211_supported_band *sband)
 {
@@ -1817,6 +1904,8 @@ int mt7996_register_device(struct mt7996_dev *dev)
 	mt7996_for_each_phy(dev, phy)
 		mt7996_thermal_init(phy);
 
+	mt7996_band_leds_register(dev);
+
 	ieee80211_queue_work(mt76_hw(dev), &dev->init_work);
 
 	mt7996_set_hw_init_done(dev, true);
@@ -1850,6 +1939,7 @@ void mt7996_unregister_device(struct mt7996_dev *dev)
 	mt7996_unregister_phy(mt7996_phy2(dev));
 	mt7996_unregister_thermal(&dev->phy);
 	mt7996_coredump_unregister(dev);
+	mt7996_band_leds_unregister(dev);
 	mt76_unregister_device(&dev->mt76);
 	mt7996_wed_rro_free(dev);
 	for (i = 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
diff --git a/mt7996/mt7996.h b/mt7996/mt7996.h
index 94555a6..57f1046 100644
--- a/mt7996/mt7996.h
+++ b/mt7996/mt7996.h
@@ -484,6 +484,15 @@ struct mt7996_dev {
 
 	struct mt7996_phy *radio_phy[MT7996_MAX_RADIOS];
 	struct wiphy_radio radios[MT7996_MAX_RADIOS];
+
+	/* LEDs of band1/band2 (band0 uses mphy.leds) */
+	struct mt7996_band_led {
+		struct led_classdev cdev;
+		struct mt7996_dev *dev;
+		char name[32];
+		u8 band;
+	} band_leds[2];
+
 	struct wiphy_radio_freq_range radio_freqs[MT7996_MAX_RADIOS];
 	struct mac_address radio_addrs[MT7996_MAX_RADIOS];
 
-- 
2.55.0

