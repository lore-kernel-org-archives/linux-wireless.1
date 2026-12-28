Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488366;
	b=hMa+yVbZiFAgXXcrpbxLFxxxQlJxVyEhKiPQhFUPmbKQejQaqb7jgERw2Vv7egNa6B/W
	 545rc96L1JNJrLjfsJB9gL+Eo8TdZYztncKZ4UqI19qiZx5fIOXqtcYyisBn4eGi+bf5M
	 w7EtuspK9HajXtsE1sZrp+Fa7x3wUpkR0U37vVKB3/ifytiOYkrYRPWdlcXJLdu7lCzd9
	 Dogwxwx6rYbJ22uwtw5R/25/QPkRztdbwFUbPUMXY7rY9rVHZR3cYQhDlwcBt/KQ0Ims1
	 AO+92TddfwgaEj/znIMpPgBx50Dcpwonoa5xClzuPIlFZFUeKqGZMdgdUX/IirOlWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488366;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=p93KHUizl+rG3faIcW4cxEPCy3bNRnqWqSEfvKDig3g=;
	b=QWz/4OWceVZ5kLKgcHbaPbcSynC9QxM5/T1eZ4LEMqqgKYwtWWbEskDG5snPCvWFvc6M
	 XilW6uG8k6XW9GVSGGW5e5RAllmInzcBM7bjSwxLRMfw+NGprke4kjz/H+6R+T5IkZqrB
	 vKDTIJL8ZLUSeA9V/m/FXlvGKACLxGa8ehUEHh2P8LmFjFZ3QmLevKuDh38lD2uYC1Rhw
	 doQcrKZp5trh0QDqP0mLbA/z5o3cGAI/gSciXtEeFKz1IrXtco/lfAgMH4sQu/0NC1m11
	 lVPTLBsR+o6/ti1lJEFxCiJFLlw8z2GafH9Yd96VaVXJwvKSRmYQo0GHzOQfkgxRHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=O2GMw4hn;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECC5606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 20:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=O2GMw4hn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=p93KHUizl+rG3faIcW4cxEPCy3bNRnqWqSEfvKDig3g=;
	t=1798488365; x=1799697965; b=O2GMw4hnx3DRUBqcOYbpC+YvBFzOqrrej6MdXhRxyzMBgS6
	+uHO+sE7W85K+h1v07f2YHJ4atjMIlYZ02W6IkSNV5VVPFXQmpuPsCH6WANzp2XOVIKR3Cd6HbXEv
	R2b5R9C4lFZV3IhH3SYz/flNUZmJc9J+nSBYUqy38sQe/vyBhi7ZaUO3cPN+KfP9cNdrEMWr6PV1H
	28+xKXKxXNpG05dZ2wWf0yhk5aOyhtUI0jAk56yT+95V79TVmFKB/0dHMT/i0bmj4k3SYwoMy35m0
	ibQuME9bw9fKbxXrUzHA3tlhPaR4CwMUjB0uVef4xabopV+y2LHaxnF8dnBIk9vA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiGyo-0000000EOYE-2PJT;
	Mon, 28 Dec 2026 21:06:02 +0100
Message-ID: <adda09c29f25c7be462ca013414398164394f8e1.camel@sipsolutions.net>
Subject: Re: [PATCH wireless v2] wifi: mac80211: apply ap_isolate to AP_VLAN
 stations
From: Johannes Berg <johannes@sipsolutions.net>
To: Christopher Hill <ch6574@gmail.com>
Cc: linux-wireless@vger.kernel.org, Miroslav =?ISO-8859-1?Q?R=FDzek?=
	 <miroslav.ryzek@gmail.com>
Date: Mon, 28 Dec 2026 21:06:01 +0100
In-Reply-To: <093B6AAF-E45A-45F3-890F-98CB1A33B18A@gmail.com> (sfid-20261228_192125_242764_EDA019FF)
References: <20261202140941.16134-1-ch6574@gmail.com>
	 <0604722e08795bc98c0c220204ba49332c53e45c.camel@sipsolutions.net>
	 <093B6AAF-E45A-45F3-890F-98CB1A33B18A@gmail.com>
	 (sfid-20261228_192125_242764_EDA019FF)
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

On Mon, 2026-12-28 at 13:21 -0500, Christopher Hill wrote:
> > On Dec 28, 2026, at 12:38, Johannes Berg <johannes@sipsolutions.net> wr=
ote:
> >=20
> > Doesn't apply on wireless-next, and I'm not taking a conflict for such
> > an old bug.
>=20
> Thanks. v2 applies cleanly to wireless-next/main (52ea7895c5) and=20
> for-next as published, at least they do for me. I also checked the=20
> 30-patch mac80211 series, and cfg.o/iface.o still build there. Is=20
> there a branch I should rebase onto? Else I can wait and resend for=20
> wireless-next one your next patch push is out.

Yeah it's pending, I was out while running the checks, will push it out
soon.

johannes
