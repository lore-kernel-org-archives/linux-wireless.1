Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423032;
	b=L68uXNFIvJG+ZJH+urRMzRnxIb5LAJdqvAMUhRYzUUscpVgLYwb9E5rrZqw4EOhQyIQ6
	 36JYpQe9r7xHCO3u5sI4uA/1rR4nAlJ2Z1fzOkb8DaU7kf1eXkPLuq/p5j42+sugNObg3
	 9VQ0dNOFYP1WotYJ6ZWsCA7fp9cUoXR/avhOSUFFe2Z2SoUAIx1M1Tl9oxETiBYsKArTn
	 NTpnX9c3J3E9Wyi476EqgReheBP3mKAj28XUVYChhypgP61P8gpSKyNYhE2Z/5zu/yK9t
	 xNXM0dxkDiy+Zelac4IHd9rcKD5pGbLQZ6yvf0tjjH23ye7k31bWHlRWyOH5eagKIRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423032;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N8KLHvnhLZapjhERneEmgF5V2dWzh5xoaiVVL8Iy4cE=;
	b=OiNOhuV8N79D8Qm/q9QlNy1BfkMTWIaV4i01kg0PpgihX0y9PruLwv1Gh69Yy/zdXMK0
	 bXt4CoMXJvZCv+J1GD4ITHa77hY1w4HrP32xPlQbdESCKZpKkCrcRWcdToB9Yf2QxzQNN
	 1v1Ux0sVSue0jJf8DdUwI23iT26zENrpnNB2X4fVsH2QFlyzw0icZjikKcQ9V+ZKFJ+Jp
	 MWC8GPAnyT4qViPwUjc1qFhohF87dor+rzAlXssqSSqGquagJ7myuZXAqNM1sKf8fnaaD
	 WIrYckjBnGyIQFp/u1nh/N19RRHdQp6DmiXmC0neuj+LgOEbFQjihDywf8/fgpUNLnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=YwshRFHz;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD47606A32E
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=YwshRFHz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=N8KLHvnhLZapjhERneEmgF5V2dWzh5xoaiVVL8Iy4cE=;
	t=1797423032; x=1798632632; b=YwshRFHz3eqg6duZUPOl5ojqtk3jrVTFuSKUxqWRX61thAZ
	p53UJ5hFSzoggcrVTv66GEQukr2uyQherCdbLsDKmmx6FOU4TvBtoYERBhhgC38+JCJ52liSSZ51y
	tnAQGxMALYy/VwpFCnroAjjEFPj1HF/pTCZ9XU8I/T/w0WbVfmuS5t3NuacgjI41Nd/1jC6wFczNj
	hLbhMgYJ4SHGH3Qcg2Ize4bfl64+I79OXxhPAwxzTaJ/jnRBQ1TsRACVnedCHwEfpMR60mVTI+RDI
	7kDkt6KKVaQnYZ5OgfirztTPAqb0OX0tsVSDgNCt9OQ4X+spLEi8D9i8EVkxXOPQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnq1-00000002aom-2cP7;
	Wed, 16 Dec 2026 13:10:30 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 30/30] wifi: mac80211: keep fast-xmit for sleeping STAs
Date: Wed, 16 Dec 2026 13:07:31 +0100
Message-ID: <20261216130817.9fe219621db5.Ibf8e9fc5343954baea5117bb6557284637251ca9@changeid>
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

Fast-xmit is disabled while a station is sleeping
since we need to handle the header etc., but now
with all the previous work, this isn't needed any
more.

Remove the associated code, which now also enables
sending an A-MSDU as a poll response.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/rx.c       |  2 --
 net/mac80211/sta_info.c |  4 ----
 net/mac80211/status.c   |  1 -
 net/mac80211/tx.c       | 14 ++------------
 4 files changed, 2 insertions(+), 19 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index fb3753f04beb..2d5c1afeff96 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -1682,8 +1682,6 @@ static void sta_ps_start(struct sta_info *sta)
 	ps_dbg(sdata, "STA %pM aid %d enters power save mode\n",
 	       sta->sta.addr, sta->sta.aid);
 
