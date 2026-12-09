Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787321;
	b=5jfvcAF1nF1kE59Gzznb1kw/uBZxX2qDhibi3PARkPWBjbBT9fjdB3R5Ceej5Zpa6syK
	 nf+acHWqtWzPz0SrWs3bjA5XLz6W8JLug7oUZ/e5ewprrUEABpSIfqnY8Q2WyEOhBGSUC
	 l9Kqs585/i3328h09a1253d3mBkt56x8/HSd0ZWxig6Tsou9agzTnFK0YSTF3m9md70Ju
	 mjjb1T+vFSC9riWRYRCbtY32BjSJ7z/HknMRuNDdc0zurQWMBnFVo8iAqYWxAEbSK7GAu
	 yzNEcHtn3OqSPDwYVSu1idCaZPKlKyl5JchKKVFGhkKB6GSiDiw9B7UqD7eGbkrdyoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mbauP5nKMBLlgyMZbtzpkrG2yYVdTEYbA5cTKGTpZEY=;
	b=FZVrKg3o2xkXnWJAE3L0IeVYPqti5JyENRjlopeDUWQjQCQSWJEknsKmwpDj+Sd92GfQ
	 HooLSB3PHTGrH9UqnkqvTdfKcc14f/8iVWsrmb1PRZnqBZlr8R3+ImVy6HU/udOwan0Iv
	 JfbM8uBne+GAYDkftiHgiku98Z04CppVAHWS2NZdd2MWdFzF1jguKbyX1PHLtqtzuL5eL
	 BwmiNhZTt9JubDcNnNMGpP3bAjIaWgyGx4WuTANzXkjb+bi0z4DQR3YtLrQ3rz708oEA5
	 PPSr/bcOFpfRvHN4ld4yrhSy8FUcL91a0hG747zjqnczaQwbvXjmCQ7Amvey9HD3L3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/tFDovY";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C0C606A32D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 03:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C0C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/tFDovY
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2efe591a1f6so1873715ad.2
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 19:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787321; x=1797392121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbauP5nKMBLlgyMZbtzpkrG2yYVdTEYbA5cTKGTpZEY=;
        b=l/tFDovYVe3nmtF42W/P4HA564Og1Lj0W64GVB/ZkOsTVr/65BYZ7aCvNmq0SGXHL+
         ISHeOGyW3TbCmjd/br5laZFBgFCZ15uNI3kQ07moUuB20xp82+c2fs+j2OZebZyLmJKN
         p091pBhhNDloabUa9n+vPo5Y4amLEJx7TG5Zev3mIK/JvMQsophP15BgNygQZcoL+Rxu
         IWWoUDTjcasrBJQVW9w13eykcrwEPM5awyRxHyOSAk0DmU3sDKM9W3FViQNeOXmxdMBg
         1bvYGJ+2paSF/iOCmPM4R5UMtFb57FCDJW2HASs4AAXyJGud8VCIUWoG6ZAIl3EQFh/4
         CIdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787321; x=1797392121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mbauP5nKMBLlgyMZbtzpkrG2yYVdTEYbA5cTKGTpZEY=;
        b=IMw83sH7772YVPYU2HBAe+O1Gu9FR7LGvHYAP630abbGnGGPclOUWxAP/Dohw/LCcc
         CyBJisaEXFx2CjVS8B1JbvcjDyzUOKF3GM+wxM81QgiZmKs6owfRSoQENg9k2YZRyJZ1
         DuLIlB/3Hae8+DTX1Y+Ta6SrjMr/3SgSw2Sk6QBqiGz/iCuHp9HZOLnAGT0n2bYijPKw
         TpCFAQ1UmVcJ2K+Fbs6KpQjym3kJy0L+Mpw3ZIws8Iy4g6Uxkqcn74sgbk1CNMP3GWid
         eeYKmUWBn4PweFM3OcUD5EHbP6Kot1ILDv4LLv0XFb4x/LM312MuWlSIdOigUD+plOEg
         VgoA==
