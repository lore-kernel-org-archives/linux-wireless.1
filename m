Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249372;
	b=sxhV8UG047jXOgNveCmZJOss714yMb/ZyhCHuMyiOsZy2Gg2Vc1jF+3kJMc5ZoNccsRv
	 WdR9HCgRNuMVSxNZs7jZ2bnVB6M7UU3Ew2jaJaqIn5BaYSQA1fivLUDjRlnh+zuZde2kz
	 z4zWrO2iaep8rcZrRIJvM0ar+A/YePvpzoCkUz6SvYhJjvTZz7Nvhlv5hqZ2HcOVI0j0W
	 RLYmFbkaXyA6behUXpwyBwwHmxrUqsxFFFR9/ITJcc1D8rN012yZzd7bdZhUBLG3xoGqW
	 JQ5lAEbvKjH23TR63RYyyn3inJy/UCZ72ZCIHsGIAlollIL4EC6XLObngb1pzw5QDNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249372;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tKOD4N4hBqbkLsC7Umd5RQGl1XYYJgJRkO4C7ltxQRE=;
	b=bM5hTIq6th9aks1CjkqHN+332+iLL1FlkeAI3Q+G4J67LqFpAiSsi1jjobTdhh0ibm1Y
	 IYE3XRUdZ8MSHFMctDdGpzVChAnYfDLXwFJ7Nnzewb8k+NpqhvBiX8PiW8bFonNZhxA7F
	 XCvHy52mkcDv3hreTrOz3gfUoC/darvc9IAqQ4zFG2yUKeRr89iy4jrt47fB2I8wMnnT8
	 m4gaK6FQg2ZDtTasuKzuGyShQ8po+NOZytS+vBXe5gz9di3Z8pjSOcpxiYs30i43Ejy2+
	 lPH35q6wUhWHGvb3jEmaDMPn88cprdc6MKJV77oBn54hTWQWOWW05b1F/FLDSeey5ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3504D606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 11:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3504D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=h23h3idxgbhk3ialywqveyg47e.protonmail2; t=1797249367;
	x=1797508567; bh=tKOD4N4hBqbkLsC7Umd5RQGl1XYYJgJRkO4C7ltxQRE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=CTcxd8gZ/qJdDvV222Y+Zn5Pe7/iEMgeIucnXgTov3h5XNUJJXzgBbEENWfWDzD2k
	 gUftjODcjMGbs1K8+rAx5kfIiEgp/TWtlOM6y1T/3H5AoBy+97YFmBvAB7lWXaILok
	 jSLK5TgbuAmVONBdCCzjzAEgb1BgbYMddT+G+mQ4kKsSLt3agNjh0JUqqkNjQ9uljV
	 QtYjTiqK5IpH8o4y5Wt0JuhX0Y3hsq8KE6R7/spLuWWqEF/KFkUr8MuB966KbNsiwD
	 EQT9AFrt4lA/4brZrlFNfvquK4yVbZldtwBWwY5ke2oruKHvdnmh/NaHgFm6G0ivI4
	 KvkEWomLwDAFQ==
Date: Mon, 14 Dec 2026 11:56:02 +0000
To: martin@rfdeck.de
From: noliox <noliox@proton.me>
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>, linux-wireless@vger.kernel.org, pkshih@realtek.com
Subject: Re: rtw88: RTL8822BU (2357:0138) in USB3 mode: chip rewrites REG_LED_CFG bits under load, throughput drops 3-7x
Message-ID: <tRJtZT3KmHNbT4a2npZzOfsClTR5gqiDRqAUzjenasUrYlXKcfEd2z9hPLXx-s2eu_kZ2rJ-U2Qz5MHhq-NtCXNNSaDXID4rZccZq9acEYM=@proton.me>
In-Reply-To: <20261212165831.Horde.FKoglxajg9ajXfiRPSAkfQk@mail.your-server.de>
References: <D04iKGmP_mh7nZPpMULYtCQzmTqJ9dNsOeqAapYYpI9SZvcMUUm0V59DFeN6uz-ubdC5-1zxxyJWxW1shs6uClIvs07N_tQ5vgkRNg8o3Sk=@proton.me> <0b2383fe-a9cd-4997-a6f3-1e5530a56fcf@gmail.com> <20261212165831.Horde.FKoglxajg9ajXfiRPSAkfQk@mail.your-server.de>
Feedback-ID: 215756000:user:proton
X-Pm-Message-ID: 2c3460d827edd0df0799e8fed316cd19c9438b7b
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

Hi Martin, Bitterblue,

Thanks, that is a very useful independent reproduction. Two points from my
side:

1. In my setup (firmware 30.20.0, about -70 dBm, a DFS channel) this state
   comes with a 3-7x throughput drop, and clearing only bits 31/29/28/26
   from userspace restores it within seconds (8 restores in 5 runs); the LE=
D
   bits alone do not. Could you check whether the drop appears with 27.2.0
   when the signal is weak (around -70 dBm)? That would tell firmware and
   link margin apart.

2. Bit 24 changes between consecutive reads in my usbmon captures, but I se=
e
   no host write that sets it to anything other than the value it just read
   (the driver's read-modify-write writes it back unchanged). So its toggli=
ng
   does not show that the driver's RMW is acting on those bytes; it is the
   chip, or a read, that changes it.

To separate "a wrong read written back by the LED RMW" from "the chip chang=
es
it": I will disable the rtw88 LED trigger, so the driver stops doing the RM=
W
on 0x4c, and poll 0x4c and 0x64 read-only at 50 Hz under load. If you can d=
o
the same with debugfs read_reg, that would be a good cross-check.

Thanks
