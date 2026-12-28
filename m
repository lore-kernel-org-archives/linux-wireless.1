Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456363;
	b=2wLtfuv2h8iUioFMrJll5NQJnEF7jU2rLQ/BiZHW+MR9Fn6My2Oy2cWLSupZ/RqYfCqq
	 Lusn3OaWq1yYJO4IMmVHv1H26fg7/+4YKbS2t8P3KLwpYqXBSOHOmNHnUvZugX/C7S7UV
	 iw71ur9YerR3egKKFn1zFYdP7RYpS9RbC4+Aj2hIxHX+IBWzsav+1UPuV+ojWVs1yUZng
	 KbS8Gz4UEGtuW9hkRCGckRlEc1l0FxnZ7oPON9CLeTOe9uTFkFOY+/mks5gjk91Gv0wpH
	 qFQzo4uuXNTENzFMQYhqmv44BaIbijbOu6e6xrkCNJ2z4u8ZbW3mliAMQjzbMGPWTjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456363;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=NkujsxuEU2FgRa8zGDt6GtiD+fjNetGhZC+4v0j0vBc=;
	b=MzyY9YvFAA7/gFGqb7M8c7SE8/4mgoxsaKwQIp/HaAPgMx7AcDeqxpgKIohlScI/w8Mp
	 kY6Q4XWJpHNqbX7EVM3zO/RVumBvG0LDNb1h4oo/V6y8x9fygIL0e651wa6k9AzTOo0/3
	 j3/kbkzsZTmIKUMrO4VgdshVMRbY43r7T6aEFHuwLzs0p39cc/hPXIoNj8X108pBfuCFG
	 s4rfe5zlqIr+HbszimxzdJVXzumT1VyUtRVYlqo2VyQshQuk95Tn2KDtDOIPqSpckJ/6D
	 ON199qXe8uZ4nHxrLc+A8SXOSm2MOhXOorXXW5wHBVvG7JaWoM9WexK5NL5cpirD9jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=bbxlYAN+;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71584606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 11:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=bbxlYAN+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=NkujsxuEU2FgRa8zGDt6GtiD+fjNetGhZC+4v0j0vBc=;
	t=1798456362; x=1799665962; b=bbxlYAN+77A8h8+Hx4i+FPCd4XcGwmznEPly2LRwRVqhiJ/
	Hg+9iJlfvSXLFWxfmPbgYs1j8Be3eDHZJ1Msf4auMxQ0Cy/dmzqVrzGX75ycP6i0Ps8m7ihvQcN24
	UufdoBtnFL3hufso0PiDUuJqCikXbS/X7jah5pgGdJbz0SqYgIrBv0O8d7F5A9vUi/uA+V5EDO5YW
	Z2Xih+YyTOPrXRvFMdPvaiBZb0FiMBqeax5l1Q49S8LHyMrkEH6VHIUG5Mxm6tNW61NXU2+w/fqJ8
	uO7lraKMV57cVkrP3SxOsgQJzDoVaJx6Dv1hx813mgoQTd3mWOoVeTbX+2fSyahA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xi8eb-00000009v6v-3eU2;
	Mon, 28 Dec 2026 12:12:38 +0100
Message-ID: <edca9af9616663103a26b02fc0663cf96689cefb.camel@sipsolutions.net>
Subject: Re: [PATCH linux-wireless 0/2] wifi: mac80211: fix stale debugfs
 dentries after reset
From: Johannes Berg <johannes@sipsolutions.net>
To: Chenguang Zhao <chenguang.zhao@linux.dev>
Cc: greearb@candelatech.com, linux-wireless@vger.kernel.org, Chenguang Zhao
	 <zhaochenguang@kylinos.cn>
Date: Mon, 28 Dec 2026 12:12:36 +0100
In-Reply-To: <20261223031957.368137-1-chenguang.zhao@linux.dev>
References: <20261223031957.368137-1-chenguang.zhao@linux.dev>
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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

This doesn't really fix the UAF in links.

pw-bot: cr
