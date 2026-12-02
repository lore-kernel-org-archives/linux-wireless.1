Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207678;
	b=3X2dyTV/w1ZQp/qyRmgL1Qo4e+oNglP0C5EImNhuhvI4dmvQm6rHUC9m3btWAlFFWoxv
	 65hCldxC/aQi4RDnVCg0E4BNITa0X6BvfVNtS+QB7dXIRZy7NLgDqoobApkjRnmXNJahu
	 +B/qmoT3sqAcQ8QvlMHdPk5rU98hJN3qQ9p/SFFaweEQjIQxwsG/pXsYP1UtuABUWZQpp
	 aoeRssYb2pBkRw/iHCAaRbLicmvJ8CoXz7vAWEzETcso3/Qwdwx4x7E8RcfK+icW26URz
	 SD1wVYejIGhhEy2IfYnv/xM+YYxZhk1MIJEp6zyd0/YjsSpUjoQ3jtqmkv/zErnNLPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
	b=2SjHzx/PdPhSoW6YY9lIweUJVDUl03PIoeDbr6nit+cm30DlXhwp/3EmkBw3E7wqYsII
	 dpG9N70UMWT7zuc7eLj3oArHF3EQ2NuV0Di5Jtu7h+qnvJV3b79LxU8bYfn3+AiDPSXYj
	 7dpeS/UzZ5YDXLZbqsx2bErHmahGhyScUoBwTvLx6qMttGkbaT3qiBrBqvq2Omop3B1Cl
	 nzxNCZYAkjE4Iw6qwS4MfRXLbYDffhlLWEHY70Ey9tVroKgkldhN5ADWieM1iPSF+zSaD
	 hDdtNsgbhP5SbdW1XUEc+zlssdgJjw2LeBwHQpgF77tJZUtCg8sgtpvt2yFZOsZMjHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S2Sp5IU7;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0115606A6B1
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0115606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S2Sp5IU7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso68230095e9.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207676; x=1796812476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
        b=S2Sp5IU7Sg4by1m0ok714ON2u6ZZnRIkN8EvtgmdzeKa7RK7K3Cj5hukvsnM6H4gQA
         AAYYyUHcTKmvKMpTyAo99N6qHrequlQxxoFIsXX173sA70euDO78fntd9gYPjkXG50Gl
         XKF2xv/cYXNUOJ/icPMUB5VUyZH9i3shgJdDJFdfAj/74CazuCJ28wxNi+4bAZG95//N
         HGFZAP8qLUwvll02ySl2j81cIYfQvXDrQ7SL8ymJ9QjcnVuksTdeFe0IAODZ/mYtbUQq
         Ocrsodm1bLERztkj6fLTckmFH/PoF8STpCRZDa/I5v+yTuAUj0c8ADU+p+z19HwJHxuz
         35uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207676; x=1796812476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
        b=F//I+3zCs3OXHDH8ihhOZFeYEPndjEekBkMXN9RjZtOy0InBwQ7NuD7qTWgqTlZrCY
         7fpvxKtCwMk025j2eNBveC/F6HsFqjXEIQ89MxsILXkXhO75jaxg1iSqZWoS502LBHKP
         Z36dL15wndbE8iLPqw+VeeWoPVPqRE61YlqUg9Dmgvp4UcjlRIkIEbBEgSIp5ncVjX+l
         /hbKGO3O27fjil/YNDYEi+pOcjqVlfpi/KoFyONm41/QV2J8PXVJzP2UnaUUbXOHZr+C
         2hSiWfH0bhnGOJJy7gJrp6E1T+UVMFdjhLLDGhC+NmwI33BAIlEap2djfaRBUiemLqjs
         52fg==
X-Gm-Message-State: APuU4Z8pH3lbrTnRifoDJc+NQFK/W9heAwDBSzw4dXLEijb6wd4k7ACn
	H6/rwKuLII3tlPETha9TEfvQx2ZHkbeB6iM4ybTgx//hMAJczpazbZD1ag4zIwk0jLbA5Lq8Voe
	MTNLNEbA=
X-Gm-Gg: AZFdTZd3FBKWb3qASGDtAdK/jISyHmHja5O+WsVKgOB3EHNsPX77z3pmoxRZ5ZwsAXi
	VOFJyCQCLt7+PwqE/eUkTvxSgC+2qYLrHZYnPdIepL4amnDAXnZcqLNAWCe5ZYQhilRZafAXz0W
	jeXs8G3NqocxG65Ai4H0pOHQEnXC/AjbJ+MC1qyu/6nKW8fV5i4LrDDTEhX7giliYZ5bHOIPmrL
	Y37ht68GKlFr6SXwWE1Otd7+LuJsHv36BOZzKN137p4Wc5khz+NIUq1w1yfnSku3jK2B3tbjuwK
	/AhpxrzEbRgTHgD6isDQsv5W5RNXngFfXlUo+r+w8NJw5KoNs3frgPwKA9QCb3GjHGc1/ZFmNlq
	cLPPh/yH4QNXvcg8bfG6Y+1vkiS50wsNxi0pbR7+84bUP86sE3JNekuuNiBLPUnmZ1zFajE23wg
	lPZ4y/762VaLBPAQxfwGPylk785AfYV6JfbT4FG/8UJ/dX+UCV1n8nyNgroARSsQ0JtzsMdNA/T
	IjDYN8Y8oHsm3DkKY8qgHNlrEgz5yf54n60cGNMMDpJbX08B1l/Twp0g7DGKPE8WCsBZcauPqme
	YWISko5mLbyW8u3qwrtRjFOnrLFLP7gxxX4QIMoPgBcv1bBuOoXJzwW8MeP11IVm1DLv9EC5gUr
	W3LFOvCZ92/34HALdKc5kknxfgvezlg/2UALX8BRIweRIDfmS8T9MfCX75gjHVJr6BpBpqSn6hH
	0FDQp8/cEvJaK3IJH1Hz1lNu8L84XNzmlEGWHe9616oGW3kxSXQ2ulz0a7NodCIV1okw==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr827718205e9.35.1796207675871;
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm1098961005e9.8.2026.12.02.02.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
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
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 05/12] wifi: cw1200: unregister from mac80211 before freeing the interrupt
Date: Wed,  2 Dec 2026 11:34:24 +0100
Message-ID: <20261202103431.3727508-6-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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
2.56.1

