Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556944;
	b=hhCuz/giIq9L78ApJjUbpMXm6d7jh9QSgLKb71S+jzX0zCmhWi1tq+s5yXS+gaMx1E2m
	 IYiT5pcDRzAK/RSM6f7sHrFVFIP49OKPT+cpHX8O77gbTfMX5JOkKr5e3TQmc4wQOQ4NO
	 axCyx0K1PGiXv2BNJxGwJpXp/6fRuRIEwbmpoUDvlgPl+fmqLnb1PTYN+nAmtV7fTeHDG
	 gJwdkz/DSOsNmGLMf5w0Ji1fCtZioiXVq3USXUKs2Gm43mBtLi/wkIhfN/gubounORR7r
	 lI/CIsPyvml6w2EV0+gbc9r1ue34GU6CG0EROLrYI8h7DohkQvSYo8fZ7ZCNCBARuQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556944;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=73KIBZZyn1Gpqt8Oa8VXyh8AAQLwRV5KjPDDa1pvihY=;
	b=dsrVs9e408vEI+uzadjjFVrzx2Z254b1tDswmRZuVtefWl1UenIbxXRT1cL1Y3yzIsKu
	 1ukZnQtA9I6GfIuWXWkbFIBewOPwtQaJCDGBmpYYkpsQjuOYwcgb4psHmkfZ2/LoGScF8
	 jQsB/JVjbuo8YVPc/a6EUm5hVooy1MevCLSJN17t5MhzgmkVv5OkqCF70Z92BoAofAlqU
	 kv2RE5eVOafZgOc7q9hCR4/VxIAPfRN/mMEL7a2JwJdPH2W7bn/xlqwe1kfsG63IHtU1f
	 COBVeBTAnyoE1XY6iAwig+7bYdS1sxB9HC1q3prLqd0pNGPb1h9JmWJYh1tzbyg3JCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=2CY7wWz8;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=pA3jKGPH;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00816606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 11:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00816606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=2CY7wWz8;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=pA3jKGPH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796556942;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=3j5MyorZ9gKsK2iA4OWhKKrPGKZ0uuCSftFCwz69KkM=;
	b=2CY7wWz8/YMkSpo0l/tDuX3xEVwIlDfiugvzONsGgr5N/jO3HlfehTlfo0n/CykE
	RnBjUH2+yophdejm7Br+Hgb0d3XGIMxfcIa6f0WkucYRdiix+i5Ceg1ZFx8IHGTe6gu
	wS0jooE6BrQ4MmeGDkeyXzPqAQljyQXiHgeTpMMyr+i/FoostXU14AnyKvD002bfLNE
	kaSgvlY0uxQrfNo3N4N7wlTx4zBw/dEI2wiiiU0RLuR8IB8aW/cTwX0hx6BuDhk/DT0
	X/0aFGNAlaKFr4FFj67cQhNNChSh6rLwd2wU0D4g94P2ho75NmU6fBPHjAh+c2Kr7ZJ
	LH4UbyJV8w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796556942;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=3j5MyorZ9gKsK2iA4OWhKKrPGKZ0uuCSftFCwz69KkM=;
	b=pA3jKGPHaO0yJAApDQAYfZT98gtovQZI2hYxNYzBZS5LF5mC4HQrBhkMOb6XbYPJ
	dgdhnfVdOxy4fFKgf0n9Z1GOLDqcKMfmU2KJ6N1u5ONbta/PtPuf5IxDNCUYeWUfqt9
	nzxyBp8sGnB0EBccGFcHPIb6G2HdWdufT5Ct6cys=
Message-ID: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v1 0/8] wifi: rtw88: add SmartChip S9082C SDIO
 support
Content-Transfer-Encoding: quoted-printable
Date: Sun, 6 Dec 2026 11:35:42 +0000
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
X-SES-Outgoing: 2026.12.06-24.110.104.197

