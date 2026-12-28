Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492781;
	b=fHRrIIJZE2eKdKXoO+MwPPGgX4P5uLXUR4sUFeyD9EZufFKQUB0xWiOHYS+ZZ4W8RxVn
	 5H1LGSxK/9Q+9n1N4iFmI9ORt0qs40mKEss8gzDN4XB8rPGj+5Fko92Hw8+fjMOMoUUgT
	 RJJAU7yU4d5mGxr+lJxWOaKwI/6rGLvgmXHxmdfFEDDZnzwAPuBdZFww5nJPAFZqUKAXA
	 1ySugOb1jeEM/rZadWFIeXSqxXmVhJFII23YQ1jWI3T+H3nkzJ9H+Xk2ZUQq5Q2Id7XI6
	 7zGB+z7L0D/bwjRa46zFHYxJj4CHrxmKv6BzSAUdIq1KaEpSQNgJJ1x+3uKsFK1vbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492781;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=Jvd4zPsE8+LQBRi9DvW36IeN3/HhWMI4I8cPQpnr3KI=;
	b=4L4VULxVF9u9wc6CRBVBrdsgyAnxFK1tlofXE16AI1vMz5UIAXS2nm1y9NBEQ0TVWuSw
	 o5mFLy3WmZ8qltF/SEtuXa5AMPWqUgrh3ugZuATleR5SQ6lMzgqjvr6MzJJhp5K8qZuHy
	 /Inm3hwgzMYowbyiI9NDwK3rVEKN4feQ5yCsdQbQAZz4Gug85mf1rs3oXGklopx5I3wf5
	 ia2zIp09lKTu0/UpVjiiZJYbaJOkqlmchTTlsjL+1SmFzKkDURl4wrHEYjXxVSPCKv+sm
	 Q7hpNNh94jfDWLi5SrzTCZeTZY6AkSNW0lZmmDtiyr5RP96o2C4GaUTqW3bi6l4kIwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=bVa0dCVy;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE76606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=bVa0dCVy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=Jvd4zPsE8+LQBRi9DvW36IeN3/HhWMI4I8cPQpnr3KI=;
	t=1798492780; x=1799702380; b=bVa0dCVyKvw2tDDpOCFmwnCgbKA6J5D8aQoAv9/pipjHw9q
	+cxarzit4tN/oBFWOD/ILk/5ynpnN6s7PR+/RD8x7veb8ROMiRArYF6OBheLLMBIGW66oHnrkEFk/
	gb6YHmwLs4h2F+jnjgvvhOMobdEk1l99apGGIHk4s8BsPETURqgV/JOEXlFGnQ70PK+Ij91N5ex17
	VVe5SW0w5jQIPhItMOqiKUDNpvlCtw6BQxU5NvmerCMepEBJP+jC2Uu7IG86ZYSV2Y87VvBbMcUNR
	+U4Pj+r/sLIdDWvFlFBr3DkZ9Bbm1zoi4FJwWz0SwGvaliyIzU+HFuyIB1CTJ4hg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiI7z-0000000F55V-198H;
	Mon, 28 Dec 2026 22:19:36 +0100
Message-ID: <f446edf270ffca81de3e4aef0b67e41d327c09a2.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v3 1/3] wifi: mac80211: count the segments
 of a received GSO frame
From: Johannes Berg <johannes@sipsolutions.net>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, Jeff Johnson
	 <jjohnson@kernel.org>, Felix Fietkau <nbd@nbd.name>
Date: Mon, 28 Dec 2026 22:19:33 +0100
In-Reply-To: <20261222192245.297995-2-julius@bairaktaris.de> (sfid-20261222_202253_670002_5BC39BDF)
References: <20261222192245.297995-1-julius@bairaktaris.de>
	 <20261222192245.297995-2-julius@bairaktaris.de>
	 (sfid-20261222_202253_670002_5BC39BDF)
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

On Tue, 2026-12-22 at 20:22 +0100, Julius Bairaktaris wrote:
> A driver with RX decap offload can merge consecutive TCP segments of a
> station into one GSO frame, as GRO does later in the stack. mac80211
> counts it as one packet and misses the headers of the merged segments,
> so the counters of the station and of the netdev come out too low.
>=20
> Count the segments and their headers.


This whole idea seems questionable, why bother for statistics?

> +/* @extra: bytes of the headers that merging the segments removed */
> +static unsigned int ieee80211_rx_8023_segs(struct sk_buff *skb,
> +					   unsigned int *extra)

Also your LLM got confused about documentation style and you didn't
bother to read it.

pw-bot: cr
