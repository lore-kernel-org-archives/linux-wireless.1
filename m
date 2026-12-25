Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209497;
	b=oY0fjg71c8gY3KsAOQo2IL87TpBJpQlui9ORrcSEdKwhBPpaIhvshV8oxsOqfaA4MXJv
	 8DI3G18e/HdUwFcs6HizeVItYjPgyykr3XowZ35ovXVGyHkrSGIJj9j3Hb/FNgaAS5rs3
	 4H2ZqQVsXXN3zg83Bch1Z+mZWFfs608aFCDWqGkdrdN89iXFASZ99PWvDcAdLCeHWV398
	 jvVdj4uiwg4lzOtQpaf88xguAlA0pvqPA6RBratgKuLrQ67RAEDL/jEyP2SF5yItsFHXp
	 7hSvEkew0TVupxMPb+7LRSlxTWWvbnwfR0yNZ+WCcNcwp+/xzVJZrbZ2SB6MtASS1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uy1vE0By06Hh8SdWC8b4sRsXQHsXvqsrBbryUgyRIk8=;
	b=BO87xjbZIJUfObpuntNlSZigO3swuZkOXZFrgRHOR9IvPIOvitiFfhNB5gFsFRF4xFxT
	 jbmLwLCpJ0tOZcZ2u17cSiziVOMtb6xt9cgXeYINfH2RKPKJIMn2KrxYASHtLQjdMtSO4
	 Fv2iHK8nhYoPNJbdimETo7TEWqAQyqPO7RUERMd4RI4E7uvZGWLbzNfC3GescjJYH47tG
	 056xjciPYfiBldOiyZJsOg6NcY2Abnmu91gT1QM22TGgTogBE3qFIs7kdGAQgVJKTyNc+
	 OskTrxdIoeLwEPMIdw6zSkMSTqi4CPeV2XP9W8ELgI+1k7myZB0gfaaIrEKR898zNBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZWLrJ9+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932AE606A31F
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 14:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZWLrJ9+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1919987f8f.3
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 06:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209495; x=1798814295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uy1vE0By06Hh8SdWC8b4sRsXQHsXvqsrBbryUgyRIk8=;
        b=oZWLrJ9+rbgFLWTdNetYeDa7Zf7cQgfG1FYC2sfsd/wPjOMEr4JayJ1kcvKc5uZbKt
         CUIrjhcgTEk//dnlfnFkZvaTvC2fsuMX9D+UpH3BCQyXFYWzCg40t297e2BFEgth+78p
         dqVT4bIO9ra4b494kHbZOU/3ARCPE+6llH7I2Dc8RgpdmcW2B+goLt/eaiGcocnRXD5s
         CC7p5FRyajK9IR5xg8sXkDgbOFekKcHQtn0kCejflP96FrxighxDD1XsFt9QnUK0DWwl
         DhE7tfYygsvHVpbV8XfjIJeeR8/y1q5cUfpWYL/MDjtyrG2Xh6VDJrcQi+Sj4ZpKU/2A
         VJVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209495; x=1798814295;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uy1vE0By06Hh8SdWC8b4sRsXQHsXvqsrBbryUgyRIk8=;
        b=Lpl3tlCc1d8QeewpqpVN5v7Pgu3mcxB6CZUQfnbUcVUIGAFXRXXQFtnCMPwLrrtwov
         bqedsxpVex0wrRltg3VD9Hf2/qRfZTl/4KSiKqGHqyOtkoJRBctH5G1KbcWGvPKWDOCp
         7sYotYsNC+snzK7dJ+qp08V79BDYnTF1fYHBbaEoj36uvB3NbD+rTVQZBgqnYotslFPf
         bwRiahTn4OnTqjVDrO4QtC05TzowD5zYZW2cCBdSq8zLWVtwwYIZlu/BCxDVOYOxLaM9
         DwKXyPbv9xYZ/b4AUyZbz/SHPws5031MmemoSLxef5URla2Lgz16hRG7qfW8nqhyIp86
         Lwiw==
X-Gm-Message-State: AB4q+uHrf1i0vVAg0IpCgMAiUtWX4CruGEEgfravTcfQX8QiCaZmA6J1
	/ydB0R+uESEJDSUb421Y1pUkwW6zRgsQ/XfX0cxGI7ssUd4QcOT43mDj
