Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815826;
	b=vlm6c+bmy8dzXoWsBIqurW4xpbrOkaIObDcJOWOS/NaxD4KOp3yPAFUMoTjoZSvEWKQv
	 e1hAGogc8St5ZHjW7zhRxkJnYEOy1VbyxNy3R4XuS72ZuTgjXV25wnuhEIr/XpCk5bt0z
	 MyB3ccDUa8CcCXKNhzYU5SDQanv7KUaNiZYlGps05zenET+cMicZzMWzidjOnTLcVSBly
	 H32YDBRYfXQZF5cQWq9vUYb8CE9f6V/EGL3l3bvW85plYndApCpyFV0dk9WJdWyO8a2iz
	 rk5GRseXyJ5lZs7+WKF7xetyfc7lCb6bWMGExkYHgvYCkU5EBWRuhk8IPgVwORfc13A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hSfvjTjUaS8b+Y8bGFva1kXbjA8SJWOA3vrYiEWAUSI=;
	b=YepBZo28qx6NW8NN4SKzAP7Gi85p6XEnSRF/icnAkoXs7GUOtxtBiFUOz44PLeq3Lu7D
	 om4xhj1sxRxEegPhnh3yD/QyjXtlKUbc0eSq9MnDZ25uYiVpj6ZX0ksq7IzgEN57XZ+Gv
	 VrmiKs8Ykoy9sRZHgFAl3oBFPGI729OFo9HdMi73Qmpi+Z32bfvxeYFmTCcwFkWNrClZI
	 jlJsTA30yfhBV1IHSe8M1ESxycz1anG9KoZA27ZYylRr85FM7VPKW5vH/Do5FKejjb8RS
	 SkoVGjQz7bMtN0wa1U2OSISeu+C/ed2ZMc/+hCwQjijq1Cge3Po8RLOxJ7hr1baN8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=KQKsaER9;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3C8606A68C
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 15:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3C8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=KQKsaER9
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 7C6FA240101
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 16:03:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798815824;
	bh=hSfvjTjUaS8b+Y8bGFva1kXbjA8SJWOA3vrYiEWAUSI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=KQKsaER9QvnBO51DhWkyytEcPJYyTc3QTq1BpQ4fje1SqZf+vmol9ml7Gug89wVEL
	 lOZjRAYEg+63E0ODEvZTbVQrlvGBGwGefLasLRMNarUc+tBw9EzkeGSDGUTK6PL4gm
	 YmwZBbD3y9MNNHzn+Wc61NRqK9jJq72byrdN1V/7mcsdUIbXuqsLMk/WtVGpygW1wi
	 xJznIDe/5YPb2Qg7Q1HGbo4LFvBJ43MX14f7/l9OlBzy4LMkznMsQQw9cysa3CQfFm
	 EHG+I25CTbr4ZI8QhJJz5+jSlVQwryROh4fv5UMxZkbM09307jvzky5XD0ztrMuVIP
	 GkjS5m5K3OWVw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k16Ww1jLQz6v3k;
	Fri,  1 Jan 2027 16:03:40 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next 2/2] wifi: ath9k: finish a descriptor before it is linked into a queue
Date: Fri, 01 Jan 2027 15:03:40 +0000
Message-ID: <20270101150307.572389-3-nick.hainke@posteo.de>
In-Reply-To: <20270101150307.572389-1-nick.hainke@posteo.de>
References: <20270101150307.572389-1-nick.hainke@posteo.de>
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

ath_rx_buf_link() and ath_tx_txqaddbuf() fill in a descriptor and then
store its address in the link field of the last descriptor of a queue
the chip may be working on. On a weakly ordered CPU the store to the
link field can become visible first, and the chip can follow it to a
descriptor that is not complete yet.

Add dma_wmb() before the link is written. A queue that is started with
a register write needs none, writel() orders that itself.

Found by reading the code, no failure has been seen. On x86, where the
patch was run, the barrier adds no instruction. An arm64 build gains
one barrier instruction in each of the two places.

An AI coding assistant (Claude) helped to find the problem and to write
the patch.

Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
 drivers/net/wireless/ath/ath9k/recv.c | 2 ++
 drivers/net/wireless/ath/ath9k/xmit.c | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/recv.c b/drivers/net/wireless/ath/ath9k/recv.c
index 1d1114444ba3..cbd2b8ed98fa 100644
--- a/drivers/net/wireless/ath/ath9k/recv.c
+++ b/drivers/net/wireless/ath/ath9k/recv.c
@@ -60,6 +60,8 @@ static void ath_rx_buf_link(struct ath_softc *sc, struct ath_rxbuf *bf,
 			     common->rx_bufsize,
 			     0);
 
+	/* the descriptor has to be complete before the chip can reach it */
+	dma_wmb();
 	if (sc->rx.rxlink)
 		*sc->rx.rxlink = bf->bf_daddr;
 	else if (!flush)
diff --git a/drivers/net/wireless/ath/ath9k/xmit.c b/drivers/net/wireless/ath/ath9k/xmit.c
index c8b9ef6dd6f7..98ca00a21642 100644
--- a/drivers/net/wireless/ath/ath9k/xmit.c
+++ b/drivers/net/wireless/ath/ath9k/xmit.c
@@ -2069,6 +2069,8 @@ static void ath_tx_txqaddbuf(struct ath_softc *sc, struct ath_txq *txq,
 		list_splice_tail_init(head, &txq->axq_q);
 
 		if (txq->axq_link) {
+			/* the chip may follow the link at once */
+			dma_wmb();
 			ath9k_hw_set_desc_link(ah, txq->axq_link, bf->bf_daddr);
 			ath_dbg(common, XMIT, "link[%u] (%p)=%llx (%p)\n",
 				txq->axq_qnum, txq->axq_link,
-- 
2.98.0

