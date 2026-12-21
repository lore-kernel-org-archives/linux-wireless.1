Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860179;
	b=K9nBcWX4hGUfWV/FBiys6GlfSksgC0EfPC8rc/H/rlKziXkESiq0gefudqGpPisz9BZD
	 GPat24MF3nFxvCn9tSXnDRE81z4bCG6rfRT6EFrakDYOyykoQYfuXI5XEqJop0BpNvk6V
	 abGSCf73s/cg94Bg7+hifpFyOyjUKKlyuzDYhhaVoHw6Gj4BD1fzEwnE1XNZVW3iXfT4G
	 3/qpQwCuhjinC3xZF1ZW38Dt6Gcmmrqp9VFrax1owion+4/rHZ0hvEA2IOdi9Noeo+xN2
	 X590hUHBELJYmC63V/WROlsofGbjW6DmYqpEDHe0aV7u3mXMAoYtjdTY0jk7Q6HJK0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860179;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=Lbu5k1C2bKrrU/gp86fx+Ig0JlTTJN/2vIrCeZbWclE=;
	b=UybRZ7Fu/cZm0OZYAHQDvuZbHGma8Qqs7JWr8l+TiZG7KuR0lrilPG77dNJQMuZNOdrh
	 f1OeM1B9BYoK3VGKw/5OSzGJ3XYM2KKy32v2amZg4Ah7u+JEmMk2Eb/bSHAh6Gvf7GFeR
	 ElyzALu7hSUmwM8EC3XCgiGXlyFMKIUhAhlSf84/DI8SD9FCWi+Hz6gRDV0KNBQuKXbpH
	 yb0f49bxexz9/F92MfnSYeunnJdLujnPa7GhPOUBWHZBEVpFpFYZ3VYzgO6Uq29UsVJdy
	 QXTXZ3jJiLzJxafmBCA6LZxdQM5B350BokQzdmw2RsnQM9ZhwqmQvgBOsQgshrxbmaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=AeS9evv3;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BUhtKm4L;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8BF606A682
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 13:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8BF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=AeS9evv3;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BUhtKm4L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797860175;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=aLH1554PliPZ5tAs0vDijQMs0ZDiIOPD4w0I164Hk+w=;
	b=AeS9evv3IxNS/h/Wi+MgiNO/sfqO2IsU8BnMAl6ddYXlZCUAslXh4twtWLR3Xssa
	yLucUlcyncp6akGO8fl8F3UmBXySy+zXZU2Q+K11McAXLwgEZp/WKb9omgq48b7dcxB
	mct+r/oQ5Dl1qWMRbPT9GWmJ/tiXeMDg7BQQZgwYx4ECZLLXXyFsmGKMK4DHNLGHEdl
	HTOqMfDyA6IKvOBD/GEpqsCanJr22++U+yvF6X8+3omtNVEfiTA4mHMaNurk7LfSTIR
	vBhT8c21cpqfpW2lKOsif9w3S+mCq77Ao2R29dvvVDo1VQxpJHk2yLXaiPItjDCNpdx
	W/2weU9mBg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797860175;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=aLH1554PliPZ5tAs0vDijQMs0ZDiIOPD4w0I164Hk+w=;
	b=BUhtKm4LPmRMYa8kihkgLWkk61DtjPZ35OhSgEdmk6BZllr89j1+uUzzhp8QhA4s
	tsoqTUS+WAMpFPQeDGo4WEh/nXJiKBTcfVrHnf9PE46y5U2QV7lz2YsNBTPwhvTVKlH
	oUoYG+n3V2i50a/2dOEsvX64+8bdBqXSRXSprqzs=
Message-ID: <010001a298d12c34-695ced75-5ef1-4eca-8c83-67c6d2196c49-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
References:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v6 08/13] wifi: rtw88: add chip hooks for system
 init, firmware download, and TRX init
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 13:36:14 +0000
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
X-SES-Outgoing: 2026.12.21-24.110.104.197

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

