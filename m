Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312245;
	b=NtjzguVnEV/gEoRgi7c0KksKbWnJMQpqOARfjQItP4pQmKmLWA69zP1HRD0xE3VKxLAj
	 QUHPa2xnDpWemkK8VFzRK/AA55vuazTJXC6auWiiN2lqqZBMumhIOhTk5d4Y1gZrareDa
	 4fntgPeHVNXjokXveQJ5c1+U55HPLjhLRDBWGaY0yloHXRxkO+C+hQTbYUzTGZZ88w5Ey
	 RQ1QeFBh1tbw8wa0MREE3Yr6OFuEW0R/7Yxp9jg6Fy/Ieeh6k2FAS2E8TTHLjzWapiyyi
	 4czA/kDf808oPBXY8k6b71AoyKpUJC2BETYOM9bP3zCgeeoHbbF3o/vgFdkqhgrFBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MBp3WVmc464V8MEerrDMtSvTPBtNLjn9vdsPO/PY6gc=;
	b=ioMfNLtxWZNW7JZfgduNiq+U8Vcb6R0Q3htI0TIwkRYH8jBtOMzIbTVM1Mw6aqk0DIxS
	 adEEW/O3av8Lu2k4A1odWE7n54cYyZEnjvZNqC/3KNI0FywO/E4iF9hA+h4l7X4aTXH6u
	 QLhovpertzth6Mw2hzd6pA1xRbcAtmlEAsa9T/R9n68TmniAaOeNnAu/KRmxSS4Fqul3k
	 0Ii/RqHTRheDAnIZA8FcZfJHtphqYbTJO5/HDA4a9KiZoEXcgsDSZZb7GldsXoGZrFtP+
	 YHkXCW8I/GqdjXlRvbYIfELfwPTOt5WuCYWXswH9ZmGQray8rDp6pPAFNZlo9/4tyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRjxgRtj;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32992606A321
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32992606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRjxgRtj
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa5103so166265f8f.2
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797312243; x=1797917043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MBp3WVmc464V8MEerrDMtSvTPBtNLjn9vdsPO/PY6gc=;
        b=nRjxgRtjSMLhM5H/ahfthKAfOMGAYL6DX7t/DyB6b+CZEplQN3VXSut/x+o6Wy9+rd
         iAI335IFHg8ay2cOZnhjMoSph2wX3YH55r7JSH1/uAS4wkMex1TXdZJ8HLoqDAJ9JlUP
         5QWJtFF2K+8KcWGjZNTPI4Z2srJkkcf41Bc6MsMqzx2Rc15BjeAPcOWYEbHy7nKKy0EK
         bnTXzRDsi00U6C4gJenpKhA1zBBoJ4F4rKioHhZzyP3vY4jGffzM7bbSlhUwIpJRA9oY
         ZtnEtLwTZ5LvtNigSP10QC1aFfkY2MegjtZCDV71Vpil/O5PZzH1DV+Ahr4SwwHhpzGt
         0F3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312243; x=1797917043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MBp3WVmc464V8MEerrDMtSvTPBtNLjn9vdsPO/PY6gc=;
        b=cYGfk91owU4ReflE0xuTGeZTXRvU86ulSyEX6uJkTpt8tSdSn62H900h+yWiy9nwA3
         CrMWCtRpeke5KVH6cPocfoorQPuqiOJfThNS8PSneQIN3jWDQy6CfCeN7idqAiK3tha1
         +EPun3M2RO9+a5wOBSvC0JhsBMHsimqoTyohCTW4UkSoM81pENCkfFx83xXgU/Wus2Rz
         XkWkSJpBAfZI1Tpch9BOe9q1NrHJM3l8DhIXTRDdoeL90CdVX9xSs9pG2QhMqFT+IzEu
         /qPjmAH2j4FeTHZ2RQB3x75xn7o28Vh9jKBq639Wq0ADoFzY4rurtlBJDf8RhJ2B/HOK
         e+8Q==
X-Forwarded-Encrypted: i=1; AL+hErFsxOSq02Dr+hFVzUcHSZU6dk5zBdIGJEFlljCGAy7Xs+ehRBe38RSHrfrN1YhbepPRCeQxYL+eSvzC6cnbwA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+yYfqq8NOdGMxUcnuXWIHb24hZDkDDpbvlWPTH54WD6aqrBFZ3
	8jp0piZmtrTropbDddCTG8HxKduIYQwlJScLl707I56wJndXuUslnu/K
X-Gm-Gg: AZFdTZdNdaO5H+SKJS0oXPixIlJfkoABxYIcTF1NOh2iTxBCyjR9a7HV0e7TkS+5zJ9
	ox1HO/nqz0qfTpT63U+au8yzlPHY8EUyvQHLyhvHFhVlTkKIrEdEy1P8/tu2nTWJdQecEAOLURM
	/BwD3XtQyQOX0htgnL+FYGgCztAaOhT5sJQXHS4oTBfbc/e/pFhfDVeqNB36zotqBDi9osX6jkW
	j8NTJESefOTBC1ktP4JnGPq9sxS8vgXN4yjHj5stjgBVvwM2hYAg4czHiyVDuUKOIoUxA69v8ll
	Ik+CWC4QknG/lsw2lvBapa8/cQx6+ojR7Y1uD5AMukWjGp32SG9VzpeDZzPy/dwPP1reOjOVJwI
	/JRvQa3YgovnIMYYaXwqvVCDlvuQGDwzOuvjucNQuEmudDOjFETv1mmMCYQYp0CB+lU6VM8CibK
	DFTuWpfsYsP87fyn3+A1MpigLJmX8MnQXKzZh8x5pvbuZtqDZA1tSmJPFzDACca+sTmLF6WYoaV
	218R86uF7O9PIDUDzYuMu7N3zoz2ozRTVgtyD10HcomklTFfLVw2xPrXnLrmDJdYYYFEsM6vkMC
	kSMRMur3guKedahpHkikVf6k3jvDVA5Ukus=
X-Received: by 2002:a05:600c:a205:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bc38f27151mr98885015e9.12.1797312243513;
        Mon, 14 Dec 2026 21:24:03 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm23999815e9.11.2026.12.14.21.24.02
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
Subject: Re: [PATCH rtw-next v5 7/9] wifi: rtl8xxxu: keep the 8188e beacon in the queue
Date: Tue, 15 Dec 2026 06:23:56 +0100
Message-ID: <20261215052358.2587095-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ffbcca56c18647129b364f0b6675f946@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com> <20261210161214.3325378-8-mehmet.fide@gmail.com> <ffbcca56c18647129b364f0b6675f946@realtek.com>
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

> We can define bits 3 and 4 as something like
>
> #define  KEEP_BCNQ_PORT0 BIT(3)
> #define  KEEP_BCNQ_PORT1 BIT(4)

Will do in v6.

Mehmet
