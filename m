Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007905;
	b=vQ+oCzTtd7/UqfQrn3iL5OaDscF47siPaN6DpqhEs+WHaqw0AbHi7mWkcD2G5GMhp001
	 6iV5qVTnfbpZR/+LXFBMVjZkMBJzxxsUmtqEXvLmpbJEdBG6Z5e+v29k7HziZJ11b6nT9
	 V+aM7Zt5YvPC+dchUBVArEai7aoqtPvntBUY1Z6iCN/LNOLCrd079Ls9iu6w8CCrE/cy8
	 bgNUgTQIBfgX2tnsie6JDnCcbE5OdzvLZ7ke8ejpAR7glu0DkuhxQnWK6Dw2jKIlGLTsD
	 jcXGiHmQl848zxue+b3hNiUq6JX7Sf9jMUl0a1Sh4yG7Wn0A4hGDr8Xh5+sc+RoC4ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V1egITRx0tPdIGUO7IKi/WXHFYn+WOiXMlWjfRdG1a4=;
	b=2vUd9CiYKD4597PgcGE25XGmPUb5j5YN69XsTuJRfBmBOSpG7FdgWu8xkCx7Hpd3gMCY
	 WK0AYyvuYM7HJLKF1wJt50IdBoqwAOP8gwMg4sNk0ejjzzREBFBvYtgPFRIKeLd5n1AFC
	 TzZA78tf/7L3XN+5G4r8TWDVwheb/UG7XhDX4BHgXwBiHKEY7tCePisNTW7pzKy6ueJcP
	 REkB1O3MVJmrGgtturb7wYYpszCCADF5fDm7Zw/e5JsL3ycOUuqZxQP4lsmgAN+JNmY0Q
	 nwTA/s5FcaosRiAvmqfZuZzy+sEol/K+hMqeEl+hRg2kzNbaBCuuF71/PUrUYncFhoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hfDQrx2V;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E632D606A333
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E632D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hfDQrx2V
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1750196a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007903; x=1798612703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1egITRx0tPdIGUO7IKi/WXHFYn+WOiXMlWjfRdG1a4=;
        b=hfDQrx2VDDXUv72KHzdfHC2rICmBTPaEA6rAafviRiAhTyxq3pmDT3FZLot47MOaHc
         m88d8p/2lEzC5+vtbyQ+uP0pzM7+SZYbpeDSv1OxiOBiWBr+7izMsUU9KkQ8vVs/uh09
         U3sU/Y5Mxa5EyygcyuAzV9M+8KIE3UCTVC6+437e+eIPiWlh8cBf1pfOBGWJQNpq6DDp
         kn1Mv6oOzYgJllWufmbT0gkSrLrMz+jygWmH9qrqbkESf/xtZzyLATJ5cj+zv2XcEnXp
         4Ek4la0h4X5iwGv1Ilj7OAR3xAK/Q9Tfq9GQuK8ggZFa7uArZwJgnBJqh/Lwh35IllGS
         Noug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007903; x=1798612703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1egITRx0tPdIGUO7IKi/WXHFYn+WOiXMlWjfRdG1a4=;
        b=F/Ar+q+ZNfE1wUkWA5r0rcMKsy2kqyf8PdWcF/osSVcVmtX6tkXJviZKy2PHdtLxvq
         9w7t1rkzyypQKKxLnpL4P5ojdC2iDPQL6LxGrR9wpovLBI6uxYBbKn72sMCg2uPEiaYU
         8N3Sc//ETkIsCTAZvuf8LMTaOXuwcqMmEQRZBlDYca7vRPYnVlsl77/iKRtvoF4cZSMK
         DYzTSnXkp6AuXNk50ocnSmQgbTIEb5kvSGAda+f+QCRqICsaFoSpmbVtUTcNnaV+XKzK
         RTwEwSWGZe5Xbojl/atuPUWzJ3Y6KmIv3UP2COlFJOtaxKGza+i+isbni9hMH5G+RtBa
         QfKA==
