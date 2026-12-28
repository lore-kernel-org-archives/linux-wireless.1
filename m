Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798431347;
	b=tRwBHfj2Lg2azXo7aeL/rthrZKzPn+0ekWDveynlYcXHcfvKv9e12z/YYrH+mb8HbxGy
	 j4DM4KYmARSsz/oGnTzZwr+cGnN5Vkd8UPkZWa5XBK+X75XEp7Gxx5zM6+oUpsyobqov3
	 FSPYLfzb3yGGGEn7nzjreWy61CMWsLfHOseBLO2cdkpgoWrkE5wHa+8YS8o8wEUywdJZ2
	 nFkY/VwAVdD89tfm9ayjdX4SWe9Q/1BkcsCvA3qTsjvihvUGs0zA1KXzA2bTIUeaha7IW
	 4nhq+FM62oeIksjB7Y1paPcjkxpY761Qd4F8ylvm5yoB1AKEFHKqrZ8w4bnk7bL1VOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431347;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=TmrOdMsNgSCg7OY19Di0euYtOLWBu9tXsQsTqJo0Bns=;
	b=dR9PJCqaPX/tkPkNGi8LL9DSEedTu0ka0SDFJre5QPXN1nczDjVkLoFsXWR06K7+bp2y
	 5Mpiybq+kTeUnixhLT1iX1AA4EZeJxQkiNGiuuHI/6srF4wNQPn2HIEaSaLHbEDLUJU+L
	 8uDYxR6Jw0TQTvnY53b2EU4H9SNAm/10c+PoB4uMsRDo9KcNOaBB4GxnXHB3OFwjkn0rH
	 gdkdT7lQDPS5RemSiP809uLYWPswbl2teERni8izHtNwfYW7JpF9bQrtVkQb1IWRLNINt
	 gZBPq+vP28rhO2pTAzvIpK2C30K0m+lDGSSKkt6FBH8x5Joccfwgy4XHiMbo6uXZUeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciAqvWEG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EC7606A690
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 04:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciAqvWEG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798431347;
	b=RIHcwTV07EB+0e0HvbOZs2vqGEnhb6QdwgzZt5RsRymMf4yMAysbJr81khJ79LtyPdpg
	 ty97CEXdS7TipOYREd8wZkCxXyG8o091+6apz1r/6l9IN29tA0MUls5IC9dkx7SQeakFE
	 bLwc8iUNck2x7X3ja05i9jeuey8FjNCFPBu5p/uXTSLFcH4h1F+0eGAS3MJLE6ntDve3t
	 ulOK/IYcy2xWXpNQbURka4OnPKHccJUvtRMGP5xVQmkSt1/OYA/LJDyBA1vC6m2x+ORm7
	 +MCsyoLbiR6aURXjxLkVkyjIST3QHg7TFAN1LFj6SHzxXrWp/yR9qmuNd2mUsUxUCsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798431347;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TmrOdMsNgSCg7OY19Di0euYtOLWBu9tXsQsTqJo0Bns=;
	b=gVtWfC2BeLDJ4KdFK5Y+BJ5ux2yIWYfwyDGjFFcagmhfkwt8Uv3ONHfkL+JLPdFqFUb+
	 UvV7S0zWYiLeZ5d6cR7y/oNEEPAdj34UaYPjaxssSU7g4WtH+44l8o4yNiOYp+v7lZap9
	 ksP1T5g9BLxUPNJtYV/2S5QEvJrcrjqfHOAZ8rCRgSvJH8VCWeYPIuQp/dqs5jNOS9m5j
	 HJPGa4CduIZeHcdUmaKj6le8RmsDJI+Ulyx2zHchU8THyXBH6tNvKXU4kWNVzXjfT0saM
	 6PU7VHtpBd+8UBaaiawqzF9k6dF//Im0k4aspEcokr4ob59VXwl6CIwzIZAbi5asadg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 560B31F000DD;
	Mon, 28 Dec 2026 04:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798431347;
	bh=TmrOdMsNgSCg7OY19Di0euYtOLWBu9tXsQsTqJo0Bns=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ciAqvWEGHfBeb8AVtcu8AsOsM0shE0j3Wn1njddNJidrAj9i6DHyqhU2tx5yH19C2
	 0Kd4pjMHvjaRP8c4IIHbs+GXRO0CO8z0z/RmSG9BkHV1b5mqJQSZokzIkV+m30ziUk
	 yQZkfn/K2fJzZR4u+Csv0HrLMwKirm+bwglJg328XvglIzQc/94J8cy1wR8qaizQf7
	 caQnXEX+/ZJaSywxR3GmzcA4irAVGX2EcXW53UDfcIDgYSRNqddwBCIYpJqn9lvmWH
	 7EgCC1duiHuWoQ4zMxMdo9KPsa8pGI1aklvSrgbTOSiu9ENQqypfPXfIddQkkQFMSE
	 8GO+HlI1ByLCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7C5D5827F;
	Mon, 28 Dec 2026 04:15:45 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 05:15:37 +0100
