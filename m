Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630740;
	b=Yx3HQvvHN7QNizRe8kDDlyMtm8NgCJ61dXCqxBjea/XB/6QlbtThhLsQD6CxSOMRvIsG
	 syFiovE5opa4HMUm77btyskJCtSGjjKTi6hsONuLuuJdcHFOdVx7Njkosga2CBm433QFt
	 XEyjidWxPG1zlnexlfSuVuKgT0Q53S1jaFox7gvEV+DhkGJwIsOrjRy1bTOkw4KCiHXRC
	 fnDsSb5bqPaa8PzX/bzjC9Btuak1WJFMk4/w6QRsHrlBZTU+W06NoOY9mBItQG4EYcgZ5
	 W9TLpp8wI3tChuuifEIxryLPRUf/by5M88n5r8Ms3u2Fu2pBBAAKRcZqrDAgIFH7bEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=PJZfO/DatwbIkwBddDQ7GmBEwJM/IBf2AvYALd1RPJQ=;
	b=ryM1Qt27brMByGWDoqzVh35DtAYl5/QUNJkJhe4PIIXoEM+gusG+1LsUBDTL2X+4iedp
	 UCO+5VKswDnNOcGTKL8zsB2c5dHIvHDeYCuMny8izOIbB+IT+bCJVQ5nfQiuyqBGk9u8J
	 uu5oLbXmmBZ31QK5Wn6bG8PfLQlIJw3lSedt0NYlM5Kh8S7DYUwcGPFklSn5yCbEj+Tt3
	 40paYPfykV9aDosgc1StyahrMO8+oSqChdLO+sTyK/rP6CdoO9ChdJG/hpDJxJ1wtBgUV
	 BT6orDOcWG0wYfZ4fuPjDmu6i0rEpL7V7pZGHgM63nNu0ROrfipnBCdL8UBc0xX3FAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3HyAn5M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960CF606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 08:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3HyAn5M
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc91ddf447so912142137.2
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 00:05:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796630738; cv=none;
        d=google.com; s=arc-20260327;
        b=QAVO8CDxHwJA6lhYSnQ2fAwcUNZsUIaFoHHbtKugCn3ftHwDZc1cdB4UbOFSWfKH/A
         GfD6DdUWya1pjEkRmIgkPyRxsn28Cb5QHpA1Xg1N4RxZYqBjzupfRSlOwv85+UQGOi7q
         jLEM30szPUFFgfMFfyuUN/SPZC1TWJRVAVwblHdskfdz4r2VhIFVFDMxKO55BRgFzVQx
         nxIJiiTmRFULjsOt0LQHxkpy4FPQ4tdYqsvuyKzgBhcjvrBIisSMNIk6GH0SdY9yUvKV
         ig7XIuqIbH3yKUDerTtfb+/GywHQLd7L5QhrcgCDQWUEuv8HLrPY/XPcLq1Sl3LZivBu
         qO4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PJZfO/DatwbIkwBddDQ7GmBEwJM/IBf2AvYALd1RPJQ=;
        fh=hYLqwXhlzhZ/F+57foUaN9gOwER9wDdCz0ZuPpyV6uA=;
        b=PYuZ6XuVvNo5WdnpmGbSWvikL+9KUY6dzpbohZz1pOheAe7hzCd9QfijAAJAqak46e
         qJM1spfGNAJKoDKfm2Jien/NjSh9RAbYtcMrlGwYqugi42AnqtY7B9YXKsNrlT8KnMQl
         luAdXBd/vXaKvo6zQUQqDjtt3cXBuzK0ZC3Qr8Ek9Ol5q/1tZciy7jXS8aI/umyMefIF
         4R9oh2Pza7Oj4lay+z/ZZq4Dx5rBpNuw0PtCQ1L+YVgDAG0KVmCqsTPSLjatXQA+o/LF
         tzU243Qt8rk+zHPWJyrUgN/PGBSWBjcYYdwdRC1HhUuiVTtj1HksvJQp9hFgxmMnX6A6
         d0WQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630738; x=1797235538; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PJZfO/DatwbIkwBddDQ7GmBEwJM/IBf2AvYALd1RPJQ=;
        b=X3HyAn5MEysrRSjH6B4IrodfUuKAvMhJK6OI5H/Dwahbzp7GRLuMLpL8ig0TQILFts
         BaP1qu+eDe5xTUMuWWCDacw0Nl9NZaPDHMYmm+2jIL/GlSsyIEQ6nv1LWjGOvt9A8iD3
         KwKQvOmLV5uXPwQ/oQQX+THL0cpR7COLWpJTjoqvK/w+1B96FdsI28bgJ/o9DojirDFQ
         kf2P6nMmVZGF8vckxHywt5fDV8Q/qm/PiNjaQGj1ot/co/3lNMU/uCKUZfqiRabYE/7j
         kt/IH05YBmzT5tX99ba3tA97MtikrFSbLAVM//gTHWcRr+k9h73fT7KwVsRXqVTb2fH/
         4LvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630738; x=1797235538;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PJZfO/DatwbIkwBddDQ7GmBEwJM/IBf2AvYALd1RPJQ=;
        b=yMRZu1ARjZKkGfI91fOPy2NIYUn+tC/5mSwD4thVed2DSgDKtpkW9goBCc/lIJJUyW
         FtmVsoIDjTKyZ1o8dTHjvZavt/um+tmFtFheUlpElrH3iXH6GQ9IuENUsO8mGnXHAlux
         zvz73CZbZnUzZbKVMJHNUPE9Go7WHBmWepIFD0HuBP0hetkWv1Z2ruwTVDTOJoTFnIoy
         2ZO3EpxJYTM73YKAqzGi8YUSCL0p1ra4h7TfmicirO2Nux7yoS9SwiZLG4mQfanixQpN
         WBXqYQJ5S1ccRU6nr4gJb5ntYwe56htG2SRZvpeBVvJMcDr1yJNMem4Vs001HxrFWcjI
         MLUw==
