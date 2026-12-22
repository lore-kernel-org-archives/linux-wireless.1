Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967375;
	b=dfqi/lxrF2X4qltyHEGlV55Bl2tXV2ejZP5emQyB2Otk5q+UZlQr3yfC6q3RG4mBsEe3
	 NYq2Xj3G724w711ot8QH8hvnqxNOmXDZaL2fOUU7yI39/viYA0j+hhauc4fgbIIgX5Jqf
	 JqhBk28ZEQXxO0DTC6WlfmhshzSbmLJ6ea7p8wRq0lgO1kaIbid4LEn7h+AtIXgU9hT/f
	 nC5hZnbHofz6lyjfSZYGBaiQ0VgSWsz3lTrCkgpCGBlofmSrhDRnat/woqQxCrVwDKF8l
	 z4rKGcy+PMN628T2KuIaorZ3mcJcZLqf77wec1rFQaM9e9T/Sa02IV2ASk6xdNplrdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JRd9MPBvMqpzGqzATQIvRo73CCh+aHx0k7hxtJTqVTY=;
	b=RFvaemx2bqr4NrFlFugYhPt6tv+87gpRBdrjb3cowZ3a8R9l2RUVyJs2U3zHiou73jwg
	 oUJf/fdkRDm0VPVOXbGHc7vxrckgzpXmmudek23ilHLjJzPynTOE1J/M1yn4+MOth5RP0
	 yZF8okMP1JVhtHIXl0or+SVukTZBCLmcWrl9DXiuxb9NP0cMWwX4BfnImDNz5rtq7HBss
	 CO7LBo/rdPzc5lAsocbfH2IoEbL3IGFzwzxekLDc7aKOnLMKbQZ96fGk56qujzxGS4jYv
	 A3oCeZ9paMTdPRLCXpN9RFLNaxYtniAofmHFV+6+06J/cxiFaoijsmw68VQ5QDKBiSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="gJ/IaB3V";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7165606A680
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7165606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gJ/IaB3V
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c530a7692bcso143999166b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967373; x=1798572173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRd9MPBvMqpzGqzATQIvRo73CCh+aHx0k7hxtJTqVTY=;
        b=gJ/IaB3VwqFbOWy+nE/CYBeQX0OTnnv8Lo/wCib8K4cNz9QNOa3BpQ65xjVzuq2IGJ
         Moq2MO3btyNFSMsiOeGBQvoPDDEGlplKVUlc9CKS+0+NgkkE3R4jls1+qMcJgLY4TLEB
         M9i+kzvYC7G5zENYIihekQnPPmqKClV7QxmMe5Sj4I1T9hDPrUgq6QkZCYB+yGnUEahe
         j9JlWPkeRTOvgiStcfHLvniujfZK+xtoVpFWSr88+7xApAz0DWqThQ1VnfgTM3FiqUtA
         oeDO+wyLFAoO0vtL05Mh7I+hlB318C3q/4+wjIew4SU7qnAbLwoiswgThia8/ItXFBC3
         ofZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967373; x=1798572173;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRd9MPBvMqpzGqzATQIvRo73CCh+aHx0k7hxtJTqVTY=;
        b=TY3/DM2ducHlw8JENk/gbHtuZ7TFzW+GB3iE2ZI5AzvY/K9XWHljG3BJ/7IVmnLCxu
         8LaDpTNi9iTfb+jwmhEo1GFToqkzjO/QUTduj1KIcZaTZeMHZwK8IIdCR6PzJr35q5lj
         /0nXXfmTLgPFCHAOKy22B5sonxpgk8NjorUO3+xwY5lKwaxUmqBKVVFrtT9eYdIySQF5
         fF7XNtBjjGsddPnpQ3UogaBGaqCbcGOYJqRKJHQgaeeDpYRCXptF9MJb5bgIRKHFLrSz
         z41mZaL/yuhbhjXKM3lWXaxnX1lwYIb8vhTPB7VMeKd/cgF9LCGzA31LLpog+cl54Ihe
         1tfw==
