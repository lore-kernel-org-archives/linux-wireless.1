Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660012;
	b=Lapf4dCJft1NGPqidlgDVVjdu5nUKUvj7n2wNfcTM8i7N+CSMEcAt/fRnE83bypP/AY+
	 Mf9EImUMeYAdZ4I4M8QsHihTe6DCvkmm0hngxA+mcJfimq3MWtnHFMFx5qGStPPwhazhs
	 YMujO3Mgm2JNr6bbRtsP1OxwsSJw2CoGg3thkV06y7ck7E12wXWY4CWl2Yelfvapwr4ZG
	 vF0e7hTbJ85doTJ5IJl2jYIdMom/sh4P4XEaepo8tZnKMEyebE/OZd731ZRmuk6GSg1Nk
	 YQ5v9qZm661oRUot5Wcoz1xA4xRmlNawYAEi1b0TSBT0SA61Q6GG3yqKY3UZNNo/KsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3hrc93SPuk4bdLgsytvzvgL4pFyyull2VH3BoaEnouc=;
	b=1+HeJ9rox8iEEYjGdInAQc48lyNr0cjC8kZJewR2pMzZMX5gcgACd34e6RTQtm7Llawe
	 ujvYwijy/aU68SstQEFYyUesDCc9rk1iuR7JCpzlc/RCqrXXcwql1NOCNgVHrvHPJJZIv
	 MwZbrK4UiMPOOmaG46hxiKylsXLjs0sEM77qMhttF/o2Nfrv14pOM6UI6fz7Q3Bivoc5e
	 Bg3uOI6DIO5gSCMIE8LuB8Qn6yozo8yGMwrUkhmeR7kOZ2TNKhjVLF9G8cr/padsa7OGa
	 7oyPZxVTsLNXUDwRBuphudi0Y/QDLotOzTk9ULuKU0Sk0pnm5JJPio13B+gZGDL3ejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TlsIwmz1;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B67606A689
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 06:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B67606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TlsIwmz1
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55abbe80d3so429614766b.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 22:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660010; x=1798264810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3hrc93SPuk4bdLgsytvzvgL4pFyyull2VH3BoaEnouc=;
        b=TlsIwmz1WNOq9kJWZ2IVwxuXTz4raBRQMRaWvxxjOyGzjowp7+3GxbazVZ9MlsfnFZ
         wTyC8ebXoVOataFmHV034e9Qhazlpucy0UN6227CbuxkhKdlvtZMkt1HvP7YypqHEkdx
         M27XMc64hWCl4kLchIMlAvr+O8/CzbsjpeFU5/D5nBw+BBR29KNGygSZN3HicDo6/dkY
         lxTP6+0AHTjiZvuZ3G2VJjK3HsTqwd8cXBAOy7P5qKQgd1m9KVkMqR1E1oL6V0jUqOb4
         R7EwmD18TP5qFfUVmMifriZqe0ZkRbHDBd4gCsDA/lhg0WuS1kSqpd5vF4NXndSaDMbH
         86OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660010; x=1798264810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3hrc93SPuk4bdLgsytvzvgL4pFyyull2VH3BoaEnouc=;
        b=ieXpGn2DrYYmsoxmASkpDmsXximc/aWAr9VuWgZQDXBG/T4mRe4aRBwUwx2Z1975BX
         HaVZBIXvgog014b9D7gn8HbovbFxjuOsowG6cc0xRR7R53qgYet9fxWx9WfBM26AXrGr
         qF1/2fG+imeMSogXuqPXRzcJHlLClBctLVkhA/xAB9zxyK9kaEpQH6Y2KpiRINNCFeGB
         zRuDczGhAObLULXwF83Gnds06Lf7mMLPEr+qiBHWPauqHv7rQuC7m0+zYNP5ZmNr/l2o
         ur5hx70OZ0R/j/QFM/icf7I4qO2TM4z6sdSIOJfZQoKXLRP3VNa3+3EX+lH5G7/H/GNF
         FqJA==
X-Forwarded-Encrypted: i=1; AL+hErFIh5oBHH+yyRtV8qSF6sa+iG9hACN6ws3WYsJPJB57peZkSt5k1YxJ6QvdZBZGpthF3o7XvtS18ADUPZ4CXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMg3fcV2UkOamLMShsbWKN+Q3Pmg9UNUo3xDHxB4jOpJCgiEuk
	zQv7QFKfkjna2jViN3cGsaXGXf6uuVl1EaH2yJ3wZyRCfK6pmfubbt6xtzEdauKRyA==
