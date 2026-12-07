Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646606;
	b=UxHcjbMRTsZ5PGb6vjVSELce8IcrvAN3VdI0EbDNG3ailNI4ZWXZnXKqHKQumGc3/2kI
	 WH5uJyQ3vipMY+YdCk8KyMXo+TcRaWenWKi0zYNp3mW+c/KgDOBItmueNlNc68jS1Twzn
	 8qSpTzIoeBqsa3FI9bRJ3iSkUp7nXFygNIiU2LbCK21ZhtIq9sXJvmRniuih3JwYco02n
	 lmlTfbIBkFLyuT3VHk/kmmxI9DzAVu0DJqb2+ITGLQNnwSDbOYCXKC1LNIT5E+yGQT9nu
	 5uaR2AK1zmC26wKw/5LB18NFP0XKHVhaQnDRpHXiaUSKb+Zq9BDtPE0x8t1hxX27WXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OrgVth9I03E1Yaw2bKOOv9i3PWHGnWZe1OsRHrZ/yqA=;
	b=2uJuvQTiGZpLK3GrncH0HeibFVXa1VIi2mMbqV/H/yrJEXsVhcAeJgf9u0fKxlUyj3z+
	 I2bfrQrQwsk6wwq4KKz8ISPuuZmVjkDZnAAV/IQAxOMb/UanNYGxaxoZ8c6r7lHJCWRqT
	 5gDR3Tm4GGtvPawfRn7tIvrWYiJ56tdeT3NZnaBJfiXKUB6fv6Wda+HOV8RBkOi71m4Mx
	 Mg97PLgOs8sVF/jBMUqCE3E/7LArFQW5/QxyUZX+Le2kCKVSr4KZ30Szt3ZyCkjg4hr7O
	 vDBQQuN8Kh/MPQxjPOnbr46Nl0MJ1goldFu/p1SfiB+W7XfSCw+1QTn4X8SHLyyL/sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9Mpl9lG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1C5606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 12:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9Mpl9lG
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b03333f826so1789131fa.2
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 04:30:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796646604; cv=none;
        d=google.com; s=arc-20260327;
        b=Dxd3hVyj5/SucAZrmM68W7vVGo/lI67O8lcmZlSVsfSUpW5UFlqT72ZQwL3ds9YfCh
         aq5N+bFSyIAOLKscxReRwdIJqCPfXDMCoRx2Ub7xTXxNnEMHG6VRnB+PKX8XnlLtPZr6
         URh+LXrw50wg+p6OlnJorKDu2F+FKE7cK3MtUNYXgC5/Ftxm46+e9vM8nQ8SykuitX69
         gTFzh0bozXgYTOQu5riNOOytSxXqh3VdMs70oCfso3eV2TXylp16xt0XAvgTFfGgJzGW
         0w04g5f9qO0ivaBntOC+RDrCiq+9r/41UDHwxGMa/RsFHZFDp1b1WrHegYcdm/I7/Sje
         BcoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OrgVth9I03E1Yaw2bKOOv9i3PWHGnWZe1OsRHrZ/yqA=;
        fh=T+ndyZ4GM2T37uCcmo+DAHE0cIiOCcgle/00nwqVFWE=;
        b=XT1e9IQKH8Dvgf3vhhUb3BEc7ucYQs0ly8RnsLpsAmWAjelUPN/VX9LvLfedhZiqqD
         Vq/fnNOvaYOJbLLHu6F/eQ7wZfqdU7mtFE4J4TtzzuYd8XoBHVgunDuE06pTRRUh/6RV
         TmoAvtzZr5gToqtVNd85VI51rtUZqJTxPs91nU/nPlsMTAXRFCbT0iF/k8I8KSHCr9yD
         1kJPmx02zT/h/ZnksGwREblkgw7gsYesIizHOf04xofEMbORp/2wA2Tk+BFmHy9oNi1E
         HI41aEZoPfEiRrqREosWfqQJgi9sbQHTcM4sqsQf7+8cYFhSt4aqi4rD4sRNXemtnD+P
         gjJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646604; x=1797251404; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OrgVth9I03E1Yaw2bKOOv9i3PWHGnWZe1OsRHrZ/yqA=;
        b=S9Mpl9lGpnaJOBWljTsnb93eKaAuwWPBtB6su5ISVOiRkFjkcO789dBpJ3yWM5tnLY
         rHS6vbdh1cNqeU9dK54p59G26Sdwq80kTQM37mnB+mfQBkwdwjay04rHlzCfSoVscuXT
         CgV4prsd5VfuYpxLE090TlblSWuKtrJNqdzHEv29KcDoSCloYaz9HMRU8ikTeQkGh7yd
         oD+ed/xbcwfwClvXeg94ZLjLJgz9lT1gsPdKqRpmo0JMKKviTflBzGMzxI5OXnKyMjnN
         Dx6fqwU6JSGpMWTvzOP9uZqXbUi16v561axK5ws/1QZNHcmo8L5SGR3KWtm0TUrnquai
         2qNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646604; x=1797251404;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OrgVth9I03E1Yaw2bKOOv9i3PWHGnWZe1OsRHrZ/yqA=;
        b=BYQt2tmOL4prBOXEnVhEIfAqvJ5S50etIPMAFS5YFBVS/jqBpAB1uHp2bGup8DcoNr
         xPXSeAx2mW6aPWN6QVisxJgkaAfPuYTOTGDwkkapD7fuOuw98NbCvWCwxnRK8RxaHV8c
         5Q7T0AknpadgEcsVY92041auoGCLJjjkPwSPjfGotyK3nlo6J3GapnmBytOS67J6t4it
         nPpc93hASttm8D1qxybAvTdKy1tuhoW+m67wTwEcQwumABWS1W3w421TXbyQrjQlZeQ/
         Xt09bGFlbotHWDj4fWllf7LUyiCbwoCyfgde2P5xBPHofDDS0gtrBPh6l2zIzkzfPGwL
         ld+w==
