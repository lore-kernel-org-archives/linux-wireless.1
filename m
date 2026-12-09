Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820379;
	b=wZJgv32O4kPDqkgFFlg9FI2nwddi0g6wEsrwlC7c0I5XdOOA/44jWbZy1cMgWAtLLK8c
	 2yXsBKzyRoWlHyJ3+kmcnJtnI0hhcNY7+lBlfH8Nieb6eQW6cK5ccJImiBtMbEblDUpfo
	 X1qVeWKPPui3ibQN/tg8CschU5lTt72NWw6irD0aO3zDjYgIZyqJHY66DritSSLekRTAZ
	 GpVR2RK9SxJI9p/5OD2+suiE1grp+Xf0OaG0ZptsDff+zy7+gextfX1Z+I9cVDpd0ZzcB
	 ZS/kXXfk0pJvX9va4pXSb7weIvnuoqBG1MKuGg1/NvZ3QAS9TLmx0iwtJd/MQnARhuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820379;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=wkuzZLZ3pgR3vP7f15/rPdZb8D+2CfoxGN4u/wDlzCY=;
	b=kPdt1LaNi5VtoF9ep/rPlwofNR7fsr7FsCcGPQrT0i+TyVddEJqStAfnLqfluPLDY9hl
	 EJC/tlmLnvebCXg3ARg/m79AD6rYDzSSR9nJwpo07y7hcC0PASjhLYalr7r2vf32Aw4qp
	 t12RXZW72yruLQCv809fDhrKJuVZIN/YemjeDp5FiqP0zhxbs3IbSvQSjwry6+RKrbQPN
	 VvPrFpGqyAvSGPzYsH6rclQjV2+76dse0NgkGAFFIZURUFZt5hBD5fFUVh20f71RYtUZi
	 S8s8pT+bxSHfkGZUkojfpvMJqM7TilRfgER2rTONp5qPH9pt439efGhb+scqmNq8fWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=WYsqNsjE;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=m+JbJ4Vq;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B002606A32F
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B002606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=WYsqNsjE;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=m+JbJ4Vq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820378;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=ouAIhCruLFKO9xnx8QheoLTT1SBKgGqvGk1cmcFR0CE=;
	b=WYsqNsjEZzhEjSuAOGCJ11OtPQaG5hkIgw95jteNoOHVsU0J29Vcx9POcl/9HU/N
	59nOWgzR1f6YWTOpz2izD7FFK10gOmpPhOVaT6abkXh/G8X3mdzMMPm/AERynW6RoyJ
	qmsPRm4ltZVtz+en5ap1eENg7A4a5xoLLcsL/0S4a8Q2q26JXUJWVADnzayJKTdMHvX
	HPv4pjJBSanpD8peS9XugPQ//poy40UtSyVAFB3YByGwqNM4SqXZAVNkids6Gm4OREW
	q4hhyAnp0dUAm6e/NpSljHvLUOGXKejUpelSRCl4RIbqOGZAGFJ7ezXmG2LLNYiX253
	tFI+lxMWIw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820378;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=ouAIhCruLFKO9xnx8QheoLTT1SBKgGqvGk1cmcFR0CE=;
	b=m+JbJ4Vq4+1oTedMzbd3/T1TqOMxPnfwTEZ/LH57iSeZWjaXvwk0F+kUKa1m76pG
	QN51ufUc4WQiwQNz9ejrti1x62olZqsJpWZ3uvABvZrxLPN6StZMrkSCBFoMdxtIkPU
	uAoErhYWQerSeS9Vbub/tQbdv+TAs4Y5imzGyEUs=
In-Reply-To: <7eedd874-27d4-4448-9a0f-4fc9938884b1@gmail.com>
References:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
 <7eedd874-27d4-4448-9a0f-4fc9938884b1@gmail.com>
From: Alex Novak <neur-alx@agentmail.to>
To: rtl8821cerfe2@gmail.com, pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, luka.gejak@linux.dev, 
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 0/8] wifi: rtw88: add SmartChip S9082C SDIO
 support
Message-ID: <010001a25ad72303-10b85794-d682-4553-a099-1290d6ca3fdf-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Wed, 9 Dec 2026 12:46:18 +0000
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
X-SES-Outgoing: 2026.12.09-24.110.104.197

Hi Bitterblue,

Thank you for the detailed feedback! All of your architectural
suggestions have been incorporated in v2:

1. Coex stubs instead of rtw_coex_supported(): Dropped v1 patch 1
   (coex.c, coex.h, ps.c are untouched, and main.c has no coex guards)
   and added empty coex ops directly in rtw8189e.c (note
   coex_set_gnt_debug also had to be stubbed since coex.h invokes it
   unconditionally during rtw_coex_power_on_setting()).

2. Central scrambling in sdio.c and positive naming: Dropped v1 patch 2
   (hci.h, mac.c, mac80211.c, sec.c are untouched) and moved all S9082C
   scrambling -- SDIO-local nibble permutation (0x2000..0x2fff),
   register bit-reversal with positive naming
   (rtw_sdio_s9082c_needs_bitrev()), powered-off REG_CR == 0xea,
   non-bitrev BB registers, FW SRAM, and REG_EFUSE_CTRL (0x0030) bypass
   -- into rtw_sdio_{read,write}* in sdio.c. Leaving REG_EFUSE_CTRL
   un-bitreversed in sdio.c allowed dropping the custom
   dump_physical_efuse hook completely and reusing rtw8723x_read_efuse()
   (verified on hardware: factory MAC b4:04:18:4f:30:a3).

3. Empirical hardware test of 8-bit vs 32-bit REG_MACID/REG_BSSID:
   I tested your question directly on live S905X hardware (02e7:9082):
   - Writing 0x12 0x34 0x56 0x78 0xab 0xcd byte-by-byte (write8) with
     all bytes marked needs_bitrev = false read back 0x1e6a2c12 on
     read32(0x0610) (and the same on 0x0618, 0x0700, 0x0708), proving
     that hardware bit-reverses bytes +1..+3 (0x34 -> 0x2c, 0x56 ->
     0x6a, 0x78 -> 0x1e) on 8/16-bit accesses, while byte +0 (0x12) and
     REG_MACID + 4..5 stay unscrambled. In practice, that broke WPA2
     right after association when BIT_CBSSID_BCN turned on (4s beacon
     loss disconnect).
   - Conversely, a 4-byte aligned write32(0x0610, 0x78563412) read back
     0x78563412 on read32 and 0x12 0x2c 0x6a 0x1e on read8 (normal
     registers such as 0x0624 agree across 8/16/32-bit).
   - Because rtw_sdio_s9082c_needs_bitrev(orig_addr, off, width) in
     sdio.c already sees both the access address and width, it models
     this directly (!dword_aligned for offsets +1..+3 of REG_MACID,
     REG_BSSID, REG_MACID1, REG_BSSID1), while leaving main.c and
     mac80211.c free of any 32-bit quirks. With this in place, 8-bit
     rtw_vif_write_addr() works reliably and readback in mac_6 matches
     byte-for-byte.

Best regards,
Alex Novak
