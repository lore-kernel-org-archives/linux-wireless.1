Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598289;
	b=F83g5JZWgWDt4SJL1Ae2C6xGQMNtjtxajm4n2zD3QYj3/7RZaupIaH0E9uBF2FRB0VLn
	 IDe6/hP10MR8TjrtnkgD7zpWGm6AwzttnbUF5rPDBuQK7nsph51MPTNMow7N52WUvd2Gd
	 KkcbkZ/vwdMDSD1QoQ+KjA+ZKJV6o4l1jpGtem9GA7862a2Z8JQQKrXI2vYzzVa1ZZbMu
	 tEe6NzuohKcEMCXGcircIV/Enr0OjjaZZXVAaGwJQk6UZBLR3XfZqLzmtISwRAZOTlrvz
	 iAYCm8mHLsFNG/LGS37Lr23Xmt+6QNxjX3tee2IgqwutvEqNs6a9RaHcxv2wlW0sLVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yWzSM/Kzy5GYgDCtRdZ8vykdBJpE7N5y4A+jwIAglNY=;
	b=ZukpkuaJEATxfU20ic4nWKcRBphYBlnpWfUJn2reC/vqk0HVF3LqFpv+L3QATnR3BO+v
	 +hBOHlWClTQ8pdc+WP3eUweGG59FQOGi4H83n44BQw6GjHBFtEWfPjmhbLgQvLuIa+dg3
	 PkwH0xE1h6l0AxsCEFJTQZ27VDVa8w3B6cT4O2o/lxgGnPuHZw6Ki9CbxXwc2t+xp2RZm
	 z1YHOkJeWK6hw1vGrqoaEgSLLAiE+9Ym/SuBjFD9CdRjhLeFeVxCjYDBbDOiV9sVUeE1L
	 6jukP0UtTfCiwuIGGsDqPt9PwjHRrdE8LW2PYwscti2SRnyB+vsk5x3W1Xw2tLDM0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="dgju/YUz";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6023F60A261A
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6023F60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dgju/YUz
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5545be0390so150875466b.2
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598288; x=1797203088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWzSM/Kzy5GYgDCtRdZ8vykdBJpE7N5y4A+jwIAglNY=;
        b=dgju/YUzrofTvpiOsl7/0C8neWj1AvOekJu4erNGdB76OxTUlMW+/Yjkekgk4g7TV6
         xG4ltSzC0FN5fdAHMGw8qtGtnNCp1HlGLgWIyO7mN7/BZqe3quJaiFhO9D8+BYHWnlhX
         4CYx3C3WEdoDPK9DkU0iyE591mW9WCN2nqg9egHbu9DbPmtHZuqESDfYw5MI4LwDZ02S
         Lg7RrfWq05o04iGjs3AXplDP0mypth8vl2pyqOkb41YiVzhI21knkvnUJYg/2Q9+dF8s
         gwxan3hy/cSKGcSvccZALElr0S0IvMHPQXIRCKt5Rs6T25rF8g7ULYkjpCo43I9KpJec
         wSzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598288; x=1797203088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWzSM/Kzy5GYgDCtRdZ8vykdBJpE7N5y4A+jwIAglNY=;
        b=qmsCg/4Mr2MCHCWxqBTr3r1fRrTaSUN2Qb9fTzT7wLA5ZynzdnLmYzRFRVkkM2zaJo
         3dKtU7EDbkK9n9t5+nFWBIQRqGnqB3YF9I7qeOYBIUfS31koIHmcIg5PL0DesHZ/DDcT
         WKCf0yjxL85ia+IVBcvjZe+0acTm79EiLEYBlJPMGPZbJhBLJ7wuw+Ytm5JX3Qe8iNzK
         Ma2xe1mN54kL58iy1Vt6r557aBluMLhsk2ShxMyhp7LOWWewom9EGRcjWMOgdIOYCjd5
         lIzpPFIN7uVyOPhfpkFOfTxoiRDdH0PYJOmFjeE1xXeuEs2ndcu04ysohlTZUxHeMPj7
         xMFw==
X-Forwarded-Encrypted: i=1; AL+hErHcp3i5F2AlWpdM0bYRKRv90jh2AD6iLEDOXnnjYYlAEmfKvVIftRXsf/9UgWz5Xz6OsTEzr4FwPMA00pnBOQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z93GssjDWfV6AOHb6xqhGCjGy7xGdMQFDYwU9VRBvqVPss9RkKs
	On09u9l1PSf7mN3vzWbmlIsdS+YOl3cL3cblM3+wbyVpogbSmQ0a0vdbGhtwv7KY/Q==