Subject: [PATCH mt76 3/3] wifi: mt76: mt7996: register a LED classdev for
 every band
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-mt7996-leds-v1-3-7d7a60b68ab3@gmail.com>
References: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
In-Reply-To: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, Petr Wozniak <petr.wozniak@gmail.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798431344; l=2474;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=ikLHZpXLIZkjjYrz0JSboDtjvgZ8W+FhT+MDezt+b8o=;
 b=ipJrGHKeuZGg/hDCxLoRQ3abOb2AZS0/bDG1S+K/BURaYKhgIys8cGFsHhbmJn3FMavd1N7yj
 Skgtrx1KYg0DcAsopOEcQpUY4j9bRjqtYq+W+mt0tkM2dhRGaRMHvIZ
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
Reply-To: achterin@gmail.com

From: Petr Wozniak <petr.wozniak@gmail.com>

The per-band LED callbacks (brightness_set/blink_set) were only assigned
to the primary PHY (dev->mphy) in mt7996_init_wiphy(). The 5/6 GHz bands
are brought up later through mt7996_register_phy() ->
mt7996_init_wiphy_band(), which never set those callbacks, so
mt76_led_init() bailed out early for them and only the 2.4 GHz LED was
ever registered.

The hardware path is already per band: mt7996_led_set_config() indexes
MT_LED_EN()/MT_LED_CTRL()/MT_LED_TX_BLINK() by mphy->band_idx, so per-band
hardware TX-blink works as soon as the classdev exists.

Move the callback assignment into mt7996_init_wiphy_band(), which runs for
every band, so a LED classdev is registered for each band.

Signed-off-by: Petr Wozniak <petr.wozniak@gmail.com>
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/init.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index cb23c684f..4984efecd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -522,6 +522,18 @@ mt7996_init_wiphy_band(struct ieee80211_hw *hw, struct mt7996_phy *phy)
 	mt7996_set_stream_vht_txbf_caps(phy);
 	mt7996_set_stream_he_eht_caps(phy);
 	mt7996_init_txpower(phy);
+
+	/* Register a LED classdev for every band, not just the primary one.
+	 * Under single-wiphy MLO the 5/6 GHz bands are brought up through
+	 * mt7996_register_phy(); without these callbacks mt76_led_init() skips
+	 * them and only the 2.4 GHz LED is exposed. The hardware TX-blink path
+	 * is already indexed by band_idx, so per-band blink works once the
+	 * classdev exists.
+	 */
+	if (IS_ENABLED(CONFIG_MT76_LEDS)) {
+		phy->mt76->leds.cdev.brightness_set = mt7996_led_set_brightness;
+		phy->mt76->leds.cdev.blink_set = mt7996_led_set_blink;
+	}
 }
 
 static void
@@ -598,12 +610,6 @@ mt7996_init_wiphy(struct ieee80211_hw *hw, struct mtk_wed_device *wed)
 	hw->max_tx_fragments = 4;
 	wiphy->txq_memory_limit = 32 << 20; /* 32 MiB */
 
-	/* init led callbacks */
-	if (IS_ENABLED(CONFIG_MT76_LEDS)) {
-		dev->mphy.leds.cdev.brightness_set = mt7996_led_set_brightness;
-		dev->mphy.leds.cdev.blink_set = mt7996_led_set_blink;
-	}
-
 	wiphy->max_scan_ssids = 4;
 	wiphy->max_scan_ie_len = IEEE80211_MAX_DATA_LEN;
 

-- 
2.56.1


