Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321556;
	b=C+1mXaFEPuLRtolTrKC0HFBoMPbM1JpcfspqSND12x1vwnx3FMR7cOQiZYESzr+ziSWm
	 MIaMaFAO34T0mXCwiF/LV8v5tF0RozExkxwQ2cDdfJ365DBJtyr8vwmV1OO8d9kdsIwB9
	 XgXF6DssN/XbayhSfXH9aVibHj6OzIi/Q+2UoJ24ilEncxn+QTb8kMn5gO/kUtBzx7ptc
	 CcUND9p905A1RqmCfZXZvmTWYe6Tga6wbZ8aj4XXswK1mT0ZxyPaKCKJUrYBNQ+9GZ2dj
	 ZNO1NjdtAtwEubqjnVgZzCpn/+0PdkmQDkWtZ62FOH8P9mfu50Lr5BnWEvQSZl3ZHPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6P1vWLcXCQb9I3+54kBiZUpEJoJSaUxsMDQYRoxEIr4=;
	b=F9WmOpkMYAts0pjY2b2JoTE43JcO9MRsqke0cLmgoXHqqwHg9W2uqURr+tRpVxDdKI6G
	 x3aHcl8RbCclGeqT1sVw9XrRligktmaL6guJH8qFlQsatFcvZTad8PtOieaeKQzAPaxF5
	 iANOAWXikM9rIQF+0y09P7Pm2UD+I1aiKfid/M23iToNYjHFkOl3KFen143DhjB0MY8KP
	 csIHOYQFrDdNuxzzrm1cUewUtfPJoeIDM0ut+c4PdGYfDHj+FKo6sl2WEuzvmzQpRAcfl
	 pJwslEGAwU1u9s7sg5jTMu4ijC/tkc7Ot6XOA79DERkbzF5EyP3aL45RnLEKPscdk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONPB+ST6;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F300606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F300606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONPB+ST6
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c5c5ed6aeaso2501976e87.2
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321554; x=1798926354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6P1vWLcXCQb9I3+54kBiZUpEJoJSaUxsMDQYRoxEIr4=;
        b=ONPB+ST6z38nhms2m2bbWl3B1mFgnHYz9WVzRnBNOIAbEWRWor5R8EY/DsAoEzPPNF
         pa1Pnc9dt9yEJviaOKu1obDLwFC9G08k1B4rAkmyPqfYpcoXf2zU++JA0XzUPBuxLNKT
         QUvG1b5XP85IljJdbyyoVbTl4G2iF4yNrfxavpOEiDpqSUDYAB91JpSALUdj9CZnVQPu
         tgmkPbnC18t4bfT6jxTBztqaWg4ShG1/K/ee9cYjIeJoVwqOtzFBUs09m6HQYlN/ncNh
         FRiXH9qN0FuuF0RFzaD1SPWNUfZWhm8fZ7+BmD5zyDki8CSG6quOz6g6eEZXNhjJKR22
         nFfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321554; x=1798926354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6P1vWLcXCQb9I3+54kBiZUpEJoJSaUxsMDQYRoxEIr4=;
        b=2O2h4lpHO0yUX0VHUdHI7ffdX3HxLE8HzQSxDL0w//HWfX1D+Xj0nAkCc4MkJ3GEi0
         4MqFZ6wTZS9Jggx6t10zW02r0YZKAHXUTkh/u3B6bkLn2YBrqIxRKuaISWCYU3ER/nyO
         3EwY2FWxbxGntpXkQTv0jNpvziaWc5viZCHcl3ZVQHV2UL6aw+v+9ii11vgT5boLtkSZ
         +FL+ymBhetUT0Yv5/h58bpIroTmVpYbkrligxbyXJ9MdQLAjBSFRHN1v+BwF6z54qHVL
         xRporTtV08rAh2vQNdB6xztwJOa1qTu5vfafA2+fbIcqJtrDAnq0+stRv3pJ0VmjNwI5
         5zlw==
X-Gm-Message-State: AB4q+uFM/LaewKBA9fAqY6wWMc5V4eWW3QA5dh9ynyOWJSvdYm+UJYZM
	nocjZCSnUndEU3g/E/kSnrHv6YZLUbZayNTUZcb/hsQD1l0B64rA/rCx
