Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660027;
	b=UmDW849HmQy7M+QngZ7h9VniE/JLMNpes4cjuaSAdZwrTJr3qPIw53g5M4jvqfEMUKwF
	 Tp6Iv5zQz0lRUlpkPojkNlFPtLBLl7du8ML6Y9CQBuXGgB3ime2NIViuDfRZ5ertog3DQ
	 ScjeWcHSsZl8nq2PFLILkqRnoONk+QIUftDEk9O/jk5sS+xaMI+/dLJewOesv1P/8BG+5
	 vWLlo2ldGXINozFD9F8rPuUzxKszfIujPaYpQQj9eqwXfEss96iCl3EdAtVEAKQ1389PW
	 OX7DZJPycM8OpTcrUPWxiVnW2g6yoKDQCiyg4qYucujhd0U9sHA26UNL8w4X4Ys+1hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=;
	b=aYXx+rCdvVuGxgkvqJGc2o0RMfUAUk+Kj4YA8LmET/O5+VzwIpfngVzaSiic7RLsx3Mx
	 lWRc1Px2QxiYmFw4qHquIrhjwi96rXeeCCk92Qjcl8avwwZJ0gavEPguucpk+t95tfl7w
	 knAUjY0SQmMhCC5Ar7GehUQ1Y0YgIJTnpdsarU+3ZAkhdHeHwJqKjWe8ORRHtNyr4dKJ+
	 SzBQc0rPOkwDLZuPNS+/xlO9Z/CvyJ8pSdcpHdyQ3yn71FyCmBMuG0KMphY+GTrh4UboR
	 XCg95EwBiSxCq+hQnK4lHWxByx3xGrI3jQyOSpDb1OF2FojPypDDtGANSPxzFzRsYVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CnSa5DqE;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F31606A332
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 06:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F31606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CnSa5DqE
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56b64846dbso312873266b.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 22:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660025; x=1798264825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=;
        b=CnSa5DqETFydhUssFqOFr1W+UAQLMGhyr1acVAiHF7dqWta2JZdcnNyEitYnT+rgAJ
         PzdwoOFc+dXxmVMpZPG021B2w4DoWHQ6Q7aaVftRbeOcsWCISL5lrmzcA3CXHbEKKb8B
         BFvGRQ/NwaZdoKAzAyu9ewfAg5PcJyj3qxX0uGGFOYBPzSJkgtPRkjdxxE5MJT/WVctu
         CWvAy8wf6LVo+yVCNm/Qr3g9E8NgkL+pccPy74YsdFE/QxzIeMfR1LuikdvewP4fPNmq
         qc8J2c7WdeIjJSOtHlX9k4CKy9wMzW5thuIPTxdvUXxfkRbq2dvMyBhH0emqKYvWIPkx
         1fNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660025; x=1798264825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=;
        b=tDvLV3KvihC/wVzEhmFt8bxNAGVyX1V7+QPoQbBAKhTr5qLnneIUH/JW7SLc4Otytq
         Aoc13aEtw8EjGHlfGzXbxHCHLr06bmeccwNgmmQVDSofFXVMWE6c7dDBcmuiguCAUaVM
         tqTdlwCuMMj8Tx4FkqXU0sOx/T0Ddf+l1iVJEgR3IpLYIcDFI7V3akCJIShBiFGpkypb
         hcH3PqmIWqILG3bQgGQe3ocshfHLelt3xAAU98Tbv913V7dVfUeKGfNFP97z+wGMSMe8
         z2J0uJj1DirP2HRvWULtFExiWjOQfKemSq9qOJ5dnHH0iSAm3fxrylnovTMV2tmfzdJl
         yChw==
X-Forwarded-Encrypted: i=1; AL+hErFsPOs2gfuJGnZ+jt+DfVZvoyToocgf2XYTkn2n6voP+Vae6QJiXnLbllcg2VRHjrHzblPGnpoS4PJPHZ6uZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4Oak8VJQfiWvZlh2KFzEBO7IK7mof/K/Gnb5RiAcvGoz2wAMg
	rmntEf0QfhVlQUR5LZh5roWPUDs0g+rXDIr1usWnyANtdHK1Qaqsx8/Ki5gvzz6lRw==
