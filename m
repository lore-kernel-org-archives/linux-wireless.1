Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032410;
	b=IDmvVVLezCVFeLN3uE3mlUO9VoYe6cTHZUBw5xK/kqPCd3MLe95r2rH5gb4JUmP8hlp0
	 T8O/pl1owXy7uqTIjxIkE04X2CGUUsWgY50k9dGDaEf/W0+mRMC68JvvaWI3XF+uKiDQd
	 JKX36GTCmGg8pfN9kPN61eDJQKW+sNyuMhYcyTyIkbKKdWn/5OhwWJcTGXPkyWOctZueP
	 ecs9qy9T0jNJTG0Bfp/5NszsanAqduZqf1Y/0EDaRyLcz2+qNkeBq32FiCiA4mLb6beP6
	 d97q8L7MU6TUPTzSAi8KdSA4QJWA0XobOqJq4w4AhqBPQN0wYJyZw+vbt3WdViKKyPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=;
	b=euRd9wysbPHV+B7v5IlZ9IgkqicK3TnK6YEGOQnFQrESdSpn0GQtgyINPChN5k/e6Tq2
	 q07fOOa8RvzEh73Qr3nnzwxvHFjLArzNQp9+2BfM46h3WrOj0x+dLHW7cT9rLzEctY0ww
	 gwMuaDZuWgrnoJhQU2ink/EOp1bmV/iqVLVLDuAmz8XnIBNK0c1HUiHxNMXofu3rUK3++
	 4vwv4L7bHImfpHpqGpGJ+UBMIE00yfShB6ZXQJ8VZShUgncaNvo4+CGQP5yGTTI8AT1Ft
	 1wiO+7+gOt+zo9ed0BIZ14D7YHi8WxigMJ6SYY285e4RmNDhrJfVnSNNwKaO4R2tNBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cjAOF25I;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E7F60A3816
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E7F60A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cjAOF25I
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59f95a796eso140416466b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032407; x=1798637207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=;
        b=cjAOF25I2lx17HV8ks9nA18R4FTHlHTXjzbNahP+7C8uoomtrP5HWBbZJbwIfKGxnu
         BixKsgm8YMhItcDWja51TC2UEdt0UPF21R/TIWvaIgiATd3ztq/TXzjUjK263k7Iqvms
         5zdnzP0FL1uHW6UU17z7+uTmVh8SRDuLAlQPecDb1dikebaOY6Dv4D/sAKZZ5gOwfmTK
         WzYBoU/GVS69tGrq0bBHCSreTGYfOPCr57Uy/+EGt+NWFLzi2SEgBI/MOUyI8PHS6wOw
         Mk4f59/GdGPJTvJlRcfNANjRIR2Z7oChfztIWq4OhP4lduo2L14EZXzkDLArClgSwFGZ
         3CIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032407; x=1798637207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=;
        b=qDiRDJVj3Cq7H46DG6qoivVOSCJ5xJcX5kXWBKoWzQJjxY01/+mrvOTxVk7MkMMia8
         1l2SYpt3KhXcDZqTNM2fQctNpWFJefVzAJLklmFNjTKCcbPagpDfXyTeFn8ZDiIhkqX2
         7gs7DlmF/hMPjKNMiPF10NkAdhbD5M6AQoj2xUlN3j9EFOOJYhWIlefoyXlSz4XayZqj
         hOVvLVYS4w8g4m9G6EJWennfuehtuG6gh/jei0TM3D9VGYG859NwD783Z3FWryt2NeX0
         dWfpgXavoJ8USRz/PabkvCSlc/p7sXXTdX/W6zeS9zvAbsFxni69/sg4AYgXRDTrGduy
         w6wA==
X-Gm-Message-State: AB4q+uGGlw1n5Ot3ZZUOEaDbokJL1K7hy6kyZzyDGXEMdOBBFGwi4MgF
	94NRnqOOk8hgR+ZIjwjFuazhD00nW+PKnMigXeTfZz3+BTItBbTvEbq62U7ZUboU9g==
X-Gm-Gg: AZFdTZe+gOevtDF48yTN//lwITb6UdZYwfE9TxprKT+mWORq7e2x9+Bk+It5aPETGbo
	E14JFC6RgnaU8JGGrf5PFGMesdPV1VVuP+tl6EcuDAgVN3Wkp9B4iLhtq3IL6WeFqYxmYKNxuGm
	eoEDP2Jdl1PLGemNB9ytLvZFTd+MIcYDwZ438/SifsHr/dA4mIRmxZxf0bIF7IHddUd909RSwc2
	bHh7zXGIteEDuvZTC78ELaffQGMVemaJwV9ByxREz4Ra6do0yugh903nEj4lawQ2DWR3Vxh5G6Y
	iNXCbWe9zbdykQ8vG6JnozXja0n+RzdbqdRZIlY1fBXhhc2XAsbwF6mxZ20cJ7M798u5U6Epurp
	vw88bJNm5D/b33APDRtdfadhoVug1rdEu2+/RmjUNLvMqiouEW5KoJkmwtUbb2Uc38jWz8EO78Q
	oOfsMNUOVVnEP7ttxS9IQpM3mAeadLSJzlwshAe5044IEJdchOXFUh6uX3MeAAuafJH807cZKMN
	4JtEQorSwHHQU3Sl+x1ulJFmPzSn3ooQKnA1y7vsB/CxTuU/Z2vYhpfJJe/nsBfyXwoN9w7TRrf
	wPUUFLM3Rey+lfhxwXsGF6KzT/9kOQ7+3TrsMx5ZIUgq1GXpcMLSb7Fxc00geVbVPVuo8wmTTue
	JoRY/CQq30h8anRwcaMnU6if+Ca0+dXRtlJa2ct1COi+pg2VKf1hLX6Uj/1xOhxOx91K5M8CYHn
	V72rggh9+/BlZZibeEVUdUnNdS36yzClXc53YcKNMlcEZ/EOcZby/7CnVXwXP/6diBNuCCKI1zG
	4wj/csovArk7fI2VgFcwBRnDLuyaQteFpZ2scX+Nwj8sIJNzQEJvX01p+Yw90hk1VF6BvQZJJSx
	KFVjL0l2ril+oWf9kC/YdLGBW7wUUBhz2cYaVoMNZDc7qg4Cpt+xMPQ=
