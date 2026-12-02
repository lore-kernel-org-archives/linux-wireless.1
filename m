Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207682;
	b=TgAn8xW1CBTsDzw4G4C3gShsri+woqhJIfojdPuXSnMJo5sxnQhBeb5nSkUfv2T8wZ8Q
	 KWjfFGAQIC1CFpOVPGKiNdI/eDBMWYPXMMWDRmN9t9Njs8Sm+hBg//G6uMfZSmkosEfq1
	 /wtlAQCrkGfZcW43qWc6wlKr+odzFrqgI7/JlFd0E2bPAv/BL42Dl8o+oDcW5jpX5GjKf
	 YM0mk5LjDkBIMCCmhbQqpPkCJ++XR3QOYkxAWvk9HBpaNYfLgeGmdu5Nfb342dutmg5S4
	 Pg/fEj3e3o1vIF5VmPk45pGE8GfIlS5f1kPHWlJgv706iSOKFu/eWd4xBJfGjNg2NQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsojjPxCmefPU3ypMMMRWiPilwS3H2Dteiw0UIxzxEE=;
	b=pwoFAN/ji/Kr2yaa3FQF4b/eGZULEZffpaWzuOpx12+RBoj/DNYLX1c84Y/0WaOP5VNB
	 fDtZviDhUKebIf5SJfSDVu+TSrw3kyZUJH7yaedK7AkHJxXWDfcHqgJzZrJPZf5+2mcl/
	 /Pj6ibrMkjadXOqR40FDGjMnc5v6lNoKZDAA/6Eoe7dzb2m+tvR8zBTrr0w/8IeqHqxlo
	 37EjLvq4YfmjgR3hXWXWkbWJlUdnNR2G1KCCW9EjX405b6a3GTACUZ+duZhiBDtuDQ7Va
	 QE9mmKqtKgwKHTUxawiSvdOEyQ77fuv2QLpg0PGOoaVmMTINu33iwba0nETPOPWrtDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UQSCx1RS;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289EE606A6AF
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289EE606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UQSCx1RS
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so12277943f8f.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207681; x=1796812481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsojjPxCmefPU3ypMMMRWiPilwS3H2Dteiw0UIxzxEE=;
        b=UQSCx1RSnhB9iaC2u0GexvPxOzJf20lejofIoW7KoNUW/JreepE/eM46QJGiMFk/+R
         Us/PFEp3h2NzTk8IxHQg+nkeYiKfZ80zI54yd6IdwVlmvuYVi15utQaizMotnHm1Bo5k
         asoeiBLX0rGSIkryG+QP4us+9i9lo5yDc6YQrMVdyEl3cYnh3LrTNTLlu4qeaHLZ/bsR
         zi8NPRhNdeKlkMutv1PD/yB/HiuhObq3XTS4i2GOgp+AVlzVxJy29K9niF4KqYXMBT0n
         82H7reUdwAF/IGeuU1SldLeotCfb68u7aDrk7/CEZB315ZLrA0h9cdPbmIWj0WoUHqjv
         Ca3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207681; x=1796812481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsojjPxCmefPU3ypMMMRWiPilwS3H2Dteiw0UIxzxEE=;
        b=Mmul56JaLO1xX6jhh3WslTHt1YyTC9h6XWqKZHF/OpeCehtdF+bO0kduvE+Yn3FeoZ
         XRT4/T93Nd8cjrBUiBAJaML7rWCW0dyR/oCm5i6hHCdm/HOEQ0BihaBapJsCS1ILuEYi
         Z4wtNOWbCQBvAKJXRxpH4pghUlFGLVp4hfMYzBAZbkgYg/5J7YKUk54t/Gu42KxzRUix
         MgSXO2qePH727Tvg9bvb0Vnm3nCr/XqUT8ttadhAQmm8LrUAKV3C3z/Y/66ohY1w+1E1
         fxiNLTrW30SjGYd7pnGuE8L4mUwFBPKG2WRxUFd4WYoFGdRU4LCu8oKxNlAJ/AihDdY3
         WmYQ==
