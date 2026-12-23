Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028521;
	b=jy6Ft85h7uRz9d9FTVQa1ykFL646zAdvmJF1X4HW0fJiCCoRyH/BW1GDwskYKuR48poV
	 +Y5xbqD+gtwW5iaTp4R6B1qxHZ26aunDi00RTnyX6f5Mm9wmeVrEr1lsw0KyzhpWUpKRY
	 OQ0P0+eyVqHJ0VynhphI8rkkwZPiFR9zTgjJUwPBsXs/vl+LW0F3wrJp6hi9twjGWKOBs
	 6xj0zz1Y/0r1hKhiyJWonzioWcKeoB8vrJ34yS5Ed8hizimffyDyBE6BlsvAvhm5hBe6+
	 7XJsTuFI8H+zmFz4diweFZPlPP0BB9VB8FmBbtwBZSfWIcY72rMXZnSV83Eel3Nl9bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=;
	b=ElEhknZHMhQd9ZNfAo3ZCRfQhp/ybWIv64HQOwtq1kg331SRMFQeDY2my2J63E6LwZuZ
	 BtOMYhEzuNpVDCOAUW5LzEVPDncVEA+0VqutjfbD66Q9aJiQMEDsUo3M0WQY17EQouqFM
	 bid+/jH2TXYUSxBMhISo2QKvEA03rJs1BNQKu50J6dsZ90dwXJJFfBshXlw3aHxN+Rg0D
	 dZhf6ei5ifjAbTg6cX0jgCGRCEmo5nxX2GcOL4z2cPZk5eZJPAvJRR0hMv1GxLJptDVZ/
	 YmNdgb8XCLRCRs5fivBtl1b0jcTW69cDNJNBNDGKaWrET2Tw6oG7kUI9avXp4CUKBmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UGsZIfso;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C3860A6F47
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C3860A6F47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UGsZIfso
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c559e9bf774so239579966b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028519; x=1798633319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=;
        b=UGsZIfsobvZfIlFSTWsqQfbgD+n2SiOALhGz27TrZbRntziEyA+8aCupkTEHFHwmBs
         QMsd02fGKmsD/6S8nbJ8BIsBmQ9+xIPxkQpWi61EEOsSNtr6LCS/mZ5hXjXyWtiQOHVE
         omVJ75XQckJw8lKjaZwaORAa7WmB3B56muz/pqW4rT9s57icZ3oLQFHNR+g257WsqMLj
         WFHD9UUpsVuRfB/QCxdEQTvdmhfrxPD4E5dNx4R6B5KK1zbNLH6DWBnSi5A2tNq3AtAZ
         cd9bHp96NYkyAI1q8yUbPWg6yXK/X5e0S+N5FunYZ0xwD6ROYt89myuh/6QRKPIS8lPM
         pYqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028519; x=1798633319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=;
        b=EfeVb+UAlv36RmZy3CFoFutV3G7s0yFdYeqAMdg/lhp8LUvh2taOZWQFRGia/YCdMf
         1f72WiHqOsheGwbhCopfwdxlF/xCWfJiNLoBwE4Ri61R/pQhirFnwoSjvE6wyyU5E4cn
         5MdluOQtRl9FZbRdMyAlN/i4StmPGbeMQCveXLy2HUpNGWtikljwJCIWckrrAhWMLzel
         FiJ6/wxkWRBq6C0TXVVVpML1teXTo/rgJK/rJWKH3PQFGKy/Czew54/CHsqTw02rWTkz
         /Rs9eTXUIr265ZgNAnfqbdWlCqv1IRHh67zHoDhuASqI1svvP6HkG5Zwu2TjPRVvO8LK
         iSOw==
X-Gm-Message-State: AB4q+uEiVopNpu/sSDWMKONf7777eWoJwv9yjwxkC/pNfyK273tQEiJW
	XILQGQQXa9ZNx29RcBSZsaPJcfLAuyd9LUMn3XE4ii9SHjBMt3sjvAWGYRWZjjLXmQ==
X-Gm-Gg: AZFdTZd8H3pb6pKP6V+51fVb3FZbUjCz0nxJYxC/g2x90JNcppjuzCDE5accmBsdYUX
	CwwD6Z/sFr86DXUaHYrKYdjuWZsvXtbuM83AqhNA8nWA5skgpy/+F+/v3FNVrOffTftsn+oh8D+
	4jNYumYzBTaod6BRBVJoXpgzZ/xJ83P82Ymz8DtXyu18zo+0Mhu94C1EnRs4ad4BioGYtYvY3Eu
	ePkx0kn6Zmo1nG3nAF0ZYqnp2iBA4KquBgBvrT6tLjfJ0pJPjRrfcx1IIa5JSfuDHDVeAkjFJQ9
	UXCdW9qsstUAmltHUnFwTz9eGl69efHAdHaWmvlKa0B4Jl4cIOER7gWrpfRiQSoJNEHHcVpcE+U
	aBkYYJ+wtoPCcq2kpUmNxCdmDLCWlHpK4hy8kFAMe1i9YoslfW0QAbr0Ckkb9iC/47kPBeWxBjC
	lO+ZTHEAP2lXy+3nai1k4AQ0WcQwSGtYYSDSwvmTVQM1D7B48hTx+9JV3ev7HbonAaAyvRYys7I
	zl/zPySklb8qeIHs+8qoSVq9tLq5pgyaF3zH4GYA9rCoKWPpfPgUsvnlq/4jfN9dqmPGmbrI5eH
	FzwrYtuVxu0rdWt/RCko2qteYP1YjXX4pNcz0sBDfgt8WyHkgaQ3BIfmdSlqe7gIKvrh1FTo3vA
	8VFRD9PWILJ0wSqcEwDd42oeTwXRq6JVTewlJfBPqH5KJSRoExpjt/sPgNA+S//yn7W4q9/njj0
	RXOlHnxqN6GrMptMC52ZmRqTOcOUnx6YoF9yx4O9iAX2Cbqx+s5y6MMMnb563zg1RO6GrGvOcms
	HIL6jnujr2tph+b/u7xxd9cMiERAGaZGLMvYs3Gsraq8Ei/Posvfp+bTta4dUnuJnrZmN3QEUHz
	Fq0H4Y7/hO7+4cWwIBQ7I26DFfHLhrwFew==
X-Received: by 2002:a17:907:3f8d:b0:c4c:eb16:4014 with SMTP id a640c23a62f3a-c59ea5e3064mr361687766b.1.1798028519173;
        Wed, 23 Dec 2026 04:21:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:58 -0800 (PST)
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
Subject: [PATCH ath-next 03/12] wifi: ath11k: fix use-after-free of the HTT stats request
Date: Wed, 23 Dec 2026 13:21:43 +0100
Message-ID: <1083d6fcf68b066938b6e20f9b5bc89dbdc6919c.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