X-Forwarded-Encrypted: i=1; AL+hErEvX1XVx+3iDUGs25+C7W2yHow3gM+m5YNpJEYDRmaVbfzURORhjSKqN9zkpuNmEWXFr4musJcWQ0A73cRweA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhox4PQgKYq7PTI4XVzHxnCSU12WwILW5KKKY34hmStNmAvHCx
	HxaYC7cleDZlZ2/M9yuouHDiumM5yjz+whbK+RIdsupinlWWzh/9vfkWsf8cZ9UFWQ==
X-Gm-Gg: AZFdTZeidkwLGX8u5Dhn+V+xbHgD2q8+QTgRAU0qsTS4deciMoqrXuZbooL4+sJMoGD
	eQKCLUlnY4Ig3VEBETRzSVD4nv2QjLOqQiV/FU8h9Doj2BmiwrU93JvUrjygvTJsM87blkfZfYj
	tBkJOJuNkst4a2S1y76MsNxJQ22QfoR48wIDmIv9TyGPU8gVSmjMHdLhjiG4JXIJZ9mF+CRzc6a
	yk4QfpgKhQtelSjc+kKxb8ozt7NWbnLszNDcY2mGChjtHzF6gHw4cfvmfN1wstAcIs9FM3Gstca
	r6mBGhTijpHeLX/O4/fDynwaGEQ0ucGD3J+0SZ5lrFUEUhWXoQ2dd6JOCaZZtesDDAngr6PJj5x
	IvnBN8WtuGROFreI7XCiLYw4iiU5ZPCodDkUUvYWGiHLSsUt1jevulMfOBwZVxMHzQmvzEzRwuP
	//ROzsTxit+/TxcNWLDh4DZEFObIQQFfnPJ88axSsPSEZNcu8Bk+MxtTxX1NXHl5wKS8aI0HIR4
	8+7v3w+DLZeUB1naVQZeWdWqT6fy/NSJgJIEe+60sJ7zPcjgUb2+um+7z7fPRX+HQA652TcTor9
	kmLYuubCpaOJQ5Q0zE/6mMPGUC5yovH6YK7FcNZtanZt+4wp2+zEiz/u+ct4+qAV/HeSC014ODP
	YvadCi3O2O+NkjuEsmBC4v4FkdFK7ZlPOtnc6iLDfzIauWtkaDDEcTyCkU6UyuyzJ+4onkwZV9c
	2PVSE8c34l7g72Xl9P4B7eyMWMaL09FlNTKq02UO4egMUx1l0MR376iGXPQpNl34j8PSCJNms1m
	m20Jb/6EC5cPFWXxkMLSvcK8ivVm145cI3sBhM3XJBpkMA7FeGoYkNHV/ZugZkEywRwwQHyATlD
	DtaWY5Lv9x5bd/HbtCWXjD9TcXo/QXNhBfzxzwQxcd5HIYn8RDfA9UQ=
X-Received: by 2002:a05:6402:c517:20b0:6bb:ea98:5111 with SMTP id 4fb4d7f45d1cf-6d300086735mr1846727a12.28.1798007903249;
        Tue, 22 Dec 2026 22:38:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 2/6] wifi: ath11k: set the 4-address mode of a station at once
Date: Wed, 23 Dec 2026 07:38:12 +0100
Message-ID: <58902b9c271946d481013c9dc943ce4eb493847c.1797994692.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994692.git.julius@bairaktaris.de>
References: <cover.1797994692.git.julius@bairaktaris.de>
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

ath11k_mac_op_sta_set_4addr() leaves the command to the firmware to a work
item, and frames that are sent before it has run go out in the wrong mode.

mac80211 calls the operation from a context that may sleep. Send the
command there.

