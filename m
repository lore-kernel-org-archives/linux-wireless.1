Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105608;
	b=w53AOme+SY4nRX78pP3pc6UgIadMklBKncPoqmI2G7wFY3cSsSXANFw9Pbu6DTUe6LPv
	 ejEeNZHa0WatOQGF1y70nHtWK2hhPF7IOgNBvEsF9rDlhxkVyknWtpMR2Adf4NfxJsnXx
	 XHk7jUMMRpmtHtBrYrdEN69M7G94WT+CbdJEGvYY900gVYdycA04PtvEGjqAL+k/PyQaH
	 D4Au+1y08CFoXqclzFM0EGmk2GoQqj0Flv/lBkamYsQ5DY9JLaK8npLYni7SETZIEw48F
	 Yl8ouBeb2aTxYzSfAJK19IDluR6da8pYBveu0BZOjc1FxR/IsP+yO53BHVjrQNh9JXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105608;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=GGFBQBIASg9SpdyT6jGTIi37o/G/6qagsoULv6JZZ8I=;
	b=KFd6WoS1fzMhQbHt5uzdiDPNh/+TBhSpZ7pAX9dsQObxcnUWQD+l6wT1vuUZjgpJ+vmX
	 QsWc7uCHPPk6nT1eb2w0CZmtNtvPCMUEaMPaPNQpEZAg+dRLMg4oykUOTD5qtxbl0YE3D
	 QYLiwrv2dTbWhA2D3LS4o7UdF4gwriBRk4OoOz2MzKrFqBLfBEC+QrFO9Fj3XYCrkiVXP
	 hzkFc4PWQyZnaiDR0JEXhC1q5VlYIe6Gv4L3Y8uPnE+bgo1MPkdjmXejJnEtfDw5zrZbc
	 B09VfUOZQXZJ4FuWGHIcWzqqlyBtmGtCQT92EiAMhFLkRMY0+dBtAcihnHdpBir4cEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=EZaCQzPt;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85EE606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 09:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=EZaCQzPt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description; bh=GGFBQBIASg9SpdyT6jGTIi37o/G/6qagsoULv6JZZ8I=; b=EZaCQ
	zPtBQwj7kVR9lfPqqUW2a0CsXWjbN9Y9F9xsGcmPdu1CTIT23cwpdx8fqLrlUdHxh01cZaspOk7B2
	xMP7WQduf1WkZTndr9l+8yNQgKVcT4Gs1uDqj2ZsIzWNFXEskjVnjkDfDPnSC29jlZ699KEjHns5l
	Df/SbLqbvJtwZB7CzZK9wOXHvJqN8Iw0/S/Nn1Fs7x5I7jvthBYki49dtao/aojLzKErArqUMZkTU
	kMYfGxTSAEdJXL5P/As62qFcPIbi+I6QUOSD+X08rfTzQnXzyKlwQiSb0ahGM+taI9i30mxFbeb69
	WpxnPcJIhNjzQ7jdx13L50rJdZWFg==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xgfPA-000PWz-0p;
	Thu, 24 Dec 2026 10:46:36 +0100
Received: from [192.168.0.31] (helo=mail.your-server.de)
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xgfP9-000OJp-1T;
	Thu, 24 Dec 2026 10:46:35 +0100
Date: Thu, 24 Dec 2026 10:46:35 +0100
Message-ID: <20261224104635.Horde.kqvK6yQp8vlNlmXVwchImrX@mail.your-server.de>
From: martin@rfdeck.de
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Bitterblue Smith
 <rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>, noliox
 <noliox@proton.me>, Sascha Hauer <s.hauer@pengutronix.de>, Hans Ulli Kroll
 <linux@ulli-kroll.de>, Kalle Valo <kvalo@kernel.org>
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: usb: do not return stale data
 from a failed register read
References: <20261224091324.458531-1-martin@rfdeck.de>
 <5d58d7352e5848219d486cb2a88fb540@realtek.com>
In-Reply-To: <5d58d7352e5848219d486cb2a88fb540@realtek.com>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.7/28221/Thu Dec 24 07:26:25 2026)

Hi Ping-Ke,

> How can you ensure this value is always invalid?

I can't strictly, but I don't expect it in normal operation:
0xdeaddead has BIT_LNAON_SEL_EN and BIT_PAPE_SEL_EN set, and
rtw_mac_pre_system_cfg() clears both at start. If it ever matched by
accident, one LED update would be skipped, nothing else.

> If it is wrong sometime, will WiFi become unusable without this check?
> Or just LED display unexpected?

More than the LED, but probably not unusable. Without the check,
led_set() would write 0xdea8dead or 0xdea0dead, so it would set
BIT_LNAON_SEL_EN and BIT_PAPE_SEL_EN and clear BIT_DPDT_WL_SEL. Later
LED updates keep these bits, so they would stay until the next power on
or longer.

I have not tested writing this value. But when the chip itself set
BIT_LNAON_SEL_EN (with bits 31, 29 and 28) on our RTL8812BU, one receive
chain became about 8 dB weaker and the download dropped by about 30 %.
noliox sees the same chain drop.

It needs a failed read followed by a successful write, so it should be
rare.

If you don't like the check, led_set() could use 8-bit access to
REG_LED_CFG + 2 instead, like rtw8821a_led_set(). All bits it changes
are in that byte, so bits 24 to 31 would never be written. After a
failed read it could still set BIT_DPDT_SEL_EN by mistake, and it
changes the normal path, so I would have to test it first.

I would keep the check, but I can also drop it or send the 8-bit
version as v3. Which do you prefer?

Martin


