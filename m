Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598297;
	b=AeZScbJYo2OKC43ShZC/9MPOLVcxmsTt0Jb9pl0M17QAAWsPyJf1294jBtO+XtfyqgU6
	 O2xBGl+oKa2He6+IrEQsS7odsbRuiYYJe+/5Xqi4eOj1uCGMPTwHPqjWijqlAlgeELAt9
	 ONUP7SwiJEGMHSRx5HNwanttkrgE50bDEWzF7qK7rXFOIc4x3XLCA5ReHTB/IN4Bev/jQ
	 bypqo196S/OwnukoS0YFKXSKeqCkp7KjNBSNM6wOym82H2i0Yd2xELvUXda4lS5HJcx9L
	 H7hMVlSclV25U+IsbX3GxAEoiYcpat5eqcjWuk8ZvzrRK4C93p60nvEVsBCp7DaPM5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6QfAjeFDxG56aROwjd7bQ/DyQRSSCB4/RyIxvgUKj0A=;
	b=ZrBUqlNd/YfGn0bnEjvC0iaL0o2haNhADe0uspxb6fCjAKDHqZTEWCezwz6rCCc0YiFf
	 K8kB0FDlG5TcrwRLqQeozlG7vRUVLvYcQYsXE/NjcCmgXwzbnjPZ7M5LrPiXE7GHSoQbJ
	 cZyC7c2OGpmEwVkCrnIT7Ju252Zij17LGYrad/IEovFmFG2WZtCAJGta5UGHiURF3ydJJ
	 pqBEmsNLNb+8ZXaQnG64Xi+Ehg+XuCGCojgz26/JDqh2X3ti8TqooLoY/ATO/5NxA9Q68
	 PAwrUrn5T1R9L+sLI4JOU1ku5PVnUNgRZjZDQ56LLgjvg5Q/QlSSzXhitim5MvsL6Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=w2Qjgs3i;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9551C60A383A
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9551C60A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=w2Qjgs3i
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5276c2a802so175658266b.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598296; x=1797203096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QfAjeFDxG56aROwjd7bQ/DyQRSSCB4/RyIxvgUKj0A=;
        b=w2Qjgs3i8cAKr+a9m1mf0655qZ8WNPndRi5T8F5qUwuF72R448BRqX4kFbhUxE9Iox
         gCerRsBo7YlB3adMwOBtSbLbXt49CC3O8LeuLUVVljfuYCJraNQ0kUKpfBSFfIvuBGey
         Xp7exxlH04flnnTcX/5e5KK16/j+BAtUFfbylV2w4d5KIuwmJ5u1uLdgRSQeEVDV+mvc
         98AadbvyHiSZnPfT6oXOqI1Pul2sOhCjhhGWv6w3e8nRnzfyh2coHdTjRbMeUcSoQLz8
         aVunlJXbYjae2Krwvt1sBJArhl4oDG0hrrZ62NZ8SKUKWfXGV4z+mjhmhTooGRaXb2y3
         QNDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598296; x=1797203096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6QfAjeFDxG56aROwjd7bQ/DyQRSSCB4/RyIxvgUKj0A=;
        b=2RLvWwCdVbGjpPntozL8gRRdzRnZkF1t7Ac0QUS8Wd6Vk3uDpBRvpzjHIZA3mb4WiN
         u+iM/HVrYsuH312y9oethNDDkJr4gqdX65oZcbM2AOY/wZCheucgkrK2FN3A0ZhNFyn0
         JJP5zQPlkenv6JLr51fYLslGodT6e3153YbfDu7X9HMnEspN2HM6ypQ423T3wZtAPhNI
         DuXqT9YeCG9lGyGwPm797YIA0OKH0TtYdKHteHXNS7nQwz6Pr5hTpALd3VD0Kmo7dAbs
         81JJTKz8U9OTUIsSp3D/Zb+9K6Kx1IRtSWCocYwaCfvMkoVY08X5Z4nscpNjLDNg2nnA
         fCZg==
X-Forwarded-Encrypted: i=1; AL+hErH11d2VoIDQvubpSWbCheY2pY+tAusDRE9pqjyFcGJTGpbmbvS0R1Qet9uOJ8d/ihwPSdA2L4j1leLq5K5Z9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8xMtrINCi+rurZojkyJzo3IoglvBdRLOlrgo7eCJJfzZaxwL5u
	4rfP+svLuTWPGZ3Sfj2GugQa1VmvF4SXiJC2SZiwtgY9ztntdAPuA6iM5Ab/kCVbxw==
