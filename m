Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603995;
	b=rnZgXc3oqWBwjrruoddiu+13iwgfAWrc+xkXdkAkM49Ox5PgA2NRGZHZwK7K8LCH4lUk
	 7rb84Hwb/0sfS3ckNCRHzwbNOKPGZJ137CwFkpDcC/PDdQnUhxNh0FR7TZvh8GXgcTzVV
	 S6siDj2BNI4vlyDd3sFdNr5WGx8XjOcCCJVLdyPP28AwgBZ5wEYa80gSSKgL1J3mfZb+5
	 dHj9b6/6zWOutBe2l1lRnR+rzXCPJ5TfLtZ7WeJTLjV0q5smJOv88RIHSvWCKNm3w+IP3
	 FBHRXOtZZvp1mEFJmL2d8XxNo0H2YbxddA9Gl9aRgRAmBuaaEGoz42oDU5PaS/4mygw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4c3/vT9jqnv6+JrrtNq8RBaEH47VJrAYTUd7jtJKfDQ=;
	b=ZcsA4OYkvhX5QuSeYgHjRA9PJuDyCGcOYgODp/JIp6GKb0sSFOs9VUy89XmNTRyx8yOl
	 RGmm5uRVcKjQG6YTw9QrBgPtzAw2VxISM6ubBIGvQkopskebLV7mGQLdCGSBVKL5pqUVK
	 GqLyCvQVcH0guVTgaAco6jGMHGnrQ/xKG6VLzcSqda8yXrzBmsFLKIb/MWDv2JpTtK/nL
	 qfilCQb5Tm4o14+xfIA+m6Xe+sufh2M+4wOlS5TlKvMRQwcPmbwHPO8O/J+eSFP5Ho5zX
	 6VI5OqR1IRFjYE+m3zTIGMRj2ASrTBLF21Moq0IblO2lmedulhtyFyUBuaOGiviymYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jjdev.com;
	spf=none smtp.mailfrom=jjdev.com;
	dkim=pass header.d=jjdev-com.20260707.gappssmtp.com header.i=@jjdev-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="CutC9Z/1";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E2D606A31F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 00:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jjdev.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=jjdev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jjdev-com.20260707.gappssmtp.com header.i=@jjdev-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CutC9Z/1
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so3583947c88.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 16:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jjdev-com.20260707.gappssmtp.com; s=20260707; t=1796603994; x=1797208794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4c3/vT9jqnv6+JrrtNq8RBaEH47VJrAYTUd7jtJKfDQ=;
        b=CutC9Z/1z8cxGIe7zZ2wred1EZumI2TDJsszCiFnbU9mOOsuWYtcaDf9ZeqHizV23x
         vPbrgJVuGzv7U5r0RW2ag2atKysssztuy/1dCcawZRZmzH4507N86g21svmvyVSpdkrU
         8ypmkpPx7zh5zqc2X0gqsIoqEcDc90ing2WDm24Tk1mfcyjncOuViz+ljLbegh1PX0l8
         nVnvnpXF8oJWPFuSg1ZmN0uICULiMCjCXnm/C7XKdi1tTUakFW/dBWbpcJqO+optwC9u
         O+EeZby9IZVMVAInwxwr48QEyC9z9Z1Wv1pYD14UipJlUkgQMH5uy/zrnWs4eXeS88Mg
         fIRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603994; x=1797208794;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4c3/vT9jqnv6+JrrtNq8RBaEH47VJrAYTUd7jtJKfDQ=;
        b=RHNjwy96wtHi7fVGxe+z+VCc0RiOTdemL4xXpxefinJL+7jrDuayjJsiefyyeRWY4H
         fGQl2pvj3U81tzlVmUlhWHldSmWTki8K3bJFfrEOUUIsTeIIqkvWfPurw+YEn8XsRM4W
         eg9MLzQPJP29I6ZYRYobLtrh/uktcZiLxB2FPfiB3pfBS1dwFfsx8+LPRvPr82qNvQcr
         wBOrBNdQp6APzWlmBmZEFsYoQjqRhEVubY1u0TWpslREnJa2CjBVu4XLf1mDdAHSbYV/
         spmpLISk95Ae+EwsU0n3dSgRhEWeaRyIIqMlbiHgBnjU9BQOBHWiPP9vpjAl9kALMUr9
         +sig==
