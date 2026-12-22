Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923503;
	b=d/avjKfjwEDROF7mkOqBaDLBWtTwOYaaN8FT5PtRuEVBp+odpVOExAoHjna38XlKgkn/
	 kiuPEVtYHNQZ0hImmQZZRG/CRYhTGrnuORlFdK6gNb3zKL/dSJaQgwUpj/vZDHqOSSN48
	 YHdwY8gKiVX0LNz9FtFRYIyOGjAcX+nFMryW9j/EYF42k0DAgBu0eiXgRjatYsb6+fDlV
	 tpP5/gd3I7fgcJlaoOT8ypwgbUR9Ff8g36zNkygU0bF94SHFaWv/z35tr/hOntFql9JFs
	 1yvufyBSBaa/ZsxLyGqp90o2a8SE6hUPVK6isn1Q7ATS+rFwAGZSICTt063zLTfjR/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=duD9wC8FkcEWA7dV/jKPD9tyR9pzW3ARfDAlJJhSfnA=;
	b=fyjOJ8FKASH79Q1Guow1aXHo5+cvlC2zgu4PtvVhGwwmgHKJ32RC5znerF1gNfGl+mkZ
	 GtMY0YAaLMoZ4MipYAjQLekNMEqCpRfdT8+HFNJXD3ymf/ot17RfqKze+BYyUfs3OYu2t
	 9b9SuMUwmlI8ALXNfS1unb5XUB+DupwUHdrkR/2jDLkGAWakPThbZ2rK5HPQVGe63E7h8
	 YNj13556IspUR4F9WjefwSgKT8VJdMihklTp1QaNZLtFQZlWbKHoKrMpPPtcOh3daCR6N
	 HupX7VCSiK6NukgvYJ9aBD650SJno8MIShMTioA/0bDBIt99CpqtQhXi68x7h7IySaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgucXFWs;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26813606A336
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 07:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26813606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgucXFWs
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so5830945e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 23:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923501; x=1798528301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=duD9wC8FkcEWA7dV/jKPD9tyR9pzW3ARfDAlJJhSfnA=;
        b=QgucXFWsRNofL2ZdmrfcC3/o/AIGEgpN5Krj+rcGAaFa4efMHhYWxllB0Kaqtdz318
         kYIsOCpL4b6M3sv+WBi0cwHYCXw3NwzCMGjk1Jtfr/DAS4opmWVrpIxkkGVIooBImLR4
         Wmpq+kO8Q8m2rHE3FneCmwzbMlUJEbHM1+oDk1Zew2/hl8EkjhIgR4TkLnxGADD37QZX
         5p7gi9/3cAX8VEBAg5XM0y7PhJWxdur6QtR5zBtaHF6eMc8ORAnAo1Ojq7NP3G4aBQeN
         DZFGqtFTfI1L7pRz1gvs6o1FeDFxTUg25+lOHkDtCQUBrKZHK2tVNnA1nO5XwxjxTAMY
         k4zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923501; x=1798528301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=duD9wC8FkcEWA7dV/jKPD9tyR9pzW3ARfDAlJJhSfnA=;
        b=iD1Tu9My3gTZGyC+VfbQB+iYE+2vaxRYRjeX621yBpF3ElUQCTKJngAZY8GKzsC0cz
         aAnzexuuEnVA8vyPFp5E+KcJiH2RnVfRKt5rc4/iHxgW3YoLFXHvFYkYwHXS/Ad0dzAC
         YTLGmmhYA7MA5b29Jrb3xlHKInm+CX7HCJJPfP8av9Mg5TSZ0X4PwgfDglDZ5c7J9XhE
         mrJuIUZZ4moNHd1Pj2j4mqFwyy/LgWqzI8Z4gKG//JbSP3OboC93Y8yBuV3y+F4Ju+tR
         61MOVelE5jFu+x+owfYs57xdGtJ8RXlOnPjiYwJVNZeEjYSi5IN4XknhKaLhMBD+tQCj
         62HA==
X-Gm-Message-State: AB4q+uEghcWnS7YAsSXX33r8kriNvUKNvWBA1sr1W7dgcvWZ7wyncoNo
	tY3R3cIjb89fjyLsxotkMIc97C6W3iYK4THG/av4vdqunpxz8esWrDuW
