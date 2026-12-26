Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321588;
	b=ww6Mnm91ukZfQHleIyzkYriRULoGbaWojFFCk4SdD+IeyFXZD7lQnixgB4UXWF3sGsu4
	 EuaWiaF8Bp+lC0DO+4XTGeTwYFz8wG9qGUoP4X+PDUKVl1opJ53zCg+IpE65y7IftVhhQ
	 Z6AbAR2kuyNq9R7FiIWmCDcIu3/3jB90vHK26VgkqrMJc2tCSUjlJiFN1ZCeqO2BmlCEV
	 vn0LuTpqW3SUpQCN5gAGFdsd8A/n0vXse6BUhonRQ3+67d6kMMWM3rtI/7w7Fr9REcum3
	 OGlrUy+TMxAAMAE0wCcT3mF0RfYu6v2SBT7q76Cu0/bc7hHvM3uYjBe+DFeSkbh0ZkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wKzKL8jtt5fdkcRwNJoAMEboRqNYQEwBMECBIZwNiv8=;
	b=fplgSH7/ujjONr+msdL/zC5GRElVB3QneOilyyLBr86Tv0RplD4Pdbq04ssIQhvj2ExE
	 m8RhQD3OKqCVj+Dciak2mcAs3E2oPAmUQnj9B+0MmRVZjiWV6+19/QId3wcuDKqMcCULy
	 5Sait6JokUf4gXBR2WPYM7hWnSZmwgFH2rfbzoyzGpGh+X86ubylsRDlyYrLTFntp31ck
	 zWc3fs1TGpsh3CRi5Fc9EERdGB7VVSMwcgSsR508ZFfkvcue4UZwPFgJ1olICzurAt/7Q
	 HmAMmm+470LrOVXpafiPMPZGO/zyyAGrR9qZtR3Ap/JGyM31f/Z8JAoTOKC1N9U/Q1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nc7zAITs;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04615606A334
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04615606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nc7zAITs
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so38914635e9.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321586; x=1798926386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKzKL8jtt5fdkcRwNJoAMEboRqNYQEwBMECBIZwNiv8=;
        b=nc7zAITsm5LxDybV7jrFf68lyn1DCennEAyxKxes1MGYCtt4BInaDA0hJ2wE5gaZQR
         OLfgTI8EGH1r8q7cWPOaoT7e+KX+ZfO3MXUndyonGu13vxY6tiUJtHzQlXBoaeUZo+Nb
         9TYYL64Qe5Gb8XECrv7lVEdhucn36kU2QgTH//gx8adX5nf/Z/9GP5x4h3XfrYBQfQmI
         Rl1zqf8ZTpuUO7s+CNEPW1Y7WXgtOKn38oImJcwPftge4q2CnLEG4YYPQQDyJvfratNO
         fNvcz7IwZEyNcK3BHTSdIzjs2SxRqm75HsMElSDSqfX1aJJuTmIh19EBN96fQT6igkbM
         p+Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321586; x=1798926386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKzKL8jtt5fdkcRwNJoAMEboRqNYQEwBMECBIZwNiv8=;
        b=o66EHrwLAEEUQATGEaUXs/K3ojvKNAfFx1lw6FMy3ns/0edEc4bldsAYk7bbCBsXwy
         cEToh1YSSuRrXIyKDMAs9bW1PTrJ9aSJI9pbT+E7h3IYxNlO92V68hs+MLZ4eLRP8ms1
         hzw3nNkwEfRV30ECDMqXN06DKbD3/Ex0jT9eDR6Qb3gN2bOkHeLtajY2h6MVCxDpU0es
         GWAhLKjxVFpvTYAfzVta5tJ82KvmqXAs4JYW9CsbjoODVcSD7WOjUbZZoSV96Pln7BwE
         WmpmMIq9HbWUp4D2atUUBHJSiqiIi3qLxK2Kd2P1QHVU+0gaEHsbQ8pU292HW2m+31D1
         Vzmw==
X-Gm-Message-State: AB4q+uHg6/+OGj/vuXle4BAvUK2uSiaZgaIe9eMZ6OZoUVNt7XnTyJh+
	xtl9NDW8lWdmz9VedaWVM7ReHruWMcIoFU2+pwJsFT6Wa9DEVYePun8m
X-Gm-Gg: AZFdTZfbPU67MQD2CFNC+ZpqSjRqpS3rbxv6DHHbjNx119vLS0ajLBplCfoeQHRWpuC
	X60T7Jt3lsZE2DgmVLp5NHbuUb/XGFf04mGqtTZIdJWcEiVnPWGd6ScaoVeJxCs6AxfpFsakOEA
	HYyNKs9O32bkPfA690cm1NhmK3TjgXul8dhby0mz4pYygK5Lod2Rx4l1ae/6odEaAN+QqfZQoUR
	QXgSQisbc7OH1MOst5Jyr3ATJXA26V0D4/VEyINoy3Dj2agKjKBgrJfS5qTqOVgpLRqd6HcXlP3
	ewPonbEt90wB63t2SzjWaMEG9W//uTWiV47QcYAk7/51wW0sd4vMiHrLOOYU08FJCYAhy73ZJMW
	IuYexNJNfsxjn8Buv/ZVxt6tIxh6XwsZkCEEztg9qGFSvzcHtG0SziEjrLBE7+bfNPtSq9oP8tJ
	rbdvOvcPGhxr49ChmRhmSvqYFZe9cPTkxy/cp9ZQ6+9/Iv8NQvHxH7KcZie2Extnyljmov11yDO
	0+RNeTpozYOtCBz2SZsmPQZtXCiOIYd4qA7Cd/UBT8YcQuCLM5VWut+r44Yj2r05mnHIKJsCiC+
	/SaDYCxhkoFGpUsQhZYV621m2asUvgm9dFsD+7zdceNiK7dhXXrOjAFyWe3zLQp51aIRSDefwtj
	FTDO2rv6adJH6pa+eeLtOMWhKZsxcaKghsKLCpat68W9ZDUtjdw==
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr252093205e9.0.1798321586384;
        Sat, 26 Dec 2026 13:46:26 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm580994765e9.4.2026.12.26.13.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:26 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 13/13] wifi: rtw88: add 8189es SDIO driver