X-Gm-Message-State: APuU4Z/MBIxDaDDMhBdf7isNdQIOuo7uayvBjVh/SJM5ny8/MmL2hC8E
	5jReUPTaLMwEfb6LoESYSlPvRkowR40naRWlftT0EXGPQ+emcQjLxOhWt+gbYMb0GPNdcznoqZQ
	3Xl9psY8F
X-Gm-Gg: AZFdTZcMrFqiUEToEZ5GnvGxFRWWptsmqccvdK1GTUtcBP9GHpNRiaN5owHCnZ6kpUZ
	7YKghIIU6+GitMnRUDhCUk3b4vj133d0SsWwlGfpipLDcUdI/LSsqRN0D9hFNr3BEJCwSbEvZZe
	tvSnFRNXrSN7HZWLngKimFCSYgyYvcP2kfgkWi306TM+sbfioM+p3S4O//fDm9wMqY1eBH2Rk2w
	fNheSJ3qaWjDWKLuSDbTj8p1i8hXOhrNpWIf4Uebq6pzgXOLBTTJsqIo9u5OeEI909K7isgh8WE
	6u65PFfLjUGzBT9pKIrJ19tHnDiYp5SRMaRyCFSkMV104ICCuWEr+gBxJ724GJWy+HVcT2CYB7r
	lTf25BeR95AWMWp8GP0CgJVsz7pn0TDg2iZq+nx46qvCpWLSBVp8sJ6bMO8PSHwM4SNZKzUL83Z
	qu74TKrdjDmP67eS8FhfkVdYyKTHGfbLUPk3O6OOuC53bvnqMf4Ks5bCfuCkdWumzgj/3sE23re
	9b8o0vzowg7OSm5Nnhr4aXlp9nb8F9KygQ/C+u5TZaIdtVNrrjRZjI9dELvrGXAl/EcOqXKGzMb
	JrdgWy1XJH7JFreSUh0httAsnfHMJNeh/9pI/Gyo1XWPRaGm6Zj2BEP2KwisfjO4MfZgZnyn7kf
	L9mkYm8CIhC4yfu1vretc4C5V
X-Received: by 2002:a05:701a:ca04:b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b5d711e318mr8720716c88.40.1796603994055;
        Sun, 06 Dec 2026 16:39:54 -0800 (PST)
Received: from jjbox.local.ftr ([47.154.8.102])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm30283346c88.6.2026.12.06.16.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:39:53 -0800 (PST)
From: John de la Garza <john@jjdev.com>
To: linux-wireless@vger.kernel.org
Cc: John de la Garza <john@jjdev.com>
Subject: [PATCH wireless-next] wifi: zd1211rw: add led module param
Date: Sun,  6 Dec 2026 16:39:14 -0800
Message-ID: <20261207003914.68815-1-john@jjdev.com>
X-Mailer: git-send-email 2.56.1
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

The usb stick has a bright blue LED.  It is nice to have an option to
turn it off.  Setting led to 0 disables the light.

Signed-off-by: John de la Garza <john@jjdev.com>
---
 drivers/net/wireless/zydas/zd1211rw/zd_chip.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/zydas/zd1211rw/zd_chip.c b/drivers/net/wireless/zydas/zd1211rw/zd_chip.c
index 3bb51dc8d035..8933bf21d133 100644
--- a/drivers/net/wireless/zydas/zd1211rw/zd_chip.c
+++ b/drivers/net/wireless/zydas/zd1211rw/zd_chip.c
@@ -12,6 +12,7 @@
 
 #include <linux/kernel.h>
 #include <linux/errno.h>
+#include <linux/moduleparam.h>
 #include <linux/slab.h>
 
 #include "zd_def.h"
@@ -19,6 +20,10 @@
 #include "zd_mac.h"
 #include "zd_rf.h"
 
+static bool led = true;
+module_param(led, bool, 0444);
+MODULE_PARM_DESC(led, "enable led control on some systems (default 1 on)");
+
 void zd_chip_init(struct zd_chip *chip,
 	         struct ieee80211_hw *hw,
 		 struct usb_interface *intf)
@@ -1313,6 +1318,9 @@ int zd_chip_control_leds(struct zd_chip *chip, enum led_status status)
 	};
 	u16 other_led;
 
+	if (!led)
+		status = ZD_LED_OFF;
+
 	mutex_lock(&chip->mutex);
 	r = zd_ioread16v_locked(chip, v, (const zd_addr_t *)a, ARRAY_SIZE(a));
 	if (r)
-- 
2.56.1

