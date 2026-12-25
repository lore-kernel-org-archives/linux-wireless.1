Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221218;
	b=WyYB544+HfxY6/N3GtRAscICLF49COYBerkyDlM1K1GcMZUiYxNuD/3We3iQx0IMSEg4
	 kd4OMbCCSDzV0aTNN6Mpkq9lc6CDGBZqOFbxOBu+rql3qp/Xn4lMQKeQS4xHDJH/JymVK
	 G4KtYKden9lNxBVo77TsKbAtiJm1gdEmfLxRpWcQHm09yJppbTfnxQDDm54zUDOQ5g9XX
	 SfjScuNAxr7NgcGUaiCq/ptgC5PbnzNbCKYhxt9INtKkuEyTiy0OAWUzG0HFLpkj/QeB5
	 yIKRw0SAFdf369RET5a1BJnSDcWZTRsZpGZT4oxm/I5togTIxcQthhWwdN8NWBDqtdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hM2+XF6AiKNFJ7PSyZc/Mu3LFqVNP7r8PjKNB/+mWvQ=;
	b=euva49bQJnqqeIjEaYMXm5fugbfMThyTJxqA9O0di/pepAjp5C9RQHo0nTOotdoMVEhM
	 Q0+7EP4viAuNPOyYzq2fluii+IkrPJFcme6as5L0In9InYpKNXBRUnWaAJ9ZYPuLOtwfN
	 0IgQZuvtWYsc0wxNzbBAQSdQ7ikwGNuYrf2oV11vbR9F5qrCE9HIojMr46O4w/jLwFofS
	 /w/fwcE24Kej7Onv8LT/1UY7RY478iXMTg7TJVDJOaFoBegdoCDkgbnklmDX3hQc6yWML
	 0pygbNFMaanf2o9y0ghPDXauESLjdlKNVrAqvqrU+jQYRBFHmvSDHAUR7S/2TVf6ETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdZlnsHq;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286CA606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 17:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdZlnsHq
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-926556efd5eso33943196d6.2
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 09:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221217; x=1798826017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hM2+XF6AiKNFJ7PSyZc/Mu3LFqVNP7r8PjKNB/+mWvQ=;
        b=UdZlnsHqy8KwYyY9Tj+s4vpK4CjNVe99hKMdkeAbPqtcv44hWwX+HT6ZH47UU9gOc+
         Fump0sz0sfhARGiR4F9sXlaq2HS0YkMCx+JFZN9mLVjKGNypxW2gUhZY1mZwZcdDF4de
         uITW3KWDEfPYpY+sM/z9gf8IWIFUYLB2R4X90STw390y08Ksh+i9UTDUfJ82lDylpF3s
         3n/RjtKjwYxnHnOaxVv4wXH1TpOjywe0fyD6WlqglfsZsKtkBa7xjatwu5C9mngqZ8B2
         z9i01wakVzUdhKFDkt39FimfmZPXj/H214hsUwmOypExaOtHy2aH93X72mGAcoIFc9xg
         S5eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221217; x=1798826017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hM2+XF6AiKNFJ7PSyZc/Mu3LFqVNP7r8PjKNB/+mWvQ=;
        b=j3jIGjD+aM3FQsJqy8JXE8oFVAvbwZbGcdXXEZSesecKwgkDLpRxFdPEePIy9MizDe
         GQPLZRs/9L692QykYwv6zP95nolsvNmwd3uDZ+gnyh2GwhJZTVRXDd1L/HV9Hfi0ZpIv
         WVe3AK4/lv3MBksKZJEDTk4XkHFIDJ1wBHy+CaNkp2hMAgOVQoNJwbbrnJ4s9FX9J0V8
         iXxoXvM6qpJIkMFchDk91MeQdtoFgLabi5rA2TkhS65tTRx+YZgfI6EGFyEtYjMvQsq4
         3vAXZ8Cv1GnYU+MDOozDRmAuOd6tS7JVdq438X2EM2VXXbcPGjA6+xwWoRDCGxHjBF8K
         XBiQ==
X-Gm-Message-State: AB4q+uHoNviVbQRmvqCeW72P+9OEnCQZ+ZfgjuKtIRP2LED/KHP1GHm3
	iy7/YUFAiZlHwvsA8brmbvaAm+3aTlOMsBGw+4Vxs32mWotV1aQEyKWH
