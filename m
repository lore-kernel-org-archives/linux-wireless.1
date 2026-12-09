Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816792;
	b=WDKFufF7FanQSOlAxC+BLZFACm60cgPrDlK+Pc1qbQjBf+SHwBWqO710Xt16Dh55dQQ4
	 Ct/k24f1DAE0Cdehsob6fEApqdV7xyMIwGjPRqVk9WEUwP/aKTb9Cw8A4bfk7/0/sduno
	 bBr1/eJ8p18I5Ng6+1M51q3EyRkpC/1pOQvMHXCr9K3a1iJkPwhDqaUO4IIMtMaoU6Mb1
	 Wp56W4MZRvHSnddJSWIA8LsUTJn+kJkiRn25o7SPgRIlWl8oBmYzk/hdUbrgfbcLJcBgh
	 YPa5CN1JjG/GtoeI7PqtRwHGRHmjP5MetuFVTSqI5PdGS7yOJ5HqehYGR0teISXovTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816792;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7uqkv71rjdq0yjWlQmUxDpPowdGcBgHqVqSazeTBS+E=;
	b=h8YAXTSkB+yYbCeFAbm3iiaEN3nxXxtHrMQC4Q1etoMLanrNkbUKmWG3wO3RE9M1W7FL
	 mKRFLhtiSY9wGj/IDmU5hGDoh/gkPfrQSqlPBDmQgT9uSQx/CoflO6/b9oZz0HmG2/AZI
	 6PAQNMTf1vEhPJdwwgntsxtjK96QElQ+JiwgjPRhRaUE6Y092N3LNxLG9fgchCaAAEpAn
	 RjO9nvCA8Y/w7t92roi5HbbFHa272fVEI0zvcB6ROnSgnNqFQzIGfb+MGzzp0xpq6AsSq
	 HWGV5mUbj6lZK0AzWL2ntRhsmvzRCpbgx4pyZaHPNZGtZKb5iPt45pbJaY8JRsi8fZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLLzA8Cw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9229606A338
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 11:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLLzA8Cw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F3B1F0092B;
	Wed,  9 Dec 2026 11:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816792;
	bh=7uqkv71rjdq0yjWlQmUxDpPowdGcBgHqVqSazeTBS+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CLLzA8CwaIGiHUYCiaNXYiZGHd54nGosQb0iBSdqm5xSKxb5NahCGvKxF9lRX01RA
	 /+JVDP7OIO7rYC7NwXwH03KH3lVV+rD9+uKi4pXJ2yK2DReSbmvNX/7KjzF5JJaS5O
	 dnRZMQJwbC9rwz1vKeI+Ap3axqE2aBuR/97TMR2Z2hDfd9fQrBBvGIGP1hEtDUQSCC
	 M6P241wXNDSrFS+k91it1KKoyd3iQ3ZR7KaYrrU2LjwX/gILPeew+JwMCE1HB8VQKz
	 7PByk/iEC407/OW1GBcL4aOAH14bF/cXyChvAJC86DuvkYshntGwRndO88gCiQhsPf
	 g44V0BbboQ8mA==
From: Imre Kaloz <kaloz@kernel.org>
To: Alexander Wilhelm <alexander.wilhelm@westermo.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org
Subject: Re: [PATCH RFC 0/7] wifi: ath11k: support big endian hosts
Date: Wed,  9 Dec 2026 12:46:25 +0100
Message-ID: <20261209114627.8357-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119-ath11k-support-big-endian-hosts-v1-0-c82fe63f9859@westermo.com>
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

Hi Alexander,

Tested on a big-endian MIPS64 Octeon (CN7020) with a QCA6391 on PCIe.
Without the series the firmware rejects the wlan config (QMI error
48); with it the card scans, associates on 5 GHz and passes traffic.

Tested-by: Imre Kaloz <kaloz@kernel.org> # QCA6391, Octeon CN7020 (BE)


Thanks,

Imre
