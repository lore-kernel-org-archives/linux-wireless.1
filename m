Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888449;
	b=mwaWoHkw8P3OUDb8a8qs38E5YimkqePiYDxfyvcuGdNKpkj6vcGQjXsBZ0edX58lVhVx
	 GIZLFm/EeCBZzHjw1gkENSlRITtz098ki77+HqMWmEcGmCmkLg0KPcDG1mQkbX5OzrrhV
	 4FtrgURMtACXdhnFrb3t2eyAVnOGYen46FCyvbifAiqAxA4/xhqfHTSOz196WS/dsfOiQ
	 4wT2lxjAbExjFMQ5msJLUIwgbW5vlxfujWclH0eSpz+hhZDU2/ulqemID6JhoZjCeh5HL
	 KjaDVSQ+vW3LoCvA6Feg1rJWG2pfZmEulq/LzVaxD0ot6rMjBGPB6fSQzaf3aowl6aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888449;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned;
	bh=EOYWhj0/EVpuQ/fTe4T85ZKRUCTvcfBA6ERijaO2kvg=;
	b=U2Flckr8FV2iHy0HP42RtlBcuh5L6+K7fQFUD/0frHLG+PScyhJ7K/MXYMw1Ty2aBYMd
	 TzGv0bYAuiKK2cSE8A4ut+9VP7ztMRK7GI1xpHPIAAHidcPoGnq3v3Nxl/3YExbFid1yt
	 Du2aiZhY3m1VYhYBadAv8ZdKWVFvb5CahjiPmi0c+Zha+5juTzDdf3BosxFnZREO5zHih
	 WQeFiewDMf3A6qqvRzFTU+IOwGF2BR+0PCtBUhDjYAvjc/0vq5j0he4Von+cBNlMghbBL
	 r6dh784l1XsrbjNVBig+XeqYYAoj4N2BTyP9o7Jg9negWQ/eGyRU3+eH8v3GdMf4m2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=RKy1+i5j;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D293606A33E
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 21:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D293606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=RKy1+i5j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=EOYWhj0/EVpuQ/fTe4T85ZKRUCTvcfBA6ERijaO2kvg=; b=RKy1+i5jfA8Yj4cpbB97Gj/vvg
	IBTMTkMbi9XY6Elte25bSIlGRrS3OviWN72Puqk1VuBEgYrF26TOF0XBcSm/MfBJjvdySehgr1sss
	9lGstCQfO1uxr8w3T15K11IITkU9apS+v/JqF6wvFvAokMxKzqCPH0RKC7z9cMeCUs5/zHaXVOj0Q
	Q6w7WwFX3YT1FAkF8FmJtmHppEIMD8B/iWrIdbzwgAN1IX7i+w+PZmk9OuoJK0AQkerfyXEOTnbkw
	0I1GKg7VDf0tB5ym7ju5cHx4oIgiSnWIy7ozsSvJ/BR+t9XyLS7kDxAGAevaaVIJUKqse9Jgzt6aC
	0woS+d6g==;
Received: from sslproxy01.your-server.de ([78.46.139.224])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xfkuG-000IvC-1f;
	Mon, 21 Dec 2026 22:26:56 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy01.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xfkuF-000GJ1-1u;
	Mon, 21 Dec 2026 22:26:55 +0100
From: Martin <martin@rfdeck.de>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	noliox <noliox@proton.me>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Hans Ulli Kroll <linux@ulli-kroll.de>,
	neo_jou <neo_jou@realtek.com>,
	Kalle Valo <kvalo@kernel.org>,
	Martin Roessler <martin@rfdeck.de>
Subject: [PATCH rtw-next] wifi: rtw88: usb: do not return stale data from a failed register read
Date: Mon, 21 Dec 2026 22:25:00 +0100
Message-ID: <20261221212500.297849-1-martin@rfdeck.de>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28218/Mon Dec 21 07:25:47 2026)

From: Martin Roessler <martin@rfdeck.de>

rtw_usb_read() reads into a slot of the usb_data ring, which
rtw_usb_write() uses as well, and returns the slot whatever
usb_control_msg() returned. If the transfer fails, the caller gets the
value that was last in that slot, usually from an unrelated register
access, and a read-modify-write such as rtw8822b_led_set() writes that
value back to the register. A short read is not reported at all.

Clear the slot before the transfer, as rtw89 does with its vendor request
buffer, and report a short read like a failed one.

Seen on an RTL8812BU in USB 3 mode: after control transfers timed out
with -110 while the LED trigger was active, REG_LED_CFG kept 0x21202222
until the adapter was unplugged; with the LED trigger off it stayed
normal through the same timeouts. This does not explain the REG_LED_CFG
changes discussed in the linked thread, which happen without failed
reads.

Fixes: a82dfd33d123 ("wifi: rtw88: Add common USB chip support")
Link: https://lore.kernel.org/linux-wireless/20261215192515.Horde.Bhikivmhl86LIbo7zkHaOYB@mail.your-server.de/
Signed-off-by: Martin Roessler <martin@rfdeck.de>
---
Tested on an RTL8812BU (2357:0138, USB 3) with kernel 7.0 and this
change backported: 30 minutes of monitor mode unchanged, no new
messages. During a USB hang (-110) every read of REG_LED_CFG and
REG_PAD_CTRL1 returned 0 instead of a stale value, and afterwards
REG_LED_CFG no longer held a foreign value (0x21202222 without the
patch in the same setup).

Errors are still printed only four times per module load, so reads
that fail later stay silent; I left that alone.
---
 drivers/net/wireless/realtek/rtw88/usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index caf0a303f54e..d08247c43cd0 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -87,11 +87,13 @@ static u32 rtw_usb_read(struct rtw_dev *rtwdev, u32 addr, u16 len)
 	spin_unlock_irqrestore(&rtwusb->usb_lock, flags);
 
 	data = &rtwusb->usb_data[idx];
+	/* A failed or short read must not return what the slot held before */
+	*data = 0;
 
 	ret = usb_control_msg(udev, usb_rcvctrlpipe(udev, 0),
 			      RTW_USB_CMD_REQ, RTW_USB_CMD_READ, addr,
 			      RTW_USB_VENQT_CMD_IDX, data, len, 1000);
-	if (ret < 0 && ret != -ENODEV &&
+	if (ret != len && ret != -ENODEV &&
 	    !test_bit(RTW_FLAG_SWITCHING_USB_MODE, rtwdev->flags) &&
 	    count++ < 4)
 		rtw_err(rtwdev, "read register 0x%x failed with %d\n",
-- 
2.43.0

