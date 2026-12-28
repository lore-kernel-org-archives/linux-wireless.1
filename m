Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479575;
	b=1cFjX+5mSfCqhfSMagLIayfiC/SNyy6E3SW5HCjmBORfVDHxiekbq+wgCrjkfbkIBk7m
	 2rZppBGO6suvi813pKzLxnxra6iWa0hPemTAXeeYilWLmBnmm4OQz/ulViW6sZxky51yn
	 qvbwKYt40+VrI2+efofK6g42iMHO9izXhJbZv6cGEnAVkrG81hfV90SW7j/IKY8xyK00v
	 EQ7NCM0ukQJuI+5nH4G8/Z/Je5y/W33r8yqEP3SUoxDxEYDvzZrdxeW8OJBOApNJLYO/2
	 BACgnngA/kC1hVHxbDSGpYHSX/g5Gg5KoLAKuJtDIItEMhD9FKACYdKthA2TxDvJPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479575;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=Tu2lfqNBifY6O9ZBCtUWHTJVJtEnmrbQcaN3+JkZwTY=;
	b=k/t29jQASrHZ6K7bJdXSuTpcKGu18FCcAgY5ulQePZz9sW+Q7AEQkIFc6gH9o/GY/bI8
	 VFJ9tlcKz/rBwwVeYk7+KaLZqfrS925Yp2HzlVUJuDwG8HwDWUrWTscJwtx1rsDO2vb0y
	 59kNSvHP/S4N4q9avrnMqj3fAgMj8cAoAJndB0CrU7Xz5d65nHglX1CgKok90vJSim5B3
	 xfrEVF78JmGt3l4XqVwU3cSfmZ0/dM2It9//oWcLgMdI7EMghb69PGtTIUeKOpJnfpvuf
	 IXnOiLMb6LVJu4ckm/dI9OtacZVWqVDMUtPsW665TP4Lk91uoI7VJzWJM5Xi9fVn3Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=DR+vuhmt;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D5A606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=DR+vuhmt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=Tu2lfqNBifY6O9ZBCtUWHTJVJtEnmrbQcaN3+JkZwTY=;
	t=1798479574; x=1799689174; b=DR+vuhmtxlf0AivNUs8t85yW/Dl6jwh6Y8Porl1W6efolGp
	bPFpvGpcCQSHwKlL/ZQFbqXoz9Z54av0az4vMXTC9mQtd8BrHIpeuCRCr9VnnTVzv1txDztNDqknb
	aufP7Eg4XbFspS6FFmm3hn7XydfwQPki2sKkT/tHlU+fwYJ7owcNULfZlOKbYm7cldPXlZcUt7xym
	Qh7fEvE6hV67IpaWeFZKZXwCvmX5MoALSqoq2b1pMZU24+EAYwNJ2aUBxvY/pNrlHwIJLn66JeAWS
	OFVrdzvkHhF2W0LhF3rorVNRaHVcjnOi8o1xfQxn6JWRRjTp24Z1vMZIlIYYxvtg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiEh1-0000000DUPq-35Em;
	Mon, 28 Dec 2026 18:39:31 +0100
Message-ID: <e41ea8ef1c44af4b9583a451d2677df74f36fc11.camel@sipsolutions.net>
Subject: Re: [PATCH wireless] wifi: mac80211: don't add interfaces while
 unregistering the hardware
From: Johannes Berg <johannes@sipsolutions.net>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: linux-wireless@vger.kernel.org
Date: Mon, 28 Dec 2026 18:39:31 +0100
In-Reply-To: <179602355921.3998312.3726184549033788769@skku.edu>
References: <179602355921.3998312.3726184549033788769@skku.edu>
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

On Mon, 2026-11-30 at 16:29 +0900, Kyuwon Cho wrote:
> ieee80211_unregister_hw() removes the interfaces and drops the RTNL
> long before wiphy_unregister() marks the wiphy unregistered. In
> between, NL80211_CMD_NEW_INTERFACE still finds the wiphy, and
> ieee80211_add_iface() adds a new interface. wiphy_unregister() then
> warns that the wdev list is not empty, and the netdev outlives the
> wiphy, which the driver frees right after. Closing the netdev later
> uses the freed wiphy:
>=20
>   WARNING: net/wireless/core.c:1383 at wiphy_unregister+0xa69/0xca0
>   ...
>   BUG: KASAN: use-after-free in __mutex_lock
>   Read of size 8
>   Call Trace:
>    __mutex_lock (kernel/locking/mutex.c:625 kernel/locking/mutex.c:821)
>    cfg80211_netdev_notifier_call (include/net/cfg80211.h:6989 net/wireles=
s/core.c:1832)
>    notifier_call_chain (kernel/notifier.c:86)
>    unregister_netdevice_many_notify (net/core/dev.c:2353 net/core/dev.c:2=
367 net/core/dev.c:12776)
>    default_device_exit_batch (net/core/dev.c:12847 net/core/dev.c:13570)
>    ops_undo_list (net/core/net_namespace.c:206 net/core/net_namespace.c:2=
53)
>    cleanup_net (net/core/net_namespace.c:713)
>=20
> If the new interface is up already, wiphy_unregister() instead waits for
> it with the wiphy mutex taken inside wait_event() and warns "do not call
> blocking ops when !TASK_RUNNING".
>=20
> With mac80211_hwsim, a user in its own user and network namespace gets
> there by adding an interface while it deletes a radio.
>=20
> ieee80211_unregister_hw() frees the TX flows with
> ieee80211_txq_teardown_flows() right after removing the interfaces,
> under the same RTNL hold, and an interface added later would use the
> freed flows. Refuse new interfaces once the flows are gone.



> +++ b/net/mac80211/cfg.c
> @@ -227,6 +227,10 @@ static struct wireless_dev *ieee80211_add_iface(stru=
ct wiphy *wiphy,
>  	struct ieee80211_sub_if_data *sdata;
>  	int err;
> =20
> +	/* the hardware is being unregistered and the TX flows are freed */
> +	if (!local->cvars)

This is something stupid only an LLM could come up with. Find a better
fix.

pw-bot: cr
