Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030991;
	b=J7RwxffPnb00c9NdlkGO3XDxJ8k+3PtsCs3D8KzsQoautRTp0d71c1Y0978uld2O6Yz8
	 ZOlq3NsOcGHnlH0eBNEwACcwOpeGzqJiO/ybU86GgZ2WgYdlLG5uiROgiYRROOwIUChZi
	 ntq7CnQLQigt/54Sjvq6Lk27ABD5CEJGST7gLdP71rLL+RD6zayr5AnHyOrXIyPfkejIo
	 NxodTE2hVypbTe+anK+Ln/oQ5mPDC6VrXS8nQkliglrKp2BcTRns3d8hkCPMKJV9/Nw3r
	 7LZbJbf5fyHCMppALgw1CG9HjEILYKKb3LbMRqKR9GY1JzQwMPcuZQXarc1jzUzXGEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7h5DsjnxQKK8Pg8E49tcTk2yMX9Ubynplweap36zdD4=;
	b=bIN/KDADspKyq1fKTVzr1DK2udRNIUIOnSBaBQ+5FGDe+x1XSqzhHwOBI/1WuFuHSuuI
	 ByAMoL7L/Ew3HKCEF5FjEwaTqVblzidkAeUbE4hDfMkpk6WhShy8zfGpLL/Za6stIi2KT
	 7LnA+V6tyMnbg6w0NT23NvEh8cII3lpdQ3VeuG3Ecix8MwGFC+mVmjW8VdXxv8sdfTK/K
	 jhKZmg0Tz2ojY7lFXh0kBbiZx7uGQwfngNQK7TlI8dZL/o02nCn2elI9lrYHU4LmfTzFO
	 /PaOYRbE2LplUOeq8bGiURQ8jdz100Y6rao6zd+W5YTd66iUJ1fz3bHfhssLt1bbUeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLy98u95;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49897606A6A1
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49897606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLy98u95
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb77a462c6so79074525e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796030983; x=1796635783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7h5DsjnxQKK8Pg8E49tcTk2yMX9Ubynplweap36zdD4=;
        b=VLy98u95WB6FnkSygipH370E+xwK7ceaWJeETFTtIx3V70Zo/q6wz9f6fYHw9dChx9
         C4ItEtKQMcMbZ6X+g6z6Hydkqf3WZPrTDAPO+HNsScdSrIzpFSeVcVnMrc4NIbykhml7
         lwQnCes+szH4YtFNTEuHPykYIaeV8Y86pIr/wKqKOych/VPvTCPQ2rxQgGDKjXIbQdAC
         XZbWB/ATgms90AWVZRVluu8BluOiBKQkwaUBUG0acP/B/8w5PpZ4IGuyR5olbhVbKmD7
         eyOdyqSgjAReGggjAX7CBwS7gLx08Meu+uUSwZ9dPgWjPwkFC2RZf4xVcFeaClg5QMsn
         6yCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030983; x=1796635783;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7h5DsjnxQKK8Pg8E49tcTk2yMX9Ubynplweap36zdD4=;
        b=pjxivRdtNIeSJI7yO0bTeJJBSMFTnS/EjVZ1tpaCdhXM8VJ655En9YsyDQgF4yLx2E
         ML4zTw1dcYF1Lk97TPzct0+m0+qMm0VDof4r+2F2sMHPp0a/ED26ZjAawunmpODczjrJ
         ulJaOkDL/IfMtu1ywVD8lABjJuEIlZKhj7ifgw5jqVpdoccWxcXZ2ZUoPloaUndTZNbW
         D4R1RAgJ57U51Lj72dJGzjwfhT2Ezq8+rWEJZaWViXGbTXPk4yF291NbZ6pSgx6zDXSU
         ViQ4Bcm1tFX4sSDBfOJk/+q/txbgej5f8ggEM3yE/d2caUdBCgsDUV5GOl+qTn/LIJxr
         Qk2g==
