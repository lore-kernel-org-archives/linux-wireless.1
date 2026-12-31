Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706581;
	b=n+DZwQMM6ofpiAN0rKXRApsNyBfEBFukBeCMJPvoKUtvsMCPbbhHF1koaWRRcCiMro5r
	 mYoEPqnJDj3MkorBISQqXgK0ySAddQAGyHntcGljdbA6V6VrH+YZtX+5a6r7jmJez8wBg
	 J6gS3h17qZ5VYvWvgkuNcwv62sYEf2aCBS5X/N9Oma8Glm/Z8TGK1Y2lFdBgAS+OiMbkv
	 Qie1RfflerxK5UQPc5+GmeYiOFUAe/IZ8LBfC0Z6rkMlGwJtz2par+np5HSf65mXundtQ
	 /K+4xp3jAe1IbldS8ERgdSDo/NQQK4/6rH3lX9KASNIYSVYlXdV3UY92tvWgtKRZ14w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E8fec00XM5ElfPeITHfKKwusXRxozYCBIdzrvhDjytw=;
	b=jafigvlkrLqBLzhANY3mIf5NoB5mcMoF3XJCUgqjWx4NSiRTh8rSHzYUjA1/KuZoOIHr
	 Or5HFBtxLvdwhuf03wcyjwheBIwO6EuER8WX/LE1kF0prVUd+BiKLl8Vd8hfJggv3xW9h
	 1d7tVLcQT4w5p7CcC6qCzW0M5pHIJOSLZFB0HPYfBXpIsThTfngkwskyvyc8mG2i8jbBj
	 iLgKUlpBJLIaDlawK845+4QzYbXzhqIe3uOo4ueS8WI0hmWAPKDz1kld+pvSghXbPr7FC
	 gUaz5x16GTBgzFGNy/vJmrEnqyd7hfCOzIXgPNYuS8o7Ama3pP1W1p2Lz3Mf/0d6s1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDTc7T77;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1631E606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 08:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1631E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDTc7T77
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so62942775e9.3
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 00:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706579; x=1799311379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E8fec00XM5ElfPeITHfKKwusXRxozYCBIdzrvhDjytw=;
        b=aDTc7T77V6nrXEjIv5/h95V366iyJ42Lhs5ttZ5gKzSKBeaVcsYzukyNOq75d9EEdk
         OGHYmSdOqvc+GYWJdcDZ9+tOajMc0VdTNQuijkjXoT6j39U9eM0yzcuCPzEkDzSvZMC4
         UZPvh2rh9k0lJIqjbRDofzwFWGxfN+DPLo84LD33Z9DJvJ2O/n95BhhauWktPyvGzBt3
         wbr49twDZNjxVyEMXc3Q+uPpRsAxbX1CYqueIkcJrQXEvjEI6uN7UwXRlPHt2bZWdPJ3
         /IZ4ZOqvtLfdbWwtOLHuOPDk8CCXhOyha/AJPKptJYMg3USAFsV8fwbz6UG/SEmqu9x4
         jDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706579; x=1799311379;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E8fec00XM5ElfPeITHfKKwusXRxozYCBIdzrvhDjytw=;
        b=QjKrmjNqs3nOmeZxbzQ2n1lbpSYsEgEfODORpJcmt6W9StuSX1c7uhHrqh1E3rnzTk
         6YOEeN3lWFxFv4s0SsXwWqbHahlFcWZjTfGyPQNT+bt4a5o9K9R+8BW3+tF8mMMPvc4B
         AH26sDhYbuKSnsJtbjmkoQAHHlH6i7HuXYvSUheCG13GiVW+Uv1giEx948nx25STDXHd
         xIvCQCdBJpCmVe5YKqgE8ly4gpwq8rneHepemS9u7Zh+EVZWybK/nY70tfgG40uITu0x
         cXtgH8lwzYn3yZVg1ER2u5PWwEd1p3GOEUaKbFa2Jl+6BvYaqYwmx+rRI3Re3G5IdMXI
         9zuA==
X-Gm-Message-State: AB4q+uFRpj8hYcDYa/NJcf/+AzUJc03R7ZuJBKg+a6QHAbl8tkLB0Fah
	JyKHAD9OrW0+TJKqlkJG3N1Up/lfvEEobgAlgqHvy6SSHtLzcq12CWs8
