Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159475;
	b=kgWldhx1aTWwg+fAsGUKcR/i4KHygB8k++MedEznylJfb+nkSNZIxI/n6yGmIGkOfgah
	 FfLW83V5O4oWc/XXD5MZRYvHYz6w5OUE8SRlGoZndk3IGN4GqkqrhpeWh9eRzNDZd2en2
	 OFJkSVsgYMKIEUzL7wzj14Pdx5v54YGGdG1PHeHXK3Qe8yTqY1POdGSLj5DuQY6uE6xly
	 7us9xajgikF7Mb673kUp9CCxv8kPFoF+VWcydtnwK7GMlbjUnfvG8Eo6s5fZ6P55rrP/l
	 t5GoC45YAmWtYYZQUqYmeGCtt4wt38ddJestrYkEODitJciH7JeXwrOuKo3JF7sQOSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159475;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=wF+e46wI1D4c8qyQzXHag9aWAz+QZI51mfENnFjKM5I=;
	b=slHd/WL9W3lyiD6oALsi3IpnV571jI9XQAKZ37ArBsmgvXQAKBypBshNBWh/77kMCNjc
	 Z3gd1Mj52adDONjYzS8vq02Z1f+V0opMVG0dVJ2P8tV552fsYIj5j/1UtcV1g0mXtpZni
	 SM1cFtK/rWZIV0BPONZxzP9XXkYb/xl6+zeTgNTCmFmwVOc88gmxVqdrBR78TjInGrJvj
	 6WNF+0ojD6/5FeAeBswyHoyEn9NTundbWAODbimSGSWQpRynx4WuF+NiwKK1Muz5xKK3P
	 assxbjC4anXPOG/J3RnYgy2CQH6M/D7I99KIgeib5TPuiulotFpCKCCmB4T8QqygFQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=z01V90y1;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=EF9i6tMu;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBBA606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 21:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=z01V90y1;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=EF9i6tMu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796159473;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=gjuua+jDx1YKNvNK1SOpJEDOQmE2HXuFYGd/piwP910=;
	b=z01V90y1Iep4vrM5nh21N+RrAL/O2/V/Yc76m/nviIlsiN+dPkr0DrszBF2a28S7
	Ea/CWCcFixCGg7sK0EYOtsW3XxwK0uLhnOoUwkf/rVpRJBm58/1bRcPLsW5CMIirHXa
	OChaFdTyVhX7Pg9M3A/2WDK2siCxJw7kAaPwl0vnl6wnnlIjgao/ZPvn75+27prxDRI
	AllyNyfyzR3m53yG3jqVn1K2MmhzzsifS/Hq9OfHjkeUOe7+XouYdJyA2okpznTTM3o
	EH49YCnImyqTzqXAXW0WysetkANEMSr+bRXxaslXffANfZguP/0UjVEXvRJQZPIQw2M
	gsMUrKblVA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796159473;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=gjuua+jDx1YKNvNK1SOpJEDOQmE2HXuFYGd/piwP910=;
	b=EF9i6tMuriMtQZ4ADtxh5mwXp2E0WE0LWC98QVHeRCjQePQJgM9h0IpKVBC5yEmY
	bx2ip1CZzbHfiym5AZgzo91aI+lJdg5H0WJvCi7/+ahbOBcDWM9yglwSFs2zL6IMutL
	dpdqAE3nd4VQ4i/n8kaFkXkVJgDPmGKE7NlMdAaE=
In-Reply-To:
 <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
References:
 <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Subject: [RFC PATCH rtw-next 3/4] wifi: rtw88: add RTL8189E and S9082C chip
 core
Message-ID: <010001a2337287d9-c98d5f77-e23f-4490-8033-82dca3041990-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 21:11:13 +0000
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
X-SES-Outgoing: 2026.12.01-24.110.104.197

Add chip definitions, 32-byte TX and 24-byte RX descriptor helpers,
PHY status parsing, power sequences, and S9082C bit-reversed
MAC/BB/RF, IQK/LCK calibration, and SDIO register mapping callbacks for
Realtek RTL8189E and SmartChip S9082C.

Signed-off-by: Alex Novak =
<neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/Kconfig    =
|    4 +
 drivers/net/wireless/realtek/rtw88/Makefile   |    3 +
 drivers/net/wireless/realtek/rtw88/rtw8189e.c | 1425 +++++++++++++++++
 drivers/net/wireless/realtek/rtw88/rtw8189e.h |   20 +
 4 files changed, 1452 insertions(+)
 create mode 100644 =
drivers/net/wireless/realtek/rtw88/rtw8189e.c
 create mode 100644 =
drivers/net/wireless/realtek/rtw88/rtw8189e.h

diff --git =
a/drivers/net/wireless/realtek/rtw88/Kconfig b/drivers/net/wireless/realtek=
/rtw88/Kconfig
index e1f40d6..58916f6 100644
--- a/drivers/net/wireless/rea=
ltek/rtw88/Kconfig
+++ b/drivers/net/wireless/realtek/rtw88/Kconfig
@@ -32,6 +32,10 @@ config RTW88_8822C
 config RTW88_8723X
 	tristate
=20
+config RTW88_8189E
+	tristate
+	select RTW88_8723X
+
 config RTW88_8703B
 	tristate
 	select RTW88_8723X
diff --git a/drivers/net/wireless/realtek/r=
tw88/Makefile b/drivers/net/wireless/realtek/rtw88/Makefile
index 6889b37..8a6ef91 100644
--- a/drivers/net/wireless/realtek/rtw88/Make=
file
+++ b/drivers/net/wireless/realtek/rtw88/Makefile
@@ -52,6 +52,9 @@ rtw88_8723x-objs		:=3D rtw8723x.o
 obj-$(CONFIG_RTW88_8703B)	+=3D rtw88_8703b.o
 rtw88_8703b-objs		:=3D =
rtw8703b.o rtw8703b_tables.o
=20
+obj-$(CONFIG_RTW88_8189E)	+=3D =
rtw88_8189e.o
+rtw88_8189e-objs		:=3D rtw8189e.o rtw8189e_table.o
+
 obj-$(CONFIG_RTW88_8723CS)	+=3D rtw88_8723cs.o
 rtw88_8723cs-objs		:=3D =
rtw8723cs.o
=20
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8189e.c =
b/drivers/net/wireless/realtek/rtw88/rtw8189e.c
new file mode 100644
index 0000000..9032d94
--- /dev/null
+++ b/drivers/net/wireless/realtek/rtw=
88/rtw8189e.c
@@ -0,0 +1,1425 @@
+// SPDX-License-Identifier: GPL-2.0 OR =
BSD-3-Clause
+/* Copyright(c) 2026 Alex Novak <neur-alx@agentmail.to>
+ */
+
+#include <linux/bitrev.h>
+#include <linux/module.h>
+#include "main.h"
+#include "mac.h"
+#include "phy.h"
+#include "reg.h"
+#include "rx.h"
+#include "sdio.h"
+#include "tx.h"
+#include "rtw8723x.h"
+#include "rtw8189e.h"
+#include "rtw8189e_table.h"
+
+struct rtw8189e_tx_desc {
+	__le32 w0;
+	__le32 w1;
+	__le32 w2;
+	__le32 w3;
+	__le32 w4;
+	__le32 w5;
+	__le32 w6;
+	__le32 w7;
+} __packed;
+
+/* 8188E/8189E 32-byte TX descriptor (w0..w7) differences =
vs 40-byte rtw88 */
+#define RTW8189E_TXD_W0_FS			BIT(27)
+#define RTW8189E_TXD_W0_OWN			BIT(31)
+#define RTW8189E_TXD_W1_MACID			=
GENMASK(5, 0)
+#define RTW8189E_TXD_W1_RATE_ID			GENMASK(19, 16)
+#define RTW8189E_TXD_W1_NAVUSEHDR		BIT(20)
+#define =
RTW8189E_TXD_W1_PKT_OFFSET		GENMASK(30, 26)
+#define RTW8189E_TXD_W3_SW_SEQ=
			GENMASK(27, 16)
+#define RTW8189E_TXD_W3_EN_HWSEQ		BIT(31)
+#define RTW8189E_TXD_W4_RTSRATE			GENMASK(4, 0)
+#define =
RTW8189E_TXD_W4_HW_SSN_SEL		GENMASK(7, 6)
+#define RTW8189E_TXD_W4_USE_RATE=
		BIT(8)
+#define RTW8189E_TXD_W4_DISDATAFB		BIT(10)
+#define RTW8189E_TXD_W4_USE_RTS			BIT(12)
+#define =
RTW8189E_TXD_W4_HW_RTS_EN		BIT(13)
+#define RTW8189E_TXD_W4_DATA_STBC		=
GENMASK(23, 22)
+#define RTW8189E_TXD_W4_DATA_SHORT		BIT(24)
+#define RTW8189E_TXD_W4_DATA_BW			BIT(25)
+#define =
RTW8189E_TXD_W4_RTS_SHORT		BIT(26)
+#define RTW8189E_TXD_W5_DATARATE		=
GENMASK(5, 0)
+#define RTW8189E_TXD_W5_SGI			BIT(6)
+#define RTW8189E_TXD_W5_DATARATE_FB_LIMIT	GENMASK(12, 8)
+#define RTW8189E_TXD_W5_RTS_FB_LIMIT		GENMASK(16, 13)
+#define RTW8189E_TXD_W6_MAX_AGG_NUM		GENMASK(15, 11)
+#define RTW8189E_TXD_W7_SW_DEFINE		GENMASK(27, 16)
+
+/* 8188E/8189E 24-byte RX descriptor (w0..w5) differences */
+#define RTW8189E_RXD_W1_MACID			GENMASK(4, 0)
+#define =
RTW8189E_RXD_W3_RX_RATE			GENMASK(5, 0)
+#define RTW8189E_RXD_W3_BW			=
BIT(9)
+#define RTW8189E_RXD_W3_RPT_SEL			GENMASK(15, 14)
+
+#define S9082C_SDIO_LOCAL_BASE			0x2000
+#define S9082C_SDIO_MAC_OFFSET			=
0x4000
+#define S9082C_HSSI1_PI_EN			BIT(8)
+#define S9082C_HSSI2_ADDR_MSK	=
		GENMASK(30, 23)
