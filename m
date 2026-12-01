Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114401;
	b=4KZkaDCp+i65k86Z29ksaz9YaAmj2fb32m0gsmuNrpL1BVpOtoywJv+c9UmTv33rNbpE
	 gJwtP9ZdKwpGbwTdyEMqThyqgSHDhr+U3IiZihMQ+gYmzmvlVMBcgXyWW7wjaD8Dnll2g
	 konP8MMEnTrY4s/8MHMVFiOusMtvBxhiL+xOXXSDVTAw470iZy9py1O5CM/h3xgueCqZ8
	 uDNfv7wHFGLX1Ux9Mky7WTszSYzzPpOihDV2qFhT2pDtt2ryUseWUbocVNAFfj83mUJ3I
	 ct26nyaXnspbUPkzbl5TRPMoe4KZeH14s3EKFB/y0jViUjLBrmK6Ngz42saFPNNC31g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9oCkO4YDaFvSxojCVl5NO5vfeY0KGx09w1Uk6wQSYs0=;
	b=ESy4DmbGQ2MTlrGEloO05j/o70lFoj8upzT4iNOjxovlZ6Mt7ISdiSAUg/GqoLoxtilY
	 SVGxUe7H5MsWssGS30cuwTv2EJPqbi5T5ewTp6NUeM90zKnWlXakD1IHTUyLW2PyUgtN0
	 Stoq2geOerU7E0mSip/aT7MAv5ajQaxej0jn7i8YDrcyK8YIY4LteM2TOoio+PF7gIo3O
	 O1mliT+buInDRck1ZPXtDZWRyDACZbmnm1IjVHK7pl4+Nk9BjxbDQHy8W0TNiT93ciCGJ
	 emLmpEN30SK2ogsqMbK+J/+KAX1x/HH1GvEfrz+iZguGIwuUFGElAGIcZLHlKPkL3Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qBqrdc0G;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175A760A3825
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 175A760A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qBqrdc0G
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so104338035e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114398; x=1796719198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oCkO4YDaFvSxojCVl5NO5vfeY0KGx09w1Uk6wQSYs0=;
        b=qBqrdc0GHUwV9FqeVtoIhFXstoFFWWJwahzDdt3BacuxxQEt/6DK4D/5Ny6wSxn20K
         JJ2IKlgFVZPBub30J2TwcOz/PhUQcIO5GpbuHd/npGKUmrpoYktXtqvMBq66AL8J2W6x
         Fwcp/6PoRxf8gAa10hExr3br//oDiwVtla/GV6Tf5QKD6Y/EBp5RCHxE4yV1zlosWZHF
         oKuedp9+SG2WIBKLHcBENqtbjZavvJcrRsAwwkjn3ypgArc/vwqkAHaBB/w2rOBFpCiW
         GQdw5MII/v2TBwkaE0bJ0EU3lD6Tssd1+6LEJcLOtZChpK8GRn4fJIAqKY8/4ovuFZ8q
         V93w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114398; x=1796719198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9oCkO4YDaFvSxojCVl5NO5vfeY0KGx09w1Uk6wQSYs0=;
        b=tBPCKxGWCKkUfhYGC5YSDKsOIl+cmacIAKSNypC5ZuohUaTZXtxWaGnyvWyqVWK8a/
         WT6zHpj7FyDxr4QBa1K5Vo1HypQ6s8qc4u1K5leMNtdK7ZiVTqm0/JS7Ewr004Qa1gjl
         FR8Jvss/XFwAgtHQMGGHEHUwKPnm7R0zI7GeTMgGRunvjDrQO7rD6OSo8dFy1dI2AEm8
         3yURh85G3TEwa+Ojy3epOrgHM0QP4mEPqIVHML7C0ykhSDBkcsFvcH45r1dUNTL1cmnG
         Pi7WiV6eKYw+vk0EuMBDJ/NkGFLAvN2nmhxcGm9fTITdaMyAcngRhUZIy3ylEyjB7aMP
         7FMA==
X-Gm-Message-State: APuU4Z9dTtTylUVN6GBEgn3IzbttDhT3cteE6eh592kci6HgSPa5Sp2/
	66k3469z38d4YdtdJOfWAlbT1ngAb477kKBN9VAdLXX3kf4WwqJ5lEeDwX63WcGKXHx29dRkKGn
	uSrDYPLQ=
X-Gm-Gg: AZFdTZdB5A22edu1sPsgaXlKpMkalkVfIp/YvpxadX5731efh7rcQqi9RDt/RwDtc7g
	/dZ6UQbwMCZxF8wBlnMqoS40XBTL15wfBzndzBxA5znOgDRFoSmMMQHW6Dt7DN1qqsScvlnLZi8
	GRqOflSMr6gM6tmHyTcCxkCZsp4TN85q0SkWCDF4DlKLn6WTSYBTKFff5Y0X3xo9zrJKkgZ4hRT
	ufDNucD45QnK4ibqnNy+RAhmHvoofFqL9OgNBPqUhZntR32RA7g7hJCGwryfooaviyCt1JzhgQ3
	VyZUexlM9PPivy2wDJvdv5aYiujWM/6O7YE/2WqolNVqFZDgccoq/gowYpcNrPlNiYHwHuzptKQ
	iRro+Ng1WFBFt2egyTVx7SXiAdyiQboJn2W86Jtv/cGI9ouO15BX/tWzMg8BNaa7k8GOi0jiBvF
	x3IoO4R/DUCQOZ2PcViYEcZuKrH0eaVPTCUQX7xiDpH9z5F6MnDotxvXq46dbdsCQdTUgfZj3tP
	5ef5FMzU47dNCTIj6Md1d0bUSKz0vFknLAy5kM+KGS4sOlSYh6U6T/6H88gY2iEMEbGKf01PEmc
	BYZcagrNARYV4azZ8BLuW8BTQvu1XfZQz3D8BFypmNgpNyNwrgME7o2/G18E8IwPgbbRJYHl9XU
	w8lHyTiO4X0P9lmo7/K8I7RNRoLHlC0TiJ4cYNCksBrmZSloDRbZybsUoJ3AF4P2pKOIp43FnLN
	Sp3xMQ7jRQjknueZsKTRj0Wegdyy4XLyKj6f5UZmSNGgYI5KRRpLr1jQDqfQmm7Fzw3A==
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr726886855e9.14.1796114398372;
        Tue, 01 Dec 2026 00:39:58 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1040567425e9.3.2026.12.01.00.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:58 -0800 (PST)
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
Subject: [PATCH wireless-next v2 11/12] wifi: cw1200: add XR819 SDIO support
Date: Tue,  1 Dec 2026 09:39:47 +0100
Message-ID: <20261201083948.2283803-12-arthur@aheymans.xyz>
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

Match SDIO ID 0020:2281 and use the XR819 download path. Reset the
card on probe: disabling the function leaves the host interface in
queue mode, and a second firmware download fails without the reset.

Use the board MAC address and GPIO interrupt when provided. Otherwise
use the SDIO interrupt.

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
index b992f6cd6e79..330a4d0946bc 100644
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
+MODULE_FIRMWARE("xr819/boot_xr819.bin");
+MODULE_FIRMWARE("xr819/fw_xr819.bin");
+MODULE_FIRMWARE("xr819/sdd_xr819.bin");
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
+		self->pdata_storage.sdd_file = "xr819/sdd_xr819.bin";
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
2.56.0

