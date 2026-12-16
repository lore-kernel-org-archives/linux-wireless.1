Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423018;
	b=wiQbRTwldEnRrvH3YBb4fDELLr2on67FZ0B6VzmSdMCZ+GvUHjjwvVUgNSCqxTSiJbLk
	 2pWH/PNc1eHxQEvRAPEe9+LoQ3wxDZhyPcoqZC8Jqty4LOLeHJUJ8D9kKgWpmN5mIBARy
	 S+THeF3s1tDA46A/Trty0KISOOUTFp0JpDMFaG+qJ1M1wGq0G55hS/91irRKnpaMWNXmf
	 0ZJLZbKhAPsG+VDO82teA6VVc3mkxF2EW03NRu+4Zj+f71SWcp/EBN5BEmRsV3lnYzNs/
	 Tnrc3hvHIi9qHeUqYJYvIjFv1lXgbW2GWb7iED2Ob9cmlPmPvrXiMPnc5+y0G+lWl2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423018;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KUku6720w+ix15mvxqmFx6EHVaCD6Dt50hMm8z+xV9I=;
	b=VrppWGRvhRA90nBrIQ2y/RK2ArJKzKECksPnE4o3EsnLirQuP3EmmfFQv/Pcb0S7NIcw
	 TlubSq62ihUcD4zqu45OA8bYtLTFgNCRvsY/m7crtAv6/b0OLyr6dfcp7VlVS5cLEycO9
	 08P/M8ZQMPjUGrX8A/cC9/tZUijFNH30Fcmk0kW4RnSNSsNY1xYJCwbL/eBE/U7IlFht6
	 y3ziu9+jaCpiW1mh20YxYDFYmNjv0IXK4SVzcskck4DXi2NusDQsQkx/WaZjXvtFHYDXZ
	 8tq9Zy6aSDyGVkRts5cjcw3C8FaUMPlSRjGnvqYBa9yKprpduoHMVS/fgjQjnlQiyhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=hTVEcC8q;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5E1606A329
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=hTVEcC8q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=KUku6720w+ix15mvxqmFx6EHVaCD6Dt50hMm8z+xV9I=;
	t=1797423017; x=1798632617; b=hTVEcC8qgV97GCKXVOmh+wW56YnfIO+BojLGeWtHh/WKGiS
	v39DA4mn9ItrmO9SmpDHV1RhXa+/VaAfJteWVNS1uOvris75ZZvT/90CWynCjcQSjNKvW1M5OFrp4
	XHvfVsPZKv1HqkPRZVmHSMs2wQbwzJtW6EjIYEoAiI6w7DOon4uA+llyhnE7sAoi/Tp49Zq6YY+h0
	ay3UPTtGfmf72nOlGBRYtT4DvdiWjGoI41BX+EmXS+mkPhtQYGr6LSJ3kkJN7LiGqPs8XNTEg0FKt
	Ad/Sg4uO1VybeN8nmEdv+nF/FFlmrKHPmNfeL8YH9gOzAtpZZtnbJakrk7lXV8tg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnpn-00000002aom-1D05;
	Wed, 16 Dec 2026 13:10:15 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 23/30] wifi: mac80211: add a few more context analysis annotations
Date: Wed, 16 Dec 2026 13:07:24 +0100
Message-ID: <20261216130817.f893da499fc6.I3997087c58ccdbdfd3df54f774d89dccb162bb6e@changeid>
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

The next commit will rework some internal functions,
which requires more context annotations wrt. when RCU
must be held. This goes even into hwsim (since it has
checking enabled), so do that first.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 drivers/net/wireless/virtual/mac80211_hwsim_main.c | 1 +
 include/net/mac80211.h                             | 3 ++-
 net/mac80211/ieee80211_i.h                         | 3 ++-
 net/mac80211/tx.c                                  | 3 +++
 net/mac80211/util.c                                | 2 ++
 5 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index 4703b6fc328d..297c427e6564 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -2318,6 +2318,7 @@ static void mac80211_hwsim_tx(struct ieee80211_hw *hw,
 
 void ieee80211_hwsim_wake_tx_queue(struct ieee80211_hw *hw,
 				   struct ieee80211_txq *txq)
+	__must_hold_shared(RCU)
 {
 	struct ieee80211_tx_control control = {
 		.sta = txq->sta,
diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 71ecfa20cd58..670e40bc39ad 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -7843,7 +7843,8 @@ void ieee80211_unreserve_tid(struct ieee80211_sta *sta, u8 tid);
  * In process context, use ieee80211_tx_dequeue_ni() instead.
  */
 struct sk_buff *ieee80211_tx_dequeue(struct ieee80211_hw *hw,
-				     struct ieee80211_txq *txq);
+				     struct ieee80211_txq *txq)
+	__must_hold_shared(RCU);
 
 /**
  * ieee80211_tx_dequeue_ni - dequeue a packet from a software tx queue
diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index 88dcff9eaa1e..abba74a235d2 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -2789,7 +2789,8 @@ void ieee80211_txq_init(struct ieee80211_sub_if_data *sdata,
 			struct sta_info *sta,
 			struct txq_info *txq, int tid);
 struct sk_buff *ieee80211_tx_dequeue_ps_release(struct ieee80211_local *local,
-						struct txq_info *txqi);
+						struct txq_info *txqi)
+	__must_hold_shared(RCU);
 void ieee80211_txq_ps_backlog_start(struct ieee80211_local *local,
 				    struct txq_info *txqi);
 unsigned int ieee80211_txq_expire(struct ieee80211_local *local,
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 12994ec275ec..dfd51cfe309e 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4124,6 +4124,7 @@ static void ieee80211_txq_mcast_ps(struct ieee80211_local *local,
 static struct sk_buff *__ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 					      struct ieee80211_txq *txq,
 					      bool ps_release)
+	__must_hold_shared(RCU)
 {
 	struct ieee80211_local *local = hw_to_local(hw);
 	struct txq_info *txqi = container_of(txq, struct txq_info, txq);
@@ -4337,6 +4338,7 @@ static struct sk_buff *__ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 
 struct sk_buff *ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 				     struct ieee80211_txq *txq)
+	__must_hold_shared(RCU)
 {
 	return __ieee80211_tx_dequeue(hw, txq, false);
 }
@@ -4344,6 +4346,7 @@ EXPORT_SYMBOL(ieee80211_tx_dequeue);
 
 struct sk_buff *ieee80211_tx_dequeue_ps_release(struct ieee80211_local *local,
 						struct txq_info *txqi)
+	__must_hold_shared(RCU)
 {
 	struct ieee80211_txq *txq = &txqi->txq;
 	struct sk_buff *skb;
diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index e65f2a9ccb33..d1f90759fef7 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -286,6 +286,7 @@ EXPORT_SYMBOL(ieee80211_ctstoself_duration);
 static void wake_tx_push_queue(struct ieee80211_local *local,
 			       struct ieee80211_sub_if_data *sdata,
 			       struct ieee80211_txq *queue)
+	__must_hold_shared(RCU)
 {
 	struct ieee80211_tx_control control = {
 		.sta = queue->sta,
@@ -304,6 +305,7 @@ static void wake_tx_push_queue(struct ieee80211_local *local,
 /* wake_tx_queue handler for driver not implementing a custom one*/
 void ieee80211_handle_wake_tx_queue(struct ieee80211_hw *hw,
 				    struct ieee80211_txq *txq)
+	__must_hold_shared(RCU)
 {
 	struct ieee80211_local *local = hw_to_local(hw);
 	struct ieee80211_sub_if_data *sdata = vif_to_sdata(txq->vif);
-- 
2.56.1

