Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211367;
	b=MAEsIZi4ZNBGfM/tLbFWkVwdqHHLpL5nvngcdtULO5DbR2wk/Vcjrzi8N1EpYlKxfNQF
	 aucGPtSfGzkQf7dbmPHKBr3fjzu82ckp6Tq00YlCIH2Yg8OhMTvDgjVI2zC7iL+cfQDsQ
	 JEcQe+u5uLVuF558EjoEsbH3W/m5Dz+ESzzTU3waaSKTGE3AOlLTmu7dunIQqnd/8bYUg
	 JD0nodqxpdBQJNAN/r2TNM2lK4E9CrbsJsFzWQz8BVK2duSLhxbRTEATkQiEBvVBZB0nR
	 SlXcJg+aETtfLyWbWwFPpn+rbBnoG/d7WpgqF/MpXX9g7BRP6Jt9F2Eso0bmD1b1lbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XDFEHguQTzlo49Xh2X63zbM2ML4j/O7HEnHzn7nIxuM=;
	b=Lhq2c6HHD3ySTxH+dNXAMACQzSSmPA28S8+b3gwmwWmibVnfMs+LQ+j80X+8HBdhKLQE
	 VZT99oAsxgbzVrPPLfoEObPd42x9uJbPpK5dqHwZyTmJK6bQ1VbV3XC5/HeD2YKAXlHI2
	 /veWjJz7tNOMRicMx5xCNtpLhTqu03o8XC4qLHjO5wUdwdk4lplyb05klgEU8bUR451Hr
	 Q4/oZH0NNm5d97AklBq0dDoJHdSjpm/FdQyxhfeTK+6u+7R1lNUXGU23P5En2yiiXjwk9
	 JACCrTf8DTzRlZK3ueNNukIeUL3W/+7lkcCDUMz8B+V6r4yW89VxGMi+Ub0r7QG9oEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqlNJJGE;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EE0606A327
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 01:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47EE0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqlNJJGE
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f269e335eso349271685a.3
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 17:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211366; x=1797816166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XDFEHguQTzlo49Xh2X63zbM2ML4j/O7HEnHzn7nIxuM=;
        b=vqlNJJGEWSPttSwoBBi+MwY4gGSDoiTa0JoOjXiSZIaxbabb0AaKK3CVyOkNx2kKiw
         pkkRujpkCJnyYereEVCkd/d5K9U7jbJPmIbwY7rFCNLfzmm9m9jQN1nCjeo9dg9wHTPl
         5szdga6acO4bXB6rFZcoCm4Chg3pl2c99Pcbq3zUtoP2jpTDLtkiSqSScmTWKIIVJn37
         0esUeMCtNr+CRfYgCrPEODIrKlkDrxPTm7NU6oFIdncr0Vea3KpE2s3J7lCH1ZcGWJyx
         tRpXES9K3QRhDa66UmcVdfPMZfuDxSzZ9PrxQ75NY74xge/Z2C4C1rcoyzKZevtivwyN
         uXOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211366; x=1797816166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XDFEHguQTzlo49Xh2X63zbM2ML4j/O7HEnHzn7nIxuM=;
        b=vyVf+DncGEQqwseMJYolhYKghlrvj99MZajaYcDj2V4Ofuh4u4Q61x4SR+lXx7U/q0
         /W9IvLTjy4tbHPvztwrFgo7+kWf1+m27UPxB1wEmHMKMsiolIAJR1BZ+OFwKOpNH6LAB
         qrBkAy2hfwgiHTZyhVVl8YLs0aBsi+57gZWF7/uwiJU62liWub+APux/q/Dw8NW5pzMz
         4ZFJoHPtXJeXI8rYOt2Ss0sTgpg31Ijl1dZEWBCh5P5h7DiPWTtxBcZO1ppFkW0PSVX6
         2PmIhJvVUhxhjpi1wz397orEzA3lDbaGEgwqoTZC/A5KjNVnThSvXr0StCnI4hQxCVPP
         3JUA==
X-Gm-Message-State: APuU4Z9l4tNxeWA+HR+Cacvx4l8RXORoIjx/kM033VGuvAyx/7fWj9oj
	Iwaa4dTSoXAxw5V/wsIaJm1Fkifw2sHX6FY1EBPiqf85u/bkYEhaljD6i0o5i1rBI4Y=
