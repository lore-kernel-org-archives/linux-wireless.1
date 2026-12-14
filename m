Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245202;
	b=bzbA/RrqwPfvIXVjhTqNDADLomHrRaJXxPL9T5oCzHcBD68muvLm3vsoYL1ZFkmfhdPR
	 l+zD09n72zjqlC0nQUK2cVqVX2GHve9BTsHVzgDIONLVWpY+3e7redOwV5JHeF3Di4Jzf
	 3Qn9CAHn3R7OLN7FEbC8EVmVfqBA3JF9fOQldqAIS7McRS6HmPEQ3SNkENhqREupiFu3B
	 kWHF9I69PH3lb7p/eeeIhEBZR/znaIThivbjtuVvaM3b7crwCSv9WjC1Fmtl3QaxYD03s
	 7YSoETr49tUGcopiQnhuBXFxV/+NfTCtmij74v032eFB5MUzs4JhGlI36l8WGM5ib1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245202;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=7zGkUgn71Ua/OcKYSIjLDS0lup3g9a7agRzCEOIemeM=;
	b=WRDpOmxl9jq7bSTAnBD63WxNcHIrJ667N5P/FZpOuBGsj3eF/AU+2TQMSqSIteXJQjaT
	 bHBAmN5TrCayj4etCmlFyMz50kAvyAzLDx6my9R0hGO0Pe4QMCXbFDZtbQhlVrll3SeGj
	 zWE20noHx8A8CvklCqs6Insq1GejxOOwwF1UZhS2G4Gq4bKMgA46mrmJNDlFLMA9mZBaY
	 ihCcWXiaS9d6BupraPFYPsmJyoBAZmWubZOfGs4sepnlA95s2INSjMC9EmuYMj4o69eUy
	 GbRAgt1OwbC/27oqebAd9AF+7CDeWUOXSVj8RDqDOEOfLwiGtl1m+a/K2jFcGgBxV0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=jK3VcLTo;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=grV2d8RG;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878CF606A6BD
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878CF606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=jK3VcLTo;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=grV2d8RG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245189;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=0ozl8l4WmUkPjYAwVvh6elC3HVt7WWwL0+AlMmWXjmY=;
	b=jK3VcLToohbjxxRhXEZ3KqLciF8L2c91znQPEX3FgUZFvOmocHOa1ae9aUTtlsQp
	inDljabfxTT0th7gcshzQM6VGUQ9aA3wQ0aD6fvXsD7PGBg+TXimskZ01dqWBir4oAl
	ASZojQfC40DSHc9N0Hp84P5LlDFYQKjuwkWpSqWfrwhut2ZsC177fi+x8ZLijNT+d6K
	qfDQcTTd+FGDz83cnlaIsVNXYDoVc/KZKrAypd8j7A+Ft29o/hKF3RxGYtl9q840tLn
	KTLtpKoG0ITDOgGdEn/X0lqee80TVKSxgUXNnUf+zMGky5ZCVr1K/Rgxvp52RisNwV4
	IyrKhtU2eQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245189;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=0ozl8l4WmUkPjYAwVvh6elC3HVt7WWwL0+AlMmWXjmY=;
	b=grV2d8RGgdXvPdlKR7M1UZ7IWoe1XI90WiZosZPOQppu9UjrG5GskV9+6HWFuy9y
	jpEKyz6ovhUWHuGzvuo3wRes4LG1eODiToe8n5kDXNp5/69+5KV+u/W+UE2zpFKJFEU
	F7P7OP6SnVl0RmRKAWKlUUe8cJthk2cNTb3PxosI=
Message-ID: <010001a274293e74-cddc434b-a3b0-44e5-8684-eb850e7e4200-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
References:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v3 11/11] wifi: rtw88: add 8189es SDIO driver
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 10:46:29 +0000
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
X-SES-Outgoing: 2026.12.14-24.110.104.197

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
index 7a9ddb7b..16f750d1 100644
--- a/drivers/net/wireless/r=
ealtek/rtw88/Kconfig
+++ b/drivers/net/wireless/realtek/rtw88/Kconfig
@@ -270,6 +270,19 @@ config RTW88_8814AU
=20
 	  802.11ac USB wireless =
network adapter
=20
+config RTW88_8189ES
+	tristate "Realtek 8189ES SDIO =
wireless network adapter"
+	depends on MMC
+	select RTW88_CORE
+	select RTW88_SDIO
+	select RTW88_8189E
+	help
+	  Select this option to =
enable support for RTL8189ES-based SDIO
+	  chipsets. Currently this driver=
 binds the SmartChip S9082C SDIO
+	  device ID (02e7:9082), a bit-scrambled=
 RTL8189ES derivative.
+
+	  802.11n SDIO wireless network adapter.
+
 config RTW88_DEBUG
 	bool "Realtek rtw88 debug support"
 	depends on RTW88_CORE
diff --git a/drivers/net/wireless/realtek/rtw88/Mak=
efile b/drivers/net/wireless/realtek/rtw88/Makefile
index 8e7aa4b3..c9d956b8 100644
--- a/drivers/net/wireless/realtek/rtw88/Ma=
kefile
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
index 00000000..1919b5ff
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