X-Gm-Message-State: APuU4Z/2/aZ7e1kyBHPYLDjkwtJYJpQo8sSi1CdbfDHpnHWV7rkm9si8
	1v7CzPNRsY/d0TI5P7l8WQVVbo7mLv6BkxEzjOXFs44lw4w9yIcpuaFe3ybMjHUW7aiX7Qpm05W
	PO3pdHWI=
X-Gm-Gg: AZFdTZdFPwFmP16npHM0AkvCf0yRw4+VkUjF/PXEDP1cmUAUFGFsxxT2XLYf2w05alZ
	/FzDQTA6oof2UxV1egj76jNBJO0yF7hyn4ClEt0GmYKdJNWh6RtV/yVVuhrDvOrIsRbt5O1H080
	igWmhar4wZMCb/dOcFlj5fckBQNSvfu2Ne29rRRo4vCKx3qkFlhn3ENOPZG4BqKUBxAectMO53p
	TEYoVMa3ShOCeVxcEe8/UWP6uGSDv28hYbzQ/0FzLuzmuoXTU+ePj5AzE5AGYkC6VtJr1SAQen3
	RCF8GzEsivqt4hNnjYCNtmIR206xLmjyPPKRIeuEWly6Q42PPxA/TZdLQcz8d1Rwn20JklG396R
	P9rMDah6TU0pAnv17GEhHLeHTnyptQ2Ug+SRk2ZsOhtR9VI75y2SKUyxiEc3HlYIQ/uLpzJm+i/
	4lQCeJ8hPd4HqmXKf1SmckooNY1r/sN0Aty4Wo3Evxd+UP/3wFg+xsCtiBEYJJg6I++qUpMLmfH
	VQZAdsVY4FGo7zWaFu9wOoTyTKzhy1acsB48QFaVX96O9qJjw/4XunDN/AzjghmiZau0P7zhku7
	To5OOQrVg/GTIDZqumLZjpNlEJ9BaFphahqMYszZkKKwi8M7xJo3Z3ieo4AzX5X2APb5GcbNy52
	RhvI9zy1OwauPYwBb+VAckcd+rx6t5B9dqIEmVJHOAXJO7nFMhimxB15XIIcS36/A5dITZhBBF0
	99Z8f7zf0g6ZyttiDhr0jr/NIpBVcIt+Y1jM8yyk20Eb1XKwW+vWjV4Y6xAGOs3Ak8wg==
X-Received: by 2002:a5d:59c3:0:b0:4b5:b60:4814 with SMTP id ffacd0b85a97d-4b50b60487bmr64581671f8f.54.1796207680376;
        Wed, 02 Dec 2026 02:34:40 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm70936486f8f.25.2026.12.02.02.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:39 -0800 (PST)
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
Subject: [PATCH wireless-next v3 11/12] wifi: cw1200: add XR819 SDIO support
Date: Wed,  2 Dec 2026 11:34:30 +0100
Message-ID: <20261202103431.3727508-12-arthur@aheymans.xyz>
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

Match SDIO ID 0020:2281 and use the XR819 download path. Reset the
card on probe: disabling the function leaves the host interface in
queue mode, and a second firmware download fails without the reset.

Use the board MAC address and GPIO interrupt when provided. Otherwise
use the SDIO interrupt.

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/Kconfig       |  6 +-
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 97 +++++++++++++++++---
 include/linux/mmc/sdio_ids.h                 |  1 +
 3 files changed, 90 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/Kconfig b/drivers/net/wireless/st/cw1200/Kconfig
index 03575e9894bb..8c2f759d8bd8 100644
--- a/drivers/net/wireless/st/cw1200/Kconfig
+++ b/drivers/net/wireless/st/cw1200/Kconfig
@@ -3,7 +3,8 @@ config CW1200
 	tristate "CW1200 WLAN support"
 	depends on MAC80211 && CFG80211
 	help
-	  This is a driver for the ST-E CW1100 & CW1200 WLAN chipsets.
+	  This is a driver for the ST-E CW1100, CW1200 and XRadio XR819
+	  WLAN chipsets.
 	  This option just enables the driver core, see below for
 	  specific bus support.
 
@@ -13,7 +14,8 @@ config CW1200_WLAN_SDIO
 	tristate "Support SDIO platforms"
 	depends on CW1200 && MMC
 	help
