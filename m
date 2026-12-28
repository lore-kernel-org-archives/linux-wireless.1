Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479889;
	b=4yqQCj9nVWr03cAtBMgBuX2tPOkpQ6dv0qeKtrlaMqjU9ANPWp7hMkS6Fo/Nv5pCTumX
	 EhiHbYTi4fktKzg8X/8cKWzCcTUxCUhHtsF6ct3DLICe1Q2SMo2EWBP6pwHaMoP4RbbvA
	 sxG4XclcSkF/7RDXbC7tQJMmAToHBujNXsB3N2+qppbxJIGsilHU1gxLhT3c33A3whtoE
	 59er49gvAObYdnFSluYumIrKnFkPdE7nLiXiH5JfSh7HPHKebwHbR9bJzq8oyCZ0AitM9
	 VVdDx6n5OJKYQzbLccZcju309hd+9okGZU+hLw5a3IUFFJhjnpCGPndW9l4GdpoeldQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479889;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=M/nOJbS4TLfQ0f6gmzBR5/tDpspUu0seHG2Ed1ZaJfI=;
	b=J6j/nDUI1QZzSOynztu9bTwNDSrQBCtHYKAt7IYwrkKCSj2zr46qKVpSuAx1QukZJ6/O
	 +pWI9rrPpdaBJ3N0w8b4e1UKd9hawP6ngHCyC1BeWcN5sXdv2/5XI2SkcosrHk6wBi9fB
	 2snJf0dLNxP9zIhP8my/44GkWQBbt3epNFx+BUA332tQYRsBZC/YbKstB43UHu3BCtq9R
	 hc664Spmsc6vBYd9HW5Rj0+uyd3nzp6EwvvqN0Ym2GSXxCearQWbSHc+p9HA2zXPaODka
	 jVLQ73GZVDPDcf5maOqfwsWs/vuHPhU4f7HODnZ5JvDWSdUoMMgTxFPvThvcQQOUOWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=SvIgG1Xu;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64697606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=SvIgG1Xu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=M/nOJbS4TLfQ0f6gmzBR5/tDpspUu0seHG2Ed1ZaJfI=;
	t=1798479889; x=1799689489; b=SvIgG1XuvjLmvU/IA/awfzdsrJzkmrv6c1I4Jb/Q1ctEXig
	Nb2kf+K37ckHS/0mvAt+eRljMMVSmlbPG0Rez34nh/mBJabLtNYv1AU+lvR201eKWhObkvhL9rxZu
	B6w5OExljKUJErBLxHDXUq/gVCe2Ow/t/tmXHAhB+QcQF2z7dLwnPnoGj2TOfjlRMKZzaCjVYSpf1
	BfEnjz5+8i0e2qSvMf+gW8L2YoDz77h8G6ipy0cioNbJWQiIcvPjkynF9k17TeqqrzgygLU39/7VT
	bAY7VBekVEW9iPLxiNvBfBUjZSp0Tipk3RZgLVfPRtvh5TdhbFQZs5ivA5JcOROQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiEm6-0000000DUzs-0uRi;
	Mon, 28 Dec 2026 18:44:46 +0100
Message-ID: <fa11cbb451caae6630f72daf96810c2f5bb7cd75.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: mac80211: apply the rate mask to
 probes of rate table drivers
From: Johannes Berg <johannes@sipsolutions.net>
To: Nick Hainke <nick.hainke@posteo.de>
Cc: linux-wireless@vger.kernel.org, Toke
 =?ISO-8859-1?Q?H=F8iland-J=F8rgensen?=
	 <toke@toke.dk>, Felix Fietkau <nbd@nbd.name>, Jonas Jelonek
	 <jelonek.jonas@gmail.com>, Thomas Huehn <thomas.huehn@hs-nordhausen.de>
Date: Mon, 28 Dec 2026 18:44:44 +0100
In-Reply-To: <20261227170454.21168-1-nick.hainke@posteo.de>
References: <20261227170454.21168-1-nick.hainke@posteo.de>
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

On Sun, 2026-12-27 at 17:05 +0000, Nick Hainke wrote:
> A rate mask set with "iw dev <if> set bitrates" does not reach the

Too much LLM bla bla in the commit message and comments.

pw-bot: cr
