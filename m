Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114395;
	b=3Z5P6BObCJ2K9GN6Ak0GMSc5FV05C+1B/u5m68gSLxKsjRj33Sey1ubgbpItMjh7p7hL
	 2LHEb6AhSN2nUeG7eBdXinP2996beO0uAuBrQA+BEmBLcmq7iFnfYjRHoQeQnffwWu2rm
	 h9SlKiriXKLittU8EKOsTh0a6Z3doSvIN80puDVZPHLkSmRY6n4RzCevLJIzmic4K5XIl
	 E82pKaBnIC3AFO5D90MBcY7G/J1q5/bdVmYpn8gZz6GZvYvDPyiHpy5nrnvh398tww+DP
	 HFTR7JGpm80uu51bN9D3sSrHNN70+5OtMUrpmNwjqqFl0QiqaArHiC5wHAWUquhGtxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ipQwjq+wR7hgW0I4uNgrgdKIqdWol++ZqUMQ3IHdSqw=;
	b=rJbF4tSi87NI1O9n6M2aAUBhbquHSkuNQynagYYNo6h9rKP59ra2lFSJ9H8pgUhiiTuE
	 6hRw39ftB2xyhwj70yQB1RSRiwbQ8bVSqPDvIPsyWO3KSaUUnIyCPhaj6IHbXSihoTCA1
	 xGA8YcNS4M4zpOs3tAB01TPQqpZ0/zW2AIpnuZoNi0HaRpQJCxgbEVI9nqBsnYzMShRRR
	 X+TvffM8YTob9UaHP5bxwr0nfQzQCwVM3ICcDcblHOloK+MoUD0Az5gjTiDX9TjDZ7ppi
	 kVo8qat5n7p3fxBt7tndfXah4A6FAfiLzbn4rSifYDLOI5IBPOcjCZKrsVDO2XKVTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RUdFdzcq;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F64B60A2603
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F64B60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RUdFdzcq
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so6791135f8f.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114394; x=1796719194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ipQwjq+wR7hgW0I4uNgrgdKIqdWol++ZqUMQ3IHdSqw=;
        b=RUdFdzcqSnQ/3ggi8Jnb9cC+baI0kt4EJD+Av6/zMo6//6GsEDPUQjJHdYnCBDTDdX
         wm3vU2b35vp5x5UWvD2lbIinG+bnWM9JiXZ22LHhneMXXCj6J07wzABZcIdXTqdoPMEW
         ezgkMeZCtO5DSFld5Oe7TrV2sLhG0x4Mz13AfVPjUR97l1MAjk9EERsJ56N8E0xzPIfx
         NGgFsMXTmy/hxcK8EEt1qttg3sEimlbUbUHjPMSAWlGMuNduHthiqtSIywF50TZdkIPa
         YQVpxsX4KpOZ0ZHLUtbhKn6UlNMzcrIdy6bEMTFafOuaVOTXlxhbJxQI6Ty9N+zBOIc+
         SZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114394; x=1796719194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ipQwjq+wR7hgW0I4uNgrgdKIqdWol++ZqUMQ3IHdSqw=;
        b=J+K+O8T3Npv4hUNEUPor72Udng6eH0/qqDycKcPFXjUUvDQLO/hXZ364q+y4Ecuiz5
         G5u+FS5cQwRMQl9opulrnZWg+alK3SjmcSs0551QLaKORwwiEsvXXexW7DZSArmQweHI
         IY0GutWZfrP0nEwOdESzapPYnGnHTtzqgHL25iYGR6z7pUVgGqBI9VHExnHHXnl3bVUE
         8WobYKIbuGkB+U65NmkWzKrd+dv6HAcsu3ACJcIBWnkrIIe9jtUdFqEXxlzEKva6qj7Z
         YDy0WPJFQ2C5R6jiODvtT7q0N/5WQYvsfpAn3ptwRiwSX2YJGPtapUyUj+RCL9WVj6tE
         DwpA==
X-Gm-Message-State: APuU4Z8kVbFUKUkl68TElO9fHgR6dJpb08SAQ7CftRUU/iIpGhEtjDzT
	WwB5f0uQQZiuBJsThWzT+okyZkhXe1WOuFumv1O92flFwY/XwcBVOJJM5iPHhGdEeQ+z9JIy9z7
	MCsEtKXc=
