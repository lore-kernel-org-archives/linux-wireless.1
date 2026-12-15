Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368066;
	b=WaJTw/NXsbkiphwHYJPumW3/M+eBP39GbYhTFuFmOuJuhuA8LqwKjgBAWrTNqzpS/kul
	 FGuFqd4n/cyZhHeOmTaspFtdN0cudam/3i3znGhK82gnUaznul4XFF6zdb+Wfr/HPmCul
	 fFMQSnH6UZEUMjFpOsLSpvOY7jBgT+UsvW/1yjYck0tPsPfNuX4JqxHv+DVe0RBPgNOYs
	 Tmm5ORivknPmc/ANuOxKXdIAoB2JDxxTzuI2yygL5gR/qbzoEPiGxEfii5GnckmRS+L02
	 nh43/azM9hEiflsDKMUr8cyAiO/m3HO5QS5HtksLa7kLJF2pdwPypjfV6PyntsEnIxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368066;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=rO52furKzfjRNeFw2XuKmJnaa519OG537rtiR849wcg=;
	b=ZVBiX6ksI7wcV0HPgK2Rm0njaXMd5JV9MHzfnB0yzwWc8C7Cqkv1tfQgVq7GlI8PIjEz
	 sdSNQEuaOZecKTke7yqzO45lLhbkqAIRWtmB7XMZc+jjxIey+47aEek2GyYQ+XAh6/vL+
	 eXXm++CLu14VHkm4nIFcnQNz3GRFn8y2+2F69HxcR3H1o+Rba0ujIySPstiysCG28Yuk+
	 5E/BriD0a+45jGHB7xiPWUt61esdcpKdzW0VAUNWa+Zv7Wo55tuAsa5zENZQiKIuuXx+G
	 Y9PyzHoPriqGOLTcoR/Vwqj1zETpAWQGcfMxsMnKjWBqWGdg9T4kamC4W46Ur/E2YnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b="G/Yh+Vz3";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=DPxV7ndB;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3772360A2614
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3772360A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=G/Yh+Vz3;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=DPxV7ndB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797368066;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=OA4G6Rf56reF5x2eEKQskw7fQGNlbc1dOLft+QQpDS4=;
	b=G/Yh+Vz3d7fexsFWfQRsYD3ciaK9w19swR0uX25KiCN2URGjhVB4iCPirfaZSNc0
	QMCI8y7Is6VOd6rOl1Xx+hdDWiZUcWK8WYH+jXaf52QlsTJyqgCPl9V+q7DivvdBZ+x
	ew0WA7Ot/iIgPqSMyGbMMNoLYWtZiQED8HzuxdH6ylCU90iG7sVJJGoDw7IVLtLxVZY
	DhslHbqB/mrIzW+rhUyfqsJgbVYA0EQkW/P/5Kz2FDDioPm1Fazg/Fi1xw+V4PrDZ04
	eSQlIbcZSot9i6srWdA88ELnKSCG77ZE2xiSgBf9+KmMwlp769u4VjPUnStSA92VyBn
	LiNr0+XKuA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797368066;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=OA4G6Rf56reF5x2eEKQskw7fQGNlbc1dOLft+QQpDS4=;
	b=DPxV7ndBfTJRrwPzqgC+QDgEhyirn3H7cs/qyEiv1aG4rbrfXh8psekwaRF4TKJj
	zKuqDWSqQJb85CxQN21jqqPEYFcLrF2jO929cWfg46l0v224Z6ooQ2k4ElPukK58xUP
	wuTokma+PkZFGImDrJpp4EcybZul9S5A/CLrLqWU=
Message-ID: <010001a27b7c2f3f-1298af1d-9c66-48f0-b403-530d2dce6a75-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
References:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v4 11/11] wifi: rtw88: add 8189es SDIO driver
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 20:54:25 +0000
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
X-SES-Outgoing: 2026.12.15-24.110.104.197

Add the rtw88_8189es SDIO bus glue driver binding SmartChip S9082C SDIO
(02e7:9082) to rtw8189e_hw_spec, along with Kconfig and Makefile entries.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/Kconfig    | 13 +++++++
 drivers/net/wireless/realtek/rtw88/Makefile   |  3 ++
 .../net/wireless/realtek/rtw88/rtw8189es.c    | 37 +++++++++++++++++++
 3 files changed, 53 insertions(+)
 create mode 100644 =