X-Gm-Gg: AZFdTZcRsnUrJ09icV9PnupuPk+/1b7e2DA3PZUTdBDahbya06LiUbbppXCu4xDFgdd
	ReC+d/3yfWFXgQEDyHwKbTCWWedlI/TyqZlmVrJ8J+VD0+BRmo8ztv+lWy3mBgJuGwDS/8fCL8U
	Ws2LssCJPL0Vz+1f5V/lW506uxHAv8Jfk/PMRFWm/Bbe+TP075VcrLMovXZ6IRkWDe/bCoz8K9G
	3ml08PNyPXtaq1rNLd4iy6h15SHFZOknB5U7GALV9GgL0oQ5jS989orBEvkDFJVJ97ONtWOWqgB
	iXXwNPRfbZTWZiT9XAB028TTgWtTgPmaNOaMKHr0ijZPWOopWUeVpldC2lK/ul5pKna64Z5gCWL
	LOk7yrnxqt7ly/cfUjMUY5sJuYhHujSXvbi4RJFGQSdr/R/HufjDehL3PfeHvtJ5BFtHJ/ETyrV
	vXOd7rJmKGj3scElfi+5qX+UuKPkSu+/9rGkdiMw0I5wgJ7wuUqpkxH1WkSYvSoa8E58MEELyw8
	V6oV6TC4qaZdbgaSj4lgDSEryiskPUbk8ibETVnVdCd1SDaM2WANFt87aB9m97D85AgJe9j3Lz0
	kOl09dLddmVA6W+8f5dswAXQMxygSQ1v1dnta/iQUSrHjfapYBDbVQVIr1bZDd/cKsGl/s0BYdn
	Qj8pV054MTJxH3WRvZ3AdtN+o8H661nBTTeQ9VFIS9qb2bgPc4iEDJpkkZHQ1kbBo0TCpGuv1yD
	ZSOaidiRGBz3bmyU357EPwOmlRC35lcLaixNaUFYjCG9aV997IPAE21FxD+/yujVuldxLTQT26d
	hLO/YRfQPJpnr3Fd/OU0GVW6k/4kIRHIBWUChZ+4+qOylMb2XRmm4Cp8LzJ9e1rc6J0g0TCJLeM
	JCrfanrR2i28cysCrLLmrH2rN2FJLCymMatoMcq1v7g=
X-Received: by 2002:a17:907:9348:b0:c46:cf73:bdf9 with SMTP id a640c23a62f3a-c526220a2f7mr540880366b.21.1796598295952;
        Sun, 06 Dec 2026 15:04:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:54 -0800 (PST)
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
Subject: [PATCH ath-next 10/13] wifi: ath11k: do not skip the reset for a crash during a restart
Date: Mon,  7 Dec 2026 00:04:33 +0100
Message-ID: <20261206230436.620621-11-julius@bairaktaris.de>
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
  the firmware is back, as before.
- ath11k_core_restart() records that the firmware is back in
  ATH11K_FLAG_RESET_FW_READY. A reset that finds the flag set ends the
  previous reset in its place, counted as a failed recovery so that the
  limits on consecutive failures still apply, and runs as soon as the
  restart work that set the flag has finished. reconfig_complete()
  ends the reset only if it clears the flag itself, so exactly one of
  them ends it.
- A reset requests another mac80211 restart for a radio still being
  restarted, as the SERVER_EXIT handler does since "wifi: ath11k:
  restart a radio whose firmware crashes during its restart", so that
  ath11k_core_post_reconfigure_recovery() does not mark it wedged.
- A restart during which the firmware crashed and that no other restart
  supersedes leaves its radio on, as a radio that runs when the firmware
  crashes, without reporting it recovered or ending the reset; the reset
  for the crash restarts it.
- A reset that waited skips itself only if the firmware has not crashed
  again since the previous reset brought it back.
- A reset zeroes recovery_count only once post_reconfigure_recovery()
  has taken conf_mutex of each radio, so a reconfig_complete() of the
  restart it replaces, still running, does not count toward it and
  leave the count above reset_radios.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 46 ++++++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/core.h |  2 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 17 +++++++++-
 drivers/net/wireless/ath/ath11k/mhi.c  |  5 ++-
 4 files changed, 61 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index ed6763a0fe432..a9cc1035abc8c 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2604,8 +2604,12 @@ static void ath11k_core_restart(struct work_struct *work)
 	 * clear is_reset before a second read.
 	 */
 	is_reset = READ_ONCE(ab->is_reset);
-	if (is_reset)
+	if (is_reset) {
+		/* set before a restarted radio can report back */
+		if (ab->reset_radios)
+			set_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags);
 		complete_all(&ab->reconfigure_complete);
+	}
 
 	/* No radio reports back to end a reset that restarted none */
 	if (is_reset && !ab->reset_radios)