X-Gm-Gg: AZFdTZdw/ZtYQrzSRiGk+oVFfa+iG+Ae2QoxwE8oGruBj7Lbum3QjyHbWtHifK8bn8f
	325zVfw+Iory+z3s8hGcBO48rkJc7+Cc4bDxYLk8TYc25WTU/PXk89+ZqdtftH+OO1JM1eMzLI0
	YeIoiNyW3DHuPAOqOtn7fnmX63eP/tL8PclfbNyyBmC0DxPC/AuLHvajfaBTqDRahqZlQIQxLq8
	b5wXH5Zj8vIwqTd1rJRgk7d7CeO7PIsDl2acWUrltSHlUGuNK2IqrjaGCPdqH0YKP3icdVVkp8V
	gbLUbNRauNFDgPXZg/LSJD0ODEX+2HDlTIajt7o3HTcyqf8slvDk+3uF7BEQdHwWMYXutWNYE1d
	bR34g33xkeRV622QKIx+rMPjv9IhnBlte6EUvAsppgBvSHzyEADs+ZuQB4D1c0KDA26egoxUGPB
	fADH0ET7jh16TrPuxpClSM1ZUtQIP9OPX+nMSYxXxhEYggIS2iE0pJzzGH/PRfUu5yuZcJtOXpF
	k6+RDkWeTAC1kvG4+gbAJUveakB0Vjn9iAutYOMVKiLANAyyuAf82L/YunjCYEcOVYk9OfJ0Ezx
	izuOr8qV6h0+XRE7+p8ZLEtH54rRfZVnmg5o4EAuqwN4LMxuD9Xn
X-Received: by 2002:a05:600c:3baa:b0:4bd:d328:83d4 with SMTP id 5b1f17b1804b1-4bdd3288777mr413004735e9.3.1798706579507;
        Thu, 31 Dec 2026 00:42:59 -0800 (PST)
