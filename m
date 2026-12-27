Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395293;
	b=ktcuAmJMklG6x93Z9jJPxytYGFrKUEBsOch+gNe26Rsp8C/lozSCwML+JfsqCUewQtzG
	 /mUa69qAgRp0PM5VH8dxSvsL2snnkGwzPvhTMVdKuSiZS1ZLDEg/l1IWIknac6RhE+kuU
	 bsNRsKH+Ln+m4f2GV5IEy8w1rY7aTRU13G4JvVd85dbshhh3FF0EA2e3wG/cGlajGVFPm
	 P4wWpJDOdk7NIl7pCuiFKsqdyWR6eKCbDYcPBfQDNAVezqct3Bm8l4dSbgK3eucJFylk/
	 XPyKiegx+5RST83xqdEVoBgaK0nyTkDta2NAr1THYGyO7ZGrHZcIwm2pVyLmQiypgNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395293;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=dw4PUOxE6Y5WR2PIdeAW/8HyThdqid1e6b2izBV6fvM=;
	b=GCkclFeGn4y5p48Qsu6Uepz6g5LdPfynOa1I9/eIwpKmU5nJUJjhyfXqnS2dFm1OIxH6
	 1mTW9LVhz9cyJ3Ky3Ijz7ZsAxsHnrEOkaDRrWcdSvDHt/9T0OkWY1B2bhAemsWHKE9zPC
	 yThpf1wReletGgoyvM2BHXD25L5uX38bZjiaqJJg4BChp+oeMKrGtcjEW44nBDq2K4c3I
	 2/dBKOFmPzBchY7PSEu1XWjRUaS8yzy6jloJ2Fqzr+82Qus08QGAJLT6AaRd13Q8RZH6w
	 RtWIJfMIsT3TTIS8nf2T2HUikFDs5MdW5nIgj1o07EkZNYio8fSYVCJVVjaipKZ6fAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mythread.it;
	spf=pass smtp.mailfrom=mythread.it;
	dkim=pass header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=TMohA3TN;
	arc=none smtp.remote-ip=62.149.156.136
Received: from smtpcmd12136.aruba.it (smtpcmd12136.aruba.it [62.149.156.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FBE606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mythread.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mythread.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=TMohA3TN
Received: from fedora ([94.34.125.0])
	by Aruba SMTP with ESMTPSA
	id hslYxtgPfV5J9hslYx0EUW; Sun, 27 Dec 2026 19:14:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mythread.it; s=a1;
	t=1798395284; bh=r4NvQzMzxyn3zer7SssAC2FUxqvPdyFJKzl4VNXKv3M=;
	h=Date:From:To:Subject:MIME-Version:Content-Type;
	b=TMohA3TNtmxbn+Z8rZQFbSy6UcNNvVi6r3LF7rD9PIfWNJVDv24+nqG/sg6ma93dp
	 PFQ9H1yaxWf+6wwBwuPlF9A/cP6gV9IqZvzJrjEYQWAz8h6kUiUWXD1kvaem3AIPMu
	 yAG+LOr+6O58D00O7UvJsk/tzzsdfL+tYGvJEFOKA5N3gSB5oR6J5sRIMmHxyh15gv
	 Kh33CQ7R074oJ74a0ZymGIbm9kNph2ajjNZZBXP48YKGQs21IMcDi1sbhc8JwQWfUI
	 z8y4xO7XFy3Y2gDkNPyYTJJOFuZg/NaQlZfHf8N/8p3l6wHhql6EC3UGOzIUx2RuIW
	 I6BiYFPTb4N4w==
Date: Sun, 27 Dec 2026 19:14:43 +0100
From: Alessio Ferri <alessio.ferri@mythread.it>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <zajec5@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, Florian
 Fainelli <florian.fainelli@broadcom.com>, Broadcom internal kernel review
 list <bcm-kernel-feedback-list@broadcom.com>, Thomas Bogendoerfer
 <tsbogend@alpha.franken.de>, Jonas Gorski <jonas.gorski@gmail.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, Conor Dooley
 <conor.dooley@microchip.com>
Subject: Re: [PATCH v5 0/5] bcma: support the BCM6362 integrated WLAN
 backplane
Message-ID: <20261227191443.6a81f0c8@fedora>
In-Reply-To: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
References: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfGKdoXd5uahRDxw4tVoFfRWm8CoIyl6pgLuwi5BbM8tLJUkArmVQyWtKUOmO7cBiwjZtx/UfxNxSJjOflkgzEaDng6w+bZkrOVaYcJwsaLRfwyGa0zlr
 z8EzjGpki/DSknvW90E/BrfR8zxqIAi0khJ9IiLqWBtnHA1rvpYupKXYt165tJ2NsdgmfoBlexCbDQTy+qGHQjzbyE71D1lYlQAiisbQX/T0PoipZs8rQvrr
 E61ztMAKjqbUxvBQcqetsuGpwNJqI9jWzKyHbTtbdO8x2JCuKm8KVNkXRhibFeODa/ZNBfop7jV65uteIWfvszkiInnIINtwK5+bcBtrVyL4nev9XzbYi0kP
 d4nBAtB8oazczcOsolnQ+CwpTMnrSgFQh/elBWAwfn2WyKPKUsuujpD6a0dGwn1ZtTr1haw81tmxN9kBQiEcGmvVn9YlugcbsgMdsSi1wZwjTpO6ZCxN/bwJ
 9KK3KpwYs3Ah693DShMoaun3plIVjnEEsK3RLDiIC+VWUbLWPUPGfijzHxklpaPYt/wpljo46ZdPt2Fid9x/PCjrQtZeO+/+E/L65U48BSbK/gGMm/Q1LTvV
 L6FohxEKX9ttWp5G4K7muDYN9H33r/+tI87WFTaE8NTTHon+Bf5l9B5y10FnvDggYoA5zVQS2TSn9L00aGjeqCOf

Il giorno Sun, 27 Dec 2026 19:10:04 +0100
Alessio Ferri <alessio.ferri@mythread.it> ha scritto:

> Changes in v5:
> - Rebased on v7.5-rc1, no changes in practice
> - Collected an Acked-by sent in v3 from Conor
> - Link to v4:
> https://lore.kernel.org/r/20261104-bcm6362-wlan-v4-0-f001f6d75dc3@mythread.it
> 

Obviously I meant "Rebased on v7.5 pre-rc1", I still cannot travel in
time.
