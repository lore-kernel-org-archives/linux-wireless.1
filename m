Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797137180;
	b=EHjLz9jyF0urG7H4zaqatMRl8+8p4UFzOY6LAVUJ9avMnNNR7/zsLkkyZSGTFM2RAU2M
	 YiUfpOQE1Ri1bk1C2nI89ZSFWu0Bm0Yd01BzX0QhFMnaggY39TLyZFPhMrDZKOffqf5Sr
	 Jnz/uIwGbd5/GpswXFqJDMVGu//ruFhLwW2vHRP/9Adf8KuSADxurN2gp8N4hE6FpFjlL
	 eLkjlB6fBR2BJg+dxcZP1+JlQj5gEwB1el3AHyJlUB3ChaD/Mgw56peX997mx7hUqioL4
	 jFnmRL3YcHkvwoa2Jj4tjX5Lt+bdDA1gfl6gxYPefJ/qVXtmysm0qmr9HWcAbMsC0+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=N7vZEkv244VYK3zqH4EMBVosgIOtW2sr7NUUFW/I8jk=;
	b=bUM4ZS38+s41PIi8amZ+UI7ESdgYI8lAQu6So7p7OAJa/NCdwnsTRikhmS1a49chsQwf
	 sH3Fj+TeM7zWpSfphYcvU/RtjDKA4H3LSJKxERhtP7t0LqVjEpBds3P5qELUh221Rmzao
	 U+XB+LnK23igLcSqpFPzvZZyL+jgXWaNY/qDS0kGdSi4hS6e9NWeZjvu8Tz4Eb+WGQqDl
	 ahK6mfxJmVqqdCrC97dtc1sleZxRYW9EGTzVIJdGVQibT/liEEsNTd6eycgZI6e2QI/8A
	 u+5rS3b/F5XMoLAf8Bw8dXS7o6PwmEMASJ50p7qA6cALuPhgsvuZFsyAjjhVyitH2Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4jDB8SH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CFF606A327
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 04:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0CFF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4jDB8SH
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so2351971a12.1
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:46:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797137178; cv=none;
        d=google.com; s=arc-20260327;
        b=Qmmylc1zGUW5CKXyaynXGIOLvkRkrjdjPyNPDZQVWled6mZgnbcO9qO0iRPHKvNOFH
         wKMQDcGy1tegygA1I1GIcWN+6kV3FY34sOU4TYyeKeiFvg/s89BA8qpRGIdWqwSRse6R
         xppsPq/e2CqHKaAO1PCa6OvccGlHn/3W2E1FFeFafLMgGu0nsbIXiQ+OU7/Kw5OYqWkO
         GUel/NG2TAgl2Nlmup49yTtdRtPSN5fQ9XXUScvIfmfnKW+Av1YrP4+RPyZoGys70+xJ
         GMfTZUkf7lmLu3bVBHe63Kbj9kPHRmVIIyD89nxfnhZVlUCSmaoYWLOfG4d5aewpMcVw
         8B6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=N7vZEkv244VYK3zqH4EMBVosgIOtW2sr7NUUFW/I8jk=;
        fh=4EP/xOaSvANPIb52B/lOhgxpt5uECInboZE1QON7h+8=;
        b=l6a/0g0vsm9FY+CkU5fs5eJVz+TJ/bjJB4GaZWp+4TADBc+edpUoTgKpqCkNeUHyqG
         Tn7Y1qHWN4gtWVT0jhL1D2MbU5O4muJNEV6KjT9FixG1AUwjfL0CZjAixbMDD7qkVdRp
         NkIKucKV0MoDRjHlR+xmRvAp3QCqyfsd+cZTeSM1mbARHZhdSZcT7w/NEvYKmoxLGEfV
         PuwsubGox9ZdfYFQzLaTnXRkLN0TyxjorE7OueOr3bTfdj7R5bGUk6yfqMgWfh7182zN
         7/JWRsMlJRlqdGJrH2GgVIUtrOlAwardUGFiRfBa6f3WhVXfy2GPLJPii5Uu1c4i/tr3
         2YBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797137178; x=1797741978; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=N7vZEkv244VYK3zqH4EMBVosgIOtW2sr7NUUFW/I8jk=;
        b=C4jDB8SH2vTpxfE44fu3x/tK2fwrVztWMMpk6Pb93WGRkEOLq9rL1KCCnMtCAP+PZQ
         DoavP8gI1nnyg3TFrY7Bs4DcOdeeVMGneZNQ19nRV5cU7lCroHawT8FIv4RiTDHf6ob+
         GYL+4mr/nr+aC5fLwXR4CjL4yAOxDUiRG5omQqLoqDYtE1QO41a+hZ55XWe4AKBOPi3h
         BU0mhjXIZFCsWyJdxDsCNee3eTY1ap608HA0eI+qsuwhyfQsL5c23vZjk5CeNJY73CuZ
         URajmiJ1kAN70MP83ETxVLFSPEGbZmeFni2yCjfES3kynsRdk340nJaed7b7npPzGZ7X
         QWcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797137178; x=1797741978;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N7vZEkv244VYK3zqH4EMBVosgIOtW2sr7NUUFW/I8jk=;
        b=L5jGXqCYDtGdIgaarsjWf0k/t178n/Hh0yKCpFsnr6v44beb8vHtxTmHPRKQBuYohI
         J44OAWj2bsnwcqK0kOHu0Eo5trolecLpGMaUiLiEBte+IoratptCOZppVRlRWdCUsbRg
         LDs4ZRpll9NmCzOWxBIquZe0v+h/A9zfGxjzkNjkAMJd4ZLs1RTg+kjHPaxAcWiL8xiE
         btSQyZU5JpExtLVcP8pR03Tr7hhFZan/uo/hz9wdw937vbpcfh5ErZNpbw85UJfi7hG/
         enntJaw885yjYc0MXkliisKJJXJRd+iF3cidmQUvb7LlIRpz6g/opeKHSsZvMEkpnW3D
         kXlw==