+#define S9082C_HSSI2_TRIG			BIT(31)
+#define S9082C_SIPI_ADDR_MSK			GENMASK(27, 20)
+#define =
S9082C_RFCFGCH_CH_MSK			GENMASK(9, 0)
+#define S9082C_RFCFGCH_BW_MSK			=
GENMASK(11, 10)
+#define S9082C_RFCFGCH_TX_MSK			GENMASK(14, 12)
+#define S9082C_XTAL_CAP_MSK			GENMASK(5, 0)
+#define =
S9082C_XTAL_CAP_LO_MSK			GENMASK(5, 0)
+#define S9082C_XTAL_CAP_HI_MSK			=
GENMASK(11, 6)
+#define S9082C_XTAL_CTRL_MSK			GENMASK(22, 11)
+#define S9082C_CCK_AGC_LNA_MSK			GENMASK(7, 5)
+#define =
S9082C_CCK_AGC_VGA_MSK			GENMASK(4, 0)
+#define S9082C_OFDM_GAIN_MSK			=
GENMASK(5, 0)
+#define S9082C_OFDM_PWDB_MSK			GENMASK(7, 1)
+#define S9082C_OFDM_BW40_RES_MSK		GENMASK(11, 10)
+#define =
S9082C_MAC_BW40_OFFSET_MSK		GENMASK(7, 5)
+#define S9082C_BB_BW40_OFFSET_MS=
K		GENMASK(1, 0)
+#define S9082C_BB_PWR_SAV5_BW40_MSK		GENMASK(27, 26)
+#define S9082C_IQK_TX0_EXT_A_BIT		BIT(24)
+#define =
S9082C_IQK_TX0_EXT_C_BIT		BIT(26)
+#define S9082C_IQK_A_PI_MOD_MSK			=
GENMASK(31, 8)
+#define S9082C_IQK_RX_PATH_MSK			GENMASK(27, 24)
+
+static const struct rtw_pwr_seq_cmd trans_carddis_to_cardemu_8189e[] =3D {
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_WRITE, BIT(0), 0},
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_POLLING, BIT(1), BIT(1)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(3) =
| BIT(4), 0},
+	{0xFFFF,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 0,
+	 RTW_PWR_CMD_END, 0, 0},
+};
+
+static const struct rtw_pwr_seq_cmd=
 trans_cardemu_to_act_8189e[] =3D {
+	{0x0006,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_POLLING, =
BIT(1), BIT(1)},
+	{0x0002,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(0) =
| BIT(1), 0},
+	{0x0026,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(7), BIT(7)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(7), 0},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(4) =
| BIT(3), 0},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(0), BIT(0)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_POLLING, BIT(0), 0},
+	{0x0023,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(4),=
 0},
