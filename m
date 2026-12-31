Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710232;
	b=OzPq3cF8UqBgs2vk1ZrcBduvam9pbeaZ5Ix4oPXNdS5xqH7s2Cyl/R8XZ5Zew6b3jrlH
	 ewFy5lmxMO4hVNcGdmtMuWHMzYvGIibi1PP5I3nOgq7MJVHjVwYFzNqiTgLL1Xwmd7dJ/
	 rYZY8ou6v+ENUaT2yOw/D3NnOT65izhjP4MlL5EY0W2pEV2krJFnv94ERiiWAG1egMfZl
	 N6RAxNt3J9DakSSJYKU5dbpkw7Mpg8mMlkDwxG2qajoluvKRWXrA2wx79D9fG6mwTAacH
	 qViu4e0v2NsDTyo+mdXAC/2Lpz245uALu4daWxZM2jbiGWr63xRvV+yECadWivi3N9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=9rKuuWHtcfBgvcBkGDrN+3Igs0qvXso3udaZ4o+MAPI=;
	b=EaJzDWmYDLKBioFk4F/hFxKmwldETPIMbQ1C5hnBcraHQrShxEMKAsW9TUZGx0GKxn+w
	 mI71n//QFVNQYI6o7Oaz1GgfRcI6e56kDvWXgzS5TAqNCbiQ4iTwVnMugmlV4Cwt1kCz8
	 +joPym/0dUoVa9m6tnlFBGi5V0/mmn7+TAxvW1wKxO9UFaO7iPhuWc49z8xhJO8bdU2hq
	 q30btTzyCe3PPLK8UlrMFsB849+DvjhYQUzd3Y6EJhvO1p49oEL+OgkbAPDejZ3p5KFYQ
	 KfZSuTFTVcvngiU5LXpyGP65rHaMyCZgybTcUSqJlvnIq4EGA9HDQ1Unixm+8C1iFcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=J3IBgEgJ;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56A6606A684
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B56A6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=J3IBgEgJ
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 11403240027
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 10:43:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798710222;
	bh=9rKuuWHtcfBgvcBkGDrN+3Igs0qvXso3udaZ4o+MAPI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=J3IBgEgJV3uPCHYTXMw+MEntI1niVHpBYNWgdj5ovAeFu1gUpLDvisU65oJalqohI
	 gcN8gGM+VnbOP66GYjMg9Ja2qTGMNUcyxz0dJX+NUyDppiq+DpJs68huuRHuvjjucf
	 m91fjQ38kTI0hM76BpRRNmIeMdFCUiXj/MyLLgzdjnc0/yxX7QWCNYO3b2IlMKZYLv
	 c6GC2j/9lZSHLdJKyK4IIBcL6hc8nEOi/QwTqRGUJhX+Oq77lpjundmQluGExh0hCB
	 qxHx0dtyUWnFsqVsn/BRey9dernCbFPlQjMDHm2TNk7Aa47Wvnttuu0IRi4gtJtULu
	 dPmyGv0xFDQZA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k0MT41jcgz6v4c;
	Thu, 31 Dec 2026 10:43:36 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jiri Slaby <jirislaby@kernel.org>,
	Nick Kossifidis <mickflemm@gmail.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Thomas Huehn <thomas.huehn@hs-nordhausen.de>
Subject: [PATCH ath-next 0/2] wifi: ath: take the rates from ieee80211_get_tx_rates() again
Date: Thu, 31 Dec 2026 09:43:36 +0000
Message-ID: <20261231094315.591380-1-nick.hainke@posteo.de>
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

ath9k and ath5k copy the rate table of a station themselves instead of
calling ieee80211_get_tx_rates(). What that function adds for each
frame is lost: RTS for legacy rates above the RTS threshold, ERP
protection, the short preamble and control.skip_table.

Both patches go back to ieee80211_get_tx_rates(), which reads the same
table.

The ath9k patch is tested on ath-next on two AR9280 (PCIe) boards, as
access point and as station. I have no ath5k hardware, that patch is
compile-tested only.

An AI coding assistant (Claude) helped to find the cause and to write
the patches.

Nick Hainke (2):
  wifi: ath9k: take the rates from ieee80211_get_tx_rates() again
  wifi: ath5k: take the rates from ieee80211_get_tx_rates() again

 drivers/net/wireless/ath/ath5k/base.c | 44 ++----------------------
 drivers/net/wireless/ath/ath9k/xmit.c | 48 +++------------------------
 2 files changed, 7 insertions(+), 85 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