X-Gm-Message-State: APuU4Z9sF9W6DkGnqyZ1bylNT1A5oeXS3I17E9QVKKqt1CuLTtjPGprl
	/TH+jEeoLQAqu3jT43qZMsLxzzZRBWIwMdCMlFdX9FjKBkz/s0fGn3dI
X-Gm-Gg: AZFdTZdON0MjdT/xtlxbWwaVmk2UtT3VjnsfsCurCb+0M7C2j/7kn8EcFcyUbiLfc6b
	FitW1FYXrMoWYw+UhdTROrDkYt01oJhwe4fgr6jLcDGHkSFKCxs0E54IK1OmnrZIY/0uLrEwrZD
	xqSlND4GQ6ddE+8+1qlUWiArwSfUZbpqGd4TB2aGKqPW2itlBZkb0GD3nJ+OdbP0pUHiX7h5eWT
	vUREihAOyCJ72zc/b4UiEoLzQVSaIO+MCLo0qXUAdHmHOMZcoV01yQDv2PdbbGz3IxeN523xdBe
	dFQwuk0TcMXpzIKoL1FZgbnoI47HhSKFJv5rUypVxn74wpb3R/jlCtanes21ztL4RRA6pJTQfvC
	GFveWh4RzlShnDf0+UelEvQ8RobjFBlRh8GET6iJezXzHEO4VelK6wlWsRP6IdZsLHXRVQu/Qr2
	3+f7iorrwJJVzfEXAc3GYZzx4Dybek1fvHKiu8VX25kpceJKSWRiA+Mgc5bJrKsd3vi44Z22GPM
	t2FRu+DSu2fb9wZuYMCQ4/CNCBwBEM+JTyYwvLmDY554xqBKEe41MjgEP6bXTE2fbtulGmRVMaG
	mvvasqntM3uH96/nj38QwFk2K8gDe4wINzTXZf9tgBExufYSshcUaWBjemJFBpbZy+eTlU4yzOb
	RMH1IAzKoJm9pKVIaQk8eWF+3wqqIagl+poK6WI33YGhxRTTXENNF4NHdhEyWXvU8wwWzEb1CmE
	pL+IFSoXGCu+b1upWBqLfjl04OKoQQQuKA8vVo8paq4DL+Y8rfqc2M
X-Received: by 2002:a05:600c:37c6:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bb88812a84mr670075105e9.13.1796030983399;
        Mon, 30 Nov 2026 01:29:43 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm780008885e9.2.2026.11.30.01.29.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:29:42 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtw89: 8922a: redo channel RFK on a bad DPK result
Date: Mon, 30 Nov 2026 10:29:41 +0100
Message-ID: <20261130092941.27672-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <31b6a0c046fc4d6ea53b967c965abca5@realtek.com>
References: <20261123193413.71430-1-pepe.schlehofer@gmail.com> <e743abd631724374b35f7789143c11e7@realtek.com> <20261129091753.6977-1-pepe.schlehofer@gmail.com> <31b6a0c046fc4d6ea53b967c965abca5@realtek.com>
Content-Type: text/plain; charset="utf-8"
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

Ping-Ke Shih <pkshih@realtek.com> wrote:
> By the way, can you try station mode to see if it has similar symptom?

On 5 GHz channel 36 in station mode, path B TXAGC was 0x33 or
0x34 in all 40 connection attempts. In AP mode during the same
boot, it was 0x33 or 0x34 in 31 of 40 start attempts, 0x29 in 7,
and 0x00 in 2. In the channel 36 station run the AP was a second
adapter a few centimetres away, and the AP run had no client. On
channel 149, path B TXAGC was 0x34 or higher in both station mode
and an earlier AP-mode run.

On 6 GHz channel 5 with 160 MHz bandwidth, in station mode
connected to a phone hotspot, path B TXAGC was 0x30 or 0x31 in
8 of 40 connection attempts and 0x39 or 0x34 in the other 32.
Those 8 connections still passed traffic during a brief test.

Before each connection attempt or AP start, I brought the radio
down and back up. This was the in-tree rtw89 driver in OpenWrt
main with firmware 0.35.80.3, not the morrownr driver from my
previous email. I can send the logs if your RFK experts would
like to take a look.
