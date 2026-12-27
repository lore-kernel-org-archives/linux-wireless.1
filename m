Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394446;
	b=qugV1sd7I/TabKSvKNPbv1oLILYd99mwTL+SJUsgZWLoBMVQMT6zZibB/xmETWoI/W4G
	 CAoXzRCIha7bthc+jbv0IxGW7fJIrNH6hWUTEOn5FUQQToR2FTpRLjEs3AZPuW2E/+wcX
	 8svUSJtN984jBlKUCW7VybKOtSyNME9PIoJkBqDTqUkPl/eKbbO+KzUh5g76QZDZGG1H8
	 o0RXmrA/EoarNVBJH6aLHYodVnJOr7OXGrt7RyoKEE/u0Ao1IXakOTRw0pZGxPmho1NSb
	 dz+JoewsSc0FqDHf75QWq1U/qxwKpF9XMP5TN+Yk0i6oUWL5yWUaHPJ+9eChrIYBtSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YbSYLdmiBAIU8xu5TzT13KHM85xFgFBJlvlH1M7aTqY=;
	b=wMsxAODgbv1vA86e01RPoD/lZTAzLCFg3Qx8nZM5dGKmQkuatQOTFIseC1vnpflIlRJk
	 J9O8YJ90yA66smgdQL6P46yibmXLm50JUZxCFI9TYdLlG8s7l+LmRQk81CTkH65jzaZtV
	 sYQz1LyJXafoLFgicqxMbczCY/JcAfzKN1m6hMbekZkvxukBOilLocSIM93wvEMiT0EX6
	 IlpW8WWHTVL6fBZkoEDSa/pV39c6oupY2cWfDTTi3u4nOcskGIYDSgh4iUPl465GFliPL
	 SYUxBcCWL4l2MROQNbY0JSfKtFFJA2F+WQVsj8BSw0yoEH4RDXjsTrWUKILNGBFBYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGy4+qEz;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A912606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A912606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGy4+qEz
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f16b711e33so110787f8f.2
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 10:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394445; x=1798999245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbSYLdmiBAIU8xu5TzT13KHM85xFgFBJlvlH1M7aTqY=;
        b=XGy4+qEzg+fsG9/RvLgaeCOhWFpKkCt8wAEgi3pyQe735nGOdBbLa/iwz5z6eQ9k9y
         8RoiEKR9AMGsNG2SuDdwjX1PEXyN/7ieb45JXYrr7utw5Gbb0fu3g/NMh9nARNNX9BCI
         YwGs/wlqDJvXr1ZY0wzdXljUlPbqBl5KVUiGLl7Y9yPN24JB3CPIpDxE5ka876q751qU
         G29dCVrp1zi/wxAujLjD1x0Js0zI1p3kH4UFEVg6WCvrhMxEgRt5XzlOE1rvLtkxOutn
         BBI1dlR2z87Vfgge8u6eymy1WQbFuFhmnDRnO7B+bGqFmCZKNvzJG3GYzFBqjM429MP5
         5FmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394445; x=1798999245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbSYLdmiBAIU8xu5TzT13KHM85xFgFBJlvlH1M7aTqY=;
        b=DND+30aPUeMCXR9eyjDPD8JIxm9gvYKm1qEMhOgTvUR+9tTtPvKAJ6kBWh7SRNVfQP
         RD5SnDeUi6WsStQxV1BpIDBKhYt5ZNQkv7b20KLAE2WsLDuReb92eDoKzLi0AY/yLBB2
         x/Zfbwpa90+lRlB5O/eFUsyQOan/nkqfAKl3ighXyDRcoRq9wgM2D/NI43BTocErSNNm
         iq7WwWOgrcXRNrTiTQNCMtcLTqr4nPjMTpE7ZpRVNz2Kvi0UBQOLRMp0iR8LikUHPAKC
         jTS4BqMxPPOqAukOzI+tUI/F0BalrLWjO+MFiB4VFY7v5LjsP+u+6wFsF5zFBzVab4NO
         S4rg==
X-Forwarded-Encrypted: i=1; AL+hErErQTFAfI9jBM+h22qmbObIQLuj7+JncOgTbIBpZKl5v/MuaagzaP4V9GD43znFfTiHnoKj8EAZBnWZNVWozg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHr8MWA4Xs5PPxPrzp4tAzroBaw16WAkeX/t55jSUG0dEzvoowK
	7iaPZjHYOm1bFh3SCmeR7r91BASfGvZFjse4b0+hkX6VM575RFGVmOWs
X-Gm-Gg: AZFdTZfzrYL2xw8Ak4LcLFAxUChBAU9JcJq2sJBw5+FdFUOWKTxXV+RyYiPGrrWqcwc
	GQYUpY+KcRAJgX1a9Bofb0fBj/+t8FlklPb6f1I65cVz7FQBgOSsGbq6Sz959i8Qs/tbbaj1w0E
	m7ijiJskTrG0YtuJGoz6lQrRTt43s73FS00KLf6360EgO/J74vJPxeI6/gMC1xJOZ6W2gCXFJY/
	D+nE5omJt8wS2xKkNr4UrvlA2iN2Gm7H4LnuSgVlOHT+qodDfeiMSfKguR91pIiGAbbj3zP/6Cr
	rnkszmDrSgG2iqdsE0SxjzgmMFzBr1SgCR4Cuu92+mwFqDoGOCXzmEP7/dXauBKP4LEZ2z6Jbnw
	WUQFEbUbnac7WVwD4q1HDjbkoL0g4tF7mF7bhkR5zD4nIS0+kULUOQZB2R48OKIwS9zTtIsper2
	cCFox0i5JaQCSMbCS3Q5Q6K3cm/miwRv89iKVArxlIurZDDnXvDipqAVApHDJ6sQFKgVg0woj3M
	jGEzchc2KBn+eicVhzA5c6QuMEbnSAxdV7Y85A+lijIBmo2Y+INFftpmoYb3DJcnamitocgEskV
	NFuV0FwrAoozPWdwg2E8otLocLzZQ2JZhHnSIUlnj2mj/Q+YFEnMP/iZ
X-Received: by 2002:a05:6000:220e:b0:4ef:e152:8151 with SMTP id ffacd0b85a97d-4effbcc95f2mr30630480f8f.41.1798394444659;
        Sun, 27 Dec 2026 10:00:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm39797871f8f.34.2026.12.27.10.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:00:43 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Alan Almeida <alan241093@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Jes Sorensen <Jes.Sorensen@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next v6 0/9] wifi: rtl8xxxu: implement AP mode for 8188EU
Date: Sun, 27 Dec 2026 19:00:41 +0100
Message-ID: <20261227180041.1786539-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <CACfKefCTDJGTqHn_r0Qp32jYkcvjoch-nNrvV0T2NQ5pV-y2mg@mail.gmail.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com> <CACfKefCTDJGTqHn_r0Qp32jYkcvjoch-nNrvV0T2NQ5pV-y2mg@mail.gmail.com>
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

> Tested-by: Alan Almeida <alan241093@gmail.com>

Thank you for the test.

> Is anyone working on that? If not, I would like to look into it and
> can test on this adapter.

Not here, and I know of nobody else. Please go ahead.

Mehmet
