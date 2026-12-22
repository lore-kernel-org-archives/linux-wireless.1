Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965386;
	b=y2LedTkuhp+bVwFSMzKEYr2p1Rtt/SbKKWgVJQIscnQUJEEGFnA+0J1t0ONz+INYcUaQ
	 nQq+R1S0Y4Mlfr26fmnE5G4p4ZGIuOULAY45tf1nSA2LGaUJjNKnbvTLjlRvfy1QMURTw
	 CwL+ZHYkK1y6P17N6/f8O7KKEzc2B7wBHUJJYbLKJdCEmmgwEBlY3CGpb9OLL/Updm5rG
	 FfL3Ki/2atN34gYTJqMldDoHsghOC0DhAiNADAUXrjvZyhDo7qKAsVP8Hv5kqIQmOYbRl
	 UwUSgAVQGgNxfSexSIYKpfNWlGD6ylvcdgMeEz13wN1RenZs/W0AnoNBBl1P//S4/kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KK2cYWX1gtWudc0dDUepbpEW4rJw+/7tVInvDR5Du+Q=;
	b=jVg1BAPsiihzE7Bsb9DEGelVtOCNNKZ8YILhm4OAWoi3ZXRhdwpbrpYueq3ADPd37Rh1
	 +ezxfUrHT2Gt5GrY7R5Q10634Svbg5DqHv3b8R+SU4O+r3jqorDklMaJghBCQRTIOBYA+
	 RkZSBbaBPBuSGAuNf3JH9zVALx9t73BixJYLeeA2UV8Rkjs3z/DaMPbrYD12Gc5cxLi3a
	 rh96MoyiUe/v8v1ab25Kgqp72/3QFU4Er+8TfIlzRDM9338PFFBdiaqwMBM0FV9icu7VB
	 F3HgK2WY57w+tZLDVgLtcKU9n7UYg4wr/utgqIBUFRYfnegxuRINOVEIa+PaEmrqsXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zr5bcB93;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C879606A682
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 18:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C879606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zr5bcB93
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff4679153so794634f8f.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 10:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965385; x=1798570185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KK2cYWX1gtWudc0dDUepbpEW4rJw+/7tVInvDR5Du+Q=;
        b=Zr5bcB93hQerC8WSKeXrvFu4pZIPf8NGaGOLKyD8pOVuCDieVkPxWQDkRg/liM3drl
         C3Q2WxEHUz1qqU8ju2+XVapuwlDm2b7VKvPPguPYurvSLFnMksu7AcIazyPCYxPXOFS1
         edHlJ6KBvwdDAKm2TYtq4MXJf4w9I2UtbW70JrDCT7/JV6VxsAiwC/5SHwYNTN6oKnh/
         0N0spPvRP6ILqSyMYP5k/+PNTXNDRive5I1EHqmy/RRkO5SkhRKerokzCw0xnrUFpobQ
         KpHUi91qHz6ACR5YUhNrutR8pefrhD4NdSJqdg2BxjA32B6RvnGjXXNN+AFjAcc2A9yi
         Vy8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965385; x=1798570185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KK2cYWX1gtWudc0dDUepbpEW4rJw+/7tVInvDR5Du+Q=;
        b=2pYg4yzpfWRNcyd7GXMwcXt0NQGuyQYcNXVROB/bh0ap+3/tkB9o3q24wTi63lb091
         JITK0o+yGdJ5t5AzFX0C8dqZs7QoDn1yqGpq3nrPYED+D+6F6A817ddQqjzkopP6+RwG
         OYyZRXfPwwLCIdFP4mR62BYwGNzNNXcAI8znC6kzu2uGNPdobMwnGpoifxpmqZJn1+jA
         MhyoXpHpFonKro4kmWg41AmIe/dtEKouLqz1AV6/O9N9l8E3Np04cRReztqFkPbXyPE6
         sZNk5mBuXOWbsXrJfLUgKWB1rHzznV6cPZMJSPR2cRoZDYT0fiWuX4bePq0NTH6+DUr4
         5jxQ==
