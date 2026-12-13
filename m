Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201643;
	b=xGl3NyhEsYVBaoWhmO9t7DN/efmXEBkKBVpeewJkxh3YVpNYFxUgA2gLJIdlF5B/2ScF
	 wP9zdQdUqu9bN8HDi4UwWM+Um++9NQKhU5yzkqoZTijq5TF0uUlj+V0XDWabSrAFMLxAy
	 6188hzwBfV4truYw+zXju0Y31wnHSRpalhIic+XFJhnOonWAganCi6Ojpnrxt8Mil315N
	 h8SWIN7lBMkOG/D4vFDbgx72dFssBYU0bKT42AmlTHrMIkYSkRpAmB8993/5v4HUvoFXd
	 xa5l9OOuxOBX+5Xg3ucII2gw3YDub6wKie/s7mmqaJD8OpzkvUQ5axe7bXWRO8cAxmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BpXgKmoaB1Tlw1mmRw1KkK3EQfIgBSQsSyuHlGhWPpk=;
	b=qGy67R8cjAcPJEC/G3XZZFI+IpFlTk1WtWqHQ3eds+MJMiGaR4V9TEchAdZBqd2dCea1
	 no+h9MZbLMJnPfCHZtYsgZwkZFzYHmJGxANGFydRWRM3MOoRrraBRO6Nm/1wJBLR3Arsf
	 eYoO2GfZOEzK12Yj4dWRyCya5/h2lgYBhfaIsiq0JyhoOtOR0xv50VJC2SY5ZY2ci15BR
	 C9e+adsQisntAHHMts0ttvZZAMomI1YeKRxLTr7DDgDnKIhexwr6/xtm332OP6tqrTQeS
	 5gtkbiymcuSLkxTX2ZrnB4ma5b1ly6hwcGVrzDimqfuEsY5/GFcJwRkgKBbwSlcLWCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVuE2RJh;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D209606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 22:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D209606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVuE2RJh
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55eba406428so9381341cf.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 14:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201642; x=1797806442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BpXgKmoaB1Tlw1mmRw1KkK3EQfIgBSQsSyuHlGhWPpk=;
        b=WVuE2RJhxsQLopw7j7FvAfHIUnGOyiOgyuuOOgF+ZdNg/AygoW5baG6RsGW/fx369R
         UD0zcmLDUoGNuBYTlhhrEGDCVDHkrnL9fbHS1PHCqdBw/tjJf76X8yhvXn9xFXFklsPm
         okmAAx5Hsd/d9TV3Y1n9Z5wJdSsZ/8UrWFl2wrBYotU2EvRmWjWdICMnkWq2eOZtTtKM
         mUTxbh8MPIPcFD1dpRiXucYyoJ4+vhXPOKdld1v6NxBZZ63zSn938p8RcORXgzjS2E0a
         sS1GQ76hPvN0HwczTNkzc09Yiy4gi8yb9EJQquCJIgr2g+dU2KqJ2VmphY0hv5tknzot
         80NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201642; x=1797806442;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BpXgKmoaB1Tlw1mmRw1KkK3EQfIgBSQsSyuHlGhWPpk=;
        b=LmMjdfNbquHzr1e/sA8nA0YB8VdZ6Syr6utwZ5ODWj19VMyRxfpF3h41L1tiDJLdLP
         V6cw//apcrdmkdqGSVghkRdmje4sGleDewPt2rUTKJjK8YLbWQcAGkIh/7K39hVrX0VY
         6x1UawqLOX2Beeyu5M3VFfXWrZ4O86M1LEhJ3LJYErqFkUYCEectjWRnS+DQhdyWVT0r
         FNh+vkhQhPsG5hgAPRU2DtdB73VcPiKszkL+V3h82SN44VkxXKsEVuL4LzEpseUYk+wD
         ba/tKBsRRCtRRe9yr9IJlA36yDfJlZaNcmGLY3X78BFRjNju2beuOAL4cCWxvKQeYrgc
         LFfg==
X-Gm-Message-State: APuU4Z8mH7hWn+o8rHd1BuYpix8Q1LaUXvNZPVqWebJdbEmciV+izyuF
	4SfFu9G0aFuF+lrhQVXCWBK9GZKr6BSmio/L+4Pv29BE9dWCdqlie3LuaqzaEPD8bEo=
