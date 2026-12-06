Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556958;
	b=xiBncRcBnzoZTHDvwMfOi7ior4mN4I/W+SaA/ND0UJ6fAgHNDZXkjFDVPG43dj9A0xfG
	 noMNCZraPjJqVqFULBV3RK4ocWt2zxYvlw6F7CT9Wa/R2qq1xyj8qQk8S2Qz/G74QR3M5
	 a/4LPhf9Um+EjmTmE6+n13t0Chl4tVchg2vzlvuxMKinL2Q1eqOIoOgpjVOCCJ/CPesj1
	 YPpJqhgDE9P8eM5Mk/5YBOwuQPpxECCPhx6emDDgBb/9Iokb0Rkpfjh4WlJdsPAt+t1d6
	 ugfk70NFm/FPWtuyD6dh+Dwn45sh3STbenxChG5pbR+H9D4n8tRr4kabgHxbhFajJRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556958;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=t2/UuFDMO9DBWz2BMPB9h7PRSSLSLgvW6hUlBGs/wVA=;
	b=M4lYoXDQfCqFC+2eDMLEW1jqX7/6lXUt9uEjcUgNb4u/iz2MQq6VChvLV6rTFDeZDe3l
	 sy/URabRMJtx5Y3joDRmHyZa/Z7xKBQO1+FGtLJXldYfhzqNFULtj2LWKxesEyfLIfW37
	 2bJdXiHTdkPLjmQ248C6rSRZSuq/LFs7+v3fXCwYkp03btm20ujfXYtaUZvpKuAU2ptcT
	 rz3N8kN0EJedsv6GXbRaUfe7OVKQpiUnI1RsXtTH8aOXf0Kkd3s+k274ffHyPIc7Eh82J
	 hi8qLEEZrB50Q2waKVoKOLMnjc/ohWPdWEqf2um9GkBIwiUdVu5I0ozWYxDe3S7StVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=FJmIpc6i;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=b93T9sLi;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF73606A68D
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 11:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF73606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=FJmIpc6i;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=b93T9sLi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796556953;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=nbJeY9SzZXo0BQJWrq9fmvQSDtXzjosTGlMWWr2ITtc=;
	b=FJmIpc6ixHuinJAlzH2KvoDy39GQqd3118Zl/X0WdEzrLZMTIuU7MM9sRGLl2u4r
	B3p63zYVLFVnlsHc9J2BPin3BCZA9RRg03h0wgacSPANDGJPbnd2LEtzeNOqhxyLD1D
	T7btu1VgM0fGMMDY8y0rUyRFyc2rDuJ+80KAskHgxWA3lNK5EoroQOShXGpzhPqFzzx
	7r7AW1XSwZX+o54lSBaNzHTo2lNj6Q8wcSfp385wdqjpA4ksfH4+60xZD6OurGFiul2
	oRb5zzsxKoxtMbbStOAKafQU3x1ms8ne5bIndHRHMr9z8c9B945nCx6TD0+4YsFEE9q
	JasV+pE8hQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796556953;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=nbJeY9SzZXo0BQJWrq9fmvQSDtXzjosTGlMWWr2ITtc=;
	b=b93T9sLiuOhHumiAm5aZk1Kr9WDNympE4+FGSBCdmE/TokC+kQyCdXZM6vk+CYYW
	jZwtFDnewHdh7ZbV7GL4n9iNH0Wizzw6ZeYos4l6UttTUocFnsDU5RQ7Fv2edS7482i
	3zObsWJYxhWgIJPw5Qal1s6kU3JhLIEenDRYmzqQ=
Message-ID: <010001a24b2395a8-e2d56840-e447-4d6a-858f-a0c6a7d7cb4d-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
References:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v1 2/8] wifi: rtw88: add bit-reversed MAC register
 access helpers
Content-Transfer-Encoding: quoted-printable
Date: Sun, 6 Dec 2026 11:35:53 +0000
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

Select BITREV for RTW88_CORE, add mac_reg_bitrev to struct rtw_chip_info,
and introduce rtw_mac_{read,write}* helpers in hci.h using bitrev8() and
bitrev8x4() to bit-reverse each byte on chips whose MAC registers use
reversed bit order.

