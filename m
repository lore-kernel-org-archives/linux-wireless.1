Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975260;
	b=Y4zvynf6x7YUf6Y3z5mLXkZX2dB1w6lEQt5+A0Eb2WM0VbGzU24WSj47Pj13zN5zTyIi
	 LqmbWtt97AMUuofvVO/1cToY/yTmhKAuXmkJ6BL2UNRShZflcp6yFZMVYh4y33RyjwGbm
	 yi/E16PQik2miUJ5MI0DXF7jXavwD+Y41tLudMr/uyNxTcSao9lgoUEL88rAkpdUTCrlA
	 uoFmMsRj6EbYia4VgXZ3CExiPvMVh8YnOqP+4zaUMK31IQOTU064cRdVROnIz81uzXWCc
	 t3SCixfBWVlf81GSKGFnt48QqMTg+tyzQeYPkDBLLXTg3PZ7RHiDzAfURNCZgP7olVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e4soHaPK0OeKXSjPmjvVQaxsXbBizfLfOC89ejHj9Y8=;
	b=o5QSbUMjZSm31xAE9yoAgtzakaA0i6AOxiRoXxqfOJYnHhaIGcDTksgXIln+p2qz+3g8
	 jQGTJKx18XjstS2e0PClo4OqzJ1+sZBiQRKUwQj/kB2Tbq9BhGZ6petyDKxCuP3OH/IM9
	 yxlCni8IIcgLyveayVz2G76lTrezCByz2MbKyw3TrdSmh+/lGrw+2NzwWxzX7fKsU8Ye1
	 ekY6SWuvSZXS7FWFouKUybXhaMXIl481PxCYYJM2E+3/43+XLRAGzEauuLR0xnTtbL90R
	 iKN9NwDlHiJVVxzRGiHQvkpMUHMCkVhE1kTcTV59piXUYczoJiuKBYuRHPq1voQaJGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1Zlr20R;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390F9606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 390F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1Zlr20R
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso229224a91.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797975259; x=1798580059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4soHaPK0OeKXSjPmjvVQaxsXbBizfLfOC89ejHj9Y8=;
        b=C1Zlr20RWM/d0li5M8Bp3pw1nMaGtkckVuQpDo6GvTKuxoMBbe++U9pyH6RiB9aIM8
         kb2WXRSIDTyngpXSlQLG0o4ILY1RHcB5CM++X8701JX0g8Yrqa9uJx3aeuKVPc1FIb2r
         jbkQbg1NO04y2l3NKRce/eit/CB0lRHcZ7D1kWFP7Iwu/szezn7CGa5CIyMri3etFS9g
         u8kD3NmNqXx+y0V+ll8//oUFtbx/o65Fb7O9c33+yUb3ZQcZbB5ejVBcfSnZwM5eh6fY
         k08f0Ix8j66xMfnn4JLXnafgGqnBQJPYZlGf4RXwo3yETSILH6Mu6vYfluOdrE0P3iob
         pvAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975259; x=1798580059;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4soHaPK0OeKXSjPmjvVQaxsXbBizfLfOC89ejHj9Y8=;
        b=wzOqW95BSr4F7/O0RYbyCMJLhEZ9LyBsNGGrD6iX7brYRXcYyGrSh6LKQnmjTnNbPk
         PMNnlgiy8EYoldf9Fijsq75S9XhhMFcMAk/t/pYUyCHLucH7WUuDBfrHPQD0zWPTA6w/
         27CfnGm8KAWbNsSkZkz4raiElagvuiv8XYSlGXMnHoQ8eveU5uYJ5MbZ2DtjKNCuKOnD
         cfIwXVhGWGcdOpkFBY/LBwMAmtE57URaz8ESuze/aX3LtbSYuDbu4tvNq5ScxOy3YFSU
         bJKdOuNwgD0MKheFvuFbb/nqXLtR5rGY6k5y0yi15p3AdaCp546pJajdzoQ7kQI+jJIa
         ikUA==
