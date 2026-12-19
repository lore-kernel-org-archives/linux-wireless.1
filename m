Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660019;
	b=iapoAobGhRj6WAuqLNxx6pgSxQvOgBXUEfwZ5ea5BxKM5copRCdj7Jcke5FOyXDmNPY6
	 dakASxKQrnNz9keCb+Ptp7nGAoupWMhbM2O+OY2/JqggsdItdIVwfbl8mnP2FSz99A8FZ
	 Lo2lxzL2V+7Yy8EDTR7uUzKFBgb+91SZvft17SUq1vmyAQRKjGT2eiSB/H/dF+d+17YRG
	 FEat7NxEmJG+k9aNRLpmtvPDnAWntvdWUw6rqunL2Dk4lvjxF4m9Iq+k37aPFsV+0cWnx
	 zlZje0mn3nbv1Jn+4zrvQQ4CSXFVZCBEldnjUVxlb9VVel2RfMQ/aY2k4dBGPuMTGcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnCigvfPftdlFVcRpJy8citUniI7N8QUG8qaibPaVPc=;
	b=Lr6NyTTOpoJCCRlw4Bgi2bT5PT11chpD9kAmVa5szaZMzr/n2QiiMBUjlvUd53hyjRbN
	 z5RX7jSagfnEp47daYYKtvm3mhAiLmEEfG4ne9xiGzI2IA3sfXJxMD6To2Sz0/2I/TD6W
	 fXZMSmHledxZwbLnSDRM4/PJ3r2HICuHnv4qSE/HOBaDVqSO3iCx5/oKR4KEG8Lqv/8x1
	 OxpOG/ibTP8GDoyaI4CY3bgAuuJ12x8BtB23V7V6291CboNx9gah6ls2qqeXxVxaQqdEJ
	 omxHiphroht2/DLfDEowPpkE5KhuluSUWb//M9nhTp21n3BAF0JWufy08yTEpaUUtIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WN6MSeqr;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8988606A681
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 06:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8988606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WN6MSeqr
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c559930c761so371313966b.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 22:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660017; x=1798264817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnCigvfPftdlFVcRpJy8citUniI7N8QUG8qaibPaVPc=;
        b=WN6MSeqrDvAq10g6KAdvU6oTdG1dSDdIwpNDOQTbi8uYSE9smliXq4aTwSAk/6S9/e
         JRMKNSsBOocVCtitqgh808MyPtBjlg17+WgMAHQsNqFcSwf+uRiZkWOTGoRVfNC2jNWg
         +GoUWZkxlLkPxb3o3uZhEE1fsuPYpUaRiau9ca/7+LK188rv2WTZQSyxbahdsO0Ws5fp
         9Ax1v0+eYo4s5dk9IGv2pbpLaGY3VzymfszgQeFRutAZ3K8G9Baq5V7cPK8CxFCkA6HZ
         XDO6lek1h9dkMTGKB/CGBm7peXkMELdxrF0ESFOOwCG812dHtvp6C2z9q7BcEGcy7X7T
         Xdlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660017; x=1798264817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnCigvfPftdlFVcRpJy8citUniI7N8QUG8qaibPaVPc=;
        b=qoh1Jj40wNMTgaTLSc7k3uK72kDn+GyhvwY7InE2nSwHkf/I2QGCTSmxs6vYy1cbIW
         OnByY7p2Ndfs6PouOtDwiZwZ3W8CQ9kMPNoPGR4VRQ+TbLb2O7XRlTJ6oCfXZL5EdbhR
         n+PYXlyrZmklHwemcToYNrMqmmqdgs315FST3KeBNvFTl+8ApKYNu5spkWNuaZ5fAUKE
         EqV4BYuLBbkZLTFylKjSzhCPgsFC8+isYynngTDhMTssANGlyXyLh6ZSJI8I2koV9du3
         ZupmLJvu2XnjnKrAxQZWxHZJ0dHXXazOgb279agDcjTF/Oo1KQ3kM+GWZWzqpiqSrGs2
         B+ng==
