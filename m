Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556961;
	b=U2n6EwBsxZC5nB6okNgo6nFpSqNT9shetQEDFm3QK7aCsFVS4wVCGt6IHIjq0Qfj161H
	 GkTZTAOs9lcUoKqIFh9d6GdnxjnLUvsHf5RYP/d0RQcIHGrnpu0EvhWlTdl28Bc6mANzo
	 TtFtOkXN7k3R7gs3K2BCHYVWldv+wRYfrr8D7G4GfOWd9CAHvFoJeWFYN4kjIXGp7/38Y
	 dWzvA4IVu8JzBZbTCbsK3R/XjnRbli01LrD2tgUPfeWZ5/U7gGQhG58HBtFVZEDE6VhVo
	 rf+3uK0oeJH26Ccad7tnFx19meB7v/Zw6qh3QEKHet/Hw5k5JFtu1dSQwQhl11hLsNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556961;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=lSPOiwK8gTqSXcGggI3W+0HY6AMloQOy7VjvO1I/kxQ=;
	b=4iDVgUlAjbYcKIJcRm5cbx5WfzHElwJhtXYaYXRes0hrM7h8i5ccJ7VcLaJMjQopIddd
	 GhUy0W692fonFX6riMII7iyQUmX7fopJAje4a9HxpZ0Mh2MyDZjbtHmXxbHcx8BlbUddx
	 0zbOw6HBimOGM89R1ilXDatY5khajdViLRkwYnE0LEImZ5do6tme/A/AIT2pnrFC4DZhT
	 Qrmw2DWjKWlB/2bobtYPJSr7BWwc3e2XUuwvB+r1enY3uzBDsl3NGKpGjyTJ9bjvuvcqE
	 Et2pFFm9h5S8mZDRwo26O7KcyiLYsrGiXkcbV83JKy8aZlrj6Ba26ixSyfrdYlgT19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b="PYFCoPo/";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=n+XlKqQn;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3C4606A693
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 11:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3C4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=PYFCoPo/;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=n+XlKqQn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796556957;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=m34Aj+ru29cOPhI/mw2HmvPvcqqqWy9zNR2m+/8gklo=;
	b=PYFCoPo/jO3obXCACCnDVwmJQZKM4KOML0vHxmAppPf4QMsMHBg+sjKwACOVUMXP
	2NK4kkrsQrPUjCaPW/4DOKaAGNMnBiWKVUJaaUGeL+piHvcjuA8wlR1FFPVelOwXwUf
	kT+PzwijQX4fCmzUScoik8UmoJ+mar1pfokBwSc3ckL04LLeSzp2qOHgCpbbv2dwABG
	rP7uV/C9xOTB14XvaDnAf78w1fmg7F07XUcZLnpUVZ1JlyUNvvbbWSKyzXUOA38Yq2r
	s4Bjh+ADpnbsbkE05RFOLBRfZBzcW31yuMSEJiXkIwjns13TzkYaqyNxzITjy1XSy4y
	q0s2u6+BPQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796556957;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=m34Aj+ru29cOPhI/mw2HmvPvcqqqWy9zNR2m+/8gklo=;
	b=n+XlKqQnwFUU8Nmhzay/iA3cWJVPK7+o3gxeglxoB326eWTZ0Bj3sJ9t/8kIZMV1
	/sG6rqweIKJHrGvOoLIr/lV3MhUGeaKd8ZUqLvY1E3NdUbzwk3AxUFC6xFSFYevaqLE
	G3zmp1XGE5+UBrZ6ow+A0tzXB1LzPoecyGJ0ORuk=
Message-ID: <010001a24b23a69a-50481f10-3f3a-411b-b5b0-fd76320ecea2-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
References:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v1 3/8] wifi: rtw88: add chip hooks for efuse,
 firmware download, TRX init, and H2C
Content-Transfer-Encoding: quoted-printable
Date: Sun, 6 Dec 2026 11:35:57 +0000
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