-	  Enable support for the CW1200 connected via an SDIO bus.
+	  Enable support for CW1200-family devices connected via an SDIO bus,
+	  including the XRadio XR819.
 	  By default this driver only supports the Sagrad SG901-1091/1098 EVK
 	  and similar designs that utilize a hardware reset circuit. To
 	  support different CW1200 SDIO designs you will need to override
diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index b992f6cd6e79..da7b0aeb50aa 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -18,6 +18,9 @@
 #include <linux/mmc/card.h>
 #include <linux/mmc/sdio.h>
 #include <linux/mmc/sdio_ids.h>
+#include <linux/of.h>
+#include <linux/of_irq.h>
+#include <linux/of_net.h>
 #include <net/mac80211.h>
 
 #include "cw1200.h"
@@ -51,14 +54,27 @@ struct hwbus_priv {
 	struct cw1200_common	*core;
 	const struct cw1200_platform_data_sdio *pdata;
 	struct cw1200_platform_data_sdio pdata_storage;
+	u8 macaddr[ETH_ALEN];
+	bool is_xr819;
 };
 
 static const struct sdio_device_id cw1200_sdio_ids[] = {
 	{ SDIO_DEVICE(SDIO_VENDOR_ID_STE, SDIO_DEVICE_ID_STE_CW1200) },
+	{ SDIO_DEVICE(SDIO_VENDOR_ID_STE, SDIO_DEVICE_ID_STE_XR819) },
 	{ /* end: all zeroes */			},
 };
 MODULE_DEVICE_TABLE(sdio, cw1200_sdio_ids);
 
