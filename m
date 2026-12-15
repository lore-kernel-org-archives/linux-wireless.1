Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367988;
	b=tkWRhH4ZhkmTrWtp7n4qxd9oNJeUr+YT4DlWGbJvMKXiGEDK8YFJtJt5uGKkkAIXbaeR
	 RdX4Yem7UI1CpP0+f7EgDczwz9eqyMc5CL0+En5SwYCHI9LobSvfK4fzWejBEA+FuA3NZ
	 BEm8s+HmICAZbRkIDD3zyN+89vwjt2aFcM+nI2Q/qY3lWjEczYXrQuIVyIpfzESPmizaP
	 Rh2s0S4P2uwLJoeM+bhZdQlCLzKpqjkM80vAxryk3vc96tVeDnkFKcRnGo7oMVR2S6wt/
	 98GhlC1i4AJ6e9b5LH+sO4Rn5Eqc40ycG+mK4VQOenJGSDQs1flanfutSnH1CZbnLjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367988;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=WtaJSFGCuASfywkj3nhBrk7+svYHEYvTRPSrnlOyQGw=;
	b=rcq0JzA63ElBdSHv7KO5KOSkG5s7jiaJuSywXxA5oMDIF7tFYCddYq7P1kI7/BPbUYto
	 PXpIwRX+ROt1z9n2aBXvoNr9f988dKT9LJBAS2sKATGGYOVj1R7FmRQNq/mCpgUCYaJS7
	 35X5+sxqGxNRAqalCY0+esbi9AU8bFG/bsW3gsxNZEuqaGzL3RN3nzmfoYHIizQEl8GGH
	 j8nBWjmBcwOGsBEzN2KSqd2S7pwONLQ2gf5J9ovMbIXQE3QXYOabD/2RqI1ppkgDwZO5K
	 K00a/p6pr0ptxdpJJPeK5uNoyza9os+pABKmF8ZE7vLGWSPgC72v5RPleRCbSM7VE7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=AfUFCtRr;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BWOWnqzl;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CDB606A32D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CDB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=AfUFCtRr;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BWOWnqzl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797367987;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Cc7NntoHrjcnlCLA5ousnNQAhIgtdCqyPaNEndO/w3U=;
	b=AfUFCtRrjclmASoS8wgkS5P9OT2umdBedCHp7X1ALgiZrSz4sFIdb3KKiEa1QJLR
	NYOcHtejraVwUPWHTMCevug3THNDwy9quGshGBDGzcHRSNEd+H175Quivsa7UMD7w+n
	bd9SWHRlMbzWG9piC9V05Bd5P8ZPMGwd2ftEa76KJVTbL3nheJF+5TmYJ1SeEhzopZ1
	3pNYKIT7jckCAVJVpVYAZVf8z8Vjn9VNjhHLbwOSt6ugdJFU1kYGTpp/QMihAzoQuAt
	eWXDVrwcPOJmE8DFCye6N9oHmWNi5xJuES0d1NPcEfhV3XlXBgvarObZRfif8bbGB50
	DyhweUMw0A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797367987;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Cc7NntoHrjcnlCLA5ousnNQAhIgtdCqyPaNEndO/w3U=;
	b=BWOWnqzlwb0EfF9J2zSVtTVzWhA+az2LieRY1H+GLdVJ69XXkWyVKAe+AhxtCP3S
	h+UTmqmnBh+AWiixKRlm8bPSYQvBzE3MhPnAtG1am6sNelM2FLy0V9eHN6JXJiLLz3J
	DQ1Pb/ACm1NUeTil6VWHm3k/PX2g3Tz3WuZnyJdY=
In-Reply-To:
 <179735752313.127981.11110111403979534446.rtw88-s9082c-v3-10@linux.dev>
References:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
 <010001a27429357a-c1f245c7-a6a6-48fe-bc3a-346ab80caff7-000000@email.amazonses.com>
 <179735752313.127981.11110111403979534446.rtw88-s9082c-v3-10@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v3 10/11] wifi: rtw88: add 8189e chip core
Message-ID: <010001a27b7afccf-8fe8d1fc-3e68-4e68-bb5f-cf4677a1be6f-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 15 Dec 2026 20:53:07 +0000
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
X-SES-Outgoing: 2026.12.15-24.110.104.197

Hi Luka,

Thanks for the detailed review and catching these.

In v4:
1. XTAL PLL fix (0x0026):
   Changed S9082C_XTAL_PLL_FIX from 0x7000 to 0x3541 (bitrev8 per byte
   yields 0xac82 on the bus) and verified via DebugFS readback on S905X
   hardware (>10 s after WPA2 association): 0x0026 (2B) reads 0x3541.

2. IQK result registers and needs_bitrev():
   Verified empirically on S905X hardware after adding REG_IQK_RES_TX,
   REG_IQK_RES_RX, and REG_IQK_RES_RY as unscrambled in
   rtw_sdio_s9082c_needs_bitrev() (leaving REG_IQK_RES_TY bit-reversed):
   - 0x0e94 = 0x00fe0000 ([25:16] = 0x0fe, near 0x100)
   - 0x0e9c = 0x00000000 ([25:16] = 0x000)
   - 0x0ea4 = 0x00ff0000 ([25:16] = 0x0ff, near 0x100)
   - 0x0eac = 0x07ff2000 ([25:16] = 0x3ff, Bit 28 == 0 TX OK,
     Bit 27 == 0 RX OK, Bit 26 == 1 IQK done)

3. Rate control and bogus 1.0 MBit/s tx bitrate:
   With v28.0.0 firmware (which does not emit C2H_RA_RPT), nothing in
   the driver currently updates the TX start rate dynamically; frames
   use the initial TX rate with hardware MAC fallback (REG_RRSR =
   0x0000015f). Host-side rate adaptation via TX_REPORT2 or Minstrel
   feedback is planned as a follow-up once this base support lands.
   To stop reporting a bogus 1.0 MBit/s rate in the meantime,
   rtw_ops_sta_statistics() now only fills sinfo->txrate and
   NL80211_STA_INFO_TX_BITRATE when rtwdev->chip->c2h_ra_report_size is
   non-zero (verified with iw dev wlan0 station dump on S905X).

4. RCT in rtw8189e_query_phy_status_ofdm():
   Swapped the two declaration lines so dm_info (48 chars) precedes
   phy_status (47 chars).

5. H2C mailbox CMD52 range:
   Extended rtw8189e_sdio_use_cmd52() for 0x01d0..0x01ff on
   mac_bus_addr.
