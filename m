Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103648;
	b=mmIrQrsS+73t+ykwzqZOAld69jOfFOfbbkPQHxoJOFl+H2/qUbozU4hf6dqpR6Woym5T
	 44nN89eOTW5TWUdAQaK1t2VNVoAGunpNRSpaGUxcKjoNGV1fLc51oTimxpGMxUk6Toawa
	 PYLaA2Rbkm8Hku0E/LsRz9DX4dGfHZcxRzRXepSctmnfYJ2d/xZebeK7mTpB4f2zlqGmt
	 NSBEwmncRwbb3s1PFgaC4SQZLtF7Fr1EQsIVRJSlsRuLxEmO+Ku7Bqicl65w+0rWT+RTy
	 pGZv7yf4XQbzFA+LATYXQxpKimIUzItye6NHr2X1eG4Ni4hzkuxg14W3TMwI+X97LtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103648;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned;
	bh=Idu7G5AyVyAAJuVP90EuAkUYgx7tqS9c0H+kHCVany4=;
	b=UcGkDWF6D9V8qjHx3KhMDQrUa6/7ELUtrNGTgkRVc0BCr5kmKPq5+n26twW+otD0NkEU
	 5dFQYNLq26i5x4MRLOdEQTs39nVtUvEQfCFzpGQ3u6Y7J6TaONfepxXY6fSweLqyitqnN
	 BDPu1bc7UeSC7uQFClkZUwdxbMG7cPddw9293x6xSMZewYbNKZP7YR5aPyl3X2sYKhFIr
	 cbtV5xDSpzlDCoGTd1R2N8dTgooWIGjXS0Fys7//U0mGuHMd5tR/4p8Idzun4ouUK+Qin
	 Q24LV+WrLaSz+p9zpHVWv+tD9yzNHEx/BvRrV/qfsLQ7wGXpBSEa5/Bxd9AbzeC54aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=gjXnihp6;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B79606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 09:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=gjXnihp6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=Idu7G5AyVyAAJuVP90EuAkUYgx7tqS9c0H+kHCVany4=; b=gjXnihp6g7aAa0tkXr7kA6MA5E
	78K+NZCpNt0mkiKbpypTqDq1WuP635hdIHEinAczF/vOi7l2YI/6F36vgkH1UJo3JFDC1P65DR9Q3
	TqTxgGq//jjkzWyqkgJTCLltefJR6oHi8krJRQGz2uApDY2QmowgqOtvpot0jrsxEo5qiGhkrOhDQ
	sj2ENQooFvB2kputo2y8otYa/d8Dbt7FVAiNKjpFwXU9rgLbS/tp6N0eSjoK3bBOyZZseWn3WuEiy
	aGNjUoWqOCJ8QDAop5afI/KPNLmhyFhRXH2N34+jX2ur/u3N39enSziohFAv/+PqK/EWx5+kx/25W
	h6E5hdBg==;
Received: from sslproxy04.your-server.de ([78.46.152.42])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xgetP-0004IY-2U;
	Thu, 24 Dec 2026 10:13:47 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy04.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xgetP-000Pjx-1j;
	Thu, 24 Dec 2026 10:13:47 +0100
From: Martin <martin@rfdeck.de>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	noliox <noliox@proton.me>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Hans Ulli Kroll <linux@ulli-kroll.de>,
	Kalle Valo <kvalo@kernel.org>,
	Martin Roessler <martin@rfdeck.de>
Subject: [PATCH rtw-next v2] wifi: rtw88: usb: do not return stale data from a failed register read
Date: Thu, 24 Dec 2026 10:13:24 +0100
Message-ID: <20261224091324.458531-1-martin@rfdeck.de>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: Clear (ClamAV 1.4.7/28221/Thu Dec 24 07:26:25 2026)

From: Martin Roessler <martin@rfdeck.de>

rtw_usb_read() reads into a slot of the usb_data ring, which
rtw_usb_write() uses as well, and returns the slot whatever
usb_control_msg() returned. If the transfer fails, the caller gets the
value that was last in that slot, usually from an unrelated register
access, and a read-modify-write such as rtw8822b_led_set() writes that
value back to the register. A short read is not reported at all.

Return 0xdeaddead after a failed read, and handle a short read like a
failed one. 0 is not a good choice, because rtw8822c_dpk_cal_coef1()
divides by a value that rtw8822c_dpk_cal_gs() has read from a register.

Writing 0xdeaddead back to REG_LED_CFG would set BIT_LNAON_SEL_EN, which
the driver clears at start. Skip the write in the led_set() functions
that do a 32-bit read-modify-write of this register if the read failed.

Seen on an RTL8812BU in USB 3 mode: after control transfers timed out
with -110 while the LED trigger was active, REG_LED_CFG kept 0x21202222
until the adapter was unplugged; with the LED trigger off it stayed
normal through the same timeouts. This does not explain the REG_LED_CFG
changes discussed in the linked thread, which happen without failed
reads.

Fixes: a82dfd33d123 ("wifi: rtw88: Add common USB chip support")
Suggested-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://lore.kernel.org/linux-wireless/20261215192515.Horde.Bhikivmhl86LIbo7zkHaOYB@mail.your-server.de/
Signed-off-by: Martin Roessler <martin@rfdeck.de>
---
v2:
- Return 0xdeaddead instead of 0 after a failed or short read (Ping-Ke).
  With 0, the 8822C DPK could divide by zero (Luka).