X-Gm-Gg: AZFdTZcx7rwshrYJSfIgS6mrJJ6dg4vVhBxbO+NskQkWu1vdrbxdiko5gGuKozsf9KJ
	MK7SX9sOvHcYBCxJprpDM36nJHelkhh1d6MnjDTW1GvDsbVLLwg7JJ9laRz/cxiYxMbF36RQfd/
	JEPyVmje1U8jK3DyMooF2OqhtFVMCE9QBdyh8h2Z7NGk1QAFH2VJDUyBQ+CiB8TXej1CtkqTwJ/
	xaI+B3ke1TVdtAnDBVMEd+mkowXW/LiwMw24DsLy9yLEmiAyIyY8EKZOwmFrN121KqASNXTa+gV
	6/SHkPmkBqM+UuR657H3lxKLp2ly1bGuPURlySxXCXWnDNRZzubgC1M0iER3v8IVVWCddjHXcPY
	N0iPqyBcRs31i8vSqb+uaC6R0UnNg1chxLVuPPPz91YWzvI2zKerE/Uhz0xiKDfByZ6VsIi5m5E
	j9wFdW7EwWEG+8BpglXPM8BQAQpGDm5xeG+rXa4hvxRhA4ERiXKyhwjMh57jcOox0skZLiJxfhD
	gAt0QRhAtft6XHHssiEh+cUDQZ1hWJZZv9mjSQDZR/tSFdhoDjR+QPT55B1bRt+gOPako5B/h3Y
	tkue1lHqF30+CcyWNitIU7iEB9K2+52K8F0BZdDLFDWaoInnqD0h
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdcf8ab589mr17281395e9.11.1797923501444;
        Mon, 21 Dec 2026 23:11:41 -0800 (PST)
Received: from Omama.local ([87.70.5.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm203220455e9.0.2026.12.21.23.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:11:40 -0800 (PST)
From: Jeremy Fareau <jeremy.fareau@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Jeremy Fareau <jeremy.fareau@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next v3] wifi: rtw88: restore the control frame filter after restart in monitor mode
Date: Tue, 22 Dec 2026 09:11:28 +0200
Message-ID: <20261222071128.40670-1-jeremy.fareau@gmail.com>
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
the normal value otherwise. Skip the write when the chip is powered off.

Tested on an RTL8814AU and an RTL8812AU: after a down/up cycle, both
cards receive control frames again.

Fixes: ed51a86b787f ("wifi: rtw88: Enable receiving control frames in monitor mode")
Cc: stable@vger.kernel.org # 7.3.x: a8429ce158ef: wifi: rtw88: restore channel when leaving idle in monitor mode
Signed-off-by: Jeremy Fareau <jeremy.fareau@gmail.com>
---
Hello,

Thank you for your feedback, here is v3 of the patch, updated
according to your comments.

v3:
- Write 0xffff only when the monitor asked for control frames: a monitor
  created without the "control" flag no longer receives them (Luka).
- Remember FIF_CONTROL in a driver flag, RTW_FLAG_FIF_CONTROL, set in
  configure_filter() and checked in config() together with
  IEEE80211_CONF_MONITOR (Ping-Ke).
- With two monitors, removing the one with the control flag now goes
  back to the normal filter, which answers my question on v2.
- Still no second copy of REG_RXFLTMAP1: bf.c remains its only writer.
- Rebased onto rtw-next (f5a117028015).

v2:
- Drop the channel patch (fixed by a8429ce158ef), write the register
  from config() on IEEE80211_CONF_CHANGE_MONITOR, drop rxfltmap1_cur.

Testing (v3): RTL8814AU and RTL8812AU (USB), v7.0 with ed51a86b787f and
a8429ce158ef backported. Monitor with "control otherbss": after a
down/up cycle REG_RXFLTMAP1 stays at 0xffff and both cards receive
control frames. Monitor with "otherbss" only: 0x0400, no control
frames. Two monitors, the one with "control" removed: 0x0400. Station
associated, monitor added then removed: 0x0400 -> 0xffff -> 0x0400.
82 checks passed, details:
https://github.com/jeremyfa55/rtw88-monitor-fixes/blob/main/bench-2026-12-20/RESULTS.md
Not tested: PCI, SDIO, lockdep, and beamforming (config_bfee is NULL
on 8814A and 8812A, so bf.c never runs on these chips).

The diagnosis and the code were written with the help of an AI coding
assistant. The measurements were taken on real hardware.

v2: https://lore.kernel.org/linux-wireless/20261221064618.29704-1-jeremy.fareau@gmail.com/
v1: https://lore.kernel.org/linux-wireless/20261007091225.413-1-jeremy.fareau@gmail.com/

 drivers/net/wireless/realtek/rtw88/mac80211.c | 19 +++++++++++++++++++
 drivers/net/wireless/realtek/rtw88/main.h     |  1 +
 2 files changed, 20 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc5cd..4f80557865fa 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -110,6 +110,19 @@ static int rtw_ops_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 		}
 	}
 
+	/* power_on() resets REG_RXFLTMAP1, and mac80211 skips
+	 * configure_filter() when the filter flags are unchanged, so
+	 * restore the control frame filter here.
+	 */
+	if (changed & IEEE80211_CONF_CHANGE_MONITOR &&
+	    test_bit(RTW_FLAG_POWERON, rtwdev->flags)) {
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
@@ -310,6 +323,12 @@ static void rtw_ops_configure_filter(struct ieee80211_hw *hw,
 
 	rtw_leave_lps_deep(rtwdev);
 
+	/* rtw_ops_config() needs it to tell whether control frames are
+	 * wanted, after the chip has been powered on again
+	 */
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

