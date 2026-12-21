Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846840;
	b=met9M9bmrwq7vOPvZk+CCxaG4gnZzJEkAr4ZWnNXKSGQ8YjR0M+Rq3igD6h1wfzifFeO
	 1GKgTyLY9vlpOpWPbAspC9/2duvn9Fu58+d0zqCDowoxTdB5umWZ1qYHnWgoJhNHjbgJ8
	 QZbenDvm+LZ6BNX/kaRxQ2cNsRSezF4KaD4RphYA77U9Obaj08mBRNrhgMQ1wKi7Ku3Kz
	 Y/orIMnQHlT7XyhNTekQCl4LkFRu9HOdoAkc/1Nt2J4z2ApRFX4K0iQ33mVYSkobXiy0p
	 hNl+/sy7tTES0z0tJL+Rehh5O8AGN+y/BscO4e+meAdOOYCP//Hp84BK2JlzHDfA4JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=38XlB2nsgUx3QKKIl3SFpl0FlKSWRD4VwXfubgssm1g=;
	b=HSN2n/S+/H3uHbhQstwwVWEdtE00dKtPrb/MilNcse6jhLBZc6BLRcBj/SCgw+G2TnmW
	 HdZlUrMIaQdVvtomc3RR9ttHV/856gKWONQSytL1xEGrviXPdZTXX32QeJqqdAmqy+ebf
	 kthmps53AAyfwYl3830lZbrszWMDRLy64QT/qbkRa3FAgEbiudjnYvfsJkxkNn9l8taOp
	 V58IZmvx8yHxser6nGo8VC/SZJ1hi3SHf/A/GbkvCKSVYSF5Ze5ZUN+fhPItvlWsXUxbu
	 n7Yhss8Bck5Hriow2fAq6co+xUFH8sIDYJKdP4Y1tm6/UL3LOaXpR/BQPW+q0Zwif+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilNUcNyO;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E92606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 09:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilNUcNyO
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso2361599f8f.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 01:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846839; x=1798451639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=38XlB2nsgUx3QKKIl3SFpl0FlKSWRD4VwXfubgssm1g=;
        b=ilNUcNyOwC29dxYjZ5uTPAFFwzNnpZ7AIAUdBrMduwrhJh8XeRC3QXdTY49Owf3UKr
         gKCBtYtuzZDlKRdEx2Mpg4sd+ztpsqINaDrjYHuPx+csIZVKpiQGKSY4mbV98qipJuBV
         mp8K2zfiSXTcQCy934S1+CjXs0TTFDB0xl5LYrT9DkcGLJdAK0rJsKXZARD30SIJ/79g
         fuSE18qOtL2anDoqrGeuaJWHGKEtMm49Kz1svjTwOTlkMAv/03+QEjfNHKhHZRJPb0Rj
         +njhxwmxCK0zN1/Zt7b33smC3IpFPOd0ZdnVrIUc61vxUqKUIYp+1j1zVdsuTxPa0vTm
         b7PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846839; x=1798451639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=38XlB2nsgUx3QKKIl3SFpl0FlKSWRD4VwXfubgssm1g=;
        b=cjcQBr62BSH/e+oXfkNMdgBWVjl+AX0zwooFt7o/suHcuBVeWQTWHng8dXHQGfgfJZ
         NeWfbqPNqk2/BgcVBFAwHynjSMBj7Xn2O3x1ieUABtDRgRMk4LXdBYaeQQjYoS/qbj7W
         mF687DUrRKW036P6C+TqkkuAT6uJeB5nba9szvc+Ld7VaTg2zjCf3y5SH4sHPuZrhqun
         GiPhqQ6DO/eluJ9ymiWREpkm8I7aFtbJ/z3hdaM5tXj1rcaQNjct8j49lBifibHJ5+hx
         JYMbTNHVNGfy7kF0xgQOpnWjGgjEyOmTTvKMxm68do0As57uN+FM2gu1C/4pfA8KX48i
         az/g==
