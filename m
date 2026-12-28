Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491788;
	b=nJ0T1OYVZhQwyyxkles53yG/rvA5Uhmq/g5qC+iDzuDGlD2kNXtkxaJubvySF9fZ8jnM
	 QESr+AIJIga7tdtkws2IuPTz5ql0Y7JgtTzdeiHYWQALBddOijIui00eAbLsEipDZCB+N
	 Sctlq2wT+xFcPNWnvzmUvtZ/raJxvvb6zwmXNmsM+m5s9BEk90ow8qW4bbrIv1LqoOG/d
	 X15tipkNZU8r9PgkhuGj6lVZBFSusfjMUm9tiMS59TaxpAEP22mDaE7GxSvC2J3N79Nl/
	 x836yVms7EhYJGPH2xKn4fck5i1BdpKfYLhVQ/lAJOs847KO2pBWkhrqajYR2IiIRSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491788;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=6lHxB6oYX0x19NoCiSYRrn6J7/tgF/Ua5LGiG+Iit9o=;
	b=cnWPrwWj2NY7rUXVTPaEuECLU5Zs018l7atA2v87Ymqc5615xq+StIHM7AtmdHAPVedo
	 8EiVdfqAGUmNie/j39/AlRxn2rMSGe5ain7oYxe+dbMJj3Jzy9wvy5i+H49oTd+xnv4fw
	 8PblUyVbGpyOyKaXX8HtITAgJb0zMD1CgOaTe0+BIckZ0TAj6SUotbQhiCouijMKPA91Y
	 JEHJ6K/GvN5EWLDln/BZ6dBtGvieg41UCfpItXk03agU7GaT+84eaZLkQEJ5ekfGLib3H
	 G+DJCWFd2DhmZNXhw+d5zcHCggwTK8d4tr0Tp+QXKvXTXFsxD+EZxKeYrIbTFXyazSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b="ua/LQwqL";
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A814606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=ua/LQwqL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=6lHxB6oYX0x19NoCiSYRrn6J7/tgF/Ua5LGiG+Iit9o=;
	t=1798491787; x=1799701387; b=ua/LQwqLwXgp8LiKoBj7IWR4VO5rC6jXM5CzgDZrVdYbiGr
	M/+Epq5k42sjdY5aR8oeedFVquEF6bOmVigV3aTeeVOkQIdwnRAJ/xqaJtKEMptfRFvjY1oQhWBsq
	nvmqxh8xVffYnNb9Ftf+sYETdw/FD8t9ht1K/ca/fX52uUNRClY6/PtbnWPUU8XwfvUQI4DYSp1i8
	ZebF5RrrfCqCbm0bTgYNClXj/e7Wbk0p9nc5xM7WenKNKQylkkSDSAXMd5mkwgxgdYnIaI9boJ5jU
	HTJyB6EqbK3qR2eNyMKYRCgiyjrLt/itcN4a/8FVVBDLntkDX7phhgOQ94F5lLbg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiHs0-0000000Etta-1U4n;
	Mon, 28 Dec 2026 22:03:04 +0100
Message-ID: <9bad9fad17a758c04b914d478a8685086cfe94af.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v4] wifi: mac80211: change the monitor
 channel in place under chanctx emulation
From: Johannes Berg <johannes@sipsolutions.net>
To: Nerijus =?UTF-8?Q?Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
Cc: linux-wireless@vger.kernel.org
Date: Mon, 28 Dec 2026 22:03:03 +0100
In-Reply-To: <20261216224559.1079327-1-nerijus.bendziunas@gmail.com> (sfid-20261216_234607_178277_9FB44154)
References: <20261216224559.1079327-1-nerijus.bendziunas@gmail.com>
	 (sfid-20261216_234607_178277_9FB44154)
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

On Thu, 2026-12-17 at 00:45 +0200, Nerijus Bend=C5=BEi=C5=ABnas wrote:
>=20
> +int ieee80211_link_retune_chanctx(struct ieee80211_link_data *link,
> +				  const struct ieee80211_chan_req *chanreq)
> +{
> +	struct ieee80211_local *local =3D link->sdata->local;
> +	struct ieee80211_chanctx_user_iter iter;
> +	struct ieee80211_chanctx *old_ctx, *new_ctx;
> +	int ret;
> +
> +	lockdep_assert_wiphy(local->hw.wiphy);
> +
> +	if (!local->emulate_chanctx)
> +		return 1;
> +
> +	old_ctx =3D ieee80211_link_get_chanctx(link);
> +	if (!old_ctx)
> +		return 1;
> +
> +	if (old_ctx->replace_state !=3D IEEE80211_CHANCTX_REPLACE_NONE ||
> +	    old_ctx->will_be_used)
> +		return 1;
> +
> +	for_each_chanctx_user_all(local, old_ctx, &iter) {
> +		if (iter.link !=3D link || iter.reserved)
> +			return 1;
> +	}
> +
> +	new_ctx =3D ieee80211_alloc_chanctx(local, chanreq, old_ctx->mode,
> +					  old_ctx->conf.radio_idx);
> +	if (!new_ctx)
> +		return -ENOMEM;
> +
> +	new_ctx->conf.rx_chains_static =3D old_ctx->conf.rx_chains_static;
> +	new_ctx->conf.rx_chains_dynamic =3D old_ctx->conf.rx_chains_dynamic;
> +
> +	ret =3D drv_add_chanctx(local, new_ctx);
> +	if (ret) {
> +		kfree(new_ctx);
> +		return ret;
> +	}
>=20

This looks completely stupid. I can understand why it works with the
"emulate" check, but it's abusing all the APIs. If you don't understand
it and have to rely on an LLM, just don't do it.

pw-bot: cr
