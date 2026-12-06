Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598300;
	b=r3BIjz3CUVieM2YxOJ/kxIwWfoH0d7jNRl8YTayURqkXBt8xmcBnYuUr66kg2hvVC1gn
	 nBPedk7CpID4KLSqwo5ynC0cN6wdNPPz2dnqFlr7H4IDu3ZY7HIJSBVecHKxhTnn1km+u
	 t6RwE1wOLMcEO9wZsSiudmSgQq/SsvQXs2oychU1Q2lMVHNx6EiwLoyIeD6n+OtfpCL2Q
	 j57QllKpFFfeODRpEX54QH+sx/MK7ouSctCDNgJwrBHTIWIK8TuEQXrwV5WXt/ivole1E
	 jTNAkfKKchxfjS/u9ruIHpHgWTmVuLxndnOJtSIsAt8Qlkuvrx7dA5LH9xjxl7wthXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G+QmDNYO/WW1bOoArnuv6wwynqtHF1RDZGCLYuh1WE4=;
	b=3UKL3CoWguh2FeO8YE9vsxNn0SEiC9YpGaaodIeCJzfl+UT8aSShc6nCGSwJV3a0wg1J
	 zGHbN6op1iUwgGIzfNFdxyBsQJ7KRMnbNrOfd8H8o5EPvmpxk+2yASjzL2XclyyzL4xjx
	 zpif9pV0m+WKXrlJ+c85fZPpkFO8SpxPPGnJWPgvnKRplHVihAAPSfVid3jdmtKClHW6U
	 ks4LAt4jmWFQC8ahdtbesIYWtNOuDdIfLsqurPW+ufb/ZqJyYNIQ72SOCO5dmEDsNUaGU
	 I/JlQIVB9yeTael/rENby/O5wUt4dhZeLZKdaxFFl0HDjIKGRUgZcSoWFq2hQbXw2qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OzegokZZ;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B745360A260F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B745360A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OzegokZZ
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a574bffso426508166b.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598298; x=1797203098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+QmDNYO/WW1bOoArnuv6wwynqtHF1RDZGCLYuh1WE4=;
        b=OzegokZZOezUY464lPdO9WDUiLAOCU8jQrD3HK6ac2Hr9a3twUo3cLy9rirxmJU23d
         dGOgj4s28+kgi+l3RD6Rz8JnhQPWORQZUnXKV8WUNunXB9FzOVQU8Hmc9o98zJ8tJ6If
         e6VA5CIZF4zTF+uTLu7L524g29iYVEtXkwFzyuRLyYzpwToSU35ue3aNEWm0SIR5LT/+
         eDlHVyDuMvaIaiQRroe9G+hSLLKkNFKcEmV3vAhYoRsq2zl8mfELkLAzlhw3LFabta1U
         7eFACuj2dY2NTCPqzV2Yz0atwTO5AfCnsoojGyXTyWoVVXfhTjelJcAk01XCIrzvMfWN
         hW7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598298; x=1797203098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+QmDNYO/WW1bOoArnuv6wwynqtHF1RDZGCLYuh1WE4=;
        b=LuHhWDF9PDNMchT+NR/R/2UFRqoUXmvt2w2gFroaGQVwfx7C26MrU5GkKXJpQWJfLU
         HNiWA6EulZy7syU/TaNY1DtPPjivyy0HzSAdsjRD4xdSN3fIHfQpB2uqin3JjeRTDqE7
         K6jRFRFHfn1yBdKjdO+9zTiqx5qoENoe/mV8W3ugB4XR3bZ0/YVo22AcbKhMNXaF5fM+
         vTkm6QkkA58mc1cCZ81eAZAfSAknhUe5Ri7lxiNLywZmFghdk7vf8mEv/ljRUX9rV0vN
         P+XiFdj5jFNq3dUfAk8wIHI2qCJRG+oSbCr0nLPr43rWuG63tZi6BU/8jd/prFJGCU+C
         wGZw==
X-Forwarded-Encrypted: i=1; AL+hErFsRkMyjko4u2H5lr5Z/wj+NzcO0HawCHDm92KFic8f38OHiR1+TV3I9L8zL90Yvi7/mPVK5ROBwJ2DWA9dWA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/LZAnC1S3Uma5WNblTmKZOCfowSHPqehR3CeZyP7Vrs5VCl+7a
	1qX7E744Xlcy9BKuCbEuPiIfGvUi2eK4nqbstcsTlTt1VpBrjObhJZGm8KcjXtc5vw==
