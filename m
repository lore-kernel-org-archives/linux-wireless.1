Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245181;
	b=bJWQY1bXO0OjPijhVefiBYeOM647Am9gA9YeRL3yZ7Vw9xqqIklfpjAs3y/Lmmqx/vIf
	 R4ifqTRvoAfn9UBt4o3c6Hu9LM3wgj8daHe5eSVxFvzCO1mlc0EOLA40dagQo8ASEO3l2
	 o3z4jfXDknGGhBJ+CHC5yFVrjN3Ix0LRw0xMyr4Fe0I0QqdgQt3xNrnbDPj0fcruCpGRb
	 wuh751iBql09OPPYfdLxukhLDjF51GMmxz7tteXw99QMMdXKuTpUbaudf1HyVnesa5r+P
	 xJOQOPnyumiWPrr9gGQYkGA+E8QVntfbaqvTUCuvgazdYTJT5BLJjYWVPqahuW2r52Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245181;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=BHcq37N1uWJyMnYX6L/hRJ3qpnu48dyIhNurAlcF42Y=;
	b=jwUGOsv1/prerQ239mhnyFrUcZJZsS4wDDdHvkR8O4E/gBuOfzPDN6lzBJDelMYfqHb1
	 dhOfoSTJHxJLJrwHgE6TJlgn7lTTrlwb1ouyx02PaTbdKX6idl4gjSMHab7xGQ13A4hrh
	 Y+bkzz+4lC1Uh67xCb/O/iJOLFwgNEV3veXEBEa3B+vqJMaJliQKevWiEnxqHf4ye7Xz6
	 omiIiViHvXiVtmcqlRCIvC6MvzK1+hrBjdXxRXVWUkAAAcUlZeO9f7s0sanjM7YVkj9nm
	 i9J75HguNWgkYXYX/EgEffsumFGFhjVesu5c8ZPlswwmACoA37gLwP9ATJj83IlA6mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=ZCeBrrFo;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hplzN8OK;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F67260A262F
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F67260A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=ZCeBrrFo;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hplzN8OK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245179;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=qMJL9SViNG1T+uLQ62qlGNUxlSi61y5PPWFT9AJE5fs=;
	b=ZCeBrrFo/Id1qiqwcJ8lwA8vypkCM6C+zDHifdiRGqu4L8y//BfsizAJjOmiMbT5
	Sw0s8YoN6SlvshNAS3zr+qgEaqjs0FH/NpoQEXdnAZspKWGSaWPilq7MUtaMnt75tJj
	L/AD7bkMuYwoUV0xjLh8rvI3TAKsy0T4R7qn91cJcxp3zHidV9mna41IgWQDjtp/WfN
	MLdrjetbQCPpoiWqTVLAiqx1TUnStlaomYQX43vZWfOmSRrDUWUh3KFxRMqNNClboGb
	/hsDkJ+2eLEPdz3VSfxrYRF5CG7Jp7pBp7dLWspw7g14KSXK18BfOXuGivUp8PoXW2r
	T93iLZ5COw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245179;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=qMJL9SViNG1T+uLQ62qlGNUxlSi61y5PPWFT9AJE5fs=;
	b=hplzN8OKj+RDrCk0nxCaVDKqSEKwdXFjdMmaDVr0U8eF4DGpsSEXCmNz6vSce/9c
	yOr1Z7943ar6ygi0qKSajzR4lXcm34r8sntBCmPC4YuWkugHFQmEThip58V8JvU9Q1n
	Kv2+erfwaGnZRYhV4Mym+G5DV4/KzFi0CxY+J7h8=
Message-ID: <010001a2742916de-74cf6202-c7d3-4a63-bf61-32ce2d132f11-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
References:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v3 08/11] wifi: rtw88: sdio: add chip hooks,
 central register scrambling, and TX retry fixes
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 10:46:19 +0000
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

Add chip hooks to rtw88 SDIO for custom bus offset mapping, TX FIFO port
addressing, TX credit checks, RX aggregation setup, CMD52-only register
ranges, and configurable RX packet alignment.

Handle S9082C register =
scrambling (SDIO-local nibble permutation,
per-byte bit-reversal with =
explicit exceptions for non-bitrev BB
registers, EF_DATA at REG_EFUSE_CTRL,=
 REG_DWBCN0_CTRL + 1, MACID/BSSID,
firmware SRAM, and powered-off REG_CR =
=3D=3D 0xea) centrally in
rtw_sdio_read*/write* when =
chip->sdio_reg_scrambling is enabled.