X-Gm-Message-State: AB4q+uHhifokbZEzyS8veWaMlXleK6rFjv9sydXVO/zRjLBa0qPwkbB7
	WqskbiV0U6Yt4nNT03gHhjQqa61A8hkVuB7bNkhnFnKz8km6rdT2jXBoQvgh9qJa7A==
X-Gm-Gg: AZFdTZcN7QAsOxtJzCmzHbFBp7AO6k872VHF3T4XgbjfTa55VfG0gEZQX02oc7Uu0K0
	wkNzJqyBIzRGrYzJzudLQL/iO+MCRim/rdprAA8E4DcJaG24DWpAVcmtV7ZAt/WHgFt+C1yblDh
	AYhj+tjK7VoVKZAB5PZV1rlXgGeH/1xwfXCbZRWxFvnUBhGKH6ryb7znUV94rqqvYOub1Y0Y1Ho
	53RVQZRiEWaZSi6Pa0YoL2eRpE3J69NEPC7N65vToIzWMsWIu0l7gnZx0NRMNp//kpLDrQVKXo3
	g6uvFiZb2PRpDo7UrjqZtUVvRS9rEW51xuxZ+T9weqeT2882YQRFFICN5cbLvMo4VzCXxepwvKU
	4Cr/UPU259Kp6U1NnM8FeDHAELpaxp1Tb+NZJbLI8anFoUiA4aFMU7bbOzYHjUhg6zBTGCW7eTl
	D8mZ1iR4bOfiCsI3gcckrOJQlNnk0yJp3Doh9mbpmkK70tFdgxafl9fn5fv/MmzY60Gaa8KM7P1
	Zf4wRiHcx0Fd6eL3tmx4969mhkDScO53HLgyZ6KYQUab4yuUzIQiJRlSTjCjf1sd5Zef7DphOC+
	jDzq4BshCKWbSaNeXyKc4rWmuTXT7bdikFkvDOlC+5dQ6WJ1pUPP085DsGkHxGtnXqB3PWxQHGV
	aWwdEk9OpqY8TY1Yz+jJ0xstWp12RH338xH92SunIIQUXtGQ2hU9wh1DsAIX0T+hJkLUfp59X6S
	jyeagUEWqLwuH4IrJqdYeMjTJCmEK+ox7MiQPUJfkddoC0RvpsXoZ3sH0ZUM/8ijbPySlirwTns
	P5n85mZHaeHlNiDxaJJa4Ty7oWE6EGfW1kpaCEVAGJ1ivNgu1b8968tSJ02+sGBSlCw/by+NcvM
	rzqEapUuLITYVT33bSEZuZHtV0lDuZI=
X-Received: by 2002:a17:907:86a5:b0:c56:c70a:7fcc with SMTP id a640c23a62f3a-c59ea801397mr206655666b.15.1797967373225;
        Tue, 22 Dec 2026 11:22:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm279043866b.7.2026.12.22.11.22.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v2] wifi: mac80211: let drivers set the AQL limits of a station
Date: Tue, 22 Dec 2026 20:22:51 +0100
Message-ID: <20261222192251.300302-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Every station gets the same AQL limits, 5 ms and 12 ms by default. How
much airtime the hardware needs queued to stay busy depends on the
station, though, and whatever is queued beyond that only adds latency.
ath11k can tell from the PPDUs it sends to a station.

Add ieee80211_sta_set_aql_limits(). The limits of the radio stay the upper
bound, and limits set through debugfs win over the ones of the driver.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
The ath11k patches that use it are 2/3 and 3/3 of [1] and go to ath-next.
With them, an IPQ8074 access point under downlink TCP load delivers a UDP
probe to the station with a median / p99 delay of 10.7 / 21.1 ms instead
of 11.4 / 25.2 ms, at the same 84 Mbit/s (3 runs each, on OpenWrt).

v2: sent on its own for wireless-next, shorter message and comment, no
functional change.
v1: https://lore.kernel.org/linux-wireless/20261129144219.1443259-2-julius@bairaktaris.de/

