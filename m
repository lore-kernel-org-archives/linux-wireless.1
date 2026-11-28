Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795900665;
	b=zS2FxxD8ACqpaYx7zOgZARPSLsbaA0ccVXOsYnz/P4KY6KT4/bllpB6X2llmDegePOja
	 jz8WLkIhU9x12dGQsNfd9JYKUFPdZKIuQJYWIuHr9iO1xu0n/fzRaFsgBAGYK0WF8W7FF
	 rwAe2MvVN4nkJ6YP2na0/Kx2Kk+buShAggpoJA+nfnVJfidDlF5s9lkI71V8PvJrKYymT
	 4LySDHnPoOlKJttcaPHJH3+IqRVKwt9Aup9O8ixmuMv+0ga8gKlWTyxy0HZl3JdDa81iA
	 CmHM59uzvNlTlZBS6NJfIMeywYF2A4CDYCnCXyqyEtVY8+OEeSwV3LwwXSWnzkkxaHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795900665;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=hllTBQuf67E2Jxi983HTcEZ9APfdtVNwLgqKQWWR9IM=;
	b=PrgvJCaHRuBlifPCLPsYlDMWzGKvzH/h3lwZdhOQuHmaewqdbxlGhr5qpPEt2Gwibg5V
	 oIGvqyg+CvgPrGBQAfoN7v6zGuN12sTIADv25FwOWPVj02Wc3WOOxfBL02rM19Lzo6f9c
	 1b5fPIPjMv775LX4jnWJStkWfdTtG2GQdu3SzS0xldOGQYusvMGnrTflCXJqeSTa/KMTZ
	 UHb4KjkjdhSOaKhjllgCvvLIvarPGadR0/idhJfTBsj8OM/0D1nHFJ8Z+QyGJstOinySn
	 Y3KxMsZLs4kEPNkDS3MX+apMPjFjmendfsWG07ReSEB54b6+5E2l0bCs/HpsLum4qcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=NPXqXUUq;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E216F606A31C
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 21:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E216F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=NPXqXUUq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=hllTBQuf67E2Jxi983HTcEZ9APfdtVNwLgqKQWWR9IM=; b=NPXqXU
	UqyYZxlkSw++YsDWlHNNd/NHP3tJXoUS0z5QvFuJIuSR5Tt+qOuFeJtq+h3ZA+n4BhXnBLUxdJI2/
	iV98u6j26uHABI7M2rs6didAPVy+xluO3aWoiX29J6UwSzjE/BBa8CYwmmwKDafB9nabcAO+oAx8x
	nL0O2l0eQdGXJTj5RfOSAW9qjzsNW2jsfSbgH+yPExKYff8UarxqMBl1Rqk4WV5uIsvu9RCyRPbK0
	9rOJyVeIG7DQbvzHJz8gfr0mkyYKG4bKljDixUF44LnwZZ1BEqxAZPt1IVwhI8OYbHKH2bQ1ZAf62
	R8wtReb+uZQCxoy+RrR5h/SDt0vQ==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xXPnZ-000HSb-2R;
	Sat, 28 Nov 2026 22:17:33 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xXPnZ-000A5m-0z;
	Sat, 28 Nov 2026 22:17:33 +0100
Date: Sat, 28 Nov 2026 22:17:33 +0100
Message-ID: <20261128221733.Horde.bchNgALIycFe6w11dQo08_6@mail.your-server.de>
From: martin@rfdeck.de
To: Devin Wittmayer <lucid_duck@justthetip.ca>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>,
 Sean Wang <sean.wang@mediatek.com>, Aaron Beckendorf <albecken@mtu.edu>,
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH mt76-next 0/4] wifi: mt76: connac: honour more of
 radiotap for injected frames
References: <20261104142737.186484-1-albecken@mtu.edu>
 <20261128194156.112602-1-lucid_duck@justthetip.ca>
In-Reply-To: <20261128194156.112602-1-lucid_duck@justthetip.ca>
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
X-Virus-Scanned: Clear (ClamAV 1.4.6/28194/Wed Nov 25 07:26:59 2026)

Devin Wittmayer <lucid_duck@justthetip.ca> wrote:

Hi Devin,

thanks for picking this up so quickly. I tested the four patches on
top of Aaron's v2 on an MT7921AU (USB) with Ubuntu's 7.0 kernel
(7.0.0-43). Both applied without fuzz; only mt76-connac-lib was
rebuilt. Receivers were an RTL8812AU, RTL8814AU and RTL8822BU (rtw88)
and an AX200 for the GI, LDPC and STBC flags. 50 frames per run, to an
absent unicast address or to broadcast.

- Unicast data on 5 GHz (channel 36, 80 MHz): VHT MCS 7 and 9 at
   80 MHz, HT MCS 7 and legacy 6 and 24 all arrive at the requested
   rate, with about 15 copies each since nobody acks. With Aaron's v2
   alone none of them reached the air. A kprobe on
   mt76_connac2_mac_tx_rate_val now fires once per frame; before it did
   not fire for these frames.
- Unicast data on 2.4 GHz (channel 6): HT MCS 7 and legacy 6 and 54
   at the requested rate instead of 1 Mbit/s.
- Legacy broadcast: 24 and 54 on 5 GHz, 2, 11 and 54 on 2.4 GHz, as
   requested.
- HT MCS 7 broadcast with short GI, LDPC, STBC and all three
   together: the AX200 reports each as requested, and unicast STBC too.
   Short GI with VHT I could not check: the rtw88 receivers always
   report a long GI, and the AX200 did not decode the VHT frames.
- No-ack unicast: exactly one copy per frame, retry bit clear, against
   about 15 copies without it. I saw no RTS to the injected or an empty
   address from the MT7921AU, with or without no-ack, so here patch 4
   shows only in the missing retries.
- With the stock module unicast data is still not sent and broadcast
   goes out at 6 Mbit/s.

Tested-by: Martin <martin@rfdeck.de>

Martin

