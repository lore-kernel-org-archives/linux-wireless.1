Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851899;
	b=OTwoStBNd98QtsUiNh7D5Pit8qfUiU0lBev6OlrJQqJ7/R+iQ25QCLiUcsIU7ke+VvMN
	 +j6QfkI4wGgAer/rEW+x9RbwxR5m4avsEF8cIAJAexaZNeGRzbAy3slD7vI9ZzRyH8j6W
	 L2cRRlX7zAK65Z4uX3+Rnp14yeHcXrXMZW0W5NNP7qLbXfQSxBvzjOx/ynggv6yVi7+QA
	 5xnH+FLUe7cpieEbF91kwRCIQyRhWK5mDkuOFbCJHHUhTJtPcpc0xOWagXS1A7Cp0h7eY
	 KspsSUxNe/QRHR72Sf9mnCIiMy6Hk+9Br7KVhDWS8AZMH68UJN0A4J6ijdlmYDaL37A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=Y66KWMX6onCCUHSlOgXrqOA/LXgPIP19jfGDmoPs3PM=;
	b=aOHJ4ox6856sShpjlDDteBr2MSDXTFP9F/9Z/eGj3SG+tBy3ue0jz+clluHCsGDUnQYQ
	 pZfcAuyAlXPOSp18ztzF+i4BQinhfQltuQ/zgSX/cBlLTycC/QKmGtEtyWmpjd/mUOXJ6
	 6yNvaAcTZkLwvaMyx1tBeEp+zlqLMYZVS+L2SbhFvrfqh2zOWT9IWimu5IgXRHqg51vOK
	 xbFFw8EM5S5Ymjb/mVxJ+cVtEsZMcfWWP1Cfdz5gaVGFK9RNdFdLZPf7s20p8OhuZ+4To
	 alpCqJXIv3PomCrYAIRoGc7u26ghr6dXGZMXYt3RR6ONUcEcjvYJiNvfb9DYo3P7EdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=igylFtmy;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E03606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 01:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=igylFtmy
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 0D801240027
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 02:04:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798851897;
	bh=Y66KWMX6onCCUHSlOgXrqOA/LXgPIP19jfGDmoPs3PM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=igylFtmyFHjUdAKuejsKzRsig93ahq4FCJWk3CEcoBsum+d+zQ5+6K9MXg5KezoWF
	 INSOoiE5wz/aRhGJAJjerREodoU38hD84vWeiAXdPcQALMDecUJJ479su/fa/4ZJUl
	 JYN7JWBoMQYv78iXjDz5QSh9Npwzd4GjbPCQujtjhedvtGpQhgj9xXzJNJH5dBdkKf
	 i4X2sKav2KDKsZx0n3UaJYObqjSvhR0F3+5NtfYvKcy2qhrxTQ8f3S0s15SVL0EOTh
	 1ZR7/+l9jzbHqeHmGnszpVU9a+UqpG1/1NKVMsyX/5wyIxlyhRUOT3y5XGJbRqAPcM
	 Onz8Ktrs3htmg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1Msf1dc9z6tsb;
	Sat,  2 Jan 2027 02:04:54 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next] wifi: ath9k: fix NULL dereference for an interface without a TXQ
Date: Sat, 02 Jan 2027 01:04:54 +0000
Message-ID: <20270102010444.1715794-1-nick.hainke@posteo.de>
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

mac80211 allocates no TXQ for a P2P device, and none for an interface
created as a monitor without the active flag, whatever type it gets
later. ath9k_add_interface() initialises the TID behind vif->txq all
the same, with the RTNL held:

  BUG: kernel NULL pointer dereference, address: 0000000000000066
  RIP: 0010:ath_tx_node_init+0x41/0x100 [ath9k]
   ath9k_add_interface+0x108/0x1d0 [ath9k]
   drv_add_interface+0x4c/0x250 [mac80211]

Skip that TID when such an interface is added and removed. ath9k
reaches it only through the TXQ; without one mac80211 passes the
frames to ath9k_tx(), which takes a TID from the station only.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 50f08edf9809 ("ath9k: Switch to using mac80211 intermediate software queues.")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Tested on an AR9280 with ath-next (6c17058df513) and a lockdep kernel.
With the patch an interface that was created as a monitor and changed
to managed starts, associates and pings, and with use_chanctx=1 the
P2P device of wpa_supplicant comes up and the station associates,
three times each. The oops is from the same tree without the patch,
seen in both cases.

 drivers/net/wireless/ath/ath9k/main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/main.c b/drivers/net/wireless/ath/ath9k/main.c
index 07797cc89ee0..3c99fdaa67ca 100644
--- a/drivers/net/wireless/ath/ath9k/main.c
+++ b/drivers/net/wireless/ath/ath9k/main.c
@@ -1367,7 +1367,9 @@ static int ath9k_add_interface(struct ieee80211_hw *hw,
 	an->sta = NULL;
 	an->vif = vif;
 	an->no_ps_filter = true;
-	ath_tx_node_init(sc, an);
+	/* no TXQ for a P2P device or for an interface created as a monitor */
+	if (vif->txq)
+		ath_tx_node_init(sc, an);
 
 	mutex_unlock(&sc->mutex);
 	return 0;
@@ -1430,7 +1432,8 @@ static void ath9k_remove_interface(struct ieee80211_hw *hw,
 	if (ath9k_uses_beacons(vif->type))
 		ath9k_beacon_remove_slot(sc, vif);
 
-	ath_tx_node_cleanup(sc, &avp->mcast_node);
+	if (vif->txq)
+		ath_tx_node_cleanup(sc, &avp->mcast_node);
 
 	ath9k_calculate_summary_state(sc, avp->chanctx);
 

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