X-Gm-Gg: AZFdTZdLkEUarjhxMdWncJ8APaKP7aVNmjFGpoL9u7ykQUgghEf+zniFA1HGALDAbP3
	fwo8CfncY1tTmULVTEcg8qA3jWziVXKJ6gJwDSzlqKpBNFUIX0J6L7hECfOAe6l5x2eVqp+LX8d
	ctBeRgQuBYIGf02x6IBP+ApOrGyZeqE+/mwhCYsBiTTL9pZ4fMgw43IpXWYOhjODvc453yPTzkf
	gkmOzejntVWo3bP/eOov3t1HCLprbjEi0Y/xcVQxPU8PsWhF0YGM/5fwN9u1wPnR4YQjYh+YBZr
	NILR9uy33uVA0/bTgJJFyXpBJePFBgjd/gkfMMPhYsjeJPEKSZXI/aF+1iq9dT5Z9CxHM7xgGT9
	x5Uhw7TvtARVvyTw3cZ0k0ZV57QE3unThsFLlDHQmVVE6MICMbbQDANLRHDowFkbDubA6S0Zm4H
	21FWET+ZJqgOdr5YNsYfa7fQrLUH6bWs0KK3fzjvVFV8NWUkNyp7y4QdLKTB4xfVJJjRiy8T7gG
	/awxo/OdanurzvE3lo98g0U8tLu5j6VIDL+71DE0AGFehvGofl0Xc4sU9wgiRoJzUxJSCXzn8Xx
	hoTq+115fTb7HJLuUpdH8zkLXcLEckR1wPUapfqQF1FnWa20XSwaoqYIMfSHjzAtC/t9sUuNCXV
	NT10NyW9iUd844qmACF2FzdiQHNEpFN/AhaDvUcFh
X-Received: by 2002:ac8:5dd1:0:b0:55d:535f:fb28 with SMTP id d75a77b69052e-55eab5df91fmr77643471cf.65.1797201642066;
        Sun, 13 Dec 2026 14:40:42 -0800 (PST)
