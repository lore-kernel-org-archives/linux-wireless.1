Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423531;
	b=uhraMp6x5xwMBFY96ch+6Z3lJ6lOm/rwl0ZHIDK0NMiyFKGIpGQmJhpaWsgVZHVWykne
	 497Z/iNi+PYQvu9CrJxnZNHuOU+BScOZIPqzREgXSHoKkgOs6kxAcCCqu1R4YQY91u17M
	 97aPf2hdvviATYUZK9cF9Aob+RK5TbmxNA2Syi2JZHa21bJXPKndCgTMpoPbnZ+ormWEJ
	 fRX5cOwvgjuGTa8E5bcPsWDRzK4KV4+HE/sGUl6usKe6oLnYbMSA3E1prS42ZkxGF1zUZ
	 DTJuKEf4Gm0tgwQNKwql0EoVjRT13FSDnUjodf/mDvY5f4zWUdyWmutQZR/CqHx+WoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423531;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pvOClvKJq+RYy/0exE4SxySQXquJZwrKBhRtxBsrpEk=;
	b=B2u/OPIspQrMILt2KSyEElRpcNtZtXz5fjnUIb0jYzAnV0r1nQihaaE7/EtzviONu9Yf
	 sDTU/M34QOhJEqm7/nM2RwdTZuFvU+//pz/17tBBF85PrqG1dT8T1JGm29FhSoi9zw8f1
	 7LybG2lBH82j7dgAh9aAGdwLEldIXVkkKdiEEulIBDkwHsUccVn0KJcEvciUtu8rrxzm/
	 PrOdmCQtJIo5dGZBe1d6F6+3f4o4aZS0INcHY4/1lYVWvQuZQc37qnka4hmq4XAkYQEGU
	 H2SFtzwI+YZzakch1Dl34WMz90KyCzuSUSdoH1BMkCRBqP7Rg04LTd1mqIVZECevWgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=tSYFTiWo;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6466F606A320
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=tSYFTiWo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=pvOClvKJq+RYy/0exE4SxySQXquJZwrKBhRtxBsrpEk=;
	t=1797423531; x=1798633131; b=tSYFTiWoZONwrp2lNVXdH0L19tAX7xjlavjIRFCjXsGid4w
	yJpIeQXLGDSJV9TG/aih5YjLpROR2MsEn09+kNS973keZkVwddwK+KxQTVSkKg7M3DB1M25pTmBa2
	glaL2mMTNf6GeIjPg3VYb7eJbztIirfG8IdVRQXCGdlK48K2InvE9fjOxjpyjXHKxj7YX9eSgjlDN
	FUJO62J6d2/UQAbtP+o/rwCU6PgnihQuWfK7iBxveIHTfi7Qx+Jp5c0ayulwpP+WnwXvUMN28zx4j
	BkfCZnw1Uns/MsNUjl5VDHFcNQLlByF+s3sdRDInJin7dLb9QaB/nrwTq+zZTqdQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdny4-00000002gob-1LNv;
	Wed, 16 Dec 2026 13:18:48 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 07/30] wifi: mac80211: use vlan-aware station lookup for pending TX
Date: Wed, 16 Dec 2026 13:13:29 +0100
Message-ID: <20261216131828.9efbf1923457.Ie9de9b76dec315d40d2c3a5d6bbbfc4ed34f24be@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216121828.123460-32-johannes@sipsolutions.net>
References: <20261216121828.123460-32-johannes@sipsolutions.net>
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

