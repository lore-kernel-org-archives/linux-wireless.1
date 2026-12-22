Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965388;
	b=ffqlSrYWwDnH34EIaiPNVzBKPm6x5M6xrQozZFIAhMIsGHsA4rm/4Feu5fSCue8iHE4e
	 hyaHft9CL16+SHiZ7kwe07LVFNiwggmUPMVRiwNw7GKHc3LenI3NzxyaONQ3XOa4Rzs9g
	 YQbqUS/lYnlZNBJ64DpXr22JXzLJq2RvNhsE1uI4SkLsVsww5LhNpedfx5M6thmTjur1/
	 +NB66MFkNFyQdmkaq9Y+nKAb1r9qiCN7jq0WJ1P/TN60HSOIoJormIJpKH7YH0tM2/K7V
	 RRx5AoMjDLm5IwCI6XaDJzx1NSuaK78A0Cc1lCnURedZXFpMq32MFcCciQDPiIHSUAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=otS8AeXd+7PYtxoORKJhCdNTcOhcsdmq+VFXUV7epfc=;
	b=yZGvIrwQcnvb8ZgfLkCVNhvRc95ipNPdvw2QcCD6NpjPwvTLagT/TF6c6hiybSNwULc2
	 vn0CBddqRtWWkaHLv3mibapdSy335Yh1+oRYV0vt2EQxFJ3woLQlPKuUmn65d9R3RG8ZU
	 uyxv6repREPPIienNKKSJ1sz4XlDhCTHwbqudAV3iUVPFGQvf+N4EIxucxJPrSb0hCMsw
	 79vayMH5bbB7z/ZBri+NGLdBAW1dnhjUzV8GYWZDydy8qvt4MfGfxhUVNOsR6w+iADKXD
	 QIRZ0cbWaz5zIhSLMz5TdXTdVL2PfN5kNF3gHPnqkQ0HHgHI4MvK0FLzZuDejToThig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtD2SDMs;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47D6606A68F
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 18:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47D6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtD2SDMs
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ec860521d9so884762f8f.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 10:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965386; x=1798570186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=otS8AeXd+7PYtxoORKJhCdNTcOhcsdmq+VFXUV7epfc=;
        b=vtD2SDMsb2YDk0OiD6gYtEW8X8zYC4yGUXezzMtPN+OuheXXE/RRQL8vk90L7j5MCJ
         ZOozrNih86Vq52qxQN72tYKfBWwMZvzpf4xI3Vc1rzXBoT0bcHBsLYvmTLRYrLvB8MH2
         8LYABO5FOQoRSTMgXgq70Paq9DyMOktFH01wjFd4GpcCmapIEUtEvC6YLOwVOk4ziNWp
         fzCswxp6kSi7NcOIXw+cD5NMcwQCt9fLZ2p0LI40G6MQmiudveCaW1RVOWubUSPp/4Yp
         2xIn8Ip58g/XiWLJuSZMCY0fERBkpK9QY6yE++pnofyVFTJOttCk2j8In3T8rDAgC0P6
         eZgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965386; x=1798570186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=otS8AeXd+7PYtxoORKJhCdNTcOhcsdmq+VFXUV7epfc=;
        b=mBjQEw+P/LyuXUi5ie2dR0h0x2BrG9n3BTzSeL4svTeael7nJPWbkaC31WOCD3LLg2
         dVq2Q51uW1qWpRLPo6jsipb9sqSa9hj02o1UdRkKKmMrfkTMz4/Ay+GmXLAP3TQEJkYC
         aSrC5h6EBVmh9SxNItdiceyuXHQZvSb3R0ApTdQMsDH0pDYn+1EQWQuHprplUH8UfAy4
         XiJhQBFUmI47Xj5wFhiepa2WOs7SwA4aW3q4UVjOChQV8mpoQiEZ4TqnKwB3fxJ+D/xc
         7I7UebY8wTqGVFcp1JWuZMTIfuolmTkkgkamh7uubvps12t0oA3O9otunnIDQFM9otIK
         a8xg==