X-Gm-Gg: AZFdTZcyJQnWrrdeKi93zrJLc1WcPZFIqz9/eiz8Ac+tDuRCSnpx8xikcpGeAEXByvw
	orPraARhhyyqnG+JTBqqhqSNqtejHIhJy3PVIJuX6NsbCpREdQd5QBVMESQt7VM9uTNLXSe7ku3
	CTnRYSuXatJLbRY5KKIWeA2HIspKfOi24aKnsemUm6oqDz9kMXioX93EdZefpn+TUmUFWicunHo
	8keMIAwQ6AbIjfYgJM79NTUlEDF2pIm2hmKxdKhIXl8Ob8X2UHRBH7wiKBWqSplAwrcCTUEBOXh
	Pg4M9+e/U2eULgK6f08xmIgN01Oja7JRV2fGgexvptnGQnVHz8lLITcCUtt/P+A3Yy8gaipZn/d
	deq6vXst4aC6RFSzfDFN90FaLOPdUHQ58TnjibDLAqp3gAlEIsj+kbDKJwi/bKd8to8f4IkEcJt
	bGNC6XyplCuv3x9RBrazjbOCqvGgoB/WB67wINnsmuBIu613oxS5EraZuONh23WoJkfYdIz8d7J
	Eq+1mnYl4HxYx40+L1eKgq97XeZkHvJjdm/fAfQjN2KiXQC0SWn5+QsPfXws1KqUAq/1E9FdqXR
	EDNaS85rt2pUC0hcn7EBrpx5IFTqGTL7yesHJApvADabGgEZDUBWXxAhfR4F5Qss1JXik56eH8c
	Iy3sj+SbjkVGEoXvg9aQVMKOOnskDd9Usnynkrj7Itcs94IbD
X-Received: by 2002:a05:6512:b9b:b0:5c5:cb38:ffb7 with SMTP id 2adb3069b0e04-5c5cb39004dmr2593144e87.34.1798321553924;
        Sat, 26 Dec 2026 13:45:53 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5ddc8f0a9sm1104363e87.25.2026.12.26.13.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:45:52 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com,
	linux-mmc@vger.kernel.org,
	ulfh@kernel.org
Subject: [PATCH rtw-next v7 00/13] wifi: rtw88: add RTL8189E/S9082C SDIO support
Date: Sat, 26 Dec 2026 22:45:49 +0100
Message-ID: <20261226214549.244656-1-alx.linux.dev@gmail.com>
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
Content-Transfer-Encoding: 7bit

This series adds rtw88 SDIO support for the SmartChip S9082C (SDIO ID
02e7:9082), an RTL8189E-compatible Wi-Fi chip found on Amlogic S905X
boards. It uses the legacy firmware file rtw88/rtw8189e_fw.bin. The
Realtek ID 024c:8179 remains excluded pending hardware testing, and
only STATION mode is currently supported.

Known limitation: TX_REPORT2 packets are discarded for now. In
rtw8189e_fill_txdesc(), USE_RATE is forced to 1 so transmissions start
from W5_DATARATE (the highest peer rate) with hardware rate fallback
enabled (DISDATAFB = 0). Dynamic host-side rate adaptation will be
added in a follow-up series.

Changes since v6:
- Patch 06: Address review feedback on rtw_sdio_flush_queues():
  * Extract the drop path into static helper rtw_sdio_drop_tx_queues().
  * In the drain loop, always call flush_delayed_work() before checking
    whether selected queues are empty so frames already dequeued by an
    active worker cannot race with flush completion.
  * On 100 ms retry deadline expiry (e.g. if an active worker pass such
    as the 8723bs OQT poll runs long), warn, cancel the worker, and
    drop remaining frames via rtw_sdio_drop_tx_queues() so nothing is
    transmitted across a channel or key change.
- Patches 01-05 and 07-13: Unchanged from v6.

Link: https://lore.kernel.org/linux-wireless/010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com/

Hardware verification (v7) on Amlogic S905X (p212, MAC
b4:04:18:xx:xx:xx), Linux 7.4.0-rc3-s9082c-test-gdea7bfe95866:
- Boot/init: Firmware version 28.0.0, H2C version 0, zero oops,
  warnings, lockdep issues, deadlocks, or flush timeout warnings.
