Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584764;
	b=Zkz6QZTYM9T0OIyDpq0AuSQkdBcBwkIb4B94riGOAzGmSSsU4FmZcKcBvPKH+I8gl33q
	 8jcnBLlCyRdT0GCb3OC5c8uocC9VuccOaf9tMd6H5JFUiyk+pSvg7npUSnR+Q61sJSAlC
	 ZZG86QcqH1mgDssD9Yu+UcQk31SR21U4CN8BNmRfIKkuGT9yUuxLoJwhMlZm7DJ++IvM1
	 np6cY8pCec71s6FIQlW9w213UJDhfPZYt77X8UEMzl2Xy/3XpjRZ3M4jMt5qInIvL4H4K
	 S+1YLRDzc/Co2NbKb99NQncXch0RR+5WdUKFxzBbuyIX93sQkdaxZ0lIO4TbAR3ZhEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584764;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=O5fs+WM+xbMIJIV1TPA8XlKqoG1Su4LB8b/24F4vHWg=;
	b=pXeCpoRGv+EEIOTaaV3s7THXIQ7FORXrMg7tw6VPHvZSToZUWDzDSMxeDDt0trTA0/jc
	 P1SmofehUGnobUBMlclAsS+Fwgnj7jDsmBrkRif6mQnZafPS2p/TlnPsn1TPzPtQpHT0A
	 85JVOJqebpx4woQHexm3YECyavoV41oNkTVBMgZYPvKygaNcRV9vAVwYk86v27mhsf27u
	 l0JTPMtP8iN2PksmvZ//xQi6gwU5JZ3ms4PQmmtIwhphXz+T77SM4E3xoJ48MZLc0gzRM
	 nN9hVWfyeWjpT4/7hBAtXBS5XhnAb8IneiccGAmWP8jtA4Oh28gev5Zx5n7/ccqs9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=R5ub8dTv;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EBF606A32F
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17EBF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=R5ub8dTv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B44501A1AEB
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:06:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 819266054E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:06:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A62A0103C0FA5;
	Fri, 18 Dec 2026 10:06:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797584762; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=O5fs+WM+xbMIJIV1TPA8XlKqoG1Su4LB8b/24F4vHWg=;
	b=R5ub8dTv6jM0lsF/OUh6xUNxv0WWuJ4RcHlNJ8njT2hPNX+2NIOA33+0moRhijzOdfXWO4
	t5YYip0vK03SiSDuqlIrX/+gRfxMEE5/fWIQAj0fPfoCc53C8wsYUiBOQpDww+xO8FPLy5
	JXk2Hp4y/fTZHp0L2i5i1ocUTWY2IT1oVens8zeVfOoA5VIibx6M7iWNkXqBYLtqgA1kuG
	BMs13t6+Uv3R7xxgvDe4U+mIUz/bNwQn7ML1hje1IulX6md8uFvEnbDC4LzdN1OHtUWgGa
	OiSACY1FF1X8lk7tEeSgRB1adJ+WqMQFbyJXVW1Xf+Xb4nl5EWpok6KDiCZtKw==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Fri, 18 Dec 2026 10:05:31 +0100
Subject: [PATCH] wifi: wl1251: use devm_regulator_get_enable()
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
Message-Id: <20261218-wifi-wl1251-regulator-v1-1-7957851f954b@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDQAxA0V+RrBtogo/aXykupk60KaIl4wvEf
 ++oy7O4d4MgphLgmWxgMmvQoY+gWwL1x/WtoPpo4DvnxPTARRvFpSPOCE3aqXPjYOgoK9h579O
 SILY/k0bX8/uqLofp/ZV6PGaw7396Bx94eQAAAA==
X-Change-ID: 20261218-wifi-wl1251-regulator-a1572addd491
To: linux-wireless@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584761; l=2253;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=hjIullG8C+iZ1+QKngwNUwtwvwtglcmIXqcAGkunoms=;
 b=o2wFq5riQM4rytjDeZrO8+6dpcfXCvDV8rpJbaUcErT7WsgYDqVB5oLezW1/5fIsh5GbEJ/x1
 hqD+D0wkeWIDualqcZK1SlIGC2ft31UiilKiCcOPLKSx0y8fJl1muHR
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The VIO regulator only needs to stay enabled for the device lifetime and
the driver never uses its handle after probe. Replace the manual get,
enable and disable calls with devm_regulator_get_enable() and drop the
now unused vio field.

Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 drivers/net/wireless/ti/wl1251/spi.c    | 16 ++++------------
 drivers/net/wireless/ti/wl1251/wl1251.h |  2 --
 2 files changed, 4 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ti/wl1251/spi.c b/drivers/net/wireless/ti/wl1251/spi.c
index cfdc25210e66..af398a2757d3 100644
--- a/drivers/net/wireless/ti/wl1251/spi.c
+++ b/drivers/net/wireless/ti/wl1251/spi.c
@@ -298,25 +298,18 @@ static int wl1251_spi_probe(struct spi_device *spi)
 
 	irq_set_irq_type(wl->irq, IRQ_TYPE_EDGE_RISING);
 
-	wl->vio = devm_regulator_get(&spi->dev, "vio");
-	if (IS_ERR(wl->vio)) {
-		ret = PTR_ERR(wl->vio);
-		wl1251_error("vio regulator missing: %d", ret);
+	ret = devm_regulator_get_enable(&spi->dev, "vio");
+	if (ret) {
+		wl1251_error("failed to enable vio regulator: %d", ret);
 		goto out_free;
 	}
 
-	ret = regulator_enable(wl->vio);
-	if (ret)
-		goto out_free;
-
 	ret = wl1251_init_ieee80211(wl);
 	if (ret)
-		goto disable_regulator;
+		goto out_free;
 
 	return 0;
 
-disable_regulator:
-	regulator_disable(wl->vio);
 out_free:
 	ieee80211_free_hw(hw);
 
@@ -328,7 +321,6 @@ static void wl1251_spi_remove(struct spi_device *spi)
 	struct wl1251 *wl = spi_get_drvdata(spi);
 
 	wl1251_free_hw(wl);
-	regulator_disable(wl->vio);
 }
 
 static struct spi_driver wl1251_spi_driver = {
diff --git a/drivers/net/wireless/ti/wl1251/wl1251.h b/drivers/net/wireless/ti/wl1251/wl1251.h
index 83adbc3c25dc..4ba1f20b3f6b 100644
--- a/drivers/net/wireless/ti/wl1251/wl1251.h
+++ b/drivers/net/wireless/ti/wl1251/wl1251.h
@@ -265,8 +265,6 @@ struct wl1251 {
 	int irq;
 	bool use_eeprom;
 
-	struct regulator *vio;
-
 	spinlock_t wl_lock;
 
 	enum wl1251_state state;

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-wifi-wl1251-regulator-a1572addd491

Best regards,
--  
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