X-Forwarded-Encrypted: i=1; AL+hErGQuzLJNsJjgUR1giX7kQkIJf3yFf8gztd6w+eLz+taf/A+1XgTps9xGirosjKLthu7UE4PR6pQefkyuoi2bg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBniYqKJYW17h7hqgwZ194EEYg5QY1ZjIBxIQkhW2fhsorhQce
	v3QLU5kfJlEXKPGLIRPdgySXUJp4UlxjmU3P4eOz0SLb3Rhkg6pWGHt43c6QULSrDw==
X-Gm-Gg: AZFdTZdDsMx10vWd4Fn9stJJtsC3T9NXmx8/HHBPsE0Y30NFvz6Cioh2drQzELNDCsg
	5UajYVyIryQd2LyRalAhosTwFuGIRtaLCDZil2a+E0I60d/vfu6lJivvx4ttRjuk9kD75huE2ES
	SXWN3ZyAr9bewyFaxNjNnM+qhsw/Yf5tlrfVX96nCz8jlD2giBABxgPaztOl14myH9+vDyVZNsb
	YRS7+jrB3WgfRgwpUNyedeQVtTnUASuumt3iuyvGkTj9MTu46aykWn2YHUbP5i2E0cmujIClS8v
	EE1C72RT5RNiG42tqdAn0FcdK0tX44fIMsj0Pg/OSq+/XI9lYwbrim87A7BGDECOL4GZGuuHhMg
	QtgmuJEmCl56w+IAkS7pGmiajVVrIpGQUqOvpZaF9cHQMK1zcwE8YPr0XE1pFO8mRcHZK8sWR9t
	3kcfjAvJlxoFkcNg0qy20WDBRHDHwqsQ8tfcTf+sqsI2b7yHSm6jLx2WvX9r+0BiYTeFdWmXQGO
	iGpY+QHL72/O8bNfGY6Cljx6mb1bIXYMrx+qqZ+MyZ2I3mDYnQqQKlfP5d4ILxoQ7//8sS6kb+p
	ELn/fHchDl8JI8ml2gffVQcWeiB/4KR5jbFIk9CQVLsbyzjn1P9gXEstvsIYJzQVXj6cyRdiERm
	f6z1zGzckNNkaZ1ofM7/R+gMDatG6/ZbCFkUUEgVOKPPKH84Wel3taumQFpXWB+lyfBFHoLXqZz
	696q3xDnXBPH6gKBcXZ8V115HyM2MgXi8oEOpXWuW8df03IcjF9ZBGHVTTs9D8ZwVWLcywEv5YV
	NhlCRD7DTP7il+ZJMf1qGXWV8N84y/uINdIOoe/f+IxOC8azugiEEqbsujwoki5RhBn1ABOy/cd
	+MfETrsgK1pMibAPX995gPhcO6nscdnJG+o=
X-Received: by 2002:a17:907:9686:b0:c55:8609:1d33 with SMTP id a640c23a62f3a-c599c693f6fmr28263166b.24.1797660017255;
        Fri, 18 Dec 2026 22:00:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 09/15] wifi: ath11k: clear a station's peer before mac80211's grace period
Date: Sat, 19 Dec 2026 06:59:50 +0100
Message-ID: <20261219055956.3803827-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

The RX and TX completion paths and the WMI peer power save event look up
the peer under base_lock, take peer->sta and use it after dropping the
lock, in softirq context or under rcu_read_lock(). mac80211 waits for a
grace period after it unhashes a station, but calls drv_sta_state() for
NONE -> NOTEXIST only after that, and frees the station as soon as the
call returns. ath11k deletes the peer inside that call, so a CPU that
read peer->sta just before the peer went away can still pass the station
to mac80211 after it has been freed.

Clear peer->sta under base_lock in the sta_pre_rcu_remove callback,
which mac80211 calls before that grace period, as ath10k does. A reader
that took the station before is in a section the grace period waits for,
and a reader after finds none, which each of them handles. The fallback
in sta_state that frees a host peer entry left by a failed delete now
finds it by vdev and address alone, skipping the peer kept for the
delete after the vdev stop.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new in v2.

 drivers/net/wireless/ath/ath11k/mac.c | 41 ++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 4e630a19f3ff9..a201243684ddc 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9958,7 +9958,6 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
