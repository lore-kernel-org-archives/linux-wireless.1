Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762606;
	b=m5/LjuUkJPPVvMaL75+JE9jkuS5P23dWUQDIN/UmFasE0PjQepr6r16UiJhnkr4n9Tae
	 IkmSol/H6IthCzQSDwuGmcp7MieZlSSDE3BzF3/FUpjpj3HVITdCOE57vezab2cERvEun
	 or/svmhnBnJz/0xd4QduH3kcCLbePicDpStUSSFP94re3V8uZWlC7b7rkmducEjTQxGxx
	 8w1aUx53rMTP0zeNPdkGHUx5VhLo274qT9WcyEG8nvNmze2xh0roJhxUH3P403y4tthE9
	 itn0FlnE+w0fcZotUtccTc04YBMZuPcHUSGnSdkTLBIQvyog5JeEKC8igwNrHVUo1sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762606;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=Lbu5k1C2bKrrU/gp86fx+Ig0JlTTJN/2vIrCeZbWclE=;
	b=PrZcapy7lp0EiD6M/G6sicsplgV/0Ai1wjxfh+8VLNG1bHQtQQF5PHJmxn0xXMRAg93e
	 eMHvleyseibOXCSK520TDwX8ImP+AGgs8boFQu7DXKD+ORIBTBdHPQLVRdSdwrWUpkNDw
	 MQ0vB0UBKjULxoV8nywaL2L5KglJxyWfGIXP9fiBvEb3BuAoPwOIeuj1MLJfHCYvWStLz
	 iTnMNfZ5iarLPi07OuP5d3Nq9K0YuOuhliWZxdvDokULMcW3VdRg1ESJcMcKX6PCPX6Eg
	 IgGGZ3yAux7mn2cP2TL+a9OdPKFq9Xq0I8EqVfpFd+QdNzcsteN1a2yfdfThd5pS8ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=1znG+DuX;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=ZowsWGXQ;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E84B60A2622
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 10:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E84B60A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=1znG+DuX;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=ZowsWGXQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797762593;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=aLH1554PliPZ5tAs0vDijQMs0ZDiIOPD4w0I164Hk+w=;
	b=1znG+DuXlZsTxe2xLQDUmXEgSonuGXb2/WYrVqS6uJ6sjkZvvhjsFoNKsAsngnw4
	O7x+4LwASZSkeeo0Bfs0aKQhXyLntatVKMr293+2OcnRRO9/BpbXjj7enOKcMRreDWU
	s+AhgA2Y4nnOObZOmMK3SgYd7gpWQ6I/4nNto3NG2epuOCl7SpCcwpgEU8r5NT0RvAb
	Zh1L6tbTO+kjGsFBnnBQfJrr8qVjEOfnXXsJx88sB0jD8qUUtBRGw9FuXKbTLoaIGEi
	wurVYkj0uO8QVCp3yJG4cFJh12ibHr46FmABQRASafUYbYoCt7i0IzXa48cGT1URubQ
	lvv/dZKt+Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797762593;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=aLH1554PliPZ5tAs0vDijQMs0ZDiIOPD4w0I164Hk+w=;
	b=ZowsWGXQkCRAi0IS865vYt+gykQaSijGieV9MlW63H1B6PScRPtfH2AHs0TCnvK7
	HsUc9p1WttJ3YfJhBO6zz/JPT8EKerlU5FoJxWRqa7F9FU4n2RNefqBQfvhsu175k/3
	5DE5h6xzRiT+19TCszlaeMisqXSU5Ke8q7F8u0sg=
Message-ID: <010001a2930031dd-d8a4979c-bf20-4056-aad1-50ff58176e46-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
References:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v5 06/11] wifi: rtw88: add chip hooks for system
 init, firmware download, and TRX init
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 10:29:53 +0000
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
X-SES-Outgoing: 2026.12.20-24.110.104.197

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

