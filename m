Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007903;
	b=HbOQeE5dgp6St0BHFGVhqN+9N2WwQzVHLUS1sG4I4WX28IyRSKcLY9po0jnPz+23NR1c
	 QiLbiRjbm2j2iJW+Mc+nFDqg41pnIAV66FBJWpYIYNRw7nDy6hYmLuFYMS9p6TJPZm0Wk
	 STJ/bshQTGKzJGWiG7nE8G1l2u66vqYE7gK39t9DF4Ue50EL4KttX19PN3LUjsscDRcbb
	 56w7t/id616iXBD3UDMPSM35nTiL3inR4xyaa6c6HW9TOrTt9RFwxvNlbHdnlqTa5OvO8
	 J2cwMfVrkWh2eDFmw3WTLLw3QrKxqUMQGkA5/eyebhR56uw+Fva/VqrkVLF3D7avByw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6pQd5ll7puDGV/HG8oYSP0LbvNkPcsBYARBsZfHmn4U=;
	b=cpU1F8scVi2xkQL19KMUsiHtzO2UU3Ib24crSMzCGktQW7SAukBW3UOXuL5wVIBO0nIr
	 wq1TN6Cshjaf5hWZI7XxbKHdrKEDsEUicpRJU/wK45zlBITt5pYyPFtLtjJMRj6UiYUAh
	 xy1SeBnNJ+2ThJxkv+zIz66cUcyjxSlwpS25cO351hgilpI5xd8Rr6wJVFTQrJIiiU5/X
	 t3gorcKaN4bHgrIr4tbac1i5C+nOtQwlwmFum8xC6H//q6XEaukBr9ByV+oCU5l1IcMWr
	 qCmLEl+0Z9Fj8hWEyEVo+vBXWP5q2PbVpDJFLtG1c0KM8wsmQdkVoJKPVtPTNnQWJ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jCS+Da2z;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9866606A338
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9866606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jCS+Da2z
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1970232a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007901; x=1798612701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6pQd5ll7puDGV/HG8oYSP0LbvNkPcsBYARBsZfHmn4U=;
        b=jCS+Da2ziSIRuLDJsdsvnjz3a3laTiI2GCN4EIykkWHkToesEGc0UwryuqnZOnYOI0
         UAf95bzcYSdeUz09Hcbl89al29fLzjI06ql1LTcV4dvkRLLuhyctnHoCrC/mMxvnqK+P
         NAlf72uNIm0EEboXHnVIQPyElzbejacyd32A7LUa3YtxjoO621gUnuUJdk6eu5YhVbMo
         m+3vMQIYDDctvLXe4/9/iqCohhr3srFVS3Z4nh478aea27CP5myzq/p/4QsIWDSNueoB
         OIT1OTWd2muO2tclpsGV/BJ1LctiS+krUOpm1aaslWUDoIc+X8HHikZ8oMP76aaMofAE
         uR1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007901; x=1798612701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6pQd5ll7puDGV/HG8oYSP0LbvNkPcsBYARBsZfHmn4U=;
        b=GQb59/BQ9OSCLqqP06h9gmDKTJ8uagJrEJ+b/A+JXWgPvEiw/G9YTmhEWyvObOxJQf
         BeA8P+E1prYAppGPo/8ijaMlMQc9EzE35sFG7yk31mFefuRRLnQmV3Ja+jtXXfuR5/gT
         5EIHlrZ1NFCYkLeEiNof+f/6YbszfyCWGAkgorDUPOP7uxSHlqyFrSq2CuR6/FRewhp4
         GoSHeHU4xgOrekgN9CaUJL9camAh9JV9t/gxL97UYk71vkOAkbCHkie8IJ9kicV0SgxR
         Lj0mZ16PsezBMwdvWkqWcHwqooBREnr67TK/pTei1aD0Neet3j0PdeYGPZbUkcxfhx9h
         doQA==
X-Forwarded-Encrypted: i=1; AL+hErGp6hQsAx+CoDAYIEkwzZjoAaBWpdekRDgM2IJ5tKiJ7a3kTgr5tAfDEZREgsgRMdZnd0M/EsDrttMCXe4o7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH21Sw/HMap4JOV/RiC/7pK+rhpCmQG7j7nkhVvwUD/bpmDvfH6
	NjJbeEZNzaCwZ1OTDUACS0htwmnxzuZ3eiOMssXIUtWx1fNc+9B53O2Q0jbH/YJqhGZE/DgvBsd
	PHgS4NrzG