Fixes: 34c67dc36641 ("ath11k: fix 4-addr tx failure for AP and STA modes")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h |  1 -
 drivers/net/wireless/ath/ath11k/mac.c  | 59 ++++++++++++--------------
 2 files changed, 26 insertions(+), 34 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..ff1e0b4208587 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -550,7 +550,6 @@ struct ath11k_sta {
 	enum hal_pn_type pn_type;
 
 	struct work_struct update_wk;
-	struct work_struct set_4addr_wk;
 	struct rate_info txrate;
 	u32 peer_nss;
 	struct rate_info last_txrate;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index f94ca58ea26fa..4d564cf72365b 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5189,31 +5189,6 @@ static void ath11k_sta_rc_update_wk(struct work_struct *wk)
 	mutex_unlock(&ar->conf_mutex);
 }
 
-static void ath11k_sta_set_4addr_wk(struct work_struct *wk)
-{
-	struct ath11k *ar;
-	struct ath11k_vif *arvif;
-	struct ath11k_sta *arsta;
-	struct ieee80211_sta *sta;
-	int ret = 0;
-
-	arsta = container_of(wk, struct ath11k_sta, set_4addr_wk);
-	sta = container_of((void *)arsta, struct ieee80211_sta, drv_priv);
-	arvif = arsta->arvif;
-	ar = arvif->ar;
-
-	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
-		   "setting USE_4ADDR for peer %pM\n", sta->addr);
-
-	ret = ath11k_wmi_set_peer_param(ar, sta->addr,
-					arvif->vdev_id,
-					WMI_PEER_USE_4ADDR, 1);
-
-	if (ret)
-		ath11k_warn(ar->ab, "failed to set peer %pM 4addr capability: %d\n",
-			    sta->addr, ret);
-}
-
 static int ath11k_mac_inc_num_stations(struct ath11k_vif *arvif,
 				       struct ieee80211_sta *sta)
 {
@@ -5315,12 +5290,33 @@ static void ath11k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 					struct ieee80211_sta *sta, bool enabled)
 {
 	struct ath11k *ar = hw->priv;
+	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
 	struct ath11k_sta *arsta = ath11k_sta_to_arsta(sta);
+	int ret;
 
-	if (enabled && !arsta->use_4addr_set) {
-		ieee80211_queue_work(ar->hw, &arsta->set_4addr_wk);
-		arsta->use_4addr_set = true;
-	}
+	/* The firmware ignores a 0 for WMI_PEER_USE_4ADDR */
+	if (!enabled)
+		return;
+
+	mutex_lock(&ar->conf_mutex);
+
+	if (arsta->use_4addr_set)
+		goto out;
+
+	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
+		   "setting USE_4ADDR for peer %pM\n", sta->addr);
+
+	/* If the firmware is gone, the recovery needs to know */
+	arsta->use_4addr_set = true;
+
+	ret = ath11k_wmi_set_peer_param(ar, sta->addr, arvif->vdev_id,
+					WMI_PEER_USE_4ADDR, 1);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to set peer %pM 4addr capability: %d\n",
+			    sta->addr, ret);
+
+out:
+	mutex_unlock(&ar->conf_mutex);
 }
 
 static void ath11k_mac_op_sta_rc_update(struct ieee80211_hw *hw,
@@ -9965,10 +9961,8 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 	/* cancel must be done outside the mutex to avoid deadlock */
 	if ((old_state == IEEE80211_STA_NONE &&
-	     new_state == IEEE80211_STA_NOTEXIST)) {
+	     new_state == IEEE80211_STA_NOTEXIST))
 		cancel_work_sync(&arsta->update_wk);
-		cancel_work_sync(&arsta->set_4addr_wk);
-	}
 
 	mutex_lock(&ar->conf_mutex);
 
@@ -9983,7 +9977,6 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 		arsta->arvif = arvif;
 		arsta->peer_ps_state = WMI_PEER_PS_STATE_DISABLED;
 		INIT_WORK(&arsta->update_wk, ath11k_sta_rc_update_wk);
-		INIT_WORK(&arsta->set_4addr_wk, ath11k_sta_set_4addr_wk);
 
 		ret = ath11k_mac_station_add(ar, vif, sta);
 		if (ret)
-- 
2.53.0

