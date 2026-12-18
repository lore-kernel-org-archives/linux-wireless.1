Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588507;
	b=yCRhhw2UxnxVz3A2LYQrZ+D2b6wqsbSpk6LSQZjHuqiRHYx8sbDS8qfLjGueX3tCS/oy
	 e8kj/YzeYaTfmOp7qcmVZPN1Novuu61i8cPYNymltiPcHSLTGpRtcXHyxATCWMhDRZlMu
	 9Q2PD0I/JlewBUBsqngnEfUcceNuJHOI0ykC/4foTvAJWZqwU96L2KRsXYNaofRYk/KS9
	 bYGfCeK3vwH4p/Or39hNYFMiHYimc/Ct7P6E7m9HWl3t5gfYTPgjg1+CEl4CtxEtmkQQu
	 1u2QgXbRaIq1xzPKQm7DwlPqlJn99a7h37yDaLocG3B2uQ4tV7nGKGTwxKM6/AlsDLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B+PJaeHDh8rxrtZN32P9q9eSsBxy+vF/bhsn/mH7tGE=;
	b=w+g8x6j7516kqxvWVak0/HYL+4bK8fw4jQaGBz1OxLliDeeubKzntvrjyhIYuodV5D4S
	 6+RFUxbk8sBkQtdZpElYO7CVjIf10SBuTCg0NJ0aX8GQB5lvwrQBCCbfZxaSFKQ/8LijI
	 eX/BcfF5C+mX6fqh11CHXGOqFWi2SaL8z5diu/ZKzJpk6uFAkrkyMsLS7yUc+gekzrYpR
	 W1QLsxAqKEAcPuv/9UT8k3bQnJjVYuhXO3qATIOtCXfnEcM3+nqzrDD/PZWk+klyaatRv
	 Q0LkucwUq6eqHxZIZdp280oUVWgipTx13deLXU5K/zxSqq/Kw/9WHdyBC+h0U5oKOSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cU/HYscC";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDA5606A33A
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDA5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cU/HYscC
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-943e8d35f74so185778985a.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 02:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588506; x=1798193306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+PJaeHDh8rxrtZN32P9q9eSsBxy+vF/bhsn/mH7tGE=;
        b=cU/HYscC/DSe7BV1jguoMiZS1oK4O2s/SaeMJJCp8cL4BeRAzMfmo1ALXiW6/X3sAM
         0YjvbyeKYaepOiRj0oTZxIxEZ1utTDyJgVa8D3DyAZnRYFIyiKfDYO74RX1bl2KyVr+c
         9TM+TiKLJBqNYdUfVH3NQfEBgTvBz2td9heVw6IzNa5Db8Q7UnBOs2Em6egJevzp53KV
         PqziGjKnXEOURdm17bVsknCMpxsrxRWgYMQHTF3xfajUbgSGHBs2Y1IgSupN3lGX48ze
         L4DpIpyeKhRAToOxrMDvucJAT+3DJMUJhKDNXdYxHfAo1MB+WX86t1XTLqECYVvX5/Nw
         7Ygw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588506; x=1798193306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B+PJaeHDh8rxrtZN32P9q9eSsBxy+vF/bhsn/mH7tGE=;
        b=DpNT9rcVeU8McsfM4k9JCbhR6XGcxTGuMtF8tTftWS2L0IagyKNgbXWMquBNOgPv/G
         jatl9DG6WgfKLwYR0ilXbOCtOZTCRFT9TOXinhs3TYtzKdc0OEzKWnNxL7blPJur+Qn0
         2IAZift3s6xvmuksSD8dUzG/EyIMECaaIxkQHS7sr04LY6ynrLE/I/ADbSII29PcxOtI
         Mg6rXwtZAC+PGPx9l3Oeg/0tReACtvbU5/bOg4NLH57nmCvkFGmAk6bl1IZFfN2MG0U4
         ag70PR3DME1GQkzxKgwD1vNhkKtAoHQwTXhAmLaIUaJZsck0kb2gH4Q7nWDeIyZpRxmg
         bjmA==
X-Forwarded-Encrypted: i=1; AL+hErGZuNTbBpQ6QTxJSmlTgMVNdO0Qh6UswZo/PnXcNQGZLB8YLWDO3MypepxaHNcfq+I1Q2MxmibaqrwdaCZgIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJyBi30Up/gwN/ODTMatGHuvP39G4vXIcOo1hse4g8rZ+3ymV4
	lhkAy53mD5m4eqtCsX0TnGHDeFVgFL/wQ60ZdQw1L0W8njSJwD6/0Uu3
X-Gm-Gg: AZFdTZfSdlrXSxo+IYsKtLFGjEO7yVBsL4OEUtQnsSTXK33Nk6mfyUbCTI3Nq1+/D+D
	uBzbncj8JYAfg1AgRLLAZsYY7cdws8Rhl+uMiS3BJf2PE0DRqUyOne8tbTo1eHBM0aTZN8nrjsQ
	4onhuuwW9VvF4o7kt+l3mjiJTjUXQOQdu7r0BLfM99m50AEilu8a2mI38DjNXlqnfuOY52P399L
	LPPE19K67FrcL4YfRr8QLbfcn/2UlZdB5tg5cc55UzqdYU3hCr1yKse9R15SQr/UtHDdLvPVwh7
	SwOncP4pzXydMDwz2ZBoP88eo7Zwj9HXnYVhxpUe9fAlQBdaG265s2fRPmHf7v0EWtnPCSR0ttZ
	C8uZobjwLKKLvpn+gHgRWd7+0hPIm9omkl5HcO5R35z+JNjW92pbOqjeXfNaVeE97ltJygJQy50
	MNWUIyEWTvlwf27hHBup/IqYekltu+Fxq+valu5gX9gJWAk5yT0FhkOJO/2Uln9upkzkn/sfaz/
	s1hlSX35CCwvORU1h1ea9OSVyhlRvcTkUH8D3W/Fx0yerfpDPCuJ93xv1dUox1L/fZUDfBFc0Xs
	v4ELtV1lTlXs2aCu6Sw+ZDikOq4D1FuaWGpOp02WcEA1Q+NNUQi4oDck0w==
X-Received: by 2002:a05:620a:1720:b0:94f:5f96:ee9e with SMTP id af79cd13be357-9504b60b30dmr340694085a.7.1797588505050;
        Fri, 18 Dec 2026 02:08:25 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554883sm618343485a.18.2026.12.18.02.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:08:24 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v6 9/9] wifi: rtl8xxxu: Enable AP mode for RTL8188EU
Date: Fri, 18 Dec 2026 11:08:21 +0100
Message-ID: <20261218100821.3705698-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <9c1aed32-9c2b-412e-aa0c-10bc4b1d2e8e@gmail.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com> <20261215125548.2635981-10-mehmet.fide@gmail.com> <dc5695fc-5222-4324-983a-355bcce85f26@gmail.com> <20261217220229.3634540-1-mehmet.fide@gmail.com> <9c1aed32-9c2b-412e-aa0c-10bc4b1d2e8e@gmail.com>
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

Hi Bitterblue,

> > - core.c reserves mac ids 0 and 1 and sets max_ap_assoc_sta to
> >   max_macid_num - 1.
>
> Hmm, that sounds like a bug. What if you set max_ap_assoc_sta to
> the correct number?

Yes, v7 will have a patch that sets it to max_macid_num - 2.

Should max_macid_num stay 32 then, or shall I set it to 64 as I wrote
in November? I can test with ten stations at most.

Mehmet
