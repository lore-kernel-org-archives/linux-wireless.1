Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660024;
	b=fInvkw3yS7s7hYyquGTPzTWt6o+OhZQM99LL1qoC/X3uglkstSRq7fH/wvmjf9aQO/Ts
	 ZXzVwScBKg1zyV59TPuuRsYD2270ic8LogB28JiDN8zBz7DRYJ1oh6WWFOtno3cippnei
	 joh1l0z6y/wrTY4NvSXmVqZ/6wC84Fyyputg9G8Mj1nZbC0uXt+j4U7jfvYUFLG/WQHyU
	 bvhEYGOM7R02KHmOWFxpyaV7gevJKe3/ehzqJ0F4c7SAwC6ZbdS0ej5NL7a4rHpHSAqdm
	 BkMjVBdpedebt5F0r8w41K6YQHUGvsNShKkDEsg7MRuZsLktpOytNAN1Fhl8a4P/Aug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W8YtmrF9ESmjDGTxLRH2XJZmGDBhbeYk6OYNCDmvxo0=;
	b=Jne6Norek4xxnaRet3iAah2rPi120Xyuys5Wn+ryKVv+r/MVxDSzw8vPyplDyJ/Sy4GZ
	 4rbdcnc6jT/QZ8BVddEcjcDQrsZ5AA/uFdyAyWP4Dow/bgkoHIEYvECX9LEQfpZn2+cq8
	 sXchQizwEp8geQYPV9dBdLibL4sWO1J8MzvwxR0Uxl2SHd6atDKOOyifooCs9xG/kZF1b
	 i/DyhwiAodSq05mAOJhvW4Gwxmy3K99IKPVEls7r/mAMLyglEgjWLn/nvkgU45ZtWwTCI
	 wV9asNpm3VIXKF1Xdm9ezv62ZDAEX2+JAh1T2PB+3nHKYUJt8mtjpj4qMyJJ8CAf9Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WdJae9og;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F72606A684
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 06:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F72606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WdJae9og
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ca0025c1so457158366b.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 22:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660023; x=1798264823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8YtmrF9ESmjDGTxLRH2XJZmGDBhbeYk6OYNCDmvxo0=;
        b=WdJae9ogfKD+BXYW1us3wSVc0hYGuVNEvLIy7+aGX+xc46/fji8tI2VbtCj9V+qacK
         4QmGG+8NxeRpC0iqk/RteYdVAH2l/wMXWa+qIn1XLDlBpqW2mEjtpSlt4iEzKchlSu13
         ICM9I0QLKFlUymW/XMwKGBAfPOVsykeF5XQmIK2bJvOb+gbfhn/ZnvVAls2w1sUeS38w
         9IwwfZtYn07QijSFB3iRx06xU2hBtRe1uHC0f3u7csO8l9CdcjzRh5Ndhes6L/FQ4IUF
         u9DgnjHJhqMRIh7GGGyCwZIm02JpvufFQ0LTRn4RzqSgvGBo+v44sA1a5mFnHeo/ngGS
         CNeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660023; x=1798264823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W8YtmrF9ESmjDGTxLRH2XJZmGDBhbeYk6OYNCDmvxo0=;
        b=YJqIh4vmAF3EKR6UDFF7MBQFTO8LapCRvv9CJjWvEShQX99NR7/Z6elVC6/kVPeWS/
         AU6DsdRYCJXl9Jg+M05oFMy66aXIxufx0Rgzb5afqgYnyUmN6dWlLCvtr9RsNZIUQplG
         HL6yLucNBM9JidphloHa15gsW+rZT02PxtOsc4rhNaxG+Y1NRDzwWXwf8FLt26u6rZ9A
         UJ2iCpjB8d1UCIAD0a/hQgPKwSo73UQEcmHMtvi3/zaxDQVk+umxOurVhM1iuNie0hS7
         D1DazPTOhDhala3VTmc1nA653VOxTmAEbPqusoJ3LO7/FndweyOkFv/R7FphdYrOs/Zn
         1DSw==