X-Forwarded-Encrypted: i=1; AL+hErG2epdsWWzUHUuQ4J4cY+XsY/38saxwVSuYEuZB2JMNq+uA1T0QaD+sCxnaBrikYP5y2jIqsR+yqNPV95gHbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvkFNXejwYhAV1tgFKw/U3+69Kb86Ym4l3Ycy+2OvwuUg+sDKY
	MIntzWomXK3jVA1+Z878mviRv8dfmhW7PZ6Z3VjwmPVgkHLi0zIfULW/thAlzt3v/Buj7pFJla4
	hR2h3rhkSmXnIKLBwsHx65YrWTHGx0WA=
X-Gm-Gg: AZFdTZeN73V5w9J3LNHLC9z9ZAq1Hkn3gPXYYMgUQSIv95LEgeLEyJizTGsRzOLEOid
	gz32mnVoFNVBcc+SIthIzpMlMdZMl7yUDUA156hGgpyxubL4madrkI4gzKCxWTPbpdzHItD5xqi
	8D3lgWQxHZ4uZBpOsNhNWyqQYW7aBhcxrNcbXZ1Uv06tNi2JSSqtWlxXNsMCGG44tYPX+4pNEkC
	JfAzp07JmdKRjNlqx2uZ0luvLIPybycGt2c/aJjk8DzaqNcvzV9AOVXZ4JWpvUf5a2+a8XeMp2g
	IrmDpoCa8jaKXJfuafqrDgTMaG0aGi/rS6VMBQ89OpCGBVtdvUfEwXI5D1cCRDARP1SNo4N9MAB
	JRcHS51EkgGl0UPbyGS6qAXVqnougIaBnxQH9BrW7zsyuKmtpfNNQrW1BdVar2OEzEXpoSVdrcH
	W6F8tahulVni2EjXdTJyQvn0d6yiRlL2XMvx/YzxDi4Pr3SJkyPy0KiwqfidvZ6A7gW1x6TGoHX
	+kWTHNOhnpRA/Khu5HVfw==
X-Received: by 2002:a05:651c:e0cc:10b0:3b0:10d3:25f9 with SMTP id
 38308e7fff4ca-3b010d32c78mr9495991fa.26.1796646603583; Mon, 07 Dec 2026
 04:30:03 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204060647.476-1-luob87709@gmail.com> <20261204060647.476-3-luob87709@gmail.com>
 <axZnjS9WbQ_JSZM_@wp.pl>
In-Reply-To: <axZnjS9WbQ_JSZM_@wp.pl>
From: bin luo <luob87709@gmail.com>
Date: Mon, 7 Dec 2026 20:29:51 +0800
X-Gm-Features: Aa3M54qbTK8V0a5033YrwpAMLAonppIe2N9QZkPfaiufgBO97heIpOA1WPYVjqA
Message-ID: <CALa7h7HR_3ZgoNDZut1xQDENpVA0ex_OC5EUBkU8hv7ArETRNQ@mail.gmail.com>
Subject: Re: [PATCH wireless v3 2/2] wifi: rt2x00: prevent TX_STA_FIFO URB
 resubmission on error and teardown
To: stf_xl@wp.pl
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 09:00:13AM +0100, Stanislaw Gruszka wrote:
> FWICT all this is not true, because either
> rt2800_txstatus_pending(rt2x00dev) is false or we get error from USB
> layer (or device itself after disabling TX/RX).
>
> At this point, I would only consider the patches as valid/needed, if
> I get reproducer for the problem. I understand race conditions could
> be not easy reproducible, but I guess you can ask AI for places where
> artificial delays can be put to trigger the issue.

Here is the reproducer and the results on unpatched v7.4-rc4.

Both conditions happen on driver unbind (not physical USB unplug):
if a TX frame does not get a valid TX_STA_FIFO status before flush
times out ("Queue 0 failed to flush"), rt2800_txstatus_pending() stays
true; and because the USB device is still attached during sysfs unbind,
USB submissions after usb_kill_anchored_urbs() still succeed.

