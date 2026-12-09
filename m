Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820557;
	b=P04adNfrh9BTtdLj8wHH/+UN+994i8RSvOntqWaKitqB8auX+n7QCKyeieClZ0syS6U9
	 kw2Bv1/cUuE+FL31km7XpxiuHpS14VHPDhsWDbMgXX9AAZCq6dcerS0087sLRcekhol85
	 ZIe3PVCoGxByIalBAPWZAt8tKDqDPDFuNq/j1hAbHcqWZus5aWDtZkcs3/srH9wXMpTep
	 utQw7FbXYpeNH7EGiuTKiWgQTpXyBgLSzZtrtROlePvXHSVyb1g8ECt1JC/4ceS1xkvGF
	 nVBTY/UY+ED+/penIyhyDkBH/1uD30Txv8WJici9kKqAAGhv2XUoYr0klOdd7iMFPUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820557;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=/IihhSUdxI5FKgWDxBbcZYWGD8NbVU4sCHVwbRmKluk=;
	b=Rm0IUrT2w6Ba4HkLj0xSQO7nhWucy/xN64jv6ltN6pj3muWcamw2GtfQ9HK2eLg6Qt/B
	 BqNGKxMAzVA/cOqnsCGfxZp8qO6ReACSfwHhrXYfdQlK6nSxRDzBkntOMK3pYKhPnzktp
	 CQRLN0RqfzPXc1gbDV4nYnTBODdh4OKWz4SHWX45BslotKCA31kl9jTM62Xn5K1QC6Uiw
	 MGOTZgYLrAVDG1Z3sfE/vVSir9nRknW/FwC6y2mgAxnZcqF594gieDYg6EKM4ZdZQeL1Z
	 dgiLjTuWXuJnywu7CVD6x7SubUUh4E++n3iaQiQEPNeDhDrZZV7LJPEwoGc7OgAnQfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=PMf1hdgy;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=C2bnu88g;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAA760A2600
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAA760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=PMf1hdgy;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=C2bnu88g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820548;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Rj9t7rEWu4p2nvp8sx7wmVC3zkAq2M9kEBslB9jDu9g=;
	b=PMf1hdgyZxthc6SyYnQF2EilV36wEGcTUBhKU8/n9XkkwJiocMfGzY6SKlhFg7G4
	HDYie/ch6HsbgJTwCNMwaBu+OmWlKhriu8l+2dI0rsO9+MBFcwuMP29dj+amEdmgN4o
	S0uFlxAXnwn3W+UfM9rT6N16bzosfyZ4hEoy9jI+5Srxl9/cfWdDiyGqDVG14kFCGNn
	CN5fEI9Fm66WJBpW2nz9xIo9EAZuLfyHKyKD7hKJ2m4VcrtD8h/NwWWOcawObpSmcZP
	E3DIEsJ+m90NDRJGOccvhTan1R8YHkACXqOZpd6cmLZfSEalHXMK5dgYgBdO+DcGnHe
	rwQoJMiAZg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820548;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Rj9t7rEWu4p2nvp8sx7wmVC3zkAq2M9kEBslB9jDu9g=;
	b=C2bnu88grtrdMfhy15KFVHUT/rEu3S0bCe4sFKxYyo25bUgLpa+pt1d1U3R0ckvN
	uupSiHLeNmimFun8AZWTRjO3H88ISTUbzw1p6DPr0pZCzP1lvpBJ2PIgEgeUewl212E
	yo6gqUjw8bBMCKwCrjeuTB7n5J/dPVI7lgFQSlm4=
Message-ID: <010001a25ad9ba83-a75a084b-728d-4525-b5c8-4921fc54afb9-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v2 05/10] wifi: rtw88: add chip hooks for system
 init, firmware download, and TRX init
Content-Transfer-Encoding: quoted-printable
Date: Wed, 9 Dec 2026 12:49:08 +0000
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
X-SES-Outgoing: 2026.12.09-24.110.104.197

Add init_system_cfg, download_fw, and init_trx_cfg callbacks to
struct rtw_chip_ops so chips with chip-specific legacy initialization
or firmware upload flows (such as 8189e/S9082C) can override them
without duplicating core mac power-on sequencing.

Signed-off-by: Alex =
Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/mac.c=
  | 12 ++++++++++++
 drivers/net/wireless/realtek/rtw88/main.h |  4 ++++
 2 files changed, 16 insertions(+)

diff --git a/drivers/net/wireless/realt=
ek/rtw88/mac.c b/drivers/net/wireless/realtek/rtw88/mac.c
index 13814a53..e65da69e 100644
--- a/drivers/net/wireless/realtek/rtw88/ma=
c.c
+++ b/drivers/net/wireless/realtek/rtw88/mac.c
@@ -68,6 +68,9 @@ static=
 int rtw_mac_pre_system_cfg(struct rtw_dev *rtwdev)
 	rtw_write8(rtwdev, REG_RSV_CTRL, 0);
=20
 	if (rtw_chip_wcpu_8051(rtwdev)=
) {
+		if (rtwdev->chip->ops->init_system_cfg)
+			return 0;
+
 		if (rtw_read32(rtwdev, REG_SYS_CFG1) & BIT_LDO)
 			rtw_write8(rtwdev, =
REG_LDO_SWR_CTRL, LDO_SEL);
 		else
@@ -370,6 +373,9 @@ static int =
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
@@ -982,6 +988,9 @@ static int __rtw_download_firmware_legacy(struct =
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
index f10733dd..aada0989 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ =
b/drivers/net/wireless/realtek/rtw88/main.h
@@ -51,6 +51,7 @@ extern const =
struct ieee80211_ops rtw_ops;
=20
 struct rtw_dev;
 struct rtw_debugfs;
+struct rtw_fw_state;
=20
 enum rtw_hci_type {
 	RTW_HCI_TYPE_PCIE,
@@ -866,6 +867,9 @@ struct rtw_regd {
 struct rtw_chip_ops {
 	int (*power_on)(struct rtw_dev *rtwdev);
 	void (*power_off)(struct =
rtw_dev *rtwdev);
+	int (*init_system_cfg)(struct rtw_dev *rtwdev);
+	int (*download_fw)(struct rtw_dev *rtwdev, struct rtw_fw_state *fw);
+	int (*init_trx_cfg)(struct rtw_dev *rtwdev);
 	int (*mac_init)(struct =
rtw_dev *rtwdev);
 	int (*mac_postinit)(struct rtw_dev *rtwdev);
 	int (*dump_fw_crash)(struct rtw_dev *rtwdev);
--=20
2.56.1

