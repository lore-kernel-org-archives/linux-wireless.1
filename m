Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479643;
	b=4+9BB0ruKX0ld5mpslI9x9jAeochUPripjx5qlzzNs8unWjm4wsNd3unTr5nKMBzXIbr
	 9RwW925RKOOo4cCeHVmjccCy9RwUmLfCblQYWBOoGYd+yES2qzIl+3vq1n+XyVDNouO9p
	 /PySTXc4W8iO2JlnL3CuTLQ2GcoJ7tGP+GE+B1yM5nReQWwvWq82v7+olM9MOPf5Rrj09
	 na7fXXFpK3yYrD1aR6rgjYmbQgf8bjHq3SjRAKQHX/FYzHBlHgloo5KmgbNiM0q0TaORC
	 ovUvnW/AjrSMhxyGxpxZK0s0y8v7CBlhO+rlbUmBiVBTCvRoIOlAQRBgSsmz0RFYIJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479643;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=PTfOez+zzxDdhj4BTRXBFg9bMSJzOprSAUSBwTCVpzI=;
	b=riCAQUrOFaM4UsGax6Mwd0bR8rPalpBC1IRxUN+bU4m0YFTE8PlSroqBTx3jVs5BFSqC
	 B0M22spk/HrFcS7Ww9cZrp3GHb92ydj3y4Mjr/h1b1XdosDHK7wOjUkynWpVKBMTijNgA
	 6eeQAueNyM7pmKsYGLCqhZoQvzWIOTqP/sDcFgIg3n5De6mrnkmtPQeD1iqtgRKYEtra4
	 IjCAwFhi6iBLd5KoE/04UGsD2FAUcFVireHUOLUgRDcUL2Fjgi9itTmsu1NgSTqzFq6DT
	 rFrdR3kjnhp/DbTFlIXhDm0V2BxpoufpZhFu3PH0d5Bnm47UzktP3a3gijCCkAxvkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=CAEGKln6;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AE8606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=CAEGKln6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=PTfOez+zzxDdhj4BTRXBFg9bMSJzOprSAUSBwTCVpzI=;
	t=1798479642; x=1799689242; b=CAEGKln6DdUZqRWruULdfOjgZCQNgmJaF2b535W8iarv4Ml
	2vwZXGb4k2M8afE5Hzp3dnhxpvtbRQowY4mq774TaufwgxYErUwLAk67R0VeLawBqkjNhDqhG9Ey3
	VPPr4MNXs+ZBfkNFSpHKLXzP9CDOveTqSBQaUWBc8qkGlVYcmM2M8KCxlImvp603ZGaquu3f1j+As
	8V8bWeDx4jasgi1NO9PWGESazd2BRiLXO1vu7bZjFu0/ujt6MRueUhILUn6Ld01wW9T/wAF3cZScU
	7n/dBNWEnLSKT5thjBqCDo8ANMtS7oMWl7hoVf12LCySnIaxHSlTCugXBEnsnUoQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiEi7-0000000DUXn-49PT;
	Mon, 28 Dec 2026 18:40:40 +0100
Message-ID: <887c405549881e1cf9d8caf13196fdd47e776f59.camel@sipsolutions.net>
Subject: Re: [PATCH wireless 1/1] wifi: mac80211: validate TX status rate
 index
From: Johannes Berg <johannes@sipsolutions.net>
To: Ren Wei <weir@nebusec.ai>, linux-wireless@vger.kernel.org
Cc: nbd@openwrt.org, linville@tuxdriver.com, vega@nebusec.ai, 
	sashiko-bot@kernel.org, rakukuip@gmail.com
Date: Mon, 28 Dec 2026 18:40:39 +0100
In-Reply-To: <a1886cf5258ea351da34887435172587a9cacc5f.1798027568.git.rakukuip@gmail.com>
References: <cover.1798027568.git.rakukuip@gmail.com>
	 <a1886cf5258ea351da34887435172587a9cacc5f.1798027568.git.rakukuip@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Fri, 2026-12-25 at 10:59 +0800, Ren Wei wrote:
> From: Luxiao Xu <rakukuip@gmail.com>
>=20
> ieee80211_tx_status_drop_invalid_rates() validates HT and VHT rate
> indices in ieee80211_tx_status_ext() and ieee80211_tx_rate_update(),
> but leaves legacy ieee80211_tx_rate indices unvalidated. An out-of-range
> legacy rate index (such as idx=3D12 supplied via mac80211_hwsim
> HWSIM_CMD_TX_INFO_FRAME on 2.4 GHz, which only has 12 legacy rates
> 0..11) therefore remains valid in info->status.rates[] and propagates
> into sta->deflink.tx_stats.last_rate and downstream consumers.

This really seems like hwsim only, I might not mind fixing it in
mac80211 if the patch weren't a large pile of generated code.

pw-bot: cr