X-Gm-Gg: AZFdTZdSoGIuUzzW4qZEtjlCx6fXjpLyjGwlUqYO3cwtF0VxHkQPmiBuUvCUlwm7c2e
	2ZHXnFVTTWz9CHOr4y0gmuW0WhW4Mphcw9l+EhOAXHyzyIzxDNfJdjSZ3VPDjm8/NJEOJ6q3KcH
	YblPbVF2JW3tCMoioKXv5tdUnnh29JOfvuB4Jaq/r9ZiUaYHZS+qtZn/Hb0Skte7SnyLaCj/djS
	wHYxRCFcev0cWZr0dQAJwG8WMUrfkv/3GJLB5PT3JEfK2AXenhQOYWAvqmEgvmsb7P9R5dIGNm9
	Nh2AO/NkMhemJi3/5Uy0Z1yLHt3H1NORymisatgs9ntlF0/X63yL57zHYAy9/sztTEg0MkYlCww
	+mBFhvlhjyCTWtcssAM8VqeQJakwjpf51W9dssHkquSaTAaxY7QuIexcKQ5ToSYiuZTtvQ19LZX
	goDQdwevR89zC8jCEQMOgsJvCK+eFKOTxqJ7Cdf4LeKzb+0zW6vSs/GsmbjPgutgEp9lorZNtIa
	s9J6n1nt3zv747uwuj/ic3g67/gFVKQKummt59a8EjwgoSGk3gBP9FAWWdvlsg/z37X1TajlMjG
	0cXIKlvdhDhJ9LxRy3eOHGHjoyeMlOWIQloF2Uq716GVkpqJT9qL0mbWl0dhud+DAJfp3KAbAqa
	L7R7dT/2MQs5vx0/X8MFb0jD6Ko1+6tms9jqwHuYfJB2OKX6+oFBFdKvi78GSM1CvmH8hWXU8GL
	7UJFrQWR19La5Pw7GFsyMCJBDBJWE/l94tJnRB7HJ+sC1dKOjtJLp9mmo0/H4GKyr5Tw==
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr661249935e9.9.1796114393600;
        Tue, 01 Dec 2026 00:39:53 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbcf2c9e64sm11565745e9.3.2026.12.01.00.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:53 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 05/12] wifi: cw1200: unregister from mac80211 before freeing the interrupt
Date: Tue,  1 Dec 2026 09:39:41 +0100
Message-ID: <20261201083948.2283803-6-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

Removing the device unregisters the hardware from mac80211 only after the
bus driver has freed the interrupt and cw1200_core_release() has disabled
the device interrupts. Unregistering removes the interfaces, which sends
WSM commands such as RESET and CONFIGURATION, and their confirmations
then never arrive. Each unbind of an associated device waits for the
command timeout and ends with:

  CMD req (0x0009) stuck in firmware, killing BH
  [BH] Fatal error, exiting.

Add cw1200_core_unregister() and call it from the SDIO and SPI remove
paths while the interrupt still works. The interrupt is still freed
before cw1200_core_release() frees the device, as the handler uses it.

Tested on an Orange Pi Zero (XR819 over SDIO) with both the SDIO and a
GPIO interrupt: repeated unbind and bind while associated no longer
logs the error. The SPI change is build-tested only.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200.h      |  1 +
 drivers/net/wireless/st/cw1200/cw1200_sdio.c |  2 ++
 drivers/net/wireless/st/cw1200/cw1200_spi.c  |  2 ++
 drivers/net/wireless/st/cw1200/main.c        | 13 +++++++++++--
 4 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200.h b/drivers/net/wireless/st/cw1200/cw1200.h
index 48f808cdc1cb..6dc85ef6e0fa 100644
--- a/drivers/net/wireless/st/cw1200/cw1200.h
+++ b/drivers/net/wireless/st/cw1200/cw1200.h
@@ -293,6 +293,7 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 		      struct cw1200_common **pself,
 		      int ref_clk, const u8 *macaddr,
 		      const char *sdd_path, bool have_5ghz);
+void cw1200_core_unregister(struct cw1200_common *self);
 void cw1200_core_release(struct cw1200_common *self);
 
 #define FWLOAD_BLOCK_SIZE (1024)
diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index dda201e69735..4f4bd668ebd2 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -359,6 +359,8 @@ static void cw1200_sdio_disconnect(struct sdio_func *func)
 	struct hwbus_priv *self = sdio_get_drvdata(func);
 
 	if (self) {
+		if (self->core)
+			cw1200_core_unregister(self->core);
 		cw1200_sdio_irq_unsubscribe(self);
 		if (self->core) {
 			cw1200_core_release(self->core);
diff --git a/drivers/net/wireless/st/cw1200/cw1200_spi.c b/drivers/net/wireless/st/cw1200/cw1200_spi.c
index f71e71e06359..c08d1ce5605d 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_spi.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_spi.c
@@ -437,6 +437,8 @@ static void cw1200_spi_disconnect(struct spi_device *func)
 	struct hwbus_priv *self = spi_get_drvdata(func);
 
 	if (self) {
+		if (self->core)
+			cw1200_core_unregister(self->core);
 		cw1200_spi_irq_unsubscribe(self);
 		if (self->core) {
 			cw1200_core_release(self->core);
diff --git a/drivers/net/wireless/st/cw1200/main.c b/drivers/net/wireless/st/cw1200/main.c
index 5d569eeb353f..ee9fcecb0100 100644
--- a/drivers/net/wireless/st/cw1200/main.c
+++ b/drivers/net/wireless/st/cw1200/main.c
@@ -456,8 +456,6 @@ static void cw1200_unregister_common(struct ieee80211_hw *dev)
 	struct cw1200_common *priv = dev->priv;
 	int i;
 
-	ieee80211_unregister_hw(dev);
-
 	timer_delete_sync(&priv->mcast_timeout);
 	cw1200_unregister_bh(priv);
 
@@ -594,6 +592,17 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 }
 EXPORT_SYMBOL_GPL(cw1200_core_probe);
 
+/*
+ * Removing the interfaces sends WSM commands, which need the device
+ * interrupt for their confirmations, so the bus driver calls this before
+ * it frees its interrupt and calls cw1200_core_release().
+ */
+void cw1200_core_unregister(struct cw1200_common *self)
+{
+	ieee80211_unregister_hw(self->hw);
+}
+EXPORT_SYMBOL_GPL(cw1200_core_unregister);
+
 void cw1200_core_release(struct cw1200_common *self)
 {
 	/* Disable device interrupts */
-- 
2.56.0