X-Gm-Gg: AZFdTZdhrj9AEuZKiutubZ1seo7qEWLSGJv0J9dIbRGT6uxyjzx+7xQF5X0tZkyuwc2
	eRNK7gFAqg1L6CtmZIjV6jE+VVaYRMvemyvirYueVv3ZgyVAgt5qGrOdfyfvk6AsZF9ZihsBjg7
	Q0D/AT5z7lAxvITVV0JZnzibtOeFIZsx1notPOjiSCYIwilEs7YySpU4ApSiri9JEQIExGXFnb4
	XKU5hcraaZh4g2b/5pg8VxlOqFZoYSpjkFYckhhSj8ygtz0rSHMtrUedo4pFLGIpcdY3HnxJqtB
	Lr4W41pmlohJ7ZYSOyIcLQGxHVXHQIOBEAC6HJx/u0tA6QgXn0y5Ci7SUkKfkZrtUC6PThZcHbz
	X+a51tfqYZFQ21pI0ntDfTFAkdc6CmqH/OAR1q0W9w+4xD0iRP8+6KyJyuD9UqLFA/91jqTXYC5
	wDTMud7gNpivh4od6Q3lxXhxnnyBKA6SxPgQLcbp+sQrg4g8Q83IOz581xB7Wkv1+DIOvJK+ClV
	lVuKFyBFFzr+uB+hXjNkV0vxjQJUEP+tjguOHpMKHdYqHLAtVA3hA2O4DdY1NSimjXFtjw23Rla
	xK5NpsSWWwuSFe68gx3LbNIDwOOC3IDhAltNosRshI7VbaFVyKG6q1JnDgckdEbfhBlG48TkdV/
	O5Yx8SGWDKj3IoFo32m6tRXBVpBmX0HYUts82
X-Received: by 2002:a05:620a:2ad8:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-94b3ed72709mr581477185a.51.1797211366073;
        Sun, 13 Dec 2026 17:22:46 -0800 (PST)
Received: from fedora-xfce44.device.rit.edu ([2620:8d:8000:1034:c669:8d51:e1df:e18b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm273873085a.23.2026.12.13.17.22.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:22:45 -0800 (PST)
From: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com,
	ku920601@realtek.com,
	regressions@lists.linux.dev
Subject: [PATCH rtw v3] wifi: rtw89: fix firmware offload masked write values
Date: Sun, 13 Dec 2026 20:22:27 -0500
Message-ID: <20261214012227.41953-1-sviatoslavsvii@gmail.com>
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
v3:
- Remove zero-mask and zero-bit checks as requested by Ping-Ke.

v2:
- Move masked write shifts into raw I/O as requested by Ping-Ke.
- Adjust firmware set helpers for the field-relative convention.
- Shorten the commit message.

v2: https://lore.kernel.org/all/20261213224020.18879-1-sviatoslavsvii@gmail.com/
v1: https://lore.kernel.org/all/20261212220316.2818674-1-Sviatoslavsvii@gmail.com/

Validation: extracted callback tests cover 1,256,370 nonempty cases
with zero modeled mismatches; direct raw writes and forced fallbacks
pass 1,256,370 checks each. W=1 x86_64 builds pass for RTL8852CU/CE
built-in and all rtw89 PCI/USB module configurations. Hardware retest
used a diagnostic backport on RTL8852CU with firmware 0.27.138.1:
both v2 and v3 match all 21 selected register fields in two samples
each, and associate and exchange five ICMP echo packets.

 drivers/net/wireless/realtek/rtw89/core.h | 20 +++++++++-----------
 drivers/net/wireless/realtek/rtw89/fw.c   | 16 +++++++++++-----
 2 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index f567954ce..201997582 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -8400,6 +8400,8 @@ rtw89_raw_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u8 data)
 {
 	u8 orig, set;
 
+	data <<= __ffs(mask);
+
 	orig = rtw89_read8(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write8(rtwdev, addr, set);
@@ -8410,6 +8412,8 @@ rtw89_raw_write16_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u16 data)
 {
 	u16 orig, set;
 
+	data <<= __ffs(mask);
+
 	orig = rtw89_read16(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write16(rtwdev, addr, set);
@@ -8420,6 +8424,8 @@ rtw89_raw_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u32 data)
 {
 	u32 orig, set;
 
+	data <<= __ffs(mask);
+
 	orig = rtw89_read32(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write32(rtwdev, addr, set);
@@ -8428,33 +8434,25 @@ rtw89_raw_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u32 data)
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
index 21b548c63..de17147d6 100644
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
+	u8 data = bit >> __ffs(bit);
+
+	rtw89_fw_cmd_ofld_write8_mask(rtwdev, addr, bit, data);
 }
 
 static void
 rtw89_fw_cmd_ofld_write16_set(struct rtw89_dev *rtwdev, u32 addr, u16 bit)
 {
-	rtw89_fw_cmd_ofld_write16_mask(rtwdev, addr, bit, bit);
+	u16 data = bit >> __ffs(bit);
+
+	rtw89_fw_cmd_ofld_write16_mask(rtwdev, addr, bit, data);
 }
 
 static void
 rtw89_fw_cmd_ofld_write32_set(struct rtw89_dev *rtwdev, u32 addr, u32 bit)
 {
-	rtw89_fw_cmd_ofld_write32_mask(rtwdev, addr, bit, bit);
+	u32 data = bit >> __ffs(bit);
+
+	rtw89_fw_cmd_ofld_write32_mask(rtwdev, addr, bit, data);
 }
 
 static void

base-commit: 2e57a53c00d87ecfda5bb6ba4e7e62a5ac5052d0
-- 
2.56.1