X-Gm-Message-State: AB4q+uFyVGjWn2XVpPU8AzN7spEbwkGTpNUQL8moGpRAVJsoc6fA6UE4
	j9jehKAuSAMH/lodQzmUwOwWp5fdZeRdGarZPKAmF7irI9ZuHNA45N54HbBRjmdXc4SeK/MQ94m
	jTuDkOjutsjqTV9Ri5FB8Ge6Z/7QxnY5VQ3kc
X-Gm-Gg: AZFdTZfBOPJeTf8brTlUMrZGlHyL3cJWIbLQvYt/v8hpdSuOv5K+RpyrDQNsEcnI/W1
	qQX853n4xq+kKmaMnlOStdA8un31+L3ATlIOAUk43XkK7xHKtsRG/kDsw7GazKQ3G12mL8Q+CBJ
	MSo839ypksFWg/6oOepDmhyHPSmF+N7Tuxq9Gz8M4QCmUSbHRAk2zctEToBLsQfcPZJ4zttC0dZ
	stQx3psLJee4y55uaxUu+pYSiuBkgXWuo8OrwXygl4BDQKNYA3BZSVMWJL5uIslpa26TADG6K8K
	JGNr/dQpry1vmznY9ng93nwh2A3aT1rh+jvlRjpxk5DoLNIQQYYjjsTtecpldv8wVSZAyyPYvdC
	b54a3d+/ysb/rjFb8KqntGVatTiKxaYvXDr2Z8yc=
X-Received: by 2002:a05:6102:3713:b0:7db:28b6:e59d with SMTP id
 ada2fe7eead31-7db28b6ec7fmr73121137.18.1796630738427; Mon, 07 Dec 2026
 00:05:38 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5L2V5pys5Y2O?= <a2321117678@gmail.com>
Date: Mon, 7 Dec 2026 16:05:27 +0800
X-Gm-Features: Aa3M54r3pr3lsq5HA7RFDZtFuHIcCaLe9fJ3xx2r1PkRvrgvpdpjW_hQU5F6PtA
Message-ID: <CAD2ExEhy9u1w=igS3=YrJw=xof0C8tcx9AVR9HRNQJbS+0a3TA@mail.gmail.com>
Subject: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line corruption
 on ARMv7