X-Gm-Message-State: AB4q+uHWFgow0ShiEJqKek+YOWnHzf60rGR/Fdn1zr9aaCGJVa5NdIKJ
	1BTduVFJnX9CmNjqmNUx1EUVT7M4iS2W2q8DEG16T4E6t721TVYf7l++A4Ie5qI2
X-Gm-Gg: AZFdTZdlaWGW0GLORIbfK3T1iQVoX/LIUuiFbxxZk0l5V/ygrPfzFeCpK3nIYuTS4dy
	57+1qZ2ly4F3YBb/XUyEHr7H+rjg2Z8bfWruWuWXsZeMlAPGUHE3WO5HnkU+EtebNLbJdSfFPEJ
	lWplNoE5KDUE2T7+A6YZK3odXIlC6aT9KjTdVYclzh+eY7PxRT1ZgnTgC4FLVvU+85sU8fCaoJR
	ihpGY973BajNl5l/XVf39n99K8KtOTSy1nwjJINlklhB6YTRpmJTV2+onqvYgkew4nGfA3OUysy
	2glsRey76XW0Z7bUruGTGXBxXRFTQui8ppTrzCyKkfJ5dMQmo+BB0IyN+yKKC4dTXszdJpZlPpe
	AOXFDG1zCVLkk9lJp14GgceTlfAwkGLTdRGvhuaMc0JikzLlIUn4imsRifAt/+9YDQAUh1PZsjC
	NHaeuCu97ZkpcbB1xCUL4F84tLhU9nIt2qlsYUDzwn/G+y5fkZJogTptlIMDR5ytFOAYycrMzNS
	cH626N2lNEqfoQ9mrE69A9SCdWvl4jzNRV+i/zqYadP3rWzfNWQU9z2O37AZlYvcaVWE20P7nhO
	pY5Yy1uHTIHUkBhPrTbpiJufEJBotSjTJQbZCSDTgL3vDhbnjmuHmu6b3jb4KwnilAURJlFN2E6
	y5fOr+wtquwhCt+j4ydl8VjbLCOD6xqqDIGDKZ3OKzf9+xLFWWSITKtfc4vugmaWp4ZImbH0+lC
	hFzBojJryID+/xB0Eu9W8ZFOT10iFaD1oByZgmZw6fybRJGbVrYlA5T2EKbr1SJZQbQUHTNPbVz
	z8=
X-Received: by 2002:a05:6000:4b07:b0:4d7:a608:3795 with SMTP id ffacd0b85a97d-4f00dbfc839mr6118782f8f.23.1797965385709;
        Tue, 22 Dec 2026 10:49:45 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm4686155f8f.4.2026.12.22.10.49.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:49:45 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable+noautosel@kernel.org
Subject: [PATCH ath-next 7/7] wifi: ath6kl: stop the timers of an interface before freeing it
Date: Tue, 22 Dec 2026 19:49:41 +0100
Message-ID: <20261222184941.63865-8-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
References: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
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

The disconnect timer, the scheduled scan timer and the reorder timers of
the stations use an interface, but its removal does not wait for them.

Shut the first two down in ath6kl_cfg80211_vif_cleanup(). The stations of
an AP can still be in the table there, because closing the interface
clears CONNECTED and the simulated disconnect is then skipped. Remove
them, and drop the frames held for multicast when no station is left.

ath6kl_add_new_sta() sets the MAC address of a station before its
aggregation state points to the new interface. Swap the two, so that the
cleanup does not take the station for one of the old interface.

Always stop the reorder timer in aggr_reset_state(). Its handler clears
timer_scheduled before it may arm the timer again. The reset of all
stations in ath6kl_stop_txrx() is not needed any more, and it has to go,
since the timer of an unused slot was never set up.