[1] https://lore.kernel.org/linux-wireless/20261129144219.1443259-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

 include/net/mac80211.h     | 17 +++++++++++++++++
 net/mac80211/debugfs.c     | 19 +++++++++++++++----
 net/mac80211/debugfs_sta.c |  8 ++++++--
 net/mac80211/sta_info.c    | 37 +++++++++++++++++++++++++++++++++++++
 net/mac80211/sta_info.h    |  7 +++++++
 net/mac80211/tx.c          |  4 ++--
 6 files changed, 84 insertions(+), 8 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..cf7186fb54760 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -6955,6 +6955,23 @@ ieee80211_txq_airtime_check(struct ieee80211_hw *hw, struct ieee80211_txq *txq);
 u32 ieee80211_txq_aql_pending(struct ieee80211_hw *hw,
 			      struct ieee80211_txq *txq);
 
+/**
+ * ieee80211_sta_set_aql_limits - set the AQL limits of a station
+ *
+ * For drivers that know how much airtime their hardware needs queued for a
+ * station. The limits of the radio for @ac still apply on top, and limits set
+ * through the debugfs file of the station win over these.
+ *
+ * Context: May be called in atomic context.
+ *
+ * @pubsta: the station
+ * @ac: the access category, IEEE80211_AC_*
+ * @low_us: the low limit, in usec
+ * @high_us: the high limit, in usec, not 0
+ */
+void ieee80211_sta_set_aql_limits(struct ieee80211_sta *pubsta, u8 ac,
+				  u32 low_us, u32 high_us);
+
 /**
  * ieee80211_iter_keys - iterate keys programmed into the device
  * @hw: pointer obtained from ieee80211_alloc_hw()
diff --git a/net/mac80211/debugfs.c b/net/mac80211/debugfs.c
index 1a472e9d8cc90..7b28e2a893da9 100644
--- a/net/mac80211/debugfs.c
+++ b/net/mac80211/debugfs.c
@@ -285,17 +285,28 @@ static ssize_t aql_txq_limit_write(struct file *file,
 
 	guard(wiphy)(local->hw.wiphy);
 
+	spin_lock_bh(&local->active_txq_lock[ac]);
 	local->aql_txq_limit_low[ac] = q_limit_low;
 	local->aql_txq_limit_high[ac] = q_limit_high;
 
 	list_for_each_entry(sta, &local->sta_list, list) {
+		struct airtime_info *air_info = &sta->airtime[ac];
+
+		/* the driver's limits stay within the radio's */
+		if (air_info->aql_limit_drv) {
+			ieee80211_sta_apply_drv_aql_limits(local, air_info, ac);
+			continue;
+		}
+
 		/* If a sta has customized queue limits, keep it */
-		if (sta->airtime[ac].aql_limit_low == q_limit_low_old &&
-		    sta->airtime[ac].aql_limit_high == q_limit_high_old) {
-			sta->airtime[ac].aql_limit_low = q_limit_low;
-			sta->airtime[ac].aql_limit_high = q_limit_high;
+		if (!air_info->aql_limit_user &&
+		    air_info->aql_limit_low == q_limit_low_old &&
+		    air_info->aql_limit_high == q_limit_high_old) {
+			WRITE_ONCE(air_info->aql_limit_low, q_limit_low);
+			WRITE_ONCE(air_info->aql_limit_high, q_limit_high);
 		}
 	}
+	spin_unlock_bh(&local->active_txq_lock[ac]);
 
 	return count;
 }
diff --git a/net/mac80211/debugfs_sta.c b/net/mac80211/debugfs_sta.c
index 8d6b4a1bb8d66..5c4b39fe178c2 100644
--- a/net/mac80211/debugfs_sta.c
+++ b/net/mac80211/debugfs_sta.c
@@ -294,8 +294,12 @@ static ssize_t sta_aql_write(struct file *file, const char __user *userbuf,
 	if (ac >= IEEE80211_NUM_ACS)
 		return -EINVAL;
 
-	sta->airtime[ac].aql_limit_low = q_limit_l;
-	sta->airtime[ac].aql_limit_high = q_limit_h;
+	spin_lock_bh(&sta->local->active_txq_lock[ac]);
+	WRITE_ONCE(sta->airtime[ac].aql_limit_low, q_limit_l);
+	WRITE_ONCE(sta->airtime[ac].aql_limit_high, q_limit_h);
+	sta->airtime[ac].aql_limit_user = true;
+	sta->airtime[ac].aql_limit_drv = false;
+	spin_unlock_bh(&sta->local->active_txq_lock[ac]);
 
 	return count;
 }
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index 99d777b4930ae..d109c4292e386 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -2625,6 +2625,43 @@ void ieee80211_sta_register_airtime(struct ieee80211_sta *pubsta, u8 tid,
 }
 EXPORT_SYMBOL(ieee80211_sta_register_airtime);
 
