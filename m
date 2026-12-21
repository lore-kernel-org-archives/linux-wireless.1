Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854705;
	b=2DeZMD7/5u9mwrk1pMiO8ryJq8pNYmyzi5MsVOgxST2ZumMZTCg5/TjECLGu/8/dMucb
	 mOyyCWhwfdcJWUrlVBqrBTzcwZDFhJlTxFSkdBlplcytQoa/P33q+kMiMvbtc3o1Xdabh
	 jtHIWEr0eY3O8+c33DK6pbKsA4o8+5EQ5+Px2rW5jKSm8buTleH3t48bom+BpTahK3GFI
	 TIkRWR00y/4sFIjk81iIYsD0TfwkTONX8o631NfTnMHA3c67q1LilzNVRuGU+WZsQ4KGC
	 RPabWHtoutff2Eikg5gnBxkW9nDeWgaCPdBC92JYAZ/E3JKLSyGPFy+//+m4zxNqdqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854705;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qC5lqWNP8Zu7bbPBDlbYR2pXIHUMWFHsKb/+ClBcdoU=;
	b=Zha7L9wOL8AIHB0IgalzfODPOrbOQeY9kGKMTvg75dfDzrv4LhOHTw9tk7H6NpD43nrx
	 N4pBQO1CWoiyFm/xQfWszIoucLCTZ6iPgmoJbkUHwJH4k4waBM6u4x2tsFcPlF5IQ7MpI
	 1hTqTBLfbAbdCULO4pdc+PHVcXrF1bybZ8HD3HUn0JZzV2nFf6owiamiY0VlHCQVkz2u1
	 DFVL7t8NWgSK7QxsZyEmlb62QE9y4ns73DMjVvPu4a4BSFZZoZdspKZvB3LAVhRJmCwmY
	 L5NJDqa/P/VRssu8rwUMyF2Q7q/THTakKJqiQmOuVPnSRXDRgCvjAUKnEl75edx1vvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=BvntBzNn;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C29606A333
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 12:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C29606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=BvntBzNn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797854702; x=1798113902;
	bh=qC5lqWNP8Zu7bbPBDlbYR2pXIHUMWFHsKb/+ClBcdoU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=BvntBzNn+WpYcjl56KxcVe33nE+d5G49jASe189gawkqh7/jZOynjTfr7QvGLgMAS
	 aqy2vBuFrf4N2VDNMPVDO2tKtTywNycQ2D+/IP67bAZ7PMujCBE0VhZOxkZvk31fbL
	 rac30mFwP5OKEGcjKW4VYrggk0kWOOlHrbh9/BrylquAzHx8lbNGQF9HGMsD0SKutf
	 2L56JuAp8NUeF3vtVkwTc5MPvyt9tIVZW8cxNlzDL6wDhX10v0fDBOUkvVPuPb4Py0
	 ikj7CzDZB45AsyOtrxWxpWFsRkIDTo0XksOYNHKmAssY50X5mzCaZNSH1k+VrUfFYh
	 V3cg69UwjCVNg==
Date: Mon, 21 Dec 2026 12:04:56 +0000
To: martin@rfdeck.de
From: noliox <noliox@proton.me>
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>, linux-wireless@vger.kernel.org, pkshih@realtek.com
Subject: Re: rtw88: RTL8822BU (2357:0138) in USB3 mode: chip rewrites REG_LED_CFG bits under load, throughput drops 3-7x
Message-ID: <Tj4vkX-fn2S8--ZtnqpK09oHJbvPrqVzVBx7xV5NY0BNltG0FjrRNBQiu09oIj_Zhuk9QKICBeG1CR_SpYG5aphVMoNkHO_D78LWUa5mXtA=@proton.me>
In-Reply-To: <20261218143521.Horde.i-3rgOFxn8ciSA_GoeeDBGf@mail.your-server.de>
References: <D04iKGmP_mh7nZPpMULYtCQzmTqJ9dNsOeqAapYYpI9SZvcMUUm0V59DFeN6uz-ubdC5-1zxxyJWxW1shs6uClIvs07N_tQ5vgkRNg8o3Sk=@proton.me> <0b2383fe-a9cd-4997-a6f3-1e5530a56fcf@gmail.com> <20261212165831.Horde.FKoglxajg9ajXfiRPSAkfQk@mail.your-server.de> <tRJtZT3KmHNbT4a2npZzOfsClTR5gqiDRqAUzjenasUrYlXKcfEd2z9hPLXx-s2eu_kZ2rJ-U2Qz5MHhq-NtCXNNSaDXID4rZccZq9acEYM=@proton.me> <20261215192515.Horde.Bhikivmhl86LIbo7zkHaOYB@mail.your-server.de> <20261218143521.Horde.i-3rgOFxn8ciSA_GoeeDBGf@mail.your-server.de>
Feedback-ID: 215756000:user:proton
X-Pm-Message-ID: d7fde7773ed3dace194ae8b4f2c2cb4a2622343c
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
Content-Transfer-Encoding: quoted-printable

Hi Martin,

Thanks for the careful follow-up. Three things from my side:

1. Per-chain signal confirms yours with firmware 30.20.0. From iw station
   dump (signal avg per chain), at 6 of 6 measurable events chain 1 drops
   by 8.6-18.8 dB while chain 2 stays within +-2 dB; at 6 of 6 restores
   (writing back the normal bits of 0x4c from userspace) chain 1 rises by
   4.5-14.9 dB. The combined "signal" line barely moves, which is why I had
   missed it.

2. On rtw_usb_read(): your reading of the error path is right and worth a
   patch. But in my usbmon captures it does not explain the events: all
   60,883 control IN transfers (10 captures, including the event moments)
   completed with status 0 and the requested length. And with the driver's
   LED trigger off, my own userspace RMW of 0x4c (fresh zeroed buffer, so n=
o
   stale driver ring data) reproduced the state: the RMW read 0x01288282, t=
he
   write was 0x01208282, and the first read after the write returned
   0xb40d8182, as did the next two read-only reads (60 ms), before the next
   RMW wrote anything back. 2 such events in 1,252 writes. So here it is no=
t
   a wrong read written back; the register changes right after a correct
   write. Both findings fit "no LED write, no event".

3. Next I will test clearing only bit 26 vs only bits 31/29/28 from
   userspace, and an 8-bit RMW (as rtw8821a_led_set does) to see whether
   the access width matters.

Thanks,
noliox
