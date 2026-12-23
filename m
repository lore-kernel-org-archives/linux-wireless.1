Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028832;
	b=AO/utv8kZwlKmb2u1MuGJa7uueModG5qTqZmrBN2MC3Kv8piM4vGGDS6H8gmyPsSxPZH
	 vFhkAfGRDYN/kbBzq6kx0paYVgDCs2aA0BJPqlpaAbSiM5KLatsVwgz1Crit0RgJ4ZQJc
	 KFDibAtikdzm/q0wdDqiuRz0XtZ/RGwSdC+ttbwYxpVU39xTpazwjhBWrOHpKeGHrRn4H
	 yQKTFoIP1K9fOHfTeoy2HiImynJ6QLjc6cjCz0QIrk75uggvjI/NmrKCUAPvho/IswXs0
	 souQvL32OHi1itcEB7OMUNxbpA2miamTMrzDvorlD0K9o1ushZofiPUJqVxCXuhW2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=;
	b=4XCg67rVgQvyrjmnsBgWJJwtTxCChqkQbwLWiEfiw7gJLM3A5yPVm1rU7u+zw6iTZ/td
	 f4TqvIzz/6uvD+OryKjbCrFxkCVeIO7ltOFrAvgxHuepVR9Jt8GDf1zkmfXFeVHqcFMxJ
	 3O4RbRZq+Oxd04MLz+MYiNlrKxTKeKMprHivgAJDAZFjR+Z0ADkDGWCmjsOM8ewzYxQfc
	 bC0fmAZdxFVgtofdc0iJExmDzbklc2OSRQR7rdjljtoch/VvJJz1S5SQIe6fmBLyDpD2G
	 yxfeLX3c34g344/wLAy4/x7golBEcVqHXCsFuejclj/k/sgpoISGq4JmARxc1qZXFCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NOcElIxi;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2DA606A6B2
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2DA606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NOcElIxi
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598f0c533fso263541466b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028829; x=1798633629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=;
        b=NOcElIxiEPzL8gQpvYXh9tTjU6sxsngCWo5BKa+tdN5z2HH4vJo/djdSmdbvfC6zZr
         mPm6xZr/poK0ozAP34RAwjjHSwFKCoXfBkppK5ppAFoEREpjn37WFIuTyzzCBm6deDea
         4hazULTPF7gCZffK2BoEBBffAT6bPkDZSxW0/4MrHQLRVB85pABXkl/62S+/Z1WRBMzd
         GdfXlpwu9HdRSMYfAFJ/92Jq26QxC8in+0GIJ8BZxlUUC7G5onNBa82Thk6aetcPFiF+
         IPGh0JmVxuoOCeoXPs8D+fGBMpqMc7YuN+kUHbzYWPq7sCj+NKLJdmcpod02MJhzPpZt
         3rqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028829; x=1798633629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=;
        b=HSh8s/+MFnudNyAkDCtj5faovZV+YuVr0jlD51Bz4ZP/riXrE/S0vSm5wIt4Epq19I
         kj1oHTjFk8slBOaBvOiA372pz3xGWqWnw/TSNyyCaiZDC4jJn+X8RRQyx6FMkrWba29W
         YEM0lNW0eMTRqdBZ+XQAXHOX+qBel5Q4tZcP7RXorzWCm1ZaU6fjQjQiFEpYbDvZK7iq
         H9h00PEm6yjOGdmIL3vjRSdUSpiRcjSCNbAjFX9lAFJ66bFJWe+buZ/pjGqhhLNy11nu
         usCz7w6yt7+jhhfskMoHnINF8uVKji1Uq+1GQS1sa9Ey21+MITz+czFv/GfQ9K9s4IG2
         CcHw==
X-Gm-Message-State: AB4q+uE+j9mjwFoVycJUARAabzSw/XKGiCmbLxdxiRzsJGWbX4bg0tSb
	MVu7fvW9NWBwLqiAx9//6fGrj74/K+Yq3JBvrbenDuDlJODeZ/WlBqPps/6pg4FsuA==