drivers/net/wireless/realtek/rtw88/rtw8189es.c

diff --git =
a/drivers/net/wireless/realtek/rtw88/Kconfig b/drivers/net/wireless/realtek=
/rtw88/Kconfig
index 7a9ddb7b3228..16f750d13c79 100644
--- a/drivers/net/wireless/realtek/rtw88/Kconfig
+++ =
b/drivers/net/wireless/realtek/rtw88/Kconfig
@@ -270,6 +270,19 @@ config =
RTW88_8814AU
=20
 	  802.11ac USB wireless network adapter
=20
+config RTW88_8189ES
+	tristate "Realtek 8189ES SDIO wireless network =
adapter"
+	depends on MMC
+	select RTW88_CORE
+	select RTW88_SDIO
+	select RTW88_8189E
+	help
+	  Select this option to enable support for =
RTL8189ES-based SDIO
+	  chipsets. Currently this driver binds the =
SmartChip S9082C SDIO
+	  device ID (02e7:9082), a bit-scrambled RTL8189ES =
derivative.
+
+	  802.11n SDIO wireless network adapter.
+
 config RTW88_DEBUG
 	bool "Realtek rtw88 debug support"
 	depends on RTW88_CORE
diff --git a/drivers/net/wireless/realtek/rtw88/Mak=
efile b/drivers/net/wireless/realtek/rtw88/Makefile
index 8e7aa4b383a2..c9d956b86aa6 100644
--- a/drivers/net/wireless/realtek/=
rtw88/Makefile
+++ b/drivers/net/wireless/realtek/rtw88/Makefile
@@ -52,6 +52,9 @@ rtw88_8723x-objs		:=3D rtw8723x.o
 obj-$(CONFIG_RTW88_8189E)	+=3D rtw88_8189e.o
 rtw88_8189e-objs		:=3D =
rtw8189e.o rtw8189e_table.o
=20
+obj-$(CONFIG_RTW88_8189ES)	+=3D =
rtw88_8189es.o
+rtw88_8189es-objs		:=3D rtw8189es.o
+
 obj-$(CONFIG_RTW88_8703B)	+=3D rtw88_8703b.o
 rtw88_8703b-objs		:=3D =
rtw8703b.o rtw8703b_tables.o
=20
diff --git a/drivers/net/wireless/realtek/=
rtw88/rtw8189es.c b/drivers/net/wireless/realtek/rtw88/rtw8189es.c
new file mode 100644
index 000000000000..1919b5ffb9b2
--- /dev/null
+++ b/drivers/net/wireless/realtek/rtw88/rtw8189es.c
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
+/* Copyright(c) 2026 Realtek Corporation
+ * Copyright(c) 2026 Alex Novak =
<neur-alx@agentmail.to>
+ */
+
+#include <linux/mmc/sdio_func.h>
+#include <linux/mmc/sdio_ids.h>
+#include <linux/module.h>
+#include "main.h"
+#include "rtw8189e.h"
+#include "sdio.h"
+
+static const struct sdio_device_id rtw_8189es_id_table[] =3D {
+	{
+		SDIO_DEVICE(SDIO_VENDOR_ID_SMARTCHIP,
+			    SDIO_DEVICE_ID_SMARTCHIP_S=
9082C),
+		.driver_data =3D (kernel_ulong_t)&rtw8189e_hw_spec,
+	},
+	{}
+};
+MODULE_DEVICE_TABLE(sdio, rtw_8189es_id_table);
+
+static struct sdio_driver rtw_8189es_driver =3D {
+	.name =3D =
KBUILD_MODNAME,
+	.probe =3D rtw_sdio_probe,
+	.remove =3D rtw_sdio_remove,
+	.shutdown =3D rtw_sdio_shutdown,
+	.id_table =3D rtw_8189es_id_table,
+	.drv =3D {
+		.pm =3D &rtw_sdio_pm_ops,
+	}
+};
+module_sdio_driver(rtw_8=
189es_driver);
+
+MODULE_AUTHOR("Alex Novak <neur-alx@agentmail.to>");
+MODULE_DESCRIPTION("Realtek 802.11n wireless 8189es SDIO driver");
+MODULE_LICENSE("Dual BSD/GPL");
--=20
2.56.1