Date: Sat, 26 Dec 2026 22:46:03 +0100
Message-ID: <20261226214603.244693-12-alx.linux.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226214549.244656-1-alx.linux.dev@gmail.com>
References: <20261226214549.244656-1-alx.linux.dev@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Add the rtw88_8189es SDIO bus glue driver binding SmartChip S9082C SDIO
(02e7:9082) to rtw8189e_hw_spec, along with Kconfig and Makefile entries.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/Kconfig    | 13 +++++++
 drivers/net/wireless/realtek/rtw88/Makefile   |  3 ++
 .../net/wireless/realtek/rtw88/rtw8189es.c    | 37 +++++++++++++++++++
 3 files changed, 53 insertions(+)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189es.c

diff --git a/drivers/net/wireless/realtek/rtw88/Kconfig b/drivers/net/wireless/realtek/rtw88/Kconfig
index 7a9ddb7b3228..16f750d13c79 100644
--- a/drivers/net/wireless/realtek/rtw88/Kconfig
+++ b/drivers/net/wireless/realtek/rtw88/Kconfig
@@ -270,6 +270,19 @@ config RTW88_8814AU
 
 	  802.11ac USB wireless network adapter
 
+config RTW88_8189ES
+	tristate "Realtek 8189ES SDIO wireless network adapter"
+	depends on MMC
+	select RTW88_CORE
+	select RTW88_SDIO
+	select RTW88_8189E
+	help
+	  Select this option to enable support for RTL8189ES-based SDIO
+	  chipsets. Currently this driver binds the SmartChip S9082C SDIO
+	  device ID (02e7:9082), a bit-scrambled RTL8189ES derivative.
+
+	  802.11n SDIO wireless network adapter.
+
 config RTW88_DEBUG
 	bool "Realtek rtw88 debug support"
 	depends on RTW88_CORE
diff --git a/drivers/net/wireless/realtek/rtw88/Makefile b/drivers/net/wireless/realtek/rtw88/Makefile
index 8e7aa4b383a2..c9d956b86aa6 100644
--- a/drivers/net/wireless/realtek/rtw88/Makefile
+++ b/drivers/net/wireless/realtek/rtw88/Makefile
@@ -52,6 +52,9 @@ rtw88_8723x-objs		:= rtw8723x.o
 obj-$(CONFIG_RTW88_8189E)	+= rtw88_8189e.o
 rtw88_8189e-objs		:= rtw8189e.o rtw8189e_table.o
 
+obj-$(CONFIG_RTW88_8189ES)	+= rtw88_8189es.o
+rtw88_8189es-objs		:= rtw8189es.o
+
 obj-$(CONFIG_RTW88_8703B)	+= rtw88_8703b.o
 rtw88_8703b-objs		:= rtw8703b.o rtw8703b_tables.o
 
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8189es.c b/drivers/net/wireless/realtek/rtw88/rtw8189es.c
new file mode 100644
index 000000000000..df9b7952dc25
--- /dev/null
+++ b/drivers/net/wireless/realtek/rtw88/rtw8189es.c
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
+/* Copyright(c) 2026 Realtek Corporation
+ * Copyright(c) 2026 Alex Novak <alx.linux.dev@gmail.com>
+ */
+
+#include <linux/mmc/sdio_func.h>
+#include <linux/mmc/sdio_ids.h>
+#include <linux/module.h>
+#include "main.h"
+#include "rtw8189e.h"
+#include "sdio.h"
+
+static const struct sdio_device_id rtw_8189es_id_table[] = {
+	{
+		SDIO_DEVICE(SDIO_VENDOR_ID_SMARTCHIP,
+			    SDIO_DEVICE_ID_SMARTCHIP_S9082C),
+		.driver_data = (kernel_ulong_t)&rtw8189e_hw_spec,
+	},
+	{}
+};
+MODULE_DEVICE_TABLE(sdio, rtw_8189es_id_table);
+
+static struct sdio_driver rtw_8189es_driver = {
+	.name = KBUILD_MODNAME,
+	.probe = rtw_sdio_probe,
+	.remove = rtw_sdio_remove,
+	.shutdown = rtw_sdio_shutdown,
+	.id_table = rtw_8189es_id_table,
+	.drv = {
+		.pm = &rtw_sdio_pm_ops,
+	}
+};
+module_sdio_driver(rtw_8189es_driver);
+
+MODULE_AUTHOR("Alex Novak <alx.linux.dev@gmail.com>");
+MODULE_DESCRIPTION("Realtek 802.11n wireless 8189es SDIO driver");
+MODULE_LICENSE("Dual BSD/GPL");
-- 
2.56.1

