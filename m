Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631457;
	b=QFnFGiXf6jzD6N3iFAoKwCGux2LIBFfi5CMJoCP4SCtbQVxX0TskHOt5t7aVQlbN8TdI
	 liKcobPEFYPaQT1ZeV2s356xb0GLQWWS8yv+BIDf7ALG1T9DY2Cip7ERIvEtigvEUEyT3
	 /JZd5jmOjGFQR6LcrIDJKfG83Fr45Q8kVSQw1QEDlpyMhZuqAzfCowXbZoX9RGmSx8+F7
	 p+5JCqJMcypZyqBk/lRTw9DBgQ5flm3vOqiq0wUYE/M9e3gJcs8XZgbm6KjKSUnQDYfOp
	 CtZVxh1RlnB6mnWWZseFEZyZCayAPEVF+z3LZdisyjul+siQo+6+FrxkVVzTD/SMnzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631457;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=J88izu404/dqCRo5qMunvgL8qJ0xKgEEOCKziUzqB3o=;
	b=0rX+vV67y+H+Ge5mhJpXWZRhbSWj2KgH3WSvq6DH7AJ0qiYCtId4cprDhMFueFRtjEFH
	 zuhYSfSN3zZTFDmPAd4jI2jXKCVTK0TdeRE8WUthH7MZfyFe5qtiCBtbq+iOshCB1MhYZ
	 jlmv6Ze7ejnLORNHcCsu6v1O413YTPfj5sE+ScK8tgtXFiR+JNnHYiUDF3c22gTK+dxM5
	 wThMZpLw9gsY2ExZPC9chHII9CkEH7YrHNLh39mk9pu5DjcerJ5JDV6ywmeB7168U5QoP
	 F5yPLG8kEU1LjgcoMk3IlnvLBoX48PXEcjffV4RfUx+GrUgXcWHDP97gZTOvVaI/2Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=pCf2BXpL;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6838606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 11:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6838606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=pCf2BXpL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798631454; x=1798890654;
	bh=J88izu404/dqCRo5qMunvgL8qJ0xKgEEOCKziUzqB3o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=pCf2BXpLJKtz+tN7euF01kx2mktzmg3FzpAXkZ9h6o0SRLEIPv2NOWi/buIolWZaT
	 80IU5m4Jf85Mre1VEK7D3pSqwnPFr5jRuLEgiLUtoow1EbSuLyA+H2ADEbLdjtGUG1
	 lisM48IcjYp0g7aPQ+eLeJ+86CogGc2hclq2O+NX1IFHqV77J9cMQQ0sLAqMd1BDcn
	 DG693pxqa74IXB9JwyMG3kDh5aYFXDfb18adI2ilgbT9UZx6F8F+tslFS9Z19qo0/w
	 RJrAOMwF2QLwm7IeyvJH4dyMOsr0lpsQc0aGeNltQSQ/Lx+5kVfQMGE2+h3Bt7k1H0
	 VAztfiW94iHtQ==
Date: Wed, 30 Dec 2026 11:50:49 +0000
To: Luka Gejak <luka.gejak@linux.dev>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH rtw-next 3/5] wifi: rtw88: limit hw_scan to two SSIDs with 4-page probe requests
Message-ID: <3ZuVIryofKYOFnYTzykJbSKCttA78dJ64ExIISr_Kf7KgMbatpOhk9R7OmG1bwqmRy-4HEuXC8CVxWsu3ZOnjCH04a1CMHXyPEFTVy739D4=@protonmail.com>
In-Reply-To: <C0DA72D8-EB92-4061-BDB1-72013CBE6032@linux.dev>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com> <20261229-rtw88-hw-scan-fixes-v1-3-d74a1b17213c@protonmail.com> <C0DA72D8-EB92-4061-BDB1-72013CBE6032@linux.dev>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 07ad2ffe6fb7822062fee07d8f37cea643050ce8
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

On Wed, 30 Dec 2026 10:49 UTC, Luka Gejak wrote:
> rtw_get_max_scan_ie_len() already checks both firmware flags. Maybe turn
> it into rtw_set_scan_limits() and set both limits there? That would keep
> the SSID count and the space available per probe request together.

Good idea, I'll do that in v2.

> I think the comment would be clearer if it mentioned that we need one
> probe request per band. With two bands, three SSIDs would already take
> all 24 pages before we account for the dummy page and the channel list.

Yes, that explains the limit better. I'll change the comment.

Thanks,
Eren

