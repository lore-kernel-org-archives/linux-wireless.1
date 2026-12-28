Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460436;
	b=StcCz3Nf3xMw+CuFDEvFf3mTQI+MtUotxs4FogmEmvrB2mIpiO9CQ9qreoW1i1f08W8q
	 dMLaqjcqX+S6DBN8vlrEhPni9MHvZwekAfTCQMA9I+uhF8xYpH0n9SNtVNvna1vMzwKfK
	 BSQY0BNMoAx9+rxxmXof3bEWxXgPYAAJhbr8EtViIuNyCC/iMB9K098TlUe/fDsFrh1jW
	 ZhUllTWdvSlFdlD2s0/TBzwEwgZB3Ieu6Ku7NiwvPVP6aEeaKjNtgkI9DUvGxgjrU1VKC
	 HatU7/7Bg/GZXFmEuD4rPqCtPRlsxTXWBz+5pfYeJ2qbN7H4wrpu9hOGfiCzJjKG/0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OXRMYH2tWAZf3tVBhBYkGivv+K6zJtEhChXI34kxwKQ=;
	b=Ais4T+IjAr8XgHbcG0PAtnfDedL63G0XEV1+Na9dm12CgXLsFoXVUd7018k4fdxsIJWl
	 z/e3bjECAAMTjz9HQzrV6+MUz1jXd+pLUnJ7yIDvk/avK639jpPqDpYWpP56YRJV+rdCT
	 +t7Y+1Wr+JVXs+dhJJZMIpz4MgsdkiIViwZg7gfRAFURXT5VRsz22hgUCZAXdlxj557gj
	 mWPDyOv8FsuBL3GV41VQrrhVUAjIKF9W3u9TJx7BJxaVrmm1eV0kNUOi4Uxic6h1lrbkZ
	 sX9NeWwkwRmx+3hPx5qw9VidX2GLdSdu9+XG5di9DKxgmPZRPrIEC3EDntScX6fouIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYzKAMI5;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A1F606A682
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 12:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A1F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYzKAMI5
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so36837875e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 04:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460434; x=1799065234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXRMYH2tWAZf3tVBhBYkGivv+K6zJtEhChXI34kxwKQ=;
        b=KYzKAMI5kaamwcndj9Mvpk0IchWhPR+I5zZK9zcvCy5lx66awXnTHb0kYGa1gVe1YA
         9ae1ZAQyYZAm6T0HGsGTOkOOHD0V2mqa6gEFGp4kOFx3erD6MrxRjo46Kzzu3AK5k0E5
         eGLBHB7r1kQrqWFc/cE65auhda7m4qkpdHp4g/JWTAS5VYXASY2d0H9tdqDwnY58CpGV
         Ys+Y5afizBX+HsgRKjRoz7FFUetYlmMp3fnfAYoQIjFLHs2VEDMXMtsF9N4TTyOQxdBX
         IcKTW/E35xJdu5vVfVvu6/kllU3ion9LrNyctqdeGPwZ3ePVSFuvuWZaGIg0rK8H0No8
         Tbig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460434; x=1799065234;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXRMYH2tWAZf3tVBhBYkGivv+K6zJtEhChXI34kxwKQ=;
        b=sE7/jJJ2YLOOjfBpTbHGGzDjVhS+3rdA4e3E/D+6xAvzWD4KtJNmKdFXvL41982x1u
         3SP0baA6e7SbIUEHJV2rcS6x9TYIRl9DIUOwLr/9gYOZ4WCScTxsyTQlwfoTIPupLgK/
         eL46gQ+MHivK8QH2dOuPD8x5unVKTyn4wEJSTwFrTSi266VuJjnEjGYYGoNPJzYcGAXk
         2nyvXsALqxwJnvzYhAM4351IsECe30c5TBy3IEevdse8PNGJWhSaaEXv9J/Y5z7pfIRw
         hafYUgksQ+OcWxjzDW37j2rA6Z4GcncQefk/9XMH94MGO6LdYnPntnRKShNx0gckozoD
         l2Uw==
X-Gm-Message-State: AB4q+uFNBh48wWGFS+2HdfyotdYW9ZovYRCuHBdvC3OL1/Px2Xp80Owh
	UB6SK9f9oJW0MiiGnDd2WFcW/Sjh2zWnlfjuv5qaN7PBAgqb0n9sOrfc
X-Gm-Gg: AZFdTZeoAszvqNJeJ0y7B6l50mPQxbuf5vk7ARqpR1piPgm28Z3AGuBkf1T6bfDXBm/
	vJs2GuHi6oYbYhIcDOWcuyfmT19Ct92t1caKia5cS89nW98BHz2zxYHsQcqWLEhJJy8YUJoLp71
	ejbcuvI8RzK2tpTnJU8OhKl6CBG/s0YKTwUFVY+me4GhyeplINS4y5QSRrQSjdDLVF9jEDYoZ+e
	HpQ4W0gsUcNx9TnZcgq5rh5YD30OIG8MhKITvEzHur/yvt9RrZ8oZutrmeF7DY7XO2Ue5QfPOKM
	Wz4E/mWdiubccs4FjwNTEOIN166z8xY5Z1BeT1sgSL+0kgVsLbEa7rRmx+c8O0WXHiGpRloonBv
	oA0zfGJN/KYUk3gl0nVkYZqyiXvKMX0c6C3syf+SLLlFfd3AHGWr+Cw9HlVqzFiCAqI9cp92Xhj
	umnFphbjLvUpyw+R9qpNSiRE/QX0RbMYtJk3FEBnZ4zgZSlY5wF+vHN5tRpfKtWj5PhPFm+SzQi
	Pu4W5DtuRPzu77LTTPuQWTaO+qDHe0M61xbh1UskDuuHmG0nVJshBwe5tSRi1ucLZ4h1Uitt+M7
	ocYnoLv3u1rSZURsBE3EaCBp69kB0ZZeSDicz3UURRMl1k0cjp7Eg0kT5mY20IKFZZ4ZjrlS
