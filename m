Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815828;
	b=L75I1JsPLgeC4xdDSEYD+KrFJIczMZkF5YNLOIdWrfD6h0UDUi/hvLBxfSzi0D7K6y8Q
	 34dMLGnxpnLv3ZJR0s/YcyMNut2VG4kVtm0hiYaw+KP2upxyEPmmZDrSwPFuZ3K0FRTps
	 WkVKcGvjglNIpwwCsyaQPLwHqcw1A7auSe/brfTEcgAeTBipZ4nOwZXAgRF93hlzRE6q4
	 W1rNQsFDNxL3RgSLwapqJlUivcXJgld5fgR1DXhC3BttR3A170ACojQDNqeDiJLGGviBB
	 5ryfjAfn0/PPUwQHARoIP2HbkpzByM1+YAusRJqtCv3lCl4x2fq0dt8TXPqmJDErPsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=vjzED+yYo5+HAGwrQ8L0sDO2RD6AU9vAf7nhFhQ2n2A=;
	b=mbzoLMRoShwxL1pcfkBYkRlCtpXVbOn3cNLG/wlUb+iqWRDgx7gGiQkTywa+/ozalwcs
	 tYymhLWIw5YhCQ+lVfqFcuQqtt8EVpgMnf8Xc4f93BM7lEL+ColeEstIWX3q+PplTu3l5
	 jQB2C0Zgu5elLnz4AvxzzSitDYfCiFzXBRLzSmHADJj+RBOaZ40yLQ9MmjhcN/6zzIP5Z
	 ICBlOcDdLI0Ez+/eTy3lK/w3vWN0ofLqLiMdaKp8RLnm4vE0BlcsRK6UlSCtsKC0dvXXE
	 CEOk5dvyBjcOIlsekrxRVbIZQyuSpYZT4oicCcdApacrEpXurKPQ384XIGYVn3oNvDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=kWQf+xxN;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3F0606A686
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 15:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F3F0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=kWQf+xxN
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id A7941240027
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 16:03:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798815824;
	bh=vjzED+yYo5+HAGwrQ8L0sDO2RD6AU9vAf7nhFhQ2n2A=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=kWQf+xxNQKZvHQVVLfxep1llOwgzscoKvKvdybdg3HVafcpKv7eBrz0yfYkyqXXbh
	 Wwz02dRcLsRqw2lwjjcxo+Sq9GgRNr1q1LwW80RdcPOqA1Bg5UCigneiTbOwcUksX+
	 q25zxDA62tRed3Go7Fo8pgXeBOxXmigIkMoVaQ8WvVcr9OxtIYDjzvBawRdodBNyjr
	 JMbIhxDHKN4X5rMFlS8Dmb1gwmctyP6LiHivBLS2W68uX2ZG9sROwK1DMSIeB8hCjM
	 StbInuCzg0n9ysgmQvGdQR3QnJcGG/6sFLpqkKYtDxT32A0RnLC0L4lN5FPzlmpFUf
	 a8RAzsHPu4YLA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k16Ws1y1gz6twP;
	Fri,  1 Jan 2027 16:03:37 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next 0/2] wifi: ath9k: DMA barriers for the descriptors
Date: Fri, 01 Jan 2027 15:03:37 +0000
Message-ID: <20270101150307.572389-1-nick.hainke@posteo.de>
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

ath9k relies on the order of its accesses to memory that it shares with
the chip by DMA in two places without a barrier: it reads the status
words after it has seen the done bit, and it writes the link to a new
descriptor after it has filled that in.

I found both by reading the code and have not seen a failure.

Tested on x86-64 and on arm64 (Raspberry Pi 5) with an AR9280. On arm64
the card was a station under TCP and UDP traffic in both directions for
17 minutes, 10.6 million frames sent and 6.4 million received. No
failure was seen and nothing appeared in its kernel log, with and
without the series. The arm64 build gains six barrier instructions, x86
none. The AR9003 paths were not tested.

An AI coding assistant (Claude) helped to find the problems and to
write the patches.

Nick Hainke (2):
  wifi: ath9k: read the descriptor status only after the done bit
  wifi: ath9k: finish a descriptor before it is linked into a queue

 drivers/net/wireless/ath/ath9k/ar9002_mac.c | 2 ++
 drivers/net/wireless/ath/ath9k/ar9003_mac.c | 6 +++++-
 drivers/net/wireless/ath/ath9k/mac.c        | 4 +++-
 drivers/net/wireless/ath/ath9k/recv.c       | 2 ++
 drivers/net/wireless/ath/ath9k/xmit.c       | 2 ++
 5 files changed, 14 insertions(+), 2 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

