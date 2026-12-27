Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798385555;
	b=5ppTkB5f9a51UiwJtIDcCKfJeFtOPB86IYBL1kcvmJhpY/n9Rd5/D3QfHH81XUzDpzM9
	 NUl/oEO2n3Y7WZJI14KABAvuiQP6Q699yZg/JHVYdPXaA15lszXAYZ4h83RtYICAI5JoT
	 DGPq/ahyUpGnPOShY2HhGhDupGAepFVC+GEnrdtjaTl2BN5/znu98l5iu/JdXfWw5CT6R
	 waAeYmEKBJezrkeCw3S+drqy8C3LDMTFR0p0X6lCZpPvKjAkylKwq3sgfgUXPizm30WB5
	 mgATL80ffDTpt3b/pMFPvo9eFFPLXF/sHaO/Dcp5dAM5x7ntFcih2v36VrtHbja4i1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3BBifczxXawR9yb1VEeY+a4FCKY24Z7R0hjMkv3sAPw=;
	b=iwLoI0hKrDt8r39le+uddoW5zNCDmG1B+Yb8iIP2yBHouM8C38T9LqrItB+2oHi9M9+d
	 QfKjb/tYMVKOi0mP0RJAwh/SICi+F+TZJ0xNiXRpHuXHZs8+G4m0mL42lnuG+6BOB8D/q
	 SLWWvbCZMBqlsGJGRsz+yleQvcV32BUAr0fku9EZpyOpnlaHs9zNR9bny5uK/YSAl5EJr
	 JEhSBWq5H8d3xI0IKbGQSUYT0+TjumwskIF244N9rPcEGjilfvcqElckKnQmcWOHymWcn
	 naTxOF2loA3jKbgAjD+txX+Qa73WGHz8lWqCuG/TOl5afdXUm+QcX8kMjUcP23qgSIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FtUk8Tf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9E4606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 15:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FtUk8Tf
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so6915370eec.0
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 07:32:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798385554; cv=none;
        d=google.com; s=arc-20260327;
        b=GXuRZjaUaj3i37NPscWRJ3JahecwBkQNi6qf3vbOUzwkntN39xw7OLdhylCQGKybKn
         6ienT2fn6RjfwDFC3BW5BteXQycJ8Wrec7P2ww1csWJ8fjlDV4g3STtfyft1NnsrYMWs
         EX7wVp0qSnaSPthtR+VDT3OstS9nVH2mGdQY1cJPJ1/I7ONS1fkCYbVNqAENswOIhbyx
         b9Y3pfZOPn0mitaArOt6E9uch63ktulM2B3SNSEq08e2Z/XitASvx1Vq7NYIzU3v/d2x
         UaWUO0w1Tp6h6DKaQX6GBCCQMccEM4XQbqojYidVrqYC/XHsHtUACPERjp5yloAwhSep
         hSZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=3BBifczxXawR9yb1VEeY+a4FCKY24Z7R0hjMkv3sAPw=;
        fh=Lr7P+voBfbOEiiPJX0Sd7uFmGIPG6rx8RzHLtbv/3MQ=;
        b=DfftKxpK3+GeT6JrdAp4Hjbf++wkGCMjX3XznRrP25EkL3cmGKseSSS+LRpgVH8UgD
         TU3UMiDtzd61VPwcojfoW/Fz8TcKtjtVr4Q5piuvIiPVmwhzv1XfjXrj/dDzW9KdkUxG
         mGn0BU2ecNTMh/P77twp0JeOSo93GHPEGULRmSsephEZdIimYnhaU2R1dyFFdf5nQgHe
         PDcP9CtuvRmU/mgRtSJEEXby5ggZDvGGS3N06TRpX2iXBnU+9LXf4isLBXMCpATqMGR0
         sQ+wbiWxW9v8c78eZKoTNyDAh1v/sYRpQ0qkHtd8YUQfRlRAufBkBmqSBQwG/pzp2CH/
         tb0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385554; x=1798990354; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3BBifczxXawR9yb1VEeY+a4FCKY24Z7R0hjMkv3sAPw=;
        b=0FtUk8Tfum07lhTPg1c9xza+bXO0b4GNo8fo7dc28VA9OwBMt26rL5DR1HPZRVbdw+
         Cjt6oX0RrQOfvL4UyZEBqqjSxITreGb6CI7gnSzOI1adQ9KBo/VrFxyYj2fUxNUnpOsb
         ikzbyiO8058yS56ZlXxtHU3u8dhGmW7bu1C6u6OPDI5YSWTzDvv6r9MbUr0zpThi7i9M
         kqzQ25Znj2do7G4ef7yFL+qSu247Ca5Wj34DzWEYOaxKyfPa4Gi6Os7YR1MQep8aV/jY
         r0RNHAybhq1EzAmXa/G378/HcEIHbp/ckC2s6PnETiGfPA7f6oQyG6AYiAJWEiO74ECt
         mUow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385554; x=1798990354;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3BBifczxXawR9yb1VEeY+a4FCKY24Z7R0hjMkv3sAPw=;
        b=Iyd466UQ5r72m48667CNJdRre4nPYZPWAZmZ7r381x3yTh3u2bSu3HIr8ddNCCOv/A
         OnPau4le5hlzjYx1uuxlVZq6nb8ecoYY7fOyc5oCN1xB0wFZTc1bKX/+/fpfEyj7hsWj
         TMfr4pIPNMisNf7iI+hlU0XwiCTUpIM3cnYjzzoO+LC3paeifxUI0RhL6k2F+5tVoRLf
         8HkQRhIGM6zR+BqQY/AwhA4LfUNmzkURE8C6IrVllAav9ZMfEWYnFgj5pT4yupqBhzSL
         A/hZh9GrMxg5BzmNe+BdP5xVj0tE2mgk/rmnmDhnNmiejtSF0KLleFiX93axF4pAbwik
         eREg==
