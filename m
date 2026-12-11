Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986898;
	b=IYpfjB1JfnYa18ffn0ANXj2lDwuOXZOQR823TC/9+/IP/oGaEqsPhRa9lJZWw9jx5RvI
	 kwBgRLe6h0A3P7roeXD4HtOQNTAcB4VptRSm9DR1zpe4IokxQknTz0wX17nREesf4wE/u
	 atMcOJlaZTuXAxdBcG01MGgMmhJB+np05t/HFm1iUyQEd8KQevzU+SK6MIIxpTCqNxqzk
	 prJ/GInuTw1sTaxD9eHOSIOmzNsuS9/mcD/oa7vhJPR3WLy6UYxWSj8MRLtvH7nhO/+A1
	 evZAZW2m4XBdCQJNEV49OzrF3e9+y8yr+Jw9pLnbaQ/QpWHbHkY/OeklVIr1P0FD98A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FvByEMUQGsYn4QCpDkQrSyoZFA5448I/62GN8tgxrkI=;
	b=Fg49Ns4/Vsjd1dwyVt5EBU2HhehPnngO4dFpP4P9Dsdfmq/JZnJoGDwwvD7AqegfAjky
	 VX49x5h/EzadLAdMNw3l8sR4fvt0LCnvGpOm47wRX2PvN1Vv0kpaPFuD16a9rYOL5YtAk
	 MlzIlP+eFUhXZoY9Qyfy9+TyjG8EwBPPS5jltBCn9cgZVFw6Fg0Rhb3wU2PMQE1XWrYVJ
	 pAdeRctvxTCGmen+j08lSFyUVMTS0jYjR3y98kBRfGa1t9c6urnbqcduaMjXYvjqm0KBf
	 Gt6rNydA8co1vxWLf4yCX7JAA9Nl0dH3Of4QGvwHDWsEaJ6uq/MOlOKQdgB3AWsa19w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0zVcVuk;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0145606A325
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 11:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0145606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0zVcVuk
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso460672e87.0
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 03:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796986896; x=1797591696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvByEMUQGsYn4QCpDkQrSyoZFA5448I/62GN8tgxrkI=;
        b=U0zVcVuknOyRSlg15x3V3UeABo41ItFA1O2tQskJgAvEdexwOYDSlJ1BX+dAsIOm4X
         0f/TlWTYHo45uPiZcP9gjGVh1nClO+zIAGrc504rdIMQXsBSP1Jof/KgnIVyiVjBLXen
         urxzwVGMOtVArsVewLbL0cjREJC8A2pke/A+0grmuPtJCWWmFWwenErq9vOkpFQ3SDVH
         ZMHS5JbRFuKk9dZzwRt1FeR9sHDTFT88lL7zR+marMTG93z2Q+GBPypkqYjkAbGOwVbQ
         eReZ3lGxXUJCFCiScTJLF+Q9TKJCoiYzB10n6yQhz6GnchMVuhCB1DUbAHCiXJQqnFHV
         AULg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986896; x=1797591696;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvByEMUQGsYn4QCpDkQrSyoZFA5448I/62GN8tgxrkI=;
        b=cfS6Z9dTYujG4Fon7q30bd1KoYrOFvSmeThiXvG64EKYCEocn2w/wkGJrfAUpsFzl7
         2CLq2LdYnB9sWDtdxSjr8MB0eecOYznTodjgj8O1FzK3bDIQELTlI8/1qsUUPKOcWeGZ
         za+aGgBYetIcjE/fKd2RlnQk3KVCc/2/iK94r4Mu5Dwrt9HdIhyOcX/J5TKRd8G/AoJN
         Xs55rM8FtqMJvfHdbuSDeIY4FkIpy2mVlO1OKBCA8o1z+olvYEV2kzrnEeqUDIr1DmVU
         r6jIVXmzDajx/k89C58UnYws+wdQnH6hRkarKPgzeRGTlAPaGVhA1q/Z0o9Q7Wv79iew
         nUmw==
X-Gm-Message-State: AB4q+uEXv/QYCyfEJ1e1YK9drWC3KTlk2B9CcUgaDhQ3wp6Uc5xpuFVw
	bNMTLNz3MVthElskMnvzbdzK/FdIY8xnbm6tuDoxeaSriZSoWZCPUnbpFR4K5zb8
X-Gm-Gg: AZFdTZfF9utjRW7YJL4YW2rVfmrVP50fRoR3wA74mU3pVb8dCAlna7mNLjp/2dYAGJB
	NotvPYB5CaqkY/3SZiaSJFuPfw9Xm8mM0xd/jLB/FVdYIQ39Uu1CXfClERhHlSPSP+jJzGqPlJI
	MQExQDZ7HarJWHUiUp0cL/CIBNcjvLavjXhabKWiaGy3AYPRMIwrQ2E/oP5ENa3v2HkATajIZbC
	RO7C9FHQzbrb/hwwMdxriMWv3dJsI5nB3eLLLNXio2c5Jgi1E9voSFvB5umj4SeUGz4BxlxmaGV
	1oDUzBYNljGm5/a14PLQo4flYdzUQ+LxLtUBiRMy4LgB5hmdw6hihLlc3k4M0JWCAAus4AFWrxI
	/trhUBLukXrKUo8uabQbywyRSkQA9/DGKqmP0RiI0emrpGKnpl3s2kNvhkUsrjVWrwq4T8/LQ5L
	6PkhSitZ94yrH84bA0tfkmdE4QnPCFBAX05o3lLA0BSYpUqLwkFBnwT7Ri88+cpfgtNTEx4yNGz
	DjelIid1UstfuBQ/BS4oBWvODIqZG65n/f+vlSijhjK6pn4pPZ2y4gwueAbRt5NMOHAtjFPG5RN
	3diJBu4Do+GM7mcBa0wokQu8vWEVGDW/6WVZ+zrPtf4F5k09pa3dmXHnZJpOEt+svg==
