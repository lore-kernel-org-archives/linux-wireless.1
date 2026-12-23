Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028831;
	b=tm2yQjch2/y9sFFh9SdSD3r3eHY/xu/HJxN6lUGdfMDY7BpcJPo55GWkq/L13apC/Ret
	 xoyrZpKoimZ7XSIgfiaERugg6Y/x4+4wgAQZRibqMI25ozbxFn9qJCSpMDi3dP4KMS4iq
	 8mruEOho7kT5mTnAG/o2DTEIRLnyOYqP+xNB5dTux4J34aNd/iy/N1N8Ne8OM62oeNQGU
	 tAu4odOOv9LJrf9YCBOFAY+xd74FtJpLLNvK8yEQ8FNivjSfjunWDT4zeNG8J9yv7Ck40
	 pRJ1EFzzP8Xq9sLBln1ki3MuK3nMiWVXenxVDrxbpvBhw+OxzC6P2+KSwOnimFhIB9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
	b=tLbaXMMhIBIiES7aZu/8o8VaQQJW8nC1ixASDt2wXP8KxER0XsPn7ZN/chww2IkatHHy
	 5zT9GvmSaQmEtw7nMY9r7+Gq1Uos8ADz6wJT4Pvp1cscG6ylNHQEw2x6on0FoMmZLpmCG
	 yFKE8C6XGmqOidLgpmiALxpX7VTEt/G1uuHSXOS/oNcMxDOw3wIQTyg5UQ+8RKINr2gly
	 UJ16n7BdwLKaM4o+yFXveblEeMsKcaqE2+7X24jvMjtETsrRqwzm1kqfTiXfGvE4jk8kL
	 0zDV/QCf2lDikt9wndnk893S/Epb5wBrOWtWFdIafQYn+ib6XBJdUiDCFFuSyc3msLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EL3kelVJ;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0BA606A6B0
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0BA606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EL3kelVJ
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c59b602888cso283920666b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028829; x=1798633629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
        b=EL3kelVJbWU94ht/0qhtGYmXDd8t/FOmLuzjReE/EHI0N/CB5bBRSF1kJ8aihFV0YU
         z0YgzF/VCuIJB4CWNg3aPkRLmKuZDYG8DJy+as3F3YKs2gNlgAuMaOKmWAWyZDvnrA3u
         QWaEFKsneevdxMxcA4EmRwcx80R6+gKO1Q7VFiduyhtdU4uAKt3rNIecsHw/9JBBbdg7
         J8FDr73zTbzVAPGCGv7TYCib7j7GbevVO0fx4GMLxhGn1Zqb972lbhhULTHNI2mviyLG
         KhlONIdKV0xYJLScWObzS9IHpc1hT9NeM/D1DPXr8wnkNC7cKagdgJP1/CoUgussz6Ep
         ODMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028829; x=1798633629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
        b=wALAfJcDVeF1Vuy081z0b82T0c/fO4JPeCQANpE3S8XqMsPza3IDRloVoVVpOThctk
         BDi+DT/zv8rP5dT36PJf7A7y+3PNoXTi4GqbFVuWi3LxRfTHBEJ8o58SumqzPP2/VzlQ
         ErEyk/XCYr5ErwPQr5m+Yovsoxw1e1tN4s1/HDcQ8j4kZKm5RdAk4w/t8mq5bvpPX+vv
         FNZQmnVcbk9RNh8xamI5+R5bLmNmKVUofFeltvvEGzBxdcj5DKnNAmZqWenf+YWbaWNd
         rgAMWNj0/MjeXGJG+F4Wxhx9+vMmSXFWQiFbQv05S8MMVDMwfozwOFuuGceVKl+fS61T
         2mvA==
X-Gm-Message-State: AB4q+uHyzXwvRWpQ7wpqFo890Y67bcaFFyhnFghtReekmF8iBo9IaRGi
	eYxuQaQb8oedeMpCRrXhWNqz6n6xJ5Kyonb1MRrpDUdMqFRPFkceYuOcx+RG+E0orw==
