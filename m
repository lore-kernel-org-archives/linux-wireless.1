Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912241;
	b=fNOmgsUuUlt0vZMIb0X6uBfzSGF4ewlBLeF3R8qcspcO51aAKQUmTyxggup1qg9zxksx
	 tHmFWc19X++R14KaBlzbxAwptdjMaiw68L6+CAgCa3wMA7G1YlldweEjFhv3gaSxwltWi
	 gvRc5roaWpC8eN2flW5GaTj8INx32kxLFJy55bSfkwJ54NEPVOVH/hDM5ff+FEZ++2sry
	 ClTE1t6mIa92GlOLaLeQ+qv0vdzMarohIUtFB5USMgNYBlaLR9ei+wMVeceS9axBwMEY2
	 cr+y+Be6ihIrTjQdI3QljUKPRWwyiTQkPLXivveNUsBTgbi9wsz2ixPLFgCivkKBz/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CXWg/PTn+w0Yaj3BLRRIgN4Ltnucv/fTM5t3wX4zHSg=;
	b=TkRZUy0HruT7yYp0qmjcxgz8JeTZA5onByaxnpbBAo45oIXYfOTo0dNMISDZ33rzr8TN
	 3Ww95vcY6SP7WAw2jy9RzmhTisgxXZFu8uRdhCkFibQNXSnRBpY8QMlZuAYzog3zuQL0R
	 Hrcw+VOmjUGxeADTDzGbk9lymlv5JCMMXeRYdZWNT9eUAz0R8ZbZOzRkNezI39V+2thqZ
	 Rt6fYgMJa0M52N2YswxjTPCZ5d9/hHiBoAWEmaKvCGE1+hUEZKo3BiUCBt7Bzu8qNH4uW
	 EgVVhEverYLCrQeQL2HXzmg8hh79ojUJVOhC8gg+eei048CVSO7ctlVG63MpGXHUJNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ux7VAXga;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0251606A339
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 00:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0251606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ux7VAXga
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba38c41804so11016798a12.3
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 16:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912239; x=1796517039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CXWg/PTn+w0Yaj3BLRRIgN4Ltnucv/fTM5t3wX4zHSg=;
        b=Ux7VAXgapX+h5UH7rstbEmGFYEBOkCQXcj27M4gVMwxsS4E6bWdgkC89Sg7e9GPeNE
         6JVJ20M2iaB/VIHhPZJUqs5KLv6zK1eQQGLpkVvLAgCadErxTc6U8bhnBZIvu+s+V+TY
         3xtK74uRGh1UQcdo7eYhLvI3L5aLLScA4G1WLT07xx27CDGGbx5IIlMXdjuc4Eiqbey+
         VtKOGE+yjJSy9tjEQtJaFnCht5CLd9CFhJPNNnI1189KQ8FN573djUtaypuOGzQHI9F+
         A9XgRDpnDfaLYv59fU/54bdiRxFvNGvblWGVwMR7MgRVXOe4egpqSRXKp49i83JtTX5b
         lhWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912239; x=1796517039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CXWg/PTn+w0Yaj3BLRRIgN4Ltnucv/fTM5t3wX4zHSg=;
        b=FMnleEEdzQqQ5VUBXonouaWSiw5v/fMU5U50jm+hoQ/mr20IthGqNyT1E6R2uOpZrA
         e/Y/efRp33Bs0izZYD0C1Ul0aRHk5Ia7RUZHKq2U6mQkgvqO8UzcW+rtQnLU1hZkGipm
         /hBiwlEn9VwQXWLwz5isp+UeJdOGsGFMc1r1x/mXrhUQ1afywRGy64Bs/52cc4idVohW
         Wmtu7Utv3+55bgrHKQ29VpDdkrK/ARA6dQnOaKNmUYz+mQa0ukucTUdlrCDey4spEqJL
         +dTjIci6at1/0x6A3Y3gA3BZI9R/UhVBlFiXDqaH1pZawXmExV73B89Mv4GTZ4xOiuQF
         FkCQ==
X-Gm-Message-State: APuU4Z9LUVkp3LxdUOMwQi0Jub4upC7sIIOmW1Tuw0MIWIQZWbpxCdLy
	Oju6Q6ARZq/Kn+c11AxPTpl6UloNbOGxsNWQheUcd3324XKa9W78+oH4iAzuXNf3GQ==