X-Forwarded-Encrypted: i=1; AL+hErE3+UygPJNnhmraqBJNx8SU3U3aEtQHMPLfWL8Ma58cJ4zZEm2c0ctzEamMrOwnZnFXd6TqPfIN/sronn13OQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7AY+jFxOWBg9alh9VUlSN7vRkt2Q4CLYZUIDUiMQx8paOHqHw
	c/gnBHLSh8zX2ao/4VNFG7JED8nlb3xk4EZXmzd6Thi8EhqEolJEqGDoXeVJojcXBQ==
X-Gm-Gg: AZFdTZcg6WZJm1ySqe13wRp39w1GNdAetfgEHJrSF/LYXmu+BAr1wZpWlSGSC3M/Jwj
	wSrF0Xx+lx+uz6nWBLqLKRfC1w8uZD/fB7y5Kwa9tUJcbKe1xrqTgJ7C1n03ZQVj2jNDs+eFT2P
	CkUGq40hh1ldanQhIXN5veReT4TAX+59dU5Fe2fT2piEBAE16cC6ErUONrSG+0k9IDcLS4651ct
	cv+5R2cx1fUBAgKj9zbkglFYa2kABKZfWB6YWdyuQWg06G9lKTLHi8l1gscAtfAtiapLwzzUd75
	u+M0TBNb3T1G5cHaPaSxaqp1oxBCGaGe+5VQbmertYR+HB4HbUzzB/J5rPZQz/sf1lvmU3Sv4VN
	E2FR0lvVi7TvlN0vzvQVKo2kCx7xjeWnBmLNuYejkghHac11/hg3RXqM3MEGWgoIZkdW0wwLm4P
	44uUhpu1kPdkYmSytRwBhR+77YxPdBeBhphZBG87j1tK5fLOiQiH2XmmpBfV7PXx+mTc7rw7EoL
	GiJac7gR0kS2CC+t1qh/1Fev9hzj8oSKu7RCSwWzlUA7HObBRoX4mKl1O6LDFP4xAmTTFomPCyq
	2j3TfvtX1J3Zo2LiuMwaXUWEaz5rSoSPZNTiXpnBIIFDHV3gfqeYSx+Q60SJvVchL2AoieuxS0J
	iPxjOlgx10eZvJCF+LHytnIkF/Nk996g/EwdkQWLw/SSHQiIrImKXz6S8rvqBExwk+93rjZKozs
	V98euapcdKS1Ml8nLln6BRsw9jyLnVCJVl1x7WN4ueVseyHCOzYmLvtYDcc0I3W69Iuh3KTNx9y
	GCpKJvgZrjNaNFqAyhc2AB41McApz9EuoX8tpm8wAOMPB+qmNyBogDjYpLQYK18ZxI7W7u/cX04
	r5rmN2aoaSv2u3MesSHRvLIbXmJdowJFPw==
X-Received: by 2002:a17:906:c14f:b0:c46:d493:501a with SMTP id a640c23a62f3a-c599c67a6b5mr29943766b.22.1797660022554;
        Fri, 18 Dec 2026 22:00:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:21 -0800 (PST)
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
Subject: [PATCH ath-next v2 11/15] wifi: ath11k: do not skip the reset for a crash during a restart
Date: Sat, 19 Dec 2026 06:59:52 +0100
Message-ID: <20261219055956.3803827-12-julius@bairaktaris.de>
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

On PCI devices ath11k recovers from a firmware crash in
ath11k_core_reset(), queued by the MHI RDDM callback: it halts the
radios, power cycles the device and, once the firmware is back,
ath11k_core_restart() lets the mac80211 restart of the radios go on.
The reset ends in ath11k_mac_op_reconfig_complete(), which marks the
radio on, reports it recovered and, after the last radio, calls
ath11k_core_reset_done().

