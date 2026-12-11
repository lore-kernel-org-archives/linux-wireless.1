Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031401;
	b=AZIFfEoU335aJ5daUre45xEBeuAbnPl/yEPwmFZIA2DiwdfI2SYBrX4+kTFeEcbzZM7Y
	 CCks44972M5XiBNNBuD6buqXydAueBb9P0SWFN2XhFMXp4o4QjJdzHumlVkCWOIqADtWC
	 FFI1IfiRJ3c+JORqmoqLSupeto8uJZPE3axIjR3B3NEDq+p2kWqs4WaxLum38ZZXLAzEz
	 53+oyVELmDeMdb8KhjzSLIy/D0Kx57ryuPUNE+62nRjLhzzNE2gY65vXquH4TDQ53/ksi
	 ngouJPL2KH934vg9RV66Gqag2oz12LXEIohGBgTIWkp75ZEWLXpq1ah71swAO45yz7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6qnL+eDyDI3FymCJ2tibuiHQKpnfgUNfqspqhuyjF0c=;
	b=BTlId0emfY5a2PoHy7IjMNgF9mKmHB7kMXiknoFN3ZWiNnh04I8tHQlrbhHe4c0XTa09
	 begZDS1EbM5cu1Ag9frahWAeYiHiCWNy5ahmgKpSlw5rXCrjf2B0YR6KUnyol4dB2FSaa
	 2JHjQfGMkEHYTB0+XIHYSfgfnxF6oz7hX9fE4rd16Bla6Op7yW/iZTWdKdyy+2YQdin5K
	 hzXl9fcxP0KUqrhA2pRCNglM7RbpNfro3gsxYyo31uB1ZrkAkhmMrp6kk7SDT3nH77LeJ
	 P6hJechd6eKDj3GohZ4LVr+3a+hYYb6klU6OZjAWboMouxVzHO679vftpt+faZFqCgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnsBQ53N;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA945606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 23:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA945606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnsBQ53N
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so11692755e9.2
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 15:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797031399; x=1797636199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6qnL+eDyDI3FymCJ2tibuiHQKpnfgUNfqspqhuyjF0c=;
        b=BnsBQ53NBDHZ2uBwYXWvvn4MK3taDF8OFLmJ0kbyr6cMPDfqdLciIqOlp5FGyJ2U4p
         f2NcEZApXbrT2rEVSX1nzRuyiJjVmzy7TS00mjZvmCjYvXp0rxuSzQWmQrmsrDXvmC1r
         RRZyzrscRDS3rxEuU2FbbcJduWCX/FUPVTxs36iFHf6Y+qaJArI1H6faX0JOAvqk1tlu
         0pnshkVLDRnwifhPvhTtum9XzTOY+Dy7XrOPd0Z/OiVegSlfMhKVmkA9v8d8qJD0WQJl
         2N9ItPDlwv2cPrGgPX7Hx+yVPXOhQHxjEaadDqCIhVHrdUN06SlpheYJ9aaswq+9Gnh5
         l6tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797031399; x=1797636199;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6qnL+eDyDI3FymCJ2tibuiHQKpnfgUNfqspqhuyjF0c=;
        b=2wmp+nb/z93UDkGHt5P6RLulpBqWANUD7jZ6v/132Aif1JjOL2OhAoTfZlNU2NVA+2
         w/2iN/MTRgs/vY8ERxWvCxcBhbKkMUGtn9R0Sqbdy3EiDraDJCgRuBGHFyQRnnL5GedW
         dcQoEtYOIe3WvJzXZEROcIK4KteByX3c9WxWWS2NX+IUJQ0zcty/i+obGYsn4TVpEgvL
         ltGkv457HSoTZgV1LZxXZjpk7Tjq3qclMGzB7myqlyb9tyUhGn1S3XZSOknspQXw8N+l
         6iMJBji0LxeWWwgYqNx/Cx14IhKOSOGCOqbfHo7HOHGh8dGvy6Stn4mIz/LjaVBJwXS8
         BBsQ==
X-Forwarded-Encrypted: i=1; AL+hErEvEqsVCiay7+AWGgPi2/ey2Nbpsy1hPeNoUOYuyslBzL2U+UGXG1z5tOrAFBai9lEEZMdA3F+MJH02tSEihg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9/t/gr9XUPg0BilNrV48Kx++6TCw06QkMvG5TNWw95Sekjk7hi
	PKh/mybMTM2uww3k/hxeA1hv9b5WWmBKPttMC7Grj7mHR4zbWfrwUhRz
X-Gm-Gg: AZFdTZd6JB0UOUwhyD6JeZNPtejZSrwsRQHLdpdzcMw5WaODNnfn9dfOzpgRoxkhGsi
	eit9rsub9U05kudOWiuk+xOn5ckeKd36vag06hDK/8QqQhZZx7mzSOGrVEJX3jg/XwstdBXw31A
	zkjh5PbSq4KDFXz4psBDTuMUxPs+I14xM0Vjrp4znhfG0G0R2OTNW3xREzqN45dzxs07RaVfaCP
	qDgzjGczyPc/faRMfMoSttPI587uhWRblPTPXOlyaXkjNUM+nZzkG1c5Awj2O38EzD20ErT7zIn
	aS97QjSvLrwGUUUqtqM7CjxTjm5x0IFHB3Ew37KUe2Ajm0SaQhNS4VawJk3XwvBfUecEHC7N2ns
	ImnHnXOf4iwyZqegMI4jniflO7KEgYVCvkmiGYmdT+VOUaQjXMRNfEK7O9vKAeb+zgZvIdaxs4L
	cfCi+mO8py6V3GMIljVUjgoz3ntTeVMPO134HgzOiAI0c/2pZDm3soTUvvZSm0gxzyDJlKLJQfn
	wYXhWGjCql96ljxbKqqFoGVxpJbKMv6OdSSPhsuvbje34MQh/JyYk98jGqyyXAOvjX357vSkxHK
	frDaE0wSaApPWlTaR1nv7imMbheV3ENqQ5Ceqn0=
