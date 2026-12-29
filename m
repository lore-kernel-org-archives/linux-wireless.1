Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523708;
	b=R9orICeI0MVYWnMz8ciSXbnGMJ/UHWms20xDgZInsrSjkNyJEQGuYd36kBPWD1V/FRBP
	 WvnYdQeZctP3P0ijeqdj/3gTwZ6zauX4bKdzvHmvWFDc5Q+ySilZrEEnucFo/Q4YFkgCm
	 wg3+9XkXbkyY0GTvzj9sK0c+NqRCSqFapHlE8k5xXWlDX/C0au1XsFMlJYn0iVnpuNJVK
	 5XDGPLBuTlDepAiAD6j0gUpNxmMuP3iTqXd5N8tait8eTnRTWf7XVol3OJWl363WQOrjT
	 pJbTRdJ/fZ5X+uKO1SjfNupAt7cSf4PVpFcCpKwsOQSaGnBmKXmt3RE9Ej7FdDFbd5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e3qxVYHw337c5RQAaX6CmjDhq2LC6QtWtoU0CWIdYts=;
	b=jBknt1W+17Za6QcPCuXSLOViw1u+/4kzPVPtJtAjOqg3h1uwoX4JQ9NvOs0KEjTV03Id
	 gY7Nl9Q+8CP7IkCyr7LcxDO/UDP8SfkgU7nRc7tDrq7YKVGy3KsH4ZQWTSrwycqdLXNnn
	 4/HWreppDmluU/wHnq+fVr6ndbFnVYqjVpmSl2E2nmOuCg4zNj2YSvt9bh0fry/PwJFYO
	 qKbu6S/y/LxCMielgqWtyp2ai3tEJIeWo/5MtJJ+X+bmVlrULhm8v4hPLOntewvKra3ei
	 0LR8pmrjKD68bCMCSbQfDAlqp1kRlZWBet2LpqStujMaOA0RC3TkCWgBjJh19Q9eoyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RF0II1lA;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBC6606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBC6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RF0II1lA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso1853931f8f.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523706; x=1799128506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3qxVYHw337c5RQAaX6CmjDhq2LC6QtWtoU0CWIdYts=;
        b=RF0II1lAxufChMbAbQhbFo8saAtEh6TrvTRj9TGG7qVGokbH7aPnGjwMJw89/0Rh6M
         vJSyGWAlNDrfvJmywn5ZUn5bgctYII9i8gs5OVrBUpVpd6hOelRsGrI4pq3C49gDOF9V
         tUh006UgZgELT+XBa/t2sRw6XYVbcnDMz7LoWgapTbL/uVAevd88RDTfs417/S6ROOcb
         jOH5OuTfox5/8wG53g9Gb6rMT2TVPQpY0SVDk7dBXN7HpLDdxo116kgSSOjvDfoDaF7p
         KhKOkwkS6nXZbmX9RrNd6t4ORGMsTnAAnJMsnymfO9u2EGxe+xmq+DFpZlT59uNCiEHL
         IGyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523706; x=1799128506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e3qxVYHw337c5RQAaX6CmjDhq2LC6QtWtoU0CWIdYts=;
        b=CZCy9gT0EDGMQ7gfATFAtGPp9H34gb5lnaMc/Lg0dQ+/l8F9B5drS1NU9GM3wJK+Xz
         JgI9L+JGxPEVzg4e1PigY0HUx6h67aqlnYJ6wJJzyBd+Rp/1Rl9l90eKizNnJ1rFL0Y0
         73/8wguTX3N9udbbxfNBKSX2EcDTN4sqowKv2nglfftqQXw3RhCiILhse2RDORwIa8tH
         cAnMCpsrT0y9tGemVrAcIjvlYAL7o73bk3jRmituLhBJn5QW96disT4p1gZ2XeKC4Ij4
         Gu7uFkDb0RSQk66w3JD2o3sL83uX2I1FWXEBIgNWA7i9tSp/KCNFSEC7oQhJBgObCb5A
         4Tzw==
X-Forwarded-Encrypted: i=1; AL+hErEA5igjavC0YQ5QcgWEhveBCX1piFsfU7I7JqnYfwyJq4cgIPzq2K8fiuoG7QRfGg0npV/zGREIowcwUiPXpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4YMUKsAl79q+gmXVeFQt5//Wab4J8sPCjOAkaa/SmtzZNh2ut
	Vr6Ignwlsn402wsNVWCK/dH3SxvjYwthA6UmzOk8XnGqjr/vzPmfmpi+6EXZNSQF
X-Gm-Gg: AZFdTZdrfpLq4+j1chB0ex43LmYIfLZamWOaSxMSZFxkdSBrLiHL7GJ7ufxaKcEis97
	z2+vIbN+XQC7f5YT0PUHXfxZo9lZDC4n5mZSsmHXsd7FzYctZqzlHgg+YcWF3v5y26VgfMWrRPf
	2TtIw/k5knHaVX5XRDe00MEpTtt42VqdhKzGPCzsmFKRF67dJhr9zPKTgy49/OoOZiFSimCJNyS
	FF4VbcX+veISvNKbIx3ZN116yBFgUEVcsBqPB2UNnDZdYWuTYU9j+GOjLw14DtMi4VtXjnhEEh9
	jqOJNvuj0OnyIx5Y/X8FSlTHVeZkSuPzVEjTydKCvlHUa/n77O5vwdZqFw+SqnuwZdVHdJODQ/n
	494wSBsQvRjV/fnYSEqrjOdM8TzPG65b5TT3op+ZT2QuwzJfy9p875MyoxrGWDQL3Pc0ETLuDHm
	lNIYJ6UNVpXaQ+01CCIDMOS2EkAvnrwYpBFnri/YZXT0V3TWVr7DRihlVtzNgT48wR8mlBYcFgB
	tdJ7VJoZsybm24iJbzh7oY3+qna8Lts7eiOyYlJ2NcYT2m7N53hOtqTzyzeOOjOkyfAQtfsgz3b
	E4FmSDw94714gjVStEnZNR7PebSLOFH1UJQywfRvMTIqaSPpQepixSBFLmqZB8ItMGwdFApai/6
	1CA==
X-Received: by 2002:a05:6000:2508:b0:4f1:3e06:df01 with SMTP id ffacd0b85a97d-4f13e06e82dmr27073197f8f.44.1798523706110;
        Mon, 28 Dec 2026 21:55:06 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm42191172f8f.51.2026.12.28.21.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:55:04 -0800 (PST)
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
Subject: Re: [PATCH rtw-next v6 9/9] wifi: rtl8xxxu: Enable AP mode for RTL8188EU
Date: Tue, 29 Dec 2026 06:54:52 +0100
Message-ID: <20261229055453.3496407-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <b7948be9c6dc40fd9b96865cf4e385f5@realtek.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com> <20261215125548.2635981-10-mehmet.fide@gmail.com> <dc5695fc-5222-4324-983a-355bcce85f26@gmail.com> <20261217220229.3634540-1-mehmet.fide@gmail.com> <9c1aed32-9c2b-412e-aa0c-10bc4b1d2e8e@gmail.com> <20261218100821.3705698-1-mehmet.fide@gmail.com> <b7948be9c6dc40fd9b96865cf4e385f5@realtek.com>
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

> Please remember to fix this.

Will do in v7.

> Personally staying 32 is fine to me, because it is enough for daily use.

Then it stays 32.

Mehmet
