Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107401;
	b=0JwuU+aqS2phD4DlTrj0/vjs7AfbUMYXQnyetMWXDajQ5kk2dBipzc+47UM79JjKqffg
	 oaUUOvUwR4hAc84Ijc6hd1QyUTVj8xa+utzBZuxL7NbtCzyfle2IoQvTmsTJXT5Rv11A3
	 K9ik+W8B9Fzvddsw5ubUTmXi7fXu8aEtJk2RJUimR+CQCHT8xRbJ4pNlI4jG/jwo5Behm
	 JbT0fBWhLPk3UyX3M+26VT5rmETktHSCV5YZwqEMoLH/VNNtNbKV/ZSkl5qTEbL0zuqvA
	 x1R0XSrykQGsP4q/dDNRYKcYd/fWxwiGdc6SKrYV97GfIns43XDWPGr4Q85KBqgozKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107401;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gXq4cWnyycgeVq8T6LIKJYjDNRUNhvhvZ88tWSx1Cyc=;
	b=GbLse5YuhbzqKN7PwaCKr+hyy4NL4USwGLcrgmFI3sqNZsp7cEHvSJ8YbynL2EOtF6gu
	 4A5Vw0hjvR+llB1wi2yDVZsOb7VD/laAmz8j1lGj15FTpG9Z9j5hOi2HxMSMo1h0PJOGM
	 n7sV7QTKTncD0pQdPfBd8Ssgi4vYYpBlpSFBkrw61Te+7dha7+aiH7z1ze5GtOkCk4vCX
	 IaWR1tFv+7cHEjQJBVBcJRSHkF20+h3Bm0IkO+vu6Ow6qwua9MVEuSrtz7ixZV9TiGBib
	 Ar0hbckGuEJAeDjBjeYEJKEdkD4HyAK5DfAEWTmtdzl63aoOjqRI6Syxc5oBHETXPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jG0tjIqi;
	arc=none smtp.remote-ip=79.135.106.98
Received: from mail-10698.protonmail.ch (mail-10698.protonmail.ch [79.135.106.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E13606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 10:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jG0tjIqi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798107398; x=1798366598;
	bh=gXq4cWnyycgeVq8T6LIKJYjDNRUNhvhvZ88tWSx1Cyc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=jG0tjIqiVOfGcZ/2OMk694oEDrLs1F+MPBWQ5xdXFNv4svEZG83jlAYT2r9BJieJ7
	 6Uw/2X86nzSmKbbJSCVb54tczWNZoMaLPIqTCTB8xw850/fYYC4JnCdRbWvbI31/fq
	 ysEqZoGUcAGC80WhySicKVCbVX/0K1ph7qE0sQ10o5/SIMgY9koWfswtPCNnK7xkRM
	 W4DHPBtIy6Zhl8Gm36Ex2AU0FKbwnbTg6py7HiqNLhIbpRxaGzS9TD/cU+q9N4Qo+g
	 WNiPMm0pc1EWGh+q0zSP7lJ0Wkpfj25wq5cHMv/qNml1lB4eefuONwRBjSG1NZSQUC
	 SkC2/WPePfSTQ==
Date: Thu, 24 Dec 2026 10:16:34 +0000
To: "kuba@kernel.org" <kuba@kernel.org>
From: veltoscore@proton.me
Cc: Felix Fietkau <nbd@nbd.name>, Johannes Berg <johannes@sipsolutions.net>, Kalle Valo <kvalo@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v4 0/2] wifi: mt7601u: add Access Point (AP) mode support
Message-ID: <yJ1exxjwNeMD2Gh6dSJnb1d6xf_64Gei6CJrYJgRBCKwqk8dn2ExMNToTGGNUUHAcqOPUwAIZJ6FnnLlCRGWRsEMCiMhhaFbzedTYL_iwGw=@proton.me>
In-Reply-To: <20261224-mt7601u-ap-mode-v4-0-737ce73381dd@proton.me>
References: <20261224-mt7601u-ap-mode-v4-0-737ce73381dd@proton.me>
Feedback-ID: 240210057:user:proton
X-Pm-Message-ID: c113161dc27929f953cf55f648ca75812a71f90e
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

Apologies, I missed Jakub's Nack on v3 [1] before sending v4.
Dropping this series =E2=80=94 thanks for the explanation and review.

[1] https://lore.kernel.org/r/20261223084939.7beeee79@kernel.org