X-Forwarded-Encrypted: i=1; AL+hErF+kZp4GbiF4gOJdS0jqvJ2iCSan2Ejw0LYuL0tvBgDMM72cZ6addxYgJlP4br6GuK53gHkTbr2Mops3ygjIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4HXSVhtcma9OQYkwnCO95kdZtw8cdKfWhmFO4hH5qY7qw8OhH
	pXj2Gv2mh4DEYr8mEtJJeYK/CV7VZPzHBPrT3nVW1qiMDV1amF2ptQAPhygURev1Uk5H+GZ7hlo
	b578KSbMGcKZB9MxAqf0f3Ec83PlMlAxbrIQaIqA=
X-Gm-Gg: AZFdTZet53qQ5maIc+z6TC9McYUM54Fn/Dnu+257ntCbfp5PGJWfBYq8vGl2mukU1Wq
	6/rf1uVT0pvoa82E3xDfwoJ26cq9YR8T/4DFkSRRIcNGqr0fYJXCeRb0bKce6h9U29jP2UEOTRr
	CTzWM+1CsiPeKx1TNcCazI0lMRX2Rfyey3Q5vC0D5fyDky2vsSJcwrLhpxfJGCCwFvYVZPBCiUm
	argkZ+33pQ2ixaiDd5jQKSS+mIj6D8UiEtI53fpuWwuvacaw3SUQ6Ff8kFULbMAA8+NeNf8kGhT
	+CELmO6lTWO2d0Ai/2TizH3g2D+pVWBhyc61RftOH7z6j5BmJsZitKrhLatS2C0zvbZnTMJ9jsJ
	VwzMGu8TDFvIYr/0X7DwKWvL3rPscuqL780ZSn3U=
X-Received: by 2002:a05:6402:518d:b0:6ba:4be1:9698 with SMTP id
 4fb4d7f45d1cf-6c36bacfd9emr1538812a12.7.1797137178149; Sat, 12 Dec 2026
 20:46:18 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: varun bakshi <bakshi.varun91@gmail.com>
Date: Sun, 13 Dec 2026 12:46:06 +0800
X-Gm-Features: Aa3M54rIUjFiaO8ujZ_N9ie-FNunymtO1f4qmIFLiN5Aa84xk77LABKrPcbgRko
Message-ID: <CAKE0Y7Kui89JH1QVZO5H65xd6Tg3yKYhZgco42C5gitFiEBasg@mail.gmail.com>
Subject: [REGRESSION] rtw89: RTL8852BE-VT: Bluetooth A2DP link stalls/drops
 while Wi-Fi is on (v7.2 -> v7.3)
To: linux-bluetooth@vger.kernel.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

I'm seeing a similar issue to the one discussed in this thread
https://lore.kernel.org/linux-wireless/beb5ca62ddaf4c77866056ec8c344a36@realtek.com/