Test setup (QEMU KVM, v7.4-rc4):
- Kernel config: CONFIG_RT2800USB=y, CONFIG_USB_DUMMY_HCD=y,
  CONFIG_USB_RAW_GADGET=y, CONFIG_KASAN=y, CONFIG_KPROBES=y.
- Userspace harness binds /dev/raw-gadget to dummy_udc / dummy_udc.0
  (high speed), emulating an RT2870 USB device (07b8:2870) with bulk
  IN 0x81, bulk OUT 0x02, a minimal 512-byte EEPROM (MAC
  02:11:22:33:44:55, EEPROM_NIC_CONF0=0x0112), and a dummy
  /lib/firmware/rt2870.bin.
- The EP0 handler answers USB_MULTI_READ on TX_STA_FIFO (0x1718) with
  0x00000000 (TX_STA_FIFO_VALID=0) after sleeping fifo_delay_ms.
- Trigger steps:
  1) Wait for wlan0, set NL80211_IFTYPE_MONITOR, set IFF_UP.
  2) Send one 48-byte radiotap + 802.11 Probe Request via AF_PACKET.
  3) Wait for 1 bulk OUT TX URB and at least 1 TX_STA_FIFO EP0 read.
  4) Write the USB interface ID (e.g. 1-1:1.0) to
     /sys/bus/usb/drivers/rt2800usb/unbind.

1) Issue 1 without any artificial kernel delays (fifo_delay_ms=8):

Kprobes on rt2x00usb_uninitialize, usb_kill_anchored_urbs,
rt2800usb_tx_sta_fifo_read_completed (entry/ret), and
rt2800_txstatus_pending (ret) trace on unpatched v7.4-rc4:

  4.211904: rt2x00usb_uninitialize() enter
  4.211914: usb_kill_anchored_urbs() enter
  4.211992: rt2800usb_tx_sta_fifo_read_completed(
              urb_status=-2 (-ENOENT), tx_status=0x0)
  4.212024: rt2800_txstatus_pending() -> 1
  4.212025: rt2800usb_tx_sta_fifo_read_completed() -> 1 (true)
  4.212138: usb_kill_anchored_urbs() return

On -ENOENT from usb_kill_anchored_urbs(), the callback jumps to
stop_reading:, sees rt2800_txstatus_pending() == 1, sets
TX_STATUS_READING again, and returns true to resubmit the killed URB;
usb_submit_urb() then fails with -EPERM.

2) Issue 2 with two artificial delays (fifo_delay_ms=120):

Only two delays are added on unpatched v7.4-rc4 (no logic changes):

  a) In drivers/net/wireless/ralink/rt2x00/rt2x00dev.c
     (rt2x00lib_remove_dev(), right after
     hrtimer_cancel(&rt2x00dev->txstatus_timer);):

     for (i = 0; i < 500 && !hrtimer_active(&rt2x00dev->txstatus_timer);
          i++)
             udelay(500);

     This waits for the in-flight TX_STA_FIFO URB to complete and rearm
     txstatus_timer.

  b) In drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
     (rt2x00usb_uninitialize(), right between
     usb_kill_anchored_urbs(rt2x00dev->anchor); and
     hrtimer_cancel(&rt2x00dev->txstatus_timer);):

     msleep(5);

     This lets txstatus_timer fire after usb_kill_anchored_urbs() and
     submit a fresh async TX_STA_FIFO URB.

On unpatched v7.4-rc4 this deterministically triggers "Queue 0 failed
to flush", followed by 21 KASAN use-after-free reports, a GPF, and a
panic in interrupt once ieee80211_free_hw() frees rt2x00dev and the
post-kill URB completes:

  rt2x00queue_flush_queue: Warning - Queue 0 failed to flush
  BUG: KASAN: use-after-free in usb_anchor_suspend_wakeups+0x1e/0x30
  Write of size 4 at addr ffff88800d2345a8 by task swapper/3/0
   usb_anchor_suspend_wakeups+0x1e/0x30
   __usb_hcd_giveback_urb+0x1dd/0x3f0
  ...
  BUG: KASAN: use-after-free in rt2800_txstatus_timeout+0x2fe/0x320
  Read of size 8 at addr ffff88800d234310 by task swapper/3/0
   rt2800_txstatus_timeout+0x2fe/0x320
   rt2800usb_tx_sta_fifo_read_completed+0x135/0x440
   __usb_hcd_giveback_urb+0x23f/0x3f0
  Oops: general protection fault ...
  Kernel panic - not syncing: Fatal exception in interrupt

A/B results with the exact same two delays and test:
- Unpatched v7.4-rc4:
  Queue 0 failed to flush, 21x KASAN UAF, GPF, Kernel panic.
- Patch 2/2 alone:
  "Queue 0 failed to flush" still appears, 0 KASAN, 0 oops, 0 panic.
- Patch 1/2 + Patch 2/2:
  0 "Queue 0 failed to flush", 0 KASAN, 0 oops, 0 panic.

I can share the standalone C raw_gadget reproducer if you would like to
run it locally. If this looks good, I will send a cleaned-up v4 next.

Regards,
Bin
