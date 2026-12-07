Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612543;
	b=rwbs0lldPLZCo+vl13f7T83Gm+AK+5pUOX8+A8M3r1yufjPAjSvWF5XPAdF6MBSzBBTa
	 i7Yj9DcDDpX+kzR9imYt6Kj/gdMVEEbBy5H12chvx94TqHdKvokbggj9TjsnL6puCyG1B
	 qKzMoHT1x9mujJ1ycbob7HWJDa3dZMfU7Kc/I746wABNFxQV8kB6jxZ2LSpyUkMLQV9OV
	 gi8tUieAlsX1TL8dxhtmUG/pn2jWG6hKt6UpeJBIFY9KFqYZCOfM6nFviftImP9svRXuR
	 pMTDCGPS0IlaATpRsuFH6GRbZtLQ1ur46U87MJJyycnYMmS2HdxSUj+fMjc/c6tov7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YhOQYuZBYwzjxzATJLfiIqmOeZeZLXTkZbDVgpjI1nE=;
	b=f/HbVLc6C0Z5i6QhQWMd6kRxYxakGxwDu/daSeSVX2iNttePkQtMDmRCR8oYZsuBfAUf
	 bRMeaHmRFyxX7jMk+5qCzQCZCOL8VyL25UkCDJp335FBMBuiq8tVEWEhtaFKALHvZGCmg
	 cTYNIhWXTk/6hvS6x2Nc3EZrjFzr4+cLz1CFbQC+TssXz3lb0ns8KcxlIuXV581GXruru
	 qH9k8TS6hG9bYLs7wQd/Boj3muHI7XCdgc7ZtyPpxvasJk6Zsxv2hrWi1P67Mhz2Ko4vf
	 oUu8N43tqDJI+hldqS0V0w6ZobrP2a2IF84Dx+O5o0RsTZ5vvxgdLtbIKp+cfbW00KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zUmk8Cv+;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C89606A336
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 03:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C89606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zUmk8Cv+
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c554097da5fso191469766b.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 19:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612542; x=1797217342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhOQYuZBYwzjxzATJLfiIqmOeZeZLXTkZbDVgpjI1nE=;
        b=zUmk8Cv+MMSccMPO1/3mdfsNpl94wKtHrYOWRrIR94uCz+0lTa5ir7tTle8rLh4vaK
         DDHkAVaYGDKGT6rYN+2Md/FfOdYwWx7EOjivS1nPFM1u6d7gwFZjAXQqJt3xoIhF7HeT
         V64ImbBQxq9Xp3aLKlzEkCqecPsGgfT7HL76/Tm7bW6s9ikTIaKS3L9CO4iTrzWqcNCO
         YK+ZNMCwgTXWlJFIpp5Tzp5AR4b0MkayaFx5AFOjl1m4E3cgkiRxXj1hpknfNjHmi8V9
         2EYI8erR40skCaoszdxb+inSS1MNsCY0Cb4mRC/KJCtHz/oOA8gYHG82QU7OPqYtyLSc
         WZOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612542; x=1797217342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhOQYuZBYwzjxzATJLfiIqmOeZeZLXTkZbDVgpjI1nE=;
        b=P6lIIOgVXSfy/6E0VCUpV6G4B02zDzW4p0nHadVEX1pzhLUPgvFtN0XdaV6kowxph8
         u++49JDEaeDseWq3V1HI0Swg4musxM22N54jFiXxnAD6NjRkBGuxdTEaXGSf0ul+/IVQ
         Q4Ih96yUnz/Nx7nvBcIdLVQNxbrXOUWRyYtJ3u6P7OBQDDNfW4zYZjQDgjs3LK36uRBS
         NLsHIxxtTf6gPD/JfJdjdGyr7UzGV4Vze160CUp4pyoEZPD+CsYphYJwPVOasV3+jwtJ
         u8i328GQnU0xm5vCPU8B+j9lrBFlarp/CTgsBRbY7E0XAVaQ88xKHLqNxXtqgDIdZFFn
         +zOQ==
X-Gm-Message-State: APuU4Z/5lnrUz94ZBPws5wyJLVOxjtQCCv/ftW73b4+5F5kf4/wW5XwX
	6xafXy4DuTtQAFzLIpNt9PItuVd/Ex74C42He7gd2vS9g50L+n+YDUPZLCnkEbgNVg==
X-Gm-Gg: AZFdTZc3iuPkaLbRx/uyjETRIP+oo2Aab4ta7FVQPMMMRIyiLQ+dk5IKJ+EBTifrV02
	ROjQePJ4DeJvnA4g6DWkrhuuRGO1QRlzSk2gv6MtKwQlx5ba8cr9yTz6ojycjNf66imXjOPWhqm
	SywtIrE1Kl9pl+CdY34jvcZXA3mrR2ChEXphCBoyNMwJ9eTXxLeu9WnEc+/DRNmH1H3fS0mvK54
	EscFuhse2FEUFdPmeivgCLWfrOemycwZJMXyuHJCLHhRXkdEgRpkez3CBnZIIABMGnVnTduBnk0
	UHGrIWM9UqEspio4ziK7tbN5JHrO16Dnif2RcVtpjK40HE3QSEZBB+wtpKAPShxvRcTFA1yspzR
	Ry9n27xuXEL28hopewYVkOoO6LmcU8a14/QQgqvANDdnXZSVgz0PyhJW725fFjbx8zJKqXMoZaC
	a0msCQFKRnThJJ1iJPoQXzlT6TdGPm8bp5owsSVS6Gmb8wUr82UiOZ9t3upw0VdBQDGEk4DSK4o
	bPZQeF4QwtnuXU+qSvxKV7Uop78fSUvv+3dkTgkE8Oxqt2sAI2CrD5O/vpjhds+lcftKsi6o4gb
	HsSFMXgmZEhX3DM1xOub3+uiWJyHvoYLWtPMuv0CtAqsD6JTltibw9Y1c84TH+SGAQ58038Bzab
	6/JA90y/bceAUHSYae6476yOS5DahekQbbYjMc4He/aZ1hyY0iAikzBILTMl7Va5jqRjHfZMK6W
	KqajKgKUFLwMezn2fi90osV/CZrLx9yjeP7TlyVHFyjuOmVBceLQyt+riQJl0XwwcuOoPPQJLqp
	M7is4INYz0kierK6E+AaTsHeXlUAF2oj2zep+qdguhyLnG7SS7Wgfg/e8PewQb2vgWW20837LH+
	M8OoEf1ABko=
X-Received: by 2002:a17:906:9c89:b0:c3f:dce3:20d5 with SMTP id a640c23a62f3a-c52621ff886mr543510166b.22.1796612541761;
        Sun, 06 Dec 2026 19:02:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:20 -0800 (PST)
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
	yaojiale02@163.com
Subject: [PATCH ath-next v3 3/9] wifi: ath11k: push TXQs from BH work
Date: Mon,  7 Dec 2026 04:02:07 +0100
Message-ID: <20261207030213.849855-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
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
v3: no change.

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

