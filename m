Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598299;
	b=rnZv69emmzZKvl2m85fbu1ztznt69M8NM3osp2y161PdgJfD0J+0cqZQdiMyjZepXtp1
	 crwChfHoeZLrM4/893Ebi315tTrXN+2lAK0ZcJzYDJ1BR7WYD1U0s7Iud/KKVOWz2xv66
	 cPQ+eeg9LDiaM2m+0FMbkLmR8Ze1akZP7TjAYUnfeZzynS4wp2Iem42RAQP4I6qlJD7vD
	 ZyXllMwOsBgkH5mBP2moxxkeYdIhXyZTXWTeGUzoPzc2cIyx40+sKoc6xF351Bp30t9Qu
	 70b+IEYitaC8s7CuWR5WNnvW9aQrJ2ZFegX6yvBqw0gICmXmZ/u8pms3fvYKknmj+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=;
	b=XB0kBwVHJ6xxN1PaJQGdA/xedW4pqGvJOPQW/7Ih6bT75WrjXEFzgk0UxNcKjR9Q/DBL
	 q450G5+RUp7L9jRik94YnhKZ+68o6KZWHAuZ3aYXePoREaSFE/GA3EhVqF4vY+wp2t7jc
	 /4lluMppJbOZRT/ftzkPvpgk092aIBz4pk4m+piSoQ2BopfJNXuUpSwNJtmew5H2RK2wx
	 kzdlDvxF9IKfTT9wvgGvmqUmOKIRR/41QhzRstxLvvHrYy4gnaL+U1nyum3+70u0ag701
	 X+4LMDUyAY7zkXtCVkDuxmuLDHtetNTdwxlvyejlu0EWNeEp86mU4eaOJH9A7yRFHrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QEqtjbx5;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B349C60A5BCD
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B349C60A5BCD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QEqtjbx5
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso3350945a12.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598297; x=1797203097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=;
        b=QEqtjbx5WgvAH9CC06p2q9Prr9aZ63HbH0NKsbb5Ra6b0WjwQB7Di2aG8tPtUwj4Hg
         BNgbx90xE2M83IKBwgFObEqIbG6cGnVRPPuQxEU9oKQi2iOqKcNxa0EYoMT7BBw86CPT
         3H4WfsXMzzGaG72eKJshAJlc5gFNbxZT25hPQX/eK4YJvHlfjOc8ptO87ScY2s6bHMAQ
         TT6MOXpUyJ+sfcg1hPvriNaTrDR+8jw4M7JQhNlm4SnEXxCDYNL4xByoZOuL7RvYFZaE
         hVGxRO/XJpGhQ4BCOlZSLwPi2R06MmuRfxBkRp9GTtdaJzfcMxioWADChjRlvc5WmBR2
         leGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598297; x=1797203097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=;
        b=Xe4NLFtvnLLwSTpw/0zaT8ATQZk/XY0+aOS0qvDyfrs0DVHh76aIF7GuLEFPPl5BiD
         0AHyW1FJYakFN62GHXeMCm/hWmvblayk458Aauz1H/tYBwgMKNFvCkTXfYpVpgD5pu7I
         TqPpj7DG4qu0YU3stmTdUsym+hh22rRVip4ddmjeQcRZmV7yZBKsAABd9ha7QmCgTm5z
         3pZy3o6aq2cd65+0E55VhpTkfG3Uat27IcDGaMQ39D/hZo1diOw8etd399PF4CDE7bKp
         42Jn+Q6mDl7di8bLedt2M7MuDrCRruxMBAO/OX8r0DfVXYegJ3qCUacqLdJkiY8Z4cG1
         dLXw==
X-Forwarded-Encrypted: i=1; AL+hErFl60afpcTRqcxcL6oWI3LXZ8mDr4uBtVLGOQVEstK4YkxLiGIyfuOgRSLquC4NydwkVldSCpX4nRHDR1V2IA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzf/14pVI6MmCxdrTpWD+MiEg/mkkV0ZKvacCspNDsJTrCGobH
	PTXIunFXOXu8jSg8EOwttZxz2uxwxR8ftrarlJ0NJfssoHo6rmTYMsK7TwiSdLoKrA==