Also serialize generic =
credit-checked writes under tx_credit_lock, pass
skb->len to custom credit =
checks, select BITREVERSE for RTW88_SDIO,
generalize the TX queue stop/wake=
 helpers, and continue trying lower TX
queues on transient -EBUSY/-ENOMEM =
errors before scheduling a delayed
retry.

Signed-off-by: Alex Novak =
<neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/Kconfig |  =
 1 +
 drivers/net/wireless/realtek/rtw88/main.h  |   9 +
 drivers/net/wireless/realtek/rtw88/reg.h   |   4 +
 drivers/net/wireless/realtek/rtw88/sdio.c  | 259 +++++++++++++++++----
 drivers/net/wireless/realtek/rtw88/sdio.h  |   1 +
 5 files changed, 228 insertions(+), 46 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/Kconfig =
b/drivers/net/wireless/realtek/rtw88/Kconfig
index e1f40d67..6434db32 =
100644
--- a/drivers/net/wireless/realtek/rtw88/Kconfig
+++ b/drivers/net/wireless/realtek/rtw88/Kconfig
@@ -19,6 +19,7 @@ config =
RTW88_PCI
=20
 config RTW88_SDIO
 	tristate
+	select BITREVERSE
=20
 config RTW88_USB
 	tristate
diff --git a/drivers/net/wireless/realtek/rtw8=
8/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 08849f73..d6d4aa2e 100644
--- a/drivers/net/wireless/realtek/rtw88/ma=
in.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -936,6 +936,13 @@ struct rtw_chip_ops {
 	void (*fill_txdesc_checksum)(s=
truct rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
 				     u8 *txdesc);
+	u32 (*sdio_to_bus_offset)(struct rtw_dev *rtwdev, =
u32 addr);
+	u32 (*sdio_get_tx_addr)(struct rtw_dev *rtwdev, size_t size,
+				enum rtw_tx_queue_type queue);
+	int (*sdio_check_tx_credits)(struct =
rtw_dev *rtwdev, u8 queue,
+				     size_t count);
+	void (*sdio_enable_rx_agg)(struct rtw_dev *rtwdev);
+	bool (*sdio_use_cmd52)(u32 addr);
=20
 	/* for coex */
 	void (*coex_set_init)(struct rtw_dev *rtwdev);
@@ -1271,6 +1278,8 @@ =
struct rtw_chip_info {
 	bool path_div_supported;
 	bool ht_supported;
 	bool vht_supported;
+	bool sdio_reg_scrambling;
+	u16 sdio_rx_align;
 	u8 lps_deep_mode_supported;
=20
 	/* init values */
diff --git a/drivers/net/wireless/realtek/rtw88/reg.h =
b/drivers/net/wireless/realtek/rtw88/reg.h
index fc717ff6..d9753c9e 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/r=
ealtek/rtw88/reg.h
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
 #define =
REG_BT_COEX_TABLE_H2	0x06CE
 #define REG_BT_COEX_TABLE_H3	0x06CF
 #define REG_BBPSF_CTRL		0x06DC
+#define REG_MACID1		0x0700
+#define REG_BSSID1		0x0708
=20
 #define REG_BT_COEX_V2		0x0762
 #define BIT_GNT_BT_POLARITY	BIT(12)
diff --git a/drivers/net/wireless/real=
tek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 4c92fd35..006344a1 100644
--- a/drivers/net/wireless/realtek/rtw88/sd=
io.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -6,6 +6,8 @@
  *   Copyright(c) 2018-2019  Realtek Corporation
  */
=20
+#include <linux/bitops.h>
+#include <linux/bitrev.h>
 #include <linux/module.h>
 #include <linux/mmc/host.h>
 #include <linux/mmc/sdio_func.h>
@@ -40,6 +42,9 @@ static bool =
rtw_sdio_bus_claim_needed(struct rtw_sdio *rtwsdio)
=20
 static u32 rtw_sdio_to_bus_offset(struct rtw_dev *rtwdev, u32 addr)
 {
+	if (rtwdev->chip->ops->sdio_to_bus_offset)
+		return =
rtwdev->chip->ops->sdio_to_bus_offset(rtwdev, addr);
+
 	switch (addr & RTW_SDIO_BUS_MSK) {
 	case WLAN_IOREG_OFFSET:
 		addr &=3D WLAN_IOREG_REG_MSK;
@@ -62,8 +67,15 @@ static u32 =
rtw_sdio_to_bus_offset(struct rtw_dev *rtwdev, u32 addr)
 static bool rtw_sdio_use_memcpy_io(struct rtw_dev *rtwdev, u32 addr,
 				   u8 alignment)
 {
-	return IS_ALIGNED(addr, alignment) &&
-	       test_bit(RTW_FLAG_POWERON, rtwdev->flags);
+	if (!IS_ALIGNED(addr, alignment) ||
+	    !test_bit(RTW_FLAG_POWERON, =
rtwdev->flags))
+		return false;
+
+	if (rtwdev->chip->ops->sdio_use_cmd52 =
&&
+	    rtwdev->chip->ops->sdio_use_cmd52(addr))
+		return false;
+
+	return true;
 }
=20
 static void rtw_sdio_writel(struct rtw_dev *rtwdev, =
u32 val, u32 addr,
@@ -259,10 +271,120 @@ static u32 =
rtw_sdio_indirect_read32(struct rtw_dev *rtwdev, u32 addr,
 	return rtw_sdio_readl(rtwdev, reg_data, err_ret);
 }
=20
+static u8 rtw_sdio_nibble_permute(u8 val)
+{
+	/* Swap nibbles after =
bit-reversing each byte on SDIO local regs. */
+	return rol8(bitrev8(val), =
4);
+}
+
+static bool rtw_sdio_s9082c_needs_bitrev(u32 orig_addr, u32 off, =
u8 width)
+{
+	bool dword_aligned =3D width =3D=3D 4 && =
IS_ALIGNED(orig_addr, 4);
+
+	/* Reserved-page boundary byte 0x0209 stays =
unscrambled like efuse. */
+	if (off >=3D FW_START_ADDR_LEGACY || off =
=3D=3D REG_EFUSE_CTRL ||
+	    off =3D=3D REG_DWBCN0_CTRL + 1)
+		return false;
+
+	/*
+	 * On S9082C, the bit-reversal bypass on =
0x610/0x618/0x700/0x708 only
+	 * covers bytes +1..+3 during aligned 32-bit=
 accesses (0x610/0x618 use
+	 * direct 32-bit CMD53 or 8-bit CMD52 after =
power-on); 8/16-bit
+	 * accesses still bit-reverse bytes +1..+3 in =
hardware, while +0 and
+	 * MACID bytes +4..+5 stay unscrambled for all =
access widths.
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
+	case REG_MACID1 + 1 ... =
REG_MACID1 + 3:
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
+	case 0x0c4c:
+	case REG_RXIGI_A:
+	case 0x0c58:
+	case REG_OFDM0_XA_TX_IQ_IMBALANCE:
+	case REG_OFDM0_XB_TX_IQ_IMBALANCE:
+	case REG_TXAGCIDX:
+	case REG_3WIRE_SWB:
+		return false;
+	default:
+		return true;
+	}
+}
+
+static u32 rtw_sdio_s9082c_fixup_read(struct rtw_dev *rtwdev, u32 =
orig_addr,
+				      u32 val, u8 width)
+{
+	u32 out =3D 0;
+	u8 i;
+
+	for (i =3D 0; i < width; i++) {
+		u8 byte =3D (val >> (8 * i)) & 0xff;
+		u32 off;
+
+		if ((orig_addr & RTW_SDIO_BUS_MSK) =3D=3D =
SDIO_LOCAL_OFFSET) {
+			byte =3D rtw_sdio_nibble_permute(byte);
+		} else {
+			off =3D (orig_addr + i) & WLAN_IOREG_REG_MSK;
+			if (!(off =3D=3D REG_CR && byte =3D=3D 0xea &&
+			      !=
test_bit(RTW_FLAG_POWERON, rtwdev->flags)) &&
+			    =
rtw_sdio_s9082c_needs_bitrev(orig_addr, off, width))
+				byte =3D bitrev8(byte);
+		}
+
+		out |=3D (u32)byte << (8 * i);
+	}
+
+	return out;
+}
+
+static u32 rtw_sdio_s9082c_fixup_write(u32 orig_addr, =
u32 val, u8 width)
+{
+	u32 out =3D 0;
+	u8 i;
+
+	for (i =3D 0; i < width;=
 i++) {
+		u8 byte =3D (val >> (8 * i)) & 0xff;
+		u32 off;
+
+		if ((orig_addr & RTW_SDIO_BUS_MSK) =3D=3D SDIO_LOCAL_OFFSET) {
+			byte =3D rtw_sdio_nibble_permute(byte);
+		} else {
+			off =3D (orig_addr + i) & WLAN_IOREG_REG_MSK;
+			if =
(rtw_sdio_s9082c_needs_bitrev(orig_addr, off, width))
+				byte =3D bitrev8(byte);
+		}
+
+		out |=3D (u32)byte << (8 * i);
+	}
+
+	return out;
+}
+
 static u8 rtw_sdio_read8(struct rtw_dev *rtwdev, u32 =
addr)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr =3D addr;
 	int ret;
 	u8 val;
=20
@@ -284,6 +406,9 @@ static u8 rtw_sdio_read8(struct rtw_dev *rtwdev, =
u32 addr)
 	if (ret)
 		rtw_warn(rtwdev, "sdio read8 failed (0x%x): %d", =
addr, ret);
=20
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val =3D rtw_sdio_s9082c_fixup_read(rtwdev, orig_addr, val, 1);
+
 	return val;
 }
=20
@@ -291,6 +416,7 @@ static u16 rtw_sdio_read16(struct =
rtw_dev *rtwdev, u32 addr)
 {
 	struct rtw_sdio *rtwsdio =3D (struct =
rtw_sdio *)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr =3D =
addr;
 	int ret;
 	u16 val;
=20
@@ -312,6 +438,9 @@ static u16 =
rtw_sdio_read16(struct rtw_dev *rtwdev, u32 addr)
 	if (ret)
 		rtw_warn(rtwdev, "sdio read16 failed (0x%x): %d", addr, ret);
=20
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val =3D =
rtw_sdio_s9082c_fixup_read(rtwdev, orig_addr, val, 2);
+
 	return val;
 }
=20
@@ -319,6 +448,7 @@ static u32 rtw_sdio_read32(struct rtw_dev *rtwdev, =
u32 addr)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio =
*)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr =3D addr;
 	u32 val;
 	int ret;
=20
@@ -340,6 +470,9 @@ static u32 =
rtw_sdio_read32(struct rtw_dev *rtwdev, u32 addr)
 	if (ret)
 		rtw_warn(rtwdev, "sdio read32 failed (0x%x): %d", addr, ret);
=20
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val =3D =
rtw_sdio_s9082c_fixup_read(rtwdev, orig_addr, val, 4);
+
 	return val;
 }
=20
@@ -402,8 +535,12 @@ static void rtw_sdio_write8(struct rtw_dev *rtwdev=
, u32 addr, u8 val)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio =
*)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr =3D addr;
 	int ret;
=20
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val =3D rtw_sdio_s9082c_fixup_write(orig_addr, val, 1);
+
 	direct =3D rtw_sdio_use_direct_io(rtwdev, addr);
 	addr =3D =
rtw_sdio_to_io_address(rtwdev, addr, direct);
 	bus_claim =3D =
rtw_sdio_bus_claim_needed(rtwsdio);
@@ -427,8 +564,12 @@ static void =
rtw_sdio_write16(struct rtw_dev *rtwdev, u32 addr, u16 val)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr =3D addr;
 	int ret;
=20
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val =3D =
rtw_sdio_s9082c_fixup_write(orig_addr, val, 2);
+
 	direct =3D =
rtw_sdio_use_direct_io(rtwdev, addr);
 	addr =3D rtw_sdio_to_io_address(rtw=
dev, addr, direct);
 	bus_claim =3D rtw_sdio_bus_claim_needed(rtwsdio);
@@ -452,8 +593,12 @@ static void rtw_sdio_write32(struct rtw_dev *rtwdev, =
u32 addr, u32 val)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio =
*)rtwdev->priv;
 	bool direct, bus_claim;
+	u32 orig_addr =3D addr;
 	int ret;
=20
+	if (rtwdev->chip->sdio_reg_scrambling)
+		val =3D rtw_sdio_s9082c_fixup_write(orig_addr, val, 4);
+
 	direct =3D rtw_sdio_use_direct_io(rtwdev, addr);
 	addr =3D =
rtw_sdio_to_io_address(rtwdev, addr, direct);
 	bus_claim =3D =
rtw_sdio_bus_claim_needed(rtwsdio);
@@ -478,6 +623,9 @@ static u32 =
rtw_sdio_get_tx_addr(struct rtw_dev *rtwdev, size_t size,
 {
 	u32 txaddr;
=20
+	if (rtwdev->chip->ops->sdio_get_tx_addr)
+		return =
rtwdev->chip->ops->sdio_get_tx_addr(rtwdev, size, queue);
+
 	switch (queue) {
 	case RTW_TX_QUEUE_BCN:
 	case RTW_TX_QUEUE_H2C:
@@ -680,6 +828,10 @@ static int rtw_sdio_check_free_txpg(struct rtw_dev =
*rtwdev, u8 queue,
 {
 	unsigned int pages_free, pages_needed;
=20
+	if (rtwdev->chip->ops->sdio_check_tx_credits)
+		return =
rtwdev->chip->ops->sdio_check_tx_credits(rtwdev, queue,
+								count);
+
 	if (rtw_is_8723bs(rtwdev)) {
 		atomic_t *dedicated;
=20
@@ -932,8 +1084,20 @@ static int rtw_sdio_write_port_generic(struct rtw_dev=
 *rtwdev,
 				       enum rtw_tx_queue_type queue, u32 txaddr,
 				       size_t write_size, bool indicate_tx)
 {
+	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
 	int ret;
=20
+	if (rtwdev->chip->ops->sdio_check_tx_credits) {
+		guard(mutex)(&rtwsdio->tx_credit_lock);
+
+		ret =3D =
rtw_sdio_check_free_txpg(rtwdev, queue, skb->len);
+		if (ret)
+			return ret;
+
+		return rtw_sdio_write_to_port(rtwdev, skb, queue, =
txaddr,
+					      write_size, indicate_tx);
+	}
+
 	ret =3D rtw_sdio_check_free_txpg(rtwdev, queue, write_size);
 	if (ret)
 		return ret;
@@ -993,6 +1157,11 @@ static void rtw_sdio_enable_rx_aggrega=
tion(struct rtw_dev *rtwdev)
 {
 	u8 size, timeout;
=20
+	if (rtwdev->chip->ops->sdio_enable_rx_agg) {
+		rtwdev->chip->ops->sdio_e=
nable_rx_agg(rtwdev);
+		return;
+	}
+
 	switch (rtwdev->chip->id) {
 	case RTW_CHIP_TYPE_8723B:
 	case RTW_CHIP_TYPE_8703B:
@@ -1251,6 +1420,8 @@ static void rtw_sdio_interface_cfg(struct rtw_dev =
*rtwdev)
 	val &=3D 0xfff8;
 	if (rtw_is_8723bs(rtwdev))
 		val |=3D BIT_SDIO_TX_CTRL_ALWAYS_RECOGNIZE;
+	else if =
(rtwdev->chip->sdio_reg_scrambling)
+		val |=3D BIT_SDIO_TX_CTRL_INT_CLR;
 	rtw_write32(rtwdev, REG_SDIO_TX_CTRL, val);
 }
=20
@@ -1332,19 +1503,24 @@ static int rtw_sdio_write_data_h2c(struct rtw_dev =
*rtwdev, u8 *buf, u32 size)
 	return rtw_sdio_write_data(rtwdev, &pkt_info,=
 skb, RTW_TX_QUEUE_H2C);
 }
=20
+static bool rtw_sdio_needs_tx_retry(struct=
 rtw_dev *rtwdev)
+{
+	return rtw_is_8723bs(rtwdev) ||
+	       rtwdev->chip->ops->sdio_check_tx_credits;
+}
+
 /*
  * Both this and the wake below hold the TX queue lock across the length =
check
  * and the flag update, so a queue is only ever stopped while it =
really is
  * above the watermark, and the drain path always sees the flag =
the producer
  * set.
  */
-static void rtw_sdio_8723bs_stop_tx_queue(struc=
t rtw_dev *rtwdev,
-					  enum rtw_tx_queue_type queue,
-					  u16 q_map)
+static void rtw_sdio_stop_tx_queue(struct rtw_dev *rtwdev,
+				   enum rtw_tx_queue_type queue, u16 q_map)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
=20
-	if (!rtw_is_8723bs(rtwdev) || queue >=3D RTW_TX_QUEUE_BCN)
+	if (!rtw_sdio_needs_tx_retry(rtwdev) || queue >=3D RTW_TX_QUEUE_BCN)
 		return;
=20
 	guard(spinlock_irqsave)(&rtwsdio->tx_queue[queue].lock);
@@ -1359,13 +1535,12 @@ static void rtw_sdio_8723bs_stop_tx_queue(struct =
rtw_dev *rtwdev,
 	ieee80211_stop_queue(rtwdev->hw, q_map);
 }
=20
-static void rtw_sdio_8723bs_wake_tx_queue(struct rtw_dev *rtwdev,
-					  enum rtw_tx_queue_type queue,
-					  u16 q_map)
+static void rtw_sdio_wake_tx_queue(struct rtw_dev *rtwdev,
+				   enum rtw_tx_queue_type queue, u16 q_map)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
=20
-	if (!rtw_is_8723bs(rtwdev) || queue >=3D RTW_TX_QUEUE_BCN)
+	if (!rtw_sdio_needs_tx_retry(rtwdev) || queue >=3D RTW_TX_QUEUE_BCN)
 		return;
=20
 	guard(spinlock_irqsave)(&rtwsdio->tx_queue[queue].lock);
@@ -1401,7 +1576,7 @@ static int rtw_sdio_tx_write(struct rtw_dev *rtwdev,
 	/* The TX worker may already have freed the skb, so do not touch it. */
 	skb_queue_tail(&rtwsdio->tx_queue[queue], skb);
=20
-	rtw_sdio_8723bs_stop_tx_queue(rtwdev, queue, q_map);
+	rtw_sdio_stop_tx_queue(rtwdev, queue, q_map);
=20
 	return 0;
 }
@@ -1442,15 +1617,18 @@ static int rtw_sdio_rxfifo_recv(struct rtw_dev =
*rtwdev, u32 rx_len)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio =
*)rtwdev->priv;
 	const struct rtw_chip_info *chip =3D rtwdev->chip;
-	u32 pkt_desc_sz =3D chip->rx_pkt_desc_sz;
 	struct ieee80211_rx_status =
rx_status;
 	struct rtw_rx_pkt_stat pkt_stat;
 	struct sk_buff *skb, =
*split_skb;
 	u32 pkt_offset, curr_pkt_len;
+	u32 pkt_desc_sz, rx_align;
 	size_t bufsz;
 	u8 *rx_desc;
 	int ret;
=20
+	pkt_desc_sz =3D =
chip->rx_pkt_desc_sz;
+	rx_align =3D chip->sdio_rx_align ? : =
RTW_SDIO_DATA_PTR_ALIGN;
+
 	bufsz =3D sdio_align_size(rtwsdio->sdio_func, =
rx_len);
=20
 	skb =3D dev_alloc_skb(bufsz);
@@ -1475,8 +1653,7 @@ static =
int rtw_sdio_rxfifo_recv(struct rtw_dev *rtwdev, u32 rx_len)
 		pkt_offset =3D pkt_desc_sz + pkt_stat.drv_info_sz +
 			     pkt_stat.shift;
=20
-		curr_pkt_len =3D ALIGN(pkt_offset + =
pkt_stat.pkt_len,
-				     RTW_SDIO_DATA_PTR_ALIGN);
+		curr_pkt_len =3D ALIGN(pkt_offset + pkt_stat.pkt_len, rx_align);
=20
 		if (unlikely(pkt_offset + pkt_stat.pkt_len > rx_len)) {
 			rtw_dbg(rtwdev, RTW_DBG_SDIO,
@@ -1777,44 +1954,21 @@ static int =
rtw_sdio_process_tx_queue(struct rtw_dev *rtwdev,
 		return ret;
 	}
=20
-	rtw_sdio_8723bs_wake_tx_queue(rtwdev, queue, q_map);
+	rtw_sdio_wake_tx_queue(rtwdev, queue, q_map);
=20
 	return 0;
 }
=20
 /*
- * A page or output queue shortage, and a failed skb expansion, are =
transient
- * and leave the frame queued, so come back for it shortly. That=
 matters once
- * the mac80211 queue can be stopped: a stopped queue is =
handed no further
- * frames, so nothing else would kick this work item and=
 the access category
- * would stay stopped for good. The remaining errors =
are logged where they
- * happen and are not retried.
+ * For chips that enable rtw_sdio_needs_tx_retry(), -EBUSY (page/OQT
+ * shortage) and -ENOMEM (skb expansion failure) are transient errors that
+ * leave the frame queued and schedule a delayed retry after trying lower
+ * priority queues; other errors are logged where they occur and are not
+ * scheduled for delayed retry.
  *
  * After a management frame, restart =
from the highest priority queue so the
  * join sequence is not held up =
behind a data backlog.
  */
-static bool rtw_sdio_8723bs_reschedule_tx(stru=
ct rtw_dev *rtwdev,
-					  struct rtw_sdio_work_data *work_data,
-					  enum rtw_tx_queue_type queue, int ret)
-{
-	struct rtw_sdio =
*rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
-	unsigned long delay;
-
-	if (!rtw_is_8723bs(rtwdev))
-		return false;
-
-	if (ret =3D=3D -EBUSY ||=
 ret =3D=3D -ENOMEM)
-		delay =3D RTW_SDIO_TX_RETRY_DELAY;
-	else if (ret =3D=3D 0 && queue =3D=3D RTW_TX_QUEUE_MGMT)
-		delay =3D 0;
-	else
-		return false;
-
-	queue_delayed_work(rtwsdio->txwq, =
&work_data->work, delay);
-
-	return true;
-}
-
 static void =
rtw_sdio_tx_handler(struct work_struct *work)
 {
 	struct =
rtw_sdio_work_data *work_data =3D
@@ -1823,6 +1977,7 @@ static void =
rtw_sdio_tx_handler(struct work_struct *work)
 	struct rtw_sdio *rtwsdio;
 	struct rtw_dev *rtwdev;
 	int limit, queue, ret;
+	bool retry =3D false;
=20
 	rtwdev =3D work_data->rtwdev;
 	rtwsdio =3D (struct rtw_sdio =
*)rtwdev->priv;
@@ -1841,14 +1996,26 @@ static void =
rtw_sdio_tx_handler(struct work_struct *work)
 			if (ret > 0)
 				break;
=20
-			if (rtw_sdio_8723bs_reschedule_tx(rtwdev, work_data,
-							  queue, ret))
-				return;
+			if (rtw_sdio_needs_tx_retry(rtwdev)=
) {
+				if (ret =3D=3D -EBUSY || ret =3D=3D -ENOMEM) {
+					retry =3D true;
+					break;
+				}
+				if (ret =3D=3D 0 && queue =
=3D=3D RTW_TX_QUEUE_MGMT) {
+					queue_delayed_work(rtwsdio->txwq,
+							   &work_data->work, 0);
+					return;
+				}
+			}
=20
 			if (skb_queue_empty(&rtwsdio->tx_queue[queue]))
 				break;
 		}
 	}
+
+	if (retry)
+		queue_delayed_work(rtwsdio->txwq, &work_data->work,
+				   RTW_SDIO_TX_RETRY_DELAY);
 }
=20
 static void =
rtw_sdio_free_irq(struct rtw_dev *rtwdev,
diff --git =
a/drivers/net/wireless/realtek/rtw88/sdio.h b/drivers/net/wireless/realtek/=
rtw88/sdio.h
index 4f2c1fd5..b3d4e02d 100644
--- a/drivers/net/wireless/rea=
ltek/rtw88/sdio.h
+++ b/drivers/net/wireless/realtek/rtw88/sdio.h
@@ -22,6 +22,7 @@
=20
 /* SDIO Tx Control */
 #define REG_SDIO_TX_CTRL			=
(SDIO_LOCAL_OFFSET + 0x0000)
+#define BIT_SDIO_TX_CTRL_INT_CLR		BIT(1)
 #define BIT_SDIO_TX_CTRL_ALWAYS_RECOGNIZE	BIT(4)
=20
 /*SDIO status timeout*/
--=20
2.56.1

