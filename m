Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963347;
	b=3vzjTzZ9fpJ54wpkdbiHT7LwkKaT+9gDk/CcHJpAPG1nt+71tLO9L/58gBuMlN12yCB/
	 ZOfDqbTNtLjRkqtpWEGGDIpf7MMMLNck1UIVVVl4pCBdfiiywoOPOseUN4/bL7wMpLy4u
	 x9lHPMB27n3j0Jx/5VnKVfkAm3wWORVd2dlS7mTMmvlwNrNTXBBd9yVr2FqjRd7yTBxQU
	 z72Ghf6phDoYTWD482ZNOETk9ayp2glJ/MYf79NIC3Z/AfhxKSXZaxc3pc2SatR2IodMo
	 BCbmnqk+sZSOW2P1go4TZWI77om0JiRlIb1GyEFitIZKXjeh9CwIibvjwVGEKK0/q5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4V2GNtlw0iIXxL+4d0Qw64XkFdVUsewT3zAPi9W9wcg=;
	b=T/LZ10u0469VKNTduCLdtFIulreseKEy/1FexJqHpQqMRagKdwY9YPo5O2dkEL3N9VwX
	 ngM7KhiGqQTkK5ClccZMvi3K9AXpRpefFRI0bA2c7YUEq3e1nDggVSuVAbcC8X9g8g+hd
	 Q0k9k3EEPJ6ifZrw9v1lfIrlFtSMsYQ/YBK7gRyLS5TZRC2cL9rooE+QpSTx3+nx/+1aS
	 MUUMLYy05FiQijxxSxdmkXLZU7W7l1y7r/rWfKpFveFkmlOH5DC+WjwfNsJ1hiz4gYkPr
	 2f8G8c5b7erNAIzccbkoS3/LVpos9KR7XOLa8QKd26h9hxNJidiMj55pZXy6IeQQLfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zGaSz3gH;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F78606A327
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 14:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F78606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zGaSz3gH
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c506a231b88so1264335466b.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 06:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963345; x=1796568145; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4V2GNtlw0iIXxL+4d0Qw64XkFdVUsewT3zAPi9W9wcg=;
        b=zGaSz3gH5dSDl+pr70vj++fDAmKIaYiNC0yfTRW/4K9ZmcFibOE3kJmhsz2OdIQqqI
         Qpb9SRyJL3Jn3eRyQMrrfPu3HEPhexQGFbDNYad1bXjTc244YtnZ5nTrnd5lBU1FP2fq
         /liuRCBLONMCmkzIAjQ3aBhSDqZ0Jri8SW+cvVCTtPIHtQJwG/C4cusSyAK8HjOQ8+NM
         gm+/stDcS/DVai3trJWoJD9XL0X0zHoJQvU8pTojSBjTHe00IYrsF+V4dcIzc6dT3EeT
         nEDrHtmJQQdQXvm3aEnUAungfrhlayMFItqveOXHNj6p6H4QkwXAeN7z4Xp+qnnoLFpL
         5PyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963345; x=1796568145;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4V2GNtlw0iIXxL+4d0Qw64XkFdVUsewT3zAPi9W9wcg=;
        b=cTKwJV7UVZnIvMEISS1w0JCEJ+0bPrgRVzyr1KrJew0ou47SMfHKvw9578wEYSltLj
         3Wus2roN4DiEbbuVw+TY+hcllAx8UrQLEvKSsrA5nXDCKC9zRWwZs3LeabKo9ewk+4Pc
         +hr+s7vA5Eh9eGPZ5FdVwMxeVuvdwBlNefPKaYabyrtW7WS17xaiTGOQIupHTjGRBWu1
         fbmsvAjeltE5iNC6hH+1YphvocfXijPPqObbCPzHqhL67LPh7pG2qwFPJNnvsM3msguU
         C/Hq+EoESupRVQm4Uk1iOYceBoZ8nTvEJZoo1BBb5Yc/EcxXwJerKC3X2424ZbBHTgeQ
         YE6w==
X-Gm-Message-State: APuU4Z+sM+fCKRyqIvU8TPZ2Ag78bk4n5gDLPwknxY7AB6RCu8nRbhWK
	in0raPw6bkkoTmpfez6PJ1PI3vi46PUpRi5uX3L1dx9Lb906x1xCIhxVDNWcP3GAdg==
