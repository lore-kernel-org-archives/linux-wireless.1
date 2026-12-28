Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447980;
	b=ttdAS2bpi6QJULpJh5PcWyX4CYjHRmVLWV9XmpdKddLC2ORRCjPcCOt41bBigb54DnzT
	 6U4CY9egVuxUPFyuC+UDJ1rJMHE0ZaO9U5mEM2DIBQHD9yxQs3JjMA5qtZ4q2o3t2KLYO
	 YooNdgN1Xzut7OFL5IKp/B4mGokYIOyngWSvXCVbvzSIGCbF7qgBMJTg47NXxIJDOaXwl
	 rMmzhR8i/RcHwcGBw5mDKnFJHPQASSmYIoAdeWKufxtQhWf/e11ACO71N7/nWA/AuG2Bt
	 yrji5uVH7QL2rUDwkz+dW4aT9rRIFfbd6jfNfowHl3ucl2pNVAGrTi0PFsyK8zdsj4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:To:Cc:Subject:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=27s2xkBjLpWD8+IA8go1jnz7Gq8Am1pv6mFOfJSTKBM=;
	b=Lu66Ys0+GKPyPpy2rogfz/I82MkCLdLQukxAgyQd59Hfciw3fbjinYwcEHZGQnzTaWJS
	 K/ESzvyK+hJ8dZPpq4TTQHll2uv+q0uBx+U9+58P0NS5TqzskvxBOw8q3TqC2MXEwbpLn
	 CfSFu/phrocn8MlAyVpeAgan9CQ8YGYwPEUvavaXQtsE5dD0cOJHBYiRiSOQ+c6dAmXWI
	 FBLc2FauTOt/ANdJsDxMYvdq2kSAxz6hyGYqyr/M4d1UlO95EqPQ/N66qfzQoahc1et8n
	 wD+mWxfKZ4H+auFIDZ8yyW1TY97bqw5IoH1XhxRLFpxrQlRt3uHhXHHKdknPH2TW0tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIx7jWES;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CA7606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 08:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIx7jWES
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso47843125e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 00:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447978; x=1799052778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:subject:cc
         :to:from:user-agent:mime-version:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=27s2xkBjLpWD8+IA8go1jnz7Gq8Am1pv6mFOfJSTKBM=;
        b=BIx7jWESwscbYdYD9NEz1HvIR6A4CHIA7j9qHzDQ7OADE374ooWVaHJ7p3nUnmvzWF
         P/bjaaxXZ7mIOq7WtaELc+3iWonZHt4UK2ZYpn00e+JaNc/xSY2T50kSf/xVfmFwX7XF
         BRaAFqO1mVsVKO2Lrv1yCo5PXNTsroy/OitGxP7MXI0+iMBXsu5wnm68y4DiRnWxpSVR
         REZVgchvMPmCDGbxaet+tW9yBFNdZncdt0rZEcAq1WA0v5C+Uayr1sllbFLQGrdTdHsi
         SkZYx3FyOKI4Rr02EwebNwKUgwBiCiGqJAWD+jcY3/7TVBLS9XuRXfW0kLWEbGCLzFCJ
         acDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447978; x=1799052778;
        h=content-transfer-encoding:content-type:content-language:subject:cc
         :to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=27s2xkBjLpWD8+IA8go1jnz7Gq8Am1pv6mFOfJSTKBM=;
        b=xnlirryRN2Ef/+di1d6SWMqNJqQQFKyKAHa9x1f/6eYJPVd2WvxJFwD6li6QBoL1oA
         5VAFSBYjyheTwt4TWR2uMd8czRd3+LR6Sfk0kd4YNd2EbrLkfX+ePv+ZVs7e53zsjxKy
         qOzV+nCNzsOqAHNkG3EhG+dlZEwUltMeK47O+WQs7vON3F0u37cIJfhRevfeFJQqZbDb
         k88JP4Gx/UOSbraUpV1smco39hk3hRp+uhaSQgk0Wa57xpS6G8qOGJ5JwfIUs2J35vS+
         VXR41Sg8omgy76QJfslJ4LxNIy+/RjAwlRCwofGkKwHQD0Jwi3YDYwY1FyfkTQgcsT8X
         6+Zg==
X-Gm-Message-State: AB4q+uHGRYW3FrncjrFqxo4ukPB4V/fE4Yk2c1yI1Z1FbX0+ijXQYEij
	nhzaIeRIonJv6qbInqSkg9TWOlbJ2EqXrIHynAskOi926H9B2ZLPP1S7