@@ -2641,7 +2645,21 @@ static void ath11k_core_reset(struct work_struct *work)
 
 	reset_count = atomic_inc_return(&ab->reset_count);
 
-	if (reset_count > 1) {
+	if (reset_count > 1 &&
+	    test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		/*
+		 * The firmware that the previous reset brought back crashed
+		 * while mac80211 restarted the radios. That reset is over and
+		 * failed; this one replaces it once the restart work that
+		 * brought the firmware back has finished.
+		 */
+		ath11k_warn(ab, "firmware crashed again during recovery\n");
+		flush_work(&ab->restart_work);
+		atomic_dec(&ab->reset_count);
+
+		ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
+		atomic_inc(&ab->fail_cont_count);
+	} else if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
 		 * completed, then the second reset worker will destroy the previous one,
 		 * thus below is to avoid that.
@@ -2652,28 +2670,42 @@ static void ath11k_core_reset(struct work_struct *work)
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH11K_RESET_TIMEOUT_HZ);
 
-		if (time_left) {
+		/*
+		 * The previous reset ended. It covered this crash unless the
+		 * firmware it brought back has crashed again since.
+		 */
+		if (time_left &&
+		    !test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
 			ath11k_dbg(ab, ATH11K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
 		}
 
-		ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
-		/* Record the continuous recovery fail count when recovery failed*/
-		atomic_inc(&ab->fail_cont_count);
+		if (!time_left) {
+			ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
+			/* Record the continuous recovery fail count when recovery failed*/
+			atomic_inc(&ab->fail_cont_count);
+		}
 	}
 
 	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset starting\n");
 
 	ab->is_reset = true;
-	atomic_set(&ab->recovery_count, 0);
 	reinit_completion(&ab->recovery_start);
 
 	ath11k_coredump_collect(ab);
+	/* a radio that mac80211 is still restarting is restarted again */
+	ath11k_core_restart_reconfiguring(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
 
 	reinit_completion(&ab->reconfigure_complete);
 	ab->reset_radios = ath11k_core_post_reconfigure_recovery(ab);
+	/*
+	 * Only now: post_reconfigure_recovery() took the conf_mutex of each
+	 * radio, so a radio still finishing the restart of a replaced reset
+	 * has counted already.
+	 */
+	atomic_set(&ab->recovery_count, 0);
 
 	if (ab->reset_radios) {
 		ath11k_dbg(ab, ATH11K_DBG_BOOT, "waiting recovery start...\n");
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 369b01a3dc876..8b28b20be0285 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -288,6 +288,8 @@ enum ath11k_dev_flags {
 	ATH11K_FLAG_DEVICE_INIT_DONE,
 	ATH11K_FLAG_MULTI_MSI_VECTORS,
 	ATH11K_FLAG_FTM_SEGMENTED,
+	/* the firmware of the reset in progress is back */
+	ATH11K_FLAG_RESET_FW_READY,
 };
 
 enum ath11k_monitor_flags {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 676962fa978c3..fde51912f8406 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9349,6 +9349,18 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 					ATH11K_STATE_RESTARTING;
 	spin_unlock_bh(&ar->data_lock);
 
+	/*
+	 * The firmware crashed again during this restart, and no restart
+	 * that supersedes it has been requested yet. The radio is up like a
+	 * running one, and the recovery of the crash restarts it.
+	 */
+	if (recovered && test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
+		ath11k_warn(ab, "firmware crashed while pdev %d was restarting\n",
+			    ar->pdev->pdev_id);
+		ieee80211_wake_queues(ar->hw);
+		goto out;
+	}
+
 	if (recovered) {
 		ath11k_warn(ar->ab, "pdev %d successfully recovered\n",
 			    ar->pdev->pdev_id);
@@ -9365,7 +9377,9 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->reset_radios)
+			if (recovery_count == ab->reset_radios &&
+			    test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY,
+					       &ab->dev_flags))
 				ath11k_core_reset_done(ab);
 		}
 		if (ar->ab->hw_params.support_fw_mac_sequence) {
@@ -9376,6 +9390,7 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 		}
 	}
 
+out:
 	mutex_unlock(&ar->conf_mutex);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68f..6ddfdf33ca459 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -283,8 +283,11 @@ static void ath11k_mhi_op_status_cb(struct mhi_controller *mhi_cntrl,
 		}
 
 		spin_lock_bh(&ab->base_lock);
-		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags)))
+		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags))) {
+			/* a restart in progress must not take it for recovered */
+			set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 			queue_work(ab->workqueue_aux, &ab->reset_work);
+		}
 		spin_unlock_bh(&ab->base_lock);
 
 		break;
-- 
2.53.0

