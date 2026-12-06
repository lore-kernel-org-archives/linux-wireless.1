Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556985;
	b=ANmSbA3EpDkOk1BH68gBMOcrKjWtG1ILr0mFC26VcHhA2+UBXPatWbQErP/6FIaEK2BD
	 j36k/eH1oGUrOBbe2zXNg2aw0ZLsvjX/ZnXg6dsxm3NyeU6cAMrS3JWTN6yaeryfdzPEO
	 HkHIT6I+qRhYS/Rl546nmZzQ4npjjZjO9MGJJ1dfR0G0w5iBTfWOFCgNff15td4ookE5S
	 mTX1AEE8NchJPF9YjhZm/lbgdXzN5UlOZfaI9Oga9Dn94x+AMV9lnizHDRpXypinBtFSc
	 Wg7YGSadLWCLvFGoB9f3ycH4vD3YM5duVabHqacJPDGqZrquNbVLIBwePo6wdL7zOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556985;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=tHw9G3tR0qkCAJnApaQftlLlHPE/1yerxi535+Gg9Mo=;
	b=zLCpqthVxSxVSKkNZMwcMDZ38jRC2mmQAWuCjPZxAqzjSoXFz2MdlMPZJNVhljiYJeeZ
	 4ph+UyrqO9rpR+t7G4Pr8cp0Mgyh4pDXymgJ34D982hHC2pzfem6dI9A4KuhX2Aoi0xjx
	 2ZUPRrH2So9LHyYpG3lLz7WxRor1GCx4UUMOYvbhQQeBDb/yldCG3kbM9ZAVUq05zOEWW
	 3fmUR8bUQrrHdl1SXOl4OrzFWmZsyByFNQemF58itEbHibrHPvRRYT/Zz+HINH6O6Si9E
	 6FDm6MnZGTkxS0JzusKbi3/Zzi3O0OtDTfyTF0vwcQEbYIlk7MkuSsl/iUrD4Dl7i1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=YplFm8bV;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="nRIB/CJ6";
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B43606A324
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 11:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B43606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=YplFm8bV;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nRIB/CJ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796556979;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=kqtnek6wvbqptgZl8wl3WsRBYTbDguXCHZ/y7OPbFeA=;
	b=YplFm8bVTdOaIoU4yhelCU6AZRS0HeItXhC0OxCvy+/p3Ymyh4+M0x/jxWyTA88+
	EaeqFnhCrgPAW1QAf5s480adD9inCOif2mR+TFcs+wekRH8O8LWLi8anOBp89VNM0AS
	+2JKOEQgxY4Z0I0Zm2l1hPPJSsK0IM8yhNekbeKpjw7m5BWzbOcaMT0GwcV3UZl0jp+
	qHVSpIiKzDEYcmbY0W4pLnHLZ/vc+oRQcfZidj67xAFfvLHnJ16SYQUce2FnfNyQ7R5
	iv3vOBCTKCTwqjhf/++I0MZRULzpMtYTz+bDY6earxYBvtXIHJrXF9jZ92gUr33tzye
	bFc459VixQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796556979;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=kqtnek6wvbqptgZl8wl3WsRBYTbDguXCHZ/y7OPbFeA=;
	b=nRIB/CJ6L1Ghf/kCR7xSDAx9penIj+s7lorj2R88uvcPjL0I37jLDbZlE3l4BE2O
	9NBxjgMwtZrbUEsWNIR6YMMkeNJC1cvRsUAABdNkg62mO8s/a591KmSQrmXVY6bwJMT
	Fk5qK+282tXbJfTLwYaP7qEUxbsrIqAvx1k3dLL8=
Message-ID: <010001a24b23fe41-af000176-1404-4fc7-b2f8-d058dfd98a51-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
References:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v1 8/8] wifi: rtw88: add S9082C SDIO driver
Content-Transfer-Encoding: quoted-printable
Date: Sun, 6 Dec 2026 11:36:19 +0000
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
X-SES-Outgoing: 2026.12.06-24.110.104.197

