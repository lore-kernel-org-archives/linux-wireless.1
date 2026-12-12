Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091121;
	b=a0ZWTdp6RoYGAV2pMwrgusOJqTxwJFNQSURjEtEC3l166QWCeFUnAviHfvniVpVcU5B5
	 NB2MYxUEY2oAhbfI2GgpcK/HnRWXF5CJ6h9R5oqisZcBcIXPWnDgj21ZxQju0z//hO4ad
	 j+0tE6QpWo0vk+EeBH3SqeAj/2T8CujRfSoRo3d4JY7Gn03at30C9c+Y0wDN01avpX3CB
	 X0eX8jlC7olv7VunGchOp7xvHL4NLwZ62ksn2zr9R9czKnlHgK0tSY4m26b0NEOVycbhG
	 BNUpJQ30jIRjvUh1vF26m+FBECcmz/jcNuqX2yrTQezO0F0+z8f70+FciEo/mq0RRPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091121;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=+eSh3iNyrlbh307a38XiblUx3IGAHurtnP7ATefGhPw=;
	b=wChBJGS/DolWffBo448LIAM3JSCm0QuMEomgo2H8cSj+7zZx6eFdP/ciOQyPgJBUqVVt
	 RJ3+19lDIftMLDb8iKhmjHbc2OzFYNkEpx0xcFm3tbTsYgG40KNvvaWJUUGbQ40qWscLu
	 o2SFtzn/O11duqFbiH0cJDrMs/V2QHx7bAfBAUmayvLEUTUsH39t1iuhSYQcvE7ZE+4NN
	 2q2kUKHp8qJAluwW8Q/PRq9hARawJ/dA7FCZ082mdU3zJp8CAYjNPMT4F8/YePFYbQJGk
	 1QSao0AJkdec14j8WPeNaL1bOdOp+cVCAP/BviXfHOjcHcM62ciBEioSY6yY+qn7KYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=RzYtkb9b;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CB5606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 15:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31CB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=RzYtkb9b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description; bh=+eSh3iNyrlbh307a38XiblUx3IGAHurtnP7ATefGhPw=; b=RzYtk
	b9bMc/p8xLY+EDa0WDlAlmsksvKFExQZSFnS4Y4LKAJUmCNm+YbPpgpmb8xV5WagySd0k1MuVFR2g
	7/kUo4SMlNNtLYKXcTTzvdueYFfqhOoaiwgWANGbvNdum3PADgxpAaUCWPix+6liry5w0DPmJZbV7
	mrliHhDUsBxSlcUxJTw9RI9GXctdnvQipLjlaRbAWXXPVjX/6h/A0pr5WcQm5AArKtDacfQbkrnAm
	B1WKFMXdEQ4GXdIOniJfEqYdLY7TT4lGkiirf0vv02FQhwjZbnmgrN/LZ55geS5OvX4GK6KR0C4Dg
	IwuRcKj8Cxx55p2absxdNl4aPTptQ==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xcPUW-000M1S-0q;
	Sat, 12 Dec 2026 16:58:32 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xcPUV-0005HH-3B;
	Sat, 12 Dec 2026 16:58:31 +0100
Date: Sat, 12 Dec 2026 16:58:31 +0100
Message-ID: <20261212165831.Horde.FKoglxajg9ajXfiRPSAkfQk@mail.your-server.de>
From: martin@rfdeck.de
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: noliox <noliox@proton.me>, linux-wireless@vger.kernel.org,
 pkshih@realtek.com
Subject: Re: rtw88: RTL8822BU (2357:0138) in USB3 mode: chip rewrites
 REG_LED_CFG bits under load, throughput drops 3-7x
References: <D04iKGmP_mh7nZPpMULYtCQzmTqJ9dNsOeqAapYYpI9SZvcMUUm0V59DFeN6uz-ubdC5-1zxxyJWxW1shs6uClIvs07N_tQ5vgkRNg8o3Sk=@proton.me>
 <0b2383fe-a9cd-4997-a6f3-1e5530a56fcf@gmail.com>
In-Reply-To: <0b2383fe-a9cd-4997-a6f3-1e5530a56fcf@gmail.com>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28209/Sat Dec 12 07:27:29 2026)

On 12/12/2026 01:23, Bitterblue Smith wrote:
> It's possible the only problem is that register reads sometimes return
> wrong values, and then the driver writes them back and makes them
> permanent.

We reproduced the 0x4c state here, on another adapter of the same model,
and the data fit that.

Setup: RTL8812BU, TP-Link 2357:0138, rtw88_8822bu, firmware 27.2.0,
kernel 7.0.0-44 (Ubuntu 24.04 HWE), Intel xHCI, 5000M. Registers were
read through debugfs read_reg only, never written.

1. Monitor mode, Kismet hopping over 90 channels on 2.4 and 5 GHz (many
    band switches), 2 x 60 min, 0x4c read every 10 s: only 0x01208282 and
    0x01288282 (bit 19 toggling). None of bits 31/29/28/26 was ever set.

2. Station on a VHT80 AP on channel 36, TCP iperf3 alternating 60 s down
    and 60 s up, about 280-295 Mbit/s, 0x4c read every 2 s:
    - After about 4 minutes of load, during an upload, 0x4c went from
      0x01288282/0x01208282 to 0xb4008182: the same bits 31, 29, 28 and 26
      as in noliox's report, and byte 1 0x82 -> 0x81, as in his
      0xb40d8182.
    - This happened without any scan or band switch; the interface was on
      channel 36 the whole time.
    - From then on it never returned to a normal value (about 500 reads
      over 16 minutes). Bits 19 and 24 kept toggling as before, so the
      driver still did its read-modify-write on these bytes, but the four
      bits stayed set.
    - Throughput did not drop: 274-280 down and 287-295 Mbit/s up, the
      same as before. No rtw88 or USB messages in the kernel log.

3. After that:
    - The next "ip link set up" failed twice with "error beacon valid",
      "failed to download rsvd page" and "failed to download firmware".
      0x4c was then 0xb1088182 (bit 26 cleared).
    - After modprobe -r / modprobe (with "reset SuperSpeed USB device")
      the interface came up. Bits 31/29/28 were still set; only bit 26
      is cleared by rtw_mac_pre_system_cfg(). They survived the module
      reload and the USB reset. We could not power-cycle the adapter.
    - We saw the firmware download failure only this once and cannot say
      whether it is related.
    - With 0xb1008182, monitor mode received normally.

So with firmware 27.2.0 and kernel 7.0 we see the register change but
not the throughput drop. A value that is set once and then stays, while
the bits the driver itself changes keep changing, fits a single wrong
read written back. Band switching in monitor mode did not trigger it
here; load in station mode did.

We can repeat this with more register reads around the change, if that
helps.

Martin