- station dump: no bogus tx bitrate reported; rx bitrate 65.0 MBit/s
  MCS 7 at -47 dBm (avg -46 dBm), 0 tx retries/failed/beacon loss.
- iw dev wlan0 set bitrates legacy-2.4 1: Operation not supported (-95).
- DebugFS read_reg (>10 s post-assoc): 0x0458=0xb972a841,
  0x0026=0x3541, 0x0440=0x0000015f, 0x0209=0xf8.
- Isolated wlan0 iperf3 (15 s, eth0_tx_delta 452 B / 586 B):
  Box TX: 27.2 Mbits/s sender, 26.1 Mbits/s receiver, 0 retransmits.
  Box RX: 30.9 Mbits/s sender, 28.9 Mbits/s receiver, 0 retransmits.
- Flush test (iw dev wlan0 scan): 11 BSS entries, 0 flush timeout
  warnings, post-scan ping 5/5 (0% loss, avg 13.970 ms).
- Router ping: 20/20 (0% loss, avg 12.597 ms).
- ip link down/up (drop=true): 5/5 after reconnect (avg 12.059 ms).
- modprobe -r / modprobe: 5/5 (0% loss, avg 11.293 ms).

Note on sender address: This v7 series is sent from my new address
alx.linux.dev@gmail.com because agentmail.to is currently blocked by
Spamhaus DBL on vger.kernel.org and kernel.org (an earlier attempt at
v7 00/13 from agentmail.to was rejected there). Author, committer,
Signed-off-by, Copyright, and MODULE_AUTHOR lines were updated
accordingly; no functional code changes were made.

Alex Novak (13):
  wifi: rtw88: match RTW_PWR_CUT_ALL_MSK in rtw_sub_pwr_seq_parser
  wifi: rtw88: check legacy firmware size before reading header
  wifi: rtw88: preserve upper REG_RRSR bits in rtw_phy_rrsr_update
  mmc: sdio_ids: add SmartChip S9082C SDIO vendor and device IDs
  wifi: rtw88: sdio: fix TX padding offset and status ordering
  wifi: rtw88: sdio: implement flush_queues HCI callback
  wifi: rtw88: sdio: abort queue scan on 8723bs OQT timeout
  wifi: rtw88: add chip hooks for system init, firmware download, and
    TRX init
  wifi: rtw88: allow chip-specific TX/RX descriptors and report handling
  wifi: rtw88: sdio: add chip hooks and central register scrambling
  wifi: rtw88: add 8189e register tables
  wifi: rtw88: add 8189e chip core
  wifi: rtw88: add 8189es SDIO driver

 drivers/net/wireless/realtek/rtw88/Kconfig    |   18 +
 drivers/net/wireless/realtek/rtw88/Makefile   |    6 +
 drivers/net/wireless/realtek/rtw88/mac.c      |   15 +-
 drivers/net/wireless/realtek/rtw88/mac80211.c |   10 +-
 drivers/net/wireless/realtek/rtw88/main.c     |   11 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   32 +
 drivers/net/wireless/realtek/rtw88/phy.c      |    6 +-
 drivers/net/wireless/realtek/rtw88/reg.h      |    4 +
 drivers/net/wireless/realtek/rtw88/rtw8189e.c | 1684 +++++++++++++++++
 drivers/net/wireless/realtek/rtw88/rtw8189e.h |   11 +
 .../wireless/realtek/rtw88/rtw8189e_table.c   |  657 +++++++
 .../wireless/realtek/rtw88/rtw8189e_table.h   |   22 +
 .../net/wireless/realtek/rtw88/rtw8189es.c    |   37 +
 drivers/net/wireless/realtek/rtw88/rx.c       |   27 +-
 drivers/net/wireless/realtek/rtw88/sdio.c     |  511 ++++-
 drivers/net/wireless/realtek/rtw88/sdio.h     |    2 +
 drivers/net/wireless/realtek/rtw88/tx.c       |   38 +-
 drivers/net/wireless/realtek/rtw88/tx.h       |    1 +
 include/linux/mmc/sdio_ids.h                  |    3 +
 19 files changed, 2965 insertions(+), 130 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189es.c


base-commit: b866fd20c9077c979a6269594f9cf7f77df09119
-- 
2.56.1

