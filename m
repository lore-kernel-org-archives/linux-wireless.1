Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423580;
	b=X9JfEXVFhBaZp52voO9t8Q78A1WPRgNTaorj/qQMtHsQ2AAZ1lBAsMOlsZHiYAAaZqAU
	 xAly1hX+GuFmPO1nYLyUtoehrtbI9cnZ4mJclR4gctTJ+n979EOiY07pVNI3XY23aESjw
	 sMovWcrORE72NxR1vzVKTynTdr1qC1jZ2sUp5I5l96uqlCuNVK5LPBd/AfmHxxhVNU6Pb
	 6lxGCN1hfsglbTZk7kRxc0OutBFUgz5yrZ86ymyp6QyVirqicDWu1oDV0Q4XC5ErtzGv1
	 i3u7gtVH3hH4/g+X6YXQbv0SNTINuhSDrAI5ggQt6L+4CPwg1dVgI/aZOQJRsaYjpig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423580;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KUku6720w+ix15mvxqmFx6EHVaCD6Dt50hMm8z+xV9I=;
	b=0wmy0oDKjCRfX/n1gPc8K3XkSYW1yuhldzcLRtuJEejPt85nSGTNLujrUHbyTRGT9TY6
	 5+Al7nvk44bn9j59wXLh+NTPP4IGlqYOTq9zneNXwxdjC2SZpUIUWrpoju7AS8r/Z+Dx4
	 oSJENupQecg2ynXrPdSHEmhh05Ny3oaK9BFaom4qCjgWz3A3nn3zNgVSMDqugsHIxa0V0
	 bEH1Ty5llREPqn66q1b2EoDwUrGFdd8jSXZBzkgMniiYp48wyugbwmwwO+5/C6ZnPXbMt
	 UomujTWTt0FvotqbDm0KvtmR2s3D5JscBSdA7E80Zzdk9fRN106h8WQzIPCYftdHdCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=lFa7iz4b;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C7F606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=lFa7iz4b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=KUku6720w+ix15mvxqmFx6EHVaCD6Dt50hMm8z+xV9I=;
	t=1797423580; x=1798633180; b=lFa7iz4beSDO38o7+2wuwc87CtxQe2M5gN/InoQGP68KJSp
	NiWwULC8HDLmh3C3cArSbGV31ISEim4sXOQnjxO0S/lGxfaDQKk78KBynR0BUh30U5qInNJ/A/HyU
	9ErVLia1J8mKdn1LCrXipJy31L1gqxBuvJ6+jhYd1uSXjGBRhoOtICPmpB3MxA1N2cEAbewcBYWvI
	AO+K3mmnoT91UoNLNF0KI+yT6nq0bAfpckrBTHGO3PWkt+cGDJjSrLhgi6BuW+TpJt5jxgJj/kjZb
	YSHg9uiRbn7Z6+e6KhGktGWSQaSfrU9uyTtFwkkULH/ky0yIcsKp5EGP7TUk+YXQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnym-00000002gob-3ruz;
	Wed, 16 Dec 2026 13:19:34 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 23/30] wifi: mac80211: add a few more context analysis annotations
Date: Wed, 16 Dec 2026 13:13:45 +0100
Message-ID: <20261216131829.aed65933ee5d.I3997087c58ccdbdfd3df54f774d89dccb162bb6e@changeid>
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

