Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137926;
	b=XLWQc2/JPAdm3zKO6vjQljtSxeHcItbaoG9K6GxqpKYI2CMczCtta5h2PYy8OILcqnsi
	 0qa6blO9Q2eVs2XYFntBDn3P2/N2wn4nLMKzQ/PwFeKLxJY3cyne9xQ532w21EjqJFG8G
	 o+wDrMvPas87/SEOR8fscMtWfqGn2uA7peNYpIscMrkjZooYip8wa/C8FIVaDQWwprUYI
	 eAsJvdfKxgd76vNjiB+4sh/rqAm5Wql5mkSVOp5qFT1uuIr/VR9qhjurNGvlqwha5bYiT
	 S0Pcb6B6Ra59jUOwBpCqxz9ANYSTdAyuKQHNxpqnqhJlhvT/idqBn4hidXxrQQZNbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137926;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5lRJIXJGEGQVwmJzMWdlAuz5SUFboJ/e5Ftuy1HPPeU=;
	b=uwTxNmUNrRJ4VVFz7GBz1bBuqdUTEL5Bl4Vb43GcVOyVTH4DY6HzDXGzzCr68XYb3SD6
	 4O4RWmdJ1DdJ0V/GUs6nppD7D4BTaqlsZGy3W/xZZWxtTtN1uPBHpARHX4uqXzTWsB7J5
	 D1AKBLhhy1bK/jBZGccToMNHIwankx1yifm683ZULVO1/Fu0pesmf7igbZIH1zpc9wG6r
	 rsePYB8nDh0bRIYS/7NQzqIJOB596qAQvf+McBl2kEE7D1tx6/EXI80XGGbhVmnt6VH99
	 UZ9Rd1ToZ1qg3rn/VK406amziPBZH4MMxrk/H7qQVRc0/7RjEUUeVWKilIF/IrahVUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ZD5WV2R2;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF8A606A325
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 15:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF8A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ZD5WV2R2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796137923; x=1796397123;
	bh=5lRJIXJGEGQVwmJzMWdlAuz5SUFboJ/e5Ftuy1HPPeU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZD5WV2R2I3x7WamIWFktPJmzoPRskUyx2B1qOk/WRooKQ9T8cOabIk8dZ7ByHp1uU
	 Wck6v5m6tE2hb6ITugl/ZW9j8c0NqQgiZ6kFEvQS380OmEPxWOSePOMOywIT+1i/vL
	 v3Ue0JjI7vPBqwv8cPZhfzIvnN18RzUUcxNpgxIDdki3y3vTeEfxeHm9AsxoMFnobs
	 Kx1a2uxtRkwLVNkF56eHn572KYQEv3E/ZkSjrVp7B1nDDfCC3I9XmFHzdJbaONfKGO
	 +3B7OKO6RW1waHWqBoyilxdstmnryVoH+Dxf1e/tAb3I+qrwaKb2icqwjyvY0hE80A
	 dSYqKOlZyXPtg==
Date: Tue, 01 Dec 2026 15:11:59 +0000
To: Luka Gejak <luka.gejak@linux.dev>
From: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>, Martin <martin@rfdeck.de>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count and NO_ACK of injected frames
Message-ID: <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me>
In-Reply-To: <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me> <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
Feedback-ID: 201311995:user:proton
X-Pm-Message-ID: 5ca151f12cecdb7a712c698353fb427c337b1abb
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

Hi Luka,

> As far as I can see, this reports a NO_ACK frame as sent on retry over,
> and NO_ACK also sets the retry limit to zero. Do we know whether that
> status guarantees that the data frame went out? The receiver result
> could also mean the frames went out and it couldn't decode them.

In Martin's other tests it did: injected unicast frames to an absent
address with a retry limit of 0 come back as retry over, and they
reached the receiver, at 6 Mbit/s with v2 (one copy each) and at VHT
MCS8 40 MHz with v3. The 80 MHz MCS8 case is the only one where the
receiver saw nothing, so I think it's that rate rather than the status.

Ping-Ke, can retry over be reported for a frame that was never
transmitted?

Thanks,
Ahmet



Sent with Proton Mail secure email.
