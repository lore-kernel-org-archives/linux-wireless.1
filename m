Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213144;
	b=mheAOHol95fgSseb87FyNUuiuNwIcF/wMwjC3kH6nqXUviuegzBfczqoYN+RouLoZ2gl
	 F/fu1ima5KtGkq+LdGNUHJIK5RCrXKvjoDASAPPAA7fkeAF88WBeAGRDm3P1cEyquYx+3
	 DeZue/DPaLbv4EXhsU6G/gv+A3044IixMXvUzimcRoLHPE0232W8eBa+jZU0+8BxRt5oi
	 Sal5XqI5iBFsIOVTC7olGFUjgcY+MiF6ZIRlPZb76V5kxV939nOMWB2tO+N6ZD81FpDg1
	 31W1Oy9SuJ9DVjEmdPWb78l3pmsB+bKTjQuC8GOsEWw7k3kV3XioOWDqlXkhQjBfr9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=SWWZu6p6+wKJZDrcJTkPC8C6jaow1qWCRDiw8ossKh0=;
	b=j3+edS+0kGCOfl7MD53XG4oXSz0W6r6X9D0eGZWepbaTm6oMcPfe+rud4U6K0ql/jO7c
	 2yjO81cTTQdfpjeQlNRfijBedYD7U0UVN06L2xg3FFnK0WinjZ5EnKyiWbZCND1QFfw73
	 qDUgl5AtX8omhOh03i/tYqMsAKRgEk0TKahm2dPtF7E8FrzLUo4JX0YMMCz8hYhK4OXL7
	 TVnHwCJFDQ44KS2svWZJOPlYBfQy80bROq5PO8IOyxFXgRWJ33fGWhQVYodo1tEq1ZGeQ
	 56Zb1QDPr6bA9KI7CWcscf7cS26BDrX6M1TrPcrfNrLZiFPQDazXWn3Uw1ZTFPYc0JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIDz5b8g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D533606A682
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 12:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D533606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIDz5b8g
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1a3374400so10555554e87.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 04:05:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796213142; cv=none;
        d=google.com; s=arc-20260327;
        b=li5ySdyloI6HZhPjtILJsF0qm8vV6akQHJPbmX+g5yW1twWrcggAzMz4TjOoBz1qSN
         C7m7dBYLsEkgogEk67VClPzUlKPafJ/FaUVBhqO0fm9aQ0C3Z/fVnsn4rZGR7gI5EOnX
         57B2U442e8YoY8cjxGQi3IUTg6Szr3UdKMrOiMkur0EDCZCFHTAnCsU3oHb0NPwolp6t
         UA/EcZLjWcTUjGBSXbWrbw1E5CBXzxpTmVFyQOI3An+AYDC22Y5aRA4kwgTArxxMTHyB
         hh9V2gYOgwPGZm7vbOMJdDllZ3B3jg9gpEPvnGrJ9fG3DdxnMFtukllgEykTPHRbc2Bc
         O+GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=SWWZu6p6+wKJZDrcJTkPC8C6jaow1qWCRDiw8ossKh0=;
        fh=hqi+dZZoKmLmWCfPEnE+irhBokPCtdku6xsUrUevjcA=;
        b=bo7yjtF+Irsv7IlOCS5BQvCSVXTVUC6ikF6ED7AF79zQAUsPgC+zp0xeuIBSy/0qAO
         KaJEUGg1aWvSa0V5Xsri8UF0qOgyhOmYOVDrQICjAVJ4ra1p5NbT6QNTWYNi8N7J0i3x
         4UrFxrN4sGBmgs5aY3snTcfger4iXiO8o6mzHoYINW/IeGmSIG/FsAZT3HMJpFrgzzz/
         ihwmea+XS45WWatxxHwC0ip6B/XdIGxIqXlg56e95JCQqM7antO00MeSf8vX2Y8jEJn0
         wC8rpopE2tmzseSlJt1uAVcucJrnnI9ocSROpf92xkq4kwPWC+Oz2XNeTLpg0xfD8UsV
         tGTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213142; x=1796817942; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWWZu6p6+wKJZDrcJTkPC8C6jaow1qWCRDiw8ossKh0=;
        b=SIDz5b8gKq9InUEKYwHCwkk4tcHvEYWA4XvDHJ7ElmGbBSuXfSSmOzU5CaqcbxRW0d
         0VS/Hlas/jrKG5YxKgR8YpuvCxYO1Lf49EVmi5QnQsP+c/zl6gxV2FzapKOFnVlOhi8z
         NDWoTbLnrz3t5uKH6Kh4ghIov0Q4gZ4dALsmYMvuuLdjOxO3Iq0DVPwSCjBxHQ3Pe5VE
         EkEhKnSSt9DdGK0zPfAwDaTz40VYRe81WpWUwKZqOeU4CMwVP7KgWA+bruo7+bLZkKXU
         GSFJUZJZWMPfyaZIvSI72Y5LoJb2IjI73rAcGGWMf9S7ln1ZHBt+2ulGMXvbt/7EDtMH
         V3cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213142; x=1796817942;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SWWZu6p6+wKJZDrcJTkPC8C6jaow1qWCRDiw8ossKh0=;
        b=nA8hGIxeAUOArfUcf07/CYz4cFVHpgt+qblBtRC6OpVCIFlan8U/MKEwrdSiu1WTIQ
         RBqtkghS3eRhOq3hp6bN96nkMmZG8AQBJj6ou6Cfy4hXQg5brgG52yqZtSUouDnbjShM
         M1TYIIqUyQFQcAyjIJB0jn7VZWpZG4EAVk4daArrAwZ/Be7FLu5Ihs2lTLyxbzEK+liv
         /y5/Ih718ySjtDT36uhL9yb2E24WeOkZ7HKcAhcBowLEtbuS4e8Xq4w3bzy3z8ATai2n
         qicbJm8/Ea2ciXEezZR17P+h+daOD10P5v6KeA5kbzaUl/yrKPKtx+u80dokMNKcEHWI
         Ztww==