+	{0xFFFF,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 0,
+	 RTW_PWR_CMD_END, 0, 0},
+};
+
+static const struct rtw_pwr_seq_cmd =
trans_act_to_cardemu_8189e[] =3D {
+	{0x001F,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0xFF, =
0},
+	{0x0023,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(4), BIT(4)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(1), BIT(1)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_POLLING, =
BIT(1), 0},
+	{0xFFFF,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 0,
+	 RTW_PWR_CMD_END, 0, 0},
+};
+
+static const struct rtw_pwr_seq_cmd=
 trans_cardemu_to_carddis_8189e[] =3D {
+	{0x0026,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(7),=
 BIT(7)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_USB_MSK | =
RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(3) | =
BIT(4), BIT(3)},
+	{0x0007,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_USB_MSK | RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0xFF, 0},
+	{0x0041,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_USB_MSK | RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(4), 0},
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_WRITE, =
BIT(0), BIT(0)},
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_POLLING, =
BIT(1), 0},
+	{0xFFFF,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 0,
+	 RTW_PWR_CMD_END, 0, 0},
+};
+
+static const struct rtw_pwr_seq_cmd=
 * const card_enable_flow_8189e[] =3D {
+	trans_carddis_to_cardemu_8189e,
+	trans_cardemu_to_act_8189e,
+	NULL
+};
+
+static const struct =
rtw_pwr_seq_cmd * const card_disable_flow_8189e[] =3D {
+	trans_act_to_cardemu_8189e,
+	trans_cardemu_to_carddis_8189e,
+	NULL
+};
+
+static const struct rtw_pwr_seq_cmd s9082c_enable_seq[] =3D {
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_WRITE, 0x08, 0x00},
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_POLLING, =
0x04, 0x04},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0x18, 0x00},
+	{0x0006,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_POLLING, 0x40, 0x40},
+	{0x0002,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0xC0, =
0x00},
+	{0x0026,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0x01, 0x01},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0x01, 0x00},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0x18, =
0x00},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0x80, 0x80},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_POLLING, 0x80, 0x00},
+	{0x0023,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0x08, =
0x00},
+	{0xFFFF,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 0,
+	 RTW_PWR_CMD_END, 0, 0},
+};
+
+static const struct rtw_pwr_seq_cmd * =
const s9082c_card_enable_flow[] =3D {
+	s9082c_enable_seq,
+	NULL
+};
+
+/* S9082C locks up on standard card disable; leave power down empty */
+static const struct rtw_pwr_seq_cmd * const s9082c_card_disable_flow[] =3D=
 {
+	NULL
+};
+
+static const struct rtw_page_table page_table_8189e[] =3D =
{
+	{0, 9, 0, 0, 1},
+	{0, 9, 0, 0, 1},
+	{0, 9, 0, 0, 1},
+	{0, 9, 0, 0, 1},
+	{0, 9, 0, 0, 1},
+};
+
+static const struct rtw_rqpn =
rqpn_table_8189e[] =3D {
+	{RTW_DMA_MAPPING_NORMAL, RTW_DMA_MAPPING_NORMAL,
+	 RTW_DMA_MAPPING_LOW, RTW_DMA_MAPPING_LOW,
+	 RTW_DMA_MAPPING_HIGH, =
RTW_DMA_MAPPING_HIGH},
+	{RTW_DMA_MAPPING_NORMAL, RTW_DMA_MAPPING_NORMAL,
+	 RTW_DMA_MAPPING_LOW, RTW_DMA_MAPPING_LOW,
+	 RTW_DMA_MAPPING_HIGH, =
RTW_DMA_MAPPING_HIGH},
+	{RTW_DMA_MAPPING_NORMAL, RTW_DMA_MAPPING_NORMAL,
+	 RTW_DMA_MAPPING_LOW, RTW_DMA_MAPPING_LOW,
+	 RTW_DMA_MAPPING_HIGH, =
RTW_DMA_MAPPING_HIGH},
+	{RTW_DMA_MAPPING_NORMAL, RTW_DMA_MAPPING_NORMAL,
+	 RTW_DMA_MAPPING_LOW, RTW_DMA_MAPPING_LOW,
+	 RTW_DMA_MAPPING_HIGH, =
RTW_DMA_MAPPING_HIGH},
+	{RTW_DMA_MAPPING_NORMAL, RTW_DMA_MAPPING_NORMAL,
+	 RTW_DMA_MAPPING_LOW, RTW_DMA_MAPPING_LOW,
+	 RTW_DMA_MAPPING_HIGH, =
RTW_DMA_MAPPING_HIGH},
+};
+
+static const struct rtw_rfe_def =
rtw8189e_rfe_defs[] =3D {
+	[0] =3D { .phy_pg_tbl =3D &rtw8189e_bb_pg_tbl,
+		.txpwr_lmt_tbl =3D &rtw8189e_txpwr_lmt_tbl, },
+};
+
+static u32 s9082c_bitrev32(u32 val)
+{
+	return (u32)bitrev8(val) |
+	       ((u32)bitrev8(val >> 8) << 8) |
+	       ((u32)bitrev8(val >> 16) =
<< 16) |
+	       ((u32)bitrev8(val >> 24) << 24);
+}
+
+static bool s9082c_is_nd_bbreg(u32 addr)
+{
+	u32 off =3D addr & 0x0fff;
+
+	switch (off) {
+	case 0x824:
+	case 0x82c:
+	case 0xa20:
+	case 0xa24:
+	case 0xa28:
+	case 0xc4c:
+	case 0xc50:
+	case 0xc58:
+	case 0xc80:
+	case 0xc88:
+	case 0xc94:
+	case 0xe00:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static u32 s9082c_read_bbreg(struct rtw_dev =
*rtwdev, u32 addr, u32 mask)
+{
+	u32 orig;
+
+	orig =3D rtw_read32(rtwdev,=
 addr);
+	if (!s9082c_is_nd_bbreg(addr))
+		orig =3D s9082c_bitrev32(orig);
+
+	if (mask !=3D MASKDWORD)
+		orig =3D (orig & mask) >> __ffs(mask);
+
+	return orig;
+}
+
+static void s9082c_write_bbreg(struct rtw_dev *rtwdev,=
 u32 addr, u32 mask,
+			       u32 data)
+{
+	bool is_nd =3D =
s9082c_is_nd_bbreg(addr);
+	u32 orig;
+
+	if (mask !=3D MASKDWORD) {
+		orig =3D rtw_read32(rtwdev, addr);
+		if (!is_nd)
+			orig =3D s9082c_bitrev32(orig);
+		data =3D (orig & ~mask) | ((data << =
__ffs(mask)) & mask);
+	}
+
+	if (!is_nd)
+		data =3D =
s9082c_bitrev32(data);
+	rtw_write32(rtwdev, addr, data);
+}
+
+static u32 s9082c_read_rf(struct rtw_dev *rtwdev, enum rtw_rf_path rf_path=
,
+			  u32 addr, u32 mask)
+{
+	const struct rtw_rf_sipi_addr *sipi;
+	u32 tmplong, tmplong2, val;
+	u8 pi_en;
+
+	sipi =3D =
&rtwdev->chip->rf_sipi_read_addr[rf_path];
+	addr &=3D 0xff;
+
+	tmplong =3D rtw_read32(rtwdev, sipi->hssi_2) & ~S9082C_HSSI2_TRIG;
+	tmplong2 =3D tmplong | S9082C_HSSI2_TRIG;
+	u32p_replace_bits(&tmplong2, =
addr, S9082C_HSSI2_ADDR_MSK);
+
+	rtw_write32(rtwdev, sipi->hssi_2, =
tmplong);
+	usleep_range(10, 20);
+	rtw_write32(rtwdev, sipi->hssi_2, =
tmplong2);
+	usleep_range(110, 150);
+
+	pi_en =3D s9082c_read_bbreg(rtwdev=
, sipi->hssi_1, S9082C_HSSI1_PI_EN);
+	if (pi_en)
+		val =3D =
s9082c_read_bbreg(rtwdev, sipi->lssi_read_pi, RFREG_MASK);
+	else
+		val =3D s9082c_read_bbreg(rtwdev, sipi->lssi_read, RFREG_MASK);
+
+	if (mask !=3D RFREG_MASK)
+		val =3D (val & mask) >> __ffs(mask);
+
+	return val;
+}
+
+static bool s9082c_write_rf(struct rtw_dev *rtwdev, =
enum rtw_rf_path rf_path,
+			    u32 addr, u32 mask, u32 data)
+{
+	const struct rtw_chip_info *chip =3D rtwdev->chip;
+	u32 orig, val;
+
+	addr &=3D 0xff;
+	if (mask !=3D RFREG_MASK) {
+		orig =3D =
s9082c_read_rf(rtwdev, rf_path, addr, RFREG_MASK);
+		data =3D (orig & =
~mask) | ((data << __ffs(mask)) & mask);
+	}
+
+	val =3D =
u32_encode_bits(addr, S9082C_SIPI_ADDR_MSK) | (data & RFREG_MASK);
+	s9082c_write_bbreg(rtwdev, chip->rf_sipi_addr[rf_path], MASKDWORD, val);
+
+	return true;
+}
+
+static void rtw8189e_fill_txdesc(struct rtw_dev =
*rtwdev,
+				 struct rtw_tx_pkt_info *pkt_info,
+				 struct sk_buff *skb)
+{
+	struct rtw8189e_tx_desc *tx_desc =3D (struct rtw8189e_tx_desc =
*)skb->data;
+	bool bw40 =3D pkt_info->bw =3D=3D RTW_CHANNEL_WIDTH_40;
+
+	tx_desc->w0 =3D le32_encode_bits(pkt_info->tx_pkt_size, =
RTW_TX_DESC_W0_TXPKTSIZE) |
+		      le32_encode_bits(pkt_info->offset, =
RTW_TX_DESC_W0_OFFSET) |
+		      le32_encode_bits(pkt_info->bmc, =
RTW_TX_DESC_W0_BMC) |
+		      le32_encode_bits(pkt_info->ls, =
RTW_TX_DESC_W0_LS) |
+		      le32_encode_bits(1, RTW8189E_TXD_W0_FS) |
+		      le32_encode_bits(1, RTW8189E_TXD_W0_OWN);
+
+	tx_desc->w1 =3D le32_encode_bits(pkt_info->mac_id, RTW8189E_TXD_W1_MACID)=
 |
+		      le32_encode_bits(pkt_info->qsel, RTW_TX_DESC_W1_QSEL) |
+		      le32_encode_bits(pkt_info->rate_id, RTW8189E_TXD_W1_RATE_ID) |
+		      le32_encode_bits(pkt_info->nav_use_hdr, RTW8189E_TXD_W1_NAVUSEHDR)=
 |
+		      le32_encode_bits(pkt_info->sec_type, RTW_TX_DESC_W1_SEC_TYPE) |
+		      le32_encode_bits(pkt_info->pkt_offset, RTW8189E_TXD_W1_PKT_OFFSET)=
;
+
+	tx_desc->w2 =3D le32_encode_bits(pkt_info->ampdu_en, =
RTW_TX_DESC_W2_AGG_EN) |
+		      le32_encode_bits(pkt_info->report, =
RTW_TX_DESC_W2_SPE_RPT) |
+		      le32_encode_bits(pkt_info->ampdu_density=
, RTW_TX_DESC_W2_AMPDU_DEN) |
+		      le32_encode_bits(pkt_info->bt_null, =
RTW_TX_DESC_W2_BT_NULL);
+
+	tx_desc->w3 =3D le32_encode_bits(pkt_info->seq=
, RTW8189E_TXD_W3_SW_SEQ) |
+		      le32_encode_bits(pkt_info->en_hwseq, =
RTW8189E_TXD_W3_EN_HWSEQ);
+
+	tx_desc->w4 =3D le32_encode_bits(pkt_info->h=
w_ssn_sel, RTW8189E_TXD_W4_HW_SSN_SEL) |
+		      le32_encode_bits(pkt_info=
->use_rate, RTW8189E_TXD_W4_USE_RATE) |
+		      le32_encode_bits(pkt_info-=
>dis_rate_fallback, RTW8189E_TXD_W4_DISDATAFB) |
+		      =
le32_encode_bits(pkt_info->rts, RTW8189E_TXD_W4_USE_RTS) |
+		      le32_encode_bits(pkt_info->rts, RTW8189E_TXD_W4_HW_RTS_EN) |
+		      le32_encode_bits(pkt_info->stbc, RTW8189E_TXD_W4_DATA_STBC) |
+		      le32_encode_bits(pkt_info->short_gi, RTW8189E_TXD_W4_DATA_SHORT) |
+		      le32_encode_bits(bw40, RTW8189E_TXD_W4_DATA_BW);
+
+	tx_desc->w5 =3D le32_encode_bits(pkt_info->rate, RTW8189E_TXD_W5_DATARATE=
) |
+		      le32_encode_bits(pkt_info->short_gi && pkt_info->rate >=3D =
DESC_RATEMCS0,
+				       RTW8189E_TXD_W5_SGI) |
+		      =
le32_encode_bits(0xf, RTW8189E_TXD_W5_RTS_FB_LIMIT);
+
+	if (rtwdev->chip->old_datarate_fb_limit)
+		tx_desc->w5 |=3D =
le32_encode_bits(0x1f, RTW8189E_TXD_W5_DATARATE_FB_LIMIT);
+
+	tx_desc->w6 =3D le32_encode_bits(pkt_info->ampdu_factor,
+				       RTW8189E_TXD_W6_MAX_AGG_NUM);
+
+	tx_desc->w7 =3D =
le32_encode_bits(pkt_info->sn, RTW8189E_TXD_W7_SW_DEFINE);
+
+	if (pkt_info->rts) {
+		tx_desc->w4 |=3D le32_encode_bits(DESC_RATE24M, =
RTW8189E_TXD_W4_RTSRATE) |
+			       le32_encode_bits(1, =
RTW8189E_TXD_W4_RTS_SHORT);
+	}
+}
+
+static int rtw8189e_query_rx_desc(str=
uct rtw_dev *rtwdev, void *rx_desc8,
+				  struct rtw_rx_pkt_stat =
*pkt_stat,
+				  struct ieee80211_rx_status *rx_status)
+{
+	u32 desc_sz =3D rtwdev->chip->rx_pkt_desc_sz;
+	struct rtw_rx_desc =
*rx_desc =3D rx_desc8;
+	struct ieee80211_hdr *hdr;
+	u32 enc_type, swdec;
+	void *phy_status;
+
+	memset(pkt_stat, 0, sizeof(*pkt_stat));
+
+	pkt_stat->pkt_len =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_PKT_LEN);
+	pkt_stat->crc_err =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_CRC32);
+	pkt_stat->icv_err =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_ICV_ERR);
+	pkt_stat->drv_info_sz =3D le32_get_bits(rx_desc->w0,
+					      RTW_RX_DESC_W0_DRV_INFO_SIZE);
+	enc_type =3D =
le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_ENC_TYPE);
+	pkt_stat->shift =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_SHIFT);
+	pkt_stat->phy_status =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_PHYST);
+	swdec =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_SWDEC);
+	pkt_stat->decrypted =3D !swdec && enc_type !=3D =
RX_DESC_ENC_NONE;
+
+	pkt_stat->cam_id =3D le32_get_bits(rx_desc->w1, =
RTW8189E_RXD_W1_MACID);
+
+	pkt_stat->rate =3D le32_get_bits(rx_desc->w3, =
RTW8189E_RXD_W3_RX_RATE);
+	pkt_stat->bw =3D le32_get_bits(rx_desc->w3, =
RTW8189E_RXD_W3_BW) ?
+		       RTW_CHANNEL_WIDTH_40 : =
RTW_CHANNEL_WIDTH_20;
+	pkt_stat->is_c2h =3D le32_get_bits(rx_desc->w3, =
RTW8189E_RXD_W3_RPT_SEL) !=3D 0;
+
+	pkt_stat->tsf_low =3D =
le32_get_bits(rx_desc->w5, RTW_RX_DESC_W5_TSFL);
+
+	if =
(unlikely(pkt_stat->rate >=3D DESC_RATE_MAX))
+		return -EINVAL;
+
+	if (unlikely(pkt_stat->drv_info_sz &&
+		     pkt_stat->drv_info_sz !=3D =
PHY_STATUS_SIZE))
+		return -EINVAL;
+
+	if (unlikely(pkt_stat->phy_status =
&& !pkt_stat->drv_info_sz))
+		return -EINVAL;
+
+	if =
(unlikely(pkt_stat->pkt_len > IEEE80211_MAX_MPDU_LEN_VHT_11454))
+		return -EINVAL;
+
+	pkt_stat->drv_info_sz *=3D 8;
+
+	if (pkt_stat->is_c2h)
+		return 0;
+
+	if (unlikely(pkt_stat->pkt_len =
<=3D FCS_LEN))
+		return -EINVAL;
+
+	phy_status =3D rx_desc8 + desc_sz + =
pkt_stat->shift;
+	hdr =3D phy_status + pkt_stat->drv_info_sz;
+	pkt_stat->hdr =3D hdr;
+
+	if (pkt_stat->phy_status)
+		rtwdev->chip->ops->query_phy_status(rtwdev, phy_status, pkt_stat);
+
+	rtw_rx_fill_rx_status(rtwdev, pkt_stat, hdr, rx_status);
+
+	return 0;
+}
+
+static void rtw8189e_query_phy_status_cck(struct rtw_dev *rtwdev, void =
*phy_raw,
+					  struct rtw_rx_pkt_stat *pkt_stat)
+{
+	struct phy_status_8723x *phy_status =3D phy_raw;
+	u8 lna_idx =3D =
u8_get_bits(phy_status->cck_agc_rpt_ofdm_cfosho_a,
+				 =
S9082C_CCK_AGC_LNA_MSK);
+	u8 vga_idx =3D u8_get_bits(phy_status->cck_agc_r=
pt_ofdm_cfosho_a,
+				 S9082C_CCK_AGC_VGA_MSK);
+	s8 min_rx_power =3D =
-120;
+	s8 rx_power;
+
+	rx_power =3D -96 + (vga_idx * 2) - (lna_idx * 6);
+
+	pkt_stat->bw =3D RTW_CHANNEL_WIDTH_20;
+	pkt_stat->rx_power[RF_PATH_A] =
=3D rx_power;
+	pkt_stat->rssi =3D rtw_phy_rf_power_2_rssi(pkt_stat->rx_pow=
er, 1);
+	pkt_stat->signal_power =3D max(pkt_stat->rx_power[RF_PATH_A], =
min_rx_power);
+	rtwdev->dm_info.rssi[RF_PATH_A] =3D pkt_stat->rssi;
+}
+
+static void rtw8189e_query_phy_status_ofdm(struct rtw_dev *rtwdev, void =
*phy_raw,
+					   struct rtw_rx_pkt_stat *pkt_stat)
+{
+	struct phy_status_8723x *phy_status =3D phy_raw;
+	struct rtw_dm_info =
*dm_info =3D &rtwdev->dm_info;
+	s8 val_s8;
+
+	val_s8 =3D =
u8_get_bits(phy_status->path_agc[RF_PATH_A].gain,
+			     =
S9082C_OFDM_GAIN_MSK);
+	pkt_stat->rx_power[RF_PATH_A] =3D (val_s8 * 2) - =
110;
+	pkt_stat->rssi =3D rtw_phy_rf_power_2_rssi(pkt_stat->rx_power, 1);
+	pkt_stat->rx_snr[RF_PATH_A] =3D phy_status->path_rxsnr[RF_PATH_A];
+
+	val_s8 =3D u8_get_bits(phy_status->cck_sig_qual_ofdm_pwdb_all,
+			     S9082C_OFDM_PWDB_MSK);
+	pkt_stat->signal_power =3D val_s8 - 110;
+
+	pkt_stat->rx_evm[RF_PATH_A] =3D phy_status->stream_rxevm[RF_PATH_A];
+	pkt_stat->cfo_tail[RF_PATH_A] =3D phy_status->path_cfotail[RF_PATH_A];
+
+	dm_info->curr_rx_rate =3D pkt_stat->rate;
+	dm_info->rssi[RF_PATH_A] =3D =
pkt_stat->rssi;
+	dm_info->rx_snr[RF_PATH_A] =3D pkt_stat->rx_snr[RF_PATH_A=
] >> 1;
+	dm_info->cfo_tail[RF_PATH_A] =3D (pkt_stat->cfo_tail[RF_PATH_A] *=
 5) >> 1;
+
+	val_s8 =3D (s8)pkt_stat->rx_evm[RF_PATH_A];
+	val_s8 =3D clamp_t(s8, -val_s8 >> 1, 0, 64);
+	val_s8 &=3D =
S9082C_OFDM_GAIN_MSK;
+	dm_info->rx_evm_dbm[RF_PATH_A] =3D val_s8;
+}
+
+static void rtw8189e_query_phy_status(struct rtw_dev *rtwdev, u8 =
*phy_status,
+				      struct rtw_rx_pkt_stat *pkt_stat)
+{
+	if (pkt_stat->rate <=3D DESC_RATE11M)
+		rtw8189e_query_phy_status_cck(rt=
wdev, phy_status, pkt_stat);
+	else
+		rtw8189e_query_phy_status_ofdm(rtwde=
v, phy_status, pkt_stat);
+}
+
+static void rtw8189e_phy_set_param(struct =
rtw_dev *rtwdev)
+{
+	u8 xtal_cap =3D u8_get_bits(rtwdev->efuse.crystal_cap=
,
+				  S9082C_XTAL_CAP_MSK);
+	u32 xtal_val;
+
+	/* power on BB/RF domain=
 */
+	rtw_write16_set(rtwdev, REG_SYS_FUNC_EN,
+			BIT_FEN_EN_25_1 | =
BIT_FEN_BB_GLB_RST | BIT_FEN_BB_RSTB);
+	rtw_write8_set(rtwdev, REG_RF_CTRL=
,
+		       BIT_RF_EN | BIT_RF_RSTB | BIT_RF_SDM_RSTB);
+	rtw_write8(rtwdev, REG_AFE_CTRL1 + 1, 0x80);
+
+	rtw_phy_load_tables(rtwd=
ev);
+
+	rtw_write32_clr(rtwdev, REG_RCR, BIT_RCR_ADF);
+	rtw_write8_set(rtwdev, REG_HIQ_NO_LMT_EN, 0xff);
+	xtal_val =3D =
u32_encode_bits(xtal_cap, S9082C_XTAL_CAP_LO_MSK) |
+		   u32_encode_bits(xtal_cap, S9082C_XTAL_CAP_HI_MSK);
+	rtw_write32_mask(rtwdev, REG_AFE_XTAL_CTRL, BIT_MASK_XTAL, xtal_val);
+
+	rtw_phy_init(rtwdev);
+}
+
+static void rtw8189e_set_channel_rf(struct =
rtw_dev *rtwdev, u8 channel, u8 bw)
+{
+	u32 rf_cfgch;
+
+	rf_cfgch =3D rtw_read_rf(rtwdev, RF_PATH_A, RF_CFGCH, RFREG_MASK);
+	rf_cfgch &=3D ~(RFCFGCH_CHANNEL_MASK | RFCFGCH_BW_MASK);
+	rf_cfgch |=3D u32_encode_bits(channel, RFCFGCH_CHANNEL_MASK);
+
+	switch (bw) {
+	case RTW_CHANNEL_WIDTH_20:
+		rf_cfgch |=3D =
RFCFGCH_BW_20M;
+		break;
+	case RTW_CHANNEL_WIDTH_40:
+		rf_cfgch |=3D RFCFGCH_BW_40M;
+		break;
+	default:
+		break;
+	}
+
+	rtw_write_rf(rtwdev, RF_PATH_A, RF_CFGCH, RFREG_MASK, rf_cfgch);
+}
+
+static void rtw8189e_set_channel_bb(struct rtw_dev *rtwdev, u8 channel, u8=
 bw,
+				    u8 primary_ch_idx)
+{
+	switch (bw) {
+	case RTW_CHANNEL_WIDTH_20:
+		rtw_write32_mask(rtwdev, REG_FPGA0_RFMOD, =
BIT_MASK_RFMOD, 0x0);
+		rtw_write32_mask(rtwdev, REG_FPGA1_RFMOD, =
BIT_MASK_RFMOD, 0x0);
+		break;
+	case RTW_CHANNEL_WIDTH_40:
+		rtw_write32_mask(rtwdev, REG_FPGA0_RFMOD, BIT_MASK_RFMOD, 0x1);
+		rtw_write32_mask(rtwdev, REG_FPGA1_RFMOD, BIT_MASK_RFMOD, 0x1);
+		rtw_write32_mask(rtwdev, REG_CCK0_SYS, BIT_CCK_SIDE_BAND,
+				 primary_ch_idx =3D=3D RTW_SC_20_UPPER ? 1 : 0);
+		rtw_write32_mask(rtwdev, REG_OFDM_FA_RSTD_11N,
+				 =
S9082C_OFDM_BW40_RES_MSK,
+				 primary_ch_idx =3D=3D RTW_SC_20_UPPER ? 2 :=
 1);
+		break;
+	default:
+		break;
+	}
+}
+
+static void =
rtw8189e_set_channel(struct rtw_dev *rtwdev, u8 channel,
+				 u8 bandwidth, u8 primary_chan_idx)
+{
+	rtw8189e_set_channel_bb(rtwde=
v, channel, bandwidth, primary_chan_idx);
+	rtw8189e_set_channel_rf(rtwdev,=
 channel, bandwidth);
+}
+
+static void rtw8189e_phy_calibration(struct =
rtw_dev *rtwdev)
+{
+	rtw8723x_lck(rtwdev);
+}
+
+static int =
s9082c_mac_init(struct rtw_dev *rtwdev)
+{
+	size_t i;
+
+	for (i =3D 0; i < s9082c_mac_init_seq_len; i++) {
+		rtw_write32(rtwdev, s9082c_mac_init_seq[i].reg,
+			    =
s9082c_mac_init_seq[i].val);
+		udelay(1);
+	}
+
+	rtw_write16(rtwdev, =
0x04ca, 0xe0e0);
+	rtw_write16_set(rtwdev, REG_APS_FSMCO, 0x0008);
+	rtw_write16_set(rtwdev, REG_CR, 0x60fc);
+
+	return 0;
+}
+
+static void s9082c_set_rf_path_switch(struct rtw_dev *rtwdev, bool =
is_main)
+{
+	rtw_write8_set(rtwdev, 0x004e, 0x01);
+	s9082c_write_bbreg(rtwdev, 0x0878, 0x2000, 1);
+	s9082c_write_bbreg(rtwde=
v, 0x0870, 0x300, 0);
+	rtw_write16(rtwdev, 0x0914, 0x4080);
+	s9082c_write_bbreg(rtwdev, 0x0860, 0x7000, is_main ? 1 : 0);
+	s9082c_write_bbreg(rtwdev, 0x0864, 0x38, is_main ? 1 : 0);
+}
+
+static int s9082c_mac_postinit(struct rtw_dev *rtwdev)
+{
+	u32 rcr =3D BIT_APM | BIT_AM | BIT_AB | BIT_CBSSID_DATA | BIT_CBSSID_BCN =
|
+		  BIT_AMF | BIT_HTC_LOC_CTRL | BIT_APP_PHYSTS | BIT_APP_ICV |
+		  BIT_APP_MIC;
+	u8 val8;
+
+	/* Restore S9082C bit-reversed buffer =
boundary & RX driver info size */
+	rtw_write8(rtwdev, REG_BCNQ_BDNY, =
0x1f);
+	rtw_write8(rtwdev, REG_MGQ_BDNY, 0x1f);
+	rtw_write8(rtwdev, =
REG_WMAC_LBK_BF_HD, 0x1f);
+	rtw_write8(rtwdev, REG_TRXFF_BNDY, 0x1f);
+	rtw_write8(rtwdev, REG_DWBCN0_CTRL + 1, 0xf8);
+	rtw_write8(rtwdev, =
REG_RX_DRVINFO_SZ, 0x20);
+
+	/* WMAC RCR, RX filter map & retry/TX-report =
controls (bit-reversed) */
+	rtw_write32(rtwdev, REG_RCR, =
s9082c_bitrev32(rcr));
+	rtw_write16(rtwdev, REG_RXFLTMAP1, 0x2000);
+	rtw_write16(rtwdev, REG_RXFLTMAP0, 0xffff);
+	rtw_write16(rtwdev, =
REG_RXFLTMAP2, 0xffff);
+
+	rtw_write8(rtwdev, REG_FWHW_TXQ_CTRL + 1, =
0xf0);
+	rtw_write16(rtwdev, REG_TX_RPT_TIME, 0xbc0f);
+	val8 =3D rtw_read8(rtwdev, 0x04d3);
+	rtw_write8(rtwdev, 0x04d3, (val8 & =
~0x01) | 0x80);
+
+	rtw_write16(rtwdev, REG_TXDMA_OFFSET_CHK,
+		    (rtw_read16(rtwdev, REG_TXDMA_OFFSET_CHK) & ~BIT_DROP_DATA_EN) |
+		    0x4000);
+	rtw_write8_set(rtwdev, REG_CR, 0x03);
+
+	return 0;
+}
+
+static void s9082c_phy_set_param(struct rtw_dev *rtwdev)
+{
+	u32 cap =3D u8_get_bits(rtwdev->efuse.crystal_cap, S9082C_XTAL_CAP_MSK);
+	size_t i;
+
+	rtw_write16_set(rtwdev, REG_SYS_FUNC_EN, 0x4c0);
+	rtw_write8(rtwdev, REG_RF_CTRL, 0xe0);
+	rtw_write8(rtwdev, =
REG_SYS_FUNC_EN, 0xc7);
+
+	for (i =3D 0; i < s9082c_phy_init_seq_len; i++)=
 {
+		const struct s9082c_phy_step *step =3D &s9082c_phy_init_seq[i];
+
+		if (step->op =3D=3D S9082C_OP_DIRECT) {
+			rtw_write32(rtwdev, =
step->reg, step->val);
+		} else if (step->op =3D=3D S9082C_OP_BB_ND) {
+			u32 orig =3D rtw_read32(rtwdev, step->reg);
+			u32 shift =3D =
__ffs(step->mask);
+			u32 data;
+
+			data =3D (orig & ~step->mask) |
+			       ((step->val << shift) & step->mask);
+			rtw_write32(rtwdev, =
step->reg, data);
+		} else {
+			s9082c_write_bbreg(rtwdev, step->reg, =
step->mask,
+					   step->val);
+		}
+		udelay(1);
+	}
+
+	for (i =3D 0; i < s9082c_agc_init_seq_len; i++) {
+		rtw_write32(rtwdev, s9082c_agc_init_seq[i].reg,
+			    =
s9082c_agc_init_seq[i].val);
+		udelay(1);
+	}
+
+	/* Set crystal cap =
before the XTAL PLL quirk (0x0024 mask overlaps 0x0026) */
+	cap =3D u32_encode_bits(cap, S9082C_XTAL_CAP_LO_MSK) |
+	      u32_encode_bits(cap, S9082C_XTAL_CAP_HI_MSK);
+	s9082c_write_bbreg(rtwdev, REG_AFE_XTAL_CTRL, S9082C_XTAL_CTRL_MSK, cap);
+	rtw_write16(rtwdev, REG_AFE_XTAL_CTRL + 2, VAL_S9082C_PLL_FIX);
+
+	for (i =3D 0; i < s9082c_rf_init_seq_len; i++) {
+		rtw_write32(rtwdev, =
rtwdev->chip->rf_sipi_addr[RF_PATH_A],
+			    s9082c_rf_init_seq[i].val);
+		if (s9082c_rf_init_seq[i].sleep_ms)
+			msleep(s9082c_rf_init_seq[i].=
sleep_ms);
+		else
+			usleep_range(10, 20);
+	}
+
+	=
s9082c_set_rf_path_switch(rtwdev, true);
+	rtw_phy_init(rtwdev);
+}
+
+static void s9082c_set_channel(struct rtw_dev *rtwdev, u8 channel,
+			       u8 bw, u8 primary_chan_idx)
+{
+	struct rtw_hal *hal =3D =
&rtwdev->hal;
+	u8 bw_opmode, offset40 =3D 0;
+	u32 val;
+
+	if (!channel)
+		channel =3D 1;
+
+	/* Mask LCK trigger bit 15 so channel switches do not=
 re-trigger VCO cal */
+	val =3D hal->ch_param[0];
+	if (!(val & =
S9082C_RFCFGCH_TX_MSK))
+		val |=3D 0x07400;
+	val &=3D ~BIT_LCK;
+	u32p_replace_bits(&val, channel, S9082C_RFCFGCH_CH_MSK);
+	hal->ch_param[0] =3D val;
+	s9082c_write_rf(rtwdev, RF_PATH_A, RF_CFGCH, =
RFREG_MASK, val);
+
+	bw_opmode =3D rtw_read8(rtwdev, 0x0603);
+	if (bw =3D=3D RTW_CHANNEL_WIDTH_20) {
+		rtw_write8(rtwdev, 0x0603, =
bw_opmode | 0x20);
+		s9082c_write_bbreg(rtwdev, REG_FPGA0_RFMOD, =
BIT_MASK_RFMOD, 0x00);
+		s9082c_write_bbreg(rtwdev, REG_FPGA1_RFMOD, =
BIT_MASK_RFMOD, 0x00);
+		u32p_replace_bits(&val, 0x3, =
S9082C_RFCFGCH_BW_MSK);
+	} else {
+		if (primary_chan_idx =3D=3D =
RTW_SC_20_LOWER)
+			offset40 =3D 1;
+		else if (primary_chan_idx =3D=3D =
RTW_SC_20_UPPER)
+			offset40 =3D 2;
+
+		rtw_write8(rtwdev, 0x0603, =
bw_opmode & ~0x20);
+		rtw_write8(rtwdev, 0x0442,
+			   (rtw_read8(rtwdev,=
 0x0442) & 0x09) |
+			   bitrev8(u8_encode_bits(offset40,
+						  S9082C_MAC_BW40_OFFSET_MSK)));
+		s9082c_write_bbreg(rtwdev, =
REG_FPGA0_RFMOD, BIT_MASK_RFMOD, 0x01);
+		s9082c_write_bbreg(rtwdev, =
REG_FPGA1_RFMOD, BIT_MASK_RFMOD, 0x01);
+		s9082c_write_bbreg(rtwdev, =
REG_CCK0_SYS, BIT_CCK_SIDE_BAND,
+				   u8_get_bits(offset40, BIT(1)));
+		s9082c_write_bbreg(rtwdev, REG_OFDM_FA_RSTD_11N,
+				   S9082C_OFDM_BW40_RES_MSK,
+				   u8_get_bits(offset40, =
S9082C_BB_BW40_OFFSET_MSK));
+		s9082c_write_bbreg(rtwdev, =
REG_BB_PWR_SAV5_11N,
+				   S9082C_BB_PWR_SAV5_BW40_MSK,
+				   offset40 =3D=3D 1 ? 2 : 1);
+		u32p_replace_bits(&val, 0x1, =
S9082C_RFCFGCH_BW_MSK);
+	}
+	hal->ch_param[0] =3D val;
+	s9082c_write_rf(rtwdev, RF_PATH_A, RF_CFGCH, RFREG_MASK, val);
+
+	/* Spur calibration for channels 13/14 or 40 MHz ch 11 */
+	if (channel =3D=3D 13 || channel =3D=3D 14 ||
+	    (bw =3D=3D =
RTW_CHANNEL_WIDTH_40 && channel =3D=3D 11)) {
+		s9082c_write_bbreg(rtwdev,=
 REG_OFDM0_RXDSP, BIT_EN_RXDSP, 1);
+		s9082c_write_bbreg(rtwdev, 0x0d3c, =
0x1c0, 2);
+	} else {
+		s9082c_write_bbreg(rtwdev, REG_OFDM0_RXDSP, =
BIT_EN_RXDSP, 0);
+	}
+}
+
+static void s9082c_lc_calibrate(struct rtw_dev =
*rtwdev)
+{
+	u32 rf_amode =3D 0, lc_cal;
+	u8 tmpreg;
+
+	tmpreg =3D rtw_read8(rtwdev, REG_CTX);
+	if (tmpreg & 0x0e)
+		rtw_write8(rtwdev, REG_CTX, tmpreg & ~0x0e);
+	else
+		rtw_write8(rtwdev, REG_TXPAUSE, 0xff);
+
+	if (tmpreg & 0x0e) {
+		rf_amode =3D s9082c_read_rf(rtwdev, RF_PATH_A, 0x00, RFREG_MASK);
+		s9082c_write_rf(rtwdev, RF_PATH_A, 0x00, RFREG_MASK,
+				(rf_amode & 0x8ffff) | 0x10000);
+	}
+
+	lc_cal =3D =
s9082c_read_rf(rtwdev, RF_PATH_A, RF_CFGCH, RFREG_MASK);
+	s9082c_write_rf(rtwdev, RF_PATH_A, RF_CFGCH, RFREG_MASK,
+			lc_cal | BIT_LCK);
+
+	msleep(100);
+
+	if (tmpreg & 0x0e) {
+		rtw_write8(rtwdev, REG_CTX, tmpreg);
+		s9082c_write_rf(rtwdev, =
RF_PATH_A, 0x00, RFREG_MASK, rf_amode);
+	} else {
+		rtw_write8(rtwdev, =
REG_TXPAUSE, 0x00);
+	}
+
+	s9082c_write_rf(rtwdev, RF_PATH_A, RF_CFGCH, =
RFREG_MASK, lc_cal);
+}
+
+static u8 s9082c_path_a_tx_iqk(struct rtw_dev =
*rtwdev)
+{
+	u32 eac, e94, e9c;
+
+	rtw_write32(rtwdev, =
REG_TXIQK_TONE_A_11N, 0x08003138);
+	rtw_write32(rtwdev, =
REG_RXIQK_TONE_A_11N, 0x0c003138);
+	rtw_write32(rtwdev, REG_TXIQK_PI_A_11N=
, 0x4128c054);
+	rtw_write32(rtwdev, REG_RXIQK_PI_A_11N, 0x14680000);
+	rtw_write32(rtwdev, REG_IQK_AGC_RSP_11N, 0x00629488);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0x9f000000);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0x1f000000);
+	mdelay(10);
+
+	eac =3D rtw_read32(rtwdev, REG_IQK_RES_RY);
+	e94 =3D rtw_read32(rtwdev, =
REG_IQK_RES_TX);
+	e9c =3D s9082c_read_bbreg(rtwdev, REG_IQK_RES_TY, =
MASKDWORD);
+
+	if (!(eac & BIT_IQK_TX_FAIL) &&
+	    u32_get_bits(e94, =
BIT_MASK_RES_TX) !=3D IQK_TX_X_ERR &&
+	    u32_get_bits(e9c, =
BIT_MASK_RES_TY) !=3D IQK_TX_Y_ERR)
+		return IQK_TX_OK;
+
+	return 0;
+}
+
+static u8 s9082c_path_a_rx_iqk(struct rtw_dev *rtwdev)
+{
+	u32 eac, e94, e9c, ea4, u4tmp;
+
+	s9082c_write_bbreg(rtwdev, =
REG_FPGA0_IQK_11N, S9082C_IQK_A_PI_MOD_MSK, 0);
+	rtw_write32(rtwdev, =
0x0840, 0x701f0005);
+	rtw_write32(rtwdev, 0x0840, 0xc0c00000);
+	rtw_write32(rtwdev, 0x0840, 0xc00800f0);
+	rtw_write32(rtwdev, 0x0840, =
0xc0f488de);
+	s9082c_write_bbreg(rtwdev, REG_FPGA0_IQK_11N, =
S9082C_IQK_A_PI_MOD_MSK,
+			   EN_IQK);
+	rtw_write32(rtwdev, =
REG_TXIQK_11N, 0x80003e00);
+	rtw_write32(rtwdev, REG_RXIQK_11N, =
0x81001200);
+	rtw_write32(rtwdev, REG_TXIQK_TONE_A_11N, 0x08003138);
+	rtw_write32(rtwdev, REG_RXIQK_TONE_A_11N, 0x0c003138);
+	rtw_write32(rtwdev, REG_TXIQK_PI_A_11N, 0x41681020);
+	rtw_write32(rtwdev, REG_RXIQK_PI_A_11N, 0x14680000);
+	rtw_write32(rtwdev, REG_IQK_AGC_RSP_11N, 0x00629588);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0x9f000000);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0x1f000000);
+	mdelay(10);
+
+	eac =3D rtw_read32(rtwdev, REG_IQK_RES_RY);
+	e94 =3D rtw_read32(rtwdev, =
REG_IQK_RES_TX);
+	e9c =3D s9082c_read_bbreg(rtwdev, REG_IQK_RES_TY, =
MASKDWORD);
+
+	if ((eac & BIT_IQK_TX_FAIL) ||
+	    u32_get_bits(e94, =
BIT_MASK_RES_TX) =3D=3D IQK_TX_X_ERR ||
+	    u32_get_bits(e9c, =
BIT_MASK_RES_TY) =3D=3D IQK_TX_Y_ERR)
+		return 0;
+
+	u4tmp =3D BIT_SET_TXIQK_11N(u32_get_bits(e94, BIT_MASK_RES_TX),
+				  u32_get_bits(e9c, BIT_MASK_RES_TY));
+	s9082c_write_bbreg(rtwdev, =
REG_TXIQK_11N, MASKDWORD, u4tmp);
+	rtw_write32(rtwdev, REG_FPGA0_IQK_11N, =
RST_IQK);
+	rtw_write32(rtwdev, 0x0840, 0x701f0005);
+	rtw_write32(rtwdev, 0x0840, 0xc0c00000);
+	rtw_write32(rtwdev, 0x0840, =
0xc00800f0);
+	rtw_write32(rtwdev, 0x0840, 0xc0f4fe5f);
+	s9082c_write_bbreg(rtwdev, REG_FPGA0_IQK_11N, S9082C_IQK_A_PI_MOD_MSK,
+			   EN_IQK);
+	rtw_write32(rtwdev, REG_RXIQK_11N, 0x80001200);
+	rtw_write32(rtwdev, REG_TXIQK_TONE_A_11N, 0x0c003138);
+	rtw_write32(rtwdev, REG_RXIQK_TONE_A_11N, 0x08003138);
+	rtw_write32(rtwdev, REG_TXIQK_PI_A_11N, 0x416830a0);
+	rtw_write32(rtwdev, REG_RXIQK_PI_A_11N, 0x146830a0);
+	rtw_write32(rtwdev, REG_IQK_AGC_RSP_11N, 0x00629588);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0x9f000000);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0x1f000000);
+	mdelay(10);
+
+	eac =3D rtw_read32(rtwdev, REG_IQK_RES_RY);
+	ea4 =3D rtw_read32(rtwdev, =
REG_IQK_RES_RX);
+
+	if (!(eac & BIT_IQK_RX_FAIL) &&
+	    u32_get_bits(ea4, BIT_MASK_RES_RX) !=3D IQK_RX_X_ERR &&
+	    u32_get_bits(eac, BIT_MASK_RES_RY) !=3D IQK_RX_Y_ERR)
+		return IQK_TX_OK | IQK_RX_OK;
+
+	return IQK_TX_OK;
+}
+
+static void s9082c_iqk_single(struct rtw_dev *rtwdev, s32 result[][8], u8 =
t,
+			      u32 *adda_backup, u32 *iqk_bb_backup,
+			      u8 *raw_522, =
u8 *raw_550, u8 *raw_551,
+			      u32 *raw_040, u8 *pi_mode)
+{
+	const u32 *adda_regs =3D rtw8723x_common.iqk_adda_regs;
+	const u32 *iqk_bb_regs =3D rtw8723x_common.iqk_bb_regs;
+	u8 i, patha_ok;
+
+	if (t =3D=3D 0) {
+		for (i =3D 0; i < RTW8723X_IQK_ADDA_REG_NUM; i++)
+			adda_backup[i] =3D rtw_read32(rtwdev, adda_regs[i]);
+		*raw_522 =3D rtw_read8(rtwdev, 0x0522);
+		*raw_550 =3D rtw_read8(rtwdev=
, 0x0550);
+		*raw_551 =3D rtw_read8(rtwdev, 0x0551);
+		*raw_040 =3D rtw_read32(rtwdev, 0x0040);
+		for (i =3D 0; i < =
RTW8723X_IQK_BB_REG_NUM; i++)
+			iqk_bb_backup[i] =3D rtw_read32(rtwdev, =
iqk_bb_regs[i]);
+	}
+
+	rtw_write32(rtwdev, 0x085c, 0xd0d8a405);
+	for (i =3D 1; i < RTW8723X_IQK_ADDA_REG_NUM; i++)
+		rtw_write32(rtwdev, adda_regs[i], 0xd0dba405);
+
+	if (t =3D=3D 0)
+		*pi_mode =3D s9082c_read_bbreg(rtwdev, 0x0820, S9082C_HSSI1_PI_EN);
+
+	if (!(*pi_mode)) {
+		rtw_write32(rtwdev, 0x0820, 0x80008000);
+		rtw_write32(rtwdev, 0x0828, 0x80008000);
+	}
+
+	rtw_write8(rtwdev, =
0x0522, 0xfc);
+	rtw_write8(rtwdev, 0x0550, (*raw_550) & ~0x10);
+	rtw_write8(rtwdev, 0x0551, (*raw_551) & ~0x10);
+	rtw_write8(rtwdev, =
0x0040, ((u8)(*raw_040)) & ~0x04);
+
+	s9082c_write_bbreg(rtwdev, =
REG_CCK_ANT_SEL_11N, S9082C_IQK_RX_PATH_MSK, 0xf);
+	rtw_write32(rtwdev, =
REG_BB_RX_PATH_11N, 0xc0056a00);
+	rtw_write32(rtwdev, REG_TRMUX_11N, =
0x00100027);
+	rtw_write32(rtwdev, REG_BB_PWR_SAV1_11N, 0x44040200);
+	s9082c_write_bbreg(rtwdev, 0x0870, BIT(10), 1);
+	=
s9082c_write_bbreg(rtwdev, 0x0870, BIT(26), 1);
+	s9082c_write_bbreg(rtwdev=
, 0x0860, BIT(10), 0);
+	s9082c_write_bbreg(rtwdev, 0x0864, BIT(10), 0);
+	rtw_write32(rtwdev, 0x0b68, 0xf0060000);
+	s9082c_write_bbreg(rtwdev, =
REG_FPGA0_IQK_11N, S9082C_IQK_A_PI_MOD_MSK,
+			   EN_IQK);
+	rtw_write32(rtwdev, REG_TXIQK_11N, 0x80003e00);
+	rtw_write32(rtwdev, =
REG_RXIQK_11N, 0x81001200);
+
+	for (i =3D 0; i < PATH_IQK_RETRY; i++) {
+		patha_ok =3D s9082c_path_a_tx_iqk(rtwdev);
+		if (patha_ok =3D=3D =
IQK_TX_OK) {
+			result[t][0] =3D u32_get_bits(rtw_read32(rtwdev, =
REG_IQK_RES_TX),
+						    BIT_MASK_RES_TX);
+			result[t][1] =3D =
s9082c_read_bbreg(rtwdev, REG_IQK_RES_TY,
+							 BIT_MASK_RES_TY);
+			break;
+		}
+	}
+
+	for (i =3D 0; i < PATH_IQK_RETRY; i++) {
+		patha_ok =3D s9082c_path_a_rx_iqk(rtwdev);
+		if (patha_ok =3D=3D =
(IQK_TX_OK | IQK_RX_OK)) {
+			result[t][2] =3D u32_get_bits(rtw_read32(rtw=
dev, REG_IQK_RES_RX),
+						    BIT_MASK_RES_RX);
+			result[t][3] =3D =
u32_get_bits(rtw_read32(rtwdev, REG_IQK_RES_RY),
+						    =
BIT_MASK_RES_RY);
+			break;
+		}
+	}
+
+	s9082c_write_bbreg(rtwdev, =
REG_FPGA0_IQK_11N, S9082C_IQK_A_PI_MOD_MSK, 0);
+	s9082c_write_rf(rtwdev, =
RF_PATH_A, 0xef, RFREG_MASK, 0x000a0);
+
+	if (t !=3D 0) {
+		if (!(*pi_mode)) {
+			rtw_write32(rtwdev, 0x0820, 0x80000000);
+			rtw_write32(rtwdev, 0x0828, 0x80000000);
+		}
+		for (i =3D 0; i < =
RTW8723X_IQK_ADDA_REG_NUM; i++)
+			rtw_write32(rtwdev, adda_regs[i], =
adda_backup[i]);
+		rtw_write8(rtwdev, 0x0522, *raw_522);
+		rtw_write8(rtwdev, 0x0550, *raw_550);
+		rtw_write8(rtwdev, 0x0551, =
*raw_551);
+		rtw_write32(rtwdev, 0x0040, *raw_040);
+		for (i =3D 0; i < RTW8723X_IQK_BB_REG_NUM; i++)
+			rtw_write32(rtwdev, =
iqk_bb_regs[i], iqk_bb_backup[i]);
+		rtw_write32(rtwdev, 0x0840, =
0x00c074cb);
+		rtw_write32(rtwdev, REG_TXIQK_TONE_A_11N, 0x80003100);
+		rtw_write32(rtwdev, REG_RXIQK_TONE_A_11N, 0x80003100);
+	}
+}
+
+static bool s9082c_iqk_similarity(s32 result[][8], u8 c1, u8 c2)
+{
+	u32 i, j, diff, sim_bitmap =3D 0;
+	u8 final_candidate =3D 0xff;
+
+	for (i =3D 0; i < 4; i++) {
+		diff =3D abs(result[c1][i] - =
result[c2][i]);
+		if (diff > MAX_TOLERANCE) {
+			if (i =3D=3D 2 && !=
sim_bitmap) {
+				if (result[c1][i] + result[c1][i + 1] =3D=3D 0)
+					final_candidate =3D c2;
+				else if (result[c2][i] + result[c2][i + =
1] =3D=3D 0)
+					final_candidate =3D c1;
+				else
+					sim_bitmap |=3D BIT(i);
+			} else {
+				sim_bitmap |=3D BIT(i);
+			}
+		}
+	}
+
+	if (sim_bitmap =3D=3D 0) {
+		if (final_candidate !=3D =
0xff) {
+			for (j =3D 0; j < 2; j++)
+				result[3][j] =3D =
result[final_candidate][j];
+			return false;
+		}
+		return true;
+	}
+
+	if (!(sim_bitmap & 0x0f)) {
+		for (i =3D 0; i < 4; i++)
+			result[3][i] =3D result[c1][i];
+		return false;
+	}
+
+	return false;
+}
+
+static void s9082c_iq_calibrate(struct rtw_dev *rtwdev)
+{
+	u32 adda_backup[RTW8723X_IQK_ADDA_REG_NUM];
+	u32 =
iqk_bb_backup[RTW8723X_IQK_BB_REG_NUM];
+	u8 raw_522 =3D 0, raw_550 =3D 0, =
raw_551 =3D 0, pi_mode =3D 0;
+	u8 t, idx, final_candidate =3D 0xff;
+	s32 result[4][8] =3D {};
+	s32 reg_tmp =3D 0;
+	u32 raw_040 =3D 0;
+
+	for (t =3D 0; t < 3; t++) {
+		s9082c_iqk_single(rtwdev, result, t, =
adda_backup,
+				  iqk_bb_backup, &raw_522, &raw_550,
+				  &raw_551, &raw_040, &pi_mode);
+		if (t =3D=3D 1) {
+			if (s9082c_iqk_similarity(result, 0, 1)) {
+				final_candidate =3D 0;
+				break;
+			}
+		} else if (t =3D=3D 2) {
+			if =
(s9082c_iqk_similarity(result, 0, 2)) {
+				final_candidate =3D 0;
+				break;
+			}
+			if (s9082c_iqk_similarity(result, 1, 2)) {
+				final_candidate =3D 1;
+				break;
+			}
+			for (idx =3D 0; idx < 4; =
idx++)
+				reg_tmp +=3D result[3][idx];
+			final_candidate =3D reg_tmp ? =
3 : 0xff;
+		}
+	}
+
+	if (final_candidate !=3D 0xff && =
result[final_candidate][0] !=3D 0) {
+		s32 oldval_0 =3D =
u32_get_bits(rtw_read32(rtwdev, REG_OFDM_0_XA_TX_IQ_IMBALANCE),
+					    BIT_MASK_TXIQ_ELM_D);
+		s32 x =3D iqkxy_to_s32(result[final_cand=
idate][0]);
+		s32 y =3D iqkxy_to_s32(result[final_candidate][1]);
+		s32 tx0_a_ext, tx0_c_ext, tx0_a, tx0_c;
+		u32 c4c;
+
+		tx0_a =3D iqk_mult(x, oldval_0, &tx0_a_ext);
+		tx0_c =3D iqk_mult(y, =
oldval_0, &tx0_c_ext);
+
+		s9082c_write_bbreg(rtwdev, =
REG_OFDM_0_XA_TX_IQ_IMBALANCE,
+				   BIT_MASK_TXIQ_ELM_A,
+				   tx0_a & BIT_MASK_TXIQ_ELM_A);
+
+		c4c =3D rtw_read32(rtwdev, =
REG_OFDM_0_ECCA_THRESHOLD);
+		u32p_replace_bits(&c4c, tx0_a_ext, =
S9082C_IQK_TX0_EXT_A_BIT);
+		u32p_replace_bits(&c4c, tx0_c_ext, =
S9082C_IQK_TX0_EXT_C_BIT);
+
+		s9082c_write_bbreg(rtwdev, =
REG_TXIQK_MATRIXA_LSB2_11N,
+				   GENMASK(31, 28), =
BIT_SET_TXIQ_ELM_C1(tx0_c));
+		s9082c_write_bbreg(rtwdev, =
REG_OFDM_0_XA_TX_IQ_IMBALANCE,
+				   BIT_MASK_TXIQ_ELM_C,
+				   BIT_SET_TXIQ_ELM_C2(tx0_c));
+
+		rtw_write32(rtwdev, =
REG_OFDM_0_ECCA_THRESHOLD, c4c);
+
+		if (result[final_candidate][2] !=3D =
0) {
+			u32 rx_x =3D result[final_candidate][2];
+			u32 rx_y =3D =
result[final_candidate][3];
+
+			s9082c_write_bbreg(rtwdev, REG_A_RXIQI,
+					   BIT_MASK_RXIQ_S1_X, rx_x);
+			s9082c_write_bbreg(rtwdev, =
REG_A_RXIQI,
+					   BIT_MASK_RXIQ_S1_Y1,
+					   =
BIT_SET_RXIQ_S1_Y1(rx_y));
+			s9082c_write_bbreg(rtwdev, =
REG_RXIQK_MATRIX_LSB_11N,
+					   BIT_MASK_RXIQ_S1_Y2,
+					   BIT_SET_RXIQ_S1_Y2(rx_y));
+		}
+	}
+}
+
+static void =
s9082c_phy_calibration(struct rtw_dev *rtwdev)
+{
+	=
s9082c_iq_calibrate(rtwdev);
+	s9082c_lc_calibrate(rtwdev);
+	s9082c_set_rf_path_switch(rtwdev, true);
+}
+
+static void =
s9082c_set_tx_power_index(struct rtw_dev *rtwdev)
+{
+	static const struct rtw_hw_reg s9082c_txagc[] =3D {
+		[DESC_RATE1M]	=3D { .addr =3D 0x0e08, .mask =3D 0x0000ff00 },
+		[DESC_RATE2M]	=3D { .addr =3D 0x086c, .mask =3D 0x0000ff00 },
+		[DESC_RATE5_5M]	=3D { .addr =3D 0x086c, .mask =3D 0x00ff0000 },
+		[DESC_RATE11M]	=3D { .addr =3D 0x086c, .mask =3D 0xff000000 },
+		[DESC_RATE6M]	=3D { .addr =3D 0x0e00, .mask =3D 0x000000ff },
+		[DESC_RATE9M]	=3D { .addr =3D 0x0e00, .mask =3D 0x0000ff00 },
+		[DESC_RATE12M]	=3D { .addr =3D 0x0e00, .mask =3D 0x00ff0000 },
+		[DESC_RATE18M]	=3D { .addr =3D 0x0e00, .mask =3D 0xff000000 },
+		[DESC_RATE24M]	=3D { .addr =3D 0x0e04, .mask =3D 0x000000ff },
+		[DESC_RATE36M]	=3D { .addr =3D 0x0e04, .mask =3D 0x0000ff00 },
+		[DESC_RATE48M]	=3D { .addr =3D 0x0e04, .mask =3D 0x00ff0000 },
+		[DESC_RATE54M]	=3D { .addr =3D 0x0e04, .mask =3D 0xff000000 },
+		[DESC_RATEMCS0]	=3D { .addr =3D 0x0e10, .mask =3D 0x000000ff },
+		[DESC_RATEMCS1]	=3D { .addr =3D 0x0e10, .mask =3D 0x0000ff00 },
+		[DESC_RATEMCS2]	=3D { .addr =3D 0x0e10, .mask =3D 0x00ff0000 },
+		[DESC_RATEMCS3]	=3D { .addr =3D 0x0e10, .mask =3D 0xff000000 },
+		[DESC_RATEMCS4]	=3D { .addr =3D 0x0e14, .mask =3D 0x000000ff },
+		[DESC_RATEMCS5]	=3D { .addr =3D 0x0e14, .mask =3D 0x0000ff00 },
+		[DESC_RATEMCS6]	=3D { .addr =3D 0x0e14, .mask =3D 0x00ff0000 },
+		[DESC_RATEMCS7]	=3D { .addr =3D 0x0e14, .mask =3D 0xff000000 },
+	};
+	struct rtw_hal *hal =3D &rtwdev->hal;
+	u8 rate;
+
+	for (rate =3D DESC_RATE1M; rate <=3D DESC_RATEMCS7; rate++) {
+		if (!s9082c_txagc[rate].addr)
+			continue;
+		s9082c_write_bbreg(rtwdev=
, s9082c_txagc[rate].addr,
+				   s9082c_txagc[rate].mask,
+				   hal->tx_pwr_tbl[RF_PATH_A][rate]);
+	}
+}
+
+static void s9082c_false_alarm_statistics(struct rtw_dev *rtwdev)
+{
+	/* S9082C uses bit-reversed BB FA counters; avoid raw 8723x reads */
+}
+
+static u32 s9082c_sdio_to_bus_offset(struct rtw_dev *rtwdev, u32 addr)
+{
+	switch (addr & RTW_SDIO_BUS_MSK) {
+	case WLAN_IOREG_OFFSET:
+		addr &=3D WLAN_IOREG_REG_MSK;
+		if (addr < S9082C_SDIO_MAC_OFFSET)
+			addr +=3D S9082C_SDIO_MAC_OFFSET;
+		addr |=3D FIELD_PREP(REG_SDIO_CMD_=
ADDR_MSK,
+				   REG_SDIO_CMD_ADDR_MAC_REG);
+		break;
+	case SDIO_LOCAL_OFFSET:
+		addr &=3D SDIO_LOCAL_REG_MSK;
+		addr |=3D S9082C_SDIO_LOCAL_BASE;
+		break;
+	default:
+		rtw_warn(rtwdev, "Cannot convert addr 0x%08x to bus offset",
+			 addr);
+	}
+
+	return addr;
+}
+
+static u32 s9082c_sdio_fixup_val(u32 val)
+{
+	u32 w =3D ((val & 0x55555555) << 1) | ((val & 0xaaaaaaaa) >> 1);
+
+	return ((w & 0x33333333) << 2) | ((w & 0xcccccccc) >> 2);
+}
+
+static void s9082c_sdio_enable_rx_agg(struct rtw_dev *rtwdev)
+{
+	rtw_write16(rtwdev, REG_RXDMA_AGG_PG_TH, 0x6024);
+	rtw_write8_set(rtwdev, REG_TXDMA_PQ_MAP, 0x20);
+	rtw_write8_set(rtwdev, =
REG_RXDMA_MODE, BIT_DMA_MODE);
+}
+
+static const struct rtw_chip_ops =
rtw8189e_ops =3D {
+	.power_on		=3D rtw_power_on,
+	.power_off		=3D =
rtw_power_off,
+	.mac_init		=3D rtw8723x_mac_init,
+	.mac_postinit		=3D =
rtw8723x_mac_postinit,
+	.read_efuse		=3D rtw8723x_read_efuse,
+	.phy_set_param		=3D rtw8189e_phy_set_param,
+	.set_channel		=3D =
rtw8189e_set_channel,
+	.query_phy_status	=3D rtw8189e_query_phy_status,
+	.read_rf		=3D rtw_phy_read_rf_sipi,
+	.write_rf		=3D =
rtw_phy_write_rf_reg_sipi,
+	.set_tx_power_index	=3D =
rtw8723x_set_tx_power_index,
+	.cfg_ldo25		=3D rtw8723x_cfg_ldo25,
+	.efuse_grant		=3D rtw8723x_efuse_grant,
+	.false_alarm_statistics	=3D =
rtw8723x_false_alarm_statistics,
+	.phy_calibration	=3D =
rtw8189e_phy_calibration,
+	.fill_txdesc_checksum	=3D =
rtw8723x_fill_txdesc_checksum,
+	.fill_txdesc		=3D rtw8189e_fill_txdesc,
+	.query_rx_desc		=3D rtw8189e_query_rx_desc,
+};
+
+static const struct rtw_chip_ops s9082c_ops =3D {
+	.power_on		=3D =
rtw_power_on,
+	.power_off		=3D rtw_power_off,
+	.mac_init		=3D =
s9082c_mac_init,
+	.mac_postinit		=3D s9082c_mac_postinit,
+	.read_efuse		=3D rtw8723x_read_efuse,
+	.phy_set_param		=3D =
s9082c_phy_set_param,
+	.set_channel		=3D s9082c_set_channel,
+	.query_phy_status	=3D rtw8189e_query_phy_status,
+	.read_rf		=3D =
s9082c_read_rf,
+	.write_rf		=3D s9082c_write_rf,
+	.set_tx_power_index	=3D=
 s9082c_set_tx_power_index,
+	.cfg_ldo25		=3D rtw8723x_cfg_ldo25,
+	.efuse_grant		=3D rtw8723x_efuse_grant,
+	.false_alarm_statistics	=3D =
s9082c_false_alarm_statistics,
+	.phy_calibration	=3D =
s9082c_phy_calibration,
+	.fill_txdesc_checksum	=3D =
rtw8723x_fill_txdesc_checksum,
+	.fill_txdesc		=3D rtw8189e_fill_txdesc,
+	.query_rx_desc		=3D rtw8189e_query_rx_desc,
+	.sdio_to_bus_offset	=3D =
s9082c_sdio_to_bus_offset,
+	.sdio_fixup_val		=3D s9082c_sdio_fixup_val,
+	.sdio_enable_rx_agg	=3D s9082c_sdio_enable_rx_agg,
+};
+
+#define RTW8189E_HW_SPEC_BASE						\
+	.id =3D RTW_CHIP_TYPE_8189E,					\
+	.wlan_cpu =3D RTW_WCPU_8051,					\
+	.tx_pkt_desc_sz =3D 32,						\
+	.tx_buf_desc_sz =3D 16,						\
+	.rx_pkt_desc_sz =3D 24,						\
+	.rx_buf_desc_sz =3D 8,						\
+	.phy_efuse_size =3D 512,						\
+	.log_efuse_size =3D 512,						\
+	.ptct_efuse_size =3D 0,						\
+	.txff_size =3D 22528,						\
+	.rxff_size =3D 10240,						\
+	.rsvd_drv_pg_num =3D 9,						\
+	.band =3D RTW_BAND_2G,						\
+	.page_size =3D TX_PAGE_SIZE,					\
+	.csi_buf_pg_num =3D 0,						\
+	.dig_min =3D 0x20,						\
+	.txgi_factor =3D 1,						\
+	.is_pwr_by_rate_dec =3D true,					\
+	.rx_ldpc =3D false,						\
+	.tx_stbc =3D false,						\
+	.max_power_index =3D 0x3f,					\
+	.ampdu_density =3D IEEE80211_HT_MPDU_DENSITY_16,			\
+	.hw_feature_report =3D false,					\
+	.c2h_ra_report_size =3D 7,					\
+	.old_datarate_fb_limit =3D true,					\
+	.path_div_supported =3D false,		=
			\
