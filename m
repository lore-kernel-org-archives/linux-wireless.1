Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359125;
	b=2ZG6IXaUm1MynsrFHuLw+Bmu0GbKSqiN8pj2A83l1XTN8k9KFfl5fAshdJx/2GV/OK+Q
	 rMWWXycdvODJwjhkt4DXhROvDTK/xgcwHUt3BKHjlqI3K5k4HyhLf8RqJbSwnaPOJQu3e
	 cRUvui7RqR7K+qYpYOCN4kxaSOl2XoNzEvywVciAby6F6lnborrYIqWSF4e5GSgDFOKwZ
	 4gjp9ihxIE8SMBTUETc5AF8bHNg0L/elq6f1GQETdtYaZUOgmU4kslJ3fyQRJEL0qS2tO
	 B8QDOY4hvFsxTLe6Uq+mMQdzBcvGF27vU+FyhLjnSV5DicMrvmjMhBdLwFliBHSch1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359125;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=vgDy43Ea3wjKL+a6iaN4jk2makFAmFK6oYZSIOcvgQc=;
	b=lmgE56ML6o6wVHqtdKR5gmbk9Fc9/a22NRVIqQ6yT7oLlvQJMKbtUoFVUyKow08UN2NG
	 MzzsfklXmIBG9bQlvv6KbHnui2RFq8HLrGcBkojV6Aao6wL9FbJuwMDEatuVXh+OLCc5q
	 co66IuIRIn6C0j82A0P2rF2ZUz2GQGLlBRzaCVAGqSdy5J3asPGoWyhGcPGKRIAADlp3D
	 3aF0nZ4kdt8mUBhJsstf8/hrIfhtyfzAAJ7SafV0UxDIeEQSiqsRD7gJSVKMxxWUVfrAG
	 LmNGE1+287CsM2S8SewQP4N3czj9qFPxhjn06t0RLVCMPpu8XCrLJ5fq5oDrTmki+Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=kb7Zm0dE;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F37FC606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 18:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F37FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=kb7Zm0dE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description; bh=vgDy43Ea3wjKL+a6iaN4jk2makFAmFK6oYZSIOcvgQc=; b=kb7Zm
	0dEG1E73Si2p3HxfajPaWaO80saJqanLYVRntrhfUbBg8bFkiryGL35ObrEwokoMSev+87C2bvecL
	zZHii0yBUz8KhwjMl8Cbyw0F3bYBCQtsYNR3/zx4TqS19MiE3KW5B3ZVWs+G/pi97H24kCewhIgtI
	i3s6lp+WA+LLNzQNa3AkNMYkuOZ7oTHfYnSnmbOLGTc6pOI5gtKf+jphKqDVmVIox6cMsMvDO6bVf
	VXkGjw5hIB3H5JviReSk4xJLU1g+bt23UDrApaa8C7PUQLNrRMDQOuaBoA3FPquRAKFfsTCW9Ss7M
	NGsdXuZIi3Sy3XaFjZGSJT/KH5oBA==;
Received: from sslproxy04.your-server.de ([78.46.152.42])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xdXDA-0004bi-0v;
	Tue, 15 Dec 2026 19:25:15 +0100
Received: from [192.168.0.33] (helo=mail.your-server.de)
	by sslproxy04.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xdXD9-000Pir-22;
	Tue, 15 Dec 2026 19:25:15 +0100
Date: Tue, 15 Dec 2026 19:25:15 +0100
Message-ID: <20261215192515.Horde.Bhikivmhl86LIbo7zkHaOYB@mail.your-server.de>
From: martin@rfdeck.de
To: noliox <noliox@proton.me>
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 linux-wireless@vger.kernel.org, pkshih@realtek.com
Subject: Re: rtw88: RTL8822BU (2357:0138) in USB3 mode: chip rewrites
 REG_LED_CFG bits under load, throughput drops 3-7x
