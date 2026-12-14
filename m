Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245087;
	b=yI79mFoWZduZzh6+C7uYmvybMk7LuEvLYOg+/5dH040BWYfNLGjaJeTJg7FIa6L1b/U/
	 erJFzwDsNOFLIHaQL1l1b8ZHaWyzc8sd3e8Wd2GCxlr8jszdrO8RkFQUhpvjMe/JCJhyh
	 yPy9M8K2eUYT6U+2SdMykFp/3Kek3MCmbRpD0dA+B8M3zIxjin3xqyUY1LVlc4mGlbAk8
	 ZQpWx45Hqf0FQ16q3RMcx9+qEFk5+nK91pHYtlXl6igx1xrRcN54APCNNbLNsJZyE7Ha/
	 yyhXioY7Ec3YETnhSgAX7fxWruu0p5jYsgddfkBgNBPo0UV7zC8hiWRLnoqaRi/DT/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245087;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=2V66WEgnduAIRwbb0Sy4kyCwWxZ35CcyCrqC7xTI+gw=;
	b=ei2Dr3hUWhV4HUlpcrXpzYjGnCFk6qa0cD9B6hZuiZ0bd0TVsqdL0gVgCO+KeHEeMv1w
	 TtmouKVxmBgwRU8xVecvcvVxHyzvIWWGOd2qNrTKo8wHI5HcWY6RwyjZL6IxtN8OoBDMh
	 EraXoi4rwzfTW/touolJVKZvLG4LCw0veyZ12qCWPF2oaKSfEFiTeFS3cT2kb/ABVLjHA
	 xTJ8cSZwJYw03EevfzzggtnoORuxEdXVg1/wv9eEaqCWq4A3ruv2qb0JNoQ9MqDL6Yfh/
	 idZFY/RkFYn3kr+v//YOCNPXADIHRZlHKS3NrnRruv/sItyg4gWANKzT7piUGIN6Cxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b="XmfQu/+p";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=WXfkW5Eo;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393E7606A32E
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393E7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=XmfQu/+p;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=WXfkW5Eo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245087;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=ZGFgny+mLr5YszI27AtMl/epMfh7J8QFGyy4f+GXH6g=;
	b=XmfQu/+p1OHUvlKjS8vRzdZL8KGfDrLlFKuhXf36s+b1ruKtGU3Fq0Lzl2RM7Vpy
	ADbT2tVIyVYNI0zZ+bhVZVlcqBGsuXnW6gu9+7Frew19v/dw638MU/znwQDI1VEKxcM
	QodT13mH8mPPc6jM3pwu0iO1CrjJ6/LpUBliE9Qd+JH+AkdWvQvacfpuTljwIS5Za4o
	HWlRkCZs3iM6yLgBFtoT8f5yE93Jn91gCIAe7gxdCSViDbSAmCK/DL/eLvHE2FLPqyu
	2qlVFRZYQPdyIJc8lz0d0kfwVYNb1xYBPrAyZ/HbQhe/s55RKCwdMo0pEelZTvnBPvR
	ySzWGUlysQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245087;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=ZGFgny+mLr5YszI27AtMl/epMfh7J8QFGyy4f+GXH6g=;
	b=WXfkW5EoCH8ONDnT4Ma2GTrThWCwCNb757tEGr3mjrobA3nE6qVUuiBL7ndrQTqZ
	ZS6m1TelQm/HhP03r0eGTzHHK5t6eG+5hnftvSr49Qdt4hiMeqIeuvh+3zilBKDHE9P
	7leRBcPxSqRlhbyQVS/cdTWuybTx7fHYfSPx87+o=
In-Reply-To: <2223B99A-5EA4-4430-845C-FE648F4C3E0F@linux.dev>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <010001a25ada0f4d-4bb18b26-d82b-4e4e-92dd-38b8fa860b2f-000000@email.amazonses.com>
 <2223B99A-5EA4-4430-845C-FE648F4C3E0F@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 09/10] wifi: rtw88: add 8189e chip core
Message-ID: <010001a27427accf-551c7333-8742-4c97-af97-6335802d7f82-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 10:44:46 +0000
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
X-SES-Outgoing: 2026.12.14-24.110.104.197

Hi Luka,

Thanks for the thorough review of rtw8189e.c.

In v3, I addressed all items:
- Fixed the rtw8189e_sdio_use_cmd52() bug where REG_SDIO_CMD_ADDR_MSK
  (which includes bit 13 / 0x2000) prevented the SDIO-local range
  check from matching 0x2000..0x2fff.
- Sorted local #include directives alphabetically after main.h and
  reused reg.h definitions (BIT_FEN_CPUEN, REG_TX_RPT_CTRL,
  REG_TX_RPT_TIME, REG_FPGA0_XA_HSSI_PARM2, RF_LUTWE).
- Fixed reverse Christmas tree declarations across rtw8189e.c, added
  named constants for RQPN page counts, SDIO queue max lengths, RX
  aggregation threshold/timeout, and subchannel values, named
  REG_FPGA0_XAB_RF_PARM and gpio_muxcfg_backup, and removed the dead
  branch in rtw8189e_iqk_similarity() as well as the unused is_main
  parameter in rtw8189e_set_rf_path_switch().
- Removed the duplicate rtw8189e_init_system_cfg() call from
  rtw8189e_mac_init(), the duplicate REG_RX_DRVINFO_SZ write, and the
  custom REG_RCR override from rtw8189e_mac_postinit(); all verified on
  hardware.
- Set c2h_ra_report_size to 0 in rtw8189e_hw_spec and skipped per-STA
  clamping in rtw_phy_rrsr_update() when c2h_ra_report_size is 0, so
  REG_RRSR stays at 0x0000015f under watchdog ticks (verified >10 s
  after association).
- Reordered rtw8189e_hw_spec fields to match rtw8822c_hw_spec.

Regarding rtw8189e_pwr_track(): I kept the empty function rather than
adding a NULL check in phy.c because Bitterblue explicitly asked in v1
to keep empty callbacks ("Adding the empty functions would be
preferable") so core rtw88 paths stay untouched.
