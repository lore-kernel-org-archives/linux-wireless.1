Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423612;
	b=aL9jwhr6gXEgTadNzuGpSIqxWXKIqQ4PdSspZQ5+icJsJTYyL6iUROVA6Ay2WmRJDphg
	 9ODZGcg8bPZQeB2XFX+1V/KfQ/V88fHAP8LtigE7aLEOeSxBJE1N0VEFXiUg96V3/xCgX
	 r4zmBVfYwcIAOOmHGi33X39e/QJRgB25iUVbCKs+2WNvRkkgNFVF6OFndzOkwXZTy4CB3
	 vxMayxPml/h0x51B9auxafuXZGLUc67Tj5pK9zeQJjJ8juxVvgiSyoLAHzXHCyjrTlHjZ
	 Dso2Jd1YGrU7PFWZu5eEC36moXuQx1AUsBjG921w2s7AcJ/qaQUm51fYDZl66QU/LIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423612;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N8KLHvnhLZapjhERneEmgF5V2dWzh5xoaiVVL8Iy4cE=;
	b=iuiczKUTU9DiKxdMB98MpJf1UZQFGTc3/0mwwXuv5l2zx6mw99ZEYjbz9ceeIsUrMFJZ
	 vAq7kgh+/7ttufO2VS1KHztufqwcNP6brCtAz2lwEdfsX79GzHm32/a4W4cpScQH2uyyu
	 YTIqQhG9Z1Rji866DcGStkdTowfxnw7xCKjvhPrF4Gd2xq8+kp0MrHbzgu14jZTo+L4qP
	 eZBg5NcJmbDakxkPCg2cN7qptLKkGr1KYGrADS79Gw6mCuoF2gn16b6aAFnh2t1Wx1Oib
	 pQVWrYF8YStxwnTGbufJrDSKJhINVon3Gs25fAmRaCj9feeiYf21QCfdG060rBivQ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=h6GAAl+p;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF93C606A329
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=h6GAAl+p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=N8KLHvnhLZapjhERneEmgF5V2dWzh5xoaiVVL8Iy4cE=;
	t=1797423611; x=1798633211; b=h6GAAl+puZXQSKcEc/TE5BS03nHl3tcAO1uRdEbz3fwwu5i
	RqyPJ1Z0ymuyTzxipOQrbWVXpiCTTQVmNEbwE45NskBe5617O8ZoKkz5cXg8j8oxqfNTPm49M9kQo
	fdGl/1DUax7EZRDnEUTQY7Tp8HNVrvwCeru8K31Fzs/91YN6VfcvgaKPcI1NCR9MFDCTmBzHHD9td
	2wHTpTP/tBAHPDO56SqQsBwbrSOniElXGK3Gu6m5p+wXAO+xcjvuy62TzNnqEipvS32TR9xJmqdHD
	j6ZBynTT6bXybyB2YJrq+nDT3u0QhUngcDrp4qcC4GcM6IVovkN7bRwrg73kU6fA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnzK-00000002gob-30Tq;
	Wed, 16 Dec 2026 13:20:08 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 30/30] wifi: mac80211: keep fast-xmit for sleeping STAs
Date: Wed, 16 Dec 2026 13:13:52 +0100
Message-ID: <20261216131829.2de0b70f4ab7.Ibf8e9fc5343954baea5117bb6557284637251ca9@changeid>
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

