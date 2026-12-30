Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.3.145.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650899;
	b=vl6VRbIdwAGB+1dwud1p6xM98mI8S7uJkIx6Jk+utYDO7NfZVtaH8Nfzo5eEiN/4xEP2
	 FTUfjzJchwkjSueOPnGPULnq2MB7DztQdZ5ipNjZzoO8hAMBF3WHBoBv/L/n9jcA5MBOo
	 4FzL6F5neoNyRv/qMMa4SRz6WHI4GIAhfFwX3/BuZeT4SL9FkuHeq1VeCN4oWkPLDJQfZ
	 niIoUdg2zwPe8/2MGtBzGRa4Ca+Dh1kyAxRwXM3jxkSdxxTVdPeE0CV9SjEfKROpPJiyn
	 SkJ+I4jAledDoxdp6yK3B7C99wz+AvXFcCYqoyyRM1IX7FAtWoVBweRXn3RGmyzZjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650899;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject;
	bh=BizWspXn/aqNB3byKfom9N1OrKDeO91fDolIudkarwY=;
	b=p7yj6qUbexYNUOYhsVyy0XY/JJAnVYaGYJYe4lT9rBMSESR0gq6buHHEPlkpXal9kMMO
	 oKjogHiFzlWdy3krdKK4hfao4w6GuODRolMiqGQ20jKUfD+cgS6sb5VMPCb88h66c4jSw
	 LCjYrbnEStJ7L/nKihc+C28hqYAeGzr3+zpdvoAcEqVZ8YY5q2bKzmKFu9D3I86IsShVh
	 rUTOtg6lAiyq4wtIMN6D3YODbhi5qe6tVr2x1B+Mz8MYeGbxXq0FZG+/jzOUvj6JwjCV1
	 0wLio6J8m5KHeDlsJHTcidjLi7RtgpYF0DWjuFunjtS46HMV1ml9uXbqFDse7+eMoJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=srsheavyindustries.com;
	spf=pass smtp.mailfrom=srsheavyindustries.com;
	dkim=pass header.d=srsheavyindustries.com header.i=@srsheavyindustries.com header.a=rsa-sha256 header.s=mail header.b=Iv10Cvij;
	arc=none smtp.remote-ip=192.3.145.57
Received: from srsheavyindustries.com (srsheavyindustries.com [192.3.145.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp521r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47E1606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 17:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=srsheavyindustries.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=srsheavyindustries.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=srsheavyindustries.com header.i=@srsheavyindustries.com header.a=rsa-sha256 header.s=mail header.b=Iv10Cvij
Received: by srsheavyindustries.com (Postfix, from userid 1001)
	id 0C80CB6C9; Wed, 30 Dec 2026 10:14:52 -0700 (MST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=srsheavyindustries.com;
	s=mail; t=1798650892;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=BizWspXn/aqNB3byKfom9N1OrKDeO91fDolIudkarwY=;
	b=Iv10CvijC3Gaf+zk2SDZoBEwsrsfZ0R3/EmTAcTAepsRYTF0paH4VtGLThH6dniJakAME5
	/d9FPrzn19iGwTliPue/6FBx6sA3dCkDAjXez8FjqTC8/ROiEaFRFgnXBQj1J6jdFmiJoP
	JKn3+2/k/VJ07Z4G4cXPouDd80B0EWj25zUl1CHT61OSnGSMyr8WG6/GnoSwKqxOyHGptq
	nczN0s2vrd4aF8eT8FKY5f2EcnDuPsYvWXFXauHZAEsPidR/sd9tXTfMJp57OPefg2Ac/N
	fjkA3p9g1AWLFM8Q9Eu8rANwuoTGCCoxBbbTxlm30+f3kZkZRX/I1Qy687HWpg==
From: Mike Witkowski <mike@srsheavyindustries.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Date: Wed, 30 Dec 2026 10:14:48 -0700
Message-ID: <20261230101448.1162364.csa@srsheavyindustries.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH wireless] wifi: mac80211: read the next beacon after a public action CSA

Anyone in radio range can stop a client from sending data with one forged
frame. The client still shows as connected, and the block has no time
limit. Networks with management frame protection are affected too.

An unprotected public action frame with a channel switch announcement is
not trusted. If it asks for quiet, the queues are blocked anyway, until
the next beacon confirms or refutes the switch.

A beacon that has not changed never gets that far. Its CRC matches the
stored one and ieee80211_rx_mgmt_beacon() returns before it handles the
channel switch, so the queues stay blocked. The connection remains up
because beacons still arrive, but no data is sent until some element of
the beacon changes.

Invalidate the stored beacon CRC when the queues are blocked, so that the
next beacon is always parsed.

Tested on mainline (2026-12-28) with mac80211_hwsim, and on 6.18 with
mt7916 radios. In the radio test, a third radio outside the network sent
the frame to a WPA2 client that uses management frame protection.

Without this change, the client stopped sending data and had not recovered
when the test was ended after 38 seconds. With it, no data was lost. Both
results were the same in two runs.

The bug was found by OpenAI Codex (gpt-6.3-astra) while it reviewed a
related change. Claude Code (Claude Opus 5.6) wrote the fix, the test and
this changelog, and ran the tests on hardware provided by the submitter.

Fixes: 414e090bc41d ("wifi: mac80211: restrict public action ECSA frame handling")
Cc: stable@vger.kernel.org
Signed-off-by: Mike Witkowski <mike@srsheavyindustries.com>
---
A reproducer for mac80211_hwsim is available to the maintainers in private.

 net/mac80211/mlme.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index 4ea214e25..69e4e8f70 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -3468,6 +3468,8 @@ ieee80211_sta_process_chanswitch(struct ieee80211_link_data *link,
 		if (csa_ie.mode) {
 			link->u.mgd.csa.blocked_tx = true;
 			ieee80211_vif_block_queues_csa(sdata);
+			/* even an unchanged beacon must be parsed to end this */
+			link->u.mgd.beacon_crc_valid = false;
 		}
 		return;
 	}

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.34.1