X-Gm-Gg: AZFdTZfRM1mjHPF/eDZSyM438oP4S92IjR95+QteGiULHqoV5gzj8x8zXknFBgiGllP
	pJpt55SSE9WQxDt/lKVpTLTt0SD+KWngTySrfshCtkKcWvD2vfwbpoD21d20+J/0ncK4QpfCnvi
	2x+OWd698xkyPKoGvqD5I34d63Ix9xIE4sh5gV/+pjR8JGGH9VbYOe49SqU9KatZgst+ZM39S0J
	n0nnqDoCRSDS7uYvdITnITj/NZTm9vbBrx2EevZgo03yRqCCYjpOfdo73JFK0cEb0YXftptAnsm
	pgLDIbjhrnsV9hXRcRZlfgUQhm4HLsr2C6HfWdqzq6JvcCIjQ9WbqmFb+Yw3qFfy1oN4W2m90TS
	dLcKWk6kP6pCcHQqA8g8qYESt3Ry+QeIlk2GeswyU/ycP7Hh/R9i+6SlIOOa/QgLI5nnOYot5vs
	m+LUJSETs8e6eZQhQEW4/NXM6ZZey9eEFeDznZVFQOI0k6xnS1OhUKK+3xAEgVfqEDq1IN3JpXY
	60483UA9E0CS1lWi7NtWbTn3QW0L4kdTlys9jtiGkERqS7mblV3U1Dn0k52CwYk5yaWXivklcqE
	zKn0GbLGAQqAjOokdK/iVZU37ID/eXdgTORwLmEfM4RsKMjJp4e0gVqCW07cMOT7QwKn5g5WpiS
	l5II+6grlxD5IomgKTycIIM/2/41Dsd91mAP0K5U8h5jFYu1Ytr8LyhysvMPbFGoSMsioFXp9tE
	M9bzCXPuihJvgLZL4tVKzjoT0HwcVlVzaI8bNcNdt67Kp2lVMyqLm9g5xqCWs4QfB6nOfq4JTLY
	mrBSJyt4oXEHVq1XoJVxlI1bVKmUXY2YruoGv+5PfX7cQJBH5cfEOErO62UfXfKxqp3XShB6fg2
	eKbEaw4kK+SAmFCGHTU1p3fJCs+GzvumPcH5FN7eQoYVbW61h8XBl4c1Zw9uFmZh
X-Received: by 2002:a17:907:9283:b0:c2e:5efe:f1cb with SMTP id a640c23a62f3a-c52621caafemr545556466b.8.1796598287846;
        Sun, 06 Dec 2026 15:04:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:47 -0800 (PST)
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 06/13] wifi: ath11k: end a reset when the radios it restarted are back
Date: Mon,  7 Dec 2026 00:04:29 +0100
Message-ID: <20261206230436.620621-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

ath11k_mac_op_reconfig_complete() ends a reset started by
ath11k_core_reset() (reset_count back down, reset_complete, is_reset
cleared) once recovery_count reaches ab->num_radios. But
ath11k_core_post_reconfigure_recovery() restarts only the radios that
are started: a radio in ATH11K_STATE_OFF, FTM or WEDGED never reports a
restart, so with one radio down the reset never ends. is_reset then
stays set, the next QMI SERVER_EXIT skips
ath11k_core_pre_reconfigure_recovery(), the restart work no longer
restarts the radios after a crash, and every later reset finds
reset_count above 1, waits ATH11K_RESET_TIMEOUT_HZ for reset_complete
and counts as a failed recovery. With no radio started at all, the
reset also waits ATH11K_RECOVER_START_TIMEOUT_HZ for a radio to reach
ath11k_mac_op_start() before it powers the device down.

Count the radios whose mac80211 restart reports back, those that
ath11k_core_post_reconfigure_recovery() restarts or finds restarting,
and end the reset when that many have completed. When there are none,
do not wait for one before the power cycle, and end the reset from the
restart work once the firmware is back. The restart work reads is_reset
once: the radio that its complete_all() wakes can end the reset before
a second read, which would then restart that radio a second time.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 49 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath11k/core.h |  3 ++
 drivers/net/wireless/ath/ath11k/mac.c  |  9 ++---
 3 files changed, 45 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 9fce073c661d5..4db58d0db62fa 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2463,11 +2463,12 @@ void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab)
 	reinit_completion(&ab->driver_recovery);
 }
 