X-Gm-Gg: AZFdTZe9LgNThy+fwbW8PuRAc1mbWBYR1x5qGWLxB/lTfEmxVDk08EpdoLekxXvcKYK
	4ihoLiAGdl42cpbppnHF1Mg6O57QgaFISe+mWnRFVEizHlbzw+poawVKRLy4fX8HUv5Wp6xRSFp
	9oOXiuGwiZWJxQVpCUMW90nuaYEd6CieCMxiSk7M7/yiJ4Ksn7CfrbNr3jI5Re1KGanWoPRTcSM
	8ecWjPC8NFsz5zJKLQ7G2IFWY2r4fCRH3R0eViWvnw7xwv+POeBJ0yJusg0bewkKeLMdUYh/Mn9
	4C2TqQP2U7GkymW8H6o33iDpn9zfuqLJgQS7kJqnYksSqQILbGWkdISAWX27rLGRLNF4m4uBg/A
	z5Y7xOSBH4KSxcOH9NY2Mzg6bzlfgNCOcz9xm41gZTl1QwOKioe2uuEpZupporj5YLm2KFMn2rP
	yvWDCVY6XTrRZNuBbLijftRz8rEIPIoQzUJnSxM0KcRSGK6LCX72DU78QL8rAzJ5xgqADQwUAIZ
	3jyUvko4h7GiXQdWCBkijJ9NbAA4kBgp5yzlYk1nCIdlDR7x9dIZoaNyQtAbOI7wO00PRywohBP
	SWjFUFPMOerHltyacRg3nVn/pahyA3wMRl3E+hIeqU3fHtoCQmtW3oeO/9M1DHH+2+hdvyvobE3
	MLZ4R0hsnJnvgGBYriRV0KhKai0w59dQyESaqB8o0xWXdIgmSsFM7W59nybgTNxsRu9B/JYD6jT
	7PRtuOjte4bpfrNt+gI+IyIKdTSVayuYRntddli2o9kcLMkO6PkDcgj46+lJcq0Xlmr2nEoMM/X
	4c=
X-Received: by 2002:a05:6000:2c13:b0:4f1:5b81:4dd9 with SMTP id ffacd0b85a97d-4f15b8156c4mr2349049f8f.22.1798209494957;
        Fri, 25 Dec 2026 06:38:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz. [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm33979241f8f.46.2026.12.25.06.38.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:38:14 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com
Subject: [PATCH 6.12.y 0/4] wifi: rtw88: usb: fix a permanent RX stall
Date: Fri, 25 Dec 2026 15:38:09 +0100
Message-ID: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hi,

please consider these four mainline commits for 6.12.y.

On USB, rtw88 keeps four receive URBs in flight and allocates a new
32 kB buffer before it submits one again. When the allocation fails, the
URB is dropped without a message. After four failures the adapter
receives nothing until the driver is loaded again.

I hit this on a Turris Omnia with a TP-Link Archer T4U v3 (RTL8822BU) in
AP mode. The network stayed visible, but no client could connect. The
chip had 88 packets waiting, xHCI had no receive transfer queued, and
the log had no receive error. The router runs Turris OS, which is based
on OpenWrt 24.10, with the driver from 6.12.96 on a 6.6 kernel. The code
that drops the URB is the same in 6.12.y.

Patch 3 fixes it. It reuses the buffers and tries again later when an
allocation fails. It needs patches 1 and 2, which come from the same
series. Patch 4 fixes an out-of-bounds read in patch 1 and is already
marked for stable.

Mehmet Fide asked for patch 2 alone in October [1]. The request was
dropped, because 6.12.y does not need it without patch 3. It came from a
6.12.112 tree with its own backport of patch 3. There an RTL8822CU in AP
mode gave an RCU splat without patch 2 and ran clean with it.

Patches 2 to 4 are unchanged. In patch 1 one line stays and the context
is adjusted, because 6.12 has no rtw_rx_query_rx_desc().

Run-tested on my router since 25 December with patches 1, 3 and 4. Its
6.6 kernel has no WQ_BH, so the RX work stays on the old workqueue there.
The whole series is build-tested on 6.12.123 for arm and arm64.

6.6.y has the same bug, but needs more changes.

Josef

[1] https://lore.kernel.org/all/20261005145604.134614-1-mehmet.fide@gmail.com/

Bitterblue Smith (3):
  wifi: rtw88: usb: Copy instead of cloning the RX skb
  wifi: rtw88: Handle C2H_ADAPTIVITY in rtw_fw_c2h_cmd_handle()
  wifi: rtw88: usb: Preallocate and reuse the RX skbs

Maoyi Xie (1):
  wifi: rtw88: usb: reject oversized RX packets

 drivers/net/wireless/realtek/rtw88/fw.c  |   7 +-
 drivers/net/wireless/realtek/rtw88/usb.c | 133 +++++++++++++++++------
 drivers/net/wireless/realtek/rtw88/usb.h |   3 +
 3 files changed, 106 insertions(+), 37 deletions(-)

-- 
2.54.0 (Apple Git-157)