Convert shared runtime MAC register paths (RCR, TCR, =
CAM/SECCFG, EDCA,
RRSR, BSSID upper bytes, AID, beacon/control, TXOP, and =
TXPAUSE) to the
helpers, leaving the powered-off REG_CR check raw (0xea is =
unreversed
before power-on) and writing the lower 4 bytes of MACID and =
BSSID via
rtw_write32() on mac_reg_bitrev chips so 32-bit hardware =
registers are
not partially updated by byte writes.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/Kconfig    |  1 +
 drivers/net/wireless/realtek/rtw88/fw.c       | 33 ++++---
 drivers/net/wireless/realtek/rtw88/hci.h      | 98 +++++++++++++++++++
 drivers/net/wireless/realtek/rtw88/mac.c      |  4 +-
 drivers/net/wireless/realtek/rtw88/mac80211.c | 31 +++---
 drivers/net/wireless/realtek/rtw88/main.c     | 41 +++++---
 drivers/net/wireless/realtek/rtw88/main.h     |  1 +
 drivers/net/wireless/realtek/rtw88/phy.c      |  3 +-
 drivers/net/wireless/realtek/rtw88/ps.c       |  5 +-
 drivers/net/wireless/realtek/rtw88/sec.c      | 16 +--
 10 files changed, 178 insertions(+), 55 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/Kconfig =
b/drivers/net/wireless/realtek/rtw88/Kconfig
index e1f40d67..0d8d3631 =
100644
--- a/drivers/net/wireless/realtek/rtw88/Kconfig
+++ b/drivers/net/wireless/realtek/rtw88/Kconfig
@@ -12,6 +12,7 @@ if RTW88
=20
 config RTW88_CORE
 	tristate
+	select BITREV
 	select =
WANT_DEV_COREDUMP
=20
 config RTW88_PCI