-static void ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
+/* Returns the number of radios whose mac80211 restart reports back */
+static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 {
 	struct ath11k *ar;
 	struct ath11k_pdev *pdev;
-	int i;
+	int i, restarting = 0;
 
 	for (i = 0; i < ab->num_radios; i++) {
 		pdev = &ab->pdevs[i];
@@ -2482,6 +2483,7 @@ static void ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 			ar->state = ATH11K_STATE_RESTARTING;
 			ath11k_core_halt(ar);
 			ieee80211_restart_hw(ar->hw);
+			restarting++;
 			break;
 		case ATH11K_STATE_OFF:
 			ath11k_warn(ab,
@@ -2489,6 +2491,7 @@ static void ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 				    i);
 			break;
 		case ATH11K_STATE_RESTARTING:
+			restarting++;
 			break;
 		case ATH11K_STATE_RESTARTED:
 			ar->state = ATH11K_STATE_WEDGED;
@@ -2506,11 +2509,30 @@ static void ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 		mutex_unlock(&ar->conf_mutex);
 	}
 	complete(&ab->driver_recovery);
+
+	return restarting;
+}
+
+/**
+ * ath11k_core_reset_done() - end a reset started by ath11k_core_reset()
+ * @ab: device
+ *
+ * Called once every radio that the reset restarted has reported its
+ * mac80211 restart complete, or by the restart work when it restarted none.
+ */
+void ath11k_core_reset_done(struct ath11k_base *ab)
+{
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
+	ab->is_reset = false;
+	atomic_set(&ab->fail_cont_count, 0);
+	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
 }
 
 static void ath11k_core_restart(struct work_struct *work)
 {
 	struct ath11k_base *ab = container_of(work, struct ath11k_base, restart_work);
+	bool is_reset;
 	int ret;
 
 	ret = ath11k_core_reconfigure_on_crash(ab);
@@ -2519,10 +2541,18 @@ static void ath11k_core_restart(struct work_struct *work)
 		return;
 	}
 
-	if (ab->is_reset)
+	/*
+	 * The radio that reconfigure_complete wakes can end the reset and
+	 * clear is_reset before a second read.
+	 */
+	is_reset = READ_ONCE(ab->is_reset);
+	if (is_reset)
 		complete_all(&ab->reconfigure_complete);
 
-	if (!ab->is_reset)
+	/* No radio reports back to end a reset that restarted none */
+	if (is_reset && !ab->reset_radios)
+		ath11k_core_reset_done(ab);
+	else if (!is_reset)
 		ath11k_core_post_reconfigure_recovery(ab);
 
 	complete(&ab->restart_completed);
@@ -2585,12 +2615,13 @@ static void ath11k_core_reset(struct work_struct *work)
 	ath11k_core_pre_reconfigure_recovery(ab);
 
 	reinit_completion(&ab->reconfigure_complete);
-	ath11k_core_post_reconfigure_recovery(ab);
+	ab->reset_radios = ath11k_core_post_reconfigure_recovery(ab);
 
-	ath11k_dbg(ab, ATH11K_DBG_BOOT, "waiting recovery start...\n");
-
-	time_left = wait_for_completion_timeout(&ab->recovery_start,
-						ATH11K_RECOVER_START_TIMEOUT_HZ);
+	if (ab->reset_radios) {
+		ath11k_dbg(ab, ATH11K_DBG_BOOT, "waiting recovery start...\n");
+		wait_for_completion_timeout(&ab->recovery_start,
+					    ATH11K_RECOVER_START_TIMEOUT_HZ);
+	}
 
 	ath11k_hif_power_down(ab, false);
 	ath11k_hif_power_up(ab);
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 075880b907780..e90458c78a32a 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1023,6 +1023,8 @@ struct ath11k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
+	/* radios restarted by the current ath11k_core_reset() */
+	int reset_radios;
 	bool is_reset;
 	struct completion reset_complete;
 	struct completion reconfigure_complete;
@@ -1282,6 +1284,7 @@ void ath11k_core_free_bdf(struct ath11k_base *ab, struct ath11k_board_data *bd);
 int ath11k_core_check_dt(struct ath11k_base *ath11k);
 int ath11k_core_check_smbios(struct ath11k_base *ab);
 void ath11k_core_halt(struct ath11k *ar);
+void ath11k_core_reset_done(struct ath11k_base *ab);
 int ath11k_core_resume_early(struct ath11k_base *ab);
 int ath11k_core_resume(struct ath11k_base *ab);
 int ath11k_core_suspend(struct ath11k_base *ab);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index d35d0f16ba797..aecdae6db2451 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9284,13 +9284,8 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
-				ab->is_reset = false;
-				atomic_set(&ab->fail_cont_count, 0);
-				ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
-			}
+			if (recovery_count == ab->reset_radios)
+				ath11k_core_reset_done(ab);
 		}
 		if (ar->ab->hw_params.support_fw_mac_sequence) {
 			list_for_each_entry(arvif, &ar->arvifs, list) {
-- 
2.53.0