References: <D04iKGmP_mh7nZPpMULYtCQzmTqJ9dNsOeqAapYYpI9SZvcMUUm0V59DFeN6uz-ubdC5-1zxxyJWxW1shs6uClIvs07N_tQ5vgkRNg8o3Sk=@proton.me>
 <0b2383fe-a9cd-4997-a6f3-1e5530a56fcf@gmail.com>
 <20261212165831.Horde.FKoglxajg9ajXfiRPSAkfQk@mail.your-server.de>
 <tRJtZT3KmHNbT4a2npZzOfsClTR5gqiDRqAUzjenasUrYlXKcfEd2z9hPLXx-s2eu_kZ2rJ-U2Qz5MHhq-NtCXNNSaDXID4rZccZq9acEYM=@proton.me>
In-Reply-To: <tRJtZT3KmHNbT4a2npZzOfsClTR5gqiDRqAUzjenasUrYlXKcfEd2z9hPLXx-s2eu_kZ2rJ-U2Qz5MHhq-NtCXNNSaDXID4rZccZq9acEYM=@proton.me>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28212/Tue Dec 15 07:27:45 2026)

On 14/12/2026 12:56, noliox wrote:
> 2. Bit 24 changes between consecutive reads in my usbmon captures, but I see
>    no host write that sets it to anything other than the value it just read

You are right, the toggling of bit 24 does not show that. I take that
part back.

We ran both checks with the same adapter and host as before (RTL8812BU
2357:0138, rtw88_8822bu, firmware 27.2.0, kernel 7.0, 5000M). The AP is
an MT7921AU on the same xHCI, channel 36, VHT80, TCP iperf3 alternating
60 s down and 60 s up.

1. LED trigger off (echo none > /sys/class/leds/rtw88-*/trigger), 0x4c
    and 0x64 read only through debugfs read_reg at 50 Hz (one run at
    10 Hz), signal about -15 dBm:
    - About 23 minutes of load in five runs (the longest 7 minutes).
      0x4c never got bits 31/29/28/26.
    - About 58,000 clean reads, and no single read in 0x4c or 0x64 that
      differed from the reads before and after it.
    - Control run, same setup with the default tpt trigger, 0x4c read
      every 2 s: it changed to 0xb4088182 after 10 s of download, with
      no message in the kernel log.
    - The runs were cut short by a USB hang under upload (see below).
      During a hang the reads fail with -110. Without the trigger, 0x4c
      was normal again after every hang. With the trigger it kept a new
      wrong value, 0x21202222, until the adapter was unplugged.

    So in our data the change needs the LED trigger. That fits
    rtw8822b_led_set() writing back a wrong 32-bit read of 0x4c. We did
    not catch a single wrong read directly outside the hangs.

    Looking at rtw_usb_read() for this: if usb_control_msg() fails, the
    function still returns usb_data[idx]. That is a slot in a 128-entry
    ring that rtw_usb_write() uses as well, so the caller gets whatever
    was last in that slot. The error is printed at most four times per
    module load (the static count), and a short read is not checked at
    all. A read-modify-write such as rtw8822b_led_set() then writes the
    value back. That would explain the fixed 0x21202222 after the hangs,
    and a change without a message in the log. Would it make sense for
    rtw_usb_read() to tell its callers that the read failed, so that
    rtw8822b_led_set() can skip the write?

2. Weak signal: we could not lower the AP's TX power (mt7921u accepts
    "iw ... set txpower fixed" but stays at 3 dBm). With distance and
    shielding we got to -65..-67 dBm, station TX VHT-MCS 4, 2 SS,
    162-194 Mbit/s. That run ended after 1:28 min in the USB hang before
    0x4c changed, so we cannot answer this yet.

The USB hang: in 6 of 7 runs, always during upload, both adapters on
that xHCI get -110 in the same second. Usually mt7921u reports first
("vendor request req:63 ... timed out, marking bus hung"), once
rtw_usb_reg_sec() on the 8822BU. The MT7921 recovers by a USB reset
after 15-28 minutes; the 8822BU then stays associated without traffic
until rtw88_8822bu is reloaded. It happens with and without the LED
trigger, at 0.5 to 50 Hz polling, with and without an extension cable,
and at both signal levels. Three days earlier the same load ran 20
minutes without it, so we cannot pin it on either driver yet. For the
weak-signal check we need a setup without it (an AP that is not on the
same USB controller); we will report back when we have one.

Martin