If the firmware crashes again while mac80211 reconfigures a radio, the
new reset finds reset_count above one and waits up to 20 s for
reset_complete, as for a second report of the crash already being
handled. Nothing tells the running reconfiguration: the RDDM callback
does not set ATH11K_FLAG_CRASH_FLUSH, and the QMI SERVER_EXIT handler
leaves the radios alone while is_reset is set. The reconfiguration goes
on against the crashed firmware and ends in reconfig_complete(), which
reports the radio recovered and ends the reset. The new reset then
skips itself: the firmware stays crashed and nothing recovers it.

A crash reported after the firmware of the previous reset is back is a
new crash. Handle it as ath12k does:

- The RDDM callback sets ATH11K_FLAG_CRASH_FLUSH before it queues the
  reset, so WMI calls fail at once and a restart can tell that the
  firmware is gone. ath11k_core_reconfigure_on_crash() clears it when
  the firmware is back, as before. Before the flag, it requests another
  mac80211 restart for a radio still being restarted, as the SERVER_EXIT
  handler does since "wifi: ath11k: restart a radio whose firmware
  crashes during its restart", so that the calls that fail on the flag
  find that restart pending.
- A reset that finds ATH11K_FLAG_RESET_FW_READY set, so the firmware of
  the previous reset is back while not all of its radios have reported,
  ends that reset in its place: clearing the flag keeps its radios from
  ending it. It counts as a failed recovery so that the limits on
  consecutive failures still apply, and the new reset runs as soon as
  the restart work that set the flag has finished.
- A reset requests that restart as well, also for a reset through
  debugfs, so that ath11k_core_post_reconfigure_recovery() does not
  mark the radio wedged.
- ath11k_mac_op_start() waits for a reset as for the recovery after
  SERVER_EXIT: until the reset has set up the radios, then for its
  firmware, both outside conf_mutex, which the reset takes to count the
  radio. A restart requested by the reset would otherwise reach the
  firmware before the reset set it up, or hold conf_mutex while the
  reset waits for it. reconfigure_complete is reinitialised before the
  reset requests a restart.
- A restart during which the firmware crashed and that no other restart
  supersedes leaves its radio on with its queues stopped, as for a
  radio that runs when the firmware crashes, without reporting it
  recovered or ending the reset; the recovery of the crash restarts it
  and wakes them.
- On AHB nothing queues a reset for a crash. The QMI SERVER_EXIT
  handler ends a reset whose firmware is back in the same way, and then
  handles the crash as one outside a reset: it requests the restart
  that supersedes the running one, and the restart work restarts the
  radios that are on. It skipped both while is_reset was set, and the
  restart work took the path of the reset, so that a radio whose restart
  the crash cut short stayed on with its queues stopped.
- A reset that waited skips itself only if the firmware has not crashed
  again since the previous reset brought it back.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: request the restart before CRASH_FLUSH, wait outside conf_mutex,
    no queue wake on CRASH_FLUSH (Sashiko); SERVER_EXIT ends a reset
    whose firmware is back, for AHB; rewrapped to 80 columns.

 drivers/net/wireless/ath/ath11k/core.c | 57 +++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/core.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c  | 29 ++++++++++---
 drivers/net/wireless/ath/ath11k/mhi.c  |  9 +++-
 drivers/net/wireless/ath/ath11k/qmi.c  |  6 +++
 5 files changed, 90 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 63bb684b9b4d8..b7f1b85f75fa8 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2467,6 +2467,7 @@ void ath11k_core_restart_reconfiguring(struct ath11k_base *ab)
 				   i);
 	}
 }