X-Gm-Message-State: AB4q+uGtctMX5EcGlqB1JBmquB6nL8psc+ZKRQUtxWbhgASkNVdrNnkn
	SqI2Bme/n3pbpEkgtW8ds7bqH7rTFJdx3cqtPi9vcj/LLBe2ldgPS8Ar/81SmpdrlEI=
X-Gm-Gg: AZFdTZd6MMTs0jx4vM9RPrTa4LZJmmIJDmJg57Z4P9zTt93MzthrYe/+m58OvsOtHT6
	DQddp1uN5QVM+3Cmm/I2nW5sKxOv+4FzBuqVMX3tNcSo0IMB4+z6/8Onc0M4VdZ9UxWzCWOSH7y
	z/uLwXn5k7nk+jbp2Id6f0ZUic0PIsTcAPWNeH9ZTqo4BekU5S8haMjgE0xEl4AHNlqaz5DuOMo
	1g4K6cDh7/UdvLpCiAsVrZiEneMF0zxUm688hJzeit6tXMK1vtmUZDtpl1Rsra0uv8UCeroLvx7
	Sa7Rh0pmlbptKubHxLPbJDQA/4kx3ok0xTSFHhdXSCuZXktz6EgoSuZzWhDTIKVcKOptcgoLAH2
	N9YCCC3zbFKLyTM5J+YXupSEkpuX32qdDD5x3vpJOczetctRVSEpzbrYZ0PEDRBm/L4KxfV05XZ
	tNKcGYpxYe8Sb/PaZ/FPfXhzu935ZnWhNXWGPFLaNoYpN5PZsf9DgokuaMBvm9koByDo+74h/Lo
	BFHFW8eVYOeIdO5CgZNF1F+oGznyKXn2HUyX7NMWWuU9N2CS4IriD76twlXgiROdAw9EwpONNq6
	6YpcgV+LcxjJg7l6zV+QR2iQHg==
X-Received: by 2002:a17:902:f607:b0:2ee:1a20:2276 with SMTP id d9443c01a7336-2f42c3410a7mr14818115ad.8.1796787320624;
        Tue, 08 Dec 2026 19:35:20 -0800 (PST)