X-Gm-Message-State: AB4q+uFSZYEApg9oXSVzPArsB+CNziXE+U9cOgmhUhkOr6OgIQKxZrvu
	iwo7/qwQ0OqSnnEeVW+/BlBH/ZjT41q8MznQZB3MbXIHubQrlfOcqGs4n/gfMu1x
X-Gm-Gg: AZFdTZe3falNRl35owoD95L/Br8z8efCNiVLsnFCSxFKNfID42KPaS5ctK7vuofOfJM
	tU7voj1p5PXXbQ+IROeTn5qLvtJQOdKiNLpm0qyc1ZoRtRyGQ6R0w6HL5DssdidHeAB8ibwkGnB
	s4X18YehVoXaR2KX1f45mcSBOwwqK8vGshEDrtxzbWVk2/TNAu8ZVGP3rWKZNSPOk/Btr0zrJn1
	uOZl5UenoPFi3zi0pKv5gyB7wJ3AZ9rAzIrRfVgK8J/Eft6vlxRPCkFuU+0OM0BNdNAubwdSirg
	8PGNZG4RIFTkD1aSyzLsalpcsHw+6ODVL0x9L+7j1SSDJLljJaIAeBu6YXdKIB15l0HiMtE5dEQ
	wbFZZDZxI3LYAJJnCrM11u/KJYNlEJCi+Rq3lOmRaPdFjOeEbPRh8F+JcIYgCC+1F2guYfnUJt3
	aIRi49EsXmJdJPiZVm9nMNz45M6LD22rm7dhXpmqI/46/7lSWOsR4lDKGIDYX1tkxupzhC90bTk
	WEKr18MPIBFt+L58D2F8zVFA5IJ63fSOfmGvhZZ9rF+ySchOyJYMRHrbAVB7VP7dO8QTbibtn1e
	uFLHeivZZrgJMY0tyRcAeG55TgMwE6IFh8XMRT2qSkAnqij07yyqj0mpfVaVOf/2D2rMRaSthOP
	nkz4i3dv8MO/+CcVCY7ZGcb8G0eamH06mUsoU1oEAHo8RyR2NT7JR8b2CbT4OXIjPgpyT5wcV7Q
	mJZIzofPBwpHGJQNSK7jRLzkrAG18UYanOeNAxrgdheKgY7V389n2ZznR4RJ8/5hoRJJX/47pwp
	z8=
X-Received: by 2002:a05:6000:2681:b0:4ef:dbab:1696 with SMTP id ffacd0b85a97d-4effe8c38c1mr5589109f8f.18.1797965384964;
        Tue, 22 Dec 2026 10:49:44 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm4686155f8f.4.2026.12.22.10.49.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:49:44 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable+noautosel@kernel.org
Subject: [PATCH ath-next 6/7] wifi: ath6kl: wait for the users of an interface before freeing it
Date: Tue, 22 Dec 2026 19:49:40 +0100
Message-ID: <20261222184941.63865-7-pepe.schlehofer@gmail.com>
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

The receive path and the transmit completion use an interface after
ath6kl_get_vif_by_index() has dropped list_lock. The interface can be
removed and freed while a frame or a firmware event is still handled.

Make both paths SRCU readers, since event handlers can sleep. Once an
interface has left the list, wait for the readers before it is stopped
and freed. One SRCU domain serves all devices.

The removal waits with RTNL held and can hold the wiphy mutex too, so a
reader must take neither. The report of the AP channel was the only one
that did, and it now runs from a wiphy work.

Fixes: 990bd9151927 ("ath6kl: Maintain virtual interface in a list")
Cc: <stable+noautosel@kernel.org> # part of a series, not tested alone
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/cfg80211.c |  6 +++++
 drivers/net/wireless/ath/ath6kl/core.c     |  2 ++
 drivers/net/wireless/ath/ath6kl/core.h     | 12 ++++++++++
 drivers/net/wireless/ath/ath6kl/init.c     |  2 ++
 drivers/net/wireless/ath/ath6kl/txrx.c     | 26 +++++++++++++++++++---
 drivers/net/wireless/ath/ath6kl/wmi.c      |  5 ++++-
 6 files changed, 49 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.c b/drivers/net/wireless/ath/ath6kl/cfg80211.c