X-Received: by 2002:a05:6512:224b:b0:5c3:17b3:3772 with SMTP id 2adb3069b0e04-5c5055696f7mr530998e87.63.1796986895425;
        Fri, 11 Dec 2026 03:01:35 -0800 (PST)
Received: from zenbook14 ([212.104.185.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm6371793f8f.39.2026.12.11.03.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:01:34 -0800 (PST)
From: HexTheCode <alopezgarcia380@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-wireless@vger.kernel.org,
	HexTheCode <alopezgarcia380@gmail.com>
Subject: [PATCH wireless-next 0/3] wifi: rt2x00: fix DMA hang when the MCU sleeps during a transfer
Date: Fri, 11 Dec 2026 12:01:11 +0100
Message-ID: <20261211110114.21557-1-alopezgarcia380@gmail.com>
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

On a RT2790 PCIe card (RT2872 rev 0200, RF 0003, firmware 0.40) with
power save enabled, video streaming hangs both DMA engines after a few
minutes. WPDMA_GLO_CFG stays at 0x6f, the link drops, and the device
can only be recovered by a power cycle: reloading the driver fails with
"WPDMA TX/RX busy". With power save off the hang does not happen.

Power save is off by default on rt2800pci since commit 93b6bd26b74e
("rt2x00: Disable powersaving for rt61pci and rt2800pci."). That commit
was described as a stop-gap: power save was disabled because of failure
reports on rt61pci, and on rt2800pci because it "most probably will
show the same problem". NetworkManager enables power save for every
connection anyway, so users of these cards still hit the problem.

An event trace collected with debug instrumentation shows that the hang
starts when MCU_SLEEP is written while the TX DMA is busy.

  1/3 stops putting the MCU to sleep while the DMA is busy (the fix)
  2/3 resets a stuck DMA engine (DMA indexes + PBF) before enabling the
      radio, so a hardware restart or a module reload recovers the device
  3/3 lets the DMA watchdog detect a stuck engine that does not flag a
      coherent error, so the hardware is restarted automatically

Testing (RT2790, Celeron/GM45 laptop, Ubuntu kernel 7.0.0-48 based on
7.0.14, out-of-tree build of the rt2x00 modules):
- Without the series and with power save on, the hang was reproduced
  several times with video streaming, after 1.5 to 10 minutes.
- With power save off: no hang in 33 minutes.
- With this series and power save on: no hang and no warning in 41 and
  34 minutes of video streaming. The second run used the modules
  installed with DKMS, after a reboot.
- The series applies to wireless-next and each patch builds there
  (rt2x00 directory built out of tree against 7.0 headers). I have not
  booted a wireless-next kernel.

Not tested: other rt2800pci chips, and rt2800soc (which shares the code
of 2/3 and 3/3). The detection in 3/3 has not seen a real hang, because
with 1/3 applied the hang no longer happens. Details are in each patch.

Something I noticed but did not address: with power save on, the device
seems to sleep through most beacons. When idle it receives about 1.6 of
10 beacons per second, wpa_supplicant reports CTRL-EVENT-BEACON-LOSS
about once a second, and the AUTO_WAKEUP interrupt never fires. This
also happens with the unmodified driver.

AI assistance: this series was developed with an AI coding assistant,
Claude Opus 5.5 (Anthropic), used through Claude Code over several
interactive debugging sessions. I described the symptom and ran every
test on my hardware; the assistant wrote the debug instrumentation,
analysed the logs and traces, proposed the fix and wrote the code and
the changelogs. I have reviewed the patches and take responsibility
for them.

HexTheCode (3):
  wifi: rt2x00: rt2800pci: don't put the MCU to sleep while the DMA is
    busy
  wifi: rt2x00: rt2800mmio: reset a stuck DMA engine before enabling the
    radio
  wifi: rt2x00: rt2800lib: detect a DMA engine stuck without a coherent
    error

 .../net/wireless/ralink/rt2x00/rt2800lib.c    | 33 +++++++++++++--
 .../net/wireless/ralink/rt2x00/rt2800mmio.c   | 41 +++++++++++++++++++
 .../net/wireless/ralink/rt2x00/rt2800pci.c    | 34 +++++++++++++++
 drivers/net/wireless/ralink/rt2x00/rt2x00.h   |  3 ++
 4 files changed, 108 insertions(+), 3 deletions(-)


base-commit: cf8d283d5db69d013f68d308a08494e48075f6a6
-- 
2.56.1

