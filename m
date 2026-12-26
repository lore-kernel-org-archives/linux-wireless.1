Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321584;
	b=ORX0i+gATzkr589Fj8d1oY+idCTEcntTmdkTfUjXQDzt9/zghDHKtV+AWUymFYXY6Xlt
	 dE8CIKfMm5aBIOcI1P1etYVHFxmELcEKawz7I9BGOO8znrF4bVL6qtDs2LsZKbTuDJbSB
	 LCs1/fwKvnYdsMHBwDJ5CY5BbKqu9ohYPTBf5HgM2EIRvw3Qp6wq532glm8b0OoZ+OcMo
	 RRk5Qgma9HWie9Sm4B1zvKoRLHCStxMHxM6OT1rPllbHQjmEjXqnaobHDf6vfAQvJkvzD
	 3jX85DE2bukHh+QzgOtVDRphzixw1qWJxk3I0Yk7uMNseOW2w0kiWIlRBxuGWZFfHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=32GGZgrXfaxxkz84df3UgoA1VqqmXqwULQujWE+vATU=;
	b=g1qDFEti2JDYfp7W5pmicKIJyuuZZJnIcpfQdUX7snirj4fs2GU9dBaKxzXS3YlnKzoZ
	 DOIajK88ehvs+Un1uqLXYSQvA2XkANzoqs6AMx0OlHSCSj8yYHNdkFrKBL+P1cuk/ek1m
	 2JhBnuVW7I3euniclQUQaUcXDzKa48gfr5noykEpPQC5QDYLxUgHmuG/28vxDFoqeIBMs
	 7LIGEdFoz7GARHZA9/9cK7saVMvAlnATlq8/0rZZdJaeya+JHfJNNVObWDHmncSzhT3Mv
	 xXaFy3BFutZREcf9ifO/tZBbPUNeVgNnRXfUiBrhzwp0Jt6t2TfsfGZvbpE6g1xQPpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFvIHduL;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37AC606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFvIHduL
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efce28383aso2623096f8f.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321582; x=1798926382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32GGZgrXfaxxkz84df3UgoA1VqqmXqwULQujWE+vATU=;
        b=BFvIHduL18H4M23NtC1Gt3Q8WfKagdfflUF+Z0vCwleqLgQTIXTK7WL2uxZXSzbVjm
         5LwL8FMss22O0depesiK/N2DeOUrZAnXwjMxWkjOkFcYsL1Twnb8GHiIoQpOIfLpy8Bq
         PcAwpSFY1KSBf27Xvp43uusbTZmVyFs5gzkHWnY25S9rAjTK1Wx5fUr/dT9gJGO1eo8H
         Y757y5H2FMbis/1hrV8L1qvoREmY8PpK1gq/4FtxLxtgfxjrBIxcpR107OPufnFN2Elr
         iLLyp4Y6mHNQz/kZ/b34d3kcaGm05wKEczuj+s76nTjbsxYCfOMKhV3x7P+fXRZK18yx
         fB4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321582; x=1798926382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=32GGZgrXfaxxkz84df3UgoA1VqqmXqwULQujWE+vATU=;
        b=GNXjMU0zHh0BCxvny89Dx86q8DVbAFrAur7vuEBM9qRTPw9Ia324fwziYMSyJJK4vO
         YY+OOHt+aJ/nXFnyRFmZzB1zJZT6DANPhofac8HuMMko7JrVZoGVaWCMCui4wv2ntqdw
         LNGbOAr6bGZWPcm2AJ5cklIBd1DZZdwLLsyDyj/Qu6ethFjc6Q3MdZhp/vKGznZ7o/4b
         WulpGYo1RfAcqZaSLCoFIzB7rTaQe98oHq84Lo9HnJ9ZqbmlPf8fD9F4cKxb/s0BezGJ
         2J7nKpLJo1VWrMU3Rnp+57PfqNv0rFjnrlWcLX/J8z7CKotsq3XuHlKcoz00rUjPppeQ
         1saA==
X-Gm-Message-State: AB4q+uFmV3D2sOV7vWkNToO9ZS+ghxOR1xAkbZpNiekRyB7upkbZ5tnA
	s6zjHNrQ2zrWSAmbeQ/HMn3LxicHOtBtnrAQRnO7jjQqqxUDAyTsGFU0DtTz0fZ8V/eWj1e3
