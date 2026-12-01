Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159480;
	b=S+I8XRQbVKTH4q6H+uDaBaN9R8nJOv3pLFaVGSH6UzTKeOb/bIhFGosMEOHwQ++icYMJ
	 wnvkDRtFViv+94KNJeNm8M3ZLmAtqjT6Khe+gUP5Vl4GxHJ3m6ATBPpFBjf4cgU/MOUNj
	 hvEY4IaZd1l56egtC9fL8U+N7lXQzEShfiWzYFgYIfl0hpKP9HudYkcl8ddK3OPKYT4FU
	 mpI/sC71yy5tfC5NEkfWG45ofHZ0mEgxV+VNpX4Xa40RXpObRV+0S0Bsbrr/e8sAHpaFB
	 641TH4J9FXjM9w+SZaEh7Wco9++vfQUtcd+QiUynT3Y9Ls6Y1/BE9EPBwSQ3QwdfePA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159480;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=9jt8ahkZUgVUZ/QI0XsWDpUzfEv903P0e2X+K2blEqM=;
	b=QGtgsuXQti18CGPX3+qmkSlUrmVcIM8WrO1qSkfYeRgmBKjVV5fK3iSg5WFOY7EiAy8+
	 gsYMAxDcKtTdlzRiZoFUfGuXJIgHfFUG0Tkg7nbA1LfpwOON35CZsrvJNFR5Yr+tF9I7P
	 z1dc8QRXzJQM663wJYNFhYKN76pvmYjiw9lqA3w6s6hSuH3nIy6qvdgSA5ywkpDkQJ9j6
	 UbEVc7zks33svuSMofMiAPJ7vDk4kRfV9mb5TIUOf0ws1XlqB+sSGxFaqFQ5111dWmtm1
	 GbFg5pnxDC/CRil0ThHd0N41iUylSSVuKNR9jScpLolj08fJkm+OnEb7YeQPa40prpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=if4TCxf9;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=f2LzNHPj;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33EF606A32D
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 21:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=if4TCxf9;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=f2LzNHPj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796159479;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=P28Um5M4SepblfnDdqY/Cqb0qs+Noaa9LvyBU/PRARo=;
	b=if4TCxf9N1m2gRSznLDb3Awi22aORE/eFLyk/82169bondd1SIy7nCwrLj0TQIB8
	dhjk5xx010Gaq1YxCMVUtwHQora9QsM/N2+EGIdBL/1BZpM6UIgdURw8gyzlPR2sSTv
	QnY0XtvTJYh4sp8QMRfSLkSdQjFyVM9E9pZmvgiMdKsFbzL82QLOWbJg+Rp80gX0iCO
	+rlEvEuhjoHzwuUIE1LXhRiMoY4DSB/2heo21mx9X5rJagBcN2keKt1hMUaM96DRiI/
	6ccAoO2dXRQ0QGptjhxGNuCZeNetjVXqQB8xjEa1JzL7qcNGEt6Y3UB5jPzVgAu/e3y
	yoboTIgo1g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796159479;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=P28Um5M4SepblfnDdqY/Cqb0qs+Noaa9LvyBU/PRARo=;
	b=f2LzNHPjRx5D5OksPKaJxJZ1uFkKt/JawDyvNTLAv87O+2jvNO5ymXiKR9aGFamp
	tNBqCIl9NHdhZ/WRKDboWSflbaSa6L/6SLXjtJfqMVlnIfqBjED8s/06rG30wXzCJSP
	YUDdHuGtXogNG7l23bWsthQac/lHlxrhnOtU0pSk=
In-Reply-To:
 <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
References:
 <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Subject: [RFC PATCH rtw-next 4/4] wifi: rtw88: add RTL8189ES and S9082C
 SDIO driver
Message-ID: <010001a233729e69-b2b9f406-3afd-4fef-ba98-8ef74e920c50-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 21:11:19 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.01-24.110.104.197

Add the SDIO driver glue for Realtek RTL8189ES (024c:8179) and the
SmartChip S9082C clone (02e7:9082), along with the RTW88_8189ES Kconfig
option and Makefile entry.

Signed-off-by: Alex Novak <neur-alx@agentmail.=
to>
---
 drivers/net/wireless/realtek/rtw88/Kconfig    | 12 ++++++
 drivers/net/wireless/realtek/rtw88/Makefile   |  3 ++
 .../net/wireless/realtek/rtw88/rtw8189es.c    | 43 +++++++++++++++++++
 3 files changed, 58 insertions(+)
 create mode 100644 =
