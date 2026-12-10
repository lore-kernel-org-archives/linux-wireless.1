Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926151;
	b=uHlEkWzD4pfakCyP9T15r7VCopN/I69yVCGy4Ny5WcwbwTzLQj30R81+HKdFGkERLaJl
	 WZXcdnAdG2qfL2zRBiUXmhRkNQByo/QHHqk0IxmDjqSn9pp4Xtjmj/Bj6/sg6j7RV6Qrm
	 jkqWeDYbqIxRz0lweOYwOUqJpZvEu55UVmb6RA0yqGD1OqGm+yu7RtkVr39fpS5caBYVV
	 AUnlWv+D+NuuyRR5Oyu4cYL/RiK74Vl0KtuhZ2+k6xd4EY6sOV9/ov1NdBPGY/v1qtKLM
	 al9PONMrAgIU6wrV220UlUXsztcH2REUjszzf4i+pxhgM9XTjtyHI2zinYqDA6OKeNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926151;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=G+Z0iHfiJu+MAtFvnISAVnGLgO9+05yJjOFVVFXdshc=;
	b=zHoIV1Wluo014AI5h8d6jDWyGOMjNp6LV3NuQ0XFpFmPnsv0DI+pxEl1nFFYmU0KMRTj
	 Cs0Pqb8pI3TDNdhOl5d9KHyyYN0htzq39ouavpWtH+mKf3HCY9AoFLM83GxZD3Di9C4r0
	 rdY+U81lAJ5K5IEdxQzUJyoBDXmOFkJlFTMRtlSZNUlPZkd3KTYe/ChquCK1cyAzK+DQQ
	 Xzl0CA0dA4ggv39RFy23estcYvpIhsoTdUPghnnhFbDf4XeCIfqUiQkBNmQxJcwGZ8O4j
	 QaqKlD2nie8Xgg8Z77QKAM4wQkgYGyF5SlibZmitRkVwA0GPF8cm3wm0ijYMQWAAtxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=g9IZsOHX;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA32606A6B2
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 18:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=g9IZsOHX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=G+Z0iHfiJu+MAtFvnISAVnGLgO9+05yJjOFVVFXdshc=;
	t=1796926150; x=1798135750; b=g9IZsOHXtTl9QiahNIOrGzSBaWWQR1rJ5BoPe0NOBMH4cQo
	IetzJVyGpvyUZ9ccTtlDQR2sCO76aKxxui2F5z66hcuSyvO31vkAcYjKCYIaFm126g+7Cju1BgWqN
	xyhqoDX0y0nXh7CPWhnnkAm5tc87Vns6iIvc2hROcVRhF28h0/zTzt30jZpVV0Ue3385cAG7uz6BU
	rGrBCcH9BtBVztA5ezjZedVGtINvLyou+iDmrV58BR78CE0B2ZvvfB9QwiXgj74Vs3XtucKPJfIXw
	Oas0fCtGSy8hYF+wN1O1wPnID+6cOyPcu9EAePSctsl32h0HBU5OxcpKC+LTT5ag==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xbiZn-0000000Haqw-0UGM;
	Thu, 10 Dec 2026 19:09:07 +0100
Message-ID: <38e25368629d3c4b39f4497bf9db260627648d04.camel@sipsolutions.net>
Subject: Re: [PATCH] wifi: wext: use IS_ENABLED(CONFIG_CFG80211) in
 wireless_dev_seq_show()
From: Johannes Berg <johannes@sipsolutions.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-wireless@vger.kernel.org
Date: Thu, 10 Dec 2026 10:09:02 -0800
In-Reply-To: <179635138474.74470.4467800234628338426@163.com>
References: <179635138474.74470.4467800234628338426@163.com>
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

On Fri, 2026-12-04 at 10:29 +0800, Pengpeng Hou wrote:
> The wireless proc iterator can identify a cfg80211 device through
> ieee80211_ptr when cfg80211 is modular. Its built-in-only guard
> nevertheless omits interfaces without ordinary wireless statistics.
>=20
> Use IS_ENABLED so such an interface can still be listed with zero
> statistics. No call to the cfg80211 module is needed here.
>=20
> The issue was found by our static-analysis tool and manually reviewed.

It's a good thing if wext is broken. Not taking this.

johannes
--=20
pw-bot: reject