X-Gm-Gg: AZFdTZd+VQGrMwGeqvvgixrH6AGH6WOYo5TqMHsrkcIgdK2p9yxO+caaeOQuMfr4XlO
	/nuVpb1X/gWQZsCGxpEsjDDJtwykJQ46nLaPTUqQqrXDW0B0Lssw2nDVeK7cobuV7SA6fgLV8ou
	UiJRqZyQdOH2n4zMsf3QjIZ9SW9liDuGoD0l84AGOOGX0xp2XMS13RY5GbAbhnp5it0XtmrJxGd
	SFftDzKuYd7cVuLsLNwfNHNxekQ+gwGtayn0olUe6m14XPZyXAFNl25V9yMJXj/8ZPIxnqJHJD2
	1R5EYVyodwIHnlLjn2PyNH0mjJqlZwbcDGSNhx7X7lW/OfGQFq0IBfOYDLejAVhqRzCmdPZ2Avb
	i2dgJv2bZmg4xRcgIMimAu7KnwtA3NaIs3KGm3w9+Dc2N06JW8aM4XsGXxFqDCshG1crM11WILi
	Sh999r9mBEUbD2gAvyf+5XPB5BqtNaddCFAXotcMgXoYpYutXoFDmF46DYvQ8tyNPlWEdxPUeam
	vB2khLHndD6P6jKtmvQpHcz8/rQE6v1kzudfE5jJbX9d2ynBj5pc8cLny/rfsOBOhYM4YCLTe5S
	qplrcTOX6trhv1zbczBq080lLeRTmHKKL+7DWs4WBY/wLr7k7jMUFNgZSeSsn27SNeYyLWntdVU
	b9BP0dVnWM2HeZORQ0Rv5UA6s5dnWiKxrYUi4f8L3uoomO0/K
X-Received: by 2002:a05:600c:3b01:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdcf85ea4amr255965585e9.1.1798321581949;
        Sat, 26 Dec 2026 13:46:21 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm416668165e9.1.2026.12.26.13.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:21 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 10/13] wifi: rtw88: sdio: add chip hooks and central register scrambling
Date: Sat, 26 Dec 2026 22:46:00 +0100
Message-ID: <20261226214603.244693-9-alx.linux.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226214549.244656-1-alx.linux.dev@gmail.com>
References: <20261226214549.244656-1-alx.linux.dev@gmail.com>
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

Add optional chip ops hooks for SDIO register address translation, TX
FIFO address lookup, custom TX credit checks, RX aggregation setup, and
CMD52-only register selection so chips with non-standard SDIO layouts
can reuse rtw88_sdio without chip checks across the core.

Support S9082C central register bit-reversal scrambling (activated when
REG_CR == 0xea) in rtw_sdio_read*/write* when chip->sdio_reg_scrambling
is enabled, using REG_OFDM_0_ECCA_THRESHOLD and REG_OFDM0_XBAGC1 from
rtw8723x.h.

Also serialize generic credit-checked writes under tx_credit_lock, pass
skb->len to custom credit checks using enum rtw_tx_queue_type, select
BITREVERSE for RTW88_SDIO, generalize the TX queue stop/wake and retry
helpers, and treat -EAGAIN alongside -ETIMEDOUT as an immediate retry
abort.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/Kconfig |   1 +
 drivers/net/wireless/realtek/rtw88/main.h  |  10 +
 drivers/net/wireless/realtek/rtw88/reg.h   |   4 +
 drivers/net/wireless/realtek/rtw88/sdio.c  | 230 +++++++++++++++++++--
 drivers/net/wireless/realtek/rtw88/sdio.h  |   1 +
 5 files changed, 227 insertions(+), 19 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/Kconfig b/drivers/net/wireless/realtek/rtw88/Kconfig
index e1f40d6785e6..6434db3250ad 100644
--- a/drivers/net/wireless/realtek/rtw88/Kconfig
+++ b/drivers/net/wireless/realtek/rtw88/Kconfig
@@ -19,6 +19,7 @@ config RTW88_PCI
 
 config RTW88_SDIO
 	tristate