The station table is shared by all interfaces and has no lock. That is
still not safe with two APs at the same time.

Fixes: 990bd9151927 ("ath6kl: Maintain virtual interface in a list")
Cc: <stable+noautosel@kernel.org> # part of a series, not tested alone
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/cfg80211.c |  6 ++++
 drivers/net/wireless/ath/ath6kl/core.h     |  1 +
 drivers/net/wireless/ath/ath6kl/init.c     |  4 ---
 drivers/net/wireless/ath/ath6kl/main.c     | 41 +++++++++++++++++++++-
 drivers/net/wireless/ath/ath6kl/txrx.c     | 10 +++---
 5 files changed, 53 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.c b/drivers/net/wireless/ath/ath6kl/cfg80211.c
index 33eea7dc7..a0295f492 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.c
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.c
@@ -3734,6 +3734,12 @@ void ath6kl_cfg80211_vif_cleanup(struct ath6kl_vif *vif)
 	struct ath6kl *ar = vif->ar;
 	struct ath6kl_mc_filter *mc_filter, *tmp;
 
+	/* their handlers use the interface */
+	timer_shutdown_sync(&vif->disconnect_timer);
+	timer_shutdown_sync(&vif->sched_scan_timer);
+
+	/* the stations use the aggregation state of the interface */
+	ath6kl_cleanup_vif_stas(vif);
 	aggr_module_destroy(vif->aggr_cntxt);
 
 	/* a pending channel report is not for the next user of the index */
diff --git a/drivers/net/wireless/ath/ath6kl/core.h b/drivers/net/wireless/ath/ath6kl/core.h
index b98a6ab13..d2cae0ed7 100644
--- a/drivers/net/wireless/ath/ath6kl/core.h
+++ b/drivers/net/wireless/ath/ath6kl/core.h
@@ -948,6 +948,7 @@ void aggr_reset_state(struct aggr_info_conn *aggr_conn);
 
 struct ath6kl_sta *ath6kl_find_sta(struct ath6kl_vif *vif, u8 *node_addr);
 struct ath6kl_sta *ath6kl_find_sta_by_aid(struct ath6kl *ar, u8 aid);
+void ath6kl_cleanup_vif_stas(struct ath6kl_vif *vif);
 
 void ath6kl_ready_event(void *devt, u8 *datap, u32 sw_ver, u32 abi_ver,
 			enum wmi_phy_cap cap);
diff --git a/drivers/net/wireless/ath/ath6kl/init.c b/drivers/net/wireless/ath/ath6kl/init.c
index b3052d761..f6068cf78 100644
--- a/drivers/net/wireless/ath/ath6kl/init.c
+++ b/drivers/net/wireless/ath/ath6kl/init.c
@@ -1886,7 +1886,6 @@ void ath6kl_init_hw_restart(struct ath6kl *ar)
 void ath6kl_stop_txrx(struct ath6kl *ar)
 {
 	struct ath6kl_vif *vif, *tmp_vif;
-	int i;
 
 	set_bit(DESTROY_IN_PROGRESS, &ar->flag);
 
@@ -1898,9 +1897,6 @@ void ath6kl_stop_txrx(struct ath6kl *ar)
 	down(&ar->sem);
 	up(&ar->sem);
 
-	for (i = 0; i < AP_MAX_NUM_STA; i++)
-		aggr_reset_state(ar->sta_list[i].aggr_conn);
-
 	/*
 	 * Interfaces are added and deleted with RTNL held. Holding it here
 	 * keeps ath6kl_cfg80211_del_iface() from taking the same interface or
diff --git a/drivers/net/wireless/ath/ath6kl/main.c b/drivers/net/wireless/ath/ath6kl/main.c
index 0f4c78838..db1d355f0 100644
--- a/drivers/net/wireless/ath/ath6kl/main.c
+++ b/drivers/net/wireless/ath/ath6kl/main.c
@@ -69,6 +69,15 @@ static void ath6kl_add_new_sta(struct ath6kl_vif *vif, u8 *mac, u16 aid,
 	free_slot = aid - 1;
 
 	sta = &ar->sta_list[free_slot];
+
+	/*
+	 * Until now the slot points to the interface of its last station, so
+	 * set this up before the MAC address marks the slot as used.
+	 */
+	aggr_conn_init(vif, vif->aggr_cntxt, sta->aggr_conn);
+	/* pairs with smp_rmb() in ath6kl_cleanup_vif_stas() */
+	smp_wmb();
+
 	memcpy(sta->mac, mac, ETH_ALEN);
 	if (ielen <= ATH6KL_MAX_IE)
 		memcpy(sta->wpa_ie, wpaie, ielen);
@@ -80,7 +89,6 @@ static void ath6kl_add_new_sta(struct ath6kl_vif *vif, u8 *mac, u16 aid,
 
 	ar->sta_list_index = ar->sta_list_index | (1 << free_slot);
 	ar->ap_stats.sta[free_slot].aid = cpu_to_le32(aid);
-	aggr_conn_init(vif, vif->aggr_cntxt, sta->aggr_conn);
 }
 
 static void ath6kl_sta_cleanup(struct ath6kl *ar, u8 i)
@@ -146,6 +154,37 @@ static u8 ath6kl_remove_sta(struct ath6kl *ar, u8 *mac, u16 reason)
 	return removed;
 }
 