X-Gm-Gg: AZFdTZdlEnPtbwFqWg1+6THM5jF2efIg5vV0TTpCiRchgK2CG551iUgyn3GxN4Cjl/I
	2jmCKNlKQS3zRzEDZwcTCcpVQbrNZGqT+oFs/VrSXfltQPLANLGKaksQw1/R6IGkdFuGkNN6/b1
	4it+l2SZ4vQ7h3sYnadKdP168yZE6MZvdOAK5l2j64IY3IgtWdCp4jkECP3d6dXSJCwfhH2L9Io
	8ef462MHFZQWAYm8jCx1KQdd/lqqpAnj2pRg2rWUfDl+xr3j/dGog5SraVgi39tcOAMjG6JUb0N
	fRg3I1aRmrn+xsScNsI8LjrwSEfs5Lq5HoD/0W/gRcrlBgUARJ3wO60rHckto+VRZ9/pLWgYCfb
	A0kB5XhChk/Bq/QxCPVOgFl/+gnD/ikVudQ33/j9EtEqVojzfYZrSHPimh9ihfLaJVBD3odVgsB
	MbdfJZLPkZSxPTzOOjeey2FmDhh2NsE/Trs++XtbvTWCLdKrSraFyuzwaLep1aWLpnoUaCJrBU5
	TtzcyFR/mQyF+XnUjiIafxhfi7JRDiqZ6wuFmCLAOuwMnLpH1SVfSuP0wx1L39gSnGzurUPcReV
	jrsqP2zY9HZ6GYxW+RcC0DNXQdY3dNVOz8fHwmFiDrYaId5JAlS0WeMqnCKMLds1Dyr6OBkzvfN
	+ZY1RGoh4M/cAfl4fVvO905WxeUluW8Ik1iXgq/WAFGaTuaGkecTmkO4/4ebY24x+8bfNgAmt6Q
	OodOsk/qt81bK/C2YMUbte8wV8bpKbFEIBBsIcITOODM2Ch5cwn+FWN21qzGK55SRjsY/7BKAzc
	BPcwAQV00XCL9DDJ0C/cSdVwfmWIQWu4UWha7eP7bSe89uRj/5LbojrbQZB5HA1nRj6xcjUdlDM
	rqIkMW9fM6Sx
X-Received: by 2002:a05:6402:1953:b0:6ba:ad05:3fec with SMTP id 4fb4d7f45d1cf-6baad054b87mr15615806a12.29.1795912239267;
        Sat, 28 Nov 2026 16:30:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 3/9] wifi: ath11k: push TXQs from BH work
Date: Sun, 29 Nov 2026 01:30:29 +0100
Message-ID: <20261129003035.214349-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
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

Each frame that the network stack queues from a receive poll wakes its
TXQ on its own, and the wake ran a scheduling round at once, so a round
handed the hardware a single frame and paid for the ring access, the
locks and the scheduler per frame. Record the woken access categories
and run their rounds from BH work, which runs after the poll and takes
every frame it queued in one round.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/core.h |  3 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 24 +++++++++++++++++++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index d28e0c043f5ed..078ae8448cf08 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -717,6 +717,9 @@ struct ath11k {
 	spinlock_t txq_lock[IEEE80211_NUM_ACS];
 	/* access categories whose round ended for lack of room */
 	unsigned long txq_starved;
+	/* access categories woken since txq_work last ran */
+	unsigned long txq_woken;
+	struct work_struct txq_work;
 
 	struct list_head arvifs;
 	/* should never be NULL; needed for regular htt rx */
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index a908d6afaecc1..cfbd80edeee42 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6794,6 +6794,7 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 	cancel_work_sync(&ar->channel_update_work);
 	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ar->ab->update_11d_work);
+	cancel_work_sync(&ar->txq_work);
 
 	if (ar->state_11d == ATH11K_11D_PREPARING) {
 		ar->state_11d = ATH11K_11D_IDLE;
@@ -10214,10 +10215,30 @@ static void ath11k_mac_schedule_txq(struct ath11k *ar, u8 ac)
 	spin_unlock_bh(&ar->txq_lock[ac]);
 }
 
+/*
+ * A frame queued from a receive poll wakes its TXQ on its own, so pushing
+ * from the wake would hand the hardware one frame per round. The rounds run
+ * from BH work instead, after the poll, and take every frame it queued.
+ */
+static void ath11k_mac_txq_work(struct work_struct *work)
+{
+	struct ath11k *ar = container_of(work, struct ath11k, txq_work);
+	unsigned long woken = xchg(&ar->txq_woken, 0);
+	u8 ac;
+
+	rcu_read_lock();
+	for_each_set_bit(ac, &woken, IEEE80211_NUM_ACS)
+		ath11k_mac_schedule_txq(ar, ac);
+	rcu_read_unlock();
+}
+
 static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 					struct ieee80211_txq *txq)
 {
-	ath11k_mac_schedule_txq(hw->priv, txq->ac);
+	struct ath11k *ar = hw->priv;
+
+	set_bit(txq->ac, &ar->txq_woken);
+	queue_work(system_bh_wq, &ar->txq_work);
 }
 
 void ath11k_mac_tx_push_pending(struct ath11k *ar, u8 ac)
@@ -10956,6 +10977,7 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 
 		for (j = 0; j < IEEE80211_NUM_ACS; j++)
 			spin_lock_init(&ar->txq_lock[j]);
+		INIT_WORK(&ar->txq_work, ath11k_mac_txq_work);
 		INIT_LIST_HEAD(&ar->arvifs);
 		INIT_LIST_HEAD(&ar->ppdu_stats_info);
 		mutex_init(&ar->conf_mutex);
-- 
2.53.0

