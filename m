Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148620;
	b=1xFiCoH/5tBNhRsoFnRvm+nFN95/aOnkVwTtgnRMfVLrlUzuy/P5m7l6HMoKc+qdHuPS
	 D2CB13dR/q01ikA7AT4E4d2DVw2UORA2GhCM1KFwvoqhyFbGu6Sb90et0Bpwb5+StvQqx
	 GGhdf18jEeK9GKGzWmsY7InJEAlXL8ul7e5Uy5r2+f0RB2GJisZG9sO3oA+Ir5Ben5ArL
	 TnNsegk8voRJA8SVK5vCuzkumLbh2PieVlkLPGhS4N5RH+D6j/8utNKamSofk6cIqEkLy
	 +swN9kO6AB3lbQhSN4w4vLiNJV8Zm/d88oh2dZbiL4FY4WAtawwBESFjNnLTslSlIHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yHqpoFfGb59bVyFdLdP7Tup1/fkYpyl1bqfKQya23xY=;
	b=M+AEZdAOzX1hyyD0eRs2LE64vB5Nsk658zudEoPFRpLiFwvDnX9rO8ckB3XAUq6FevKF
	 P+5LHMyesPvieK1V9TlCl0C8S5LP16eXJBt2/whBD96VdHGOB4OHz0jazTwJhi5Tbugla
	 9w1UVHUKunNfSbHPM1ZLgMNnPV9kLUqxeqFqfwlcm1+POHa9zmFSYkyvh/sU7R4BpEdiU
	 JHb6KR0l0PdOd1mLqhGUToXRGEjeVdj7B7CtPV/GQgZUTWOviWn9Qi79ZZlbZhBVmIHXT
	 bklu2dEvrrf7cmHWZSuIv4C4NImMouU+YDWRMNvLcSqCpxB4i2YrxOJN+BJpW/ekmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aw0jQ7PY;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291A9606A331
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 18:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291A9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aw0jQ7PY
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso10695103f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 10:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796148618; x=1796753418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yHqpoFfGb59bVyFdLdP7Tup1/fkYpyl1bqfKQya23xY=;
        b=aw0jQ7PY89nyEvOi36n9tzmH4Pxlrx2l3gMD0QB6IHKIT7LJo8b6GEGmnfRrY8o8Sb
         gsqeSy817fKMDufp94os5lXkq/iqXoNEVMdMVY0SuLGewiD8ysn3vG+X8WErBlJqJuAr
         nIp3NVWEtIDevXSGHfbKDcd7BTFJClp9FOHm+Q1nUNdRZCuiwL5a9ggAuORHXiDzEENR
         RgNy3XKVgVwQj7qs1xN2UWBvd/Vwe1bDNj0gyIINKvRUADZtlL9Ia3WZ62LOCx8KIN+o
         p3D64M3sT/1hWScciNaYxsH/881J4SoZMRMCK20LW3kDoQ1b2flRcXuLW2vD2ws+VGqi
         UJCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148618; x=1796753418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yHqpoFfGb59bVyFdLdP7Tup1/fkYpyl1bqfKQya23xY=;
        b=0IZjEj7u/t6STPf3L5BvhyB+I/3C+lw/dHtjvOjw2WiDDbP5Cd9YhxUUvexz0vHJnF
         hj/W+RVKvW6Q95m8hnWcSlUqQXuJbwiF+O2z7Umxguuzsd34qiXjtaup3GoWVLpfcF8c
         3usTCpbpHjrpXGAqZt2sEHTk58N1pUWUk6hYwFRfltiyKZxxTfGh0/J4EyQ46bFCcZ8N
         5NzRWNCFH0RnB8AYEyiKDQSxkvQGJtvcWEMwR7NXnX76w8SB5Xer9rT4xOh94h1JQS/g
         FvNyUY7MDZ5mbgCCUVAPuy+Ju4k2NJLK+Q0y/X6c5BWKpfKoro//+DwUwOZOVkL8KKH6
         ceGA==
X-Forwarded-Encrypted: i=1; AL+hErFkfuAyvyvSykgcoHF12OxgNzKEPGlqa5F8pJGJ2lxgBMc5MA1UOv0jgV/D9OO3WmVXb+X7WsjNYkwmMCVvgw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8iXSbnfmszAOGr7t0xHvqPmfOeLdDZ+B54SDWahk3uyojxpfjB
	GVUwSdFRzgq2oIkWtWQYPB8OYuMLthGcg29vknUr6/iN85u6HkLcDtb4
X-Gm-Gg: AZFdTZevp8UZiwE/N53ehzwwtsYTknBosNXzRX6rHFLyVGwnFUWk1/VjfPj5q3yncLA
	/+4NISkJBrVV7sn1qIOjgLmxQObsIdHUKBsWyKyUDuh/sNPpjuZdxIV10XIhip0mzYVS2S1da1V
	IxdfDZMreZNjHVfdJCfJbNyLobNTX5t5iCd0mT2+dWKMqgxSn/6RuvJmZ5oQT07slbl2i3lQIrl
	kTGCYMUecGy87v5Pi3vDFg/BvmQ5nCWRsJExydpmp0f7fcUwiwtrK17P0XrQk8isvsPaFD0ql5/
	duwtv/woB6v+QIMgD/TkMPlJEaKkfNJzoIPilNQX9csAPoj6arwVT8HPuJ2nIPiK+XMy2GlUFn5
	fAGEe9BOc9TZLp/KXdINXvf0sQk+5r4T+87sCMalbZq8TYHEpL9x+2asHVaKfcap7HCa9Hu7n3s
	wgdxZHJkQQBKvGlDiwnm9if8ZGRvN+Q2GkYOTKa1OJwk3uPGeA/G2jg0S7Wrg4ifEKEC8Ss+O3B
	MBIogXma36qDAcMpy1R5yj7/eqOYN1u5ry60VEj08N8eyzg+A/l/ff9JS/DA5MF4uFs6r+7CZu3
	pQQ9ZeYHOC890PgVz9c9dDTZJ7x1JgjWNRwj
X-Received: by 2002:a05:600c:37c9:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bb888251b4mr656266715e9.32.1796148618327;
        Tue, 01 Dec 2026 10:10:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm947552765e9.1.2026.12.01.10.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:10:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v16 2/3] wifi: rtw88: support channel switch in AP mode
Date: Tue,  1 Dec 2026 19:10:16 +0100
Message-ID: <20261201181016.2425910-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179614397914.541347.2058941307456321622@linux.dev>
References: 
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

Hi Luka,

> As far as I can see, a count of 0 or 1 still skips IQK.

v17 will run the switch calibration on a channel change while an AP is
up, not only during a countdown.

> I think RTL8812AU still misses its channel specific setup.

I have no RTL8812AU to test with, and RTL8821A, RTL8814A and the
2.4 GHz only chips get no calibration after a switch either. v17 will
set WIPHY_FLAG_HAS_CHANNEL_SWITCH only on the chips that calibrate
after a switch: RTL8822B, RTL8821C and RTL8822C. The others keep the
current behaviour.

Ping-Ke, is that fine with you?

Mehmet