X-Gm-Gg: AZFdTZeCN3X216ysl8rwrLdLtzYueSSfbSEp0t8x4wiyc+M5I3HJnRTznUkOL8eS8vy
	QR2H7/Ka8dCa7JD0tdy9m7MsN5Al9nDaUrMGOTIKHFfhdZojIgToXKtJ4ruE2AJpwD0v7h5FC+J
	+5oIIwC14PvLh3ddM7U4yw9Crp7/abrsR7YQsgf1aVQ9gn5j+KhTS088Owf+6CQd+JgFMTzB7QN
	QtQKWDkIh50TpSfflqmQ6nvWCw91D4Z4THqFYREkyvB3KscRTB1j7DleFpsXMoopC3KZaTkqalD
	TfFA5/BENmtrqghYk0kVt9CPEBEUDGJpSBZrWc4S6hvoKHQJ361UhWMnmXJyXwP0M/RArPzU34J
	P2FcX3IwRyJUqLO0CSMbgm5kv11JUJayQm07jNkcyDZ2DO3zTM1Bf3iEjWl9R1BO2jarM5QuEod
	8IXN595+a1Ge3w656R4WxjxIm3IyQAYWBpTxvXNMEk5+vfue7erLDMnDPoEX7xLP8kvWeU+ZDae
	K4b9KPVVIV3Qf/o8EFygVJCiWANKujKUAMmapbRWQ5A7Bo1izfBWpdxd7ZzrfGcb55zCD8lo16K
	/LWIwZfqn1iZxGVhmyYGzFIYOaAnF16wpXKrg1Ym1LHEzXmgdETTFXv98Fs=
X-Received: by 2002:a05:600c:4746:b0:4bd:cc5a:d91 with SMTP id 5b1f17b1804b1-4bdcf8ce812mr320684635e9.24.1798447977926;
        Mon, 28 Dec 2026 00:52:57 -0800 (PST)
Received: from [192.168.1.10] ([95.70.132.192])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm357239555e9.4.2026.12.28.00.52.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 00:52:57 -0800 (PST)
Message-ID: <096c2d4a-f3db-47d8-a25a-f1681f1fd1df@gmail.com>
Date: Mon, 28 Dec 2026 11:52:55 +0300
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ali Bozkurt <ali.bozkurt.cs@gmail.com>
To: linux-mediatek@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, nbd@nbd.name, lorenzo@kernel.org,
 ryder.lee@mediatek.com, shayne.chen@mediatek.com, sean.wang@mediatek.com
Subject: Re: mt7921e: repeated driver own failures cause hanging
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

I am not the original reporter, but I see the same failure as in
this thread on an MT7922, and I can reproduce it:

https://lists.infradead.org/pipermail/linux-mediatek/2026-January/102545.html

Below are answers, for my machine, to the questions asked there (how
to reproduce, firmware version, the suggested firmware commit, ASPM).

Trigger: resume from S3 after a long sleep with WoWLAN (magic packet)
enabled. Not at runtime, not under traffic.

   WoWLAN off: 130 suspend/resume cycles, at least nine over 2 h,
               no failure.
   WoWLAN on:  sleeps of <1, 5, 22 and 51 min were fine;
               sleeps of 2 h 50 min, 7 h 43 min and 25 h all hung
               on resume.

The 7 h 43 min one was a deliberate test and was woken with the power
button, so no magic packet is needed. After the hang the card stays
dead ("driver own failed", probe error -5) across module reload, PCI
reset, warm reboot and a normal shutdown. Only removing mains power
brings it back.

   Card:     MT7922 [14c3:0616], ASIC revision 79220010
   Board:    Gigabyte B650 GAMING X AX V2, BIOS F33a, Ryzen 7 7800X3D
   Kernel:   Fedora 7.3.8-300.fc45 (two hangs),
             7.3.11-300.fc45 (one hang)
   Firmware: linux-firmware 20261124
             HW/SW Version: 0x8a108a10, Build Time: 20261027203145a
             WM Firmware Version: ____000000,
             Build Time: 20261027203227
   Link:     5 GHz, 80 MHz, HE, WPA-PSK (CCMP)
   ASPM:     already off in all three hangs (mt7921e disable_aspm=1;
             sysfs l1_aspm=0, l1_1_aspm=0, l1_2_aspm=0, clkpm=0)

Kernel log on resume (7.3.11; the other two were the same):

11:15:13 ACPI: PM: Waking up from system sleep state S3
11:15:13 PM: suspend exit
11:15:17 wlp9s0: associated
11:15:20 mt7921e 0000:09:00.0: Message 00020003 (seq 5) timeout
11:15:20 wlp9s0: failed to set key (1, ff:ff:ff:ff:ff:ff) to
          hardware (-110)
11:15:23 mt7921e 0000:09:00.0: Message 00002ced (seq 6) timeout
11:15:25 mt7921e 0000:09:00.0: MCU is not ready for firmware download
11:15:28 mt7921e 0000:09:00.0: Message 00000010 (seq 10) timeout
11:15:28 mt7921e 0000:09:00.0: Failed to get patch semaphore
... (repeats) ...
11:16:32 mt7921e 0000:09:00.0: chip reset failed

Firmware commit: the linux-firmware commit suggested in that thread,
5cf85776762a (2025-07-03), only changes the MT7921 files
(WIFI_MT7961_*). This card loads WIFI_MT7922_*, and my linux-firmware
(20261124) is newer than that commit, so it is already in place.

I can try patches; each run takes a night's sleep and a power cycle.

Thanks,
Ali Bozkurt
