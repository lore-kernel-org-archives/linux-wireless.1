Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599614;
	b=ECIQa5Pjuiqtkxn6Np8R5s/+V5FsKQ53+ocCiN94xU16Icg8mRMT2NZjg0XstLolkU7b
	 VNJkKxyB8ktVgxEL5+ENAd6PjVccjTOJd2Okd+HEr+Q9yMAnwGAK0vZPvQxjCEK+xVENH
	 vYP2hlnuugwkDYEggjpMRnoaOMnBeRmBqycKSsg58kQ3lApr5WOpB+8cmB4pB+Me4yR+q
	 VgcWkO1nuWV0g3HSoo+NX2WWrnIqpyjeeFmZc4hiSqPjCYPuO8txWWapvR4KLvGUV0MI1
	 iwVLCJrJTWvea1vYcdCPbhX97t/kUb65ILwZDXTtQivlNEdApDafuQyTW5vtJxU8xCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599614;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eZOGkM+bN5mw5q4NQVZrSZMdyaMCuyrgQZDNo8Q920w=;
	b=M0f8RCJKJZkKbggLYb8wr3UKog3J9cELNvjiT8v+gHRSQdI1KHcM/SxeiNC/QNDpREbL
	 epdqUbKljokQ8AYEOYSviOj89RdrOFWFPRqj+2St9f/MX7ggfjEYLnRpGmyQeRHTBJ6Ac
	 D22QET/0C5/T9pvIdAGpvYWuw5WPqH9qEdpz3f2u2aTG7UTEIYyCxg3U9tqAaOxsvX/jk
	 ZOKT8PR/H6K5cOT1SIbQ/sqBAF7y1vqYbmLTa+wpDIxgqBzQLkFdL8DdW1fxIoHbkvkPP
	 6r/AKeoIZWwMw3/zy2Qk9up6n1RfgkA3ND2Lm4w/wT4Y1rliOsjqrju2XFogWoQIcTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xarQvldR;
	arc=none smtp.remote-ip=91.218.175.218
Received: from mta0.migadu.com (out-218.mta0.migadu.com [91.218.175.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87FD606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B87FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xarQvldR
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pJ4Q1WPFO08o/XuaxbgBszK2SnOp/eIz2FhWBpLQxps=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796599611; v=1; x=1797204411;
 b=xarQvldRVE0Q4BoxXApIg/fpZllUHhTcJWcBGuaayds3ySVwI1F4O2cLUvaGkayv2FQQ00kj
 8NzDytqw7irY9pktmYQrkTd1T0MRKUVFcfTNE2ovsS2WkJDpxZ/ktk2/eeBEX9xQRY1XMyJ5LIr
 vdAE59L/dWLxDpj1SS+IIp8E=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5290ade8bf4230d6;
	Sun, 06 Dec 2026 23:26:51 +0000
X-Mizu-Trace-ID: 5290ade8bf4230d6
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 4/8] wifi: rtw88: allow chip-specific TX/RX descriptors and report handling
Date: Mon,  7 Dec 2026 00:26:29 +0100
Message-ID: <179659958223.692530.11206804222715495334.rtw88-s9082c-v1-4@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a24b23b873-870d4d19-1ebd-40fc-a167-7139c890bea9-000000@email.amazonses.com>
References: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com> <010001a24b23b873-870d4d19-1ebd-40fc-a167-7139c890bea9-000000@email.amazonses.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Alex,

Two things stood out to me in the SDIO transmit status path.

On December 6, 2026 11:36:01 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +		if (rtwdev->chip->ops->rx_rpt_handle)
> +			rtwdev->chip->ops->rx_rpt_handle(rtwdev, skb,
> +							 pkt_offset,
> +							 pkt_stat->rpt_sel);

This needs a companion change in the shared SDIO transmit path.
rtw_sdio_tx_skb_prepare() can put up to seven bytes between the
descriptor and the frame. rtw_sdio_indicate_tx_status() pulls only the
descriptor size before queuing the skb for the report.

An EAPOL frame sent through the control port can request an ACK report
and need this padding. The ACK helper then hands mac80211 an skb that
still starts at the padding. Save the full offset and pull it before
handing the frame back.

[ ... ]

> +void rtw_tx_report_ack(struct rtw_dev *rtwdev, u8 sn, bool acked)

The SDIO writer releases the MMC host before the TX worker calls
rtw_tx_report_enqueue(). If an ACK report arrives in that gap, the
IRQ handler can run this lookup before the skb is on the list. The
report is discarded and the queued skb only gets handled by the purge
timer. This can affect regular traffic that asks for status, including
EAPOL.

I think the SDIO path needs to publish the pending status after a
successful write and before releasing the host. Please also document
that rx_rpt_handle consumes the skb and runs with the host claimed.

Best regards,
Luka Gejak
