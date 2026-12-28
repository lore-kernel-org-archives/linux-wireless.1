Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473199;
	b=iEm1S2fmdWUTFf6PzTqxNZVLpZ1GoqqCKuqKDEUYKSH4H/Wy8L/QGHISEKEWJ71IOoCR
	 XDJuhmnRSuxfTyALxzWZfD9A5b9jhTgEnwlLYTxVbVgHBqHNhlUAUncakypF5qRh3hScW
	 T2FvSUeOHVZAFtd9VkXeNWF8R326hDOLL7SZPt9/DHN8nsE0JkQHX4YrMXSsCu+yZXF1o
	 ufVqkowATXmXCVvv5mHfTMZAVslGgQJ2UA574WR3LXE2MrvSbebJMZ4hMjzLkRmkgHWYq
	 mEqUZl80dR4UiCNPazSxsKvnDfDdmKg1SnzEqLlIb4ZNkaJuDPohveNTAXYF7gqQGLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473199;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=hREtQ6MeJJhLNFBKBp8tXg7uNr6KjX3KxE5uq1afdr0=;
	b=nXfBwQ7ZJU5HNzx7TIOr1PMDYB20dCb+Mq5zW/w7s2ea5JAhZ8o6c98VDK01ivoVDxIO
	 8rK6RT1KbPFud10Pzwht5ssop9g804hhO3K6AAruFLsECuqdn9nN20J562VMv7J08ui24
	 QpQcrEMX99hmprmsHdD5J9Dh2/zntuT8ZbEvcVu3J3OXVDWGbief9rjX6RlU6BwCE1l5l
	 Q9Aaj+LcvMyM7xD7oVdmWmdMKJYzwogiCianwUOVoYRCphlo8HAIjh8Z2cOSw4SFNGlZg
	 UIX+rDxQLaCpLtNEvpoHYizQli/mZJsuHwyQ4qlcbIiRBai0d6uPi1taV4uUskMbWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=o4qs+4qk;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842DB606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 15:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=o4qs+4qk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=hREtQ6MeJJhLNFBKBp8tXg7uNr6KjX3KxE5uq1afdr0=;
	t=1798473198; x=1799682798; b=o4qs+4qkR24sM6+qkRGHZZ8URfUY8WcEv4AZbGFbS6TDMpN
	wLvO4miR2VNUFFa+233kdPYHfhHrreg8VCE+1NqRDhYsmLagsPgW+IqvMTI7ZUU34R7ngG6jNgHoi
	Ha7BmvbdyeXEBkRgrG0vouRluctMh23UXV5Q2DoiYgOlteCyozI373ZDdAXFY6TU0H7/AIGFpn178
	PbNiIo4x5HDWOdTaxggLuc0WAQC6DDYbLuKN+SKTyByukdu6Od2jZdt5M0qqj/ivhfJ55+eHiUER/
	s0cDqISNK8xnG8+6bnsaqNEzQ/+5oQpF/Z9klaeof9W7ACDCa3ZfMbhPiWiFEygA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiD2B-0000000DLxZ-1Z7t;
	Mon, 28 Dec 2026 16:53:15 +0100
Message-ID: <5851bea1a17b5185097ff7e62d08e43c02f63810.camel@sipsolutions.net>
Subject: Re: [PATCH RESEND wireless-next] wifi: mac80211: mesh: tear down BA
 sessions when the peer link goes down
From: Johannes Berg <johannes@sipsolutions.net>
To: Florian Maurer <fmaurer@disroot.org>
Cc: linux-wireless@vger.kernel.org, Simon Schippers
	 <simon.schippers@tu-dortmund.de>
Date: Mon, 28 Dec 2026 16:53:14 +0100
In-Reply-To: <20261120142515.463101-1-fmaurer@disroot.org>
References: <20261120142515.463101-1-fmaurer@disroot.org>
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

On Fri, 2026-11-20 at 14:25 +0000, Florian Maurer wrote:
>=20
> ath11k keeps the old window head in its REO queue on RX_STOP and needs
> "wifi: ath11k: invalidate the REO queue SSN when RX aggregation stops"
> as well.
>=20
> Fixes: ae2772b313b9 ("mac80211: allow frame aggregation for mesh")
> Signed-off-by: Florian Maurer <fmaurer@disroot.org>
> ---
> Resent unchanged: the original from 2026-11-09 [0] reached the list but
> not patchwork.

I guess I'll apply this, HOWEVER:

> +	/* The peer link is gone and will be set up from scratch, so must
> +	 * the BA sessions: the peer has typically lost its side of them,
> +	 * e.g. when it restarted. This can sleep, so do it outside the RCU
> +	 * section, the wiphy mutex keeps sta alive.
> +	 */
> +	if (teardown_ba)
> +		ieee80211_sta_tear_down_BA_sessions(sta, AGG_STOP_PEER_REQUEST);
> +

Comments like this, especially the part about locking, are completely
useless and will just bitrot. Don't let LLMs add them, next time I'll
drop your patch for it, I have no time to fix all these things for
everyone who can push a button in an LLM tool.

johannes
