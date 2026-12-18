Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600931;
	b=uslIANonONGEKiv3b1/x6oVxIjNeczd6cmX+iIRhgwoeHYU4LAyulYSpeC6AtMCJz2eF
	 OAxtAaZRBM1ZSwiyMYaR7f2O2o975hmGtd7VrM19EyiXn8qPu/PnUHSCGsbjox8wRlhb2
	 lDjsAsHsBdLL3x+GzxK6kJH/IKLPGwMOgBuFZYOa6EYjr/FyEPjH4aDWT8NPpD5TtOwEU
	 SVQOsWzd6nYvBC0CqMrmjemrxytDVw6baDPjeQMzw8Jg5lQq5mIQvQREBEcRX8jBcgLQq
	 LkN8T1mbYnfH2vU/VWn0Bzxb8WG4LvnIz4yRxOHpQxplK7/twQ15XCv6X3FK6OaiHnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600931;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=rRhkoAUMCmYFkp9YF6BneGmUBsyCuPtB2FfGThTWh5Q=;
	b=MbK2S7W952t5kpTKph+s6OdLMRxK8YsyYOTlOwP/wVoH6Z8TJ+J64WiLMaOCRoz1nQJ3
	 QKco2Soh5b2YKZ5zrLWDeTZSIc68A/9gDwq6Hi4POOg9C9h5vKRZMr0STwGh4TeaT+qY5
	 eOK9bcxs4ZhsuEvPgCduphsATZSa5//Rw0J1Flf7X10GfIwwVDm0Dcw5SQAxb8wUr4Zja
	 t/x/HdvDb1doNoWZg4dZKlOVc66vWbH0Fa6SNHRqRSfW+/bkmBzudocXXMnNYwf/ZxiTK
	 7RZFugXu6yR8ykqNZgjLVIM3JVokDhlBbqjOKTJ1sfY8cCjRXTNt1Csv3RJc8/wgolw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=EtP0GZeW;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D993606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 13:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D993606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=EtP0GZeW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description; bh=rRhkoAUMCmYFkp9YF6BneGmUBsyCuPtB2FfGThTWh5Q=; b=EtP0G
	ZeWqgY0dvdWVybFexPM3FoXe0VmaBBbKgPeYRZJGrdk2o1YownGpeaAgPH4XNk5cMNQ1tv7G/Pc22
	J6tUihLkQXn9dastAjs/L5nGfEPE6Kkbz9YfjEAum61T7Qdqs3nVhNz5hvxabCNfe0Seibo3EZG1C
	0sqYyk/TszK6CZoOHLtLUkjrmFn2unEnpCIYVcnizPm6euJ6CucsjJ+aWMLY0hsTMbLO8K14aGn+a
	o5Kvlfzb2u8l2MU8HEftJqt+t0jlHJtv7K7+a+p0DdqTkKmKPL1kyNYlYn/Lio/xhWfT1qMzRzoyb
	bWmhUjX3tAcM+6/P1CUXLp6xN1h0w==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xeY7G-000EtG-1v;
	Fri, 18 Dec 2026 14:35:22 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xeY7F-0003MT-2I;
	Fri, 18 Dec 2026 14:35:21 +0100
Date: Fri, 18 Dec 2026 14:35:21 +0100
Message-ID: <20261218143521.Horde.i-3rgOFxn8ciSA_GoeeDBGf@mail.your-server.de>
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
 <20261215192515.Horde.Bhikivmhl86LIbo7zkHaOYB@mail.your-server.de>
In-Reply-To: <20261215192515.Horde.Bhikivmhl86LIbo7zkHaOYB@mail.your-server.de>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28215/Fri Dec 18 07:28:18 2026)


On 15/12/2026 19:25, martin@rfdeck.de wrote:
> For the weak-signal check we need a setup without it (an AP that is not
> on the same USB controller); we will report back when we have one.

Here it is. Same station as before (RTL8812BU 2357:0138, rtw88_8822bu,
firmware 27.2.0, kernel 7.0, 5000M, default tpt LED trigger). The AP is
now an MT7921AU on a second computer, channel 36, VHT80. Station signal
-67..-72 dBm, station TX VHT-MCS 4, NSS 2. TCP iperf3 alternating 60 s
down and 60 s up; 0x4c and 0x64 read through debugfs read_reg at 2 Hz.

1. 0x4c changed after 7:54 min of load to 0xb4008182/0xb4088182, the
    same values as before, with nothing in the kernel log.

2. Throughput, 60 s sections:
    - Download: before 155 Mbit/s on average (4 sections), after 105
      (5 sections), so about -32 %. The drop came at the change and
      stayed.
    - Upload: 158 before, 150 after, so hardly any change.
    So with firmware 27.2.0 and a weak signal we see a drop, but a
    smaller one than your factor of 3 to 7, and only for download.

3. At the same moment one of the two receive chains of the station got
    about 8 dB weaker (iw station dump, signal avg per chain):
    - chain 1: -64..-70 dBm before, -73..-81 dBm after
    - chain 2: -67..-74 dBm before, -68..-72 dBm after
    Distance and setup did not change. Afterwards the station mostly
    received with one spatial stream; its TX rate stayed at MCS 4,
    NSS 2. That fits a drop in download only.

4. Bit 26 of 0x4c is BIT_LNAON_SEL_EN, which rtw_mac_pre_system_cfg()
    clears at start. After a module reload the register was 0xb1008182:
    bits 31/29/28 still set, bit 26 cleared by the driver. In that state
    both chains were equally strong again. So the lost chain goes with
    bit 26, the LNA_ON pin selection. That is one run only.
    In the same state the download was 131 Mbit/s. After we cleared bits
    31/29/28 from userspace it was 148, and 0x4c stayed normal for the
    next 4 minutes. That difference is small and also from one run.

5. The USB hang from my last mail did not happen in about 25 minutes of
    load with the AP on another computer. It needed the MT7921AU AP on
    the same xHCI as the 8812BU, so it does not look like a problem of
    rtw88 alone.

Martin