X-Gm-Gg: AZFdTZd4XGiUo1ssRyXro7+yB7EXZ12UWqmHgSPBVV7Fr617MeNUk9lXZ220/zWlQaV
	e4oz/rPKWwJRsotJeRQwf19XkzjexQfJ/KCrZdvinISaiUwIN0AAguhhQbyAroEc19ydsDkEHCr
	LcqA97OnJmcpRsgzfXcIDPDiJzwZ+QIYBKwNtabSD2EwIZKWndULJqn1qhVD7AFVkb7L/cMGH6D
	I7ehjv0hs5Xx4ybU2ziEMIw2gIkTHcZDVhf5YEmSiRlLM9jwBQPbNwxx2RBX0uMlJFWX1eUrpnz
	v5uHYAHfktCFMCHl/p2CEWaQ31CwlOSp25zrRgSr873tFKUEQ/0ggtn1HHjEe2RQqyaTvoHjBIu
	SMl7EBMP5ggZPrgpR1/Kgoifn0o6nudlyOHrW3QnCAWbrBRKP5Ni512LFec/98RDyVzXWzGukv4
	TBozFd9WtiC/fo8GgwBC7+l/sjmHqFsB+oq3pAM8WNxgJ6vlPtEp4tPWz6LMRGvhzfQW8YMa4eU
	PJOUuRikgxfi7RirAFPoGXstdj8kXmkdI42kx3mlePb117FYvywbzKeP0cSsRE9HbUqXtKrGbRU
	M7QMiax8Id/uojVOu4a+ku6u/7B5PGlNp5wQb4QwK+VFjp1IcAxL0nSy5bfeQ8Vynz5VJjtXrgk
	8cYO4oXO1sCxIdr/GembTdDCfEIr0KTlxRi13rngwvShHNBYgAwR7ISbY2x+mtg0xzUHOp2rVb7
	GgF0CAnv8sY/Z/cPPQ070UpaalKEIU94YpFgkd5uyGiOq6gMAtO1L6UhLRE/w5GcxtdUxLA2GIr
	QFiqdk+935r1H4oSJct03IYjm2oKlgwpufONZVpTtxWfdY3cBIX5IiyY47OF/mQ+ZgdSYrAhq7B
	UY6tQzJp0k/V+p9TmX51yOfS6uTgxq+UPg==
X-Received: by 2002:a05:6402:3717:b0:6bd:37e2:d068 with SMTP id 4fb4d7f45d1cf-6d2ff300e76mr2729194a12.8.1798007900970;
        Tue, 22 Dec 2026 22:38:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:19 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 1/6] wifi: ath11k: keep 4-address mode over a recovery
Date: Wed, 23 Dec 2026 07:38:11 +0100
Message-ID: <8547d4aeb5b63133837eabcba2cebf193ae07b8a.1797994692.git.julius@bairaktaris.de>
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

mac80211 calls sta_set_4addr() once, when a station starts to use
4-address frames. A recovery adds the station to the driver again without
repeating the call, and ath11k_mac_op_sta_state() clears its data,
use_4addr_set included. WMI_PEER_USE_4ADDR is then missing for the new
peer, and multicast frames to it go out with the metadata of the vdev
instead of the peer, although the interface is still in 4-address mode.

Keep the flag, and set the peer parameter when the station is added, as for
a mesh station.

Fixes: 34c67dc36641 ("ath11k: fix 4-addr tx failure for AP and STA modes")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..f94ca58ea26fa 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9867,14 +9867,14 @@ static int ath11k_mac_station_add(struct ath11k *ar,
 		}
 	}
 
-	if (ieee80211_vif_is_mesh(vif)) {
+	if (ieee80211_vif_is_mesh(vif) || arsta->use_4addr_set) {
 		ath11k_dbg(ab, ATH11K_DBG_MAC,
-			   "setting USE_4ADDR for mesh STA %pM\n", sta->addr);
+			   "setting USE_4ADDR for STA %pM\n", sta->addr);
 		ret = ath11k_wmi_set_peer_param(ar, sta->addr,
 						arvif->vdev_id,
 						WMI_PEER_USE_4ADDR, 1);
 		if (ret) {
-			ath11k_warn(ab, "failed to set mesh STA %pM 4addr capability: %d\n",
+			ath11k_warn(ab, "failed to set STA %pM 4addr capability: %d\n",
 				    sta->addr, ret);
 			goto free_tx_stats;
 		}
@@ -9960,6 +9960,7 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 	enum ieee80211_ap_reg_power power_type;
 	struct cur_regulatory_info *reg_info;
 	struct ath11k_peer *peer;
+	bool use_4addr;
 	int ret = 0;
 
 	/* cancel must be done outside the mutex to avoid deadlock */
@@ -9973,7 +9974,12 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
+		/* mac80211 adds a station again after a recovery, but does not
+		 * repeat its 4-address mode.
+		 */
+		use_4addr = arsta->use_4addr_set;
 		memset(arsta, 0, sizeof(*arsta));
+		arsta->use_4addr_set = use_4addr;
 		arsta->arvif = arvif;
 		arsta->peer_ps_state = WMI_PEER_PS_STATE_DISABLED;
 		INIT_WORK(&arsta->update_wk, ath11k_sta_rc_update_wk);
-- 
2.53.0