+/* the limits the driver asked for, within the radio's; under active_txq_lock */
+void ieee80211_sta_apply_drv_aql_limits(struct ieee80211_local *local,
+					struct airtime_info *air_info, u8 ac)
+{
+	u32 high = min(air_info->aql_drv_high, local->aql_txq_limit_high[ac]);
+	u32 low = min3(air_info->aql_drv_low, high,
+		       local->aql_txq_limit_low[ac]);
+
+	lockdep_assert_held(&local->active_txq_lock[ac]);
+
+	WRITE_ONCE(air_info->aql_limit_low, low);
+	WRITE_ONCE(air_info->aql_limit_high, high);
+}
+
+void ieee80211_sta_set_aql_limits(struct ieee80211_sta *pubsta, u8 ac,
+				  u32 low_us, u32 high_us)
+{
+	struct sta_info *sta = sta_from_pub(pubsta);
+	struct ieee80211_local *local = sta->local;
+	struct airtime_info *air_info;
+
+	if (WARN_ON_ONCE(ac >= IEEE80211_NUM_ACS || !high_us))
+		return;
+
+	air_info = &sta->airtime[ac];
+
+	spin_lock_bh(&local->active_txq_lock[ac]);
+	if (!air_info->aql_limit_user) {
+		air_info->aql_drv_low = low_us;
+		air_info->aql_drv_high = high_us;
+		air_info->aql_limit_drv = true;
+		ieee80211_sta_apply_drv_aql_limits(local, air_info, ac);
+	}
+	spin_unlock_bh(&local->active_txq_lock[ac]);
+}
+EXPORT_SYMBOL(ieee80211_sta_set_aql_limits);
+
 void __ieee80211_sta_recalc_aggregates(struct sta_info *sta, u16 active_links)
 {
 	bool first = true;
diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index b4913b9a6244c..d345683ffad91 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -147,8 +147,15 @@ struct airtime_info {
 	atomic_t aql_tx_pending; /* Estimated airtime for frames pending */
 	u32 aql_limit_low;
 	u32 aql_limit_high;
+	u32 aql_drv_low;
+	u32 aql_drv_high;
+	bool aql_limit_drv;
+	bool aql_limit_user;
 };
 
+void ieee80211_sta_apply_drv_aql_limits(struct ieee80211_local *local,
+					struct airtime_info *air_info, u8 ac);
+
 void ieee80211_sta_update_pending_airtime(struct ieee80211_local *local,
 					  struct sta_info *sta, u8 ac,
 					  u16 tx_airtime, bool tx_completed,
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index ed12ceb05b216..f597c9a1871b4 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4336,13 +4336,13 @@ bool ieee80211_txq_airtime_check(struct ieee80211_hw *hw,
 
 	sta = sta_from_pub(txq->sta);
 	if (atomic_read(&sta->airtime[txq->ac].aql_tx_pending) <
-	    sta->airtime[txq->ac].aql_limit_low)
+	    READ_ONCE(sta->airtime[txq->ac].aql_limit_low))
 		return true;
 
 	if (atomic_read(&local->aql_total_pending_airtime) <
 	    local->aql_threshold &&
 	    atomic_read(&sta->airtime[txq->ac].aql_tx_pending) <
-	    sta->airtime[txq->ac].aql_limit_high)
+	    READ_ONCE(sta->airtime[txq->ac].aql_limit_high))
 		return true;
 
 	return false;

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0

