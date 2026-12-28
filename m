Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479747;
	b=Q1Rftj4EzXwOwv78FCKbjytCzA1uXyNFLx4QYpOjqI1KOrRUC0Qv6DfcWa8VeuNsyHLS
	 bc3dP/fCScNWtTRR+NvwGbtJPHYmT+avIKAzuN+Rp/FyttVYG3Ibc7yboTETE7lubcUkZ
	 iIfSLkG9SQ3llYBocq/rjKAA1geBc2LViPD6xwQZdweqEgwBWn6W9HqpY5BIjFmTeSA0g
	 0Metywgn6XXtfH0lr6o/RH242US3PHkjnfue2sHIwHMrFBmLkz7Fm+BgD+XmfZniDK77V
	 3N1JJ+Ehle947ReP22AnE6OI7FqaAtyy2vGf9b/f8B34gw/Eceae7U6e42X7vMFIzlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479747;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=lyVt8uKLmieCQTiNiQM6lPzcyqGw8FnSVC5NuWUtkjE=;
	b=cu8Sr454BpSNRM8vK1+KlCU/02ocDJ/VGpG2bsfTDRdCjHx1GTid8YpAqM0oyl/dsbdL
	 6PEIevZsGRpzcoc64SFTNkQUb+irRHnPGW1OwL3ruew/9K/HDPIM+BEh67wL53uFOelPo
	 BXx68a5bEJev0I78KH7dcere9neg3NItqeO0/6xIzg26OHpvvlckj/pEktuWY8rtQOeeD
	 tTsNr5qzn49tTIy/CYS7rQrDa14N60YkGv4q2HvL1/ccTfGGv78EEv4mphO2N44oIydIe
	 gWnAMMlesOQgYVQzf01SDltQl1D0KdecswFjon99Ze2lA1oDW3UGVT/U69eyecPgoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=JGy6JCJV;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EC2606A682
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=JGy6JCJV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=lyVt8uKLmieCQTiNiQM6lPzcyqGw8FnSVC5NuWUtkjE=;
	t=1798479747; x=1799689347; b=JGy6JCJV05S2PdfMqZ0afqoj0ShML7ethz2InArG6ihKkd2
	2WrJCUOM6wyJfkWperhQTy4i5qNFCjHUeuKFka/KqFB22JOBefmPPY1QAvDQeuF3Fa3MQ8jlcMOMC
	ARkBlBF/kbAdnKrd0Qrz3Ko0ubWimjAqRxOx73N1B/WW+RyId+Wl6pyf58wRYBl2kKhgGQiRnop3P
	wOdY+AsGGrebjDzzAuWMq53/6Rfdd2/XQhbTlWeOndYekv6gRZMBEI58zQ08Qz7qntDAUqV+iyWVq
	BVTMk7/h8VgbyJonhgw0gJ/iLloztG7Uve+GB/ouU2Ned7r+ufmMQ3kKYOyQ7zzA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiEjp-0000000DUkE-0Dg0;
	Mon, 28 Dec 2026 18:42:25 +0100
Message-ID: <4b83e88ca9951c4cebe6d022fbe8ce4973b62001.camel@sipsolutions.net>
Subject: Re: [PATCH wireless] wifi: mac80211: do not complete association
 while interface is going down
From: Johannes Berg <johannes@sipsolutions.net>
To: Zong Cao <zong.carry@gmail.com>
Cc: linux-wireless@vger.kernel.org
Date: Mon, 28 Dec 2026 18:42:24 +0100
In-Reply-To: <20261226002015.3608893-1-zong.carry@gmail.com>
References: <20261226002015.3608893-1-zong.carry@gmail.com>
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

