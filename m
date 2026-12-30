Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631430;
	b=0J0zvpXzF4/rEaV3n3Wab5YsWaiiZQodPGGOFKY4dXYV9oUDuiYstAM0HZE28EY2ljxI
	 at1H793NhKLwOrtjV1X/lAXy8gDxewlWSJE8cgs6pwpKsjgzMd2ZZvgGITTBgIKKbkfEB
	 SE8v7w9fWe/DcKn9xrjWPGPZp+k8UoHjxNwN/fWslQt9bBUTllrWMdEdVunMoW/tmbKee
	 2yekmIxWRq9nXKgUfqhbRfR87jx1g0nC1pmp9xhzNrOV0/DYIJ5QA9ELIFl9I1Z/hV51r
	 okO0Y6sdoGYRTlQVRI7UhvmROo6rK7LggvIAMHmFjHd8DVmYSpewTbH74C913y1vvUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631430;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=SucHrSxukHa09eGZkGNgLJdj/8jHWkK5i2wVFgDidgg=;
	b=NIcMVAHumpKJuVnilYmJRZsHXYKjYZ1Fm/dU7tmlXfZ97JSTnXbvtqDhrS4kH8wpNIhQ
	 Q+KXH1vPDP2CI6ukZt4J9OweWXtWHoNZ8G6p/D0eki49XDLBHAu6fbl3p9qiJY5waxEmV
	 f8cVpGfgyWvB5rGkMs/UxKXSsPtLL+ZjpuIhzlD+c9A2fHLKkM8QqsaSuzDOIj93XIyCR
	 iBcpxpSDs0L4qO7Co/MuC0FKIYU/Eg5WOyclteTF+619U24lytBjaHbdIVz85XnuZxk/t
	 R+jKfKKEUcgONPxMY2HmmSIzZFoBU4RZJx72x+dR+OfyJRbw26lS1wU7/JKv+kcnyHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="fDfLjzH/";
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7351A606A687
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 11:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7351A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fDfLjzH/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798631427; x=1798890627;
	bh=SucHrSxukHa09eGZkGNgLJdj/8jHWkK5i2wVFgDidgg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fDfLjzH/xSBs3Fxa1osr9Ad+qVsUP75t0jN9dIVj6ig2iBR47EXa8e8zSms6K2H+s
	 fRDANSFnrQuzck9AOOR9sFORtfCWl7DMrHqXhfDd+GXFu593iwn9hLpR3nwK3WLjCG
	 GgxopIGgcn6gBx93NavdfqnVw1A4NI0+oU8TPBl56UTcvDDYePLOGM1GJx01UPpViu
	 DIkDdAoc5PwhWxusfGQcCme+geBiJF3TGLMmCL2/p+I9Wiprpu861FtVm4SxsBjviM
	 oWwPSeILOxOkBwadQKTUnTtXRTsfsc3RPKYdzI31zlMooeOrcCoWfmvcq3jVPx5Am+
	 Gj4qikK7rS0mQ==
Date: Wed, 30 Dec 2026 11:50:21 +0000
To: Luka Gejak <luka.gejak@linux.dev>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH rtw-next 4/5] wifi: rtw88: stop a running scan before starting an AP
Message-ID: <NatliBX4aavrLxzDqeqJOrXHQAr0tkoO_FISWVMUyp-g1TbiaYOwvOHsNSd4R9UUIPzDQd1-zRmM0drnf3GaVB8PEF8LQVK0DJOvJNJxNkM=@protonmail.com>
In-Reply-To: <69AE8D10-6D85-4A87-801E-69D58AB946A6@linux.dev>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com> <20261229-rtw88-hw-scan-fixes-v1-4-d74a1b17213c@protonmail.com> <69AE8D10-6D85-4A87-801E-69D58AB946A6@linux.dev>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: eade101ca1426270d2f612ef6c256ce0d0433738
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

On Wed, 30 Dec 2026 10:49 UTC, Luka Gejak wrote:
> If mac80211 is scanning another channel, hw->conf.chandef can still point
> to that channel here. So we just set the scan channel again and the
> software scan carries on.
>
> How about checking rtwdev->scan_info.scanning_vif here instead? As far
> as I can see only rtw_hw_scan_start() sets it and we already hold the
> mutex.

Sorry, you're right, I missed the software scan case. scanning_vif is also
cleared when the scan completes, so it fits here. I'll use it in v2.

Thanks,
Eren

