Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479799;
	b=UmKXF6pIsYyyJic9/ofAl7D9Oeims7ag3UZSVlg+XH2H3uqtwb+aXdf2JpjW5ywGYUDs
	 8A169z/DYDxx95VgU0bJm9EdScgxJR/Eb3xd/hZmpD8YRfNQO8Q4CAfMSTX5DE6Y3gizT
	 NiGAhDWh37CQaAikQIAWKFmfFvmeHoFwFKyC2BE+wL9aMesVHs0p+b24zxxbpyhnrRuT4
	 25ME+SVM9d+7XFqSL8Na1d9ugNEiJzEyqxf/WsTv/uJcSLBQg3K8xwZD1Gs0JU1Y3+Iy3
	 5+c+lfrK7Ymng8MrYDVLmNa9qQnAOmOoxfN7bx8hYAUiEsH7qhPpIHCk6qJR1NJkh6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479799;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=mFBmmj04Nzi97QcRaj530QF+9lwO5EgEDR4C0W12Nx4=;
	b=I7mjDL3C9+Ox5qjqn6qxOEdMXSYOF+xwkbe5cxGxwKSjZamvZG8b9bJEeNcz+cKn4KGm
	 UWgWEOOViacCx5UYBgiv6IJoJ2t009St4QVMKx1faWtqk8DHDGtLd7D4dsf6LySfIORuj
	 87+z0iiv7AIzf4J1If29Tk7HEzVqih1CFqqJc2wjYqEV48T5IwC0S71qV3Pnoh4sDCd93
	 b0gkPAox2svbWJN6fmQdWrP1v1+wisC9obRR4eMfe+zYO6sTL7VpbGEKcXvktRsSPc6CH
	 uu7yEQuPt3dtrx9CCEzHskUynV7V6M7vJ0B5iFYVXe77WYU63hIWfq0Z4Q8z3K8Zncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=m9EvSdZT;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF67606A682
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=m9EvSdZT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=mFBmmj04Nzi97QcRaj530QF+9lwO5EgEDR4C0W12Nx4=;
	t=1798479798; x=1799689398; b=m9EvSdZTJkqGQ/J0vloIcsewATFsRvjYUaGfhFUMbXm3Y/N
	2F1FHlb0taRPKrw/qfWLs51D0k2kXwr7ZaViBA47MH/CgpHw54fxgzlpsiFNyq+W06Gv+tNE9L5cD
	3tZA86p5yxdLasDRFp7TH3lJHKFAj3acJGSrYYYoXb4IJy6xpQ+2xnUj9YXRJSQvEuPM1GEz4ZWHA
	9COMV6CSHXAdus2he2MOJ0vcbXhjMvfpAw8wUWkp9YFbxjW7lOSHNA0hi+4t8K6s6JLq2WM7jmsCs
	R/9fQsngg2dkTZGOQ/Epz3FqT20U01AAJGCX8Rq+SZCfQKDsZGHuaakqRem8J54w==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiEke-0000000DUpz-3ea7;
	Mon, 28 Dec 2026 18:43:17 +0100
Message-ID: <a9293bb116f38c29c94417850b1bb8fc5adc53d7.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: cfg80211: honour user and country
 element hints in DFS checks
From: Johannes Berg <johannes@sipsolutions.net>
To: =?UTF-8?Q?Old=C5=99ich_Jedli=C4=8Dka?= <oldium.pro@gmail.com>
Cc: linux-wireless@vger.kernel.org
Date: Mon, 28 Dec 2026 18:43:16 +0100
In-Reply-To: <20261226201711.584-1-oldium.pro@gmail.com>
References: <20261226201711.584-1-oldium.pro@gmail.com>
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

On Sat, 2026-12-26 at 21:17 +0100, Old=C5=99ich Jedli=C4=8Dka wrote:
> The flags REGULATORY_WIPHY_SELF_MANAGED, REGULATORY_STRICT_REG and
> REGULATORY_CUSTOM_REG keep the limits of the driver's regulatory domain i=
n
> force. If a driver sets none of these flags, a user or country element hi=
nt
> ends these limits: the channels of the wiphy then follow the global
> regdomain.

Too much LLM bla bla in the commit message and comments.

pw-bot: cr