X-Gm-Gg: AZFdTZc1OYfctt68YZpLGXPYYOqJFNRFsyGpeJKiLNYAfHSpntLuFeauF2XlEArephO
	0x3FfaIkW25mbUePYPjcSKD/P4NJnqUfPhE2gm7lsds1lDk7KPXsXis07gyNw5LTMM7ik1LG4xi
	uoRi6hAKjm8XPTcLYmdZ8nU/Epv33fRxgQp3ZqD1kRF2eVGfW+6mKBa92tWwUZWCTK40tnqIexv
	h6ZiTSDA64Ihd3NeYe+mZFZ3zvzGo6jAc9e+rF/Mn0NLRJKYtJBCeYrq8ufoIKOW4xl2UvvzExl
	qYUmk6KtvIyo6H20PwMGqHWKkIlafJtq5YY/6ym529HLusRCGfMN4f8mwPpfos1vH0rn5/BS2Zm
	SK7VIoX3djKds+3EvOki7I3/WBvCKq3u69YJdC7Wh44SBr3FLjqy0cd2E/vL60B+K/ZdKaXIDnA
	Wp+xwwtfYE8K7N76SOwKq91GLHsQ1QZX9jr7jRrHnnAOY7OOdiT0GsbS8xcpMDQ1dxf4CSejXDZ
	hNDjJlQs0w+apqPSzozecgQZ4eYVxtrdtq6U6m8TBelJjg+vrf3U3Jec97hcg5Agx+Zeuc5BNso
	EqkwEd1DX8WtCOlUkGvul9ntmnnzs9kdU6KfQAGrwKao+ACymHnVMGRvPGfFs9zT66tbFRg1ec4
	BV1XJPfv0/J+vA6EVw2LSJtgl4qTAoTer7CZFY9dfjqX9cpTZ4bkNJGZEnUZUvNF2IDLewYGUEv
	9mDu6g592AFa80kbu1vhFCJMRBnXKo1yDA2vIBlIg5NjNZD3dXNvZaciAi8NVZ7rB9VIMfRNI6D
	ZWkbhkIftWhHnBt+LU++LRMlKdDRmSq2Yu0P9NWcxmgCK1utI4ixG8R7M2vpJV/tCViNS2BjPlW
	AXa1bhx5dnA5IpsM0UWu/ocJIHVujK3pzT1ocKioUbbQO4QT117NZeZd
X-Received: by 2002:a17:907:3e9a:b0:c52:53ea:2383 with SMTP id a640c23a62f3a-c59ea9300femr383111266b.42.1798028829108;
        Wed, 23 Dec 2026 04:27:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:08 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 04/12] wifi: ath12k: fix use-after-free of the HTT stats request
Date: Wed, 23 Dec 2026 13:26:54 +0100
Message-ID: <476f016b49d6f101ce71b5b609430859fac9a800.1798028779.git.julius@bairaktaris.de>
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

ath12k_debugfs_htt_ext_stats_handler() loads debug.htt_stats.stats_req
and writes the statistics to it without a lock. When the firmware
answers just as ath12k_debugfs_htt_stats_req() gives up after three
seconds, ath12k_open_htt_stats() frees the request on another CPU while
the handler still writes to it. If the handler has already marked the
request as done, the open succeeds and userspace can read and release
the buffer while it is being filled.

Hold data_lock from the lookup of the request until its last use, and
publish the request only while its answer is awaited. An open file no
longer owns the pointer, so reading the statistics twice at the same
time does not fail with -EAGAIN any more.

Fixes: adf6df963c03 ("wifi: ath12k: Add support to parse requested stats_type")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../wireless/ath/ath12k/debugfs_htt_stats.c   | 75 +++++++++----------
 1 file changed, 35 insertions(+), 40 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index 727f43f7614bf..0714e444302d1 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -6112,7 +6112,6 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 	u32 len, pdev_id, stats_info;
 	u64 cookie;
 	int ret;
-	bool send_completion = false;
 
 	msg = (struct ath12k_htt_extd_stats_msg *)skb->data;
 	cookie = le64_to_cpu(msg->cookie);
@@ -6131,33 +6130,32 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 		goto exit;
 	}
 
-	stats_req = ar->debug.htt_stats.stats_req;
-	if (!stats_req)
-		goto exit;
-
-	spin_lock_bh(&ar->data_lock);
-
 	stats_info = le32_to_cpu(msg->info1);
-	stats_req->done = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_DONE);
-	if (stats_req->done)
-		send_completion = true;
-
-	spin_unlock_bh(&ar->data_lock);
-
 	len = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_LENGTH);
 	if (struct_size(msg, data, len) > skb->len) {
 		ath12k_warn(ab, "invalid length %d for HTT stats", len);
 		goto exit;
 	}
 
+	spin_lock_bh(&ar->data_lock);
+
+	stats_req = ar->debug.htt_stats.stats_req;
+	if (!stats_req)
+		goto unlock;
+
 	ret = ath12k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath12k_dbg_htt_ext_stats_parse,
 				     stats_req);
 	if (ret)
 		ath12k_warn(ab, "Failed to parse tlv %d\n", ret);
 