-	struct ath11k_peer *peer;
 	int ret = 0;
 
 	if (ab->hw_params.vdev_start_delay &&
@@ -9975,18 +9974,12 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	 * The firmware needs the BSS peer to handle a vdev stop. If the early
 	 * stop failed while the firmware is up, the peer is deleted after the
 	 * stop in ath11k_mac_op_unassign_vif_chanctx(). Until then it stays
-	 * without the station, which mac80211 frees once this returns. A
+	 * without the station, see ath11k_mac_op_sta_pre_rcu_remove(). A
 	 * firmware that is down has no peers left to delete.
 	 */
 	if (ret && ret != -ESHUTDOWN) {
 		ether_addr_copy(arvif->deferred_peer_addr, sta->addr);
 		arvif->deferred_peer_delete = true;
-
-		spin_lock_bh(&ab->base_lock);
-		peer = ath11k_peer_find(ab, arvif->vdev_id, sta->addr);
-		if (peer && peer->sta == sta)
-			peer->sta = NULL;
-		spin_unlock_bh(&ab->base_lock);
 	} else {
 		ret = ath11k_peer_delete(ar, arvif->vdev_id, sta->addr);
 		if (ret)
@@ -10003,6 +9996,28 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	return ret;
 }
 
+/*
+ * The RX and TX completion paths and the WMI peer power save event take
+ * peer->sta under base_lock and use it after dropping the lock, in softirq
+ * context or under rcu_read_lock(). Clear it before the grace period that
+ * mac80211 waits for between this call and freeing the station.
+ */
+static void ath11k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
+					     struct ieee80211_vif *vif,
+					     struct ieee80211_sta *sta)
+{
+	struct ath11k *ar = hw->priv;
+	struct ath11k_base *ab = ar->ab;
+	struct ath11k_peer *peer;
+
+	spin_lock_bh(&ab->base_lock);
+	list_for_each_entry(peer, &ab->peers, list) {
+		if (peer->sta == sta)
+			peer->sta = NULL;
+	}
+	spin_unlock_bh(&ab->base_lock);
+}
+
 static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				   struct ieee80211_vif *vif,
 				   struct ieee80211_sta *sta,
@@ -10047,12 +10062,17 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 		mutex_lock(&ar->ab->tbl_mtx_lock);
 		spin_lock_bh(&ar->ab->base_lock);
+		/*
+		 * peer->sta is cleared already; the peer left for the delete
+		 * after the vdev stop is not one that failed to go.
+		 */
 		peer = ath11k_peer_find(ar->ab, arvif->vdev_id, sta->addr);
-		if (peer && peer->sta == sta) {
+		if (peer && !(arvif->deferred_peer_delete &&
+			      ether_addr_equal(arvif->deferred_peer_addr,
+					       sta->addr))) {
 			ath11k_warn(ar->ab, "Found peer entry %pM n vdev %i after it was supposedly removed\n",
 				    vif->addr, arvif->vdev_id);
 			ath11k_peer_rhash_delete(ar->ab, peer);
-			peer->sta = NULL;
 			list_del(&peer->list);
 			kfree(peer);
 			ar->num_peers--;
@@ -10167,6 +10187,7 @@ static const struct ieee80211_ops ath11k_ops = {
 	.set_key                        = ath11k_mac_op_set_key,
 	.set_rekey_data	                = ath11k_mac_op_set_rekey_data,
 	.sta_state                      = ath11k_mac_op_sta_state,
+	.sta_pre_rcu_remove		= ath11k_mac_op_sta_pre_rcu_remove,
 	.sta_set_4addr                  = ath11k_mac_op_sta_set_4addr,
 	.sta_set_txpwr			= ath11k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath11k_mac_op_sta_rc_update,
-- 
2.53.0

