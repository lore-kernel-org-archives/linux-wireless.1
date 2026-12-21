Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871347;
	b=pAl08BzuKv7qeW9L7yb8pSlWgIOaOJSSSUI+50PzzdLjej/K0kZNX/KPERdcdgTmVRa4
	 guuDpvBeHVTXKESZQy+70LQtlIAPsQZS+W4xFuHfkOWiiElKTzERH4BHT1Sh8c3OW2ZKQ
	 vDmBwKBEViPpF79Dzx92jJgm70F6EM3xjaGwefKRwtKN3kLRfJF3GGeEYg7Y5K6EHQ/LP
	 PbjLU+5oliHXfn8qf3UC+MvIVSXqcVtDb/9xhcwiep7GbiwEH9RMwaJL/5HlhVqVwW46z
	 SL9TPzSJSXVJEjuxUc7dQlyfxkJhh2rv3fN6//vJLIYq16TESDAXe3rma2u4ZJQ0fHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871347;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Rspamd-Queue-Id;
	bh=L/yaAF2ePjGo94d7oSveKIXlbourmxK/XRkUrNuIDqM=;
	b=L3e2zp8lqzhlCDt9rSBVZTXcRqruPWvxzRnVpJ/5UA0PcqSmxeZ1L7P8Da8XuHPss/5u
	 cUP5j6KAfQIrwi1NGdEHCot6qF/yZ6b206cfg7fLYN4j4zVjEy5fL2yeVo30YjIfk3g9y
	 gHES5Z0ANwvjaMYNo8BsVodjD9w2VEJ4J4PbKKMbbbkIrdVQqBXRdBKNaZX/4ETLFvKyG
	 /YUY1bqKY/oAn802nL8Hsy8X3Fdrn1E6B7KRPF/OxBQpkW3gxmCr5CVC/or7ON7caSQhL
	 bxCciEcAbsJL18KpMieoRm9U0y7WnSj1i7yvB/oZQoD/ZHESgPekRQZg1D6sb7nGXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DF2606A330
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 16:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DF2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jtPDn3ghRzKmcF;
	Mon, 21 Dec 2026 17:42:17 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=listout@listout.xyz
Date: Mon, 21 Dec 2026 22:11:53 +0530
From: Brahmajit Das <listout@listout.xyz>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, 
	Johannes Berg <johannes@sipsolutions.net>, Benjamin Berg <benjamin.berg@intel.com>, 
	regressions@lists.linux.dev
Subject: [REGRESSION] rtw89: 8922ae: no RX data on 80 MHz channel since v7.4
 (rx_status->freq is center freq)
Message-ID: <aylWeshoVHjM_LYY@listout.xyz>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Queue-Id: 4jtPDn3ghRzKmcF

Hi,

Since v7.4, my RTL8922AE [10ec:8922] associates fine but receives no data
frames: ping to the gateway shows 100% loss. v7.3.10 works fine on the same
setup.

AP: 5 GHz, channel 161, 80 MHz VHT (center1 5775 MHz).

All data frames from the AP are dropped in mac80211 with
RX_DROP_U_SPURIOUS (0x10005). A kprobe on sk_skb_reason_drop shows
rx_status->freq = 5775 for these frames, but the primary channel is 5805:

  spur: reason=65541 len=134 freq=5775 fc=0x4288 ...
  kfree_skb: ... location=ieee80211_invoke_rx_handlers+0x2df/0x7b0 [mac80211] reason: 0x10005

rtw8922a_fill_freq_with_ppdu() sets status->freq from the PPDU chan_idx.
On an 80 MHz channel this decodes to the center channel (155) instead of
the primary (161). The driver has always done this, but commit
6d531b9af16e ("wifi: mac80211: rework RX packet handling") added
ieee80211_rx_valid_freq(), which requires
freq == chanctx def.chan->center_freq. The station lookup fails, so the
frames are dropped.

Reverting 6d531b9af16e (and its follow-up d765df59033f) on v7.4 makes RX
work again.

Other rtw89 chips (8852a/b/c, 8851b) have the same fill_freq_with_ppdu
logic and may be affected too on 40/80/160 MHz channels, but I have only
tested 8922ae.

I'm happy to test patches.
-- 
Regards,
listout