X-Received: by 2002:a05:600c:310e:b0:4bc:2ae7:6d9f with SMTP id 5b1f17b1804b1-4bc2ae77037mr71456215e9.24.1797031399202;
        Fri, 11 Dec 2026 15:23:19 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm117220985e9.8.2026.12.11.15.23.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 15:23:18 -0800 (PST)
Message-ID: <0b2383fe-a9cd-4997-a6f3-1e5530a56fcf@gmail.com>
Date: Sat, 12 Dec 2026 01:23:16 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: rtw88: RTL8822BU (2357:0138) in USB3 mode: chip rewrites
 REG_LED_CFG bits under load, throughput drops 3-7x
To: noliox <noliox@proton.me>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: "pkshih@realtek.com" <pkshih@realtek.com>,
 "martin@rfdeck.de" <martin@rfdeck.de>
References: <D04iKGmP_mh7nZPpMULYtCQzmTqJ9dNsOeqAapYYpI9SZvcMUUm0V59DFeN6uz-ubdC5-1zxxyJWxW1shs6uClIvs07N_tQ5vgkRNg8o3Sk=@proton.me>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <D04iKGmP_mh7nZPpMULYtCQzmTqJ9dNsOeqAapYYpI9SZvcMUUm0V59DFeN6uz-ubdC5-1zxxyJWxW1shs6uClIvs07N_tQ5vgkRNg8o3Sk=@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/12/2026 22:52, noliox wrote:
> Hi,
> This follows my thread with Martin about the RTL8822BU (TP-Link 2357:0138,
> rtw88_8822bu, firmware 30.20.0) and switch_usb_mode, but it is a separate
> finding, so I am starting a new thread. It is unrelated to the -71/-110
> errors seen during the USB re-enumeration.
> 
> Setup: Fedora 45, kernel 7.3.6 and 7.3.8, adapter directly on an xHCI
> SuperSpeed port (tested on two ports), station mode, 5 GHz AP, 80 MHz VHT,
> signal about -70 dBm. The kernel is tainted by the NVIDIA proprietary module;
> I could not test without it, but the change described below is made by the
> chip, not by the host.
> 
> Observation: with switch_usb_mode=Y (USB 3), under load (Speedtest)
> throughput drops 3-7x within seconds and the adapter LED turns off and stays
> off. With switch_usb_mode=N (USB 2.0), same AP, neither happens.
> 
> Evidence (usbmon on the adapter, plus userspace register access using the
> same vendor control request the driver uses):
> 
> 1. In 7 usbmon captures in mode Y (12 events), REG_LED_CFG (0x4c) changes to
>    the same value, 0xb40d8182 (first read after the event), with no host
>    write to it: the driver only does its read-modify-write of LED2_SV
>    (bit 19). Normal values look like 0x00208282 / 0x01288282. Changed
>    bits: 31, 29, 28 and 26 set, LED1_CM 2 -> 1, bit 21 cleared. In the one
>    usbmon capture in mode N (51 s of heavy load) it never happens.
> 2. While in that state throughput is 3-7x lower (e.g. 181 -> 51 Mbit/s,
>    98 -> 12-20 Mbit/s), the TX rate falls to 27-117 Mbit/s and ping reaches
>    seconds. USB transfers complete with status 0 in the slow phase (one run
>    had 3 bulk OUT -71 on ep 6 during upload). Bulk OUT stalls of 0.4-3 s
>    appear at the start of some events.
> 3. Intervention: from userspace, clearing only bits 31, 29, 28 and 26 of
>    0x4c (everything else untouched) restores throughput and TX rate within
>    1-5 s with the LED still off (8 restores that included these bits, in 5
>    runs). Restoring only the LED bits (LED1_CM=2, bit 21) turns the LED back
>    on but throughput stays at 5-9 Mbit/s.
> 4. In some cases the chip rewrites the same value again 1-6 s after a
>    restore; in others it does not.
> 
> Questions:
> - Does firmware 30.20.0 write REG_LED_CFG? What do bits 31/29/28 mean in
>   0x4c on the 8822B? (reg.h only names them in REG_PAD_CTRL1.)
> - Why only in USB 3 mode?
> - Would re-applying the pin-mux setup that rtw_mac_pre_system_cfg() does
>   (clearing PAPE_SEL_EN/LNAON_SEL_EN) be an acceptable workaround, or is
>   this a firmware matter?
> 
> I can provide the raw usbmon captures and the small scripts I used.
> 
> Thanks,
> Noliox

REG_LED_CFG is not the only register whose value changes for no reason.

https://lore.kernel.org/linux-wireless/b69f6496-dc12-4662-84ac-aa62d0ceac3f@gmail.com/

Someone here has been trying to debug:

https://github.com/RinCat/RTL88x2BU-Linux-Driver/issues/179#issuecomment-7431922461

It's possible the only problem is that register reads sometimes return
wrong values, and then the driver writes them back and makes them
permanent. That could be what's causing all the other issues we see.

We still don't know why it's happening (only in USB 3 mode), and what
the Windows driver is doing to avoid it.

I had a look at the Windows driver's register writes and tried the most
obvious ones: writes to addresses >= 0xf000. That's USB stuff. Nothing
helped.
