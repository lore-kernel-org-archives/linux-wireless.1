Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.239.133.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228849;
	b=cwI68DTce99DYQUBGMQiNBlpklmmCJrHS1oy2ST3Msz05d1wCNonhRnHTwCI3/Q0oX7l
	 Hte9rFTtINvHqB2seLvoToXoKx6Pk0lMS5P0sPHPqwqPnJalrnW3kbbi5EHpF0MWeaRvA
	 SLii8tkZJGaDKUj2QSjqdmuPZYcbkkzgltJpqw8g3uRGOknXUtcDTiUVdkO2G4QAB2HxX
	 Im6T0lxaF2gaFnHekt35+Ww82Z/zsEmAnSIYgwXB5cjpQfeBKWJPMLsX78txrmwqybrDH
	 DSjVcxUC/RNiZpaoSjeUFa05Fq0ZMqhT1UWG6uxZQjBw9USGEts7L5drDgRQH2rMohg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228849;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=mGszcgzCbndj8fidYYBDWXa1qQJ/9moDU3bUpgyIgdk=;
	b=wa6W5b8JpUMPvlMzufia6PrpvHKR24HsISLjgEFZHPno15sIxS2opc3AUHHL/EZ1rVke
	 7RrjUBv4qwjI5/7M2uuzp58KdLyHyJtka8/Mj1bDKP0E2uTOfnX7pOpUu/nBVQam3Vz7h
	 xH9fgpbDvWLOBD4uALlNAP3xpPy+hiv120YR+lMPoMwi+qC6psOX3XkyhH9L0g7nJSTXU
	 NdbfQUM2ILRnUKu7GmYXYAZ6p+AN683ZfCK3awyYVQaZWhr467pwCjL743PSRvm27nuzv
	 vbeBAlMwsey2+18uHFBvzDXPzAXmhrkasDmXp1P1PjTeJdeYVkbH/OsjUNC2/x6aR5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kubik.pl;
	spf=pass smtp.mailfrom=kubik.pl;
	arc=none smtp.remote-ip=213.239.133.37
Received: from mail-e842.seohost-mail.eu (mail-e842.seohost-mail.eu [213.239.133.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29E8606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 16:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kubik.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kubik.pl
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=localhost)
	by h84.seohost.pl with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xYnAt-0000000GEzA-18YU;
	Wed, 02 Dec 2026 17:27:19 +0100
From: Piotr Kubik <piotr@kubik.pl>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	StanleyYP Wang <StanleyYP.Wang@mediatek.com>,
	Peter Chiu <chui-hao.chiu@mediatek.com>,
	MeiChia Chiu <MeiChia.Chiu@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH wireless] wifi: mt76: mt7996: send no MLD group in a non-MLD link operation
Date: Wed,  2 Dec 2026 17:26:34 +0100
Message-ID: <20261202162634.1598058-1-piotr@kubik.pl>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261020103126.46675-1-piotr@kubik.pl>
References: <20261020103126.46675-1-piotr@kubik.pl>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: piotr@kubik.pl

Please drop this patch. Commit fecc93e7 ("wifi: mt76: mt7996: send MLD
link operations for an AP MLD only") in mt76 fixes the same fault at the
call sites.

Piotr
