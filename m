Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488428;
	b=HQz8jjW4/0UhcVLis0jW6ijQKNRtK0dPTU0oQAdN6GEqkz78HjK44Jxsm3MRAYpP34aq
	 6mfkvY0Yk+faAL+/Br1tP6eM94bbH7VWdiy2vGR2RMrOWjfdANNvUcClM9GCLqe/O8zWU
	 KuUTM6shsq3PfVCwopr/HIIfDNrcMeCun6UZZcyIErS+V2uLMAoSNHFrz34BGnCSOS9wc
	 rbDsin4KhatjEbxUUAPuy9GjMMf4vh8qnwAYU/lTsO6RGAZ4ZmGU6PQ8kc32AlSF6eTAa
	 xd450le70O9SnqEQU34ah5xfUQ6UtKSSdmqw1Ixy9GanhqUFj1VU4BZvKqf7HHdLx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488428;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=i2jpel52AdNYC9341i/gv3dW6/WWIcg9sZwYznH7vYg=;
	b=K9gxAtLaePXCRYKo4Y+EnmsWDip5MA3x55WA6D+vdIYTrg/B4Jn6zgsI/cEBAwy1xZrb
	 x/j/kpaPmluNxCZp/nrd2zxWpzZLeevkeF0ByeYbxQvYiTawdNqcBBaa8LbB7gpIHWaD1
	 SgKZfQit1QExqMyRFppkOY54hhCqZwkHOsJ34WbeiW52gQBPq/x5QBOYj9x2EuEnTdVKA
	 LjeQEdZ4U4H3K7xgBcoOqAx+7UtN4APizoReJcf/FFjOBDGkNTT6hx9oNjlFasEbi0Yik
	 FhRK7hlHetdalbCfcCdwEvJ8Hu4Grh1gqM0MthY+Peb7zr3pEVSCdX5IJ1POjp4xzyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=boYt2Ped;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB2F606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 20:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=boYt2Ped
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=i2jpel52AdNYC9341i/gv3dW6/WWIcg9sZwYznH7vYg=;
	t=1798488427; x=1799698027; b=boYt2PedF23xLdnoTsGiEemzcMQhnDZChzenAF/V3NMRMwr
	P6hQx/x+6uqOn7QmgNx2Zyn7SvSWEGKC8l+L4o+NUYHe/iHqnzdDnMj9XPyytkMSX3D0voHLoJnaC
	1q9wOKEMVFhPqGZ0vu28wjj5XX3BWTRl1e5Xkkxfntbe6YuLvT+5A8wgTdx1fNyhRPhVPkIXU4xAb
	aCIDH7mTmxmOt3+3pRlWtlOfPYAnnJe40zi3HwbGcxMFFJYggqYUbR5eG9MTK34DStB7+gzyrRA5D
	PHR7p7AgFedvbE/h3hCQeXiLzqNbDYqtRshOvE6fC8iDCsq9Bm6v7fKvcBRCnZbg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiGzo-0000000EP17-3RgI;
	Mon, 28 Dec 2026 21:07:05 +0100
Message-ID: <fa90a903e1f046ad28b4a036e8d454f5ba59e09d.camel@sipsolutions.net>
Subject: Re: [PATCH wireless] wifi: mac80211: do not complete association
 while interface is going down
From: Johannes Berg <johannes@sipsolutions.net>
To: Zong Cao <zong.carry@gmail.com>
Cc: linux-wireless@vger.kernel.org
Date: Mon, 28 Dec 2026 21:07:03 +0100
In-Reply-To: <20261228180732.2686634-1-zong.carry@gmail.com> (sfid-20261228_190740_044308_E362E517)
References: <20261226002015.3608893-1-zong.carry@gmail.com>
	 <4b83e88ca9951c4cebe6d022fbe8ce4973b62001.camel@sipsolutions.net>
	 <20261228180732.2686634-1-zong.carry@gmail.com>
	 (sfid-20261228_190740_044308_E362E517)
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

On Tue, 2026-12-29 at 02:07 +0800, Zong Cao wrote:
> On Mon, 2026-12-28 at 18:42 +0100, Johannes Berg wrote:
> > This fix doesn't make sense to me, why doesn't the assoc-data check
> > already prevent it?
>=20
> Because assoc_data is still non-NULL in the window between
> NETDEV_GOING_DOWN and ndo_stop().
>=20

Fine, of course it makes sense in the sense of "this is a minimal fix
the LLM could find", but not in the "wtf is going on" sense.

johannes