+	.ht_supported =3D true,						\
+	.vht_supported =3D false,						\
+	.lps_deep_mode_supported =3D 0,					\
+	.sys_func_en =3D 0xFD,						\
+	.rqpn_table =3D rqpn_table_8189e,					\
+	.prioq_addrs =3D =
&rtw8723x_common.prioq_addrs,			\
+	.page_table =3D page_table_8189e,					\
+	.intf_table =3D NULL,						\
+	.dig =3D rtw8723x_common.dig,					\
+	.dig_cck =3D rtw8723x_common.dig_cck,				\
+	.rf_sipi_addr =3D {0x840, =
0x844},					\
+	.rf_sipi_read_addr =3D rtw8723x_common.rf_sipi_addr,		\
+	.fix_rf_phy_num =3D 2,						\
+	.mac_tbl =3D &rtw8189e_mac_tbl,					\
+	.agc_tbl =3D &rtw8189e_agc_tbl,					\
+	.bb_tbl =3D &rtw8189e_bb_tbl,				=
	\
+	.rf_tbl =3D {&rtw8189e_rf_a_tbl},					\
+	.rfe_defs =3D =
rtw8189e_rfe_defs,					\
+	.rfe_defs_size =3D ARRAY_SIZE(rtw8189e_rfe_defs)=
,			\
+	.iqk_threshold =3D 8,						\
+	.max_scan_ie_len =3D =
IEEE80211_MAX_DATA_LEN
+
+const struct rtw_chip_info rtw8189e_hw_spec =3D {
+	RTW8189E_HW_SPEC_BASE,
+	.ops =3D &rtw8189e_ops,
+	.fw_name =3D =
"rtw88/rtw8189e_fw.bin",
+	.pwr_on_seq =3D card_enable_flow_8189e,
+	.pwr_off_seq =3D card_disable_flow_8189e,
+	.efuse_inverted =3D false,
+	.fw_no_hdr =3D false,
+};
+EXPORT_SYMBOL(rtw8189e_hw_spec);
+
+const struct rtw_chip_info s9082c_hw_spec =3D {
+	RTW8189E_HW_SPEC_BASE,
+	.ops =3D &s9082c_ops,
+	.fw_name =3D "rtw88/s9082c_fw.bin",
+	.pwr_on_seq =3D s9082c_card_enable_flow,
+	.pwr_off_seq =3D =
s9082c_card_disable_flow,
+	.efuse_inverted =3D true,
+	.fw_no_hdr =3D true,
+};
+EXPORT_SYMBOL(s9082c_hw_spec);
+
+MODULE_AUTHOR("Alex Novak <neur-alx@agentmail.to>");
+MODULE_DESCRIPTION("Realtek 8189E / SmartChip S9082C chip core");
+MODULE_LICENSE("Dual BSD/GPL");
+MODULE_FIRMWARE("rtw88/rtw8189e_fw.bin");
+MODULE_FIRMWARE("rtw88/s9082c_fw.bin");
diff --git =
a/drivers/net/wireless/realtek/rtw88/rtw8189e.h b/drivers/net/wireless/real=
tek/rtw88/rtw8189e.h
new file mode 100644
index 0000000..52a9ffa
--- /dev/null
+++ b/drivers/net/wireless/realtek/rtw88/rtw8189e.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause */
+/* Copyright(c) 2026 Alex Novak <neur-alx@agentmail.to>
+ */
+
+#ifndef __RTW8189E_H__
+#define __RTW8189E_H__
+
+#include "main.h"
+#include "rtw8723x.h"
+
+extern const struct rtw_chip_info =
rtw8189e_hw_spec;
+extern const struct rtw_chip_info s9082c_hw_spec;
+
+#define VAL_S9082C_PLL_FIX		0xac82
+
+#define SDIO_VENDOR_ID_SMARTCHIP	=
0x02e7
+#define SDIO_DEVICE_ID_S9082C		0x9082
+#define =
SDIO_DEVICE_ID_REALTEK_8189ES	0x8179
+
+#endif /* __RTW8189E_H__ */
--=20
2.56.1

