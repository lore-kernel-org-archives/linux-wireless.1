Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631484;
	b=1Adh9BQen/tkCKYJpHNlMWSeeHCQqNN/7zsR22kH4Dw9iJ6KbkMvbwnyGVnAc8UScDxG
	 3LGKMllYP80IGrzi9ppGiCQDKNmaEcSmWx+3x5jeuY5Kgcb1qMT/kUR3QLsvRdEqkh79Z
	 Oc0xlt8RKcNchHlx7PtGO3oaFKA8DwvOBgeiFgKJorwYJtmm0yJnr9h56NroQbpq9lD5y
	 jNsoLBfTVUVLxOCvDL09pQpUFD8WYeV4n4uF0Zq+kPXZqHmMehiUOTvwkH/P7DFhNcUeo
	 52cQMT8b5AzLbW5vxbGVT9zaYf8Qu3TN4yqqNIB5/1ItgzRl5V1syZyLIudEP1DkZLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631484;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=SEZM5R7r4L3shRg/EKjXZM3NLwzBC0U4LcdF9D7HQ18=;
	b=aYsMReGaThGf51Gj4DQzHx8eAGaiaNnfxoS+pjGMrBqVcLi//c6+VXEZcQv2vN2gCvEw
	 vkJ0v5Zko8no7MmMLSGFe84kekydMqGRw6F6qG3AzGa/7BDn8GaUstuHpeP0tfofRYRRP
	 M8h08CSl93IbGNstWxU5a6N9kUAayj/nIJJFV7CJas0A/SCDUW/H8izCSGLPlPaXd/eVu
	 gKsDjeCFI5O4o2lVl+waZIxmNhy67eeDbTCOoUSS1QON/94qw21F4vYX5/XxZBJiPU3ey
	 BlMn1xDMJm8CSIVP4Vliz3dP8WLzXqy4XohuHjcHPg0OIzaqCWsTXDGtHH0mSTCC+7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cFdFvnr0;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19931606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 11:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19931606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cFdFvnr0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798631482; x=1798890682;
	bh=SEZM5R7r4L3shRg/EKjXZM3NLwzBC0U4LcdF9D7HQ18=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cFdFvnr0th4W6J/cDPyOKouvs0ZauHpDsV1+4z3cSSaqANfvMMxIcQ2NiZSxgt1Yc
	 ntOEZGUCeExHurO1ZOsaCB4Ojv4mGvNf8ns9SOziMMCzGctddY08W/LMhQFNWE8bMD
	 KepfXnSs3WkUyO4dxulkJWNjEASjSzKi6/oIP39dVTihl91jWGrsMekWwyyfs+tj6c
	 ECGikzPgs21XPlZmMiZHLFTJIILr5fKUZqiZmXAiM6yG5ZbzMAuoqsOvN6qVkYIil/
	 AIsVKwmfv4D8mkWoRvbMPicilh+a2MK1kBvlcvi5D1T2wqqNSn6eyfuNkal4+m8pfz
	 Ic7o5a3MRBOHg==
Date: Wed, 30 Dec 2026 11:51:16 +0000
To: Luka Gejak <luka.gejak@linux.dev>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH rtw-next 1/5] wifi: rtw88: don't lose the hw_scan error while an AP is active
Message-ID: <RI7nrw2fJ7LSCuJIMzD4yRLTflB_ON6pe2ez7sB9evZd2lPi_f-e-UIkYdbVkdtZx_5zwmHgKRpEll2IrevjGs1qpwmTpRwkjFTg4lNCQng=@protonmail.com>
In-Reply-To: <43E6C2F8-CFDA-4714-B27D-03311F37826D@linux.dev>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com> <20261229-rtw88-hw-scan-fixes-v1-1-d74a1b17213c@protonmail.com> <43E6C2F8-CFDA-4714-B27D-03311F37826D@linux.dev>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 6fbf4c2f5ec2d034e0bd0872ec57100da66d6f5f
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wed, 30 Dec 2026 10:47 UTC, Luka Gejak wrote:
> Maybe mention that the beacon download has to succeed for this to happen.
> If it fails too, rtw_ops_hw_scan() already sees an error and aborts the
> scan.

Right, I'll add that in v2.

> I think we should still undo the scan setup and wake the queues here,
> but leave out ieee80211_scan_completed() when returning an error from
> .hw_scan(). The same goes for the existing error path without an AP.

Agreed, the hw_scan description in mac80211.h says the same. The path
without an AP already has this problem today, so I'll fix both in a
separate patch in v2.

Thanks a lot for the review,
Eren