+	select BITREVERSE
 
 config RTW88_USB
 	tristate
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 08849f73088a..3df2d5f79b0d 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -936,6 +936,14 @@ struct rtw_chip_ops {
 	void (*fill_txdesc_checksum)(struct rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
 				     u8 *txdesc);
+	u32 (*sdio_to_bus_offset)(struct rtw_dev *rtwdev, u32 addr);
+	u32 (*sdio_get_tx_addr)(struct rtw_dev *rtwdev, size_t size,
+				enum rtw_tx_queue_type queue);
+	int (*sdio_check_tx_credits)(struct rtw_dev *rtwdev,
+				     enum rtw_tx_queue_type queue,
+				     size_t count);
+	void (*sdio_enable_rx_agg)(struct rtw_dev *rtwdev);
+	bool (*sdio_use_cmd52)(u32 addr);
 
 	/* for coex */
 	void (*coex_set_init)(struct rtw_dev *rtwdev);
@@ -1271,6 +1279,8 @@ struct rtw_chip_info {
 	bool path_div_supported;
 	bool ht_supported;
 	bool vht_supported;
+	bool sdio_reg_scrambling;
+	u16 sdio_rx_align;
 	u8 lps_deep_mode_supported;
 
 	/* init values */
diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index fc717ff603e3..d9753c9eb4eb 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -559,6 +559,8 @@
 #define REG_RX_PKT_LIMIT	0x060C
 #define REG_RX_DRVINFO_SZ	0x060F
 #define BIT_APP_PHYSTS		BIT(28)
+#define REG_MACID		0x0610
+#define REG_BSSID		0x0618
 #define REG_MAR			0x0620
 #define REG_USTIME_EDCA		0x0638
 #define REG_ACKTO_CCK		0x0639
@@ -600,6 +602,8 @@
 #define REG_BT_COEX_TABLE_H2	0x06CE
 #define REG_BT_COEX_TABLE_H3	0x06CF
 #define REG_BBPSF_CTRL		0x06DC
+#define REG_MACID1		0x0700
+#define REG_BSSID1		0x0708
 
 #define REG_BT_COEX_V2		0x0762
 #define BIT_GNT_BT_POLARITY	BIT(12)
diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 44740b30392f..1030b3d0acb4 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -6,6 +6,8 @@
  *   Copyright(c) 2018-2019  Realtek Corporation
  */
 
+#include <linux/bitops.h>
+#include <linux/bitrev.h>
 #include <linux/module.h>
 #include <linux/mmc/host.h>
 #include <linux/mmc/sdio_func.h>
@@ -15,6 +17,7 @@
 #include "fw.h"
 #include "ps.h"
 #include "reg.h"
+#include "rtw8723x.h"
 #include "rx.h"
 #include "sdio.h"
 #include "tx.h"
@@ -40,6 +43,9 @@ static bool rtw_sdio_bus_claim_needed(struct rtw_sdio *rtwsdio)
 
 static u32 rtw_sdio_to_bus_offset(struct rtw_dev *rtwdev, u32 addr)
 {
+	if (rtwdev->chip->ops->sdio_to_bus_offset)
+		return rtwdev->chip->ops->sdio_to_bus_offset(rtwdev, addr);
+
 	switch (addr & RTW_SDIO_BUS_MSK) {
 	case WLAN_IOREG_OFFSET:
 		addr &= WLAN_IOREG_REG_MSK;
@@ -62,8 +68,15 @@ static u32 rtw_sdio_to_bus_offset(struct rtw_dev *rtwdev, u32 addr)
 static bool rtw_sdio_use_memcpy_io(struct rtw_dev *rtwdev, u32 addr,
 				   u8 alignment)
 {
-	return IS_ALIGNED(addr, alignment) &&
-	       test_bit(RTW_FLAG_POWERON, rtwdev->flags);
+	if (!IS_ALIGNED(addr, alignment) ||
+	    !test_bit(RTW_FLAG_POWERON, rtwdev->flags))
+		return false;
+
+	if (rtwdev->chip->ops->sdio_use_cmd52 &&
+	    rtwdev->chip->ops->sdio_use_cmd52(addr))
+		return false;
+
+	return true;
 }
 
 static void rtw_sdio_writel(struct rtw_dev *rtwdev, u32 val, u32 addr,
@@ -259,10 +272,123 @@ static u32 rtw_sdio_indirect_read32(struct rtw_dev *rtwdev, u32 addr,
 	return rtw_sdio_readl(rtwdev, reg_data, err_ret);
 }
 
+static u8 rtw_sdio_nibble_permute(u8 val)
+{
+	/* Swap nibbles after bit-reversing each byte on SDIO local regs. */
+	return rol8(bitrev8(val), 4);
+}
+
+static bool rtw_sdio_s9082c_needs_bitrev(u32 orig_addr, u32 off, u8 width)
+{
+	bool dword_aligned = width == 4 && IS_ALIGNED(orig_addr, 4);
+
+	/* Reserved-page boundary byte 0x0209 stays unscrambled like efuse. */
+	if (off >= FW_START_ADDR_LEGACY || off == REG_EFUSE_CTRL ||
+	    off == REG_DWBCN0_CTRL + 1)
+		return false;
+
+	/*
+	 * On S9082C, the bit-reversal bypass on 0x610/0x618/0x700/0x708 only
+	 * covers bytes +1..+3 during aligned 32-bit accesses (0x610/0x618 use
+	 * direct 32-bit CMD53 or 8-bit CMD52 after power-on); 8/16-bit
+	 * accesses still bit-reverse bytes +1..+3 in hardware, while +0 and
+	 * MACID bytes +4..+5 stay unscrambled for all access widths.
+	 */
+	switch (off) {
+	case REG_MACID:
+	case REG_BSSID:
+	case REG_MACID1:
+	case REG_BSSID1:
+	case REG_MACID + 4:
+	case REG_MACID + 5:
+	case REG_MACID1 + 4:
+	case REG_MACID1 + 5:
+		return false;
+	case REG_MACID + 1 ... REG_MACID + 3:
+	case REG_BSSID + 1 ... REG_BSSID + 3:
+	case REG_MACID1 + 1 ... REG_MACID1 + 3:
+	case REG_BSSID1 + 1 ... REG_BSSID1 + 3:
+		return !dword_aligned;
+	default:
+		break;
+	}
+
+	switch (off & ~3) {
+	case REG_FPGA0_XA_HSSI_PARM2:
+	case REG_FPGA0_XB_HSSI_PARM2:
+	case REG_CCK0_TX_FILTER1:
+	case REG_CCK0_TX_FILTER2:
+	case REG_CCK0_DEBUG_PORT:
+	case REG_OFDM_0_ECCA_THRESHOLD:
+	case REG_RXIGI_A:
+	case REG_OFDM0_XBAGC1:
+	case REG_OFDM0_XA_TX_IQ_IMBALANCE:
+	case REG_OFDM0_XB_TX_IQ_IMBALANCE:
+	case REG_TXAGCIDX:
+	case REG_3WIRE_SWB:
+	case REG_IQK_RES_TX:
+	case REG_IQK_RES_RX:
+	case REG_IQK_RES_RY:
+		return false;
+	default:
+		return true;
+	}
+}
+
+static u32 rtw_sdio_s9082c_fixup_read(struct rtw_dev *rtwdev, u32 orig_addr,
+				      u32 val, u8 width)
+{
+	u32 out = 0;
+	u8 i;
+
+	for (i = 0; i < width; i++) {
+		u8 byte = (val >> (8 * i)) & 0xff;
+		u32 off;
+
+		if ((orig_addr & RTW_SDIO_BUS_MSK) == SDIO_LOCAL_OFFSET) {
+			byte = rtw_sdio_nibble_permute(byte);
+		} else {
+			off = (orig_addr + i) & WLAN_IOREG_REG_MSK;
+			if (!(off == REG_CR && byte == 0xea &&
+			      !test_bit(RTW_FLAG_POWERON, rtwdev->flags)) &&
+			    rtw_sdio_s9082c_needs_bitrev(orig_addr, off, width))
+				byte = bitrev8(byte);
+		}
+
+		out |= (u32)byte << (8 * i);
+	}
+
+	return out;
+}
+
+static u32 rtw_sdio_s9082c_fixup_write(u32 orig_addr, u32 val, u8 width)
+{
+	u32 out = 0;
+	u8 i;
+
+	for (i = 0; i < width; i++) {
+		u8 byte = (val >> (8 * i)) & 0xff;
+		u32 off;
+
+		if ((orig_addr & RTW_SDIO_BUS_MSK) == SDIO_LOCAL_OFFSET) {
+			byte = rtw_sdio_nibble_permute(byte);
+		} else {
+			off = (orig_addr + i) & WLAN_IOREG_REG_MSK;
+			if (rtw_sdio_s9082c_needs_bitrev(orig_addr, off, width))
+				byte = bitrev8(byte);
+		}
+
+		out |= (u32)byte << (8 * i);
+	}
+
+	return out;
+}
+
 static u8 rtw_sdio_read8(struct rtw_dev *rtwdev, u32 addr)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr = addr;
 	int ret;
 	u8 val;
 
@@ -284,6 +410,9 @@ static u8 rtw_sdio_read8(struct rtw_dev *rtwdev, u32 addr)
 	if (ret)
 		rtw_warn(rtwdev, "sdio read8 failed (0x%x): %d", addr, ret);
 
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val = rtw_sdio_s9082c_fixup_read(rtwdev, orig_addr, val, 1);
+
 	return val;
 }
 
@@ -291,6 +420,7 @@ static u16 rtw_sdio_read16(struct rtw_dev *rtwdev, u32 addr)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr = addr;
 	int ret;
 	u16 val;
 
@@ -312,6 +442,9 @@ static u16 rtw_sdio_read16(struct rtw_dev *rtwdev, u32 addr)
 	if (ret)
 		rtw_warn(rtwdev, "sdio read16 failed (0x%x): %d", addr, ret);
 
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val = rtw_sdio_s9082c_fixup_read(rtwdev, orig_addr, val, 2);
+
 	return val;
 }
 
@@ -319,6 +452,7 @@ static u32 rtw_sdio_read32(struct rtw_dev *rtwdev, u32 addr)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr = addr;
 	u32 val;
 	int ret;
 
@@ -340,6 +474,9 @@ static u32 rtw_sdio_read32(struct rtw_dev *rtwdev, u32 addr)
 	if (ret)
 		rtw_warn(rtwdev, "sdio read32 failed (0x%x): %d", addr, ret);
 
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val = rtw_sdio_s9082c_fixup_read(rtwdev, orig_addr, val, 4);
+
 	return val;
 }
 
@@ -402,8 +539,12 @@ static void rtw_sdio_write8(struct rtw_dev *rtwdev, u32 addr, u8 val)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr = addr;
 	int ret;
 
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val = rtw_sdio_s9082c_fixup_write(orig_addr, val, 1);
+
 	direct = rtw_sdio_use_direct_io(rtwdev, addr);
 	addr = rtw_sdio_to_io_address(rtwdev, addr, direct);
 	bus_claim = rtw_sdio_bus_claim_needed(rtwsdio);
@@ -427,8 +568,12 @@ static void rtw_sdio_write16(struct rtw_dev *rtwdev, u32 addr, u16 val)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr = addr;
 	int ret;
 
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val = rtw_sdio_s9082c_fixup_write(orig_addr, val, 2);
+
 	direct = rtw_sdio_use_direct_io(rtwdev, addr);
 	addr = rtw_sdio_to_io_address(rtwdev, addr, direct);
 	bus_claim = rtw_sdio_bus_claim_needed(rtwsdio);
@@ -452,8 +597,12 @@ static void rtw_sdio_write32(struct rtw_dev *rtwdev, u32 addr, u32 val)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr = addr;
 	int ret;
 
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val = rtw_sdio_s9082c_fixup_write(orig_addr, val, 4);
+
 	direct = rtw_sdio_use_direct_io(rtwdev, addr);
 	addr = rtw_sdio_to_io_address(rtwdev, addr, direct);
 	bus_claim = rtw_sdio_bus_claim_needed(rtwsdio);
@@ -478,6 +627,9 @@ static u32 rtw_sdio_get_tx_addr(struct rtw_dev *rtwdev, size_t size,
 {
 	u32 txaddr;
 
+	if (rtwdev->chip->ops->sdio_get_tx_addr)
+		return rtwdev->chip->ops->sdio_get_tx_addr(rtwdev, size, queue);
+
 	switch (queue) {
 	case RTW_TX_QUEUE_BCN:
 	case RTW_TX_QUEUE_H2C:
@@ -675,11 +827,15 @@ static atomic_t *rtw_sdio_8723bs_free_txpg(struct rtw_dev *rtwdev, u8 queue)
 	}
 }
 
-static int rtw_sdio_check_free_txpg(struct rtw_dev *rtwdev, u8 queue,
-				    size_t count)
+static int rtw_sdio_check_free_txpg(struct rtw_dev *rtwdev,
+				    enum rtw_tx_queue_type queue, size_t count)
 {
 	unsigned int pages_free, pages_needed;
 
+	if (rtwdev->chip->ops->sdio_check_tx_credits)
+		return rtwdev->chip->ops->sdio_check_tx_credits(rtwdev, queue,
+								count);
+
 	if (rtw_is_8723bs(rtwdev)) {
 		atomic_t *dedicated;
 
@@ -937,8 +1093,20 @@ static int rtw_sdio_write_port_generic(struct rtw_dev *rtwdev,
 				       enum rtw_tx_queue_type queue, u32 txaddr,
 				       size_t write_size, bool indicate_tx)
 {
+	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	int ret;
 
+	if (rtwdev->chip->ops->sdio_check_tx_credits) {
+		guard(mutex)(&rtwsdio->tx_credit_lock);
+
+		ret = rtw_sdio_check_free_txpg(rtwdev, queue, skb->len);
+		if (ret)
+			return ret;
+
+		return rtw_sdio_write_to_port(rtwdev, skb, queue, txaddr,
+					      write_size, indicate_tx);
+	}
+
 	ret = rtw_sdio_check_free_txpg(rtwdev, queue, write_size);
 	if (ret)
 		return ret;
@@ -998,6 +1166,11 @@ static void rtw_sdio_enable_rx_aggregation(struct rtw_dev *rtwdev)
 {
 	u8 size, timeout;
 
+	if (rtwdev->chip->ops->sdio_enable_rx_agg) {
+		rtwdev->chip->ops->sdio_enable_rx_agg(rtwdev);
+		return;
+	}
+
 	switch (rtwdev->chip->id) {
 	case RTW_CHIP_TYPE_8723B:
 	case RTW_CHIP_TYPE_8703B:
@@ -1256,6 +1429,8 @@ static void rtw_sdio_interface_cfg(struct rtw_dev *rtwdev)
 	val &= 0xfff8;
 	if (rtw_is_8723bs(rtwdev))
 		val |= BIT_SDIO_TX_CTRL_ALWAYS_RECOGNIZE;
+	else if (rtwdev->chip->sdio_reg_scrambling)
+		val |= BIT_SDIO_TX_CTRL_INT_CLR;
 	rtw_write32(rtwdev, REG_SDIO_TX_CTRL, val);
 }
 
@@ -1337,19 +1512,24 @@ static int rtw_sdio_write_data_h2c(struct rtw_dev *rtwdev, u8 *buf, u32 size)
 	return rtw_sdio_write_data(rtwdev, &pkt_info, skb, RTW_TX_QUEUE_H2C);
 }
 
+static bool rtw_sdio_needs_tx_retry(struct rtw_dev *rtwdev)
+{
+	return rtw_is_8723bs(rtwdev) ||
+	       rtwdev->chip->ops->sdio_check_tx_credits;
+}
+
 /*
  * Both this and the wake below hold the TX queue lock across the length check
  * and the flag update, so a queue is only ever stopped while it really is
  * above the watermark, and the drain path always sees the flag the producer
  * set.
  */
-static void rtw_sdio_8723bs_stop_tx_queue(struct rtw_dev *rtwdev,
-					  enum rtw_tx_queue_type queue,
-					  u16 q_map)
+static void rtw_sdio_stop_tx_queue(struct rtw_dev *rtwdev,
+				   enum rtw_tx_queue_type queue, u16 q_map)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 
-	if (!rtw_is_8723bs(rtwdev) || queue >= RTW_TX_QUEUE_BCN)
+	if (!rtw_sdio_needs_tx_retry(rtwdev) || queue >= RTW_TX_QUEUE_BCN)
 		return;
 
 	guard(spinlock_irqsave)(&rtwsdio->tx_queue[queue].lock);
@@ -1364,13 +1544,12 @@ static void rtw_sdio_8723bs_stop_tx_queue(struct rtw_dev *rtwdev,
 	ieee80211_stop_queue(rtwdev->hw, q_map);
 }
 
-static void rtw_sdio_8723bs_wake_tx_queue(struct rtw_dev *rtwdev,
-					  enum rtw_tx_queue_type queue,
-					  u16 q_map)
+static void rtw_sdio_wake_tx_queue(struct rtw_dev *rtwdev,
+				   enum rtw_tx_queue_type queue, u16 q_map)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 
-	if (!rtw_is_8723bs(rtwdev) || queue >= RTW_TX_QUEUE_BCN)
+	if (!rtw_sdio_needs_tx_retry(rtwdev) || queue >= RTW_TX_QUEUE_BCN)
 		return;
 
 	guard(spinlock_irqsave)(&rtwsdio->tx_queue[queue].lock);
@@ -1406,7 +1585,7 @@ static int rtw_sdio_tx_write(struct rtw_dev *rtwdev,
 	/* The TX worker may already have freed the skb, so do not touch it. */
 	skb_queue_tail(&rtwsdio->tx_queue[queue], skb);
 
-	rtw_sdio_8723bs_stop_tx_queue(rtwdev, queue, q_map);
+	rtw_sdio_stop_tx_queue(rtwdev, queue, q_map);
 
 	return 0;
 }
@@ -1447,15 +1626,18 @@ static int rtw_sdio_rxfifo_recv(struct rtw_dev *rtwdev, u32 rx_len)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	const struct rtw_chip_info *chip = rtwdev->chip;
-	u32 pkt_desc_sz = chip->rx_pkt_desc_sz;
 	struct ieee80211_rx_status rx_status;
 	struct rtw_rx_pkt_stat pkt_stat;
 	struct sk_buff *skb, *split_skb;
 	u32 pkt_offset, curr_pkt_len;
+	u32 pkt_desc_sz, rx_align;
 	size_t bufsz;
 	u8 *rx_desc;
 	int ret;
 
+	pkt_desc_sz = chip->rx_pkt_desc_sz;
+	rx_align = chip->sdio_rx_align ? : RTW_SDIO_DATA_PTR_ALIGN;
+
 	bufsz = sdio_align_size(rtwsdio->sdio_func, rx_len);
 
 	skb = dev_alloc_skb(bufsz);
@@ -1480,8 +1662,7 @@ static int rtw_sdio_rxfifo_recv(struct rtw_dev *rtwdev, u32 rx_len)
 		pkt_offset = pkt_desc_sz + pkt_stat.drv_info_sz +
 			     pkt_stat.shift;
 
-		curr_pkt_len = ALIGN(pkt_offset + pkt_stat.pkt_len,
-				     RTW_SDIO_DATA_PTR_ALIGN);
+		curr_pkt_len = ALIGN(pkt_offset + pkt_stat.pkt_len, rx_align);
 
 		if (unlikely(pkt_offset + pkt_stat.pkt_len > rx_len)) {
 			rtw_dbg(rtwdev, RTW_DBG_SDIO,
@@ -1903,11 +2084,22 @@ static int rtw_sdio_process_tx_queue(struct rtw_dev *rtwdev,
 		return ret;
 	}
 
-	rtw_sdio_8723bs_wake_tx_queue(rtwdev, queue, q_map);
+	rtw_sdio_wake_tx_queue(rtwdev, queue, q_map);
 
 	return 0;
 }
 
+/*
+ * For chips that enable rtw_sdio_needs_tx_retry(), -EBUSY (per-queue page
+ * shortage) and -ENOMEM (skb expansion failure) are transient errors that leave
+ * the frame queued and schedule a delayed retry after trying lower priority
+ * queues; -ETIMEDOUT and -EAGAIN (shared OQT depletion) abort the queue scan
+ * immediately and schedule a delayed retry. Other errors are logged where they occur and
+ * are not scheduled for delayed retry.
+ *
+ * After a management frame, restart from the highest priority queue so the
+ * join sequence is not held up behind a data backlog.
+ */
 static void rtw_sdio_tx_handler(struct work_struct *work)
 {
 	struct rtw_sdio_work_data *work_data =
@@ -1935,8 +2127,8 @@ static void rtw_sdio_tx_handler(struct work_struct *work)
 			if (ret > 0)
 				break;
 
-			if (rtw_is_8723bs(rtwdev)) {
-				if (ret == -ETIMEDOUT) {
+			if (rtw_sdio_needs_tx_retry(rtwdev)) {
+				if (ret == -ETIMEDOUT || ret == -EAGAIN) {
 					retry = true;
 					goto out;
 				}
diff --git a/drivers/net/wireless/realtek/rtw88/sdio.h b/drivers/net/wireless/realtek/rtw88/sdio.h
index 4f2c1fd530d0..b3d4e02d8d85 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.h
+++ b/drivers/net/wireless/realtek/rtw88/sdio.h
@@ -22,6 +22,7 @@
 
 /* SDIO Tx Control */
 #define REG_SDIO_TX_CTRL			(SDIO_LOCAL_OFFSET + 0x0000)
+#define BIT_SDIO_TX_CTRL_INT_CLR		BIT(1)
 #define BIT_SDIO_TX_CTRL_ALWAYS_RECOGNIZE	BIT(4)
 
 /*SDIO status timeout*/
-- 
2.56.1