-	ieee80211_clear_fast_xmit(sta);
-
 	for (tid = 0; tid < ARRAY_SIZE(sta->sta.txq); tid++) {
 		struct ieee80211_txq *txq = sta->sta.txq[tid];
 		struct txq_info *txqi;
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index 1537af76648f..a56ea43e79be 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -2113,8 +2113,6 @@ void ieee80211_sta_ps_deliver_wakeup(struct sta_info *sta)
 	ps_dbg(sdata,
 	       "STA %pM aid %d sending %d management frames since STA woke up\n",
 	       sta->sta.addr, sta->sta.aid, buffered);
-
-	ieee80211_check_fast_xmit(sta);
 }
 
 static void ieee80211_send_null_response(struct sta_info *sta, int tid,
@@ -2606,7 +2604,6 @@ void ieee80211_sta_block_awake(struct ieee80211_hw *hw,
 
 	if (block) {
 		set_sta_flag(sta, WLAN_STA_PS_DRIVER);
-		ieee80211_clear_fast_xmit(sta);
 		return;
 	}
 
@@ -2624,7 +2621,6 @@ void ieee80211_sta_block_awake(struct ieee80211_hw *hw,
 		ieee80211_queue_work(hw, &sta->drv_deliver_wk);
 	} else {
 		clear_sta_flag(sta, WLAN_STA_PS_DRIVER);
-		ieee80211_check_fast_xmit(sta);
 	}
 }
 EXPORT_SYMBOL(ieee80211_sta_block_awake);
diff --git a/net/mac80211/status.c b/net/mac80211/status.c
index 0e1d209f4cf8..4adc73fadad2 100644
--- a/net/mac80211/status.c
+++ b/net/mac80211/status.c
@@ -118,7 +118,6 @@ static void ieee80211_handle_filtered_frame(struct ieee80211_local *local,
 	 * when it wakes up for the next time.
 	 */
 	set_sta_flag(sta, WLAN_STA_CLEAR_PS_FILT);
-	ieee80211_clear_fast_xmit(sta);
 
 	/*
 	 * This code races in the following way:
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 994e8cb3a1e0..14942e6d213c 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -1331,10 +1331,8 @@ ieee80211_tx_prepare(struct ieee80211_sub_if_data *sdata,
 
 	if (!tx->sta)
 		info->flags |= IEEE80211_TX_CTL_CLEAR_PS_FILT;
-	else if (test_and_clear_sta_flag(tx->sta, WLAN_STA_CLEAR_PS_FILT)) {
+	else if (test_and_clear_sta_flag(tx->sta, WLAN_STA_CLEAR_PS_FILT))
 		info->flags |= IEEE80211_TX_CTL_CLEAR_PS_FILT;
-		ieee80211_check_fast_xmit(tx->sta);
-	}
 
 	info->flags |= IEEE80211_TX_CTL_FIRST_FRAGMENT;
 
@@ -3332,12 +3330,6 @@ void ieee80211_check_fast_xmit(struct sta_info *sta)
 	if (!test_sta_flag(sta, WLAN_STA_AUTHORIZED) || !sta->uploaded)
 		goto out;
 
-	if (test_sta_flag(sta, WLAN_STA_PS_STA) ||
-	    test_sta_flag(sta, WLAN_STA_PS_DRIVER) ||
-	    test_sta_flag(sta, WLAN_STA_PS_DELIVER) ||
-	    test_sta_flag(sta, WLAN_STA_CLEAR_PS_FILT))
-		goto out;
-
 	if (sdata->noack_map)
 		goto out;
 
@@ -4419,10 +4411,8 @@ static struct sk_buff *__ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 		 * is first since it's very unlikely.
 		 */
 		if (unlikely(test_sta_flag(tx.sta, WLAN_STA_CLEAR_PS_FILT)) &&
-		    test_and_clear_sta_flag(tx.sta, WLAN_STA_CLEAR_PS_FILT)) {
+		    test_and_clear_sta_flag(tx.sta, WLAN_STA_CLEAR_PS_FILT))
 			info->flags |= IEEE80211_TX_CTL_CLEAR_PS_FILT;
-			ieee80211_check_fast_xmit(tx.sta);
-		}
 	}
 
 	/*
-- 
2.56.1