This series adds mainline rtw88 support for the SmartChip S9082C SDIO
802.11n Wi-Fi chip (also marketed as S9082xs, SDIO ID 02e7:9082),
commonly found on Amlogic S905X/S905W TV boxes. It uses the standard
rtlwifi/rtl8188eufw.bin firmware already shipped by linux-firmware with
on-the-fly nibble swapping during download.

Changes since RFC:
- Dropped untested Realtek RTL8189ES (024c:8179) to focus exclusively
  on hardware-tested SmartChip S9082C (02e7:9082).
- Switched from =
unupstreamed rtw88/s9082c_fw.bin to standard
  rtlwifi/rtl8188eufw.bin =
(15262 bytes with 32-byte 0x88e1 legacy
  header) with header validation =
and on-the-fly nibble-swap (rol8),
  removing fw_no_hdr.
- Split RFC Patch 1 into clean, bisectable commits: BT coex guards,
  bitrev8()/bitrev8x4() MAC register helpers, efuse/FW/TRX/H2C chip
  hooks, uniform ops->query_rx_desc across all existing chips, and
  SDIO chip hooks under a dedicated /* for SDIO only */ section.
- Added S9082C-specific efuse grant/read, 8051 firmware download,
  RQPN/LLT init with rsvd_drv_pg_num, TX_REPORT1 CCX ACK dispatch, OQT
  credits, TX port mapping, SDIO TX queue flow control and delayed retry
  on credit exhaustion, 128-byte RX alignment, matching card-disable
  power-off sequence, sdio_use_cmd52 quirk for SDIO local / FW window /
  low-offset MAC registers, 32-bit REG_MACID/REG_BSSID lower dword
  writes via get_unaligned_le32(), RTW_PWR_CUT_ALL_MSK cut_mask overflow
  fix for cut_version >=3D 7, fsleep() in IQK, ACK timeout (64 us), SIFS,
  retry/BAR/lifetime controls, RF 0x15 PA bias tuning, non-AMPDU BK bit,
  reg.h register names, single-line copyright headers, and table
  provenance (GPL-2.0-only, v5.8.9_35085.20190919).
- Addressed Luka Gejak and Bitterblue Smith's review points:
  * Used bitrev8x4(), documented "_nd" (non-descrambled) in
    s9082c_is_nd_bbreg(), removed unused fix_rf_phy_num and the
    rtw_load_table() NULL guard, wired an empty s9082c_pwr_track()
    instead of NULL-guarding phy.c, and kept rtw_coex_supported() so
    BT-less chips need no stub coex ops or coex register I/O.
  * Note on register bit-reversal: hardware scrambling cannot be
    handled purely by address in sdio.c because powered-off REG_CR
    reads raw 0xea, REG_MACID/REG_BSSID lower dwords require unreversed
    32-bit writes while runtime MAC registers use bitrev8()/bitrev8x4(),
    SDIO local registers (0x2000..0x2fff) use 4-bit nibble permutation,
    and "_nd" baseband registers bypass bit reversal.
  * The magic register writes (0x4380/0x4384/0x43e0) in
    s9082c_mac_init_seq come directly from the vendor S9082C init table.