Received: from QTK5 ([2408:823d:e17:59e2:59c7:8b02:a0ac:c39a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331c72sm6158255ad.4.2026.12.08.19.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:35:20 -0800 (PST)
From: =?utf-8?b?5L2V5pys5Y2O?= <a2321117678@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: Re: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line corruption on ARMv7
Date: Wed,  9 Dec 2026 11:34:30 +0800
Message-ID: <20261209033430.183678-1-a2321117678@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c5ee63392c494db7920411c93a535f8c@realtek.com>
References: <c5ee63392c494db7920411c93a535f8c@realtek.com>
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

Hi Ping-Ke,

Thank you for the git send-email tip. I am using it for this reply.

I dropped ____cacheline_aligned and kept only
__aligned(ARCH_DMA_MINALIGN) on struct rtl_usb_ctrl_data, as you suggested.
The revised diff is included below with its original tabs preserved.

This is the complete experimental diff against unmodified
v6.12.28. The slot-pool read/write and allocation changes are unchanged
from my last version; _usbctrl_vendorreq_sync() is still unchanged from
v6.12.28, with no per-transfer allocation or extra copy.

I rebuilt rtl_usb and repeated the hardware regression on 2026-12-09:

- OneCloud / Amlogic S805, non-coherent ARMv7 SMP, RTL8192CU USB adapter
  (0bda:8178), existing 6.12.28-current-meson kernel.
- Only the wireless modules were reloaded. No kernel upgrade or reboot;
  an independent wired management connection remained available.
- 24 accepted scan requests over 417.41 seconds, with 192/192 successful
  Wi-Fi-bound gateway probes and all association samples COMPLETED.
  Automatic driver recovery remained disabled.
- Four diagnostic captures completed in 1.56-3.32 seconds. After
  deduplicating the saved trace tails, all 29,423 sampled USB control
  returns reported the full requested length (21,287 at 4/4 bytes,
  8,136 at 1/1 byte).
- All 100 observed slots were 64-byte aligned and spaced 64 bytes apart.
  The 447 sampled reads of register 0xa2c contained only the expected
  0xd38000, 0xd3c000 and 0xd30000 values, 149 occurrences each. I observed
  no recurrence of the earlier unrelated stale-slot payload pattern,
  same-cache-line CPU-write overlap, or caller read/write mismatch.
- No unexpected Wi-Fi disconnection or kernel warning was logged during
  the test. The four register probes reported zero missed events; the
  generic RX/submit probes each reported two missed events at the final
  capture. These are bounded trace samples, not a complete bus capture.

On this target, the slot size/alignment remains 64/64 bytes, and the
100-slot allocation request remains 6400 bytes. The new module's 6552-byte
.text section is byte-for-byte identical to the previous dual-attribute
build; I therefore do not claim a performance improvement from this
alignment-declaration cleanup.

Thank you.

---
--- a/drivers/net/wireless/realtek/rtlwifi/usb.c
+++ b/drivers/net/wireless/realtek/rtlwifi/usb.c
@@ -68,7 +68,7 @@
 	spin_lock_irqsave(&rtlpriv->locks.usb_lock, flags);
 	if (++rtlpriv->usb_data_index >= RTL_USB_MAX_RX_COUNT)
 		rtlpriv->usb_data_index = 0;
-	data = &rtlpriv->usb_data[rtlpriv->usb_data_index];
+	data = &rtlpriv->usb_data[rtlpriv->usb_data_index].data;
 	spin_unlock_irqrestore(&rtlpriv->locks.usb_lock, flags);
 
 	wvalue = (u16)addr;
@@ -88,7 +88,7 @@
 	spin_lock_irqsave(&rtlpriv->locks.usb_lock, flags);
 	if (++rtlpriv->usb_data_index >= RTL_USB_MAX_RX_COUNT)
 		rtlpriv->usb_data_index = 0;
-	data = &rtlpriv->usb_data[rtlpriv->usb_data_index];
+	data = &rtlpriv->usb_data[rtlpriv->usb_data_index].data;
 	spin_unlock_irqrestore(&rtlpriv->locks.usb_lock, flags);
 
 	wvalue = (u16)(addr & 0x0000ffff);
@@ -966,7 +966,7 @@
 	}
 	rtlpriv = hw->priv;
 	rtlpriv->hw = hw;
-	rtlpriv->usb_data = kcalloc(RTL_USB_MAX_RX_COUNT, sizeof(u32),
+	rtlpriv->usb_data = kcalloc(RTL_USB_MAX_RX_COUNT, sizeof(*rtlpriv->usb_data),
 				    GFP_KERNEL);
 	if (!rtlpriv->usb_data) {
 		ieee80211_free_hw(hw);
--- a/drivers/net/wireless/realtek/rtlwifi/wifi.h
+++ b/drivers/net/wireless/realtek/rtlwifi/wifi.h
@@ -6,6 +6,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/cache.h>
 #include <linux/sched.h>
 #include <linux/firmware.h>
 #include <linux/etherdevice.h>
@@ -2654,6 +2655,11 @@
 	struct list_head list;	/* sort by age */
 };
 
+/* Give each USB control buffer the architecture's minimum DMA alignment. */
+struct rtl_usb_ctrl_data {
+	__le32 data;
+} __aligned(ARCH_DMA_MINALIGN);
+
 struct rtl_priv {
 	struct ieee80211_hw *hw;
 	struct completion firmware_loading_complete;
@@ -2714,7 +2720,7 @@
 	u32 reg_a74;
 	bool reg_init;	/* true if regs saved */
 	bool bt_operation_on;
-	__le32 *usb_data;
+	struct rtl_usb_ctrl_data *usb_data;
 	int usb_data_index;
 	bool initialized;
 	bool enter_ps;	/* true when entering PS */
