Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197560;
	b=nbGEaitYLIkgwKnB89Kuw/Ikh1Gn4Y4lJJMRYXmdiV55lGwxXw8Cqu/4lgGwHuyLLIUe
	 WqNf4Fp7lxC3JQ2pquqT9gVAqNbl9xjj4ojkMV4h4iB7AUDFl8f4eGKyY91mhsbBQBVSB
	 DRK0luKwrqKmg5kMCytSpjqdUJh/XPJ0X7eqhY5IKMxxwlS4+etZnnb4vATQy/C2nBY26
	 jrngIQi/yEyQnlyFdjklec/7vl7Fs+Jl2kK/TTGFmip5DJuxPrttCOozIOlTJ6Y04ZWOJ
	 /jCg25NBW/XEaCG80Y5p/zPYb6+ymF35Q5PGYaBGgX0e0DmaLmEhskRlbgw6czGF3Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mbE7dzs4KtcJFCvs6Cb+IBFdmJ6aKVaqviei7u/tYO0=;
	b=YvUwGE0UavWU1oF99kLFMIrIXgjqVmQ6oTckzDBOf9wDAfStfRlRkmHKpffIb/LpTKq6
	 XbhBKUsUV/H2jttPOjtY8/BS7Ut7523sk7L2uGmjZhRW3dCdojyVZbVeeeG5ylOkPiw73
	 TExc7pQaEo2t9CEOHz+6LYQXrj5tfZyfCjAnRM3WR0lEqNoFNC7xB0CRbpoJ2ZK0qpv61
	 aVnKvjED2Odrd92Ca/rj2HW3uOf4N66ddkx+WjQ5Z9LSgLVSBpl11vpI0MF4qUwT68ZnQ
	 4npZmxfAImaBdcQ6clkqwweHcI+S1YXI1k/d85pLVLf2Iiiso7zFI1OiXMtrIHBe3yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzzimsZx;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0509606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0509606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzzimsZx
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so88830685e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 23:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197558; x=1796802358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbE7dzs4KtcJFCvs6Cb+IBFdmJ6aKVaqviei7u/tYO0=;
        b=YzzimsZxS9OZlUbihpXWl8PRFYcJ9qc59m2tEt7ZZxtcbTgsJ7y9wWBV5JpsNgBezQ
         KsDbwhp9ZWW908jsdzVtTDfH6nH2WwRdCdijMXiYaAo+bIAXb9/0xlT5ZKLmwRoI4sZB
         Ce7HxREg6tzukX8KWMmLpefLCtKmi9Be1ulOLyf0tBBioLJ66iOkQNVGabIflk1tvTnt
         c0Lhvngp+uct1DGZ6AufIkTPO0fwVfhe8Oo3oil0Zua1JowjUZ400iu6b0o+fuH1/tP7
         CHpjascA/KtdbURRxUUJJfhM0VaVoq65IqGaQihnhbdtzxw3b+Z/YhRLLfLdy1g41t++
         iAjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197558; x=1796802358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mbE7dzs4KtcJFCvs6Cb+IBFdmJ6aKVaqviei7u/tYO0=;
        b=uIW7b2ak3D7uALP27mdhr0jSpYl2AAZWgNAZ6p9fyppweDz0zcPQGMiHvDo9m+Wb5S
         3PTljss8eBo80QCt5N5UyqevxQHRuORaaRl3fziEmPFUVin2h54mIG5gYvPae3cjGj9J
         /kgpBu4ox5mNPzlLz53BgxIBjcAoYH4pQor91/Ldmv7geM7LXGMtJqZFwEA39iHJ0hJC
         MdWPBIQGqGkr+l9ohM9Y1rNrtX2hizEvGZPyvQfXBRh5L3QWEywdZG95l3N4+Xw6q1Mv
         on9QoJLqkM5C6HyeJyEC1+/ukIE1Bm5MMh7Ku7hqwye7KJg6nEKYhhJX7MP0DBUQEHQQ
         Nl/A==
X-Forwarded-Encrypted: i=1; AL+hErHeJm4tVsZhV+MGGRis9Ppox5mDEIl6hn17Vxq984ilEMKLJWbraM6dpoiJ8+1S1khjEFZ5e2OhttCxU6EILg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+OeEEjLCS/rL/wQHhJExnAyt1lyUu8rzm1wwzcxgXfnAJQWRJT
	n4vpbA8DWtTY0TD1eDSYx10S/FXhOqGHR7DCWfv9zQXlAg5nxvjCxkxa
X-Gm-Gg: AZFdTZcx8KHla6S1exa2LWHbjbHz7LFFq4xZOhl0n8juYF9zcoYs0GS2tHU0gykVyBH
	8SSOsBNttTG0vrVBnvqN2Kq3su54aUWW7kairc50c1DYMjBVUuL4QlwLGBzY3sMmQXqwSZxXh1I
	7YBq1eG2Adg6opQRICCxk8wPUe0MFUJZhNumjM7kqrwmGhQTVnkd/0VZTt2bPqaaPW2SgLXJmDB
	c+AucfgEk9FiPRUG7G1iXrgeweKKc1rc+PwY3wSjL+QE7OwHfhC8628CQj4TQ6swbqWl1L9V7xx
	tsXWgtGyd+tESuLVyve5NDeBPd3zIWqMWaOs6sQTdCeH4eTj7OTJRY/3zr50nuQSw3pPujlpB8P
	k7/nVlxE5PaSFXfD31AL4CUdel5PI9t30x5pz5u9Pm37JLpTQmCHIqbeRZAif/NqLTlU0O43Ye8
	dfDKRKHD/9rYo2qVKOsTJPc+BgwaIb23+XJPkq065G08S/fGmpAsdyyd7CFo/bP82FAcqgAqcwE
	HX14y4SUfvAYlNIf2GSsdU4q7zzle4mD2HJC2Qs63+a1pHfvEZh002rAtYqgd3CHinEjx30Bc1p
	QRqJtZcRyM6x/bBzOE84ZS+ZqollE9sj2tg=
X-Received: by 2002:a05:600c:45d4:b0:4bb:5df4:685b with SMTP id 5b1f17b1804b1-4bb88926da4mr793902785e9.23.1796197557796;
        Tue, 01 Dec 2026 23:45:57 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1695846025e9.14.2026.12.01.23.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:45:57 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next 1/2] wifi: rtl8xxxu: keep the A-MPDU session state per station
Date: Wed,  2 Dec 2026 08:45:56 +0100
Message-ID: <20261202074556.2513620-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <5be7b26350544a1ba31468e188e40e53@realtek.com>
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

Hi Ping-Ke,

> I'd like to treat this patch as a feature. How about you?

Fine with me, v2 drops the Fixes tag.

> At first glance, I'd check IEEE80211_TX_CTL_AMPDU by rtl8xxxu_tx() and
> concrete into ampdu_enable.
>
> But there are many (tricky) conditions to ampdu_enable. Could you help to
> check if it is possible?

It is possible. Besides the AGG_ENABLE bit, ampdu_enable turns on RTS
at 24M in the three fill_txdesc functions, and today it is true for
every QoS data frame to an HT station. With IEEE80211_TX_CTL_AMPDU in
it, the frames outside a session, such as the EAPOL frames and those
before the session starts, go out without RTS unless mac80211 asks for
it. The vendor driver of the 8188eu also turns on RTS for an A-MPDU
only. I will test it on the RTL8188EU, as a station and as an AP, for
v2.

> And remove the comment " /* (tx_info->flags & IEEE80211_TX_CTL_AMPDU) && */"
> by the way, if possible.

v2 removes it.

Mehmet