- Skip the write in the led_set() of 8821C, 8822B and 8822C if reading
  REG_LED_CFG failed (Luka).

v1: https://lore.kernel.org/linux-wireless/20261221212500.297849-1-martin@rfdeck.de/

Testing: v2 was tested on an RTL8812BU (2357:0138, USB 3) with kernel
7.0. 10 minutes of monitor mode were unchanged, without failed reads.
During a 27 minute USB hang (-110) all 534 reads of REG_LED_CFG returned
0xdeaddead, no write to REG_LED_CFG failed (two did with v1), and
nothing derived from 0xdeaddead was in the register afterwards. The
patch does not fix the hang itself.

The DPK division is no longer reached with 0 after a failed read, so
this does not depend on a separate DPK fix.

The generic read-modify-write helpers (rtw_write32_mask() and friends)
still write back a wrong value after a failed read, as before.
---
 drivers/net/wireless/realtek/rtw88/hci.h      |  3 +++
 drivers/net/wireless/realtek/rtw88/rtw8821c.c |  3 +++
 drivers/net/wireless/realtek/rtw88/rtw8822b.c |  3 +++
 drivers/net/wireless/realtek/rtw88/rtw8822c.c |  3 +++
 drivers/net/wireless/realtek/rtw88/usb.c      | 15 ++++++++++-----
 5 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/hci.h b/drivers/net/wireless/realtek/rtw88/hci.h
index d4bee9c3ecfe..78d682688ad9 100644
--- a/drivers/net/wireless/realtek/rtw88/hci.h
+++ b/drivers/net/wireless/realtek/rtw88/hci.h
@@ -5,6 +5,9 @@
 #ifndef	__RTW_HCI_H__
 #define __RTW_HCI_H__
 
+/* Returned by the USB read ops, cut to the read size, if a read fails */
+#define RTW_READ_FAILED	0xdeaddead
+
 /* ops for PCI, USB and SDIO */
 struct rtw_hci_ops {
 	int (*tx_write)(struct rtw_dev *rtwdev,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821c.c b/drivers/net/wireless/realtek/rtw88/rtw8821c.c
index 83ac6b732e80..dcddf5419d7f 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821c.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821c.c
@@ -1217,6 +1217,9 @@ static void rtw8821c_led_set(struct led_classdev *led,
 	u32 ledcfg;
 
 	ledcfg = rtw_read32(rtwdev, REG_LED_CFG);
+	if (ledcfg == RTW_READ_FAILED)
+		return;
+
 	u32p_replace_bits(&ledcfg, BIT_LED_MODE_SW_CTRL, BIT_LED2_CM);
 	ledcfg &= ~BIT_GPIO13_14_WL_CTRL_EN;
 
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822b.c b/drivers/net/wireless/realtek/rtw88/rtw8822b.c
index cb05891c1627..60466f2bb3b3 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822b.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822b.c
@@ -1586,6 +1586,9 @@ static void rtw8822b_led_set(struct led_classdev *led,
 	u32 ledcfg;
 
 	ledcfg = rtw_read32(rtwdev, REG_LED_CFG);
+	if (ledcfg == RTW_READ_FAILED)
+		return;
+
 	u32p_replace_bits(&ledcfg, BIT_LED_MODE_SW_CTRL, BIT_LED2_CM);
 	ledcfg &= ~BIT_GPIO13_14_WL_CTRL_EN;
 
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822c.c b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
index a224a30bbea3..67a77a0849ea 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822c.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
@@ -4462,6 +4462,9 @@ static void rtw8822c_led_set(struct led_classdev *led,
 	u32 ledcfg;
 
 	ledcfg = rtw_read32(rtwdev, REG_LED_CFG);
+	if (ledcfg == RTW_READ_FAILED)
+		return;
+
 	u32p_replace_bits(&ledcfg, BIT_LED_MODE_SW_CTRL, BIT_LED2_CM);
 	ledcfg &= ~BIT_GPIO13_14_WL_CTRL_EN;
 
diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index caf0a303f54e..d28d188ff1fc 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -91,11 +91,16 @@ static u32 rtw_usb_read(struct rtw_dev *rtwdev, u32 addr, u16 len)
 	ret = usb_control_msg(udev, usb_rcvctrlpipe(udev, 0),
 			      RTW_USB_CMD_REQ, RTW_USB_CMD_READ, addr,
 			      RTW_USB_VENQT_CMD_IDX, data, len, 1000);
-	if (ret < 0 && ret != -ENODEV &&
-	    !test_bit(RTW_FLAG_SWITCHING_USB_MODE, rtwdev->flags) &&
-	    count++ < 4)
-		rtw_err(rtwdev, "read register 0x%x failed with %d\n",
-			addr, ret);
+	if (ret != len) {
+		/* Don't return what the slot held before or a partial value */
+		*data = cpu_to_le32(RTW_READ_FAILED);
+
+		if (ret != -ENODEV &&
+		    !test_bit(RTW_FLAG_SWITCHING_USB_MODE, rtwdev->flags) &&
+		    count++ < 4)
+			rtw_err(rtwdev, "read register 0x%x failed with %d\n",
+				addr, ret);
+	}
 
 	if (rtwdev->chip->id == RTW_CHIP_TYPE_8822C ||
 	    rtwdev->chip->id == RTW_CHIP_TYPE_8822B ||
-- 
2.43.0

