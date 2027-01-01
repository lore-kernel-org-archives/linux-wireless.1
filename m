Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798839349;
	b=fXMOFC1RrZVGastO5UUfCD2o6t3NtHreRwJq0c0pSML7msTKaFgmeFzar7WtEFUW1nQ2
	 ldNmPJ1FRGO+KTc43TWrga9CeYrO4DCK4ukaRY6haD3VzL9lrmMVKHgWtW3z1b8fsefFF
	 zm54rGFYRaD+FkwyRzqxGRkMLShS38XhA7YPiZUj4Qcu/bTsxfDBrH8P054hxahvN/2yj
	 ob1/eefVQxvjkUtVxHkDA4jIOMyUZJCK31NtmUopKK4zYgzjofdFNZ4kkGJgSkt/lA4lE
	 PP2IFZ8puhTFh7kiFis/6RYjoO/vwZka8r9mFdZYC2on/g0bda/NNRKWamjNZrt7HHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798839349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=MtQNxpJA9yZxePT5agcdxKpUs9mxwiElg3ihrOHdJxQ=;
	b=rKmi2hQmwgaZOOR6WH3xJ8K3TD5q2qaPpcA//PR9jNHeEFZllinFIUc7kbx5S6d28Df5
	 t2qCnqw6SelIIfhY2zfqoj4nE2Qm+lqwKTF4zYLoM2Mrn7ApTyzeTNxydqWyuqhbggjrx
	 +/veiECuf+X2fcrPL5slDU3sAalQIrJwVXJWuT3VBkqmC3t4++E/tlhD2reKX6UNaprYo
	 vS14KKFe1Sm4zPvmbsS4+W/VsqvWI6F9opqDgHoo/NEVAGX9ZgffMs9gNxzWgl24k1qpk
	 kdedOmbIra02PgIQ968I1BJpUE3pB5Ap0fE+bRm1goAWtAA+GdyXI9T6TqfRUrVePKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RK4BiGbE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B55606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 21:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RK4BiGbE
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so12629895a12.2
        for <linux-wireless@vger.kernel.org>; Fri, 01 Jan 2027 13:35:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798839347; cv=none;
        d=google.com; s=arc-20260327;
        b=DJbczd5uPZIckFpO1MlyQXuegSUcWCNDkwaQo1SiRAvjIEd5nGnVBrcHkm1VPoqvFa
         c6ghdHtWxagn6MBbWmEDYu7TXmqpx28oVLA3ttEEvHlgewTMgoigRz6CoW7khiHdKWOs
         M52JTE4NBHqHNww7vkdZxqz78pLzkMF16GfagVRlX3bJVfQI8Y1QVBfCA64YyK71VPlu
         IBIHiQZN9BFx0ByA/GChV+3dA2ICZI3jdprgXTGdq1IAx/xn/F6szJRYgd3y0p+9X/kF
         hxPc9UgrNX1QH5tgej0VdY3Wn9QTBjhFBU4m6+s/VSaM3xr4hLWR7P+1HOQVLZSoZg6j
         pD2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=MtQNxpJA9yZxePT5agcdxKpUs9mxwiElg3ihrOHdJxQ=;
        fh=EkX5Qls1Ep3uXbT8niSu0HWAgUPgUNx0AU+b+Qih/lE=;
        b=frDAiqhw5uIprGeDQmWl5JcGEfoawZzWJwo4lOh816XMBvJ7/C17r0X1HLWmlXmh1v
         oep0lGAoPmO4Ib7TheP8mzlzBAEc6H4LHqRahcwheOjhrB428zFvti2kpAM9qYEQRAnG
         LWu5HVu+qkRWZwIp11Z0s8KC7hPDT0m7Yv+GTwgRYr+517rmo2Ch6EQxzewymYlmZwh/
         hv94HTuqBg73p1csPpos6xyiMtnwgJEV9er0O3MWVmVJdGzlUVrZjGeT7m2tp6x/A9pm
         jjpqy0D4SFtKf1x4MW54GGjwskNoHTuYkOkZ9f4t862y1dJ4v9BRlsIrHSZrqjq5aiN0
         rleQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798839347; x=1799444147; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MtQNxpJA9yZxePT5agcdxKpUs9mxwiElg3ihrOHdJxQ=;
        b=RK4BiGbEFibHNkHHIRa6neoTvqutuvTWUpUWiSeO17jE/uhlyje7BYS6XqZ/wbj/i/
         gPvjEt/3i6kKp23r1OK5ylRa/9y++l6ozk158q6HnGbd/A2QdWU2sJHo8p0uBaROz0j2
         vHqXaGvsXLkgKifG1qA0dqS5UYGXiaqPJNyCy4khbsLPnyx6zyXkHP5lAwghvw9KoPfJ
         al40lfEKF3n5Gh11i6jRYj2YItke55POJ0UhbCDtc6iymXP/tBo6kTNokkfkCVgLRUIj
         +SOcWyB7ADDCpqedEPeToDF8uQ+FpR6nsaKtiLtF57YbP4Ycnhbd2rSIw9G/T/NobQWE
         bROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798839347; x=1799444147;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MtQNxpJA9yZxePT5agcdxKpUs9mxwiElg3ihrOHdJxQ=;
        b=CrWL4uPpTdfqTJ49UsXUtjutjitwFvArv++WyppA37GGtCg4fWTXiRtEzu+NjtEYh6
         GG4YlmxbqQelSnO2vdemlbmLibXC53VXxyLJA43pJn2x6UmroIUKPVnaozbfTBd3EFsl
         HdDbM+O/zGWhmVskFjTc2LfnFCHd4fdT3r9RXzbws1zvOiwkA1cQuK85EBG8PoWlBMtZ
         0xHywpGDzCHD1uBWoHhF7/efF4MZh9y75u4XQ5kmY+HSvW6uPSWrZu0iFzDe8GHPAPO8
         GXYRWLhLSMC0/y8OMb6jQ8hAyRvvHRq/ROu82HSQds1sbCOiyc0tzuZy3JeL5LvjRkTP
         4HFQ==
