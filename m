Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321578;
	b=Q/Bp2N3lduV+xm4SR7Iug7z00ccHfDrqgGwic1gDZjqkvAHAP+IRA4zBe83A3XjFeut/
	 AmnkehcFofUAMNhhyodKscvqRzG+h9+ur2O12jccrY8op3/CMwt3kpK620TNpScNUL8Ud
	 VpDi/AeI14cHvkIYi7ivUXIwFvvGnQjP6SJytg6qPKY3uXQGKocop+e1ARDMqMA0rqtS7
	 HEtqkLOc/UUxE3jYZdhYVKbEYJwefUFHz1ii+tsxEt05VckwE4MHya+zE8WE3Sqwb2sXs
	 4fidbIde4nTiwShRVbXrf+mB/ksfciDn8YEBoGTHCVeGAyOba/iJtVajGBi06UaAwgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CikKStWrvor9v3bVxiP5x8rEJImJgrGx4j9DxtI4Ws4=;
	b=c7edAEuLHgjq/7NrCp41U4z51rRAhLgwHlrwyNMkHdIxdLN+CNHAIKDH0w7fSBi/vUam
	 pj9ctTP5Gp9R/Kv6XfFvok0XQnnZHOwsnWM7WhO4DMfL1NeKBxtzoHJfjYTNMyb5FCzuI
	 uS74hmBy6LirnWHUkw2HI1y/+n5ldVu3D6SZNkkp/rVclxB+R//onaLTlQL2gFioRPkq2
	 5gtDvHAEtnJK3CLA4KvB4Y5dIHAbrfsFMJatc7t6I81LRpMTprsnk5ybCSFYFIwUrOPDE
	 cVv6ST1messjX6SqHXS8JgcvXSOqQYiIGK0PekF3MixW+jhkoPyqMlaKmikz/2tZOEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7YD2Q83;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75924606A32E
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75924606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7YD2Q83
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so39735115e9.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321577; x=1798926377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CikKStWrvor9v3bVxiP5x8rEJImJgrGx4j9DxtI4Ws4=;
        b=V7YD2Q83jo7KNRzZeg2Pns0f/+GpgqDOdGKtfiLJu3OSrDthq0mTf/9F7+0pMj7qDg
         1mhSJIhaVNAb1Hhd6tXC5Rms2ENQjhcNEY87yqGki6m9Dvcc5Mh8IQDGiHpF8P/zcuI7
         QTU2ob1sfNrGOnmUe6Jx8js3rYIjmlmxYjpd9ZL0slRbPwaGKvUKT92AZ7Fexhw2gg3R
         t77UEj6Eu3onNJpmdYtAyRlbwtwHcvUgwpLYSOpdxXo1c59dCSG4ic1o5VjbVCeBx5jK
         o7M1W5Nd+8PZjcrj8l0awZCzcwjrRC7L6EGqCADakCCkXz7KAYeG9gca7Kf05lJsfJle
         WzQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321577; x=1798926377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CikKStWrvor9v3bVxiP5x8rEJImJgrGx4j9DxtI4Ws4=;
        b=P0kl7HUO8S18hPp2RD3ld4Sp+kWbzTWJooW8XX0m1KrUTZ0p3RnMBXUujgB7P2qsRF
         fVaG4oQIe22Zdlp/BU8GsouDJfa5DiJRdkoUymURPkLaru8K1Foz5bXNHFQXRJNm3YDE
         3jdGapUZfZsfhDJ2uv29uOJ8zzJv8mzI0Oa9CdTbtMv4rTTnTK8wv0Z5gSDZQd4TTU/A
         naSBRbsVhq9Z/2ITLDE3QJgTQgJEVDU7XgmHsCMqu5ndvtdXMYdCyswBAU91ZAQRG5Yy
         XBMQxZ+t6Xl7uHKGNH+q5tKSLnbSHQCDDXuE4NxcewCoaqIXosLnGyaG99oilOPZAZES
         BtjQ==
X-Gm-Message-State: AB4q+uEyoZfhqZpAucHpdT9BCdzMjQnUHn1/5akiowagJABqINqwOGeF
	fHgT9DeBfm8J/MdUdyIQ3FsNa623TDG2oNbKEPFf9xrMExiFlR/+4Now9kJzQcB6fZnunsNH
