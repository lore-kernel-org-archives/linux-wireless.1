Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474871;
	b=uLFGMhTO2g7nLdM4a5TspYVTatVxmG+YhjllglhurhKHAtxtwqyrBzOy85welU+d4C4n
	 kstGzGDWDnLILCEncgrEykaw4jVpJMKjyRgtV7oiHnHjxzZr7VGLvarb8tOYEx72mIPXz
	 BXogup3WgfnFS9U2wY+Qn89QvDQO8NtTHpJbU7TdX5WiQSbhkrdS7lZEl4loMVr27EDDJ
	 GcvZ+2uuINwy3zoj6+FxhmxhRH0KPIqv1rPJLeOY1gx5pmadv7FrUYZvJn0Ls88UeLJYg
	 FhoenO89V+9PUPXF1+4OcQjqQlVo08zRNKDNYa17VtuCLLLWRAmSER4GS2Kmge5m3JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474871;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=b5F8OpcsjzWRqMiphm8EtBUfpeoEkE8qp5xeuoltZzc=;
	b=EGPFlOd6ZcdkuViJjS4CLf9Q3I1oQBljgPzL3E3VDuY0e86ExINGv8la7Ol09kgkpzQ/
	 vYWaICTI0MjDhARqAWsWMftv3lDljFodzqOn/o3PVRklygieo0Mk+Znr95QrUSewx/CN7
	 Y/qdOxt/atij0UBBW8ZVvtiCQ/RTjTtpgAc1K8/oKYIrV0hguIvlB+ilaZHZ7eeYWh7JV
	 Yec2M9BpKQibcGX27Vf3DprUq7pHEZEZzzieAa6RtrQFfUy8RjsgTU/kcfDjTOKzQiDQv
	 To3jeTVAEvix3xq07rMjcog6ezrRLu8y6AS9BECUku68YbNVr1m1fmUG61Rq686+RtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=icTxpkUO;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D24606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 16:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=icTxpkUO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=b5F8OpcsjzWRqMiphm8EtBUfpeoEkE8qp5xeuoltZzc=;
	t=1798474870; x=1799684470; b=icTxpkUOuhTK6TbkIWqXYei8z29OgDsdlzs2FxoDZdlro/t
	q40/v9jdAzlvtqpWAOZRYQD8uKsilAxWDILysiI4Ov1HxvDKpdj2m6YVRFBfSYdYfVKYrUCcJUs+f
	62R3KrzYMQaM3hh+POfXtV7z8n3DnYzkXKxaUYMd4LShgnRFD6FyFLeh/COlFoWx+F340lIj/q6Mn
	TEeaV+LwTwwjmiFoyODWUEDRx0KFPOHOUR/wqBX0gBwXf3xfTHzUHTLCJWSZL9E1nepoP8AHJzYpY
	+0vlfmWOZ1WjJMwDQ9edKz6m6yRpW4E0HddaFB3hIiKO/QvOH8+jZO2ZXWybhHSw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiDTA-0000000DNTO-2rdi;
	Mon, 28 Dec 2026 17:21:08 +0100
Message-ID: <19e9eea6f41d5efc440704eaa06fd9cc5686f67b.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: mac80211: mesh: notify driver of
 peer capability changes
From: Johannes Berg <johannes@sipsolutions.net>
To: Florian Maurer <fmaurer@disroot.org>
Cc: linux-wireless@vger.kernel.org, Simon Schippers
	 <simon.schippers@tu-dortmund.de>
Date: Mon, 28 Dec 2026 17:21:07 +0100
In-Reply-To: <20261101130636.1867958-1-fmaurer@disroot.org>
References: <20261101130636.1867958-1-fmaurer@disroot.org>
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

On Sun, 2026-11-01 at 13:06 +0000, Florian Maurer wrote:
> mesh_sta_info_init() updates the supported rates and HT/VHT/HE/EHT
> capabilities of a mesh peer whenever it (re)joins, e.g. after it left
> and joined again with a different channel width or HT mode while its
> station entry was kept. The changes are only propagated through
> rate_control_rate_update() if WLAN_STA_RATE_CONTROL is set.
>=20
> That flag is set by rate_control_rate_init() only when a software rate
> control algorithm is in use. With hardware rate control
> (IEEE80211_HW_HAS_RATE_CONTROL, e.g. ath10k, ath11k) it is never set,
> so every call ends up in rate_control_rate_init(), which returns early
> without software rate control, and the driver is never told about the
> new capabilities. The firmware then keeps using the rates from the
> initial peer setup, e.g. legacy rates when the peer was first seen
> without HT, until the station is removed.
>=20
> With hardware rate control, tell the driver about changes of a station
> that is already uploaded via drv_link_sta_rc_update(), the same way
> IBSS does in ieee80211_update_sta_info(): report them as
> IEEE80211_RC_SUPP_RATES_CHANGED, plus IEEE80211_RC_NSS_CHANGED if
> rx_nss changed, so that the driver sets up the rates of the peer
> again. Also detect changed VHT/HE/EHT capabilities and rx_nss, which
> were not reported at all so far. The callback must be atomic, so
> calling it under plink_lock is fine. A pure bandwidth change on a
> rejoin, e.g. HT20 -> HT40+, is then also reported to the driver, as
> IEEE80211_RC_BW_CHANGED | IEEE80211_RC_SUPP_RATES_CHANGED.
>=20
> Keep the existing behaviour for software rate control, apart from now
> also getting IEEE80211_RC_SUPP_RATES_CHANGED for VHT/HE/EHT changes and
> IEEE80211_RC_NSS_CHANGED for rx_nss changes.

I don't think this is right at all, the spec doesn't really say you can
change your capabilities, and later versions make it - at least on the
AP side - clearer that you cannot (by providing explicit methods of
changing them). The code is also kinda bad, and drivers generally don't
expect these changes - so this will probably not work in general.

(And as usual with LLMs you need to clean up code, and especially commit
messages and comments.)

I think you should reconsider the approach here and remove the station
entirely.

johannes

pw-bot: cr
