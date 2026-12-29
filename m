Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566728;
	b=nmbcR58WCN3ghc6stiMopz5XfT0FngnY9K55f0dE27kLX0zFVqlTdea5FvCPTKWb+AiD
	 j3sqMfnHIMltJDwpLhEGPfMtAhTUk+/7B/ran//NXzg8xNyp/vrgDAmbnNgsJIJ9Q02/7
	 +3jrKSvKC5c2acsDCHe9s96p1zAixq8Vtc5fwvVg1NECNm7eirBZPDVQbOPjPxkRx2ACS
	 Pwnk7e0A4e5lWgSWWaliKI2+Rmx32nP89cjeGGKuzPHDPQ2fIPtCbR9ds8dfsl8uro8sw
	 1x9nzspaohFEqB/eqvKJeB7Gzoer9Wyb69sR8H7XG150iFEY1h9YQAdL5sd+sUDZBcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566728;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-malware-bazaar;
	bh=W/RjdBseGnNnhoWECNOydATU2SSARR10feaKM2JaAAM=;
	b=ZzWEE2l4D9zTwAsuQkbt4+9bkw2cGcquGe55nZPzKtgv2/UzyErKy/fzipVKLu17w9mB
	 Zf/hQxuRkl6UCy83usAxgZUXw36i0pxS5HuNOR52Pe3fmDtXVjakPOWFVaLnZMO5phYjV
	 hPlLFJus+MUkm0A2qWgBHPgv8MyYz0X3ASXYIHzWn/f1QBBBvTwrkNEuv+SDXpjZSprD/
	 nhxKDumpRT0AedeCStsH80tSseSN7K4OSLBfoldnNzp8d3wAR1Q5QPH7QsHD26CYYF4k+
	 kRX2jDCkjCwo9OUFC5BuZxDqYWvJA1Ou1jyDOFxqdV6f7f4y0z3PXCe+VJwBjBjuXDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=kliYP4Lo;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDDA606A335
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 17:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=kliYP4Lo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:To:From:Subject:Message-ID:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=W/RjdBseGnNnhoWECNOydATU2SSARR10feaKM2JaAAM=;
	t=1798566727; x=1799776327; b=kliYP4Lo2zVrlmcY7D6zGhDi2h0sSdtfcXPwSude5uyX3c5
	nkQfo2NK/0aUu7c576GTsgHma0Hdi5ZmT8v1p5aXdLPJ4NavtERQ6t2qPiO5006onQ57bOEflakaG
	vHHC/HQwaCXNt5zl2ZJcP9dby+hfs4gFevKjPD7sY1X5jbIFiRCVbl8ejeTDQLi5peQ0WENxo66il
	bH/uXYRM0PTGaxf9eXX90CIwgjT2Fyao+1f+3G2P4Ox+7g/NxVlCuYHAenUUAI2VqZFIh6BiO0BOE
	eckbjZj6wJvwivEaoOmwWzgFFmHKkGN95yxlE2IM+O9ufnyIhMjElqg2VIYG4uQw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xibMd-0000000A3Ir-0Mj1;
	Tue, 29 Dec 2026 18:51:59 +0100
Message-ID: <e25d07dab964bcdd90343df416fd7ef7e0040e64.camel@sipsolutions.net>
Subject: Re: [PATCH v2] wifi: iwlwifi: mld: keep STA ID until removing from
 FW
From: Johannes Berg <johannes@sipsolutions.net>
To: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>, 
 "linux-wireless@vger.kernel.org"
	 <linux-wireless@vger.kernel.org>
Date: Tue, 29 Dec 2026 18:51:58 +0100
In-Reply-To: <IA3PR11MB7213131EBDA978C1552A39DC45A321A@IA3PR11MB721313.namprd11.prod.outlook.com>
References: 
	<20261229005207.c5537cbb480e.I5b301c02fdf9c0bac9e982b26e68d713e41f15f4@changeid>
	 <IA3PR11MB7213131EBDA978C1552A39DC45A321A@IA3PR11MB721313.namprd11.prod.outlook.com>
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

On Tue, 2026-12-29 at 10:16 +0000, Korenblit, Miriam Rachel wrote:
>=20
> What about iwl_mld_del_ba and iwl_mld_release_frames_from_notif?
> There is a second teardown of RX BA in __sta_info_destroy_part2,
> This can lead to a warning there
>=20

The second teardown can only really do anything for TX sessions, where
you could have a pointer to a station and enable it during the RCU grace
period. Since iwlmld always offloads the TX direction, this should be
OK.

johannes