drivers/net/wireless/realtek/rtw88/rtw8189es.c

diff --git =
a/drivers/net/wireless/realtek/rtw88/Kconfig b/drivers/net/wireless/realtek=
/rtw88/Kconfig
index 58916f6..ab71e52 100644
--- a/drivers/net/wireless/rea=
ltek/rtw88/Kconfig
+++ b/drivers/net/wireless/realtek/rtw88/Kconfig
@@ -167,6 +167,18 @@ config RTW88_8723CS
=20
 	  If you choose to build a =
module, it'll be called rtw88_8723cs.
=20
+config RTW88_8189ES
+	tristate "Realtek 8189ES and SmartChip S9082C SDIO wireless network =
adapter"
+	depends on MMC
+	select RTW88_CORE
+	select RTW88_SDIO
+	select RTW88_8189E
+	help
+	  Select this option to enable support for =
Realtek RTL8189ES and
+	  SmartChip S9082C / S9082xs 802.11n SDIO wireless =
network adapters.
+
+	  If you choose to build a module, it'll be called =
rtw88_8189es.
+
 config RTW88_8723BS
 	tristate "Realtek 8723BS SDIO =
wireless network adapter"
 	depends on MMC
diff --git =
a/drivers/net/wireless/realtek/rtw88/Makefile b/drivers/net/wireless/realte=
k/rtw88/Makefile
index 8a6ef91..048db8a 100644
--- a/drivers/net/wireless/r=
ealtek/rtw88/Makefile
+++ b/drivers/net/wireless/realtek/rtw88/Makefile
@@ -55,6 +55,9 @@ rtw88_8703b-objs		:=3D rtw8703b.o rtw8703b_tables.o
 obj-$(CONFIG_RTW88_8189E)	+=3D rtw88_8189e.o
 rtw88_8189e-objs		:=3D =
rtw8189e.o rtw8189e_table.o
=20
+obj-$(CONFIG_RTW88_8189ES)	+=3D =
rtw88_8189es.o
+rtw88_8189es-objs		:=3D rtw8189es.o
+
 obj-$(CONFIG_RTW88_8723CS)	+=3D rtw88_8723cs.o
 rtw88_8723cs-objs		:=3D =
rtw8723cs.o
=20
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8189es.c=
 b/drivers/net/wireless/realtek/rtw88/rtw8189es.c
new file mode 100644
index 0000000..19d50c5
--- /dev/null
+++ b/drivers/net/wireless/realtek/rtw=
88/rtw8189es.c
@@ -0,0 +1,43 @@
+// SPDX-License-Identifier: GPL-2.0 OR =
BSD-3-Clause
+/* Copyright(c) 2026 Alex Novak <neur-alx@agentmail.to>
+ */
+
+#include <linux/mmc/sdio_func.h>
+#include <linux/mmc/sdio_ids.h>
+#include <linux/module.h>
+#include "main.h"
+#include "rtw8189e.h"
+#include "sdio.h"
+
+static const struct sdio_device_id =
rtw_8189es_id_table[] =3D {
+	{
+		/* Standard Realtek RTL8189ES */
+		SDIO_DEVICE(SDIO_VENDOR_ID_REALTEK,
+			    SDIO_DEVICE_ID_REALTEK_8189E=
S),
+		.driver_data =3D (kernel_ulong_t)&rtw8189e_hw_spec,
+	},
+	{
+		/* SmartChip S9082C / S9082xs clone */
+		SDIO_DEVICE(SDIO_VENDOR_ID_SMA=
RTCHIP,
+			    SDIO_DEVICE_ID_S9082C),
+		.driver_data =3D =
(kernel_ulong_t)&s9082c_hw_spec,
+	},
+	{}
+};
+MODULE_DEVICE_TABLE(sdio, =
rtw_8189es_id_table);
+
+static struct sdio_driver rtw_8189es_driver =3D {
+	.name =3D KBUILD_MODNAME,
+	.probe =3D rtw_sdio_probe,
+	.remove =3D rtw_sdio_remove,
+	.shutdown =3D rtw_sdio_shutdown,
+	.id_table =3D rtw_8189es_id_table,
+	.drv =3D {
+		.pm =3D =
&rtw_sdio_pm_ops,
+	}
+};
+module_sdio_driver(rtw_8189es_driver);
+
+MODULE_AUTHOR("Alex Novak <neur-alx@agentmail.to>");
+MODULE_DESCRIPTION("Realtek 8189ES and SmartChip S9082C SDIO wireless =
driver");
+MODULE_LICENSE("Dual BSD/GPL");
--=20
2.56.1