Add the SDIO glue driver (rtw88_s9082cs) and Kconfig/Makefile wiring for
SmartChip S9082C (also marketed under the S9082xs alias, SDIO ID
02e7:9082).

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/Kconfig    | 12 +++++++
 drivers/net/wireless/realtek/rtw88/Makefile   |  3 ++
 .../net/wireless/realtek/rtw88/rtws9082cs.c   | 34 +++++++++++++++++++
 3 files changed, 49 insertions(+)
 create mode 100644 =
drivers/net/wireless/realtek/rtw88/rtws9082cs.c

diff --git =
a/drivers/net/wireless/realtek/rtw88/Kconfig b/drivers/net/wireless/realtek=
/rtw88/Kconfig
index de1f005e..f8e37b73 100644
--- a/drivers/net/wireless/r=
ealtek/rtw88/Kconfig
+++ b/drivers/net/wireless/realtek/rtw88/Kconfig
@@ -270,6 +270,18 @@ config RTW88_8814AU
=20
 	  802.11ac USB wireless =
network adapter
=20
+config RTW88_S9082CS
+	tristate "SmartChip S9082C SDIO=
 wireless network adapter"
+	depends on MMC
+	select RTW88_CORE
+	select RTW88_SDIO
+	select RTW88_S9082C
+	help
+	  Select this option to =
enable support for the SmartChip S9082C
+	  (including the S9082xs alias) =
802.11n SDIO wireless network adapter.
+
+	  If you choose to build a =
module, it'll be called rtw88_s9082cs.
+
 config RTW88_DEBUG
 	bool "Realtek rtw88 debug support"
 	depends on RTW88_CORE
diff --git a/drivers/net/wireless/realtek/rtw88/Makefile =
b/drivers/net/wireless/realtek/rtw88/Makefile
index 6ff5c9e4..4df6a468 =
100644
--- a/drivers/net/wireless/realtek/rtw88/Makefile
+++ b/drivers/net/wireless/realtek/rtw88/Makefile
@@ -112,6 +112,9 @@ =
rtw88_8814au-objs		:=3D rtw8814au.o
 obj-$(CONFIG_RTW88_S9082C)	+=3D =
rtw88_s9082c.o
 rtw88_s9082c-objs		:=3D rtws9082c.o rtws9082c_table.o
=20
+obj-$(CONFIG_RTW88_S9082CS)	+=3D rtw88_s9082cs.o
+rtw88_s9082cs-objs		:=3D=
 rtws9082cs.o
+
 obj-$(CONFIG_RTW88_PCI)		+=3D rtw88_pci.o
 rtw88_pci-objs			:=3D pci.o
=20
diff --git a/drivers/net/wireless/realtek/=
rtw88/rtws9082cs.c b/drivers/net/wireless/realtek/rtw88/rtws9082cs.c
new file mode 100644
index 00000000..d3c32cc1
--- /dev/null
+++ b/drivers/net/wireless/realtek/rtw88/rtws9082cs.c
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright(c) 2026 Alex Novak =
<neur-alx@agentmail.to> */
+
+#include <linux/mmc/sdio_func.h>
+#include <linux/mmc/sdio_ids.h>
+#include <linux/module.h>
+#include "main.h"
+#include "rtws9082c.h"
+#include "sdio.h"
+
+static const struct sdio_device_id rtw_s9082cs_id_table[] =3D {
+	{
+		SDIO_DEVICE(SDIO_VENDOR_ID_SMARTCHIP, SDIO_DEVICE_ID_S9082C),
+		.driver_data =3D (kernel_ulong_t)&s9082c_hw_spec,
+	},
+	{}
+};
+MODULE_DEVICE_TABLE(sdio, rtw_s9082cs_id_table);
+
+static struct sdio_driver rtw_s9082cs_driver =3D {
+	.name =3D KBUILD_MODNAME,
+	.probe =3D rtw_sdio_probe,
+	.remove =3D rtw_sdio_remove,
+	.shutdown =3D rtw_sdio_shutdown,
+	.id_table =3D rtw_s9082cs_id_table,
+	.drv =3D {
+		.pm =3D =
&rtw_sdio_pm_ops,
+	}
+};
+module_sdio_driver(rtw_s9082cs_driver);
+
+MODULE_AUTHOR("Alex Novak <neur-alx@agentmail.to>");
+MODULE_DESCRIPTION("SmartChip S9082C SDIO wireless driver");
+MODULE_LICENSE("GPL");
--=20
2.56.1