X-Gm-Gg: AZFdTZeWGacPWY1vx24if0UJaEqS76sqOh0L1oK+ZWE/vvWFVqvtu/WBanzXFy7RCW5
	Zz/FTDfEMyZR572XOMjIbG2T7K/wUp/YfGWSZvaLFO7HsZb9dhRRl6Jlod0yf+KIPLNVtyWpIZb
	nRB46pMX5FK0xKsCZWC9cqw1ArPMej5qI5i29nPBH/nOW5dE7W/FvKpNhNA8U7Evh8sk0LS2De3
	mf/HQDDjEQOdZRbziCAj9JxJi7XIy/s8Mh0rxUHWvdVkw9tPANjx0KbUHVB07FBoxsWJS43aX9e
	HWXcRM/SYahRqNUdZBrXqTqGBWbS/zg6IlcdJc1GujS44iuwCPvK227Ptrc5knUHQc3DYaq/84N
	CjGNaCxDNu4SSmH7BuAM2Tk5PDqMUAXMBxBvw/RJe4EoI14bmZvP3UItZ/KulyZeWxzsaoRxacf
	2FW+XEFEddVeB9GpiAsXzgdpVar+W6xce3Gi8Y6icvy/lRfivA9jhN3KvPVU9L9m7HC0nWjUXWy
	/cs+fvHGsoYRDSgruzrg+a9s1jB8i5EnX5RYoZSLDvI/2QfaOy5LI/GOyUaVc0C7ry6mYFYh/dx
	1JMs7Bmyn6+vXKHVEgku4RF8866Z4mE1mohB+M0jhZzorEoQfQNxMQZ6CVsw2SwNzQzNUrjvyN4
	C+bMMa5Xpd0B7A5XtAERl/7dBiF9umUevI8Lh6RY0kyW+OlCHcQazEDbEuDjuJnwZ1X4y91kfEG
	npNotpAvfdaDEILdfqA9WfCyO3EZH7BvO92N+EnL+VmstwOlMilsXAc+Caz9seQ7TBA4C52M7pO
	10WwFkiyJ45gYjvzXhc7pA1ipOMWMbDJl/4eSQp4sjCWK53nekhZX39uRYs/iQ/aiPlruqtF7lG
	ijTg2GdXAxRNRMpGBWULfY2gZz6qLI1y7Yc=
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id a640c23a62f3a-c59ea937367mr367274566b.39.1798028827981;
        Wed, 23 Dec 2026 04:27:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next RESEND 03/12] wifi: ath11k: fix use-after-free of the HTT stats request
Date: Wed, 23 Dec 2026 13:26:53 +0100
Message-ID: <1083d6fcf68b066938b6e20f9b5bc89dbdc6919c.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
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

ath11k_debugfs_htt_ext_stats_handler() loads debug.htt_stats.stats_req
and writes the statistics to it without a lock. When the firmware
answers just as ath11k_debugfs_htt_stats_req() gives up after three
seconds, the reader of htt_stats or htt_peer_stats frees the request on
another CPU while the handler still writes to it.

Hold htt_stats.lock from the lookup of the request until its last use,
and publish the request only while its answer is awaited. An open file
no longer owns the pointer, so reading the statistics twice at the same
time does not fail with -EAGAIN any more.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../wireless/ath/ath11k/debugfs_htt_stats.c   | 70 +++++++++----------
 .../wireless/ath/ath11k/debugfs_htt_stats.h   |  6 +-
 drivers/net/wireless/ath/ath11k/debugfs_sta.c | 11 +--
 3 files changed, 38 insertions(+), 49 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 26a7fde8da8d0..018902d7cafcc 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4558,7 +4558,6 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 	u32 len;
 	u64 cookie;
 	int ret;
-	bool send_completion = false;
 	u8 pdev_id;
 
 	msg = (struct ath11k_htt_extd_stats_msg *)skb->data;
@@ -4585,17 +4584,11 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 		return;
 	}
 