I have measurements from an HP laptop with the same RTL8852BE-VT and
firmware. I sampled rtw89/btc_info alongside HCI events with a local
monitor. I've included a redacted excerpt below. I also saw failures
on 7.2.15, so I can't confirm the 7.2 to 7.3 regression.

With AirPods Pro playing a local file over A2DP AAC and Wi-Fi on 5 GHz
, all eight ACL transmit slots fill and HCI Number of Completed
Packets events stop for the headset. In one stall without discovery
the controller disconnected after 57 s (LMP Response Timeout, 0x22).
With Wi-Fi off, all 36,104 packets completed over 770 s,. I've also
seen drops on SBC.

I compared two discovery modes on successive stalls in one AAC run.
Discovery was off before the first stall. After 300 ms with eight
packets pending, I requested BlueZ discovery and checked the HCI
commands and status. Times are relative to each MGMT Start Discovery.

  Stall 1   BR/EDR only   First completion after 10 ms
  Stall 2   LE only       Scanned for 2 s, no completions for 3 s
  Same stall, combined    First completion after 25 ms (19 ms after
                           HCI Inquiry)

All 10,805 packets completed on the original link. This was one
ordered comparison. Spontaneous recovery remains possible.

In a separate AAC run I sampled the afh_update bit in btc_info 22,997
times over 1,174 s (median interval 51 ms). The AFH counter advanced
by 499. Of 75 observed sequences with the bit set, 73 were single
readings. The two longer sequences coincided with the two stalls.

  Timing                                         Stall 1    Stall 2
  Last clear vs first outstanding ACL send      -30.8 ms    -1.0 ms
  First set vs same send                        +20.3 ms   +50.1 ms
  Span from first to last set sample              463 ms     422 ms
  First completion after combined request          28 ms      25 ms

In both monitored runs the coex action stayed WL_5G, antenna path FDD,
and the Wi-Fi scan counter didn't change. USB stayed active with no
increase in runtime_suspended_time.

  HP OmniBook 5 16-ba1xxx, Omarchy 4.6.1, 7.3.6-17-omarchy
  Wi-Fi 10ec:b520, subsystem 103c:88e9, rtw89_8852bte, FW 0.29.122.3
  BT USB 0bda:b86a, btusb/btrtl, rtl8852btu_fw.bin 0x06ebc65f
  BlueZ 5.88, PipeWire 1.6.12, WirePlumber 0.5.19

Is there a controller counter that distinguishes a pending AFH map
transition from a stale status report? Which trace would help explain
why completions resumed just after Classic inquiry?

Selected events from the first AAC comparison (2026-12-12, UTC+8).
Times in ms from the eighth outstanding packet in each stall.
Discovery masks 1, 6 and 7 mean Classic, LE and combined.

Stall 1  /  queue full at 2026-12-12T14:22:44.449+08:00
       306.72  MGMT Start Discovery, mask=1
       307.09  HCI Inquiry
       316.84  First packet completion on original link
       753.78  Fresh media packets completed on original link

Stall 2  /  queue full at 2026-12-12T14:24:33.014+08:00
       304.67  MGMT Start Discovery, mask=6
       308.39  HCI LE extended scan enable=1
      2311.90  HCI LE extended scan enable=0
      3305.50  MGMT Start Discovery, mask=7
      3309.43  HCI LE extended scan enable=1
      3311.54  HCI Inquiry
      3330.30  First packet completion on original link
      3702.36  Fresh media packets completed on original link
      5318.41  HCI LE extended scan enable=0

Selected btc_info fields from the same discovery comparison.
The offsets use the same time origin as the HCI events above.

  Stall   Offset ms    afh      bt_info.raw_data
    1     -911.82     1385     49 00 c9 00 04 7f
    1     +220.32     1386     49 00 d0 00 06 7f
    1     +317.28     1386     4d 00 ce 00 04 7f
    2     -590.32     1422     49 00 c6 00 04 7f
    2     +220.31     1423     49 00 ce 00 06 7f
    2    +3225.57     1423     01 00 cd 00 06 3f
    2    +3330.83     1423     01 00 cd 00 06 3f
    2    +3702.80     1423     4d 00 cd 20 04 7f

I have additional time-aligned btc_info and HCI logs available and can
provide further redacted excerpts on request

Regards,
Varun