X-Received: by 2002:a05:600c:1381:b0:4bf:3b66:7039 with SMTP id 5b1f17b1804b1-4bf3b6671a1mr15794735e9.10.1798460434284;
        Mon, 28 Dec 2026 04:20:34 -0800 (PST)
Received: from Omama.local ([87.70.5.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm708220485e9.12.2026.12.28.04.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:20:33 -0800 (PST)
From: Jeremy Fareau <jeremy.fareau@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Jeremy Fareau <jeremy.fareau@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next v4] wifi: rtw88: restore the control frame filter after restart in monitor mode
Date: Mon, 28 Dec 2026 14:20:27 +0200
Message-ID: <20261228122027.110673-1-jeremy.fareau@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In monitor mode, after an interface down/up cycle, the card does not
receive any control frame anymore: no RTS, no CTS and no ACK.

This happens because REG_RXFLTMAP1, the register that filters these
frames, is reset to the chip default when the chip is powered back on.
mac80211 does not call configure_filter() again, because from its point
of view nothing has changed.

Remember in configure_filter() whether control frames were requested.
Write REG_RXFLTMAP1 when monitor mode is enabled and control frames
were requested, to let all control frames through, and set it back to
the normal value otherwise.

Tested on an RTL8814AU and an RTL8812AU: after a down/up cycle, both
cards receive control frames again.

Fixes: ed51a86b787f ("wifi: rtw88: Enable receiving control frames in monitor mode")
Cc: stable@vger.kernel.org # 7.3.x: a8429ce158ef: wifi: rtw88: restore channel when leaving idle in monitor mode
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Jeremy Fareau <jeremy.fareau@gmail.com>
---
Hello,

Thank you for the review, here is v4 of the patch.

v4:
- Drop both comments (Ping-Ke).
- Drop the RTW_FLAG_POWERON check (Ping-Ke). config() can be called with
  the chip powered off, when the last monitor is removed while a station
  is idle, but configure_filter() already writes the same register just
  before in that case.
- Keep the Reviewed-by from Luka: the rest of the code is unchanged.

v3:
- Write 0xffff only when the monitor asked for control frames (Luka),
  remember FIF_CONTROL in RTW_FLAG_FIF_CONTROL (Ping-Ke).

v2:
- Drop the channel patch (fixed by a8429ce158ef), write the register
  from config() on IEEE80211_CONF_CHANGE_MONITOR, drop rxfltmap1_cur.

Testing (v4): RTL8814AU and RTL8812AU (USB), v7.0 with ed51a86b787f and
a8429ce158ef backported. Monitor with "control otherbss": after a
down/up cycle REG_RXFLTMAP1 stays at 0xffff and both cards receive
control frames. Monitor with "otherbss" only: 0x0400, no control
frames. Last monitor removed while a station is idle (chip powered off):
no register access error on either card. Station associated, monitor
added then removed: 0x0400 -> 0xffff -> 0x0400.
Not tested: PCI, SDIO, lockdep, and beamforming (config_bfee is NULL
on 8814A and 8812A, so bf.c never runs on these chips).

The diagnosis and the code were written with the help of an AI coding
assistant. The measurements were taken on real hardware.

v3: https://lore.kernel.org/linux-wireless/20261222071128.40670-1-jeremy.fareau@gmail.com/
v2: https://lore.kernel.org/linux-wireless/20261221064618.29704-1-jeremy.fareau@gmail.com/
v1: https://lore.kernel.org/linux-wireless/20261007091225.413-1-jeremy.fareau@gmail.com/

 drivers/net/wireless/realtek/rtw88/mac80211.c | 11 +++++++++++
 drivers/net/wireless/realtek/rtw88/main.h     |  1 +
 2 files changed, 12 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc5cd..5a3e0e3ec44d 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -110,6 +110,14 @@ static int rtw_ops_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 		}
 	}
 
+	if (changed & IEEE80211_CONF_CHANGE_MONITOR) {
+		if (hw->conf.flags & IEEE80211_CONF_MONITOR &&
+		    test_bit(RTW_FLAG_FIF_CONTROL, rtwdev->flags))
+			rtw_write16(rtwdev, REG_RXFLTMAP1, 0xffff);
+		else
+			rtw_write16(rtwdev, REG_RXFLTMAP1, rtwdev->hal.rxfltmap1);
+	}
+
 	if ((changed & IEEE80211_CONF_CHANGE_IDLE) &&
 	    (hw->conf.flags & IEEE80211_CONF_IDLE) &&
 	    !test_bit(RTW_FLAG_SCANNING, rtwdev->flags))
@@ -310,6 +318,9 @@ static void rtw_ops_configure_filter(struct ieee80211_hw *hw,
 
 	rtw_leave_lps_deep(rtwdev);
 
+	assign_bit(RTW_FLAG_FIF_CONTROL, rtwdev->flags,
+		   *new_flags & FIF_CONTROL);
+
 	if (changed_flags & FIF_CONTROL) {
 		if (*new_flags & FIF_CONTROL)
 			rtw_write16(rtwdev, REG_RXFLTMAP1, 0xffff);
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd76..7d6a03c67493 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -379,6 +379,7 @@ enum rtw_flags {
 	RTW_FLAG_RESTART_TRIGGERING,
 	RTW_FLAG_FORCE_LOWEST_RATE,
 	RTW_FLAG_SWITCHING_USB_MODE,
+	RTW_FLAG_FIF_CONTROL,
 
 	NUM_OF_RTW_FLAGS,
 };
-- 
2.56.1

