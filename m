Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492448;
	b=ve6pu8RUeMmAQnb8c1hUCe2jvh3FYXyNlzqw5oLc6NgByzVeDfDu7ntEj/RTiMztDXk+
	 pJH1je3ACwgXK1QpSkFmZTX+K3ftACQVO793mYnTOvVaWRDIwwiXA1ccPClbwTJBM6/+d
	 wN9tpbtjOXzxrhi1X/SfgMUBhE3UVlQJYwswQxh9hmu/Bg0ee2Qu9lEG3OTWmAFS6PJPY
	 ioBuMDptnv8GaTVl00MEtrP/uhclA0YtBdu3VKYaBTS0oXvOhuTwZ+9tldP9y8lVc7CEz
	 GiMsivMNrikS1IOOpOZK8qc7KVCOxGIHGYMe7tIzyciNXRK+0CEHZ1loASk8Xye6ldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492448;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=pWtdT/XnO3EsDWQfccDgmYxEg6OLlBT8NdNwlGy2OGo=;
	b=lOJxgATfj1CBPSpzqASVieNGre3OeYfLOAdNA8BttHZxsy58HexpeXj2jlcfRYgLDa/R
	 LpD9B4mFDeYhVEUM5LKsxLCqHzjnu35V3yj1zrWsSZajbCCjkAbtgnMC+kIWjIgmat0Ws
	 0ow8N2slCu32m/MjhkaSlJKnRqplDS0Om4tPevNOEqArXl3xIsKepC5aULvjsKYBKrcde
	 F5Y54jdk0eMSbyAHxc8NQQNx5uEbIvJy93w9Dx87PrhfxC1gKW26HpYaZcEW6I8JyoxLh
	 B1ooWiZaxau1iAGp2VTT0K0mJBJDUwsGhsD3lQiO86pg3DQgNOZz3m7RL4HZRKYgUDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=lzx7D2Q5;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4809E606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=lzx7D2Q5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=pWtdT/XnO3EsDWQfccDgmYxEg6OLlBT8NdNwlGy2OGo=;
	t=1798492447; x=1799702047; b=lzx7D2Q5I7TzqqMdl+7WcN+HQ/LQ2i9FOUyt1bQHn5lLZfM
	p3uEHJx8nuhR4v9S5vrOaoqpwB/pn5Gs7+TnCMtMXvo2+HnfH3NOtlYatqRkN4JJHmtffF807KNQ0
	H0j5asoJ+oa6s59lazQu9r52rD1fCWI5aaYvGIzIW10EkW8SPRhJTOUQe7/MPqNWUADNSy3f4i97s
	u2K/xaZfPcWwYAiCPPJkAA8E30ndqOOSlcMiMsWG+U7lFQiDHxL3WoRV7KAV3iL1GdhYgPDJaXKat
	W35C2l3EVZ4AxWgKe1/VkobhPgAy8fvXZ5kI6/tklBostMgFQ4v9d+Wnoo/pn69Q==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiI2c-0000000F26L-1VBs;
	Mon, 28 Dec 2026 22:14:02 +0100
Message-ID: <52c65ad670d16fac6f14bea8fbe2dfe8c4ef1f81.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: nl80211: handle CIP in connect path
From: Johannes Berg <johannes@sipsolutions.net>
To: Jay Shukla <jay.shukla@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, benjamin.berg@intel.com
Date: Mon, 28 Dec 2026 22:14:00 +0100
In-Reply-To: <20261215-b4-cip-connect-v1-1-d2e5043f03eb@oss.qualcomm.com>
References: <20261215-b4-cip-connect-v1-1-d2e5043f03eb@oss.qualcomm.com>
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

On Tue, 2026-12-15 at 16:37 +0530, Jay Shukla wrote:
> Commit 3191dfbf0779 ("wifi: cfg80211: add Control Integrity Protocol
> (CIP) APIs") added NL80211_ATTR_ASSOC_CIP for NL80211_CMD_ASSOCIATE, but
> nl80211_connect() does not handle the attribute. As a result, userspace
> cannot request CIP through the normal connect path: cfg80211 leaves
> ASSOC_REQ_CIP clear, and the driver does not receive the request.
>=20

*shrug*. there isn't going to be any driver that needs it.

pw-bot: cr