+/*
+ * Remove the stations that an interface leaves in the table. Their
+ * aggregation state points to the interface, and its timer uses it. The
+ * receive path has to be done with the interface.
+ */
+void ath6kl_cleanup_vif_stas(struct ath6kl_vif *vif)
+{
+	struct ath6kl *ar = vif->ar;
+	struct ath6kl_sta *sta;
+	u8 i;
+
+	for (i = 0; i < AP_MAX_NUM_STA; i++) {
+		sta = &ar->sta_list[i];
+
+		if (is_zero_ether_addr(sta->mac))
+			continue;
+
+		/* pairs with smp_wmb() in ath6kl_add_new_sta() */
+		smp_rmb();
+		if (sta->aggr_conn->dev == vif->ndev)
+			ath6kl_sta_cleanup(ar, i);
+	}
+
+	/* if no more associated STAs, empty the mcast PS q */
+	if (ar->sta_list_index == 0) {
+		spin_lock_bh(&ar->mcastpsq_lock);
+		skb_queue_purge(&ar->mcastpsq);
+		spin_unlock_bh(&ar->mcastpsq_lock);
+	}
+}
+
 enum htc_endpoint_id ath6kl_ac2_endpoint_id(void *devt, u8 ac)
 {
 	struct ath6kl *ar = devt;
diff --git a/drivers/net/wireless/ath/ath6kl/txrx.c b/drivers/net/wireless/ath/ath6kl/txrx.c
index 9625fdebf..d741c6037 100644
--- a/drivers/net/wireless/ath/ath6kl/txrx.c
+++ b/drivers/net/wireless/ath/ath6kl/txrx.c
@@ -1842,10 +1842,12 @@ void aggr_reset_state(struct aggr_info_conn *aggr_conn)
 	if (!aggr_conn)
 		return;
 
-	if (aggr_conn->timer_scheduled) {
-		timer_delete_sync(&aggr_conn->timer);
-		aggr_conn->timer_scheduled = false;
-	}
+	/*
+	 * The handler clears timer_scheduled before it may arm the timer
+	 * again, so the flag does not tell whether the timer can still run.
+	 */
+	timer_delete_sync(&aggr_conn->timer);
+	aggr_conn->timer_scheduled = false;
 
 	for (tid = 0; tid < NUM_OF_TIDS; tid++)
 		aggr_delete_tid_state(aggr_conn, tid);
-- 
2.54.0 (Apple Git-157)