X-Gm-Gg: AZFdTZe6L0RSn8kvQjXPcwjz0yrwtRcMjHxphWJ1lkIBVQ6Oh2Jb2NgfIMSwRIOaVbl
	KCaWFmKjv2bNf2QrPBg/7ARqkcxwp1z3fBeZj4Apk9SCtdYb9rA1j0zWyp25wVL6eoIdPMgagf2
	jDNS6h3rbQ7sN1vfeFMI5pWD19FfHsYtgcAr5Ex66IFXm5p1TwyF86jqTPo9JbzTMB8NaCrtSys
	C28cYZ3GYjpGgOIM2dSm8rgg3RpkjSmnKjbLF3KYjk6Ljv06ciDI9kJjkMZlx21wuFp3ng9V1cO
	0Pel/VyuslxXLqRZplov5uw75nPaEZRg7A/6fdkAIuEBeNnc3f202wuqzlrv10bA3fkGbHfYuHl
	5gKCr0dxCuGH6UwVGMFqwOBNFlI67K3T+K53kYu+SFl6/OCzI50LiAJfrWAEkeP2ESPC19rQLxP
	Js87eeKoCtrIUQZ27gzK4HzDZyfRb4fTtguPb8vyHj2jci5zr1EwyqqjQ9q3abK67tPqNHXgM7Q
	wBiVpjMvpCXUAKlILCzPn3xhEP00Kdoq8BGKLR++R9CyDkKm69emmcUmBfbB8IbFiheQdxRKTsL
	oFWRUvcYB1TTOiEbFUFP0TUdFn98bwzXh1+XDXQQ33ZneoBQQyUU3iUflvI9T0wjoAPGOHhlu/i
	2YDCJDdpOIsd8IAHvNxG2UFj2SORZMjmjaP7xu3XYvFV+GbrG8MBQQySB6NAF0Ix/EfDLKSJjy3
	zRhO3XLedx/OqKheGXluK+hx1XRHTq8J4z0FJWYuyxJWAtnxS+O411gY/xK1E/3cPqi+WsFC9tz
	kFDz8oqB2Z7pZUIPp4Ta7j0VKhahnpjYReob1B9cWxCqiPuG571kg+R6NUNa9PLnOhjHGgrDsuI
	xo2T4C6iYrEOP9hG+rosEOLXf1+i0ypCMq6f5UuTrvg=
X-Received: by 2002:a05:6402:c743:b0:6bc:9f1e:9f38 with SMTP id 4fb4d7f45d1cf-6bcc1c0e469mr4478905a12.43.1796598297146;
        Sun, 06 Dec 2026 15:04:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:56 -0800 (PST)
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
Subject: [PATCH ath-next 11/13] wifi: ath12k: clear is_reset before a reset ends
Date: Mon,  7 Dec 2026 00:04:34 +0100
Message-ID: <20261206230436.620621-12-julius@bairaktaris.de>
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
 drivers/net/wireless/ath/ath12k/core.c | 33 ++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  |  9 ++-----
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 6e0bb1fecc09e..f29935b2253a1 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1679,6 +1679,30 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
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
@@ -1693,13 +1717,8 @@ static void ath12k_core_restart(struct work_struct *work)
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
index 56b509841126f..f52f50edbeb2a 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1297,6 +1297,7 @@ int ath12k_core_fetch_regdb(struct ath12k_base *ab, struct ath12k_board_data *bd
 int ath12k_core_check_dt(struct ath12k_base *ath12k);
 int ath12k_core_check_smbios(struct ath12k_base *ab);
 void ath12k_core_halt(struct ath12k *ar);
+void ath12k_core_reset_done(struct ath12k_base *ab);
 int ath12k_core_resume_early(struct ath12k_base *ab);
 int ath12k_core_resume(struct ath12k_base *ab);
 int ath12k_core_suspend(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf0..cbd9a770a335f 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13650,13 +13650,8 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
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