X-Forwarded-Encrypted: i=1; AL+hErGN/dZippstY9L1uX7LSzuoTf3M/E48YVO4ztvYu1Kl/NjShr570ZAA8/2A+NBdFaJ9Zl38n3MHj7YUqTkTcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzW1nINCeh3tZSwqWkMT2fJW7xLXqPO8DG2YU4SSKl1BJ9xIZl
	PiIUQFx+nF+X5+EsDHm0elvxQoQ1s0NfFVdyYXKPP3Isv3ZYz2SBXbMC
X-Gm-Gg: AZFdTZdjQ1FbZVb5BYGM509tCDgKAYF1/tcg+48jZJNj0uyPTGLX5X6qITbm1bPpCk+
	W78xLAclY+bFe4l7yHsN2Ue1rbH0KhZFGQxBAdeebyRsngmOefZQqxpjIPuxwwBTPyoQaIywos5
	5QIDO+ypkj1cRixxiqy8A1MAjhllwv6xsk3j3+Yb+Gr6F4yM3MgATT8WVgqs/ELK2Xkg4wwmDbx
	s9zzUbiNiKsdjwH9SDFIFR9fxeuiXBbVpHjca5njc62qSkRwiNWkE5ApySF7FgjQ8qzl0FcCHJl
	34sdxj8D0C/ZTd34POvVTYsp52pfLz/0qSGcUYlbjHAQYzDVnd+mNt1ikJ6eiie+rqzyrSblTJy
	2d96s5qdMsc9HlJmUTekYuEuPABdp+vORVENOU4Ic15V9qQgs2Q23DZLJJoQY85mgmGUPOHrVn9
	7I7rYW7wnn7Ddasy4qpS5IW0hsoUFNMi85+n8OKCpCOSWKk5KqUt14tFJl6/ec2nKeeYONla5hh
	Ao46NHTLuM2SWKBYqtrPdJN+2ql/+n0ff6cEh03SyMctk2UtVLBMZ+nt7cmAXzwWifkVgk6I1X0
	3bkgrZFXJFvvqswq7nBo4eknYDq0+Ref8C/zhcfsChTW2TKXQp/mzcuuxjJdzg1HOf8FcjtJRyq
	uKq2zh8KzuhUbmKTEusWmTdYMJCusNXU=
X-Received: by 2002:a17:90b:4b85:b0:3b9:740e:bef5 with SMTP id 98e67ed59e1d1-3bbbb4a1e31mr3393294a91.49.1797975259030;
        Tue, 22 Dec 2026 13:34:19 -0800 (PST)