+EXPORT_SYMBOL(ath11k_core_restart_reconfiguring);
 
 /**
  * ath11k_core_recovery_start() - note that the firmware is back for a recovery
@@ -2753,6 +2754,26 @@ static void ath11k_core_reset_fail(struct ath11k_base *ab)
 	ath11k_core_reset_done(ab, false);
 }
 
+/**
+ * ath11k_core_reset_fw_down() - end a reset whose firmware went down
+ * @ab: device
+ *
+ * Called when the firmware goes down. If it is the firmware that the reset
+ * in progress brought back, while mac80211 restarts the radios, the reset
+ * failed: end it, so that the crash is recovered as one outside a reset.
+ * The reset powers down the firmware that it replaces before that firmware
+ * is back, so its own power cycle does not end it.
+ */
+void ath11k_core_reset_fw_down(struct ath11k_base *ab)
+{
+	spin_lock_bh(&ab->base_lock);
+	if (test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		ath11k_err(ab, "firmware crashed again during recovery\n");
+		ath11k_core_reset_fail(ab);
+	}
+	spin_unlock_bh(&ab->base_lock);
+}
+
 /**
  * ath11k_core_reset_radio_done() - report a radio to the reset that counted it
  * @ar: radio
@@ -2884,7 +2905,21 @@ static void ath11k_core_reset(struct work_struct *work)
 	reset_count = atomic_inc_return(&ab->reset_count);
 	spin_unlock_bh(&ab->base_lock);
 
-	if (reset_count > 1) {
+	if (reset_count > 1 &&
+	    test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		/*
+		 * The firmware that the previous reset brought back crashed,
+		 * or a reset was requested through debugfs, while mac80211
+		 * restarted the radios. That reset is over and failed; this
+		 * one ends it below and replaces it once the restart work that
+		 * brought the firmware back has finished. Clearing the flag
+		 * keeps its radios from ending it first.
+		 */
+		if (test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags))
+			ath11k_err(ab, "firmware crashed again during recovery\n");
+		else
+			ath11k_info(ab, "reset requested during recovery\n");
+	} else if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
 		 * completed, then the second reset worker will destroy the previous one,
 		 * thus below is to avoid that.
@@ -2894,8 +2929,13 @@ static void ath11k_core_reset(struct work_struct *work)
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH11K_RESET_TIMEOUT_HZ);
 