X-Forwarded-Encrypted: i=1; AL+hErHSmkA2Bvkafs4Z+7slTcRJ8bi3UtYdowC/BiqOPHQWwqCaThgEzGsaGFKL9HfqskWi2j1MNd5jqo21T1OMCQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+iC1xpxdeh2J/R+8t3CQrA6llMW5YSjZiA0I6ifOPvaQS4Ajg3
	szp2gSC9ivCmdXXHZKe9k5oZQtDnY9hw6NYA0rexeJmKf80rg7mnCEsUVOXevBmg4zEptTVJMj+
	yl/Nepn35X4nnJjGDP/8DblDBBTlmEP4=
X-Gm-Gg: AZFdTZeXvllw/20CnRmunYbzGp3Iw7iiKtrIddrV92QFV+y+K+Mixp/s8UTkDNLtCKS
	lc3+n84C6+/yv6HNGzxNEsxOHXx1nmHns2S3wnRMniSpcLHTYQvPuqX5OWHnOUkKluZBf0bjrxp
	3AJbyMe5awPMHkp0UaoM38SQ28rOMHyE2ojd88ccScTXDTaIthc6fiIRr7oTZaUjwDlUPxxmL3Z
	4wRlqPrE4Ud0EdPEcq2QkSZ308BS7IfQmlNaSHZ+EOcmwg3L7w2ATKvVNR0jB4Jcrdw59Exi52P
	Er8m9feK6Svwa+cHqBY/BCVjKbizjfKEs6ucyYSLvFB/KnfyijX6k7TjdAQX3wF9ueda+f1wJyy
	w3/McZdec7ffnThc5dKyqyuBqDigg0C63bSmSB+NRzlBK6zAXlZgU69eNGX6dRtCEgdi0KtrsZR
	wjFP0TdTUoxUj16EGGAVi1TMwA7liXOy1x9tMB9VjJLVtO1NULGr90WNbD83qJt0iqm2uoBzQFR
	2rih6hPNEY8lvt4BH+DyHA=
X-Received: by 2002:a05:6512:23a0:b0:5c1:ace3:1297 with SMTP id
 2adb3069b0e04-5c1bc7f96dbmr12166047e87.30.1796213141573; Wed, 02 Dec 2026
 04:05:41 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 12:05:40 +0000
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 06:04:39 -0600
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 12:05:40 +0000
X-Gm-Features: Aa3M54rKi1lcAZVzSOXEVndxMrvetvYZtyuaD5TTVEwRuNyWFdyfxkXRb1fO29w
Message-ID: <CALa7h7GuK1OD30BieD1LRfy7e2D8kgyE1mhGY6t1LXQ+UYB64Q@mail.gmail.com>
Subject: [PATCH v2 2/2] wifi: rt2x00: prevent TX_STA_FIFO URB resubmission on
 error and teardown
To: stf_xl@wp.pl
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

Two TX_STA_FIFO polling issues remain on URB failure or if a TX queue
fails to drain before rt2x00usb_uninitialize():

1. In rt2800usb_tx_sta_fifo_read_completed(), a non-zero urb_status (such
   as -ENOENT from usb_kill_anchored_urbs() or a bus error on disconnect)
   jumps to stop_reading: and runs the rt2800_txstatus_pending() race
   recheck meant for normal completion.  When TX status is still pending,
   it sets TX_STATUS_READING again and returns true to resubmit the
   failed URB; if usb_submit_urb() then fails (e.g. -EPERM while killing
   anchored URBs), TX_STATUS_READING stays stuck set.

2. In rt2x00usb_uninitialize(), usb_kill_anchored_urbs() runs before
   hrtimer_cancel(&rt2x00dev->txstatus_timer) and cancel_work_sync() on
   txdone_work, allowing txstatus_timer to fire after anchored URBs were
   killed and submit a fresh async TX_STA_FIFO URB.