To: linux-wireless@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>
Content-Type: text/plain; charset="UTF-8"

Hello,

I am reporting suspected cache-line sharing corruption in rtlwifi USB
register transfers on a non-coherent ARMv7 platform. An instrumented
unmodified-driver control run reproduced stale register values and loss
of gateway connectivity. A small experimental change using an independent
allocation for each control transfer did not reproduce the corruption in
a longer, otherwise matching scan test.

Environment
-----------
- OneCloud, Amlogic Meson8b (S805), ARMv7 SMP.
- RTL8192CU USB adapter, ID 0bda:8178, rtl8192cu + rtl_usb + rtlwifi.
- DWC2 host, host_dma=1, dma_desc_enable=0; 64-byte kernel DMA alignment.
- Armbian Debian 13, 6.12.28-current-meson.
- Firmware: rtlwifi/rtl8192cufw_TMSC.bin.
- USB Wi-Fi is the affected link; an independent wired link remained up.

The hardware tests used the distribution's existing kernel, not a current
vanilla kernel. I have NOT run mainline on this machine. Source inspection
on 2026-12-07 found the same relevant buffer handling in:
- torvalds/linux 292ac9b693fa0ccb541abb54c60a8507507ce364 (7.4-rc6)
- pkshih/rtw rtw branch 2dcd468aff400f859d8e520e41814e7fd35e35aa
- pkshih/rtw rtw-next branch 38484734f73b27cf991170262ca447c6feed27fd

Code path and hypothesis
------------------------
_usb_read_sync() and _usb_write_sync() select adjacent __le32 slots from
rtlpriv->usb_data. usb_lock protects the index increment, but does not
isolate the cache line while usb_control_msg() owns a slot for DMA.
Concurrent CPU writes to another slot may dirty the same cache line.
A stale cache-line writeback can then overwrite incoming DMA data on a
non-coherent platform, even though USB reports a full successful transfer.

Strong trace example, with addresses anonymized
----------------------------------------------
Both buffer B and B+4 below lie in the same 64-byte cache line. Times are
relative to a previous CPU write to B; they come from the monotonic kernel
trace clock. All register transfers shown are four bytes.

 T+0.000000 CPU write reg 0x848: buffer B <- 0x2b2b2b2b
 T+0.308969 task A begins USB IN reg 0xa2c, buffer B
 T+0.309043 task B CPU write reg 0x86c: buffer B+4 <- 0x2f2f2f2f
 T+0.309104 task A USB IN completes: status=4, value at B=0x2b2b2b2b
 T+0.309107 task A consumes reg 0xa2c value 0x2b2b2b2b
 T+0.309111 task A writes 0x2b2b6b2b back to reg 0xa2c

The read value is exactly the earlier unrelated register payload left in
that slot. A separate example returned 0x2f7302 from reg 0xa2c, matching the
same slot's previous write to reg 0x500. An earlier natural incident also
showed stale values from three different unrelated registers.

0xa2c is RCCK0_FALSEALARMREPORT. The false-alarm maintenance path performs
read/modify/write on it; the suspicious read values propagate back to the
device. I have not established that corruption of this register alone
explains every observed outage, and there is no independent USB bus trace.

Test method and results
-----------------------
I built A (unmodified v6.12.28 usb.c) and B (experimental isolation change)
against the same configured headers, using the same compiler and running
kernel. Module vermagic matched. Sizes and named field offsets of 745
shared struct/union layouts matched the running kernel/module BTF.
Only rtl_usb and its rtl8192cu consumer were reloaded between variants.
No whole-kernel upgrade or reboot was performed.