X-Received: by 2002:a17:907:9614:b0:c54:e209:58bd with SMTP id a640c23a62f3a-c59ea963c94mr427069766b.48.1798032407433;
        Wed, 23 Dec 2026 05:26:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 09/14] wifi: ath11k: keep a peer the host has not deleted on a peer unmap
Date: Wed, 23 Dec 2026 14:26:28 +0100
Message-ID: <d457e579e4695e19f45e8be19e186a26493e087b.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath11k_peer_unmap_event() frees whatever peer the firmware names in an
HTT PEER_UNMAP message, whether the host asked for its deletion or not.
A peer the host still uses is then freed while the peer id and address
hash tables return it, and while its RX reorder queues and fragment
timers are set up.

The hash tables do not tell which peers the host still uses: when a
station moves to the other band, ath11k_peer_create() takes the old peer
out of them, and it stays in use until the host deletes it later.
Mark a peer as in use from its creation by the host until
__ath11k_peer_delete() asks the firmware to delete it, and let an unmap
event free only a peer that is not in use. A peer the firmware created
on its own is never marked and is freed as before.

No firmware is known to unmap a peer the host has not deleted.

Fixes: 7b0c70d92a43 ("ath11k: Add peer rhash table support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/peer.c | 27 ++++++++++++++------------
 drivers/net/wireless/ath/ath11k/peer.h |  5 +++++
 2 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/peer.c b/drivers/net/wireless/ath/ath11k/peer.c
index b30a90698544d..22bdb5c428898 100644
--- a/drivers/net/wireless/ath/ath11k/peer.c
+++ b/drivers/net/wireless/ath/ath11k/peer.c
@@ -8,15 +8,15 @@
 #include "peer.h"
 #include "debug.h"
 
-static struct ath11k_peer *ath11k_peer_find_list_by_id(struct ath11k_base *ab,
-						       int peer_id)
+static struct ath11k_peer *ath11k_peer_find_unused_by_id(struct ath11k_base *ab,
+							 int peer_id)
 {
 	struct ath11k_peer *peer;
 
 	lockdep_assert_held(&ab->base_lock);
 
 	list_for_each_entry(peer, &ab->peers, list) {
-		if (peer->peer_id != peer_id)
+		if (peer->peer_id != peer_id || peer->in_use)
 			continue;
 
 		return peer;
@@ -99,9 +99,9 @@ void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id)
 
 	spin_lock_bh(&ab->base_lock);
 
-	peer = ath11k_peer_find_list_by_id(ab, peer_id);
+	peer = ath11k_peer_find_unused_by_id(ab, peer_id);
 	if (!peer) {
-		ath11k_warn(ab, "peer-unmap-event: unknown peer id %d\n",
+		ath11k_warn(ab, "peer-unmap-event: unknown or in use peer id %d\n",
 			    peer_id);
 		goto exit;
 	}
@@ -307,15 +307,15 @@ static int __ath11k_peer_delete(struct ath11k *ar, u32 vdev_id, const u8 *addr)
 	 * have 2 peer with the same addr assigned to different
 	 * vdev_id. Make sure we are deleting the correct peer.
 	 */
-	if (peer && peer->vdev_id == vdev_id)
+	if (peer && peer->vdev_id == vdev_id) {
 		ath11k_peer_rhash_delete(ab, peer);
-
-	/* Fallback to peer list search if the correct peer can't be found.
-	 * Skip the deletion of the peer from the rhash since it has already
-	 * been deleted in peer add.
-	 */
-	if (!peer)
+	} else {
+		/* Fallback to peer list search if the correct peer can't be
+		 * found. Skip the deletion of the peer from the rhash since
+		 * it has already been deleted in peer add.
+		 */
 		peer = ath11k_peer_find(ab, vdev_id, addr);
+	}
 
 	if (!peer) {
 		spin_unlock_bh(&ab->base_lock);
@@ -327,6 +327,8 @@ static int __ath11k_peer_delete(struct ath11k *ar, u32 vdev_id, const u8 *addr)
 		return -EINVAL;
 	}
 
+	peer->in_use = false;
+
 	spin_unlock_bh(&ab->base_lock);
 	mutex_unlock(&ab->tbl_mtx_lock);
 
@@ -434,6 +436,7 @@ int ath11k_peer_create(struct ath11k *ar, struct ath11k_vif *arvif,
 		goto cleanup;
 	}
 
+	peer->in_use = true;
 	peer->pdev_idx = ar->pdev_idx;
 	peer->sta = sta;
 
diff --git a/drivers/net/wireless/ath/ath11k/peer.h b/drivers/net/wireless/ath/ath11k/peer.h
index 20c68ef523017..be2c703efb129 100644
--- a/drivers/net/wireless/ath/ath11k/peer.h
+++ b/drivers/net/wireless/ath/ath11k/peer.h
@@ -35,6 +35,11 @@ struct ath11k_peer {
 	u16 sec_type_grp;
 	bool is_authorized;
 	bool dp_setup_done;
+
+	/* The host created this peer and has not started to delete it.
+	 * Protected by ab->base_lock.
+	 */
+	bool in_use;
 };
 
 void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id);
-- 
2.53.0