Add chip_ops callbacks (dump_physical_efuse, init_system_cfg,
download_fw, init_trx_cfg, send_h2c_cmd) and size-guard legacy firmware
header reads so chips with custom efuse polling, legacy system init,
custom firmware download, custom LLT/RQPN init, or bit-reversed H2C
mailboxes can override those steps cleanly.

Also match RTW_PWR_CUT_ALL_MSK=
 explicitly in rtw_sub_pwr_seq_parser(),
since cut_version >=3D 7 shifts =
cut_version_to_mask() past u8 and yields
cut_mask =3D=3D 0, which would =
otherwise skip all power-sequence commands.

Signed-off-by: Alex Novak =
<neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/efuse.c |  =
7 +++++++
 drivers/net/wireless/realtek/rtw88/fw.c    |  5 +++++
 drivers/net/wireless/realtek/rtw88/mac.c   | 15 ++++++++++++++-
 drivers/net/wireless/realtek/rtw88/main.c  |  2 ++
 drivers/net/wireless/realtek/rtw88/main.h  |  6 ++++++
 5 files changed, 34 insertions(+), 1 deletion(-)

diff --git =
a/drivers/net/wireless/realtek/rtw88/efuse.c b/drivers/net/wireless/realtek=
/rtw88/efuse.c
index 15c57203..fe881819 100644
--- a/drivers/net/wireless/r=
ealtek/rtw88/efuse.c
+++ b/drivers/net/wireless/realtek/rtw88/efuse.c
@@ -94,6 +94,13 @@ static int rtw_dump_physical_efuse_map(struct rtw_dev =
*rtwdev, u8 *map)
=20
 	rtw_chip_efuse_grant_on(rtwdev);
=20
+	if (chip->ops->dump_physical_efuse) {
+		int ret =3D =
chip->ops->dump_physical_efuse(rtwdev, map);
+
+		rtw_chip_efuse_grant_off(=
rtwdev);
+		return ret;
+	}
+
 	switch_efuse_bank(rtwdev);
=20
 	/* disable 2.5V LDO */
