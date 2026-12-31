Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719902;
	b=kSWl+4b1Vf2AD+wWzAddFUz3l9Ng2mmoSLJV4AD+8BMP7qo/xs0rMSuWgJF22OhSCdJZ
	 LkMz3+xp/jk4N4RxpJTFDR31XUJg9652WMNaFH7/jQ8fXAVPysmuIKmPeMFOKdg/33wHk
	 FMmHf3E+2EsiKTRVItVApyj+ybyvTW+p3aB8cAKdFGfSFKdjtHId5mrdihfEsjbRsk3go
	 xqOj24HwbSqSBSxp+NT1izMQ9HYluGAcmB8P7o7pG+mgvD5nsmY6/nj1Oe4bfTz2uJ+Yg
	 11vDXSpEDcY9J6Hdm9kZMzxKHS3fVlJ+GK13Q9aIqQkxms1e8GX0+QbWBPo3iGEzfTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719902;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=FepK5s41bDujhRvYhZBr1XMHYMmA+O+zljgVAOkyJ4Q=;
	b=q5DeBirNSUAHt3t9TBgZYX6DuOa2VA7/OrD09PlyzGtTGmF40cAGy/LEfM4U8j3XT9UW
	 s8f+HTWVgBNlAL8bQqQMe2vn2pQujllqHuITEEzIjx92sxOLuQEWSSUnshLCt5p9Cn5yO
	 Hr5rEB1rWkp6JOqzIr6JTFp351y2/HTD9qLzy78H0bdQ7MdNAaKEg3DDHuJLhfPO9QNSD
	 3OY0Xr/rarwjLdpJv6CHlQSz6eEfrGPSGi3J9kM720dcRTx9zbHG5vKUwPGva58AdIINI
	 Zsgw9K/BjxrxNdoagaunoFPA1gr+bOFffu565nKG7mkOpfEo7WWD9dSADmFta/Pv6Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=cHJKPEKu;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D39606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 12:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=cHJKPEKu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=FepK5s41bDujhRvYhZBr1XMHYMmA+O+zljgVAOkyJ4Q=;
	t=1798719900; x=1799929500; b=cHJKPEKuAlv7OWkGmfG2Jxf1MTjQeA5S9ISiRyZFhuMDjUl
	mg6V0AnF1MG0JSdCsE5KiLUJMRJsE46yko5xS33g6PLPBOWOyLTArbbkSMYrNjf6G2SkkzKt4VYO+
	JCs1W0l1/V3z2sdbKRPNKQHa43rXowipJrt8osyh8exnG39I6vWCJdUEZqZMHSGJu7L1+8te+9X3k
	dscudZf9cvjp/qutOzn4PRwAiR3t7yUs+XQJ78XLzFw5G2iHzLHU5/jYR3fC95t8BX7TGqcBYUPY3
	6dqXzzQjVwEn9Njau7v0TqRiEHXogZPzsSa8XTR76piC1TwQcZx7hpAZUt5CBOpg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xjFD8-00000001GDT-01lk;
	Thu, 31 Dec 2026 13:24:50 +0100
Message-ID: <66e28f45523309dbfda4d9e127e250793a7b15b7.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: mac80211: restart the RX BA session
 on a repeated ADDBA request
From: Johannes Berg <johannes@sipsolutions.net>
To: Florian Maurer <fmaurer@disroot.org>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
	ath11k@lists.infradead.org, ath12k@lists.infradead.org, Felix Fietkau	
 <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Remi Pommarel	
 <repk@triplefau.lt>, Manish Dharanenthiran	
 <manish.dharanenthiran@oss.qualcomm.com>, Hari Naraayana Desikan Kannan	
 <hnaraaya@qti.qualcomm.com>, Pablo Martin-Gomez <pmartin-gomez@freebox.fr>,
  Andreas Ufert <ath11k@domov.de>, Miri Korenblit
 <miriam.rachel.korenblit@intel.com>, Ilan Peer	 <ilan.peer@intel.com>
Date: Thu, 31 Dec 2026 13:24:49 +0100
In-Reply-To: <20261231115241.1862098-1-fmaurer@disroot.org>
References: <20261231115241.1862098-1-fmaurer@disroot.org>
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

On Thu, 2026-12-31 at 11:52 +0000, Florian Maurer wrote:
> We therefore always stop the
> session and start a new one, as for a different token.

I don't see how this is acceptable to the spec.

pw-bot: rejected