X-Forwarded-Encrypted: i=1; AL+hErHACEdOaxFpAgunmC0YqdQiSxwQPflgrIXtGe9scNsGBeA04aqo8ZMHMmZa4+IuG8TmbeVu8JgdyaDBbzGz6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHChn2buK1Ceb63IGgiBFmMIqj27F3KVsWLo61u7RB7FTFz//Cg
	OIm/rxDmDR4sLTbR5dkl/lPTRS0dfgeHVSjkqprxpBLZQ9TgAu+rAvD/TMGX75hjq8a4F9UQRWX
	HRXN/201xLj7pvl6wVAc8W9vlWIB1594=
X-Gm-Gg: AZFdTZfWGYeZpyBW56BngF5jRW97XbL2m7OhoEKJI3sjWM705kZ9yFLAsiD2JwBHlu7
	Il+IGi1kkFAQoJVDYKjzIdx9ncN0c5Ybtf37RgUIB0l0eg1FflddZ5CbEskln1OZv67uBWuOIxT
	NYWdmJQFIwJikCJlDJD9nlxmuy9RcCBKeuk1MUF0godVVkV++XG/SwNqXskuRu7NSu7nMJ6f+b2
	MpjVpngW6zoRuXh6ViytAKcIJ+UfKhcWODUpgrfWCAoJLEZsUoW+ZAsUxiEebsq3ukTxbcQ91VB
	Xm2p4kuIEnk97WRZVJw49IPg5IyYJohlmK3m8vNN0o1nNpA2oZ41H9ZyrF/wq+eRsraA6nVWV76
	2Bf+xd6/3yd2uSVDCCQ9z/4Hkh8HrAqD3/GalvGHyyENix9vPIHMau54z101d9xEJsrcr/AYKb9
	GJaDHEZEvl8g3LyLQGUuUeJDdZpy268WZIajs9y4lSjX150FVmZQRJgQmgCSmZ0fNKlchsMkE61
	MYaqtdYGgVSQJlWcA8oeYg=
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id
 5a478bee46e88-38b181ec751mr26760433eec.3.1798385553583; Sun, 27 Dec 2026
 07:32:33 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Alan Almeida <alan241093@gmail.com>
Date: Sun, 27 Dec 2026 21:02:20 +0530
X-Gm-Features: Aa3M54qDMv039hnnYQ4pVixQhOgJTGIkqfa65aWGTG-3HrVZ79Te6k-LPRDVpbw
Message-ID: <CACfKefA0_-O=nynrw+BCuC7BqMSXRrdMOCStBRjdmn7A9mBCPQ@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: rtl8xxxu: keep group keys in the default key slots
To: krzysiek.sokolowski@gmail.com, pkshih@realtek.com
Cc: Jes.Sorensen@gmail.com, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Resending in plain text, as the list rejected my first copy (HTML).

This is about:
https://lore.kernel.org/linux-wireless/20261220-rtw-next-v2-1-cd1e04506a1b@gmail.com/

I tested this on an RTL8188EUS (TP-Link TL-WN722N v2/v3, 2357:010c,
rev D, firmware 28.0) in station mode, WPA2-PSK/CCMP.

The AP was hostapd with wpa_group_rekey=15. The station joined while
the AP was using group key index 2, and stayed connected through the
rekey to index 1.
I sent 20 broadcast frames from the AP before and after the rekey and
counted them on the station. Slots are hw_key_idx from debugfs.

Without the patch:
  before: 20/20 received, pairwise in slot 0, group index 2 in slot 1
  after:   0/20 received, group index 1 in slot 2

With the patch:
  before: 19/20 received, pairwise in slot 4, group index 2 in slot 2
  after:  18/20 received, group index 1 in slot 1

This is one run of each. It is the rekey case that Dominik Ostafin
reported for this chip on 2026-11-30.

I used the rtl8xxxu sources from Linus' tree of 2026-12-27, built as
an external module for a 7.0 kernel. The only other change was removing
the body of rtl8xxxu_dump_action(), a debug print that does not build
there.

Tested-by: Alan Almeida <alan241093@gmail.com>

Alan