Received: from localhost.localdomain ([211.248.184.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b2d0sm8715452b3a.15.2026.12.22.13.34.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 13:34:18 -0800 (PST)
From: Gwanyoung An <agy0304@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtw88: usb: fix VO/VI TX failures on RTL8822BU in USB 3 mode
Date: Wed, 23 Dec 2026 06:33:45 +0900
Message-ID: <20261222213345.49155-1-agy0304@gmail.com>
X-Mailer: git-send-email 2.49.0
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

In USB 3 mode, best-effort traffic close to link capacity makes transfers
on the VO/VI bulk OUT endpoint of RTL8822BU fail with -EPROTO. The
endpoint then stays halted, so EF traffic and EAPOL frames are lost until
the driver is reloaded, while best-effort traffic keeps working.

When one endpoint has filled the shared TX pages of the chip and its next
transfer is held back, transfers on another endpoint have to wait too. By
default this does not work in USB 3 mode: the xHCI trace shows up to five
USB Transaction Errors in a row, and the transfer fails after about
0.45 ms. In USB 2 mode such transfers do not fail.

Realtek's driver sets bit 4 of register 0xFE5B before it powers on the
MAC, if the chip is in USB 3 mode. With the bit set, these transfers wait
and complete at the first attempt, without a transaction error. rtw88 does
not set it, and the register reads 0x00. Set the bit in rtw_usb_setup(),
which runs right before rtw_mac_power_on().

I found no description of the bit. Realtek's header calls the register
REG_USB_DMA_AGG_TO, a name that older chips use for an RX aggregation
timeout, so RX was measured as well. The bit was switched on and off
between runs of 4 seconds, at SuperSpeed in station mode on 5 GHz:

                                    bit 4 off     bit 4 on
  BE load, failed VO/VI transfers   79 / 320      0 / 320
  EF load, failed BE transfers      125 / 1345    0 / 1366
  slowest VO/VI transfer (BE load)  0.8 ms        25.5 ms
  TX throughput                     17.4 MB/s     17.3 MB/s
  RX throughput                     26.9 MB/s     27.3 MB/s
  bytes per RX URB                  20439         20471

Only RTL8822B is changed, because it is the only chip this was tested on.

Claude Code (Claude Opus 5.6) was used to find the cause, to write this
patch and its changelog, and to run the tests.

Fixes: 315c23a64e99 ("wifi: rtw88: usb: Support USB 3 with RTL8822CU/RTL8822BU")
Link: https://github.com/lwfinger/rtw88/issues/473
Signed-off-by: Gwanyoung An <agy0304@gmail.com>
---
The numbers above are from the in-tree driver of Ubuntu kernel 7.0.0-48,
with test code to switch the bit and to recover a halted endpoint.

I also ran rtw-next at f5a117028015, built for that kernel, without and
with exactly this patch. Adapter: ipTIME A3000UA (0bda:b812, firmware
30.20.0) in USB 3 mode, 5 GHz, 60 seconds of TCP upload at about 16 MB/s:

                                    without       with this patch
  EF ping replies during upload     3 / 40        39 / 40
  EF ping replies after upload      0 / 40        40 / 40
  failed VO/VI transfers            81            0

Bitterblue reported a USB 3 problem of RTL8812BU in [1] that also happens
with Realtek's driver. This looks like a different one: there,
REG_TXDMA_STATUS became 5 and more public pages were free than exist. Here,
REG_TXDMA_STATUS stayed 0 and the page count stayed in range, read twice
per second during the failures. A 60 second download at about 20 MB/s
worked with and without this patch. I have not seen [1] on this adapter,
so I don't know if this patch changes anything there.

Suspend has not been tested.

Could Realtek confirm what the bit does, and whether RTL8821C and RTL8822C
need it too? Realtek's drivers set it for them as well.

[1] https://lore.kernel.org/linux-wireless/b69f6496-dc12-4662-84ac-aa62d0ceac3f@gmail.com/

 drivers/net/wireless/realtek/rtw88/reg.h | 1 +
 drivers/net/wireless/realtek/rtw88/usb.c | 7 ++++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index fc717ff..636af1e 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -986,6 +986,7 @@
 #define REG_USB2_PHY_CMD	0xfe42
 #define BIT_USB2_PHY_CMD_TRG	0x81
 #define REG_USB_HRPWM	0xfe58
+#define REG_USB_DMA_AGG_TO	0xfe5b
 #define REG_USB3_PHY_ADR	0xff0c
 #define REG_USB3_PHY_DAT_L	0xff0d
 #define REG_USB3_PHY_DAT_H	0xff0e
diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index caf0a30..bae7eec 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -910,7 +910,12 @@ static int rtw_usb_alloc_rx_bufs(struct rtw_usb *rtwusb)
 
 static int rtw_usb_setup(struct rtw_dev *rtwdev)
 {
-	/* empty function for rtw_hci_ops */
+	struct rtw_usb *rtwusb = rtw_get_usb_priv(rtwdev);
+
+	if (rtwdev->chip->id == RTW_CHIP_TYPE_8822B &&
+	    rtwusb->udev->speed == USB_SPEED_SUPER)
+		rtw_write8_set(rtwdev, REG_USB_DMA_AGG_TO, BIT(4));
+
 	return 0;
 }
 

base-commit: f5a117028015ec3f135673e3c2584df4a1c9a238