-		/* the previous reset ended and brought the firmware back */
-		if (time_left && !atomic_read(&ab->fail_cont_count)) {
+		/*
+		 * The previous reset ended and brought the firmware back. It
+		 * covered this crash unless that firmware has crashed again
+		 * since.
+		 */
+		if (time_left && !atomic_read(&ab->fail_cont_count) &&
+		    !test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
 			ath11k_dbg(ab, ATH11K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
@@ -2922,15 +2962,22 @@ static void ath11k_core_reset(struct work_struct *work)
 	ab->is_reset = true;
 	atomic_set(&ab->reset_radios, 0);
 	reinit_completion(&ab->recovery_start);
+	/* before a restart requested below can wait for it */
+	reinit_completion(&ab->reconfigure_complete);
 
 	ath11k_coredump_collect(ab);
+	/* a radio that mac80211 is still restarting is restarted again */
+	ath11k_core_restart_reconfiguring(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
 
-	reinit_completion(&ab->reconfigure_complete);
-	/* the radios do not wait for the firmware in a reset */
+	/*
+	 * The radios wait for the firmware on reconfigure_complete in a
+	 * reset; the recovery ended below lets them go on to that wait.
+	 */
 	down = ath11k_core_recovery_start(ab);
 	radios = ath11k_core_post_reconfigure_recovery(ab, true);
 
+	/* once each radio is counted and its conf_mutex is free again */
 	ath11k_core_recovery_end(ab, down, true);
 
 	if (radios) {
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 63f52f1ab3180..7975a6f3e889a 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1318,6 +1318,7 @@ int ath11k_core_check_dt(struct ath11k_base *ath11k);
 int ath11k_core_check_smbios(struct ath11k_base *ab);
 void ath11k_core_halt(struct ath11k *ar);
 void ath11k_core_restart_reconfiguring(struct ath11k_base *ab);
+void ath11k_core_reset_fw_down(struct ath11k_base *ab);
 u32 ath11k_core_recovery_start(struct ath11k_base *ab);
 u32 ath11k_core_fw_down_count(struct ath11k_base *ab);
 bool ath11k_core_fw_recovered(struct ath11k_base *ab, u32 *down, bool *back);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 371f16510b533..22720f10a5907 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6625,7 +6625,10 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
  * whose restart was superseded by a crash is restarted while the firmware is
  * still down. Wait for the recovery of the last firmware stop before this
  * restart talks to the firmware, and set @down to the count of stops it
- * ended. Returns false if the firmware does not come back.
+ * ended. In a reset, that recovery ends before the power cycle; wait for the
+ * firmware then too. Both waits are outside conf_mutex, which the recovery
+ * takes to count this radio. Returns false if the firmware does not come
+ * back.
  */
 static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar, u32 *down)
 {
@@ -6633,9 +6636,8 @@ static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar, u32 *down)
 	enum ath11k_state state = READ_ONCE(ar->state);
 	bool back;
 
-	if (ab->is_reset ||
-	    (state != ATH11K_STATE_RESTARTING &&
-	     state != ATH11K_STATE_RESTARTED)) {
+	if (state != ATH11K_STATE_RESTARTING &&
+	    state != ATH11K_STATE_RESTARTED) {
 		*down = ath11k_core_fw_down_count(ab);
 		return true;
 	}
@@ -6645,6 +6647,9 @@ static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar, u32 *down)
 				ATH11K_RECONFIGURE_TIMEOUT_HZ))
 		return false;
 
+	if (back)
+		ath11k_mac_wait_reconfigure(ab);
+
 	return back;
 }
 
@@ -6699,8 +6704,6 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		spin_unlock_bh(&ar->data_lock);
 		restarting = true;
 
-		ath11k_mac_wait_reconfigure(ab);
-
 		/*
 		 * A crash after the wait that found the radio RESTARTING has
 		 * not requested a restart for it.
@@ -9409,6 +9412,7 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 				enum ieee80211_reconfig_type reconfig_type)
 {
 	struct ath11k *ar = hw->priv;
+	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif;
 	bool recovered;
 
@@ -9430,6 +9434,18 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 					ATH11K_STATE_RESTARTING;
 	spin_unlock_bh(&ar->data_lock);
 
+	/*
+	 * The firmware crashed again after the move to on above, so no restart
+	 * that supersedes this one was requested. The radio is on like one
+	 * running when the firmware crashed: its queues stay stopped until the
+	 * recovery of the crash restarts it.
+	 */
+	if (recovered && test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
+		ath11k_err(ab, "firmware crashed while pdev %d was restarting\n",
+			   ar->pdev->pdev_id);
+		goto out;
+	}
+
 	if (recovered) {
 		ath11k_warn(ar->ab, "pdev %d successfully recovered\n",
 			    ar->pdev->pdev_id);
@@ -9448,6 +9464,7 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 		}
 	}
 
+out:
 	mutex_unlock(&ar->conf_mutex);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68f..611e461f61616 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -282,9 +282,16 @@ static void ath11k_mhi_op_status_cb(struct mhi_controller *mhi_cntrl,
 			break;
 		}
 
+		/* before the driver calls of a restart fail on it */
+		if (!test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags))
+			ath11k_core_restart_reconfiguring(ab);
+
 		spin_lock_bh(&ab->base_lock);
-		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags)))
+		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags))) {
+			/* a running restart must not count as a recovery */
+			set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 			queue_work(ab->workqueue_aux, &ab->reset_work);
+		}
 		spin_unlock_bh(&ab->base_lock);
 
 		break;
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 570a86779fd7e..643745a1a46df 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3231,6 +3231,12 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 				set_bit(ATH11K_FLAG_QMI_FAIL, &ab->dev_flags);
 			break;
 		case ATH11K_QMI_EVENT_SERVER_EXIT:
+			/*
+			 * On AHB this is the only report of a crash, also of
+			 * one during the mac80211 restart of a reset.
+			 */
+			ath11k_core_reset_fw_down(ab);
+
 			/* before the driver calls of a restart fail on it */
 			if (!ab->is_reset)
 				ath11k_core_restart_reconfiguring(ab);
-- 
2.53.0

