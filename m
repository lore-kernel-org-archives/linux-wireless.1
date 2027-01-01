Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798847011;
	b=YY9KL5ptuAdtHQgqaRFIOygQKtV7CF9KKkAh+1Ve7okpc11TNBHXu3Eq0QnS6L6lOXdp
	 Cma+JORxbrFF9uh8Le7EyuGMXqTq7DHhnWZfP40F/uB4xgBf1H3zGULRnKN/eOBn6ceC6
	 Z/13Uf49AYdSP1T+KPuEmehY37j7MHKtLQSeOD4iweNpYwUX3mTM5tOp96oOlkyMTSwhu
	 0aMrYh2VK0KYYlz8X60iTkFK+Aj+9vzy0SanjLQ81MPvLwKBErEDc8rNv9mJRCovDbQNW
	 dHU48CyVIPt0XR6HP86srIZqkcwbADwU77E4lLhs8wH9Dj+c61A682kDKDOZSciLjQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798847011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=/II/tSL25Vd3UeUq+/5WaOwQU2dcE6OuD61TWaNWtwE=;
	b=4/5CCjnM9X7QlaNqFEwvZMSESKfy6z9gIQoTqik4LY6b81EzF/d7ToNt0UlOpm+YGRyJ
	 bnFwf6NNGYTxzEzCE+Sj7rARPSvy/9jyqmz5WIdC8ogijPjVbBl2H8oqydsYqclPsrCWj
	 yyCDmoIHWx2r/xagA6+1VyabjhKGFOEUxwKiTEU66cbBuS7GFmtQe7uIs8Mucz32k0GSh
	 AHXt9dy+/N6pEYzK8RRRcomy3B5h1uJu72wg7ku5G+0V0jt4tWIozYQngpic/Mcb0fkRS
	 k0Gur6mdyrfZgGQ7/c7eFpGEJrBIdVdOztNsiPPHYZYrMN9IfBRkhHTYSx+kg+1FpxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=dDXgEkjl;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91502606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 23:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91502606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=dDXgEkjl
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id C2325240027
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 00:43:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798847007;
	bh=/II/tSL25Vd3UeUq+/5WaOwQU2dcE6OuD61TWaNWtwE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=dDXgEkjlOa7ita+w6ni/Vr3mtISo8elEDVSs5Is9s64y6mVgvB/q+HQKz/B8r3fwV
	 b2nP6arcVxQeh24M3BLSMoV93ao4vQhS/sWWItBnqnFaP5FkYPqcK703hm3ly/i9bs
	 etsm85okRm8Y6oBhJCoBYriRCKxBGxOa1rxzrEr2oPFRReRMnEN/CtQEubjNW2YVZR
	 RO0Jwg7OXmnnIfvDu9VKRdVYS16M28YIYmgwgykb1Aq9tiRQryXifKq7PWcMYdeXh/
	 KFW/vQtZRc9Cv3VvsHkkp1jH76d5FqePTrqrkZz/VWv1ThEqrv2VsMDkuL9x8Yg1th
	 ATBUMoyvRROog==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1L3c4mpVz6trs;
	Sat,  2 Jan 2027 00:43:24 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next] wifi: ath9k: fix the aggregate limit for a TXOP limit of 32 us
Date: Fri, 01 Jan 2027 23:43:24 +0000
Message-ID: <20270101234319.1553701-1-nick.hainke@posteo.de>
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

ath_max_framelen() subtracts the preamble, 36 us or more, from the
TXOP limit. With a limit of 32 us the result is negative, -6 bytes for
MCS 0, and ath_update_max_aggr_framelen() stores it in its u16 table
as 65530. Every rate then gets a limit of 64454 bytes or more, where
the default of 4 ms allows 3296 bytes at MCS 0.

Return 0 instead: ath_tx_form_aggr() then adds no second subframe.

A station takes the TXOP limit from the WMM parameters of its AP.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: aa5955c36fc3 ("ath9k: fix aggregate size limit based on queue TXOP limit")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Not run on hardware. The table was computed in user space from the two
functions as they are in xmit.c, for TXOP limits of 0 to 255 (units of
32 us): the patch changes the 128 entries for a limit of 1 from
64454..65530 to 0 and no other entry.

 drivers/net/wireless/ath/ath9k/xmit.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/xmit.c b/drivers/net/wireless/ath/ath9k/xmit.c
index c8b9ef6dd6f7..4f26cac5e1a6 100644
--- a/drivers/net/wireless/ath/ath9k/xmit.c
+++ b/drivers/net/wireless/ath/ath9k/xmit.c
@@ -1148,7 +1148,8 @@ static int ath_max_framelen(int usec, int mcs, bool ht40, bool sgi)
 	if (bytes > 65532)
 		bytes = 65532;
 
-	return bytes;
+	/* negative for a TXOP limit shorter than the preamble */
+	return max(bytes, 0);
 }
 
 void ath_update_max_aggr_framelen(struct ath_softc *sc, int queue, int txop)

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

