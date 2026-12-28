Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494943;
	b=ykwnvb/XigeUHDixs9eQCISw+GwEoFotprAfI5rHJsRzl7+FwuAGQ46STYmEzJH6IHCk
	 HR9gsS2KvdrbwCvumFCSVXdzEBLLCOoMYguxqZnJ3SPNUborIIKkzop+zLFzCGNVKoHL6
	 cj2uExPZ9I4dasB7yWYyNi2UpdZvOzR+ue0VvkAOYgeihznsMNWxhGWx7iEy5h+RfbC7L
	 ywjgWmjR4iedfG0Forc3OR+SCvQXwPxVppH6aIO1ootMNUezMNxbchT5Kw1wNRhUbLv4m
	 FuA3Gua548am1lb4bgKqNt0bpW4GQxmznRQ7TQffbGWakAxqe6MzSH++FC0cxdQBHVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494943;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=XXBjkrsm7Goej5tjDXwOro0e5/54t4PXwEO+uyKH7HY=;
	b=I5dvnuKTwBcteBrIA9KQc/MiAfTJholB5kvcVShUXVnMQMfxczSciG8zAjihqXZgchwv
	 4FlLK4pDxQVvb9QBRiBntWq7KP83jArZ8egPM7JH/MlsEYRs0ep53kbiie4w/rYTTZ9Pu
	 aGua1MxhGwS7q92zjj+p9wVji0ieERRzrP3s/UOzJNe5wFljYjkgOu0m7+mq0ga2snbxP
	 4D+zI1S8f4k3JW0SbtnFrmuYx67BNdoObrOuNXD+GC4R1xPduWlKsHEDGEBtYu4clSdYo
	 SyWlX2+IY+tnyTA3PoLZwt35rZR0GRNEkH5WfHceni/AZnjzdWBLKpifyXiN4S8kTIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=qlZUKqvn;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7015A606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=qlZUKqvn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=XXBjkrsm7Goej5tjDXwOro0e5/54t4PXwEO+uyKH7HY=;
	t=1798494943; x=1799704543; b=qlZUKqvnPXoi/rbAkYFYnpx8cvn2teadyUMiOixO6Q/tjSD
	/wf1mBofOWxYxcdsdEiLziJEuKm1+H6RxcQsOxcXcwmO/fxHKrZ9kifzOQrOdTJIyPA8uxnoF3yQ3
	VuHwc4py9vVhJCN2RQl16Cm50GikbUYK703DVy923wCP0m/rI63wxIHaVvKC7RLPrKXync7YSyuS4
	eCW4fysBuRsSaDxljPB71OknkyM8uC56Q/0nznd7TB0qh/SKM6lHzOIWh3X/iMPIFudZH36NUUN7F
	vdJmW7HD1DDvJ27mjJb/hvx6JFuiNCuyWp0NeLL65GtyE5cs0iXGUCq3+AnQ+XXw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiIgt-0000000FMJ3-1V7U;
	Mon, 28 Dec 2026 22:55:39 +0100
Message-ID: <a1e0b86dd6713d9ca234ca811f3274463b2eb92a.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 00/21] wifi: cfg80211/nl80211: add NAN
 offload support
From: Johannes Berg <johannes@sipsolutions.net>
To: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com, 
	vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Date: Mon, 28 Dec 2026 22:55:38 +0100
In-Reply-To: <20261130165108.3137042-1-shivani.baranwal@oss.qualcomm.com>
References: <20261130165108.3137042-1-shivani.baranwal@oss.qualcomm.com>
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

On Mon, 2026-11-30 at 22:20 +0530, Shivani Baranwal wrote:
>=20
>  12 files changed, 2749 insertions(+), 55 deletions(-)

That really is alltogether too much code for no user that will manifest
in the tree any time soon...

pw-bot: rejected