-	if (send_completion)
+	if (u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_DONE)) {
+		stats_req->done = true;
 		complete(&stats_req->htt_stats_rcvd);
+	}
+
+unlock:
+	spin_unlock_bh(&ar->data_lock);
 exit:
 	rcu_read_unlock();
 }
@@ -6230,13 +6228,14 @@ static const struct file_operations fops_htt_stats_type = {
 	.llseek = default_llseek,
 };
 
-static int ath12k_debugfs_htt_stats_req(struct ath12k *ar)
+static int ath12k_debugfs_htt_stats_req(struct ath12k *ar,
+					struct debug_htt_stats_req *stats_req)
 {
-	struct debug_htt_stats_req *stats_req = ar->debug.htt_stats.stats_req;
 	enum ath12k_dbg_htt_ext_stats_type type = stats_req->type;
 	u64 cookie;
 	int ret, pdev_id;
 	struct htt_ext_stats_cfg_params cfg_params = {};
+	bool done;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
@@ -6257,20 +6256,28 @@ static int ath12k_debugfs_htt_stats_req(struct ath12k *ar)
 		cfg_params.cfg3 = stats_req->cfg_param[3];
 	}
 
+	spin_lock_bh(&ar->data_lock);
+	ar->debug.htt_stats.stats_req = stats_req;
+	spin_unlock_bh(&ar->data_lock);
+
 	ret = ath12k_dp_tx_htt_h2t_ext_stats_req(ar, type, &cfg_params, cookie);
-	if (ret) {
+	if (ret)
 		ath12k_warn(ar->ab, "failed to send htt stats request: %d\n", ret);
+	else
+		wait_for_completion_timeout(&stats_req->htt_stats_rcvd, 3 * HZ);
+
+	/* The caller frees the request, it must not be found any more */
+	spin_lock_bh(&ar->data_lock);
+	ar->debug.htt_stats.stats_req = NULL;
+	done = stats_req->done;
+	spin_unlock_bh(&ar->data_lock);
+
+	if (ret)
 		return ret;
-	}
-	if (!wait_for_completion_timeout(&stats_req->htt_stats_rcvd, 3 * HZ)) {
-		spin_lock_bh(&ar->data_lock);
-		if (!stats_req->done) {
-			stats_req->done = true;
-			spin_unlock_bh(&ar->data_lock);
-			ath12k_warn(ar->ab, "stats request timed out\n");
-			return -ETIMEDOUT;
-		}
-		spin_unlock_bh(&ar->data_lock);
+
+	if (!done) {
+		ath12k_warn(ar->ab, "stats request timed out\n");
+		return -ETIMEDOUT;
 	}
 
 	return 0;
@@ -6295,18 +6302,12 @@ static int ath12k_open_htt_stats(struct inode *inode,
 		goto err_unlock;
 	}
 
-	if (ar->debug.htt_stats.stats_req) {
-		ret = -EAGAIN;
-		goto err_unlock;
-	}
-
 	stats_req = kzalloc(sizeof(*stats_req) + ATH12K_HTT_STATS_BUF_SIZE, GFP_KERNEL);
 	if (!stats_req) {
 		ret = -ENOMEM;
 		goto err_unlock;
 	}
 
-	ar->debug.htt_stats.stats_req = stats_req;
 	stats_req->type = type;
 	stats_req->cfg_param[0] = ar->debug.htt_stats.cfg_param[0];
 	stats_req->cfg_param[1] = ar->debug.htt_stats.cfg_param[1];
@@ -6317,7 +6318,7 @@ static int ath12k_open_htt_stats(struct inode *inode,
 					!!stats_req->cfg_param[2] ||
 					!!stats_req->cfg_param[3];
 
-	ret = ath12k_debugfs_htt_stats_req(ar);
+	ret = ath12k_debugfs_htt_stats_req(ar, stats_req);
 	if (ret < 0)
 		goto out;
 
@@ -6328,7 +6329,6 @@ static int ath12k_open_htt_stats(struct inode *inode,
 	return 0;
 out:
 	kfree(stats_req);
-	ar->debug.htt_stats.stats_req = NULL;
 err_unlock:
 	wiphy_unlock(ath12k_ar_to_hw(ar)->wiphy);
 
@@ -6338,12 +6338,7 @@ static int ath12k_open_htt_stats(struct inode *inode,
 static int ath12k_release_htt_stats(struct inode *inode,
 				    struct file *file)
 {
-	struct ath12k *ar = inode->i_private;
-
-	wiphy_lock(ath12k_ar_to_hw(ar)->wiphy);
 	kfree(file->private_data);
-	ar->debug.htt_stats.stats_req = NULL;
-	wiphy_unlock(ath12k_ar_to_hw(ar)->wiphy);
 
 	return 0;
 }
-- 
2.53.0