A separate wired management connection stayed available. Automatic driver
recovery was paused for each test so it could not mask failures, then
restored afterward. Each scan was requested through wpa_cli; gateway
connectivity and association were sampled during the subsequent 15-second
window. Three consecutive failed pings stopped the test.

                                      A                B
 Accepted scan requests              11               24
 Duration                             181.99 s         414.54 s
 Gateway samples / failures           84 / 3           192 / 0
 Unique sampled USB control returns   19,211           39,957
 Sampled reads of reg 0xa2c            330              612
 Concurrent CPU writes to the same
   DMA cache line, within 50 ms        69               0
 Buffer address modulo 64             4-byte slots     always 0
 Strong unrelated stale payloads      observed         not observed

A lost gateway connectivity immediately after the final scan. Association
and IP remained present; RX callbacks continued. This was not a total halt
of USB receive callbacks. B's 0xa2c reads stayed in the observed
0xd38000 / 0xd3c000 / 0xd30000 maintenance cycle.

A and B were tested once, in that order. Ring-buffer tails are samples,
not a full bus capture. Seven of eight B capture attempts succeeded; one
attempt collided with a periodic setup lock and yielded no new snapshot.
It was excluded/deduplicated in the analysis. Register probes reported
zero missed events; generic USB return probes missed a small number.
The successful B test and short post-test monitoring are not long-term
stability evidence.

Experimental mitigation
-----------------------
The experimental diff below changes only
_usbctrl_vendorreq_sync(): copy pdata into a fresh kmemdup(GFP_KERNEL)
buffer, use it for synchronous USB control transfers, copy reads back
after the transfer, then kfree it. Request/retry policy remains unchanged.
This isolates the DMA buffer without holding a spinlock over a sleeping
USB call. Allocation failure is logged and returns without submitting.
This is a diagnostic mitigation, not a final upstream submission; it
leaves the existing CPU slot pool in place and adds per-call allocation.

Kprobes recorded control begin/end, the DMA-buffer value after completion,
and the caller's final consumed value / CPU write value. Reading the IN
buffer before the USB completion was deliberately avoided. The probe
instruction offsets were verified separately for each exact module hash.
No kernel pointers, network identity, credentials or packet contents are
included in this report.

Does this diagnosis fit the rtlwifi USB buffer requirements, and what
upstream implementation would you prefer: a per-transfer allocation at
the control helper or removing the shared slot pool from the I/O callers?
I can provide additional sanitized trace excerpts and the diagnostic
method if useful.

Thank you.

The following diff is the experimental change tested against v6.12.28.

---
--- a/drivers/net/wireless/realtek/rtlwifi/usb.c
+++ b/drivers/net/wireless/realtek/rtlwifi/usb.c
@@ -29,10 +29,20 @@
    u16 value, void *pdata, u16 len)
 {
  unsigned int pipe;
+ void *buffer;
  int status;
  int vendorreq_times = 0;
  static int count;

+ /* Pool slots may share a cache line with concurrent CPU accesses.
+ * Use an independent allocation for the complete DMA ownership period.
+ */
+ buffer = kmemdup(pdata, len, GFP_KERNEL);
+ if (!buffer) {
+ dev_err_ratelimited(&udev->dev, "USB control buffer allocation failed\n");
+ return;
+ }
+
  if (reqtype == REALTEK_USB_VENQT_READ)
  pipe = usb_rcvctrlpipe(udev, 0); /* read_in */
  else
@@ -41,7 +51,7 @@
  do {
  status = usb_control_msg(udev, pipe, REALTEK_USB_VENQT_CMD_REQ,
  reqtype, value, REALTEK_USB_VENQT_CMD_IDX,
- pdata, len, 1000);
+ buffer, len, 1000);
  if (status < 0) {
  /* firmware download is checksumed, don't retry */
  if ((value >= FW_8192C_START_ADDRESS &&
@@ -52,6 +62,10 @@
  }
  } while (++vendorreq_times < MAX_USBCTRL_VENDORREQ_TIMES);

+ if (reqtype == REALTEK_USB_VENQT_READ)
+ memcpy(pdata, buffer, len);
+ kfree(buffer);
+
  if (status < 0 && count++ < 4)
  dev_err(&udev->dev, "reg 0x%x, usbctrl_vendorreq TimeOut!
status:0x%x value=0x%x reqtype=0x%x\n",
        value, status, *(u32 *)pdata, reqtype);