Clear TX_STATUS_READING and return false directly when urb_status is
non-zero, guard TX_STA_FIFO timer/URB rearming with
DEVICE_STATE_INITIALIZED, and cancel txstatus_timer before
usb_kill_anchored_urbs() as well as after draining txdone_work.

Fixes: f421111b5e69 ("rt2x00: rt2800usb: rework txstatus code")
Fixes: 6232c17438ed ("rt2x00: avoid introducing a USB dependency in
the rt2x00lib module")
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
Changes in v2:
- Split into a separate patch with its own description per Stanislaw
  Gruszka's request.
- Clear TX_STATUS_READING and return false directly when urb_status != 0
  in rt2800usb_tx_sta_fifo_read_completed() instead of jumping into the
  stop_reading: race-window recheck.

Validation:
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks
- W=1 KASAN+LOCKDEP build of rt2800usb.o and rt2x00usb.o:
  0 warnings, 0 errors
- QEMU KVM (v7.4-rc4, KASAN+LOCKDEP) tested both standalone (when Queue 0
  fails to flush) and together with patch 1/2 across sysfs unbind and
  physical USB disconnect: 0 killed-URB resubmissions, 0 warnings,
  0 KASAN, 0 Lockdep.

 drivers/net/wireless/ralink/rt2x00/rt2800usb.c | 16 ++++++++++++----
 drivers/net/wireless/ralink/rt2x00/rt2x00usb.c |  8 +++++++-
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
b/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
index 15de3db..0327785 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
@@ -99,8 +99,8 @@ static bool
rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
 	if (urb_status) {
 		rt2x00_warn(rt2x00dev, "TX status read failed %d\n",
 			    urb_status);
-
-		goto stop_reading;
+		clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
+		return false;
 	}

 	valid = rt2x00_get_field32(tx_status, TX_STA_FIFO_VALID);
@@ -118,7 +118,8 @@ static bool
rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
 	if (rt2800_txstatus_timeout(rt2x00dev))
 		queue_work(rt2x00dev->workqueue, &rt2x00dev->txdone_work);

-	if (rt2800_txstatus_pending(rt2x00dev)) {
+	if (rt2800_txstatus_pending(rt2x00dev) &&
+	    test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags)) {
 		/* Read register after 1 ms */
 		hrtimer_start(&rt2x00dev->txstatus_timer,
 			      TXSTATUS_READ_INTERVAL,
@@ -126,7 +127,6 @@ static bool
rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
 		return false;
 	}

-stop_reading:
 	clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
 	/*
 	 * There is small race window above, between txstatus pending check and
@@ -134,6 +134,7 @@ stop_reading:
 	 * here again if status reading is needed.
 	 */
 	if (rt2800_txstatus_pending(rt2x00dev) &&
+	    test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags) &&
 	    !test_and_set_bit(TX_STATUS_READING, &rt2x00dev->flags))
 		return true;
 	else
@@ -142,6 +143,8 @@ stop_reading:

 static void rt2800usb_async_read_tx_status(struct rt2x00_dev *rt2x00dev)
 {
+	if (!test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags))
+		return;

 	if (test_and_set_bit(TX_STATUS_READING, &rt2x00dev->flags))
 		return;
@@ -164,6 +167,11 @@ static enum hrtimer_restart
rt2800usb_tx_sta_fifo_timeout(struct hrtimer *timer)
 	struct rt2x00_dev *rt2x00dev =
 	    container_of(timer, struct rt2x00_dev, txstatus_timer);

+	if (!test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags)) {
+		clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
+		return HRTIMER_NORESTART;
+	}
+
 	rt2x00usb_register_read_async(rt2x00dev, TX_STA_FIFO,
 				      rt2800usb_tx_sta_fifo_read_completed);

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
b/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
index c9fbc37..8d77cd5 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
@@ -745,10 +745,16 @@ void rt2x00usb_uninitialize(struct rt2x00_dev *rt2x00dev)
 {
 	struct data_queue *queue;

-	usb_kill_anchored_urbs(rt2x00dev->anchor);
+	/*
+	 * Cancel txstatus_timer before killing anchored TX_STA_FIFO URBs so
+	 * the timer cannot submit new URBs afterwards, then cancel again
+	 * after draining txdone_work in case an earlier callback rearmed it.
+	 */
 	hrtimer_cancel(&rt2x00dev->txstatus_timer);
+	usb_kill_anchored_urbs(rt2x00dev->anchor);
 	cancel_work_sync(&rt2x00dev->rxdone_work);
 	cancel_work_sync(&rt2x00dev->txdone_work);
+	hrtimer_cancel(&rt2x00dev->txstatus_timer);

 	queue_for_each(rt2x00dev, queue)
 		rt2x00usb_free_entries(queue);
-- 
2.43.0