X-Gm-Gg: AZFdTZcfGN2xZLN/TaT0iNygYeBU4TQHsLZ8pSF3kxx0e1dmNa2glu9+GraaI0XwwYg
	Pbh7APLIsE3UBCJja9/qf5fZV/mrNYzYILmVoJofvIuI1aN+iegvwaoerryqEnW4Nj8b1BiBSMJ
	beL2DgIOBzKRryuVS7Ih2bUSWlgetgS20eniLVEjakvKzHPr2doyMwC9GH1L5S4daE7WHMBfrPP
	oWVGAPtIueYCa5dyRVAE7NEdgXLlAWKmikEBL92zgSimjK7CKkwKpV0Cda+ryWi+TXioVxY5ZOc
	QrWfY0xuyulBw5FhX7KDNCDriMjrmvHeZu8aJ6Wos9iJyjbEP8nn0jmTBvjkFn5PC0N6M6rKcRg
	AX5gikXuaqBFMQUxdrYSySQavHO3iDGJfMLEy3COLnoBLClLV+oq4DBF6v7bYDels50o6Q2b3JR
	QGVMTTq/uue9egVlLVAkyjvGqtjqmLvj1ZwNv4gHF7hFHgwGZFgx9VElq00qJ023ZBHKZnqxVll
	s0n9+4UAXTOoBo90qmITOfghtITghFCbwSPfGdz3ff9L39BahrDRSzSlfMQKHcQKt0ECYgrNys9
	r9Zi1eOp+OQxMZt1YM/qf5gBUmiOX0wuias5U9EgFN/YxuQn6LAbpVqhomDCcLIczY7rjfLPJub
	wN7CdX+jzjM639h/lVbay2EQMTwPUQfd1nWaHmlp9HOaHIA6gIKmI87ezF+tKYwYG4l6uEA3NwG
	XSjolnN3X66mdHyQAhxk2WlMvA1n30uKf1IvAJzvnqtJe3bJQYIc4FiSntXWWHAMi1ffSJURdIu
	bGVPUdB5StoRW2ivhaF5BajTLooFcvwywN3Y3wqUYlS+6EQaj4van9NvrPECcHN1+sQgkXyGYXI
	mgjK+RQAmh9SmJuReUdO5jcJeBoftt3NBg==
X-Received: by 2002:a17:907:3c86:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c59914bd0demr147956566b.26.1797660025115;
        Fri, 18 Dec 2026 22:00:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:23 -0800 (PST)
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
Subject: [PATCH ath-next v2 12/15] wifi: ath12k: clear is_reset before a reset ends
Date: Sat, 19 Dec 2026 06:59:53 +0100
Message-ID: <20261219055956.3803827-13-julius@bairaktaris.de>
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

ath12k ends a reset, in ath12k_mac_op_reconfig_complete() or in
ath12k_core_restart() for a device that is not registered, by
decrementing reset_count and completing reset_complete, and only then
clears is_reset. A firmware crash reported in between queues a reset
that finds reset_count back at zero, does not wait, and sets is_reset;
the late store of the ending reset then clears it again. The new reset
runs with is_reset clear, and its ath12k_core_restart() does not
restart the hardware.

Move the two copies of the end of a reset into ath12k_core_reset_done(),
which clears is_reset and fail_cont_count first and orders those stores
before the decrement with smp_mb__before_atomic(). The
atomic_inc_return() in ath12k_core_reset() is fully ordered, so a reset
that sees the decremented count also sees is_reset cleared, and its own
store wins.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath12k/core.c | 33 ++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  |  9 ++-----
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 65cc8ba2342c5..c016fd6590c1a 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1742,6 +1742,30 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 	complete(&ab->driver_recovery);
 }
 
+/**
+ * ath12k_core_reset_done() - end a reset started by ath12k_core_reset()
+ * @ab: device
+ *
+ * Called once every radio of @ab that the reset restarted has reported
+ * its mac80211 restart complete, or by the restart work when the device
+ * is not registered.
+ */
+void ath12k_core_reset_done(struct ath12k_base *ab)
+{
+	ab->is_reset = false;
+	atomic_set(&ab->fail_cont_count, 0);
+
+	/*
+	 * A reset that starts once reset_count is down sets is_reset; order
+	 * the stores above before it. Pairs with the atomic_inc_return() in
+	 * ath12k_core_reset().
+	 */
+	smp_mb__before_atomic();
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
+	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
+}
+
 static void ath12k_core_restart(struct work_struct *work)
 {
 	struct ath12k_base *ab = container_of(work, struct ath12k_base, restart_work);
@@ -1756,13 +1780,8 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
-			atomic_dec(&ab->reset_count);
-			complete(&ab->reset_complete);
-			ab->is_reset = false;
-			atomic_set(&ab->fail_cont_count, 0);
-			ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-		}
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags))
+			ath12k_core_reset_done(ab);
 
 		mutex_lock(&ag->mutex);
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..e0fcecfef9888 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1309,6 +1309,7 @@ int ath12k_core_fetch_regdb(struct ath12k_base *ab, struct ath12k_board_data *bd
 int ath12k_core_check_dt(struct ath12k_base *ath12k);
 int ath12k_core_check_smbios(struct ath12k_base *ab);
 void ath12k_core_halt(struct ath12k *ar);
+void ath12k_core_reset_done(struct ath12k_base *ab);
 int ath12k_core_resume_early(struct ath12k_base *ab);
 int ath12k_core_resume(struct ath12k_base *ab);
 int ath12k_core_suspend(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..657d06e309c6d 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13815,13 +13815,8 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
-				ab->is_reset = false;
-				atomic_set(&ab->fail_cont_count, 0);
-				ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-			}
+			if (recovery_count == ab->num_radios)
+				ath12k_core_reset_done(ab);
 		}
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
-- 
2.53.0