Received: from alex-laptop ([2a00:6020:4693:df00:49f3:259:c12c:30f0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm900276995e9.3.2026.12.31.00.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:42:58 -0800 (PST)
From: Alexander Mergel <alexion4@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	Alexander Mergel <alexion4@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtlwifi: usb: keep register buffers in separate cache lines
Date: Thu, 31 Dec 2026 09:42:16 +0100
Message-ID: <20261231084216.26653-1-alexion4@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The buffers for register accesses are 4-byte slots in one contiguous
array. Each slot is mapped for DMA on its own, so several slots share a
cache line. This breaks on machines without coherent DMA when two
threads access registers at the same time:

 - Thread A waits for a register read. The device stores the reply in
   A's slot in memory.
 - Thread B reads another slot in the same cache line, which pulls the
   old content of A's slot into the cache, and then stores the value for
   its next register write there. The cache line is now dirty.
 - Writing back that line replaces A's reply with the old content.

Thread A then gets the value of some earlier register access, and no
error is reported. Since the baseband registers are updated with
read-modify-write, the wrong value ends up in the chip.

On a Raspberry Pi Model B Plus (ARM1176) with an RTL8188CUS stick this
made the receiver go deaf after one to three hours. The connection was
lost, scans found no networks, and only reloading the driver helped. A
trace of the register writes showed rtl92c_dm_watchdog() running at the
same time as rtl92cu_phy_set_bw_mode_callback() during a background scan
when the first wrong value was written, for example 0x252d2d2d instead
of 0x00000b40 to register 0xd00. 0x2d2d2d2d is a TX power setting that
had been written to another register shortly before.

Writes have been using these buffers since they were made synchronous.
Before that, the CPU did not store to the slots at runtime, so the
shared cache lines did not get dirty.

Place the slots far enough apart that each has its own cache lines.
Nothing changes where dma_get_cache_alignment() returns 1.

A test which reads registers with constant values from two threads, each
also writing a register after every read, got 6315 wrong values in
118127 reads without this change and none in 124419 reads with it.

The bug was tracked down with the help of an AI assistant (Claude Opus
5.6), which also wrote the fix, the test and this description.

Fixes: 178cc55d5129 ("wifi: rtlwifi: rtl_usb: Use sync register writes")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alexander Mergel <alexion4@gmail.com>
---
Tested on a Raspberry Pi Model B Plus with 6.18.65 (Raspberry Pi OS
kernel) and an Edimax EW-7811Un (7392:7811). The patch applies there
unchanged. On rtw-next it is only compile-tested (x86_64, W=1).

Without the patch the stick stopped receiving four times within about
twelve hours. With the patch it has been running for 48 hours without
getting stuck.

The test is a debug module parameter that is not part of this patch. I
can send it if that is useful.

 drivers/net/wireless/realtek/rtlwifi/usb.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/usb.c b/drivers/net/wireless/realtek/rtlwifi/usb.c
index 0048591c2..08f96a13c 100644
--- a/drivers/net/wireless/realtek/rtlwifi/usb.c
+++ b/drivers/net/wireless/realtek/rtlwifi/usb.c
@@ -8,6 +8,7 @@
 #include "ps.h"
 #include "rtl8192c/fw_common.h"
 #include <linux/export.h>
+#include <linux/dma-mapping.h>
 #include <linux/module.h>
 
 MODULE_AUTHOR("lizhaoming	<chaoming_li@realsil.com.cn>");
@@ -57,6 +58,15 @@ static void _usbctrl_vendorreq_sync(struct usb_device *udev, u8 reqtype,
 		       value, status, *(u32 *)pdata, reqtype);
 }
 
+/* Every slot is the target or source of its own DMA transfer. Slots must not
+ * share a cache line: on non-coherent machines the CPU writing to one slot
+ * could otherwise overwrite what the device has just stored in another one.
+ */
+static unsigned int rtl_usb_data_stride(void)
+{
+	return ALIGN(sizeof(__le32), dma_get_cache_alignment()) / sizeof(__le32);
+}
+
 static u32 _usb_read_sync(struct rtl_priv *rtlpriv, u32 addr, u16 len)
 {
 	struct device *dev = rtlpriv->io.dev;
@@ -68,7 +78,8 @@ static u32 _usb_read_sync(struct rtl_priv *rtlpriv, u32 addr, u16 len)
 	spin_lock_irqsave(&rtlpriv->locks.usb_lock, flags);
 	if (++rtlpriv->usb_data_index >= RTL_USB_MAX_RX_COUNT)
 		rtlpriv->usb_data_index = 0;
-	data = &rtlpriv->usb_data[rtlpriv->usb_data_index];
+	data = &rtlpriv->usb_data[rtlpriv->usb_data_index *
+				  rtl_usb_data_stride()];
 	spin_unlock_irqrestore(&rtlpriv->locks.usb_lock, flags);
 
 	wvalue = (u16)addr;
@@ -88,7 +99,8 @@ static void _usb_write_sync(struct rtl_priv *rtlpriv, u32 addr, u32 val, u16 len
 	spin_lock_irqsave(&rtlpriv->locks.usb_lock, flags);
 	if (++rtlpriv->usb_data_index >= RTL_USB_MAX_RX_COUNT)
 		rtlpriv->usb_data_index = 0;
-	data = &rtlpriv->usb_data[rtlpriv->usb_data_index];
+	data = &rtlpriv->usb_data[rtlpriv->usb_data_index *
+				  rtl_usb_data_stride()];
 	spin_unlock_irqrestore(&rtlpriv->locks.usb_lock, flags);
 
 	wvalue = (u16)(addr & 0x0000ffff);
@@ -918,7 +930,8 @@ int rtl_usb_probe(struct usb_interface *intf,
 	}
 	rtlpriv = hw->priv;
 	rtlpriv->hw = hw;
-	rtlpriv->usb_data = kcalloc(RTL_USB_MAX_RX_COUNT, sizeof(u32),
+	rtlpriv->usb_data = kcalloc(RTL_USB_MAX_RX_COUNT,
+				    rtl_usb_data_stride() * sizeof(__le32),
 				    GFP_KERNEL);
 	if (!rtlpriv->usb_data) {
 		ieee80211_free_hw(hw);

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.53.0

