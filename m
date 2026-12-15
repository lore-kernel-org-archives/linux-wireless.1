Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312246;
	b=5TXerUDdshhQ2iOvcHV0t2/FdfO9e4IgkIB5TzzXYNxg0IvoOrUmWh41ak1ccPU+1b2a
	 9JopdvvlFHszkUsEvM7264NIMPuClUCtuTwVoEeLxtVTd2UIeyb7zLN7yegGEZR8dG0Gz
	 ZrgCGMu3L0oBGrb1PRIX5hIBppG3xiJ2Fra7T8ZHg1qgq0t3M8+iV0zD0K9K7AIaPwN35
	 UR90MQWpBPGP3NaK0l2NTVn0uh+8xpm8gFk38hXll6xsKbkRd0drEUUiMZhXqtuuBdceU
	 LvEtzcn9Rr5Pk4Mu978bIGmKx2A+G8WreIr8MHJcjUYpqPh5o0+wr7n3KNzMgv+NvqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rKHP8kZ0q6InB/rIn/k3AAGTGtLT25+3VPV4lhljZdo=;
	b=Ro3gPcJ8P3MGkDkMJgdvXFaeKvPdfG9RZRAJLVvOXAVvqjvHPjPrhumEmAkC9kik/N39
	 zhcWL3kkOp4y5g/fTHb84g1OEfPwafQgrRu9DJYrgEmZo+POl8lcI5PDsrVRjuJa+MjGV
	 WuOq637xCoa2dzZhtbpK/0nO3M70uJRHQXggmROXnXYRvFrbqWz0Z6MMgdiG7Bvm+GVo9
	 ZTh9qsNfJkuYHnKLFiZgUBmVLtcMozNUuSNh4Qv4PnavRj1UNDbg8GWiTp4KXS4vgfZlz
	 l7wNyU6QbpeexcLkC7gOlaTDCyFOoGE8nkgLdmZ//nhdgFFBMcST6LcfMEY/kFjscIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpCD+hnq;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CDC606A329
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CDC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpCD+hnq
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so3180025e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797312244; x=1797917044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKHP8kZ0q6InB/rIn/k3AAGTGtLT25+3VPV4lhljZdo=;
        b=rpCD+hnqka4HdJrzg30RrcAX2icjpyz8mea85GMMBtf7kjxqfZtNYQFCi4n/bl+qWm
         V68YkBQhJjjojO4+yI1qaJfGkiRJRW4Um1lhMW04AtbXFopQ04Mgw1lh/e0ik49al3Wh
         POrHAvsJEAe9D2GpmyBS6F4mddJ7FKrT7llUkZ58hx9aA/C7RbN1IBZpKxVPjYw6/eAe
         kNChLt8DpyH9LrjxLNLLllXCzrpqTV135qDFu75eocKZpE3SmoxdFyWi0FPWRmuPzWtX
         zskKMln6xhgrQK9G/my8gyTxJoBUeKjOD7nQKZGnNvvGUDGknZiw75KpGiS5cETt+pwg
         c8oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312244; x=1797917044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKHP8kZ0q6InB/rIn/k3AAGTGtLT25+3VPV4lhljZdo=;
        b=JAFQ8SCNPwJqO+XltTwNUU0UAgHCqVqsA3lb5gbg83m2GpytRa1nAnRNxrtUpLDiRO
         KJbOfgkg5ResHEmR0j2OysAdMj7P4GACIkB3GJfK6zpoUZKPnV2O8Ai0JB6RoBTYPuG1
         a41zQKQd/xdc3J/OdFBGYpmtleT0c9Y/qiX1orq3BNuvTV/ONa8hMz6vML/DAOsC5pW/
         mGlh4ObnZt5iOXBl1vEVuUoUUq0tsKqplbzimF85PRuTwX1nqLkLCygD2jjjRFpcPL9g
         lOkwwYYRLzHMACC6Ow2nYk7o+gRk+RWBCvXPYSlqiPp3y5xV8+2+t3ZlgaxtkJEMz1W6
         C2RA==
X-Forwarded-Encrypted: i=1; AL+hErH2OpRvtn3aJBn+qXB+ZG9P+4i3Reem0n6aAlubOaLAkSZb9Z3Yd1BLUslb4krUEEWyI4B5nfNn13hs+MtZug==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Z3VTp81ftvkLQCERHoqDMizV06qpRu/GX8MZSoQEwIuMHkUOG
	/mHtSijoMctdieHb7l7LtK9Mf4q3OXdJ4Ax+BnyyhFaKnzaFb2pk4Rx0
X-Gm-Gg: AZFdTZdY38nsEllDGfMd8hBFb2sDuCHF6GNkfuGubhRcB9mp3wb5PuDWy746QTaVoyA
	9Lsf3XfeA4qEsrNHt8g0FEp3+bGrpgvfGBgYMqtVGGHZjzNpdqCSucC/mnEy2ysgT3iEA7RkQv0
	UeII5EA1kozhrJ5KjF7pQfAMf5fWYsJOBRM3a4M7frSmjcN1FX1UAxqXEfQ6HaxUVBHyKrKaLuJ
	ZJ7BIqnypsEepcgf+6LrEDNvfaiDvMhwuGs06u0FVtYQIHMXifZ2CJ1ZoUPoIazev67lOQgsovx
	DxtlUlhP0DxCNlD/gsk1McRJMK4D6xaHUQbUdT9hZXiTKs09pW5qutVG9/8H4E8KYiHTeLwMxUS
	4QR15VlWtqjsZIGqf3sEcbUwa9GQMW5LGQ220fa6a0bocnznNCz62coeF/BXXGCj8c9p0eJY8jF
	WTWeTCNbt8RsU+mflquw4cSId4Veo4QqBZszT3xANewR1UNS/2sPc/hQZ3EY31/0XyJlLNRNIUX
	N2XR2KrYn0GhTGkBek54bO4aXirfDSZMdVUFl0zxxS/+HhclTVMWBY4KMxtkeI2n+TIeGBQlou2
	ViRDs3n0qirtXj7BXVeKdvDMhtm5oyY8rCE=
X-Received: by 2002:a05:600c:870b:b0:4bc:2f60:29e9 with SMTP id 5b1f17b1804b1-4bd8c1a46f1mr12998275e9.18.1797312244354;
        Mon, 14 Dec 2026 21:24:04 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm23999815e9.11.2026.12.14.21.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:24:03 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v5 8/9] wifi: rtl8xxxu: use the vendor TBTT hold time on the 8188e
Date: Tue, 15 Dec 2026 06:23:57 +0100
Message-ID: <20261215052358.2587095-6-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <b522301766f541d89c375f66b023dab9@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com> <20261210161214.3325378-9-mehmet.fide@gmail.com> <b522301766f541d89c375f66b023dab9@realtek.com>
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

Hi Ping-Ke,

> I think this existing chunk is also for TBTT hold time, so
>
> if (RTL8188E) {
> 	// new you are adding
> } else {
> 	// existing chunk
> }

Will do in v6.

Mehmet