diff --git a/drivers/net/wireless/realtek/rtw88/fw=
.c b/drivers/net/wireless/realtek/rtw88/fw.c
index 046baf30..e2a76a7a =
100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -460,6 +460,11 @@ static =
void rtw_fw_send_h2c_command(struct rtw_dev *rtwdev,
=20
 	lockdep_assert_held(&rtwdev->mutex);
=20
+	if (rtwdev->chip->ops->send_h2=
c_cmd) {
+		rtwdev->chip->ops->send_h2c_cmd(rtwdev, h2c);
+		return;
+	}
+
 	box =3D rtwdev->h2c.last_box_num;
 	switch (box) {
 	case 0:
diff --git a/drivers/net/wireless/realtek/rtw88/mac.c =
b/drivers/net/wireless/realtek/rtw88/mac.c
index 4ee20ecb..8912bf0e 100644
--- a/drivers/net/wireless/realtek/rtw88/mac.c
+++ b/drivers/net/wireless/r=
ealtek/rtw88/mac.c
@@ -68,6 +68,9 @@ static int rtw_mac_pre_system_cfg(stru=
ct rtw_dev *rtwdev)
 	rtw_write8(rtwdev, REG_RSV_CTRL, 0);
=20
 	if (rtw_chip_wcpu_8051(rtwdev)) {
+		if (rtwdev->chip->ops->init_system_c=
fg)
+			return 0;
+
 		if (rtw_read32(rtwdev, REG_SYS_CFG1) & BIT_LDO)
 			rtw_write8(rtwdev, REG_LDO_SWR_CTRL, LDO_SEL);
 		else
@@ -192,7 +195,8 @@ static int rtw_sub_pwr_seq_parser(struct rtw_dev =
*rtwdev, u8 intf_mask,
=20
 	for (cur_cmd =3D cmd; cur_cmd->cmd !=3D =
RTW_PWR_CMD_END; cur_cmd++) {
 		if (!(cur_cmd->intf_mask & intf_mask) ||
-		    !(cur_cmd->cut_mask & cut_mask))
+		    (cur_cmd->cut_mask !=3D =
RTW_PWR_CUT_ALL_MSK &&
+		     !(cur_cmd->cut_mask & cut_mask)))
 			continue;
=20
 		switch (cur_cmd->cmd) {
@@ -369,6 +373,9 @@ static int=
 __rtw_mac_init_system_cfg_legacy(struct rtw_dev *rtwdev)
=20
 static int rtw_mac_init_system_cfg(struct rtw_dev *rtwdev)
 {
+	if (rtwdev->chip->ops->init_system_cfg)
+		return =
rtwdev->chip->ops->init_system_cfg(rtwdev);
+
 	if (rtw_chip_wcpu_8051(rtwd=
ev))
 		return __rtw_mac_init_system_cfg_legacy(rtwdev);
=20
@@ -981,6 +988,9 @@ static int __rtw_download_firmware_legacy(struct =
rtw_dev *rtwdev,
 static
 int _rtw_download_firmware(struct rtw_dev *rtwdev=
, struct rtw_fw_state *fw)
 {
+	if (rtwdev->chip->ops->download_fw)
+		return rtwdev->chip->ops->download_fw(rtwdev, fw);
+
 	if (rtw_chip_wcpu_8051(rtwdev))
 		return __rtw_download_firmware_legacy(=
rtwdev, fw);
=20
@@ -1355,6 +1365,9 @@ static int rtw_init_trx_cfg(struct =
rtw_dev *rtwdev)
 {
 	int ret;
=20
+	if (rtwdev->chip->ops->init_trx_cfg)
+		return rtwdev->chip->ops->init_trx_cfg(rtwdev);
+
 	ret =3D txdma_queue_mapping(rtwdev);
 	if (ret)
 		return ret;
diff --git a/drivers/net/wireless/realtek/rtw88/main.c =
b/drivers/net/wireless/realtek/rtw88/main.c
index c121b14c..172e5b76 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ =
b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1812,6 +1812,8 @@ static =
void __update_firmware_info_legacy(struct rtw_dev *rtwdev,
 				(struct rtw_fw_hdr_legacy *)fw->firmware->data;
=20
 	fw->h2c_version =3D 0;
+	if (fw->firmware->size < sizeof(*legacy))
+		return;
 	fw->version =3D le16_to_cpu(legacy->version);
 	fw->sub_version =3D legacy->subversion1;
 	fw->sub_index =3D =
legacy->subversion2;
diff --git a/drivers/net/wireless/realtek/rtw88/main.h=
 b/drivers/net/wireless/realtek/rtw88/main.h
index 9fd90486..9e9aa2cc =
100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -51,6 +51,7 @@ extern =
const struct ieee80211_ops rtw_ops;
=20
 struct rtw_dev;
 struct rtw_debugfs;
+struct rtw_fw_state;
=20
 enum rtw_hci_type {
 	RTW_HCI_TYPE_PCIE,
@@ -870,7 +871,12 @@ struct rtw_chip_ops {
 	int (*mac_postinit)(struct rtw_dev *rtwdev);
 	int =
(*dump_fw_crash)(struct rtw_dev *rtwdev);
 	void (*shutdown)(struct rtw_dev=
 *rtwdev);
+	int (*dump_physical_efuse)(struct rtw_dev *rtwdev, u8 *map);
 	int (*read_efuse)(struct rtw_dev *rtwdev, u8 *log_map, u8 *phy_map);
+	int (*init_system_cfg)(struct rtw_dev *rtwdev);
+	int =
(*download_fw)(struct rtw_dev *rtwdev, struct rtw_fw_state *fw);
+	int (*init_trx_cfg)(struct rtw_dev *rtwdev);
+	void =
(*send_h2c_cmd)(struct rtw_dev *rtwdev, u8 *h2c);
 	void =
(*phy_set_param)(struct rtw_dev *rtwdev);
 	void (*set_channel)(struct =
rtw_dev *rtwdev, u8 channel,
 			    u8 bandwidth, u8 primary_chan_idx);
--=20
2.56.1