Received: from fedora-xfce44.tail414ab7.ts.net ([2620:8d:8000:1034:c669:8d51:e1df:e18b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407bdf413sm21788976d6.20.2026.12.13.14.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:40:41 -0800 (PST)
From: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com,
	ku920601@realtek.com,
	regressions@lists.linux.dev
Subject: [PATCH rtw v2] wifi: rtw89: fix firmware offload masked write values
Date: Sun, 13 Dec 2026 17:40:20 -0500
Message-ID: <20261213224020.18879-1-sviatoslavsvii@gmail.com>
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

During packed MAC initialization, the masked I/O wrappers position
data within the register mask before dispatch, but firmware offload
expects field-relative values.

Move the shift into the raw masked write callbacks and pass the
unshifted value to firmware. Convert the offloaded set helpers'
bitmasks to field-relative values, including noncontiguous masks.

Codex GPT-6.3 Astra identified the defect. ChatGPT GPT-6.2 implemented
the reviewer-suggested revision and ran callback and build tests.

Fixes: 6c095c657b31 ("wifi: rtw89: coex: batch PTA init with masked IO offload")
Closes: https://lore.kernel.org/all/20261212205245.2691988-1-Sviatoslavsvii@gmail.com/
Signed-off-by: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>
---
v2:
- Move masked write shifts into raw I/O as requested by Ping-Ke.
- Adjust firmware set helpers for the field-relative convention.
- Shorten the commit message.

v1: https://lore.kernel.org/all/20261212220316.2818674-1-Sviatoslavsvii@gmail.com/

Validation: extracted callback tests cover 1,256,370 nonempty masks
and inputs, with zero modeled mismatches; direct raw writes and forced
fallbacks pass 1,256,391 checks each, including empty masks. W=1
x86_64 builds pass for the RTL8852CU/CE built-in and all rtw89 PCI/USB
module configurations. Hardware retest used a diagnostic backport
on RTL8852CU with firmware 0.27.138.1: both v1 and v2 match all
21 selected register fields in two samples each, and associate
and exchange five ICMP echo packets.

 drivers/net/wireless/realtek/rtw89/core.h | 23 ++++++++++++-----------
 drivers/net/wireless/realtek/rtw89/fw.c   | 16 +++++++++++-----
 2 files changed, 23 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index f567954ce..45f86fc7a 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -8400,6 +8400,9 @@ rtw89_raw_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u8 data)
 {
 	u8 orig, set;
 
+	if (mask)
+		data <<= __ffs(mask);
+
 	orig = rtw89_read8(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write8(rtwdev, addr, set);
@@ -8410,6 +8413,9 @@ rtw89_raw_write16_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u16 data)
 {
 	u16 orig, set;
 
+	if (mask)
+		data <<= __ffs(mask);
+
 	orig = rtw89_read16(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write16(rtwdev, addr, set);
@@ -8420,6 +8426,9 @@ rtw89_raw_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u32 data)
 {
 	u32 orig, set;
 
+	if (mask)
+		data <<= __ffs(mask);
+
 	orig = rtw89_read32(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write32(rtwdev, addr, set);
@@ -8428,33 +8437,25 @@ rtw89_raw_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u32 data)
 static inline void
 rtw89_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u32 data)
 {
-	u32 shift = __ffs(mask);
-
 	WARN(addr & 0x3, "should be 4-byte aligned, addr = 0x%08x\n", addr);
 
-	rtwdev->io->write32_mask(rtwdev, addr, mask, (data << shift) & mask);
+	rtwdev->io->write32_mask(rtwdev, addr, mask, data);
 }
 
 static inline void
 rtw89_write16_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u16 data)
 {
-	u32 shift;
-
 	mask &= 0xffff;
-	shift = __ffs(mask);
 
-	rtwdev->io->write16_mask(rtwdev, addr, mask, (data << shift) & mask);
+	rtwdev->io->write16_mask(rtwdev, addr, mask, data);
 }
 
 static inline void
 rtw89_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u8 data)
 {
-	u32 shift;
-
 	mask &= 0xff;
-	shift = __ffs(mask);
 
-	rtwdev->io->write8_mask(rtwdev, addr, mask, (data << shift) & mask);
+	rtwdev->io->write8_mask(rtwdev, addr, mask, data);
 }
 
 static inline u32
diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 21b548c63..0c8564da6 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -13374,7 +13374,7 @@ rtw89_fw_cmd_ofld_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 		.type = RTW89_FW_CMD_OFLD_WRITE,
 		.offset = ALIGN_DOWN(addr, 4),
 		.mask = (mask << shift) & dword_mask,
-		.value = (data << shift) & dword_mask,
+		.value = data,
 	};
 	int ret;
 
@@ -13394,7 +13394,7 @@ rtw89_fw_cmd_ofld_write16_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 		.type = RTW89_FW_CMD_OFLD_WRITE,
 		.offset = ALIGN_DOWN(addr, 4),
 		.mask = (mask << shift) & dword_mask,
-		.value = (data << shift) & dword_mask,
+		.value = data,
 	};
 	int ret;
 
@@ -13424,19 +13424,25 @@ rtw89_fw_cmd_ofld_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 static void
 rtw89_fw_cmd_ofld_write8_set(struct rtw89_dev *rtwdev, u32 addr, u8 bit)
 {
-	rtw89_fw_cmd_ofld_write8_mask(rtwdev, addr, bit, bit);
+	u8 data = bit ? bit >> __ffs(bit) : 0;
+
+	rtw89_fw_cmd_ofld_write8_mask(rtwdev, addr, bit, data);
 }
 
 static void
 rtw89_fw_cmd_ofld_write16_set(struct rtw89_dev *rtwdev, u32 addr, u16 bit)
 {
-	rtw89_fw_cmd_ofld_write16_mask(rtwdev, addr, bit, bit);
+	u16 data = bit ? bit >> __ffs(bit) : 0;
+
+	rtw89_fw_cmd_ofld_write16_mask(rtwdev, addr, bit, data);
 }
 
 static void
 rtw89_fw_cmd_ofld_write32_set(struct rtw89_dev *rtwdev, u32 addr, u32 bit)
 {
-	rtw89_fw_cmd_ofld_write32_mask(rtwdev, addr, bit, bit);
+	u32 data = bit ? bit >> __ffs(bit) : 0;
+
+	rtw89_fw_cmd_ofld_write32_mask(rtwdev, addr, bit, data);
 }
 
 static void

base-commit: 2e57a53c00d87ecfda5bb6ba4e7e62a5ac5052d0
-- 
2.56.1

