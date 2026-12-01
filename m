Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159443;
	b=EM0x6Neh3zpwrmYlaR1uNfITr0+UPglqLvDjnm99orRbqebOgpepE32AvFWO6oQwxaqz
	 MYJHGWbcDulqxZwRn8+O7PD8vHUU+vdOtHsejYEs8LOv53hmgtiH5ZnLBFHGvcVaKHqqy
	 wxh13tbEBblitgk70u4IV82DIlqDrvU+2z9gmfO4uWsoOye80snBLZUajAQxfPOYKW9Y3
	 +4SRAEQleyYiBtTlE91Mrhm70a0KZ26VC1jn2tgkvtovdeB7iXU60mjgAiKDGBHq9l38o
	 UpXhw6zuu10TS7PoixHgSmeBN1rZ7NfLZtZFE62tIMkhnAd+h3E1oLyCPPHMYWvk5ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159443;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:List-Unsubscribe:From:To:
	 Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=zQrjxvPnm5Uj18tZ7+Hc7oZyfxz++2tHyxOkipt0hjc=;
	b=3vfVFvIH7FG+wc1oDoeU9FOG2ITmgliG6zTwSeb7iKNaFWKOKqxZBX2NCloyEtzfD9PW
	 ev8WMoZAbPnjvfjY88s6W5q1GwhgJEGDk+TXGrITnyJ1xOyHV8pksVVpeU28KkKdVg9Ii
	 a6RWuIIJwxzMXnnJPIJFZ6CekJgzxnvSvrc/rytusDCsffyBTPs1P+jBf2jEUmgSfrj04
	 vDmXiGM401sKbVdbCBdl9ih1YnmYf0GFhXbZq6WvHeSlWdwqaXTQuPqBFWmbodzNh7yov
	 WBnjED/uQ2Vm496v89REuyam4EWeT7NGxwh5uEklb7j5AyA0OIU9u41+Z22BZ4Rszsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=AezkIqds;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=FAB+I6vb;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D74606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 21:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=AezkIqds;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=FAB+I6vb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796159441;
	h=List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=qJgJc2GeWy8A7DRXz/jsCpxLN1qZwQUJj/Hs3Pfp4hg=;
	b=AezkIqdszMB3w3ZTFB9hqFemD96oWpH6xTeLcbNlKGcfbZhbFd9rNuz/cuclG4Df
	LItn1giUFpq/C+PJ2+TAAucaecCXwffrnXt2mHPw+cy86XKLaXqaKwczpnnoOSGaDk2
	xSK+fkeUo7c80BFZlosKhIPrWE0KW7ED2Sky/i8Xbfn1YeJ2s+FevDMhlvexsxTTEJk
	Gx0fuiLc3BoC07Nag4UbUQRfYOoH09CSGd81P+tAdZzJeqrdgTuZWqBqm5GyDwnhKAf
	K3ZoJEaFghDVwOJ5bLEnA+A2JaRzQO5gJN8YJCI7e/9EbfYG4NyG2pH0pjWFDindvD0
	fR2YLFSVAA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796159441;
	h=List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=qJgJc2GeWy8A7DRXz/jsCpxLN1qZwQUJj/Hs3Pfp4hg=;
	b=FAB+I6vbRnEXFFR7SHmqQ6IazBVHnppySplZVQZnrgH1nn3Om33bFpetJFX0FKj7
	k5bHw6D4dZoHZtFEcXD3/iBkOBXQXJrjIPtpZBWAFzCw7x38BnFr/C2zyYW59WwHa5q
	OBKIiRJNDbBuZrHOfdKA+wPCNZSmUG2nbtjgIrrE=
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Subject: [RFC PATCH rtw-next 0/4] wifi: rtw88: add RTL8189ES and SmartChip
 S9082C SDIO support
Message-ID: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 1 Dec 2026 21:10:41 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.01-24.110.104.197

Following up on my earlier thread "[RFC/INFO] Hardware quirks of
SmartChip S9082C (02e7:9082 RTL8189ES clone)" on linux-wireless, this
RFC series adds support for Realtek RTL8189ES (024c:8179) and the
SmartChip S9082C clone (02e7:9082) to rtw88.

