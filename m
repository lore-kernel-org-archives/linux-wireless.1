Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245175;
	b=EM+PQ/f4var6XLSXufzPHtteV4QFG3mFFUhOmhl/4nP2x1hhCo9ZmslBz7zb/9Ie4ay6
	 6a7lPF9cFUDdRu5kEDEZHc7T8GloJv15IfusWnvfAGwEicCeJ2e51djrdzuc8l1coATVK
	 CqIiY7kIIkhX3Y6Z894YvBl76s4ssjrtH1XQBsdTXASoSADYz9JYRorisASm9Jr7FOwkt
	 6iXXKFTdR4ONAMq7jVYBpnUNyxZOIqGavQ1gg73rC/yOns3JIWDCexAUPawxHHKMQHNUo
	 fYatV+42DDoJKCZzCMWB6qIunVG1LU64lEfv9GcLXS1J5ISiOzJXLtaqqkYkwg1VpnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245175;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=3tkU+wPgENonWo+CL/9QAcoIpO3kFdONrfdSCE28iIc=;
	b=gjrr5oDFE2nwKMnyG8WcWcJIweD4pMNzV0+HgfYLjW3ejKSi2FhF+EfCI7r81dkF2qKw
	 PCOWAd8oo4Pg9apc/giTVvI9AsxCgjxNCBENtK1LpD2yXl9MqnwAlSjija75QVtkIkHBy
	 Uv/EMskr5r5STSXQpA+C2cEYRvrtgvw+tx07ZyKL0eDSUzK+vhQ30To4mMXRDTl2m+dH2
	 9od3hQEd8r97aYijFDbZmZy2muwkVyzLzP+JwkgVyBZaa/BzBPZWNUJ5Arxe8cp2hhpos
	 H2VKOxvxNBe0WONhvQOgCsV4uecIElDJnONREYNvL2XQZPHLFwH37KnkWK4qnpzfsAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=zQ8AzTgx;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=lF5pidgk;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59606606A6BB
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59606606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=zQ8AzTgx;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=lF5pidgk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245175;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=BhfHssVu9sqo3jcUZS7AIlLJyYGDUAzUAnmXfeF1Jrw=;
	b=zQ8AzTgx3a5mlDBIi35l4N+K55XwEx+4KeSdy8c9uuHllqPha76d/ko+gI7pqNL8
	C85Dcj+BuSc6CoqkBOnfDk5CELsfltXOHKa1g01II16v8wPYX6XfgeIxTTuNXWey9k7
	aFeFdETQCKbdX9VBJAsyfgA5jeivHh13K1GouTynQhImxVTN/Ie2+TOXMGbAH3BcEdu
	o7AH0bj2za+1p4IF3qyI8inb9Oz1j/17HY6mceNnA4XY3y1dfkuqmdO5auHsf5eTm/L
	rdY+lAvpWNmF8bp9iEKFpxxhnLvt3jXTF3IoSEJIWMe3MafPVfsMPu9Z7VLg+Mkhi3S
	+B2Wceo8Rg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245175;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=BhfHssVu9sqo3jcUZS7AIlLJyYGDUAzUAnmXfeF1Jrw=;
	b=lF5pidgkwP0/ygkzpMeQzbIOlTF1u++0GSVQgWQ4rv3GJrI7LAv3slMvsPNYcX9M
	eI3W//QDK9Rk/ZAmg3ZEm9Ehx+EjV9Wo1XJh1tvQ5Cfm5yOZz6NYPn+kvWzX1y1ksh2
	AgUEKziFHQ7xIrEw1sa09LWZ3Mnhw2tWeWmMbWuc=
Message-ID: <010001a2742904dd-4a377f69-724c-4345-87cd-3495f13e5be0-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
References:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v3 06/11] wifi: rtw88: add chip hooks for system
 init, firmware download, and TRX init
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 10:46:15 +0000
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
index 13814a53..e65da69e 100644
--- a/drivers/net/wireless/realt=
ek/rtw88/mac.c
+++ b/drivers/net/wireless/realtek/rtw88/mac.c
@@ -68,6 +68,9 @@ static int rtw_mac_pre_system_cfg(struct rtw_dev *rtwdev)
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
index f10733dd..78913410 100644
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
@@ -866,6 +867,13 @@ struct rtw_regd {
 struct rtw_chip_ops {
 	int (*power_on)(struct rtw_dev *rtwdev);
 	void (*power_off)(struct =
rtw_dev *rtwdev);
+	/*
+	 * Runs after MAC power-on; setting it also skips =
the legacy LDO/SWR
+	 * setup in rtw_mac_pre_system_cfg() before power-on.
+	 */
+	int (*init_system_cfg)(struct rtw_dev *rtwdev);
+	int (*download_fw)(struct rtw_dev *rtwdev, struct rtw_fw_state *fw);
+	int (*init_trx_cfg)(struct rtw_dev *rtwdev);
 	int (*mac_init)(struct =
rtw_dev *rtwdev);
 	int (*mac_postinit)(struct rtw_dev *rtwdev);
 	int (*dump_fw_crash)(struct rtw_dev *rtwdev);
--=20
2.56.1

