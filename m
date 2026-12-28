Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473303;
	b=V4Jo+MIIUh1Xgkheb/qVqyHN6odrVCZRYZG5L4Wf8Lx3dptRHpVqccyQ6w0WPmi1a8sd
	 uFP6UJZuyfJBHrJmJ7fsCIzipJLbilMULE7j6Z/IjIcmXN7MB+HSewOINlPJ981UjZQOD
	 rmfyf3RF2jOLRrpQkck3e3ruJ5T8nr0yf692Z4jv6fNnKqesYzvx5B31CU0pn0vVsgSNz
	 hGw1wojl/3/y1xUNKDAgbqOWrJvFMMVyIdR9i/65rSqhdprBRYiDz6jQZLdd0RfqEh+nI
	 XNp+ZfJlKxlQIJBrz7dOeD5X8bMmFupK1OlYiLkn68emI1VbHawK1PJUfgqgmQ5yg4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473303;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=sWR5KVyiRaxu3+U6NKH+fd9e7+RCHcaYuTjn/kg7vgI=;
	b=j3T+9iPqSTyg5PJV0MHYe4UT0ol4XygCFntDPci7IotkUd+h36PjLjzx4OO7yHiwyOje
	 CMkWitZfzLrQdkX1YPcypevJ03emscU927IUk5fmMj28OPbA1oaESv7oUlpPkTWVyRfa7
	 hVffae6Ril8fbiydEmEyWx6T9b2OlOAd/RTO2VtqbBhqcS1hbUkTxcV7A/B5oQur5ojzQ
	 dTfsVPfZztGNU+WsApRKUKPZZpJuVsxW+f8jC23vjSw9QLQAA5eOhtEAXTQUT0gSAfTep
	 GFR5Aie3QRAgsjqbawt1v8SX4HpAu+ogbTprHA3n4wueXTvkg6xRTELVDIFsO0I5zwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=uxa04v6t;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090B9606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 15:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=uxa04v6t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=sWR5KVyiRaxu3+U6NKH+fd9e7+RCHcaYuTjn/kg7vgI=;
	t=1798473302; x=1799682902; b=uxa04v6tmZE0JDI4uPe0HRlAzKY17XfmGZuUf1fFWQeufdI
	bbM3mopXh0jVTfjbVSJ+7JGavsbojP7TuCQOrLYGCtG8Rq2NuId1TBSvB3L3blc3e5sYw/CKvP6jn
	y+n/TVpqipCuZFqe/nfPLO9ONN1x6w4rJ/c/3XGNibSrRzrrfRjxCbGleeoS7sLq00A7trjvwsYBB
	o8Azn+sBodR8L/CSx7ekRN8VxaeiiI61O5/c4q6sHJFs8YdY7mgnvPEouS6/uuI5Q4V+Bk01yku0S
	wh4d5H+Y1Rb9Q5IU/aAwcvk23INiPK6oTnY3VzcJx0xrs6/5bXOz1c2Gvg/mOXhw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiD3s-0000000DM2f-0nSD;
	Mon, 28 Dec 2026 16:55:00 +0100
Message-ID: <aff8f2fb590525f1cc0d5a8740745df3dd66a6ea.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: cfg80211: keep the DFS state when a
 self-managed wiphy applies its domain again
From: Johannes Berg <johannes@sipsolutions.net>
To: Stanislaw Pal <kuncy7@gmail.com>
Cc: linux-wireless@vger.kernel.org, Louis Komiwes <louis.komiwes@viarezo.fr>
Date: Mon, 28 Dec 2026 16:54:59 +0100
In-Reply-To: <20261201160729.44058-1-kuncy7@gmail.com>
References: <20261201160729.44058-1-kuncy7@gmail.com>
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

On Tue, 2026-12-01 at 17:07 +0100, Stanislaw Pal wrote:
> A self-managed wiphy applies its regulatory domain again whenever the

[bla bla bla]

Go and write a readable commit message.

pw-bot: cr
