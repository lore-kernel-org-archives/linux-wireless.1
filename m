Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752482;
	b=hUo25w69rTbC++6gMHNeNbmcd6IAsVIBabE9EhFznlcb9bDPX18b5BD0DCaFp2QRbjqH
	 uttHhvxO6IFLEDaecWGBd0AVKl0891ipZPlHOknJPGUrIlo5ueNGajC2MV21t+1/J7oZy
	 UZfBHyHFx8vie+lva/HQ0yPjb+0QmKJhEBjJMyJiWA4oDo2O1GnU7CYNM1lcBDIbd99PL
	 a1PikBauSUQZpT6bcUiyC98OHsLEDBBCvHth4xPT/IwchjGYAZe7u/csnX3Bd1PE9wcTg
	 lS1gl4j1MKvmp/OaJ40RN91WEw9L4qMhAoJCn5SpuQHNRLGOCzE0GO/NsTkVODMrPBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752482;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=psVG0YTDRBwiXvobpU62Vc1L+EQpCl5A4tGZJX+1UGY=;
	b=EB8yV/whf2He2l8NlT810r2+xZDL1CVop3ni/4ZtEl+0v4cJERAHTK52pF4bGr9tTL8r
	 2C66ybHsLfAQD2C2NLXO5ykurCM7yKI8AJIX7HgznJlRWiSbYLxqDcuUF7CLar0zr3JX9
	 eLB4JxASMowbnwQPa6vjC+xBR4bAefgFO7DdbttUNH3Y9UDbcSwYcmzyTYV3CqraDrTrs
	 pMwNx/y94jVQ6Gscjtf0TTOb2GVI4ZOZ1cmnNwuVh3YKa/MIab5ilgjOfeckDg9tRranz
	 nYE7Siy99bX+4Hr3E0C97Y2Rxx5CUWmQHh4SJnMcWh8oWh5wCpl2IEtV4vRiH0mz5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Tja8Bc5N;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC052606A330
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 17:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC052606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Tja8Bc5N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796752480;
	bh=psVG0YTDRBwiXvobpU62Vc1L+EQpCl5A4tGZJX+1UGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Tja8Bc5NztDWg6cV1UN5nzukoHYHiCkEWtRbNQc9kWRU95UZWnksbpxvt/5CQAB+B
	 GCk77pUB1+HD7UpsbOY+V3pRqdwFiygmTIz+S4TUC2OHYbVNXFeRe0Tuiyfgb69f/7
	 ERKt07M6iTvwbMzTfonlHJZCHuvMY6xQynkNYBXiBfpY3r8unCL98SUctMCthIfS4X
	 a9ZLAWI3ponkIQv22AleEwklo1k4HzPoJagj57R2FjylsT6hjZ77RI3dWZhEHLvO9s
	 VONvyDTOR+iStPpWXMUy/N63UFWlQVANIO5MPIB6QturOWrVVNhR79zFd8sjBfZayT
	 +n3zUlLMpWPBg==
Received: from hermes-devbox.localdomain (unknown [100.64.1.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbeckett)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BB40F17E0945;
	Tue, 08 Dec 2026 18:54:39 +0100 (CET)
From: Bob Beckett <bob.beckett@collabora.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Bob Beckett <bob.beckett@collabora.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Po-Hao Huang <phhuang@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	matthew.leach@collabora.com,
	kernel@collabora.com,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next 3/3] wifi: rtw88: add a module parameter to leave crypto to mac80211
Date: Tue,  8 Dec 2026 17:54:15 +0000
Message-ID: <20261208175418.1256749-2-bob.beckett@collabora.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <179633181691.103641.4031921917735493662.rtw88-pn-guard-v1-3-reply@linux.dev>
References: <20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com> <20261203-bob-rtw-next-pn-guard-v1-3-49f5fb2b7473@collabora.com> <179633181691.103641.4031921917735493662.rtw88-pn-guard-v1-3-reply@linux.dev>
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

Hi Luka,

On Thu, Dec 03, 2026 at 10:03:49PM +0100, Luka Gejak wrote:
> If I turn this on during a download, a GTK rekey can move multicast
> to software while the download still uses hardware crypto. Turning
> it off again can leave keys in software, since ieee80211_key_replace()
> skips the upload when the old key at that index was in software.
>
> Could we make sw_crypto read only after load, like swcrypto in
> iwlwifi and nohwcrypt in ath9k?

Agreed, thanks. It's 0444 in v2.

Bob
