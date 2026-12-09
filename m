Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820583;
	b=XMlAfBP+CedowuqVvFrSvmC9kBuT63VqcHOrGop9/2tF6PeUWAe5XTm2JdATdcNhuZIC
	 gHxK2QOhoAhHMFDhs7WBEOyr8EFyp1w19ZNO7B47pqDBXqQJ8dAY7fUxmZjC0p8qUJcJD
	 SKXxyN3WiVq7MYITnWDKieFwMcgQvQ0MOsvhafvzOqsr0T8hsG/KKXToS0d2ByMNTs9YX
	 e0RJdfLIu1khg8y3ipgtjvnMScKKULmwc1q8vqwMkje210RzfgOCLJcpD9aBeWkYjD3xR
	 TuSnkgpynuNpyZSUwAHhXPEJj+q71IfFfRk5P8df0lCedReZRgWEiikfSiaKw7/2NwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820583;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=3hiSUjR76uJF1sXHtYQAGiQJJ81+vjVRyq7tn3355ZM=;
	b=Q0CnT0xD+7cYpZA2zzchlL8Mf1DrEbXZlafPkOle1NmJAdLECinbIq/cwVfBRWvegoMG
	 5b3j/qib6Obi3PwjOvr94k9YEs8RiaL+QTsbpw7wR4iMMWMyX4ei0sJZRx3R3wEVdiEje
	 xO2fqFGcVylks9MrNZLO37hmesfyeLzq8k/42H15xSsQHgb0DPqXnHWIW7VjpJRKA1XUs
	 HSaerhk3LAjh00GH6iH7zUp9+Cw9QTe3t1E1de4nlIpeJl/iqHhXlgD8kdCCGli9jtYaX
	 5QAnNEoMBn1HkfGdPfnHnyr3VEi42DdW0rZFbcPHsGtbKVa5+pjuKR5K3tSvjsbl1OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b="jnr5o11/";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=YPKGxK6K;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E13606A69C
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E13606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=jnr5o11/;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=YPKGxK6K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820575;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=5EF8l1ETWF1brYFc6va0revVtGw4t5WidwQMQ5PNdQY=;
	b=jnr5o11/m/wJqdqC8KAkRPUqJW16oVmb4+Gx4F/j6TqUm3C80qymc/gbvyBc1Nm6
	zSLhF5aN2NstFLWBtrJhupmpJE9XUDhvngMzMPhgIAMUg3BctUJPsXaPC17GusioH/s
	fMlkr988MnsZ2tMZLlylGK9rQl18ZC0n1bIqfS2LEuXvRwZkowFZjjPtHNw4RASk4FA
	KWnL0g7E6NttrugimVFT3hbOTUh5wSZ370VBcYnAnUUmhXbPQ9pBBmp7oLmASzn6Pjd
	CJkk4pVHkulx4zLbCzaWZKnD7hFYCJip1X0lq6W9LMdIrzX4zcFq5Yv1mzAtWg8SiAc
	mqJrtyMzxA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820575;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=5EF8l1ETWF1brYFc6va0revVtGw4t5WidwQMQ5PNdQY=;
	b=YPKGxK6KTEqPp0c+9TD9IqF3zv8CjTYwtWqdIkpk3x4MgTwKn2ti3YQVMTHsLBoi
	P/Tu25hEFRHZ/SBEAQCmTrMy1+CRhpVgREsZGyJGIHN10pEWPyQ4WosSXeDYDiPf57A
	x+BRY+5W1gSjRmrt9g+YHZfzHkzGgbXdZ+6RzlHY=
Message-ID: <010001a25ada23b5-133823ef-08fb-459f-9390-2ead63e7044c-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v2 10/10] wifi: rtw88: add 8189es SDIO driver
Content-Transfer-Encoding: quoted-printable
Date: Wed, 9 Dec 2026 12:49:35 +0000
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
X-SES-Outgoing: 2026.12.09-24.110.104.197

Add the rtw88_8189es SDIO bus glue driver binding SmartChip S9082C SDIO
(02e7:9082) to rtw8189e_hw_spec, along with Kconfig and Makefile entries.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/Kconfig    | 13 +++++++
 drivers/net/wireless/realtek/rtw88/Makefile   |  3 ++
 .../net/wireless/realtek/rtw88/rtw8189es.c    | 35 +++++++++++++++++++
 3 files changed, 51 insertions(+)
 create mode 100644 =
drivers/net/wireless/realtek/rtw88/rtw8189es.c

diff --git =
a/drivers/net/wireless/realtek/rtw88/Kconfig b/drivers/net/wireless/realtek=
/rtw88/Kconfig
index 7a9ddb7b..c0da44a9 100644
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
(and SmartChip S9082C) wireless network adapter"
+	depends on MMC
+	select RTW88_CORE
+	select RTW88_SDIO
+	select RTW88_8189E
+	help
+	  Select this option to enable support for RTL8189ES-based SDIO
+	  chipsets, including SmartChip S9082C SDIO (02e7:9082), a
+	  bit-scrambled RTL8189ES derivative.
+
+	  802.11n SDIO wireless network=
 adapter.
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
index 00000000..e3052f69
--- /dev/null
+++ b/drivers/net/wireless/realtek/rtw88/rtw8189es.c
@@ -0,0 +1,35 @@
+// SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
+/* Copyright(c) 2026 Alex Novak <neur-alx@agentmail.to> */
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
+		SDIO_DEVICE(SDIO_VENDOR_ID_SMARTCHIP,
+			    SDIO_DEVICE_ID_SMARTCHIP_S9082C),
+		.driver_data =3D =
(kernel_ulong_t)&rtw8189e_hw_spec,
+	},
+	{}
+};
+MODULE_DEVICE_TABLE(sdio,=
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
+MODULE_DESCRIPTION("Realtek 802.11n wireless 8189es SDIO driver");
+MODULE_LICENSE("Dual BSD/GPL");
--=20
2.56.1

