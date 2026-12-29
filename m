Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560502;
	b=ljJfpTCSQ9dHw450HWjyd5hNpM25HOYlXrOFYKl7iIB/yBdgBBWvJpJHOx2M9ffkHPhw
	 K8qeX++4VYb/GUvXKUXbUCx/NTLU69J0FK6BNoie4+t0scUxMnAt9kecmhPPNWax6Fn3Y
	 7L0+Fmt2ySSIZfDav5E1a46KR1LgR1SyzmKFkFJhO9uO8MDnKjk0oXURjQIq/3a+BJebg
	 fNDvWoorlqstF8wQmhVDS6LOFXbSzj5F9qQVr5ybvwaFdhJNm2g0XC74RpmIhJoBk0N0Y
	 ZM8U0dKHwaamdwk9+mpyB7USLfME4sUq3KyVFGAkyLdbE/w5LE+ADVr2Fv6/5UTLQwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560502;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=s+augPvPABzkXN3nHCXFTrSE+rKdEZFr20onU4Z7YCs=;
	b=R6SaPPrqGQgEAi2b8+KMZNkfJv+jI12WDEUtOuv13Q0pJW5jB/SKyBBWXAkXpNUVIQcp
	 1xhkTBAD3jnBzrci98pRsLG0TB3at6bwQ06/+L4DSXDejny4ayzJI33fq85bTjYIXBjYf
	 5oAVHAEMGh3wh0S8pPJqgueSPJEjn15zKbRT7GLweGYK6g/HWdhL/c39YiY2tsObljVKS
	 J3Fbge2brH8Tn8QLFtay0pnNItyoCpTf+m7o2tfpzO6Io4cdDk0G6qdJ6UJOjKwg0YTIy
	 0Hsc1ujsbT5wAzKZGYtBHpOrobW0ZGBEWjLoKOfDzHiDu+Q5gF7nekIEKtiDot8mklg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dSI0kabt;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E97606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 16:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dSI0kabt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798560499; x=1798819699;
	bh=s+augPvPABzkXN3nHCXFTrSE+rKdEZFr20onU4Z7YCs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dSI0kabtRkFVrtxX+29YAGUgxvAIq1sROsFQjLFHG0kKaY+2gbPMhYvqe5zSpkpXZ
	 iA8r5+qhsFcEJWleVeRZvXS7FjQt17MadborsePpsHiXk1g5Z9R8OOz1G53sS4TP4u
	 PIKcMkzGU75EV8WnaTgnQ1HELPXXLsD50PKMOBcVrFbDzWhJFpYCKEDxM3P7paHiQX
	 FMe9INZ9oRmUSw7iISaVVK4cgry7eA4OP6HhsjeAMO9n0v6diS/UAwRNfHVTvBAkKD
	 bajiSjCrR9crmSRpoZC22jvrFOic0/wM7mCql9Mpue0Tf6ZADSvk008pnEIVtjh1lr
	 9aBM6ZBgjb0yw==
Date: Tue, 29 Dec 2026 16:08:15 +0000
To: yanli.yang@bedmex.com
From: Tom <NomDeTom@protonmail.com>
Cc: chunqiuliu@aicsemi.com, cindywang@aicsemi.com, conor+dt@kernel.org, devicetree@vger.kernel.org, dijiaxu@aicsemi.com, johannes@sipsolutions.net, krzk+dt@kernel.org, liheng.wei@bedmex.com, linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, robh@kernel.org, zhirunliu@aicsemi.com, zilinwang@aicsemi.com
Subject: Re: [PATCH wireless-next v6 0/3] wifi: aic: Add AIC8800D80 and D80N SDIO FullMAC driver
Message-ID: <myEaLyZfsWShLE8f4uzicNnuNhq7Cd4T9_vBtyHL6FSOtW54b5UpZA_vRwTTbqjKO1WTCWfa382JCgqlQ7cjEJIf2gv9GcIs1F3Mt6AD_H0=@protonmail.com>
In-Reply-To: <3pQZ0uFTDO-5QhLVNPEmpcZyZCc9xBYw2KUSm4PJW2EPCcpx0RwUrND7VIYgGXXw_YaZ2NTwB_Uzovk7vfHmF7HnlhSvD6aMBQ6jpAHVDgQ=@protonmail.com>
References: <3pQZ0uFTDO-5QhLVNPEmpcZyZCc9xBYw2KUSm4PJW2EPCcpx0RwUrND7VIYgGXXw_YaZ2NTwB_Uzovk7vfHmF7HnlhSvD6aMBQ6jpAHVDgQ=@protonmail.com>
Feedback-ID: 131780160:user:proton
X-Pm-Message-ID: d27e8af351d216a0ab294d52ea77a3aa944daaa3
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



Hi Yanli,

Thank you for your work on this series. Do you have a public git branch wit=
h the current version? It would make it easier to build, test and follow be=
tween versions. If not, would you consider linking one in the next cover le=
tter?

I use the AIC8800 USB parts, and we have been trying to improve the reliabi=
lity of the Radxa and community (shenmintao/aic8800d80) versions of the ven=
dor driver, so I was keen to see how this one handles the same problems. I =
don't have SDIO hardware, so I haven't run v6 on a chip, but I have been th=
rough the code. The main points are:

1. When a command times out, the command queue is marked as crashed and sta=
ys that way until the driver is bound again. If it was a disconnect, the in=
terface also stays in "disconnecting" and cfg80211 is not told. We see unan=
swered commands regularly with the vendor driver on USB, so some form of re=
covery would help.
2. There is no time limit on a scan if the firmware never reports the end o=
f it.
3. If reading the flow control register fails while data is queued, the tra=
nsmit thread retries without a pause or a limit.
4. Several firmware message handlers use the interface or station index, or=
 read the message, before checking the index or length.

Would it help if I sent these as detailed comments on the individual patche=
s? I would also be glad to test USB support if you add it later.

These points come from reading the code with the help of AI tools, not from=
 testing.

Thanks,
Tom

P.S. Apologies for the double emails - plaintext is hard.