diff --git a/drivers/net/wireless/r=
ealtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index 09b58365..046baf30 100644
--- a/drivers/net/wireless/realtek/rtw88/fw=
.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -1481,29 +1481,29 @@ =
int rtw_fw_write_data_rsvd_page(struct rtw_dev *rtwdev, u16 pg_addr,
 	if (!size)
 		return -EINVAL;
=20
-	bckp[2] =3D rtw_read8(rtwdev, =
REG_BCN_CTRL);
+	bckp[2] =3D rtw_mac_read8(rtwdev, REG_BCN_CTRL);
=20
 	if (rtw_chip_wcpu_8051(rtwdev)) {
-		rtw_write32_set(rtwdev, =
REG_DWBCN0_CTRL, BIT_BCN_VALID);
+		rtw_mac_write32_set(rtwdev, =
REG_DWBCN0_CTRL, BIT_BCN_VALID);
 	} else {
 		pg_addr &=3D =
BIT_MASK_BCN_HEAD_1_V1;
 		pg_addr |=3D BIT_BCN_VALID_V1;
 		rtw_write16(rtwdev, REG_FIFOPAGE_CTRL_2, pg_addr);
 	}
=20
-	val =3D rtw_read8(rtwdev, REG_CR + 1);
+	val =3D rtw_mac_read8(rtwdev, =
REG_CR + 1);
 	bckp[0] =3D val;
 	val |=3D BIT_ENSWBCN >> 8;
-	rtw_write8(rtwdev, REG_CR + 1, val);
+	rtw_mac_write8(rtwdev, REG_CR + 1,=
 val);
=20
-	rtw_write8(rtwdev, REG_BCN_CTRL,
-		   (bckp[2] & =
~BIT_EN_BCN_FUNCTION) | BIT_DIS_TSF_UDT);
+	rtw_mac_write8(rtwdev, =
REG_BCN_CTRL,
+		       (bckp[2] & ~BIT_EN_BCN_FUNCTION) | =
BIT_DIS_TSF_UDT);
=20
 	if (rtw_hci_type(rtwdev) =3D=3D RTW_HCI_TYPE_PCIE) =
{
-		val =3D rtw_read8(rtwdev, REG_FWHW_TXQ_CTRL + 2);
+		val =3D rtw_mac_read8(rtwdev, REG_FWHW_TXQ_CTRL + 2);
 		bckp[1] =3D val;
 		val &=3D ~(BIT_EN_BCNQ_DL >> 16);
-		rtw_write8(rtwdev, REG_FWHW_TXQ_CTRL + 2, val);
+		rtw_mac_write8(rtwdev=
, REG_FWHW_TXQ_CTRL + 2, val);
 	}
=20
 	ret =3D rtw_hci_write_data_rsvd_pa=
ge(rtwdev, buf, size);
@@ -1514,7 +1514,8 @@ int rtw_fw_write_data_rsvd_pag=
e(struct rtw_dev *rtwdev, u16 pg_addr,
=20
 	if (rtw_chip_wcpu_8051(rtwdev)=
) {
 		bcn_valid_addr =3D REG_DWBCN0_CTRL;
-		bcn_valid_mask =3D =
BIT_BCN_VALID;
+		bcn_valid_mask =3D rtwdev->chip->mac_reg_bitrev ?
+				 BIT(23) : BIT_BCN_VALID;
 	} else {
 		bcn_valid_addr =3D =
REG_FIFOPAGE_CTRL_2;
 		bcn_valid_mask =3D BIT_BCN_VALID_V1;
@@ -1529,10 +1530,10 @@ int rtw_fw_write_data_rsvd_page(struct rtw_dev =
*rtwdev, u16 pg_addr,
 	rsvd_pg_head =3D rtwdev->fifo.rsvd_boundary;
 	rtw_write16(rtwdev, REG_FIFOPAGE_CTRL_2,
 		    rsvd_pg_head | =
BIT_BCN_VALID_V1);
-	rtw_write8(rtwdev, REG_BCN_CTRL, bckp[2]);
+	rtw_mac_write8(rtwdev, REG_BCN_CTRL, bckp[2]);
 	if (rtw_hci_type(rtwdev)=
 =3D=3D RTW_HCI_TYPE_PCIE)
-		rtw_write8(rtwdev, REG_FWHW_TXQ_CTRL + 2, =
bckp[1]);
-	rtw_write8(rtwdev, REG_CR + 1, bckp[0]);
+		rtw_mac_write8(rtwdev, REG_FWHW_TXQ_CTRL + 2, bckp[1]);
+	rtw_mac_write8(rtwdev, REG_CR + 1, bckp[0]);
=20
 	return ret;
 }
@@ -1814,7 +1815,7 @@ static void rtw_fw_read_fifo_page(struct rtw_dev =
*rtwdev, u32 offset, u32 size,
=20
 	ctl =3D rtw_read16(rtwdev, =
REG_PKTBUF_DBG_CTRL) & 0xf000;
 	/* disable rx clock gate */
-	rtw_write32_set(rtwdev, REG_RCR, BIT_DISGCLK);
+	rtw_mac_write32_set(rtwd=
ev, REG_RCR, BIT_DISGCLK);
=20
 	do {
 		rtw_write16(rtwdev, =
REG_PKTBUF_DBG_CTRL, start_pg | ctl);
@@ -1834,7 +1835,7 @@ static void =
rtw_fw_read_fifo_page(struct rtw_dev *rtwdev, u32 offset, u32 size,
 out:
 	rtw_write16(rtwdev, REG_PKTBUF_DBG_CTRL, ctl);
 	/* restore rx clock gate=
 */
-	rtw_write32_clr(rtwdev, REG_RCR, BIT_DISGCLK);
+	rtw_mac_write32_clr(rtwdev, REG_RCR, BIT_DISGCLK);
 }
=20
 static void rtw_fw_read_fifo(struct rtw_dev *rtwdev, enum rtw_fw_fifo_sel =
sel,
@@ -2262,7 +2263,7 @@ void rtw_hw_scan_start(struct rtw_dev *rtwdev, =
struct ieee80211_vif *vif,
 	rtw_core_scan_start(rtwdev, rtwvif, mac_addr, =
true);
=20
 	rtwdev->hal.rcr &=3D ~BIT_CBSSID_BCN;
-	rtw_write32(rtwdev, =
REG_RCR, rtwdev->hal.rcr);
+	rtw_mac_write32(rtwdev, REG_RCR, rtwdev->hal.=
rcr);
 }
=20
 void rtw_hw_scan_complete(struct rtw_dev *rtwdev, struct =
ieee80211_vif *vif,
@@ -2280,7 +2281,7 @@ void rtw_hw_scan_complete(struct =
rtw_dev *rtwdev, struct ieee80211_vif *vif,
 		return;
=20
 	rtwdev->hal.rcr |=3D BIT_CBSSID_BCN;
-	rtw_write32(rtwdev, REG_RCR, =
rtwdev->hal.rcr);
+	rtw_mac_write32(rtwdev, REG_RCR, rtwdev->hal.rcr);
=20
 	rtw_core_scan_complete(rtwdev, vif, true);
=20
diff --git =
a/drivers/net/wireless/realtek/rtw88/hci.h b/drivers/net/wireless/realtek/r=
tw88/hci.h
index d4bee9c3..63339ae7 100644
--- a/drivers/net/wireless/realt=
ek/rtw88/hci.h
+++ b/drivers/net/wireless/realtek/rtw88/hci.h
@@ -5,6 +5,8 @@
 #ifndef	__RTW_HCI_H__
 #define __RTW_HCI_H__
=20
+#include <linux/bitrev.h>
+
 /* ops for PCI, USB and SDIO */
 struct rtw_hci_ops {
 	int (*tx_write)(struct rtw_dev *rtwdev,
@@ -266,6 +268,102 @@ rtw_write8_mask(struct rtw_dev *rtwdev, u32 addr, u32=
 mask, u8 data)
 	rtw_write8(rtwdev, addr, set);
 }
=20
+static inline u8 rtw_mac_read8(struct rtw_dev *rtwdev, u32 addr)
+{
+	u8 val =3D rtw_read8(rtwdev, addr);
+
+	return rtwdev->chip->mac_reg_bitr=
ev ? bitrev8(val) : val;
+}
+
+static inline u16 rtw_mac_read16(struct =
rtw_dev *rtwdev, u32 addr)
+{
+	u16 val =3D rtw_read16(rtwdev, addr);
+
+	return rtwdev->chip->mac_reg_bitrev ? bitrev8x4(val) : val;
+}
+
+static inline u32 rtw_mac_read32(struct rtw_dev *rtwdev, u32 addr)
+{
+	u32 val =3D rtw_read32(rtwdev, addr);
+
+	return rtwdev->chip->mac_reg_bi=
trev ? bitrev8x4(val) : val;
+}
+
+static inline void rtw_mac_write8(struct=
 rtw_dev *rtwdev, u32 addr, u8 val)
+{
+	rtw_write8(rtwdev, addr,
+		   rtwdev->chip->mac_reg_bitrev ? bitrev8(val) : val);
+}
+
+static inline void rtw_mac_write16(struct rtw_dev *rtwdev, u32 addr, u16 =
val)
+{
+	rtw_write16(rtwdev, addr,
+		    rtwdev->chip->mac_reg_bitrev ? =
(u16)bitrev8x4(val) : val);
+}
+
+static inline void rtw_mac_write32(struct=
 rtw_dev *rtwdev, u32 addr, u32 val)
+{
+	rtw_write32(rtwdev, addr,
+		    rtwdev->chip->mac_reg_bitrev ? bitrev8x4(val) : val);
+}
+
+static inline void rtw_mac_write8_set(struct rtw_dev *rtwdev, u32 addr, u8=
 bit)
+{
+	u8 val =3D rtw_mac_read8(rtwdev, addr);
+
+	rtw_mac_write8(rtwdev, addr, val | bit);
+}
+
+static inline void =
rtw_mac_write8_clr(struct rtw_dev *rtwdev, u32 addr, u8 bit)
+{
+	u8 val =3D rtw_mac_read8(rtwdev, addr);
+
+	rtw_mac_write8(rtwdev, addr, =
val & ~bit);
+}
+
+static inline void rtw_mac_write8_mask(struct rtw_dev =
*rtwdev, u32 addr,
+				       u32 mask, u8 data)
+{
+	u32 shift;
+	u8 orig, set;
+
+	mask &=3D 0xff;
+	shift =3D __ffs(mask);
+
+	orig =3D rtw_mac_read8(rtwdev, addr);
+	set =3D (orig & ~mask) | ((data =
<< shift) & mask);
+	rtw_mac_write8(rtwdev, addr, set);
+}
+
+static inline void rtw_mac_write32_set(struct rtw_dev *rtwdev, u32 addr,
+				       u32 bit)
+{
+	u32 val =3D rtw_mac_read32(rtwdev, addr);
+
+	rtw_mac_write32(rtwdev, addr, val | bit);
+}
+
+static inline void =
rtw_mac_write32_clr(struct rtw_dev *rtwdev, u32 addr,
+				       u32 bit)
+{
+	u32 val =3D rtw_mac_read32(rtwdev, addr);
+
+	rtw_mac_write32(rtwdev, =
addr, val & ~bit);
+}
+
+static inline void rtw_mac_write32_mask(struct =
rtw_dev *rtwdev, u32 addr,
+					u32 mask, u32 data)
+{
+	u32 shift =3D __ffs(mask);
+	u32 orig, set;
+
+	WARN(addr & 0x3, "should =
be 4-byte aligned, addr =3D 0x%08x\n", addr);
+
+	orig =3D =
rtw_mac_read32(rtwdev, addr);
+	set =3D (orig & ~mask) | ((data << shift) &=
 mask);
+	rtw_mac_write32(rtwdev, addr, set);
+}
+
 static inline enum =
rtw_hci_type rtw_hci_type(struct rtw_dev *rtwdev)
 {
 	return rtwdev->hci.type;
diff --git a/drivers/net/wireless/realtek/rtw88/=
mac.c b/drivers/net/wireless/realtek/rtw88/mac.c
index eaa928ba..4ee20ecb =
100644
--- a/drivers/net/wireless/realtek/rtw88/mac.c
+++ b/drivers/net/wireless/realtek/rtw88/mac.c
@@ -1374,7 +1374,7 @@ static=
 int rtw_drv_info_cfg(struct rtw_dev *rtwdev)
 {
 	u8 value8;
=20
-	rtw_write8(rtwdev, REG_RX_DRVINFO_SZ, PHY_STATUS_SIZE);
+	rtw_mac_write8(rtwdev, REG_RX_DRVINFO_SZ, PHY_STATUS_SIZE);
 	if (rtw_chip_wcpu_3081(rtwdev)) {
 		value8 =3D rtw_read8(rtwdev, =
REG_TRXFF_BNDY + 1);
 		value8 &=3D 0xF0;
@@ -1382,7 +1382,7 @@ static int =
rtw_drv_info_cfg(struct rtw_dev *rtwdev)
 		value8 |=3D 0xF;
 		rtw_write8(rtwdev, REG_TRXFF_BNDY + 1, value8);
 	}
-	rtw_write32_set(rtwdev, REG_RCR, BIT_APP_PHYSTS);
+	rtw_mac_write32_set(rtwdev, REG_RCR, BIT_APP_PHYSTS);
 	rtw_write32_clr(rtwdev, REG_WMAC_OPTION_FUNCTION + 4, BIT(8) | BIT(9));
=20
 	return 0;
diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c =
b/drivers/net/wireless/realtek/rtw88/mac80211.c
index b14d7fff..52a011f1 =
100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -331,7 +331,7 @@ static void rtw_ops_configure_filter(struct =
ieee80211_hw *hw,
 		"config rx filter, changed=3D0x%08x, new=3D0x%08x, =
rcr=3D0x%08x\n",
 		changed_flags, *new_flags, rtwdev->hal.rcr);
=20
-	rtw_write32(rtwdev, REG_RCR, rtwdev->hal.rcr);
+	rtw_mac_write32(rtwdev, =
REG_RCR, rtwdev->hal.rcr);
=20
 	mutex_unlock(&rtwdev->mutex);
 }
@@ -369,10 +369,11 @@ static void __rtw_conf_tx(struct rtw_dev *rtwdev,
 	ecw_max =3D ilog2(params->cw_max + 1);
 	ecw_min =3D ilog2(params->cw_min=
 + 1);
 	aifs =3D rtw_aifsn_to_aifs(rtwdev, rtwvif, params->aifs);
-	rtw_write32_mask(rtwdev, edca_param, BIT_MASK_TXOP_LMT, params->txop);
-	rtw_write32_mask(rtwdev, edca_param, BIT_MASK_CWMAX, ecw_max);
-	rtw_write32_mask(rtwdev, edca_param, BIT_MASK_CWMIN, ecw_min);
-	rtw_write32_mask(rtwdev, edca_param, BIT_MASK_AIFS, aifs);
+	rtw_mac_write32_mask(rtwdev, edca_param, BIT_MASK_TXOP_LMT,
+			     params->txop);
+	rtw_mac_write32_mask(rtwdev, edca_param, =
BIT_MASK_CWMAX, ecw_max);
+	rtw_mac_write32_mask(rtwdev, edca_param, =
BIT_MASK_CWMIN, ecw_min);
+	rtw_mac_write32_mask(rtwdev, edca_param, =
BIT_MASK_AIFS, aifs);
 }
=20
 static void rtw_conf_tx(struct rtw_dev =
*rtwdev,
@@ -444,8 +445,8 @@ static void rtw_ops_bss_info_changed(struct =
ieee80211_hw *hw,
 		else if ((vif->type =3D=3D NL80211_IFTYPE_AP ||
 			  vif->type =3D=3D NL80211_IFTYPE_ADHOC) &&
 			 rtwvif->port =3D=3D =
RTW_PORT_0)
-			rtw_write16(rtwdev, REG_MBSSID_BCN_SPACE,
-				    conf->beacon_int);
+			rtw_mac_write16(rtwdev, =
REG_MBSSID_BCN_SPACE,
+					conf->beacon_int);
 	}
=20
 	if (changed & BSS_CHANGED_BEACON) {
@@ -456,11 +457,11 @@ static void =
rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
=20
 	if (changed & BSS_CHANGED_BEACON_ENABLED) {
 		if (conf->enable_beacon)
-			rtw_write32_set(rtwdev, REG_FWHW_TXQ_CTRL,
-					BIT_EN_BCNQ_DL);
+			rtw_mac_write32_set(rtwdev, REG_FWHW_TXQ_CTRL,
+					    =
BIT_EN_BCNQ_DL);
 		else
-			rtw_write32_clr(rtwdev, REG_FWHW_TXQ_CTRL,
-					BIT_EN_BCNQ_DL);
+			rtw_mac_write32_clr(rtwdev, REG_FWHW_TXQ_CTRL,
+					    BIT_EN_BCNQ_DL);
 	}
 	if (changed & BSS_CHANGED_CQM)
 		rtw_fw_beacon_filter_config(rtwdev, true, vif);
@@ -487,8 +488,8 @@ =
static int rtw_ops_start_ap(struct ieee80211_hw *hw,
 	const struct rtw_chip_info *chip =3D rtwdev->chip;
=20
 	mutex_lock(&rtwdev->mutex);
-	rtw_write32_set(rtwdev, REG_TCR, =
BIT_TCR_UPDATE_HGQMD);
-	rtw_write16(rtwdev, REG_ATIMWND, ATIMWND_AP);
+	rtw_mac_write32_set(rtwdev, REG_TCR, BIT_TCR_UPDATE_HGQMD);
+	rtw_mac_write16(rtwdev, REG_ATIMWND, ATIMWND_AP);
 	rtwdev->ap_active =3D true;
 	rtw_store_op_chan(rtwdev, true);
 	chip->ops->phy_calibration(rtwdev);
@@ -504,8 +505,8 @@ static void =
rtw_ops_stop_ap(struct ieee80211_hw *hw,
 	struct rtw_dev *rtwdev =3D =
hw->priv;
=20
 	mutex_lock(&rtwdev->mutex);
-	rtw_write32_clr(rtwdev, =
REG_TCR, BIT_TCR_UPDATE_HGQMD);
-	rtw_write16(rtwdev, REG_ATIMWND, =
ATIMWND_DEFAULT);
+	rtw_mac_write32_clr(rtwdev, REG_TCR, =
BIT_TCR_UPDATE_HGQMD);
+	rtw_mac_write16(rtwdev, REG_ATIMWND, =
ATIMWND_DEFAULT);
 	rtwdev->ap_active =3D false;
 	if (!=
rtw_core_check_sta_active(rtwdev))
 		rtw_clear_op_chan(rtwdev);
diff --git a/drivers/net/wireless/realtek/rtw88/main.c =
b/drivers/net/wireless/realtek/rtw88/main.c
index c69fa740..c121b14c 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ =
b/drivers/net/wireless/realtek/rtw88/main.c
@@ -3,6 +3,7 @@
  */
=20
 #include <linux/devcoredump.h>
+#include <linux/unaligned.h>
=20
 #include "main.h"
 #include "regd.h"
@@ -736,8 +737,9 @@ =
EXPORT_SYMBOL(rtw_set_rx_freq_band);
=20
 void rtw_set_dtim_period(struct =
rtw_dev *rtwdev, u8 dtim_period)
 {
-	rtw_write32_set(rtwdev, REG_TCR, =
BIT_TCR_UPDATE_TIMIE);
-	rtw_write8(rtwdev, REG_DTIM_COUNTER_ROOT, =
dtim_period ? dtim_period - 1 : 0);
+	rtw_mac_write32_set(rtwdev, REG_TCR, =
BIT_TCR_UPDATE_TIMIE);
+	rtw_mac_write8(rtwdev, REG_DTIM_COUNTER_ROOT,
+		       dtim_period ? dtim_period - 1 : 0);
 }
=20
 void rtw_update_channel(struct rtw_dev *rtwdev, u8 center_channel,
@@ -930,6 +932,13 @@ static void rtw_vif_write_addr(struct rtw_dev *rtwdev,=
 u32 start, u8 *addr)
 {
 	int i;
=20
+	if (rtwdev->chip->mac_reg_bitrev) {
+		rtw_write32(rtwdev, start, get_unaligned_le32(addr));
+		rtw_write8(rtwdev, start + 4, addr[4]);
+		rtw_write8(rtwdev, start + 5,=
 addr[5]);
+		return;
+	}
+
 	for (i =3D 0; i < ETH_ALEN; i++)
 		rtw_write8(rtwdev, start + i, addr[i]);
 }
@@ -945,23 +954,33 @@ void =
rtw_vif_port_config(struct rtw_dev *rtwdev,
 		rtw_vif_write_addr(rtwdev, =
addr, rtwvif->mac_addr);
 	}
 	if (config & PORT_SET_BSSID) {
+		int i =3D 0;
+
 		addr =3D rtwvif->conf->bssid.addr;
-		rtw_vif_write_addr(rtwdev, addr, rtwvif->bssid);
+		if (rtwdev->chip->mac_reg_bitrev) {
+			rtw_write32(rtwdev, addr,
+				    get_unaligned_le32(rtwvif->bssid));
+			i =3D 4;
+		}
+		for (; i < 4; i++)
+			rtw_write8(rtwdev, addr + i, rtwvif->bssid[i]);
+		for (; i < ETH_ALEN; i++)
+			rtw_mac_write8(rtwdev, addr + i, =
rtwvif->bssid[i]);
 	}
 	if (config & PORT_SET_NET_TYPE) {
 		addr =3D rtwvif->conf->net_type.addr;
 		mask =3D rtwvif->conf->net_type=
.mask;
-		rtw_write32_mask(rtwdev, addr, mask, rtwvif->net_type);
+		rtw_mac_write32_mask(rtwdev, addr, mask, rtwvif->net_type);
 	}
 	if (config & PORT_SET_AID) {
 		addr =3D rtwvif->conf->aid.addr;
 		mask =3D rtwvif->conf->aid.mask;
-		rtw_write32_mask(rtwdev, addr, mask,=
 rtwvif->aid);
+		rtw_mac_write32_mask(rtwdev, addr, mask, rtwvif->aid);
 	}
 	if (config & PORT_SET_BCN_CTRL) {
 		addr =3D rtwvif->conf->bcn_ctrl.=
addr;
 		mask =3D rtwvif->conf->bcn_ctrl.mask;
-		rtw_write8_mask(rtwdev, =
addr, mask, rtwvif->bcn_ctrl);
+		rtw_mac_write8_mask(rtwdev, addr, mask, =
rtwvif->bcn_ctrl);
 	}
 }
=20
@@ -1530,7 +1549,7 @@ int =
rtw_core_start(struct rtw_dev *rtwdev)
 	rtwdev->lps_conf.wow_deep_mode =3D=
 rtw_update_lps_deep_mode(rtwdev, &rtwdev->wow_fw);
=20
 	/* rcr reset after powered on */
-	rtw_write32(rtwdev, REG_RCR, =
rtwdev->hal.rcr);
+	rtw_mac_write32(rtwdev, REG_RCR, rtwdev->hal.rcr);
=20
 	ieee80211_queue_delayed_work(rtwdev->hw, &rtwdev->watch_dog_work,
 				     RTW_WATCH_DOG_DELAY_TIME);
@@ -2477,11 +2496,11 @@ void =
rtw_core_enable_beacon(struct rtw_dev *rtwdev, bool enable)
 		return;
=20
 	if (enable) {
-		rtw_write32_set(rtwdev, REG_BCN_CTRL, =
BIT_EN_BCN_FUNCTION);
-		rtw_write8_clr(rtwdev, REG_TXPAUSE, =
BIT_HIGH_QUEUE);
+		rtw_mac_write32_set(rtwdev, REG_BCN_CTRL, =
BIT_EN_BCN_FUNCTION);
+		rtw_mac_write8_clr(rtwdev, REG_TXPAUSE, =
BIT_HIGH_QUEUE);
 	} else {
-		rtw_write32_clr(rtwdev, REG_BCN_CTRL, =
BIT_EN_BCN_FUNCTION);
-		rtw_write8_set(rtwdev, REG_TXPAUSE, =
BIT_HIGH_QUEUE);
+		rtw_mac_write32_clr(rtwdev, REG_BCN_CTRL, =
BIT_EN_BCN_FUNCTION);
+		rtw_mac_write8_set(rtwdev, REG_TXPAUSE, =
BIT_HIGH_QUEUE);
 	}
 }
=20
diff --git a/drivers/net/wireless/realtek/rtw88=
/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 1401eff4..9fd90486 100644
--- a/drivers/net/wireless/realtek/rtw88/ma=
in.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -1251,6 +1251,7 @@ struct rtw_chip_info {
 	bool path_div_supported;
 	bool ht_supported;
 	bool vht_supported;
+	bool mac_reg_bitrev;
 	u8 lps_deep_mode_supported;
=20
 	/* init values */
diff --git a/drivers/net/wireless/realtek/rtw88/phy.c =
b/drivers/net/wireless/realtek/rtw88/phy.c
index e2515a66..775a6b0e 100644
--- a/drivers/net/wireless/realtek/rtw88/phy.c
+++ b/drivers/net/wireless/r=
ealtek/rtw88/phy.c
@@ -661,7 +661,8 @@ static void rtw_phy_rrsr_update(stru=
ct rtw_dev *rtwdev)
=20
 	dm_info->rrsr_mask_min =3D RRSR_RATE_ORDER_MAX;
 	rtw_iterate_stas(rtwdev, rtw_phy_rrsr_mask_min_iter, rtwdev);
-	rtw_write32(rtwdev, REG_RRSR, dm_info->rrsr_val_init & =
dm_info->rrsr_mask_min);
+	rtw_mac_write32(rtwdev, REG_RRSR,
+			dm_info->rrsr_val_init & dm_info->rrsr_mask_min);
 }
=20
 static void rtw_phy_dpk_track(struct rtw_dev *rtwdev)
diff --git a/drivers/net/wireless/realtek/rtw88/ps.c =
b/drivers/net/wireless/realtek/rtw88/ps.c
index 908d2ea3..a57e82e3 100644
--- a/drivers/net/wireless/realtek/rtw88/ps.c
+++ b/drivers/net/wireless/re=
altek/rtw88/ps.c
@@ -131,7 +131,8 @@ static int __rtw_fw_leave_lps_check_re=
g(struct rtw_dev *rtwdev)
 	 * just modify it directly, and throw a warn =
message.
 	 */
 	for (i =3D 0 ; i < LEAVE_LPS_TRY_CNT; i++) {
-		if (rtw_read32_mask(rtwdev, REG_TCR, BIT_PWRMGT_HWDATA_EN) =3D=3D 0)
+		if ((rtw_mac_read32(rtwdev, REG_TCR) &
+		     BIT_PWRMGT_HWDATA_EN) =
=3D=3D 0)
 			return 0;
 		msleep(20);
 	}
@@ -163,7 +164,7 @@ static void =
rtw_fw_leave_lps_check(struct rtw_dev *rtwdev)
 		ret =3D =
__rtw_fw_leave_lps_check_reg(rtwdev);
=20
 	if (ret) {
-		rtw_write32_clr(rtwdev, REG_TCR, BIT_PWRMGT_HWDATA_EN);
+		rtw_mac_write32_clr(rtwdev, REG_TCR, BIT_PWRMGT_HWDATA_EN);
 		rtw_warn(rtwdev, "firmware failed to leave lps state\n");
 		rtw_fw_dump_dbg_info(rtwdev);
=20
diff --git a/drivers/net/wireless/real=
tek/rtw88/sec.c b/drivers/net/wireless/realtek/rtw88/sec.c
index ce46e5b4..d072cd8e 100644
--- a/drivers/net/wireless/realtek/rtw88/se=
c.c
+++ b/drivers/net/wireless/realtek/rtw88/sec.c
@@ -74,8 +74,8 @@ void =
rtw_sec_write_cam(struct rtw_dev *rtwdev,
 		}
=20
 		command =3D write_cmd=
 | (addr + i);
-		rtw_write32(rtwdev, RTW_SEC_WRITE_REG, content);
-		rtw_write32(rtwdev, RTW_SEC_CMD_REG, command);
+		rtw_mac_write32(rtwdev=
, RTW_SEC_WRITE_REG, content);
+		rtw_mac_write32(rtwdev, RTW_SEC_CMD_REG, =
command);
 	}
 }
=20
@@ -96,8 +96,8 @@ void rtw_sec_clear_cam(struct =
rtw_dev *rtwdev,
 	write_cmd =3D RTW_SEC_CMD_WRITE_ENABLE | =
RTW_SEC_CMD_POLLING;
 	addr =3D hw_key_idx << RTW_SEC_CAM_ENTRY_SHIFT;
 	command =3D write_cmd | addr;
-	rtw_write32(rtwdev, RTW_SEC_WRITE_REG, =
0);
-	rtw_write32(rtwdev, RTW_SEC_CMD_REG, command);
+	rtw_mac_write32(rtwdev, RTW_SEC_WRITE_REG, 0);
+	rtw_mac_write32(rtwdev, =
RTW_SEC_CMD_REG, command);
 }
=20
 u8 rtw_sec_cam_pg_backup(struct rtw_dev =
*rtwdev, u8 *used_cam)
@@ -130,16 +130,16 @@ void rtw_sec_enable_sec_engine=
(struct rtw_dev *rtwdev)
 	/* default use default key search for now */
 	sec->default_key_search =3D true;
=20
-	ctrl_reg =3D rtw_read16(rtwdev, =
REG_CR);
+	ctrl_reg =3D rtw_mac_read16(rtwdev, REG_CR);
 	ctrl_reg |=3D RTW_SEC_ENGINE_EN;
-	rtw_write16(rtwdev, REG_CR, ctrl_reg);
+	rtw_mac_write16(rtwdev, REG_CR, ctrl_reg);
=20
-	sec_config =3D =
rtw_read16(rtwdev, RTW_SEC_CONFIG);
+	sec_config =3D rtw_mac_read16(rtwdev,=
 RTW_SEC_CONFIG);
=20
 	sec_config |=3D RTW_SEC_TX_DEC_EN | =
RTW_SEC_RX_DEC_EN;
 	if (sec->default_key_search)
 		sec_config |=3D =
RTW_SEC_TX_UNI_USE_DK | RTW_SEC_RX_UNI_USE_DK |
 			      =
RTW_SEC_TX_BC_USE_DK | RTW_SEC_RX_BC_USE_DK;
=20
-	rtw_write16(rtwdev, =
RTW_SEC_CONFIG, sec_config);
+	rtw_mac_write16(rtwdev, RTW_SEC_CONFIG, =
sec_config);
 }
--=20
2.56.1