X-Gm-Gg: AZFdTZebRrMpJ3u5HKQfGxXYhIoNQxP+LHTPDtNDdG7ihi04IE4Qcf6lZzDGRcI98C9
	ssTCvZ/yeDMwKF7ADTscPDbtY/+OWT2c6TA6OnQS5itWlvHyPeBV/cwbjEj8TYmVucpfc965nAq
	Kairmk0wPIDVwLPbfS48YN87KFxs1CBpo8nFl9U8jmteELUfScEAlwgr+4RqIMux7UGAh1aBeet
	EcjUpuIeu04NXNdLXSilVF/eIy2gVjjVauog1ebT9xYka0/iF9FnXa1iNG4t0IMjxOvJ/ZJs/3z
	uE1/hKSuOgr+USY3XyfagRja9zuQXLBrSw4VcaAZlUNQNLt9UaRWiMg4R93N7XB4A0LUvvdpRhm
	+DFCqYE3d46B/aKJQH4FGmlmemFgnuaefkiyQsHQE+/guDusnzyEnYBEaS9whljXbex7WY7ysBr
	1WRLCSWMQg4MxaR+YBYrGt+bAcXucH8+TbO+kgJEELmW8XnPzjfBhwQN5wLHosivYnrR4WaxNW7
	uu4mLgyeZNfk6bIscGTIjZvJuezSm4a6ZlrZqYHPvfYovBPkLfJkYVElGD0rUEbEcATvGi5ZyuF
	+FppJaCVVX0ooVgJXr+5Thf3sYQ5PGuoqsnigQ8fU9SOeB+SkGp+PYnAIU19o8AOmMAMEtZGGIK
	72vOyiChDoCuJGV+BE+fNlzNq7cZYKXZRcxgJsfpX5x6hnJKFtq/aG36VxMPGcwT0uSKz3fFIkO
	PQAV/7q/XjgaWKmgbGGfFmw3Nr/mzLaGlhlMIcILz3h1IS/Y37kgBqCfDNW6loUq9E3RYJBJjeA
	eZt2oRKeRFPYQA/7+w7XquwGnf/CqzgpEm/2JiEeZo6zEWR003htdACuB4cdzxKzaJZTyI8m3Hi
	1OX41bPI+Y2tP7AzeMOfCx+RfhRErUwteQ==
X-Received: by 2002:a17:907:7293:b0:c55:c7ee:93a2 with SMTP id a640c23a62f3a-c599c6835e0mr29065866b.24.1797660010203;
        Fri, 18 Dec 2026 22:00:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:09 -0800 (PST)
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
Subject: [PATCH ath-next v2 06/15] wifi: ath11k: power cycle on a reset once the first radio waits
Date: Sat, 19 Dec 2026 06:59:47 +0100
Message-ID: <20261219055956.3803827-7-julius@bairaktaris.de>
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

ath11k_core_reset() restarts mac80211 on every started radio and waits
up to ATH11K_RECOVER_START_TIMEOUT_HZ (20 s) for recovery_start before
it powers the device down and up. ath11k_mac_wait_reconfigure() counts
the radios that reach ath11k_mac_op_start() and completes recovery_start
only when the count reaches ab->num_radios; each radio then waits up to
ATH11K_RECONFIGURE_TIMEOUT_HZ (10 s) for the firmware to come back.

Each radio is its own ieee80211_hw, and ieee80211_restart_work() holds
the RTNL from before ieee80211_reconfig() calls drv_start(), so the
restart of the second radio waits for the first radio's op_start to
return. With two radios the count stays at 1: the first radio gives up
waiting after 10 s and reconfigures its interfaces and stations on the
firmware that has not been reset yet, while ath11k_core_reset() still
waits, and the power cycle comes 10 s later under the reconfigured
radio. With a radio that is not started, which never reaches op_start,
the count stays short in the same way.

Complete recovery_start from the first radio that waits in op_start:
the radios after it cannot reach op_start before it returns, and they
find reconfigure_complete done once the firmware is back.

Fixes: 38194f3a605e ("ath11k: add synchronization operation between reconfigure of mac80211 and ath11k_base")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change (was 5/13).

 drivers/net/wireless/ath/ath11k/core.c |  1 -
 drivers/net/wireless/ath/ath11k/core.h |  1 -
 drivers/net/wireless/ath/ath11k/mac.c  | 19 ++++++++-----------
 3 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce1332449..ec9fa8a8188ff 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2581,7 +2581,6 @@ static void ath11k_core_reset(struct work_struct *work)
 	ab->is_reset = true;
 	atomic_set(&ab->recovery_count, 0);
 	reinit_completion(&ab->recovery_start);
-	atomic_set(&ab->recovery_start_count, 0);
 
 	ath11k_coredump_collect(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..075880b907780 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1023,7 +1023,6 @@ struct ath11k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
-	atomic_t recovery_start_count;
 	bool is_reset;
 	struct completion reset_complete;
 	struct completion reconfigure_complete;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 432abb6f5956f..8f721aceb18f8 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6605,20 +6605,17 @@ static int ath11k_mac_config_mon_status_default(struct ath11k *ar, bool enable)
 
 static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 {
-	int recovery_start_count;
-
 	if (!ab->is_reset)
 		return;
 
-	recovery_start_count = atomic_inc_return(&ab->recovery_start_count);
-	ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery start count %d\n", recovery_start_count);
-
-	if (recovery_start_count == ab->num_radios) {
-		complete(&ab->recovery_start);
-		ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery started success\n");
-	}
-
-	ath11k_dbg(ab, ATH11K_DBG_MAC, "waiting reconfigure...\n");
+	/*
+	 * Each radio is restarted by an ieee80211_restart_work() that holds
+	 * the RTNL across ath11k_mac_op_start(), so the restart of the other
+	 * radios waits for this one to return: the first radio to get here
+	 * is all ath11k_core_reset() can wait for.
+	 */
+	complete(&ab->recovery_start);
+	ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery started, waiting reconfigure...\n");
 
 	wait_for_completion_timeout(&ab->reconfigure_complete,
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
-- 
2.53.0

