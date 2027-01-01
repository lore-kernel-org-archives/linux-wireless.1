Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801483;
	b=gzA7bQB9UP60TITLSkF93WX2yCDSlIq7QYpjgkeFfnT6+ark63XqRhSO5YxV5r2Mf8Vh
	 IbVKWVdIkA1XizPLX9dWsyX3JE0rBXptAappkL1R+zVmPDTg5MLKhkOIoCE0d+lA7AqNm
	 sl6VPKqk1NBD2UAY2jWBnJwY1AEmWpwrlYFie8bhVCJbWGxpTTMPtcKJnkdPn9DMsvKDo
	 EE0HopNKc+kogGQfOjfaW9p5mMxmpP3Nfu2GGNtftFR0VsIDtkGmgLtKZ88QZXuohEMRy
	 SPziIdEEXK5xOpSvs8yjHjVzTQcBW7cugbqGuplkiRK4wNO77lEcpnK862oJjwvO5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801483;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=DGjvemDlq/v2zKJ2//y8AqBN8AS9PfFzouY1QTJNF8Y=;
	b=LlJAFN5SyI+Or9fN3R4IX2sXXSjmFJIsqL7SYttIWUc2doyf+BNpAT9YjdaFA0OKATvM
	 W6gwnuWq4rXL5urMI0/K8OkBj5JGZHYq44ZHHKt9pDctQls62pJ+p+MGqZ2DdBH4p5Oar
	 rDQoGLlGcLUwkjRAgPkZVWH85nAEsuXwyT3RM7BoqLI/j4H6DBG67t2xZuJ3HX6nPZjVq
	 ec/vo+AHlFywkWd/7OkriUtLihiwBjZZSwMDCqQnMv7+0EZAlvLiwVuRujlzdOgx2WF6a
	 UOQB4pob9TxecFQLtl9HN8yuoMzGVI2/C4qGx0fvlvkjHsE7vutHAqMSL+Oy94/SQew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b="dDeh/pMC";
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D672606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 11:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=dDeh/pMC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=DGjvemDlq/v2zKJ2//y8AqBN8AS9PfFzouY1QTJNF8Y=;
	t=1798801481; x=1800011081; b=dDeh/pMCe2beXmfdM+R/aFGkhDZ92AyCJc4idkd7fmrNCal
	59jVZWp3QrjIyX7aYKoIS0eUL5JN9Ca4cFhOmbtvmOenHt1orJoNZG9v3gUZG+X07nrzHhckKYHoD
	aw2z9dXDos2eF1BU1kWlm249lDXgoGAX7/gqzbFw/tfsUJazyP2TPxkB8ApPRidbYUp+9VoBnEU2q
	eubug7G3PLw59fK3HGBEG1GlqbYUDjhykNIaYprVm4Wu8X71Sf7REuHEESptOP4niR7tdcpRorW3E
	Nghw6UaeVtDwyVNrDEUEymPuu4o3jvXRKQzIFglAoVKPYYuuI6smGht3u3NK22SA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xjaR2-00000002qzL-3Dgr;
	Fri, 01 Jan 2027 12:04:36 +0100
Message-ID: <a807adc88adbfa6d6833b281a1ba429fa3558aff.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: mac80211: restart the RX BA session
 on a repeated ADDBA request
From: Johannes Berg <johannes@sipsolutions.net>
To: Pablo MARTIN-GOMEZ <pmartin-gomez@freebox.fr>, Florian Maurer
	 <fmaurer@disroot.org>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
	ath11k@lists.infradead.org, ath12k@lists.infradead.org, Felix Fietkau	
 <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Remi Pommarel	
 <repk@triplefau.lt>, Manish Dharanenthiran	
 <manish.dharanenthiran@oss.qualcomm.com>, Hari Naraayana Desikan Kannan	
 <hnaraaya@qti.qualcomm.com>, Andreas Ufert <ath11k@domov.de>, Miri
 Korenblit	 <miriam.rachel.korenblit@intel.com>, Ilan Peer
 <ilan.peer@intel.com>
Date: Fri, 01 Jan 2027 12:04:35 +0100
In-Reply-To: <32d4e4ab-5d66-43a3-bae8-95d7e0f09538@freebox.fr> (sfid-20261231_181232_174392_085A4CD6)
References: <20261231115241.1862098-1-fmaurer@disroot.org>
	 <66e28f45523309dbfda4d9e127e250793a7b15b7.camel@sipsolutions.net>
	 <32d4e4ab-5d66-43a3-bae8-95d7e0f09538@freebox.fr>
	 (sfid-20261231_181232_174392_085A4CD6)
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

On Thu, 2026-12-31 at 18:12 +0100, Pablo MARTIN-GOMEZ wrote:
> On 31/12/2026 13:24, Johannes Berg wrote:
> > On Thu, 2026-12-31 at 11:52 +0000, Florian Maurer wrote:
> > > We therefore always stop the
> > > session and start a new one, as for a different token.
> >=20
> > I don't see how this is acceptable to the spec.
> >=20
> > pw-bot: rejected
> I agree that this statement per se is not compliant regarding the spec.
> But I'm not sure we agree on the why.
>=20
> The issue I have with the statement is that it's only compliant in case
> of success. In case of failure, an ADDBA request must be a no-op so the
> previous session must be kept in place; so if you fail to start a new
> session but you already stopped the old one and end up with no session
> at all, you are not compliant. So the way to do it would be create
> successfully the new session, have a infallible switch operation from
> the old session to the new one, and then stop the old one.
> Unfortunately, you will not achieve that by simply removing some lines
> of code.

I'm not sure what you're trying to say, I was referring to the change
here? And no, I don't think the spec says that in case of success you
have a _new_ session, quite the opposite, it's an _updated_ one.

Either way, I think it's entirely wrong to try to work around every peer
misbehaviour. Clearly the peer should disconnect and reconnect if it
can't actually restart cleanly with state intact. That's not even just
this patch.

This all seems similar to 13781efe819f ("ath10: set
'hw_restart_disconnect' for qca6174 hw3.2"). Clearly the right thing to
do is to fix the other side.

johannes