On Sat, 2026-12-26 at 08:20 +0800, Zong Cao wrote:
> When a managed interface is brought down (e.g. via dev_close() /
> __dev_close_many()), cfg80211's NETDEV_GOING_DOWN notifier sets
> wdev->is_running =3D false, then calls cfg80211_leave() and
> cfg80211_remove_links(), each under a separate wiphy mutex section.
> The mutex is not held between the notifier and ndo_stop()
> (ieee80211_stop() -> ieee80211_do_stop()).
>=20
> If an association is still in progress (ifmgd->assoc_data !=3D NULL,
> wdev->connected =3D=3D false), cfg80211_leave() -> cfg80211_mlme_down()
> returns without disconnecting, and SDATA_STATE_RUNNING remains set until
> ieee80211_do_stop() acquires the wiphy mutex.  In the unlocked window
> between NETDEV_GOING_DOWN and ieee80211_do_stop(), ieee80211_iface_work()
> can process a received Association Response via
> ieee80211_rx_mgmt_assoc_resp(), call ieee80211_assoc_success(), insert
> the AP station, assign link channel contexts, set sdata->vif.valid_links
> and ifmgd->associated =3D true, and report the connection to cfg80211 eve=
n
> though the interface is already going down.
>=20
> When ieee80211_do_stop() runs immediately afterward, ieee80211_mgd_stop()
> only tears down pending auth_data/assoc_data and assumes cfg80211_leave()
> already disconnected any established association.  ieee80211_do_stop()
> then hits (observed on v7.4-rc5+ with mac80211_hwsim and no out-of-tree
> modules loaded):
>=20
>   [   84.792393] w0: associate with 02:00:00:00:57:10 (try 1/3)
>   [   84.792795] w0: RX AssocResp from 02:00:00:00:57:10 (capab=3D0x1 sta=
tus=3D0 aid=3D1)
>   [   84.792816] w0: [link 0] local address 9e:fc:36:42:da:87, AP link ad=
dress 02:00:00:00:57:11 (assoc)
>   [   84.792951] w0: associated
>   [   84.799592] WARNING: net/mac80211/iface.c:538 at ieee80211_do_stop+0=
x25f0/0x2cb0, CPU#0: guestd/1933
>   ...
>   [   84.837593]  ieee80211_stop+0x1b2/0x210
>   [   84.839261]  __dev_close_many+0x361/0x6c0
>   ...
>   [   84.894728] destroying interface with valid links 0x0001
>   [   84.894737] WARNING: net/mac80211/iface.c:565 at ieee80211_do_stop+0=
x257f/0x2cb0, CPU#0: guestd/1933
>=20
> and removes the interface from the driver while ifmgd->associated,
> valid_links, and channel contexts remain active, triggering subsequent
> driver-ops warnings (ieee80211_vif_cfg_change_notify,
> drv_unassign_vif_chanctx, drv_change_vif_links),
> _cfg80211_unregister_wdev warnings, and chanctx list corruption in
> ieee80211_free_chanctx().
>=20
> Since commit bf4911463318 ("wifi: cfg80211: track netdev running state
> under wiphy mutex"), wdev_running() reflects NETDEV_GOING_DOWN under the
> wiphy mutex.  Check wdev_running(&sdata->wdev) in
> ieee80211_rx_mgmt_assoc_resp() and ignore the response when the
> interface is no longer running, leaving the pending assoc_data to be
> cleaned up by ieee80211_mgd_stop() in ieee80211_do_stop().
>=20
> An earlier patch for the same race deauthenticated in
> ieee80211_mgd_stop() instead [1].  Ignoring the response avoids setting
> up the station, links, and channel contexts only to remove them again.
>=20
> [1] https://lore.kernel.org/r/20261101201251.1106968-1-kernel@cubiculum.n=
et
>=20
> Fixes: 95de817b9034 ("cfg80211: stop tracking authenticated state")
> Signed-off-by: Zong Cao <zong.carry@gmail.com>
> ---
>  net/mac80211/mlme.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
> index b5efc6ccc..aee4c64cf 100644
> --- a/net/mac80211/mlme.c
> +++ b/net/mac80211/mlme.c
> @@ -7240,7 +7240,7 @@ static void ieee80211_rx_mgmt_assoc_resp(struct iee=
e80211_sub_if_data *sdata,
> =20
>  	lockdep_assert_wiphy(sdata->local->hw.wiphy);
> =20
> -	if (!assoc_data)
> +	if (!assoc_data || !wdev_running(&sdata->wdev))
>  		return;

This fix doesn't make sense to me, why doesn't the assoc-data check
already prevent it?

pw-bot: cr
