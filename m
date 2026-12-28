Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492935;
	b=3l5lnWgMflA7zm7UMwOyciS4Orm+AlHLExL2lmjXJ2BewHqLk5/AfzSeOXJQS8QPYveX
	 LRaGeY3AQuK6CFVi5tYdRcev7UaG+sjq4sJUeuOVo1lom9ubgUmUrc0pz8V8mtHnGLftb
	 hRqdDvGgxWhQw+bh6Xun8UFErYqbcC1tLpq7GFCE3YJcLQ+NqtJItpazlYELEiZN5xsdP
	 A8SrNCCqEcADAJxF6XK1mjYOJoWb47R/L14nYaCc5cII6TCGQyh2kQ76hN1BHgjM5CBF0
	 nlNZeM49hZeQ/sxf9Xhh+8ZiGWx9y6aPUlFMc6pfTc+C2edENoAF1x9LvIjBy1LC5WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492935;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=oYBaEBeHrshStmp/+zUwyqk0Fz+JyKoS5RNE349O0vE=;
	b=mI8yAV0/6z4S4Iq1wr2Mxodh8o7VeWI0AsYke7/Ml2xxqpzZfR9mCz6SqT6rOv5q9mzf
	 UopVXO41Z75rY8peyXPbyauphkaOD757Wh9mHODYHCcddJv/GXY3hq05GA635ujANNFIl
	 gBwV94enJ7daYf9WAeQGbHZbYjj6MN9M2EXu8UBpwy/03/dv4wGX8+PmuFiXq8n9RfNCZ
	 2J1kFAApuPxIVVY6JjIrJAYQcIetTJniRxcj8QevehU/78gd7A82jwTjTZqt5Iy0RKG3w
	 JxOoBcHf7sCdJUT67xOtZSdbjYa2gQAa92I6q1GOZu6cMFDWq9Y3p86HiDUhILMKVHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=LkV4M3zQ;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69EF606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=LkV4M3zQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=oYBaEBeHrshStmp/+zUwyqk0Fz+JyKoS5RNE349O0vE=;
	t=1798492934; x=1799702534; b=LkV4M3zQIvaj2mlxod2vyc7Nex8WrYO00lSVjH8xLBaiLKr
	UGhdcGQECW5KFkVdsORROBcyFVdURnsc82qZDLyrbFFrtG/StDOxEiA2+uu/cmx2fp8FBA6b1BRQX
	kCLoKeDjJBxG9JdePwiG9CUv1NHt7IYoZIdjPtNzt26N1kW+nNSocecF+W2fjp8mT8kNPvjIxkPdt
	/vSpkuGGMOhJD0XYNBNA5+8G+cTbDXA3SWOnNbzBq//ZrU+ayLavHjVuVSZfEEQmQANxWRK2CvzK0
	nFj0QF0M8E5AaRxWYuLL4dSWBr859FWr/Blt1/32hofCwNh2p7S8Zc1g0nDFRkXw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiIAV-0000000F6Ns-23ri;
	Mon, 28 Dec 2026 22:22:11 +0100
Message-ID: <a9461a9215461a6a13da62e484ce241b6d683aec.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: radiotap: add field for information
 about observed energy
From: Johannes Berg <johannes@sipsolutions.net>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org, Benjamin Berg <benjamin.berg@intel.com>
Date: Mon, 28 Dec 2026 22:22:10 +0100
In-Reply-To: <20261203215535.9884b69617d1.Id8d5f0036705f42e496984c269956088bd85e067@changeid>
References: 
	<20261203215535.9884b69617d1.Id8d5f0036705f42e496984c269956088bd85e067@changeid>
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

On Thu, 2026-12-03 at 21:55 +0200, Miri Korenblit wrote:
> From: Benjamin Berg <benjamin.berg@intel.com>
>=20
> This can be used to report some information about frames that are
> duplicated across multiple channels. The reported information may just
> be an estimate based on the energy observed on each subchannel. An
> example of such duplication are RTS frames that are sent using a legacy
> rate but are duplicated into multiple subchannels for compatibility.
>=20

We need to figure out the radiotap spec story for this first.

pw-bot: cr