To keep shared code changes minimal, all chip-specific behavior is
hidden behind chip_ops hooks and chip_info flags instead of inline chip
checks in the common paths:

- Patch 1 adds minimal core hooks and flags (RTW_CHIP_TYPE_8189E,
  efuse_inverted, fw_no_hdr, fill_txdesc, query_rx_desc,
  rtw_coex_supported(), and three SDIO callbacks: sdio_to_bus_offset,
  sdio_fixup_val, and sdio_enable_rx_agg).
- Patch 2 adds the RTL8189E register tables and S9082C init sequences.
- Patch 3 adds the RTL8189E/S9082C chip core, 32-byte TX / 24-byte RX
  descriptor helpers, and S9082C bit-reversed MAC/BB/RF, IQK/LCK
  calibration, and SDIO register callbacks.
- Patch 4 adds the rtw88_8189es SDIO driver glue, Kconfig, and Makefile
  wiring.

Testing status:
Compile- and static-tested only (no runtime test on hardware yet).
Each patch in the series is bisectable and verified via GitHub Actions
on x86_64 and arm64 with W=1, C=1 sparse (CF=-D__CHECK_ENDIAN__),
KCFLAGS="-Werror", checkpatch.pl --strict --codespell, and a config
matrix covering CONFIG_RTW88_8189ES=m, CONFIG_RTW88_8189ES=y,
CONFIG_RTW88_DEBUGFS=n, and CONFIG_PM=n (0 compiler errors, 0 sparse
warnings). Runtime probe and register-sequencing validation on an
Amlogic S905X board will be completed before any non-RFC [PATCH rtw-next
v1] submission.

I would appreciate feedback on two specific questions before testing on
hardware:

1. Is this split and encapsulation of the S9082C SDIO quirks via
   sdio_to_bus_offset, sdio_fixup_val, and sdio_enable_rx_agg in
   chip_ops acceptable for rtw88, or would a different abstraction be
   preferred?
2. Is the fw_no_hdr flag in chip_info together with the path
   "rtw88/s9082c_fw.bin" the preferred approach for handling headerless
   8051 firmware images in rtw88?

Alex Novak (4):
  wifi: rtw88: extend core hooks for 8189E and S9082C
  wifi: rtw88: add RTL8189E and S9082C register tables
  wifi: rtw88: add RTL8189E and S9082C chip core
  wifi: rtw88: add RTL8189ES and S9082C SDIO driver

 drivers/net/wireless/realtek/rtw88/Kconfig    |   16 +
 drivers/net/wireless/realtek/rtw88/Makefile   |    6 +
 drivers/net/wireless/realtek/rtw88/coex.c     |   34 +-
 drivers/net/wireless/realtek/rtw88/coex.h     |    5 +
 drivers/net/wireless/realtek/rtw88/efuse.c    |    7 +
 drivers/net/wireless/realtek/rtw88/mac.c      |    6 +-
 drivers/net/wireless/realtek/rtw88/main.c     |    3 +
 drivers/net/wireless/realtek/rtw88/main.h     |   15 +
 drivers/net/wireless/realtek/rtw88/phy.c      |    3 +-
 drivers/net/wireless/realtek/rtw88/rtw8189e.c | 1425 +++++++++++
 drivers/net/wireless/realtek/rtw88/rtw8189e.h |   20 +
 .../wireless/realtek/rtw88/rtw8189e_table.c   | 2238 +++++++++++++++++
 .../wireless/realtek/rtw88/rtw8189e_table.h   |   52 +
 .../net/wireless/realtek/rtw88/rtw8189es.c    |   43 +
 drivers/net/wireless/realtek/rtw88/rx.c       |   13 +-
 drivers/net/wireless/realtek/rtw88/rx.h       |    4 +
 drivers/net/wireless/realtek/rtw88/sdio.c     |   29 +-
 drivers/net/wireless/realtek/rtw88/tx.c       |    5 +
 18 files changed, 3909 insertions(+), 15 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189es.c

-- 
2.56.1

