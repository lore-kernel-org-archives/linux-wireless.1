Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820384;
	b=p1mNv7Yn+AyRdwJEnrgrglilvbvqEo0SZ2GaK6j/I2j3x19VIGcJnehMdwK4m+S1XRYK
	 16DQy+vIBppZL5jsIFtnls7P4LyNuXYG0qccSfB11RLmw2q1dnP6434VwBWri62/cAuRG
	 BLrKmXzSn9XrsEXAanmQs9ea7LVZN3R3RGUtQElJDopofEX5+LSlhpuft4Xbj0CCRm4cp
	 unjQEbeMU/P8Ldsn0jczeoJX+UVm8tED85tdo+ALvc5Z5O0FcvTqGvCyfcgCx21NacenQ
	 oSSqS29EGxR88Bih75RvhqGspdvYpxW0WSk5egjSKEZ0EoGLxVCipf4+SF1cBsHZeXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820384;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=NwOVFbAJbiZtsyiwJjjkc7uyoyWoOmFbsOIdMJcmsso=;
	b=okJ3X9th4hfQcZKzfPnLTm1nSodMcSkXFwwM7XMnG0XNWa/6WiO2pTxUiovf1WDQQ9EN
	 PofwU+PkSgTijzWXnOX0IhgIX07TqMVMSR0ZCD8Pm8gU1ScvupMa9RP8GOigtgVXD95eH
	 ZSbDlAmk/O87m/wPAD4xcOCmndbGNAqZtg8mx6ryv7phfJzWBDqX13dDn3kSYvE1iluY+
	 MvnlDq5iz+jGs7WKa35nmaYAVRJjqKoLDIs31zs7zUExqGAXNjsLGGzVmX/xQQRcz7uQ9
	 JTpBtYq9teLl7tXSnCK0JZ5aCgif3CVtks1jIHDeGQUm52ybA3cl1XNHnlV327Qs9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=qT64BpsY;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Kdouj5oC;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3687606A6A2
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3687606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=qT64BpsY;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Kdouj5oC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820383;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=hWQcUjb5WE3XMjFdlnieQELYQuxeVRmcqen088bvTus=;
	b=qT64BpsYpDgoycxuhcPOg+FOepgXrMEcCBS30E8Qwyk+Flg00YVUvydO7usnM/Gw
	Eyq138j/qdjodT0bc24H7SmE3F+88eo/yoLFVTTX6FYtu2OPlSLa0JL9iK3VnKKpuHm
	7xuonbRRIrwVMR3qzC6pt5u6pgyuUhs8N3pPn11ykftoTpFMijbjafNiXd8LGcMwB3p
	UrI0Fm6+BzY1Gtdg5gFzKiiSafS9K2RcXlQOZl/Qs9sh2dOLZ503yZzeD+FMUkDoqh0
	u0eX/a7XaeIg2gM0ytIdeiAuDpZFRKxGUNvvNe6GsoCiZAQgpyFbavdgXbzJarM51IO
	Yhgj7d4ZNw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820383;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=hWQcUjb5WE3XMjFdlnieQELYQuxeVRmcqen088bvTus=;
	b=Kdouj5oCxgtE+LHJpfgIYCfxI8+I33H4U+tzScux/Ma3AOPeyXObAiPxatHXs2Z8
	pxPYQI7uhCKLeamSZhX053dvYhZVPCutl4t6MYs3xLowqsN1RLPSrbMD8VFWFyyKlaL
	aFi3sKnpkecZG5bOSMQ9iAUfcHqiVbr1ElgRGTs0=
In-Reply-To:
 <179659958195.692530.9393965188758194164.rtw88-s9082c-v1-0@linux.dev>
References:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
 <179659958195.692530.9393965188758194164.rtw88-s9082c-v1-0@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 0/8] wifi: rtw88: add SmartChip S9082C SDIO
 support
Message-ID: <010001a25ad736c7-ea5222b2-41cb-43ca-ada7-e20aec254a77-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Wed, 9 Dec 2026 12:46:23 +0000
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

Hi Luka,

Thank you for the thorough review across the entire v1 series! Here is
how each point has been addressed in v2:

- Series split and rebase: Rebased onto upstream/rtw-next (d366bccd0),
  dropped v1 patches 1-2 per Bitterblue's feedback, and split the
  RTW_PWR_CUT_ALL_MSK fix (mac.c), legacy FW header size check (main.c),
  REG_RRSR RRSR_RATE_ORDER_MAX fix (phy.c), and
  include/linux/mmc/sdio_ids.h (0x02e7:0x9082) into separate commits
  (01..04/10).
- Firmware naming and WHENCE: Switched fw_name and MODULE_FIRMWARE to
  rtw88/rtw8189e_fw.bin and prepared the matching linux-firmware WHENCE
  symlink patch (-> ../rtlwifi/rtl8188eufw.bin) separately for
  submission alongside/ahead of kernel merge.
- Core / SDIO fixes (05..07/10): Fixed select BITREVERSE, added
  tx_data->offset tracking and called rtw_sdio_indicate_tx_status()
  before sdio_release_host(), documented rx_rpt_handle ownership/locking
  in main.h, added tx_credit_lock around generic credit checks, passed
  round_up(skb->len, 4) to sdio_check_tx_credits(), renamed and cleaned
  up TX queue helpers, continued to lower queues on -EBUSY/-ENOMEM,
  preserved BIT_SDIO_TX_CTRL_INT_CLR, and removed the 0x87654321 dummy
  MACID init.
- Tables and chip core (08..09/10): Kept Realtek copyrights and
  converted all BB/AGC/RF tables (rtw8189e_table.c) to logical values;
  reused rtw8723x efuse/LDO25/tx-power-index/FA helpers and
  rtw_phy_cck_pd_set(); unified RQPN/TXDMA/LLT/CMD52/RX-agg/TX_RPT1
  named macros; added 20-MHz-peer data_sc handling on 40 MHz channels;
  and cleaned up RCT declarations.
- Rate control (TX_REPORT2) and C2H_RA_RPT check: Checked on live
  hardware: rtl8188eufw.bin (v28.0.0) emits TX_REPORT2 (observed on
  hardware at len=40 off=24) instead of C2H_RA_RPT and does not
  implement rtw88 firmware RA (fw_ractrl is disabled in the 8188E
  reference driver). Currently the driver transmits with use_rate=0 and
  MAC hardware rate fallback (old_datarate_fb_limit = 0x1f, rate_id
  configured), achieving a stable 23.4-23.9 Mbit/s TX (0 retries) on
  hardware, while debugfs phy_info Tx Rate stays at 0 (CCK_1M) because
  C2H_RA_RPT is absent. True host rate control based on TX_REPORT2 (or
  integrating with mac80211/Minstrel) is a sensible follow-up after
  base support lands. This is documented in the v2 cover letter.
- AP/IBSS iftypes: The test target lacks hostapd/dnsmasq, so only STA,
  scan (13 BSS), and monitor mode were runtime-tested. Therefore
  interface_modes for RTW_CHIP_TYPE_8189E has been restricted directly
  to BIT(NL80211_IFTYPE_STATION) in v2 until AP/IBSS beaconing is
  validated on hardware.

Best regards,
Alex Novak