X-Gm-Gg: AZFdTZeuNyXOTV+YR69DRC7v0Cxq6r5Hk0GSABVfZ6rVVOZh6akkegc6tfVFJGNXGUd
	uIv4WqYqG/lV/57iR/uCLDdD06Ybpj4yIgt5uOhKruzlKm7vBsSNbDtJjTQU5JV15TVT7saRaDy
	oSKkfkMDymRwyFvI/Qbvq5o/9ufjYQJw6LreZ2C9TF2XyNjNKXWiFaCLzzmL3ixiBXvf4tSx83Y
	h8B1RHS96vkE3/5xOzcdmX2jzH+TaNRU6EcSyvFnpPXfYwOq7UITgEMR1BZDaw2wvIgWa6p345d
	SCSOHyYs+U2d1wdqLo6+nabzj5/tJ8ASSswV8OU4mgm5tQd5yJBeiExr7ylBJH+icvkT/s2GHcE
	0FAZR29OhMXmJSz3Atgs3oRSbN49pJAG4o70N61BCd/EmLhFoLyvOL0Fco8xacpNTZSorVHEzH2
	6C0Phom5h73ugnzJURVu16fxP5HALTXd3Kb0IsmcilzxMYkXG6eo8FGW3YgFs6sn/SEx6LR5C3n
	RgpwnvArR/LcpVUwngsFzP7tTJLfZr95Y/DJ2Vyk65rqtfFE65uyaZqLwwNHsZqqnOCA+rYQVJi
	UBK7CUzub3YGkw5qNvzBERDY1SKVBSIPs1MorXQNgnPtZQu6qS5TXfBuTXC9Q6b9xXXM670/Z4r
	ZhbKwcj35bGS5vk4/z3LkB2JOtHFjti2dBNspIQbsF31W98hqJ9YztdwVxJEL1AlmrE8cCwv9j5
	/TuguHhJK5Ld26WcsUoNgagNBEPfsboDfgJ/sH5KkIaq2EN43acxLbcDp4hbcjWfECVMGWvxFcO
	0rauroa/uzwyHcjf1LcJNT542OMjIekruaf1a4nPAfaLdxls3kgEeDLaJ+nQx2sFRBgxyLvYXXc
	NQZuYljXGZP2
X-Received: by 2002:a17:907:6c17:b0:c51:3cb6:5b11 with SMTP id a640c23a62f3a-c513cb65d73mr2470233066b.49.1795963345283;
        Sun, 29 Nov 2026 06:42:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1114653966b.9.2026.11.29.06.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:42:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Subject: [PATCH ath-next 1/3] wifi: mac80211: let a driver set the AQL limits of a station
Date: Sun, 29 Nov 2026 15:42:17 +0100
Message-ID: <20261129144219.1443259-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144219.1443259-1-julius@bairaktaris.de>
References: <20261129144219.1443259-1-julius@bairaktaris.de>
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

Every station starts with the AQL limits of the radio, 5 ms low and
12 ms high, and only debugfs changes them. The driver can know better
how much airtime its hardware needs queued for one station. ath11k sees
how long each station's PPDUs are and when their completions come back:
a station that gets a 1 ms PPDU every 2 ms needs a few milliseconds
queued, and every frame queued above that waits in the hardware.

Add ieee80211_sta_set_aql_limits(). The limits are capped at the
radio's, so a station cannot get past the AQL threshold any more than
before, also after a write to the radio's aql_txq_limit file. Limits
written to the station's aql file take precedence over the driver's.
The writers take active_txq_lock; ieee80211_txq_airtime_check() reads
the limits with READ_ONCE().

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/net/mac80211.h     | 21 +++++++++++++++++++++
 net/mac80211/debugfs.c     | 19 +++++++++++++++----
 net/mac80211/debugfs_sta.c |  8 ++++++--
 net/mac80211/sta_info.c    | 37 +++++++++++++++++++++++++++++++++++++
 net/mac80211/sta_info.h    |  7 +++++++
 net/mac80211/tx.c          |  4 ++--
 6 files changed, 88 insertions(+), 8 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..a224e74b7ac2e 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -6954,6 +6954,27 @@ ieee80211_txq_airtime_check(struct ieee80211_hw *hw, struct ieee80211_txq *txq);
 u32 ieee80211_txq_aql_pending(struct ieee80211_hw *hw,
 			      struct ieee80211_txq *txq);
 
+/**
+ * ieee80211_sta_set_aql_limits - set the AQL limits of a station
+ *
+ * A station starts with the AQL limits of the radio. A driver that knows
+ * how much airtime its hardware needs queued for a station sets the
+ * station's own limits for an access category here. They are capped at the
+ * radio's limits for @ac, and @low_us at @high_us, so the radio's AQL
+ * threshold keeps its meaning, also when the radio's limits are changed
+ * through debugfs. Limits written to the station's aql debugfs file take
+ * precedence over these.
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
index e2ff3a242bb31..91c1ef0ded8f8 100644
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
index 5fda4771eee33..1e20b95e2ba49 100644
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
index cb9ecac25a9cf..671149eaca788 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4329,13 +4329,13 @@ bool ieee80211_txq_airtime_check(struct ieee80211_hw *hw,
 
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
-- 
2.53.0