-	stats_req = ar->debug.htt_stats.stats_req;
-	if (!stats_req)
-		return;
-
 	spin_lock_bh(&ar->debug.htt_stats.lock);
 
-	stats_req->done = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_DONE, msg->info1);
-	if (stats_req->done)
-		send_completion = true;
-
-	spin_unlock_bh(&ar->debug.htt_stats.lock);
+	stats_req = ar->debug.htt_stats.stats_req;
+	if (!stats_req)
+		goto unlock;
 
 	ret = ath11k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath11k_dbg_htt_ext_stats_parse,
@@ -4603,8 +4596,13 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 	if (ret)
 		ath11k_warn(ab, "Failed to parse tlv %d\n", ret);
 
-	if (send_completion)
+	if (FIELD_GET(HTT_T2H_EXT_STATS_INFO1_DONE, msg->info1)) {
+		stats_req->done = true;
 		complete(&stats_req->cmpln);
+	}
+
+unlock:
+	spin_unlock_bh(&ar->debug.htt_stats.lock);
 }
 
 static ssize_t ath11k_read_htt_stats_type(struct file *file,
@@ -4712,13 +4710,16 @@ static int ath11k_prep_htt_stats_cfg_params(struct ath11k *ar, u8 type,
 	return 0;
 }
 
-int ath11k_debugfs_htt_stats_req(struct ath11k *ar)
+int ath11k_debugfs_htt_stats_req(struct ath11k *ar,
+				 struct debug_htt_stats_req *stats_req)
 {
-	struct debug_htt_stats_req *stats_req = ar->debug.htt_stats.stats_req;
 	u8 type = stats_req->type;
 	u64 cookie = 0;
 	int ret, pdev_id = ar->pdev->pdev_id;
 	struct htt_ext_stats_cfg_params cfg_params = {};
+	bool done;
+
+	lockdep_assert_held(&ar->conf_mutex);
 
 	init_completion(&stats_req->cmpln);
 
@@ -4735,21 +4736,28 @@ int ath11k_debugfs_htt_stats_req(struct ath11k *ar)
 		return ret;
 	}
 
+	spin_lock_bh(&ar->debug.htt_stats.lock);
+	ar->debug.htt_stats.stats_req = stats_req;
+	spin_unlock_bh(&ar->debug.htt_stats.lock);
+
 	ret = ath11k_dp_tx_htt_h2t_ext_stats_req(ar, type, &cfg_params, cookie);
-	if (ret) {
+	if (ret)
 		ath11k_warn(ar->ab, "failed to send htt stats request: %d\n", ret);
+	else
+		wait_for_completion_timeout(&stats_req->cmpln, 3 * HZ);
+
+	/* The caller frees the request, it must not be found any more */
+	spin_lock_bh(&ar->debug.htt_stats.lock);
+	ar->debug.htt_stats.stats_req = NULL;
+	done = stats_req->done;
+	spin_unlock_bh(&ar->debug.htt_stats.lock);
+
+	if (ret)
 		return ret;
-	}
 
-	while (!wait_for_completion_timeout(&stats_req->cmpln, 3 * HZ)) {
-		spin_lock_bh(&ar->debug.htt_stats.lock);
-		if (!stats_req->done) {
-			stats_req->done = true;
-			spin_unlock_bh(&ar->debug.htt_stats.lock);
-			ath11k_warn(ar->ab, "stats request timed out\n");
-			return -ETIMEDOUT;
-		}
-		spin_unlock_bh(&ar->debug.htt_stats.lock);
+	if (!done) {
+		ath11k_warn(ar->ab, "stats request timed out\n");
+		return -ETIMEDOUT;
 	}
 
 	return 0;
@@ -4774,21 +4782,15 @@ static int ath11k_open_htt_stats(struct inode *inode, struct file *file)
 		goto err_unlock;
 	}
 
-	if (ar->debug.htt_stats.stats_req) {
-		ret = -EAGAIN;
-		goto err_unlock;
-	}
-
 	stats_req = vzalloc(sizeof(*stats_req) + ATH11K_HTT_STATS_BUF_SIZE);
 	if (!stats_req) {
 		ret = -ENOMEM;
 		goto err_unlock;
 	}
 
-	ar->debug.htt_stats.stats_req = stats_req;
 	stats_req->type = type;
 
-	ret = ath11k_debugfs_htt_stats_req(ar);
+	ret = ath11k_debugfs_htt_stats_req(ar, stats_req);
 	if (ret < 0)
 		goto out;
 
@@ -4799,7 +4801,6 @@ static int ath11k_open_htt_stats(struct inode *inode, struct file *file)
 	return 0;
 out:
 	vfree(stats_req);
-	ar->debug.htt_stats.stats_req = NULL;
 err_unlock:
 	mutex_unlock(&ar->conf_mutex);
 
@@ -4808,12 +4809,7 @@ static int ath11k_open_htt_stats(struct inode *inode, struct file *file)
 
 static int ath11k_release_htt_stats(struct inode *inode, struct file *file)
 {
-	struct ath11k *ar = inode->i_private;
-
-	mutex_lock(&ar->conf_mutex);
 	vfree(file->private_data);
-	ar->debug.htt_stats.stats_req = NULL;
-	mutex_unlock(&ar->conf_mutex);
 
 	return 0;
 }
diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h
index 856aa74ba3658..ee507b66262d7 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h
@@ -2022,7 +2022,8 @@ struct htt_peer_ctrl_path_txrx_stats_tlv {
 void ath11k_debugfs_htt_stats_init(struct ath11k *ar);
 void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 					  struct sk_buff *skb);
-int ath11k_debugfs_htt_stats_req(struct ath11k *ar);
+int ath11k_debugfs_htt_stats_req(struct ath11k *ar,
+				 struct debug_htt_stats_req *stats_req);
 
 #else /* CONFIG_ATH11K_DEBUGFS */
 
@@ -2035,7 +2036,8 @@ static inline void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 {
 }
 
-static inline int ath11k_debugfs_htt_stats_req(struct ath11k *ar)
+static inline int ath11k_debugfs_htt_stats_req(struct ath11k *ar,
+					       struct debug_htt_stats_req *stats_req)
 {
 	return 0;
 }
diff --git a/drivers/net/wireless/ath/ath11k/debugfs_sta.c b/drivers/net/wireless/ath/ath11k/debugfs_sta.c
index 621a8a8df4b86..603f690cfc561 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_sta.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_sta.c
@@ -491,10 +491,9 @@ ath11k_dbg_sta_open_htt_peer_stats(struct inode *inode, struct file *file)
 		return -ENOMEM;
 
 	mutex_lock(&ar->conf_mutex);
-	ar->debug.htt_stats.stats_req = stats_req;
 	stats_req->type = type;
 	memcpy(stats_req->peer_addr, sta->addr, ETH_ALEN);
-	ret = ath11k_debugfs_htt_stats_req(ar);
+	ret = ath11k_debugfs_htt_stats_req(ar, stats_req);
 	mutex_unlock(&ar->conf_mutex);
 	if (ret < 0)
 		goto out;
@@ -503,21 +502,13 @@ ath11k_dbg_sta_open_htt_peer_stats(struct inode *inode, struct file *file)
 	return 0;
 out:
 	vfree(stats_req);
-	ar->debug.htt_stats.stats_req = NULL;
 	return ret;
 }
 
 static int
 ath11k_dbg_sta_release_htt_peer_stats(struct inode *inode, struct file *file)
 {
-	struct ieee80211_sta *sta = inode->i_private;
-	struct ath11k_sta *arsta = ath11k_sta_to_arsta(sta);
-	struct ath11k *ar = arsta->arvif->ar;
-
-	mutex_lock(&ar->conf_mutex);
 	vfree(file->private_data);
-	ar->debug.htt_stats.stats_req = NULL;
-	mutex_unlock(&ar->conf_mutex);
 
 	return 0;
 }
-- 
2.53.0

