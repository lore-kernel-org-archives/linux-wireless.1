Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952957;
	b=yYu38i4IaKLQqob38EH6GDDsQNGyHq2mDweGyWem1z8YZw2COmY+PqEZUXwJe+L1S+B6
	 9gDejghLCiqYyFHT9VkC8637EaAKzDjD/Chmy5HRCzt2/P2ZsN7quEOJ+bGNEb5K0rRjr
	 gH8ocwszXj68thXLKf5ZXQdeP/5o3RD3poYaUqbYdnUWPOfGg/FXa3guzVd5lv+xClkgv
	 x1CeWDgrhinfdmPqOQ8fPqpEGTrc5/MbRfEattx57Q6xX3ZN2UBj8VzqSHLR+xvhTKYeC
	 gtWp2VunL3AAj5TLla3jaaKnemd10tA4JIvywHst9bZMxnKxg2lVHsB2EQJaSQ2rT5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952957;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=M1YnR3NiZl1SNFTp/wCnxnDerZa/Tegr5CmgIWxWB2s=;
	b=QqolONbCyJAE/iBojwWyoWKIoWtSEBjyrE67pFzVUJ8wwhn3vdO/oDT9wRoZ7OVTPJ7a
	 Ls9SZ5NpV9iO2cdDGrXLoJgvSjcywROd2hwg5gJQ6xOVqzUCsnkL5/IeemSLFPLwoi+gp
	 7v+yishPHSk2yLMnbbCjGtT4/0Gs78DJnOjSx3e1o+5UdHW1zgupJ+D07Qu/2oMssV6f4
	 VJlxS2KuFUctZHyq76TMkJos2IGlQKPHnGelkwuSHiKDWYnA5Rs9i3Hd/8vJHmalxJQs8
	 /tG60DYVjAPdRTlE8h0VyrmX/i+zaEf303NJH1Wwc4rnO0B3k1TZbvq+M1wB/9q+B6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=lhSsVsCR;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487B0606A686
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 11:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487B0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=lhSsVsCR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=M1YnR3NiZl1SNFTp/wCnxnDerZa/Tegr5CmgIWxWB2s=; b=lhSsVs
	CRlunfJSTdj0r36nJdXZlzKvaBdX/XVlfcJZPArC9HKt5kOXnqkbO27euVfrDmFVBkvZptmYy44gZ
	JV4mHjPAIn9e2wLHShRLYFh0v6PqDxcNoP2agYiTP70+s36vAHB9RScZHUcBxxGxKPS0BYwaS7b6o
	077x76u30ylVxVlLimIYJq9rIsx6qplouEzRQHPWBiBCEXxZ8SAjgjaaVEYcej5AwB+ct62XpF8Yj
	B8l5yJqb9aXe5mB0JfgQVWbyAcjnuG3TV/hpJtPFGSQm5ThJ791M/J3PLdeL/5BsmC3zEEcl+4J13
	2icKrOCkjI4ItzUiVUnErCMUuRJw==;
Received: from sslproxy01.your-server.de ([78.46.139.224])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xXdP7-0007vW-0q;
	Sun, 29 Nov 2026 12:49:13 +0100
Received: from [192.168.0.30] (helo=mail.your-server.de)
	by sslproxy01.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xXdP6-000Fhu-38;
	Sun, 29 Nov 2026 12:49:12 +0100
Date: Sun, 29 Nov 2026 12:49:12 +0100
Message-ID: <20261129124912.Horde.kkahyRH_F9yszmmTQ4ZVd2O@mail.your-server.de>
From: martin@rfdeck.de
To: noliox <noliox@proton.me>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com,
 rtl8821cerfe2@gmail.com
Subject: Re: [REGRESSION?] rtw88_8822bu: severe throughput drops and USB
 errors in USB 3.0, stable in USB 2.0
References: <20261128231309.Horde.6X__O6-Q_6BbxNQxiTllp6g@mail.your-server.de>
 <4Wl7Boxxf4oErMUGzqTlx6UJpccqSaz_rGkKWUc57ZU_zO7oElwPYSY21KgG9qR0Kh3M8YQKOyjkSPSftlrJd_doAnMvQpmqejuySUv18go=@proton.me>
In-Reply-To: <4Wl7Boxxf4oErMUGzqTlx6UJpccqSaz_rGkKWUc57ZU_zO7oElwPYSY21KgG9qR0Kh3M8YQKOyjkSPSftlrJd_doAnMvQpmqejuySUv18go=@proton.me>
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
X-Virus-Scanned: Clear (ClamAV 1.4.6/28196/Sun Nov 29 07:25:42 2026)

noliox <noliox@proton.me> wrote:
> Martin, which kernel version are you running? That would tell whether
> the -71/-110 split follows the kernel.

Ubuntu's 7.0.0-43-generic, which is based on 7.0. In our logs both
lines fail with -71 at every mode switch, within the same second, so
that matches your 7.1/7.2 sequences.

rtw88's usb.c is the same in v7.2 and v7.3, and between v7.0 and v7.2
only TX/RX error paths changed, not rtw_usb_reg_sec or the mode
switch. So if the split follows the kernel, it comes from below the
driver (USB core or xhci): a control transfer to a device that is
leaving the bus now times out instead of failing with -71. Either way
both lines look like a side effect of the re-enumeration, not of the
stalls.

That leaves the reassociation at 22:59:06 as the one event during the
stall. The wpa_supplicant or NetworkManager log around that time may
say why it reconnected (a CTRL-EVENT-DISCONNECTED reason, or a beacon
loss), which the kernel log does not show.

Martin