Hardware testing (Amlogic S905X, Linux 7.4.0-rc3, STA mode):
- SDIO probe (02e7:9082), rtlwifi/rtl8188eufw.bin load ("Firmware
  version 28.0.0, H2C version 0"), and factory efuse MAC readout.
- 2.4 GHz scan and WPA2 association on try 1/3.
- 30x ping (-I wlan0 -c 30 =
-i 0.2): 0% packet loss, min/avg/max
  3.758/11.558/19.986 ms.
- Isolated wlan0-only 15s TCP iperf3 (verified eth0_tx=3D0..304 B):
  * RX: 29.9 Mbits/sec sender (0 retries) / 28.1 Mbits/sec receiver
    (50.3 MB)
  * TX: 25.0 Mbits/sec sender (0 retries) / 24.3 Mbits/sec =
receiver
    (43.5 MB)
- Clean ip link down/up and modprobe -r / modprobe =
reload cycles
  (0 -EALREADY, 0 SDIO CMD52/CMD53 errors).
- Only STA mode was tested; AP mode / beaconing has not been tested yet.

Link: https://lore.kernel.org/linux-wireless/010001a233720ab3-d59987f9-b708=
-47e2-a41f-9de0d594b375-000000@email.amazonses.com/

Alex Novak (8):
  wifi: rtw88: guard BT coexistence paths for chips without coex
  wifi: rtw88: add bit-reversed MAC register access helpers
  wifi: rtw88: add chip hooks for efuse, firmware download, TRX init,
    and H2C
  wifi: rtw88: allow chip-specific TX/RX descriptors and report=
 handling
  wifi: rtw88: add SDIO chip hooks and configurable RX alignment
  wifi: rtw88: add S9082C register tables
  wifi: rtw88: add S9082C chip =
core
  wifi: rtw88: add S9082C SDIO driver

 drivers/net/wireless/realtek/r=
tw88/Kconfig    |   17 +
 drivers/net/wireless/realtek/rtw88/Makefile   |  =
  6 +
 drivers/net/wireless/realtek/rtw88/coex.c     |   34 +-
 drivers/net/wireless/realtek/rtw88/coex.h     |    5 +
 drivers/net/wireless/realtek/rtw88/efuse.c    |    7 +
 drivers/net/wireless/realtek/rtw88/fw.c       |   38 +-
 drivers/net/wireless/realtek/rtw88/hci.h      |   98 +
 drivers/net/wireless/realtek/rtw88/mac.c      |   19 +-
 drivers/net/wireless/realtek/rtw88/mac80211.c |   31 +-
 drivers/net/wireless/realtek/rtw88/main.c     |   44 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   26 +
 drivers/net/wireless/realtek/rtw88/phy.c      |    3 +-
 drivers/net/wireless/realtek/rtw88/ps.c       |    5 +-
 drivers/net/wireless/realtek/rtw88/rtw8703b.c |    1 +
 drivers/net/wireless/realtek/rtw88/rtw8723b.c |    2 +
 drivers/net/wireless/realtek/rtw88/rtw8723d.c |    1 +
 drivers/net/wireless/realtek/rtw88/rtw8812a.c |    2 +
 drivers/net/wireless/realtek/rtw88/rtw8814a.c |    2 +
 drivers/net/wireless/realtek/rtw88/rtw8821a.c |    2 +
 drivers/net/wireless/realtek/rtw88/rtw8821c.c |    1 +
 drivers/net/wireless/realtek/rtw88/rtw8822b.c |    1 +
 drivers/net/wireless/realtek/rtw88/rtw8822c.c |    1 +
 .../net/wireless/realtek/rtw88/rtws9082c.c    | 1740 +++++++++++++++++
 .../net/wireless/realtek/rtw88/rtws9082c.h    |   17 +
 .../wireless/realtek/rtw88/rtws9082c_table.c  |  738 +++++++
 .../wireless/realtek/rtw88/rtws9082c_table.h  |   47 +
 .../net/wireless/realtek/rtw88/rtws9082cs.c   |   34 +
 drivers/net/wireless/realtek/rtw88/rx.c       |   33 +-
 drivers/net/wireless/realtek/rtw88/rx.h       |    2 +
 drivers/net/wireless/realtek/rtw88/sdio.c     |   69 +-
 drivers/net/wireless/realtek/rtw88/sec.c      |   16 +-
 drivers/net/wireless/realtek/rtw88/tx.c       |   38 +-
 drivers/net/wireless/realtek/rtw88/tx.h       |    1 +
 33 files changed, 2985 insertions(+), 96 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082c.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082c.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082c_table.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082c_table.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082cs.c


base-commit: f496c65cc2870f2342ff37736dd31d0748588c72
--=20
2.56.1