X-Gm-Gg: AZFdTZd4Mxntb2gOtCEqiSOrlLWWpj4bDW1T7N5TlPjeazI1cf6Nb3UCsymMApAFYuz
	zEcw8zE9pMw6ZJYjximEZvNnIHEmawnC1lg3GgO11G/zEnH+u6J0B40g3P8aSZOvxAfcro5PVoj
	nVHLRh6xtHfutNqRipPUu6NvFZxs4Su0/nTvvC43aluoxaxEZmZOIdHfA+2pSg/GKybpe49psRP
	ZIJkXlLEXIhJN9hbxdB90dspPUP6KLkb6TT6oFWYVRGpuBTx5XxFQlQ5NUSWUPxdxuQUDWRhIWQ
	PAS/3Edc7eAtJbUCXMYMcYy+/qNV27AndaNqclfFgPv2Pva0AVlbFfsFiSLYueo1O66B8TBV9/2
	pzOuZNcVrKeJboI2Fa23r8S9BkoLeqjw/2fCsNOOU06YKbmqxOvb3Sq3rgwEg3rpD+5Ezuufo8f
	tHl406xkv03/0sn7LQbYkoMkhpTgrdefhCRw6FVq/J7UdHssaAND6q+81KhOhVe8sF2vJW6wAaA
	tgxJ7CnufMbYFk2shxSv86nLeGXycbWg4yrL8CQUqdv7wB9HSQssNU8c7hrQZq7m8kp/JI9abjt
	NcAvZPa5d6Q+euqHV4hIrwLu0LKGJv4K8KgTDd8uWD7UH4Vts0ZAoPF7xvyZkp2gF+YW8Djp7r/
	J3LSkISI979gfmIwiEAhEkbMHRtZ5MWeed1DZ1w8FWFhS5O590f3byKgfVhKA8O/LJ7SBm5Go8U
	Hy0D5+DUO96HM3Wk9uY9hoNAXmVAWjhc3h/hqPBqDwAXG4kIIpmvN3ja3danZXCxNcffnaMBcRT
	Cbj0b36XC3EYlpHedBx4lQkm1I3QiGEeiUVktRA3BcyjdkYsdDOt+LQjnnSSS0JEXd9Xzh4LPI6
	jwoiXJeX0StEX92R8ClCYm/LNU+X2PcTwdF2473ZmZM=
X-Received: by 2002:a17:907:3f0a:b0:c42:3a77:80e5 with SMTP id a640c23a62f3a-c526246ad25mr537399266b.29.1796598298107;
        Sun, 06 Dec 2026 15:04:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:57 -0800 (PST)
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
Subject: [PATCH ath-next 12/13] wifi: ath12k: do not skip the reset for a crash during a restart
Date: Mon,  7 Dec 2026 00:04:35 +0100
Message-ID: <20261206230436.620621-13-julius@bairaktaris.de>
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

ath12k recovers from a firmware crash in ath12k_core_reset(): it halts
the radios, power cycles the device and, once the firmware is back,
ath12k_core_restart() asks mac80211 to restart every hw. The reset ends
in ath12k_mac_op_reconfig_complete(), which marks the hw on, reports
its radios recovered and, after the last one, decrements reset_count
and completes reset_complete.

If the firmware crashes again while mac80211 reconfigures the hw,
the new reset finds reset_count above one and waits up to 20 s for
reset_complete, as for a second report of the crash already being
handled. The running reconfiguration goes on against the crashed
firmware, with WMI commands failing under ATH12K_FLAG_CRASH_FLUSH,
and ends in reconfig_complete(), which reports the radios recovered
and completes reset_complete. The new reset then skips itself: the
firmware stays crashed and nothing recovers it. If the reconfiguration
fails instead, the new reset runs only after the 20 s timeout, and
reset_count stays one too high from then on, so every later reset
waits 20 s as well.

A crash reported after the firmware of the previous reset is back is
a new crash. ath12k_core_restart() records that the firmware is back
in ATH12K_FLAG_RESET_FW_READY. A reset that finds the flag set ends
the previous reset in its place, counted as a failed recovery so that
the limits on consecutive failures still apply, and runs as soon as
the restart work that set the flag has finished; reconfig_complete()
ends the reset only if it clears the flag itself, so exactly one of
them ends it. A restart during which the firmware crashed leaves its
hw on, as a hw that runs when the firmware crashes, without reporting
it recovered or ending the reset. mac80211 holds the wiphy lock across
the reconfiguration and the reset takes it before it halts the radios,
so the reset then halts the hw and has it restarted like any running
hw. A reset that waited skips itself only if the firmware has not
crashed again since the previous reset brought it back. A reset zeroes
recovery_count only once ath12k_core_post_reconfigure_recovery() has
taken the wiphy lock of each hw, so a reconfig_complete() of the
restart it replaces, still running, does not count toward it.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.c | 44 ++++++++++++++++++++++----
 drivers/net/wireless/ath/ath12k/core.h |  2 ++
 drivers/net/wireless/ath/ath12k/mac.c  | 16 +++++++++-
 3 files changed, 54 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index f29935b2253a1..0a7abd8d97cc9 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1717,8 +1717,12 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags))
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
 			ath12k_core_reset_done(ab);