X-Gm-Message-State: AB4q+uEFCjP2h8R/CflWh1b/cp5U+cmi+AWO77OjHVkunXddcsQR/hEo
	g4PmAJ8dk5wTFAMZ2Rj5h2Q2saYK380l5IK9CXTNBzyPikt07fMvMaVDzGPz4zY4meODyTznbE+
	rOao4ynnf0YRUUny4E9n5wL20DmWJDN8X/C43
X-Gm-Gg: AZFdTZeaBiZn+eXLH3Y0KCtkVHjAO6vIiHjigqyHaq3GNSvnjmTeJYLOfBa9guBUFw3
	4wL3tpjlIcOZ52EPE7tBFuKV4RmVyPhWkfSP88TqNo9jZrCJ0Oo0F515jJr2NXT7NmvKIe2JNce
	8JtLLv7rCIA0spCJumkhNUliIK7SIqleQWE/RB/W8D0I+lEZnvI+tYk70Z9rjGOIfpBVjQjMuft
	dju/oYCAhG+LO+HCgbVV5StZ+8UVSMKZU+C/CCXpuukmBrkwOTrRMcqmaAnwKyYlEbWZkVu1YzN
	Tinit/MUSjZiyrYSVM6CrjJCelBjgAKWjHEc62EW5le5f4lSgICaBrdH6GP655sG/g3NSt+RsDL
	ScMx4HJQd3x1bGrYiIeXOu9hufchAx760SZBnwTBfTmcy3r55ktriYLsyMgZ+7Krl9auJv/OfNN
	SeEg==
X-Received: by 2002:a05:6402:1d50:b0:6d0:d358:3d57 with SMTP id
 4fb4d7f45d1cf-6d2fcc61adamr17111905a12.4.1798839347010; Fri, 01 Jan 2027
 13:35:47 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Tom Janssens <herrwaldo@gmail.com>
Date: Fri, 1 Jan 2027 22:35:35 +0100
X-Gm-Features: Aa3M54q21wW-yoqpCluYRBDVBFU7stXhRFcYDVVXTiMo5RSUTaYzgNf8ITEQB4s
Message-ID: <CAAsBusO0SczZNAHug3nTRUb2zM7f+v5gyFb9aqWNYRc6TdtxUA@mail.gmail.com>
Subject: ath10k: QCA6174 hw3.2 firmware hangs, gone with power save off (WLAN.RM.4.4.1-00309)
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>, 
	Jeff Johnson <jjohnson@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi all, Happy New Year

The firmware on my QCA6174 hangs about five times a day. With WiFi
power save off, it stopped doing that. This is the separate crash
problem I mentioned at the end of my mail of 27 December:
https://lists.infradead.org/pipermail/ath10k/2026-December/017707.html

Setup: Dell XPS 13 9380, Killer 1435 = QCA6174 hw3.2 (168c:003e,
subsystem 1a56:143a), Ubuntu 26.04, kernel 7.0.0-48-generic with the
stock ath10k, firmware WLAN.RM.4.4.1-00309. The APs run OpenWrt 25.12
(mt76), 5 GHz, WPA2/WPA3 with PMF. I haven't tried a mainline kernel.


