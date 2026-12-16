Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422965;
	b=sElOwZod+9ODTA0jxVmIk8cbR8jOMIA8S77t8mVjcVr/Fv5LdfygtYXholxTiFdxMy8H
	 0R417+PxTXrhlhE3Yon6ibFuTxE7TbL9KbktXd3wsSDt25uyK3M7vtyQzx+eXnx4idic9
	 uSwJj9ElU60Hghz9lJo4V0JIMJv54WbBmFNrD1g0Dg7xzavbvq6rtU9SWpBbmXUC253eP
	 TMDOCwwLRWETqbA9+cNUFsGsK7dHCragbUiKj7K8bGjjvtTf7YltgcR5wNMUCLsUFzi+e
	 c6cn2APl3xgPpVU0TidPNP3VuYarWSYDxxbSyHL4xDQYwIMXbH6PqkHtzB0/NaI+sSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422965;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pvOClvKJq+RYy/0exE4SxySQXquJZwrKBhRtxBsrpEk=;
	b=osjiaSgrMPsfDDBRlyATwPWktrLSFdFqnz6ecxTMCr3gZqxR8pmohCGm//tihR3NUpn2
	 gL1HvP0M2s/ArkBrkWQhoLZuX2t6F4rzoL3H9W+nNL95LDpW5Me+YHPatuHirME8uIwCQ
	 RTu0Mj279XuVVy+6Flk7ALqQ7rhex0IO+RR4Gd/30sXxqDjo3GW4xD/TSeH+6aABKXgMU
	 uPmzq0+P7TBDDRIAkOy6gWJh7I1pn7BTgnRK5snNomy1sRJVWYlKNTwQ8EnzteI5IjatM
	 Sqmk/o8HLqOfHgpH9QORuMSsC0+xSjgm7idfD43tG+HjNUWlXeLeUtjxwfvgxf33UCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b="KUois/Qo";
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC025606A32D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=KUois/Qo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=pvOClvKJq+RYy/0exE4SxySQXquJZwrKBhRtxBsrpEk=;
	t=1797422964; x=1798632564; b=KUois/QocO9TzKRawNpxlAu9qwfD9jlPkvvR8aJIF7svcoy
	eCOE0ErCESJ5K7fabl1r7cn1OfluOPfRhJ3Zvkabmb/l2hfwBKUckCJu+zEzlTDbw57niqvJPb2WO
	lbVZDYf12iQng0sFCx73wNiS4vyGGfJS8p6DtviMbsUh538XriOhFJYxoCsRTN7e776noZ+cAmOG3
	EWsy3IDqnSycyvcaXw30K2ntyi/KBnBIrZCq4CqHdyNpkgdu1KtHp/jr5s1YC2knpz1D4IXUSvmfH
	jEy3gFQLQZv1ZACIWm/bxxWiCbc0owrsrPRf6AbYyf75oipnUEvqWCfhRDeVCwPA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnow-00000002aom-00FX;
	Wed, 16 Dec 2026 13:09:22 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 07/30] wifi: mac80211: use vlan-aware station lookup for pending TX
Date: Wed, 16 Dec 2026 13:07:08 +0100
Message-ID: <20261216130817.e3e24f82e8c1.Ie9de9b76dec315d40d2c3a5d6bbbfc4ed34f24be@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216120817.121243-32-johannes@sipsolutions.net>
References: <20261216120817.121243-32-johannes@sipsolutions.net>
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

From: Johannes Berg <johannes.berg@intel.com>

Frames on the pending queue that have been processed already
still need a station pointer, and we're looking that up with
sta_info_get(). That's fine now, but ieee80211_tx_dequeue()
switches AP_VLAN to AP interfaces, and for powersave I want
to release frames from TXQs via pending, so the lookup must
be vlan-aware.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index e56fd7389349..5387a2f8d197 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -5024,7 +5024,7 @@ static bool ieee80211_tx_pending_skb(struct ieee80211_local *local,
 		__skb_queue_tail(&skbs, skb);
 
 		hdr = (struct ieee80211_hdr *)skb->data;
-		sta = sta_info_get(sdata, hdr->addr1);
+		sta = sta_info_get_bss(sdata, hdr->addr1);
 
 		result = __ieee80211_tx(local, &skbs, sta, true);
 	}
-- 
2.56.1

