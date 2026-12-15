Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312244;
	b=pp2Wza1Rv+b8pljOnV4OzMwTkUHGjYFjuZT4tqhQK8/hoNZRbBqDxuGVcvtLzQdHQlpA
	 x77T1og0/X+//W+/jacZIncGhs6digg6x0KM0owK0PmJgj9bib4ItlXTI5hyme1Y5PIer
	 687AfJMFiMmIZ+w76cED6Qktn+ZAzHdCKoF0xCnGCaZm3xIxaAfG8CEyFnouVBRdOy/LD
	 4N9ghcPdVoCR4lb7wHg78+2Q7bb7lcUvvVaNA9Z3624tTmJXjPMxJdh1lzP/ihL6RSERt
	 jW3v58n+tW4ZBpNWVNL77Qi6an4/XDmnNeBtVO5ywGmclTsj4wzTpBBYPnu53Z22Zwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P6lh/SP+xByl5DVsmxcriazZXjps5U/BsfXImwhJW3I=;
	b=f2pqw3+bAZ+IqXP2i+x3CY9/Scj5a2d4nGdOpt+/Qrwgo3C6hSQxl1wEuNqHEAWtlNmT
	 fA2rp8G+FrTyI3MdLF30HMau4aCK+p5y9REbdccqWLwJ8/aB6UHdQzBkKjSgddzV2AVCd
	 YfXXAC2PgJYLj+HUe03gd9q8M6TFLbRfBeQzRRvbwLjHrtw8g6vsT+x1RPd7g0eRRvL1X
	 7dKwlKRpicz9MCJzVopCa0+gSMqvPxT2RrQL3hw4sq3/gQTVf6Z80D3Gs7OMYMQRVgBmo
	 BFbnnZgIHVbpATLyXSCW+bs5RPDV5OjoXw525yu2yjHdX8rrlKu6aAx94PQVe2X8LNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFx5Iuvq;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4E5606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFx5Iuvq
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so3002345e9.2
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797312243; x=1797917043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6lh/SP+xByl5DVsmxcriazZXjps5U/BsfXImwhJW3I=;
        b=eFx5Iuvqno8fczBGq4VVv6lLA+nw6bzgHCPoSqZCbgFBVrlYnbqlLXGgbcMimfJPCG
         h/Gt9oWaQT6kNgtqm7koqcilex2acfmmjSqyI/al8afFMPJc8sSG6ab4urZzCdP66x/F
         +tz5LPG7+EnkmCTm0ganHz+3szvb2CPk7R7bGZvzCjsoB6cbYgZcIoyBWnCDEGkTesOM
         h7Ves2UZCauEK80iCzqIzin8+yC/wV8psKJgU/Qks3dWCejNiv4EOaUb9/rF0Y/Q7jHn
         Z5KUPt41DjROPvir1BNzQT5BI2OBy8iGcPfNox0xfRx9HQgdS+UIt6uOOlwooZFPNXaK
         rG0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312243; x=1797917043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P6lh/SP+xByl5DVsmxcriazZXjps5U/BsfXImwhJW3I=;
        b=wwlfu4wLBswzjcsGKuBMF8uCBbldXgSBtXR13fzPBZj5QRfh8bBU7c4idxmSFhOcUb
         nvx/MXn3jr++dd+UZJWY/MRgGpeuQ57wyLNlAQ5gdbzu2yAtsQ6brRjQFvZYqMf5vAx8
         qz11YCnHXykPJasPPpVePDpfO3pnL9po5TaEuKS/WTaHmrTwA80Vco9DxH3Kf0hdYscz
         SRzpE1f25naQCjxVU7Dlz6QB8UUXyX1E9uhgJJK9PiG8wGLR5jZCGirMQimFGymvepZ/
         irDvpWow9y2pdfT6XgWILGsTg5iYdMBzMjlXauAr00fvqQr2JIeOUENWuVzMCVxn8Dmz
         sRPQ==
X-Forwarded-Encrypted: i=1; AL+hErFhAT8+AzRxaqfU1dh6qC7nrsrbt8lxk5PKq7uKKzxYKMLt0yIl8nMjX2dY5Mtf1Ui78mOVZsuukV0CB4gJOw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+qLKWsqEdcCURXWj2lvmF2rUxciGm5tLeyp8L0qXbtgodzsqrq
	hTIC7AGU9RyDKZnzPbqCNpdbysOuwbBCRWRumyFgGRjcxDOmXOh+8wZK
X-Gm-Gg: AZFdTZfXnFlX1kMnVX8kntdB7DDnNhJqoa01V3VADmlOE7r9OYhjBj/sD0NW142anxz
	WFFyzknQ8uAJMAcFLKGL7XR1zHKJbKKIult4S99sngFlzpbAlLjr/r/sijIAwY4I6phpfe5A+G3
	LJL40TPd6PbaXAWHB4nkXN6zRtwGhl8aSytDCLdG5TivCXPcCtnmj5GgXZ9WB1XpgNK0JuSbosg
	jprzi6HD+srbetdNfjNAkZZAqvXrFIMC8NgRlCoH7a/rpc8mYG7KkcXYJLKKX7bkUmdQIwIGnju
	pLJiL9jBHRMzCqs0bkV8X+gYhtnPlYpxXSqi9V0wkdiuRzr5JCvK6MjNPO+veCd6V54+McHjIoW
	2XWH77ATGlokHRkRiPbHqCfM78GD3X7w6Dus8jFBSrC0Utw6uE2kHuvuojkXAztFVlncwDQTnuy
	VbEEi3S9LajD1MGEW0Ed7FJa+BJ7zIjiTFzoZqVXJZjD/ORmHOuZPsBN+xUAjeuzn1R6/QytQ2Q
	lGazSCF+91bnoq1Ib2/nHi7lLikSHi63011J6a9ChhP4jUmAUQH69qlLupWRM56Sd3iLVo72XRP
	/nwITKt5j+ZzefgoYW8rd90nboSPlqQLzxA=
X-Received: by 2002:a05:600c:3ba7:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bc3687864cmr140414295e9.10.1797312242651;
        Mon, 14 Dec 2026 21:24:02 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm23999815e9.11.2026.12.14.21.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:24:02 -0800 (PST)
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
Subject: Re: [PATCH rtw-next v5 6/9] wifi: rtl8xxxu: warn about an invalid 8188e TX report only in station mode
Date: Tue, 15 Dec 2026 06:23:55 +0100
Message-ID: <20261215052358.2587095-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <3ee0e78ba92e488a9a523f9bde7d2ab7@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com> <20261210161214.3325378-7-mehmet.fide@gmail.com> <3ee0e78ba92e488a9a523f9bde7d2ab7@realtek.com>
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

> Will it happen frequently? Will it cause device unusable if it happens?

In station mode I did not see it: 53 TX reports in 2 minutes, idle and
with 5 pings per second, all with a valid item 0. In AP mode it came
about once a second. An invalid item only means that this report does
not update the rate, so the device keeps working.

> I'm thinking is dev_dbg() more suitable?

Yes. Then the station mode check is not needed, and v6 will only
change it to dev_dbg().

Mehmet