X-Forwarded-Encrypted: i=1; AL+hErHlEGPgp7cNpoWKGHph40VAtuhg4txNC/kYEAm1OOaoKT5pdZyV/C5BcnB/WA1lamP82JeiGUfzMEnarO0m7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1nYDucHlmOIRK71GpUku3RKPtH5WSoUXrjdTQgSfeZ/Bz8JfZ
	wMa+1JC4rQtogEwUuYrWEF4/0Zjl8ni+9gXzZdn+Vqu3PPlaQqj0P1wBWc+Ikb6U
X-Gm-Gg: AZFdTZeupO9O8gQG/lYOM8BUAvlvVbIKnMlIChNbt9Dv2v+KyfnSigl2ssijpsHQMX6
	T3AP8HoMMIoPnrCLJW6wv8cmN4/g/uU+oT/k0gBAnfs1498PITrooAVxllmuLyGn3vkDBGD++z2
	OGOQO8+lu+z+Zb2TgE0LLL0+WSMqjwYgjmgUEeHJihNKmWctRBECgPJHZbMX0YdUtisfp0VNFo+
	0W31SRDIw8Bup1LHNiobM410EJaxe1OZF+nPVsuPr+M+qxOfhmZf2e03MTKkmBdVJrqHlNlp1Az
	sOWSPYNGvUNp3z2lg3FQF6LDqITg5Uoc1ZcCvpKfXzS/Q4TcYk6Ff70BBG1zGmP60UZNoTaQJgD
	btgL6DVTF93P0g+2QYVxDoFUhANQr0ZpBGg7PeIdY6TkyPtrnGK0HrsPMAnh0CwnzfnIjNrHp6h
	UairAQnViEk4PBOtSX99PZre//lObCeLyNiybBxZlx/rnnthB3piVRwAQBgOw3yyUpkuXz3P5MV
	mgI+g0aIc17mnZgfx8ZBTdTJz9IVerIQamQpROtUaUZKU7dxteHjI8hDy19yr6xkxSnCT5+S1h7
	dvr2OK+dFxuq+RWRKsiz/vO2YOY3WaxfpuRBmusPD6FuJBvN57ZcMax5Kla8KjHvn6eTTBsG
X-Received: by 2002:a5d:584f:0:b0:4ef:eff7:d973 with SMTP id ffacd0b85a97d-4efeff7dbb5mr1850053f8f.51.1797846838774;
        Mon, 21 Dec 2026 01:53:58 -0800 (PST)
Received: from Omama.local ([87.70.5.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm8211259f8f.37.2026.12.21.01.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:53:58 -0800 (PST)
From: Jeremy Fareau <jeremy.fareau@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: restore the control frame filter after restart in monitor mode
Date: Mon, 21 Dec 2026 11:53:55 +0200
Message-ID: <20261221095355.59807-1-jeremy.fareau@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092130.278246-1-luka.gejak@linux.dev>
References: <20261221092130.278246-1-luka.gejak@linux.dev>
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

On Mon, 21 Dec 2026 11:21, Luka Gejak <luka.gejak@linux.dev> wrote:
> What happens if the user brings up the first monitor interface without
> the control flag? mac80211 calls configure_filter() with FIF_CONTROL clear,
> but then calls config() with IEEE80211_CONF_MONITOR set. On an 8812AU
> this changes the filter from 0x0400 to 0xffff and the user starts
> receiving control frames even though they haven't requested them.
>
> I think the same applies to your question about two monitor interfaces.
> Once the last monitor requesting control frames goes away, we should
> restore the normal filter.
>
> Maybe we could remember the FIF_CONTROL state from configure_filter()
> in a flag as discussed for v1, and use that when restoring the register
> after power on.

Hi Luka,

Thanks for the review.

You are right: with v2, a monitor interface without the control flag
still receives control frames. I forced 0xffff in monitor mode after
Ping-Ke's comment on v1, but your approach also answers my question
about two monitor interfaces.

For v3, I would remember FIF_CONTROL in a flag in configure_filter(),
and in config() on IEEE80211_CONF_CHANGE_MONITOR write 0xffff only if
monitor mode is enabled and FIF_CONTROL was requested, otherwise
hal.rxfltmap1.

Ping-Ke, is that OK for you?

Best regards,
Jeremy