+static const struct of_device_id cw1200_sdio_of_match[] = {
+	{ .compatible = "xradio,xr819" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, cw1200_sdio_of_match);
+
+MODULE_FIRMWARE("xr819/boot_xr819_open.bin");
+MODULE_FIRMWARE("xr819/fw_xr819_open.bin");
+MODULE_FIRMWARE("xr819/sdd_xr819_open.bin");
+
 /* hwbus_ops implemetation */
 
 static int cw1200_sdio_memcpy_fromio(struct hwbus_priv *self,
@@ -143,6 +159,7 @@ static irqreturn_t cw1200_gpio_irq(int irq, void *dev_id)
 
 static int cw1200_request_irq(struct hwbus_priv *self)
 {
+	unsigned long trigger = irq_get_trigger_type(self->pdata->irq);
 	int ret;
 	int err;
 	u8 ien;
@@ -161,10 +178,10 @@ static int cw1200_request_irq(struct hwbus_priv *self)
 		goto restore_ien;
 
 	/* Request the IRQ */
-	ret =  request_threaded_irq(self->pdata->irq, cw1200_gpio_hardirq,
-				    cw1200_gpio_irq,
-				    IRQF_TRIGGER_HIGH | IRQF_ONESHOT,
-				    "cw1200_wlan_irq", self);
+	ret = request_threaded_irq(self->pdata->irq, cw1200_gpio_hardirq,
+				   cw1200_gpio_irq, IRQF_ONESHOT |
+				   (trigger ?: IRQF_TRIGGER_HIGH),
+				   "cw1200_wlan_irq", self);
 	if (!ret)
 		return 0;
 
@@ -304,11 +321,28 @@ static const struct hwbus_ops cw1200_sdio_hwbus_ops = {
 	.power_mgmt		= cw1200_sdio_pm,
 };
 
+static int cw1200_sdio_core_probe(struct hwbus_priv *self,
+				  struct sdio_func *func)
+{
+	if (self->is_xr819)
+		return cw1200_core_probe_xr819(&cw1200_sdio_hwbus_ops, self,
+						&func->dev, &self->core,
+						self->pdata->ref_clk,
+						self->pdata->macaddr,
+						self->pdata->sdd_file);
+
+	return cw1200_core_probe(&cw1200_sdio_hwbus_ops, self, &func->dev,
+				 &self->core, self->pdata->ref_clk,
+				 self->pdata->macaddr, self->pdata->sdd_file,
+				 self->pdata->have_5ghz);
+}
+
 /* Probe Function to be called by SDIO stack when device is discovered */
 static int cw1200_sdio_probe(struct sdio_func *func,
 			     const struct sdio_device_id *id)
 {
 	struct hwbus_priv *self;
+	int irq;
 	int status;
 
 	pr_info("cw1200_wlan_sdio: Probe called\n");
@@ -327,7 +361,41 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 
 	self->pdata_storage = *global_plat_data;
 	self->pdata = &self->pdata_storage;
+	self->is_xr819 = id->device == SDIO_DEVICE_ID_STE_XR819;
+	if (self->is_xr819) {
+		func->card->quirks |= MMC_QUIRK_BROKEN_BYTE_MODE_512;
+		self->pdata_storage.ref_clk = 24000;
+		self->pdata_storage.have_5ghz = false;
+		self->pdata_storage.sdd_file = "xr819/sdd_xr819_open.bin";
+
+		if (of_property_present(func->dev.of_node, "interrupts") ||
+		    of_property_present(func->dev.of_node, "interrupts-extended")) {
+			irq = of_irq_get(func->dev.of_node, 0);
+			if (irq <= 0) {
+				status = dev_err_probe(&func->dev, irq ?: -EINVAL,
+						       "cannot map GPIO interrupt\n");
+				goto free_self;
+			}
+			self->pdata_storage.irq = irq;
+		}
+
+		status = of_get_mac_address(func->dev.of_node, self->macaddr);
+		if (status == -EPROBE_DEFER)
+			goto free_self;
+		if (!status)
+			self->pdata_storage.macaddr = self->macaddr;
+	}
 	self->func = func;
+	if (self->is_xr819) {
+		/* Disabling the function leaves the HIF in queue mode. Reset
+		 * the single-function XR819 before starting another download.
+		 */
+		sdio_claim_host(func);
+		status = mmc_hw_reset(func->card);
+		sdio_release_host(func);
+		if (status)
+			goto free_self;
+	}
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
 	status = sdio_enable_func(func);
@@ -335,16 +403,19 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	if (status)
 		goto clear_drvdata;
 
+	if (self->is_xr819) {
+		sdio_claim_host(func);
+		status = sdio_set_block_size(func, SDIO_BLOCK_SIZE);
+		sdio_release_host(func);
+		if (status)
+			goto disable_func;
+	}
+
 	status = cw1200_sdio_irq_subscribe(self);
 	if (status)
 		goto disable_func;
 
-	status = cw1200_core_probe(&cw1200_sdio_hwbus_ops,
-				   self, &func->dev, &self->core,
-				   self->pdata->ref_clk,
-				   self->pdata->macaddr,
-				   self->pdata->sdd_file,
-				   self->pdata->have_5ghz);
+	status = cw1200_sdio_core_probe(self, func);
 	if (!status)
 		return 0;
 
@@ -355,6 +426,7 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	sdio_release_host(func);
 clear_drvdata:
 	sdio_set_drvdata(func, NULL);
+free_self:
 	kfree(self);
 	return status;
 }
@@ -416,11 +488,12 @@ static struct sdio_driver sdio_driver = {
 	.id_table	= cw1200_sdio_ids,
 	.probe		= cw1200_sdio_probe,
 	.remove		= cw1200_sdio_disconnect,
-#ifdef CONFIG_PM
 	.drv = {
+#ifdef CONFIG_PM
 		.pm = &cw1200_pm_ops,
-	}
 #endif
+		.of_match_table = cw1200_sdio_of_match,
+	},
 };
 
 /* Init Module function -> Called by insmod */
diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
index dfffda3d8002..35789be747a5 100644
--- a/include/linux/mmc/sdio_ids.h
+++ b/include/linux/mmc/sdio_ids.h
@@ -27,6 +27,7 @@
 
 #define SDIO_VENDOR_ID_STE			0x0020
 #define SDIO_DEVICE_ID_STE_CW1200		0x2280
+#define SDIO_DEVICE_ID_STE_XR819		0x2281
 
 #define SDIO_VENDOR_ID_INTEL			0x0089
 #define SDIO_DEVICE_ID_INTEL_IWMC3200WIMAX	0x1402
-- 
2.56.1