index bd5ecbdbf..33eea7dc7 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.c
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.c
@@ -1632,6 +1632,12 @@ static int ath6kl_cfg80211_del_iface(struct wiphy *wiphy,
 	list_del(&vif->list);
 	spin_unlock_bh(&ar->list_lock);
 
+	/*
+	 * A frame, a firmware event or a transmit completion that is being
+	 * handled can have looked the interface up before it left the list.
+	 */
+	synchronize_srcu(&ath6kl_vif_srcu);
+
 	ath6kl_cfg80211_vif_stop(vif, test_bit(WMI_READY, &ar->flag));
 
 	ath6kl_cfg80211_vif_cleanup(vif);
diff --git a/drivers/net/wireless/ath/ath6kl/core.c b/drivers/net/wireless/ath/ath6kl/core.c
index 648110cd3..482e8f391 100644
--- a/drivers/net/wireless/ath/ath6kl/core.c
+++ b/drivers/net/wireless/ath/ath6kl/core.c
@@ -27,6 +27,8 @@
 #include "htc-ops.h"
 #include "cfg80211.h"
 
+DEFINE_SRCU(ath6kl_vif_srcu);
+
 unsigned int debug_mask;
 static unsigned int suspend_mode;
 static unsigned int wow_mode;
diff --git a/drivers/net/wireless/ath/ath6kl/core.h b/drivers/net/wireless/ath/ath6kl/core.h
index 6351fe9b0..b98a6ab13 100644
--- a/drivers/net/wireless/ath/ath6kl/core.h
+++ b/drivers/net/wireless/ath/ath6kl/core.h
@@ -23,6 +23,7 @@
 #include <linux/firmware.h>
 #include <linux/sched.h>
 #include <linux/circ_buf.h>
+#include <linux/srcu.h>
 #include <net/cfg80211.h>
 #include "htc.h"
 #include "wmi.h"
@@ -903,6 +904,17 @@ void disconnect_timer_handler(struct timer_list *t);
 void init_netdev(struct net_device *dev);
 void ath6kl_cookie_init(struct ath6kl *ar);
 void ath6kl_cookie_cleanup(struct ath6kl *ar);
+
+/*
+ * Read side: the receive path and the completion of transmits, for as
+ * long as they use an interface that they found in vif_list. An interface
+ * is freed only after it left the list and the readers of that moment are
+ * done. A reader must not wait for the wiphy mutex or RTNL. The removal of
+ * an interface waits for the readers with both held, and the stop of the
+ * device with RTNL held.
+ */
+extern struct srcu_struct ath6kl_vif_srcu;
+
 void ath6kl_rx(struct htc_target *target, struct htc_packet *packet);
 void ath6kl_tx_complete(struct htc_target *context,
 			struct list_head *packet_queue);
diff --git a/drivers/net/wireless/ath/ath6kl/init.c b/drivers/net/wireless/ath/ath6kl/init.c
index 180c442cb..b3052d761 100644
--- a/drivers/net/wireless/ath/ath6kl/init.c
+++ b/drivers/net/wireless/ath/ath6kl/init.c
@@ -1912,6 +1912,8 @@ void ath6kl_stop_txrx(struct ath6kl *ar)
 	list_for_each_entry_safe(vif, tmp_vif, &ar->vif_list, list) {
 		list_del(&vif->list);
 		spin_unlock_bh(&ar->list_lock);
+		/* see ath6kl_cfg80211_del_iface() */
+		synchronize_srcu(&ath6kl_vif_srcu);
 		ath6kl_cfg80211_vif_stop(vif, test_bit(WMI_READY, &ar->flag));
 		/*
 		 * The netdev notifier of cfg80211 takes the wiphy mutex to
diff --git a/drivers/net/wireless/ath/ath6kl/txrx.c b/drivers/net/wireless/ath/ath6kl/txrx.c
index 82248f9ea..9625fdebf 100644
--- a/drivers/net/wireless/ath/ath6kl/txrx.c
+++ b/drivers/net/wireless/ath/ath6kl/txrx.c
@@ -673,8 +673,8 @@ static void ath6kl_tx_clear_node_map(struct ath6kl_vif *vif,
 	}
 }
 
-void ath6kl_tx_complete(struct htc_target *target,
-			struct list_head *packet_queue)
+static void ath6kl_tx_complete_queue(struct htc_target *target,
+				     struct list_head *packet_queue)
 {
 	struct ath6kl *ar = target->dev->ar;
 	struct sk_buff_head skb_queue;
@@ -804,6 +804,16 @@ void ath6kl_tx_complete(struct htc_target *target,
 	return;
 }
 
+void ath6kl_tx_complete(struct htc_target *target,
+			struct list_head *packet_queue)
+{
+	int idx;
+
+	idx = srcu_read_lock(&ath6kl_vif_srcu);
+	ath6kl_tx_complete_queue(target, packet_queue);
+	srcu_read_unlock(&ath6kl_vif_srcu, idx);
+}
+
 void ath6kl_tx_data_cleanup(struct ath6kl *ar)
 {
 	int i;
@@ -1290,7 +1300,8 @@ static void ath6kl_uapsd_trigger_frame_rx(struct ath6kl_vif *vif,
 	return;
 }
 
-void ath6kl_rx(struct htc_target *target, struct htc_packet *packet)
+static void ath6kl_rx_packet(struct htc_target *target,
+			     struct htc_packet *packet)
 {
 	struct ath6kl *ar = target->dev->ar;
 	struct sk_buff *skb = packet->pkt_cntxt;
@@ -1613,6 +1624,15 @@ void ath6kl_rx(struct htc_target *target, struct htc_packet *packet)
 	ath6kl_deliver_frames_to_nw_stack(vif->ndev, skb);
 }
 
+void ath6kl_rx(struct htc_target *target, struct htc_packet *packet)
+{
+	int idx;
+
+	idx = srcu_read_lock(&ath6kl_vif_srcu);
+	ath6kl_rx_packet(target, packet);
+	srcu_read_unlock(&ath6kl_vif_srcu, idx);
+}
+
 static void aggr_timeout(struct timer_list *t)
 {
 	u8 i, j;
diff --git a/drivers/net/wireless/ath/ath6kl/wmi.c b/drivers/net/wireless/ath/ath6kl/wmi.c
index 2140fddba..3088ec915 100644
--- a/drivers/net/wireless/ath/ath6kl/wmi.c
+++ b/drivers/net/wireless/ath/ath6kl/wmi.c
@@ -133,14 +133,17 @@ enum htc_endpoint_id ath6kl_wmi_get_control_ep(struct wmi *wmi)
 	return wmi->ep_id;
 }
 
+/* The caller holds ath6kl_vif_srcu for as long as it uses the interface. */
 struct ath6kl_vif *ath6kl_get_vif_by_index(struct ath6kl *ar, u8 if_idx)
 {
 	struct ath6kl_vif *vif, *found = NULL;
 
+	RCU_LOCKDEP_WARN(!srcu_read_lock_held(&ath6kl_vif_srcu),
+			 "ath6kl_get_vif_by_index() without ath6kl_vif_srcu");
+
 	if (WARN_ON(if_idx > (ar->vif_max - 1)))
 		return NULL;
 
-	/* FIXME: Locking */
 	spin_lock_bh(&ar->list_lock);
 	list_for_each_entry(vif, &ar->vif_list, list) {
 		if (vif->fw_vif_idx == if_idx) {
-- 
2.54.0 (Apple Git-157)