Power save on and off

Same laptop, kernel and firmware, one run after the other. "Restarts"
counts both kinds of failure shown further down.

  power save   PCIe L1.1/L1.2   hours   restarts   restarts per hour
  off          on               56.3          0                   0
  on           on                6.7          2                0.30
  on           off              36.7          8                0.22
  off          off              24.9          0                   0

The last run is still going. So 10 restarts in 43 hours with power
save on, and none in 81 hours with it off. Turning off L1.1/L1.2
didn't help. The normal PCIe L1 state stayed on in all four runs.
After each restart the laptop reconnected automatically, so these
aren't repeats on a broken connection (see below).

The table is in the order I ran them: the crashes came back when I
turned power save on, and stopped when I turned it off again. I'm
leaving it off now and will report it if a crash still happens.


What it looks like

Either the chip reports a crash:

  ath10k_pci 0000:02:00.0: firmware crashed! (guid ...)
  ath10k_pci 0000:02:00.0: failed to get memcpy hi address for
firmware address 4: -16
  ath10k_pci 0000:02:00.0: failed to read firmware dump area: -16

or the driver notices that it no longer answers:

  ath10k_pci 0000:02:00.0: timed out waiting peer stats info
  ath10k_pci 0000:02:00.0: wmi command 90113 timeout, restarting hardware

I have ath10k traces (trace-cmd) of eight of these, five on 00309 and
three on the older 00157. They all look the same: the chip suddenly
stops sending anything (WMI events, received frames, TX completions),
and the driver finds out up to about 12 seconds later. I see no
unusual command or frame from the host before that. In the clearest
trace the chip had already been silent for 2.4 seconds before the host
sent anything.

In one trace the chip went silent for 3.5 seconds and recovered by
itself. It then delivered 11 beacons in one burst, so the radio seemed
to be still receiving. It crashed 22 minutes later.

Kang's recovery series adds a restart when the chip can't be woken
over PCIe ("failed to wake target for read32 ..."):
https://lore.kernel.org/linux-wireless/20261201-recovery-v4-v5-8-f980968eec16@oss.qualcomm.com/
That message is not in my logs at all, with 300 crashes since
September. The driver can also still read the Copy Engine registers
after each of them. So the chip still responds over PCIe, while the
firmware on it seems to have stopped.


What happens after a crash

The driver restarts the firmware, usually within two seconds, and logs
"device successfully recovered". The laptop stays connected, but the
connection is no longer good:

 - Upload drops to about 20 Mbit/s. In one test it went from 22 to 481
   Mbit/s, and download from 170 to 621, just by reconnecting to the
   same AP.
 - Packets marked EF (ssh uses that by default) can get lost.
 - It tends to crash again. Without a reconnect the next restart came
   after 20 minutes (median). On a new connection, if it crashed at
   all, the first one came after about 6 hours (median).

It stays like that until I reconnect. The reason, as far as I can see:
the restarted firmware numbers its protected management frames from 1
again, while the AP still remembers the higher numbers from before the
crash. The AP takes the new frames for replays and drops them. I think
that also stops the two sides from setting up frame aggregation again,
which would explain the low speed. A reconnect gives both sides new
keys and counters.

Linus' hw_restart_disconnect patch (13781efe819f) does that
reconnect automatically, but my kernel doesn't have it yet. In the
tests above, a small script did the same. It repairs the connection
after a crash, but it doesn't prevent the crash.


What else I checked

 - Traffic: it happens on a quiet link. Over nine days in December, 70
   of 71 restarts came after 10 minutes with less than 20 MB of
   traffic. The link was that quiet about 78% of the time.
 - Firmware version: the older WLAN.RM.4.4.1-00157 crashed about as
   often, over 35 hours.
 - AP: it happens on both of my APs.
 - The DMAR faults from my earlier mail (link above): 60 per hour with
   power save on and off, so they don't seem to be the trigger.


Questions

 1. Is this a known problem with power save on this firmware?
 2. Is there a debug setting or a test that would show what the
    firmware is doing when it stops?

I can share the traces and logs (anonymised) if they are useful.
In 296 of the 300 "firmware crashed!" cases since September, the chip
no longer answered when the driver tried to read its memory, so there
are no firmware registers:

  ath10k_pci 0000:02:00.0: failed to read firmware dump area: -16

The other four, between 25 November and 7 December on the same
firmware, did log a firmware register dump. All four came after an
earlier restart without a reconnect in between, so they may be
follow-up crashes. I can send those register dumps to Qualcomm
privately.

Until there is a fix, turning off power save may help others with the
same problem

Regards,
Tom