X-Gm-Gg: AZFdTZdakavQYK8dFCyFCesJ3oDcS/nYxfEK4h6DcQEqFTUNjk9W9zhFtLh25QAAEj9
	Nf4wPsFxtO6DPBqov0ExqoeMvwRC5K9wCXMu1KUsnvMsBAeDi+BF+NSNRy/NV78c3PFH1gkWn77
	hTSq5suouuYV3dvBFt+tNgzC5LE1MngR1UAub/WgyWJLE+IqMVAyH3FZlwPBL5nFYfCBJhpkkSO
	0XZpA37ayJpmrtgmTxAYcsZIj9zRGxk8mcq2QKsyvbaW9+R6FM5DXhTdYN5JMoTjUhWfExUcHmU
	bPCmjdGROiMhTAgBS1XdZZnZgaEP9h09jp6VUHLErXhA4Cwd7EE8KEtPgswKG8JH+yjAmpZW4On
	fnhkQIQL5SzEuII9l+uxGCWs/r/9+TH+BRS49RDPHxYA5wmVjUfEH9yzitn9QHeewQMytutznmM
	ApNV6vKMG/yqQd6j6VUwV2IKYq6sC+VlYFFjajIWqtMVYmLqsCpMXWSNYhK2WhEzKfsg2aAfUH1
	I8gU9KjmXwvPvIl+LfbUFNqHgXX+3D0w3u4fiK6zHaopWVK8/DKk8T8si+4nSIGd4QO2XSB7ZC3
	MrizKSHgu41HpcExM/3EB3696xuB9xUcR0VOfaJEYGO1foZuSEpftRLBDGpdFKo/tXndHR0dXiV
	bRDqi0YsbFmrsKPYIy/UMwmo4AjtI0GAmuZVWS0bKFNLddk2RTo7LsqmKVUCRzjC6pqa5QbqcrZ
	1zY6vr9Az3FMEu9lzHs4Rd/P78
X-Received: by 2002:a05:6214:848e:20b0:926:5fba:274e with SMTP id 6a1803df08f44-9265fba2911mr49179906d6.41.1798221216983;
        Fri, 25 Dec 2026 09:53:36 -0800 (PST)
Received: from localhost.localdomain ([172.58.126.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm104564436d6.1.2026.12.25.09.53.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:53:36 -0800 (PST)
From: Dongwon Shin <dongwon.shin@gmail.com>
X-Google-Original-From: Dongwon Shin <Dongwon.Shin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Dongwon Shin <Dongwon.Shin@gmail.com>
Subject: [PATCH rtw-next 0/3] wifi: rtlwifi: rtl8192ee: fix late and early reads of received frames
Date: Fri, 25 Dec 2026 12:53:30 -0500
Message-ID: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
X-Mailer: git-send-email 2.98.0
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

These patches fix the RX path of rtl8192ee, found while bringing up
OpenWrt on an old LG U+ GAPM-7100E router (RTL8198C, big endian MIPS) with
an RTL8192ER on PCIe, used as an access point.

Patch 3 is the main fix. Since 2015 the driver leaves the newest received
frame in the ring until another one arrives. With that fixed the driver
reads a frame right after the index register has moved, and then the check
for a completed descriptor matters. That check comes too late (patch 1),
and the compiler removes it completely (patch 2).

Tested on the router as an access point, with kernel 6.18 and backports
7.2 and these three patches: an iPad works on it without errors in the
log. As a sanity check, not a benchmark, it got 33 to 45 Mbit/s from the
internet at HT20, with the 5 GHz radio of the same router as the uplink.
I do not claim a higher throughput from this series. The driver there
also has two access point fixes for the rate control and the receive gain,
which I would like to send separately. The counts in patches 2 and 3 come
from instrumented builds of the same driver; there the wait was a
udelay(1) in the old loop. The series also builds against rtw-next without
warnings (MIPS big endian, W=1). Not tested: station mode, x86, and an
RTL8192EE card.

I have used Linux since 1996 (Slackware), but I am not a kernel developer
and this is my first submission. An AI assistant (Claude Opus 5.6) found
the bugs and wrote the patches and the descriptions, including this one.
I ran the hardware and did the tests with phones and a tablet.

Dongwon Shin (3):
  wifi: rtlwifi: check RX buffer descriptor before reading the frame
  wifi: rtlwifi: rtl8192ee: really wait for the RX buffer descriptor
  wifi: rtlwifi: rtl8192ee: do not leave the last received frame in the
    ring

 drivers/net/wireless/realtek/rtlwifi/pci.c    | 11 +++---
 .../wireless/realtek/rtlwifi/rtl8192ee/trx.c  | 38 ++++++++-----------
 drivers/net/wireless/realtek/rtlwifi/wifi.h   |  1 +
 3 files changed, 23 insertions(+), 27 deletions(-)


base-commit: f5a117028015ec3f135673e3c2584df4a1c9a238
-- 
2.53.0