+		} else {
+			/* the reset ends once mac80211 has restarted the radios */
+			set_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags);
+		}
 
 		mutex_lock(&ag->mutex);
 
@@ -1765,7 +1769,21 @@ static void ath12k_core_reset(struct work_struct *work)
 
 	reset_count = atomic_inc_return(&ab->reset_count);
 
-	if (reset_count > 1) {
+	if (reset_count > 1 &&
+	    test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		/*
+		 * The firmware that the previous reset brought back crashed
+		 * while mac80211 restarted the radios. That reset is over and
+		 * failed; this one replaces it once the restart work that
+		 * brought the firmware back has finished.
+		 */
+		ath12k_warn(ab, "firmware crashed again during recovery\n");
+		flush_work(&ab->restart_work);
+		atomic_dec(&ab->reset_count);
+
+		ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
+		fail_cont_count = atomic_inc_return(&ab->fail_cont_count);
+	} else if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
 		 * completed, then the second reset worker will destroy the previous one,
 		 * thus below is to avoid that.
@@ -1775,26 +1793,38 @@ static void ath12k_core_reset(struct work_struct *work)
 		reinit_completion(&ab->reset_complete);
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH12K_RESET_TIMEOUT_HZ);
-		if (time_left) {
+		/*
+		 * The previous reset ended. It covered this crash unless the
+		 * firmware it brought back has crashed again since.
+		 */
+		if (time_left &&
+		    !test_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
 			ath12k_dbg(ab, ATH12K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
 		}
 
-		ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
-		/* Record the continuous recovery fail count when recovery failed*/
-		fail_cont_count = atomic_inc_return(&ab->fail_cont_count);
+		if (!time_left) {
+			ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
+			/* Record the continuous recovery fail count when recovery failed*/
+			fail_cont_count = atomic_inc_return(&ab->fail_cont_count);
+		}
 	}
 
 	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset starting\n");
 
 	ab->is_reset = true;
-	atomic_set(&ab->recovery_count, 0);
 
 	ath12k_coredump_collect(ab);
 	ath12k_core_pre_reconfigure_recovery(ab);
 
 	ath12k_core_post_reconfigure_recovery(ab);
+	/*
+	 * Only now: post_reconfigure_recovery() took the wiphy lock of each
+	 * hw, so a hw still finishing the restart of a replaced reset has
+	 * counted already.
+	 */
+	atomic_set(&ab->recovery_count, 0);
 
 	ath12k_dbg(ab, ATH12K_DBG_BOOT, "waiting recovery start...\n");
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index f52f50edbeb2a..5a996636f4d9f 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -289,6 +289,8 @@ enum ath12k_dev_flags {
 	ATH12K_FLAG_FTM_SEGMENTED,
 	ATH12K_FLAG_FIXED_MEM_REGION,
 	ATH12K_FLAG_MULTI_MSI_VECTORS,
+	/* the firmware of the reset in progress is back */
+	ATH12K_FLAG_RESET_FW_READY,
 };
 
 struct ath12k_tx_conf {
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index cbd9a770a335f..e804f60187af8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13626,6 +13626,18 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 	ah->state = ATH12K_HW_STATE_ON;
 	ieee80211_wake_queues(hw);
 
+	/*
+	 * The firmware crashed again during this restart. The hardware is up
+	 * like a running one, and the reset queued for the crash restarts it.
+	 */
+	for_each_ar(ah, ar, i) {
+		if (test_bit(ATH12K_FLAG_CRASH_FLUSH, &ar->ab->dev_flags)) {
+			ath12k_warn(ar->ab, "firmware crashed while pdev %d was restarting\n",
+				    ar->pdev->pdev_id);
+			return;
+		}
+	}
+
 	for_each_ar(ah, ar, i) {
 		ab = ar->ab;
 
@@ -13650,7 +13662,9 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios)
+			if (recovery_count == ab->num_radios &&
+			    test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY,
+					       &ab->dev_flags))
 				ath12k_core_reset_done(ab);
 		}
 
-- 
2.53.0

