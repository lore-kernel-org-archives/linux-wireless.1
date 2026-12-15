Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368051;
	b=M8iuM9ZbgmcD+xCCo8JCSE3Q0EwScWVZRREPSDSpRhjMbqnsQg6WRZd3L8XqCcTikt9g
	 4Qeexmzny4IVQqO24ofW94VDD6dS5s1y37mP5b7D2IGxFh9r550RLbPMu+ygNlbvmPE24
	 i3b2qT7iWYGUugP4nkcJlrBwGTn6VDvCA1ONESac5mJM/SPCkPXniYQTVB4YVjXIi50rq
	 Q5QkNwPa3BzhxdhWP6kXO4xB9RE7uYyRPB3AB3yuUcoTH3/uR9fIS+ZrfQQuvazk1YxWd
	 w6iud8ggKV1dxvdYBTJoXN05UbCF19Z37RZdyrIAhNHPsPR8FVZm1TVncTJr5piXHTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368051;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=Lbu5k1C2bKrrU/gp86fx+Ig0JlTTJN/2vIrCeZbWclE=;
	b=ZJE/89+YQs63z6qmFl8f3LmUa27zum4UAY5d1dhnA+ayQG7aOtEc52j8ESzp3HqLX3fN
	 ZVjSDWb6IEiJdx7bBaJn1JZpBxVKpl/HOwONInZhrgHk+lgluP4ehQ0XZ3A0XNUuubQ08
	 w2BHsQ0qWKjJHdMIeYdZQEisFPVtf/pf2NfoPj+xKjoebT1n08jV4MLYnCZzKas4nZtXH
	 R/miS+oPURKLWqeQqWLEGFuIw/3hp+/UcBl614+AChBkCNejygZ82cIaLNgs7eWEWz4Cg
	 7fO++2c3Aaw+ZhqXhM1YP6Hb4e495sc8P+2WNlzgBWs94UVGilC9xJzxvNReKwoK4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=SXv2ahc4;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="i0r3tl/1";
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314C8606A686
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 314C8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=SXv2ahc4;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=i0r3tl/1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797368050;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=aLH1554PliPZ5tAs0vDijQMs0ZDiIOPD4w0I164Hk+w=;
	b=SXv2ahc4jA/1OFGuW8dCrZ5Z0R0yAB2N7y6wUz66Lx0vjNoWFTroToAsHKtkmnYB
	hXCqUhkMux1c7+V7mlqTCDhez9arvMtRo1vz7NS9N3xkVrmM8Lo6thEEOFxABXOyQ3h
	mMRf8Ca6/ylSqnyeIrEk/fjNYcMiWz5Uv9LxZDFhKidkuv5/m/iOn/foZlSWtns5OGv
	C9ANd9VOutWil9iRbRcTDCxAlmw//vLqKv8aWvu/aA8umf0twRR8c2rEwRbxnkp3rhx
	H070ZiVP2JUT7DMYJztuTPR3kbVCvsvUb7ZdNOiS/JBokkwihN/eUMaitOYqn30yAfZ
	Ieujui/qIw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797368050;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=aLH1554PliPZ5tAs0vDijQMs0ZDiIOPD4w0I164Hk+w=;
	b=i0r3tl/1ie1xsrx2i61Tu4E7HfDZT+LvGARfwBbCdpu362wt9gwG9L/lEZdnObcP
	mjukY2WV2kHsANoyyAFILvqjqdvemEV/5ScwipQdvmpshKF1gmsWxMYd9QIVGVq7tTd
	r/jpuzRMOHWo5xdyNP4Sp/xrusQelrFWBWDTk1x4=
Message-ID: <010001a27b7bf454-61d7bd37-73a3-4142-875f-9e7b32e3df92-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
References:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v4 06/11] wifi: rtw88: add chip hooks for system
 init, firmware download, and TRX init
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 20:54:10 +0000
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
X-SES-Outgoing: 2026.12.15-24.110.104.197

Add init_system_cfg, download_fw, and init_trx_cfg callbacks to
struct rtw_chip_ops so chips with chip-specific legacy initialization
or firmware upload flows (such as 8189e/S9082C) can override them
without duplicating core mac power-on sequencing.

Signed-off-by: Alex =
Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/mac.c=
  | 12 ++++++++++++
 drivers/net/wireless/realtek/rtw88/main.h |  8 =
++++++++
 2 files changed, 20 insertions(+)

diff --git =
a/drivers/net/wireless/realtek/rtw88/mac.c b/drivers/net/wireless/realtek/r=
tw88/mac.c
index 13814a53fc3b..e65da69e50ad 100644
--- =
a/drivers/net/wireless/realtek/rtw88/mac.c
+++ b/drivers/net/wireless/realt=
ek/rtw88/mac.c
@@ -68,6 +68,9 @@ static int rtw_mac_pre_system_cfg(struct =
rtw_dev *rtwdev)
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
@@ -370,6 +373,9 @@ static int __rtw_mac_init_system_cfg_legacy(struct =
rtw_dev *rtwdev)
=20
 static int rtw_mac_init_system_cfg(struct rtw_dev =
*rtwdev)
 {
+	if (rtwdev->chip->ops->init_system_cfg)
+		return rtwdev->chip->ops->init_system_cfg(rtwdev);
+
 	if (rtw_chip_wcpu_8051(rtwdev))
 		return __rtw_mac_init_system_cfg_legac=
y(rtwdev);
=20
@@ -982,6 +988,9 @@ static int __rtw_download_firmware_legac=
y(struct rtw_dev *rtwdev,
 static
 int _rtw_download_firmware(struct =
rtw_dev *rtwdev, struct rtw_fw_state *fw)
 {
+	if (rtwdev->chip->ops->downl=
oad_fw)
+		return rtwdev->chip->ops->download_fw(rtwdev, fw);
+
 	if (rtw_chip_wcpu_8051(rtwdev))
 		return __rtw_download_firmware_legacy(=
rtwdev, fw);
=20
@@ -1356,6 +1365,9 @@ static int rtw_init_trx_cfg(struct =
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
diff --git a/drivers/net/wireless/realtek/rtw88/main.h =
b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd76..=
789134103460 100644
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
@@ -866,6 +867,13 @@ struct rtw_regd {
 struct rtw_chip_ops {
 	int (*power_on)(struct rtw_dev *rtwdev);
 	void (*power_off)(struct rtw_dev *rtwdev);
+	/*
+	 * Runs after MAC =
power-on; setting it also skips the legacy LDO/SWR
+	 * setup in =
rtw_mac_pre_system_cfg() before power-on.
+	 */
+	int =
(*init_system_cfg)(struct rtw_dev *rtwdev);
+	int (*download_fw)(struct =
rtw_dev *rtwdev, struct rtw_fw_state *fw);
+	int (*init_trx_cfg)(struct =
rtw_dev *rtwdev);
 	int (*mac_init)(struct rtw_dev *rtwdev);
 	int (*mac_postinit)(struct rtw_dev *rtwdev);
 	int =
(*dump_fw_crash)(struct rtw_dev *rtwdev);
--=20
2.56.1