X-Gm-Gg: AZFdTZcLdEKKLhgJysMePpQs/BFfON805RLvmeKMyQBHRBirPp9FphqZ2YqW6/ebll2
	02+MWLJ74cACPiYhYo41t9c5fWU8y6EQTPdGTT0EuptQxaZeFHX4NL+Y85fwsUKVD9+uSA+pfRj
	dEoMP+GiIOnG/EfAspamndB04Bon/0WAvwbRju6PfHiUJFG2w0G7eomN9nSTBzqyPELpPnQSSs2
	b6ix4+6FtXOuZGX8o839bN6qLnOgAbl+5kF8Sa5SyXcoB9vqrdiJgfQHa7SRtviILlYmCZmQ2jK
	IWGBXIPY++nR8cygSLO1o9F9c1wZ/xaAtswcn0mMIjSKiPIAjTZjHtLqt4mAgeIHK31cY8E5q9d
	mIOe1CPSHUMsguTvuyR0moTBMPj670ga1hPlChvpj+TI8MRYLW/URTyEZGiNukpwbjRawwI/oDU
	Iq0YNv4WxbT4oXMgc5guEEIjxYQrrqtIQTEdAuMS+xpCcelpCn5ZmjUDZDbD9bzlzDu4OHxW72I
	GzkvMeBPf4a3dkB3XvEwgDd3Gk1AY2K/WlkBwkX0MugqNuJjuMqsM88NkJfM6Y4YVp7yVm13/mo
	eL1MaRnbvvnQ3kmDP4iKDGrNcO3HFvavSQetGGaZpQWi9kU/3SePNQpqAMZ8/0PFPFPBj52cdn0
	QQCuW8iEP2HrbHAmAK4OiNyHGTxM=
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr268773115e9.8.1798321576762;
        Sat, 26 Dec 2026 13:46:16 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm164983455e9.9.2026.12.26.13.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:16 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 08/13] wifi: rtw88: add chip hooks for system init, firmware download, and TRX init
Date: Sat, 26 Dec 2026 22:45:58 +0100
Message-ID: <20261226214603.244693-7-alx.linux.dev@gmail.com>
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

Add init_system_cfg, download_fw, and init_trx_cfg callbacks to
struct rtw_chip_ops so chips with chip-specific legacy initialization
or firmware upload flows (such as 8189e/S9082C) can override them
without duplicating core mac power-on sequencing.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/mac.c  | 12 ++++++++++++
 drivers/net/wireless/realtek/rtw88/main.h |  8 ++++++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/mac.c b/drivers/net/wireless/realtek/rtw88/mac.c
index 13814a53fc3b..e65da69e50ad 100644
--- a/drivers/net/wireless/realtek/rtw88/mac.c
+++ b/drivers/net/wireless/realtek/rtw88/mac.c
@@ -68,6 +68,9 @@ static int rtw_mac_pre_system_cfg(struct rtw_dev *rtwdev)
 	rtw_write8(rtwdev, REG_RSV_CTRL, 0);
 
 	if (rtw_chip_wcpu_8051(rtwdev)) {
+		if (rtwdev->chip->ops->init_system_cfg)
+			return 0;
+
 		if (rtw_read32(rtwdev, REG_SYS_CFG1) & BIT_LDO)
 			rtw_write8(rtwdev, REG_LDO_SWR_CTRL, LDO_SEL);
 		else
@@ -370,6 +373,9 @@ static int __rtw_mac_init_system_cfg_legacy(struct rtw_dev *rtwdev)
 
 static int rtw_mac_init_system_cfg(struct rtw_dev *rtwdev)
 {
+	if (rtwdev->chip->ops->init_system_cfg)
+		return rtwdev->chip->ops->init_system_cfg(rtwdev);
+
 	if (rtw_chip_wcpu_8051(rtwdev))
 		return __rtw_mac_init_system_cfg_legacy(rtwdev);
 
@@ -982,6 +988,9 @@ static int __rtw_download_firmware_legacy(struct rtw_dev *rtwdev,
 static
 int _rtw_download_firmware(struct rtw_dev *rtwdev, struct rtw_fw_state *fw)
 {
+	if (rtwdev->chip->ops->download_fw)
+		return rtwdev->chip->ops->download_fw(rtwdev, fw);
+
 	if (rtw_chip_wcpu_8051(rtwdev))
 		return __rtw_download_firmware_legacy(rtwdev, fw);
 
@@ -1356,6 +1365,9 @@ static int rtw_init_trx_cfg(struct rtw_dev *rtwdev)
 {
 	int ret;
 
+	if (rtwdev->chip->ops->init_trx_cfg)
+		return rtwdev->chip->ops->init_trx_cfg(rtwdev);
+
 	ret = txdma_queue_mapping(rtwdev);
 	if (ret)
 		return ret;
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd76..789134103460 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -51,6 +51,7 @@ extern const struct ieee80211_ops rtw_ops;
 
 struct rtw_dev;
 struct rtw_debugfs;
+struct rtw_fw_state;
 
 enum rtw_hci_type {
 	RTW_HCI_TYPE_PCIE,
@@ -866,6 +867,13 @@ struct rtw_regd {
 struct rtw_chip_ops {
 	int (*power_on)(struct rtw_dev *rtwdev);
 	void (*power_off)(struct rtw_dev *rtwdev);
+	/*
+	 * Runs after MAC power-on; setting it also skips the legacy LDO/SWR
+	 * setup in rtw_mac_pre_system_cfg() before power-on.
+	 */
+	int (*init_system_cfg)(struct rtw_dev *rtwdev);
+	int (*download_fw)(struct rtw_dev *rtwdev, struct rtw_fw_state *fw);
+	int (*init_trx_cfg)(struct rtw_dev *rtwdev);
 	int (*mac_init)(struct rtw_dev *rtwdev);
 	int (*mac_postinit)(struct rtw_dev *rtwdev);
 	int (*dump_fw_crash)(struct rtw_dev *rtwdev);
-- 
2.56.1

