Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598302;
	b=lhxCZyV/8HKpaUVjdr67ii3GWQSqum+PpKU06ifiG/nc9rpgXC25pWqdnqBxiv8TgmT5
	 Bt3TX0ocWVW38N8BsC+8Xu6DLm7RiWK1ft4baoTw15eGrIVHWvNfB9JgkHZBAYMJagAiF
	 rgFUIaDiWIzHuBrDQ4Id0TgOMjnpjRci1AHRGZXqXMIQD3aXDfRe7SQaxP7QJF6O7eOxo
	 u0SR2C+Xlxk2Yaq3W6DosJIJjStssiF7Lzgg8od3+5qpEtI5DERw3/ZLFFjBbNwFUiMtP
	 /gjA1ND3hj4sSCTHeH3RJBQRiPMj6M108OVu5NgRFCvV53rkPiX7vR9B0q6k4AZeIkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tk4e4hwD3H0F2kNZ01iQ/W/CK9tehdGNvSz7HF9jfzY=;
	b=IDIiol41OawMcurafsH/scVP2MFtWtByO2BhdrnDAqz1mY5FkiDuegKXmfkFU83iCyrr
	 EyskFaBjvVCyy4S6E/JIolWh/mZ3fIXkDm+MmK255UHFvsSx4WBNTPa7+o621AYv0EsJ+
	 DC+k8IdSH2/M8BLjCNgj0FfV3jY1LIj/uEjub3sbnIx4hm/2vG72jJ35L3D6tLDDCeDOe
	 V2vo0Qve3Qy/Pciyjbfb1HqYP1PFbsp7+Z5nRah0jW59SXtSED9BAUW1KJJwtNBBW4Ewt
	 F0A7JmoLx1wKuDeFWVduU6ctvLfM5VmS5ogMZk0Aq8AbUrQylpk+E8c283jFb9OlaWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=APrlMmgR;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B91606A69A
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B91606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=APrlMmgR
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aaaso65675266b.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598300; x=1797203100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk4e4hwD3H0F2kNZ01iQ/W/CK9tehdGNvSz7HF9jfzY=;
        b=APrlMmgRm525wI5zQ29V/f4CzDVAfi4ZvQCnJd/6UF4Byp1qUES6uMDk4/BIVde1xC
         4NumaLBnVFwLPZwWaqMvrkWmY+MpeIJfDde8ksl1jriiNQrKisQkmgdcZZmhAxtWFkz2
         ft5tK4GKmrtdDwaXJoZ+Ue6OVPCscNuyEaQc/vbL2gyxRtV4zw/Xr9wyP9m/m53Mh+zC
         94bdgsSekFek/HJP4mOJHSGfnjx+gf7+DDSHdJS06q0Wm9nr7ESwxNOfn8XKmdNaBfNW
         EbBweP1QJAyrAts+CM8k+3QJfmdp5LUVqv+G1f9moaLx+EklsKKeivOk+QGdC2r6nuQ6
         4kYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598300; x=1797203100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tk4e4hwD3H0F2kNZ01iQ/W/CK9tehdGNvSz7HF9jfzY=;
        b=sES5yShny5b4ybNisLHzTKfDAxs7e7lgOQT3xelCveNeRm6G0Ypble3c0At5hsfggB
         fYXyMMOIgcMOTlzmhA0gFUIlJczEU+fozonRqKmzQ9dtBLmM7PaYs9Kdc9w+Ca1ndD7G
         kzzfv56FObNwlD4PcNTSfqSLTNYswkJeqMBk0/MEVzGoTMyFoUya7VaNbVam+JdvOH9N
         iGkYgcAfUjhSSnQLvzD5tntC3hJxpfwBCb5xI+whGKogQIkf/9+ItcOM1eHX7uhbWb7A
         +YTTbTJa7BaaplA7sHcXkftpPIIHqAxuDv/DAmXNh0aJ3gCVtx2FhF1D4ErUwtk0pFtm
         eIbQ==
X-Forwarded-Encrypted: i=1; AL+hErHGe2ZwAmpCSwzpgSMSbaNgeJft8va74PnnLOdIvJ5BD6Rndq4zGGxhGAhOr8w2bP9pYvuU0EyjSKfRvoFm6A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9iEvisggwh3Xg+F3yRT5UlO/hTD0MbmSQ4Ekef4P8jHKdMehP/
	pUrbwP+3IB/CfhAzE8g6pbSOJc6YG0d26XAdGm6NAD91IEeetp2OD4+jy4/klgvszA==
X-Gm-Gg: AZFdTZdZDRiSEUWUUWu/j1quX75+1/+ipzyYpYgrkf7WsHAgzUjXmvdDEzJO94g26Kh
	loKoknysChjYGj/2hEyMA7PHX26ffWqF6WTGNS/6iEbC1ZNUevXcwrs3xjvVae1Kq/iVii6HMd6
	og29LZIBXY5QGfFk4iU8XPKZVzsvryLt5jI4UCgHpZcPFfdGUORcGct6HTLANo8p1JdtmnR506H
	oueAsZZLZwxOF7Dr9KYkV237h1iHhZN1P574Xx3XCYi5q3quo9/vG/BnQ/dYHyPDi5kCHPVbHZ+
	jJCDNsdTAF3Ezsb/HrG2KZk0bf9QkMPTk8JS0wBHlrjuBmuDdIMDVHgoD2hBjcUTnwpQ32I7w6w
	JBMb9sI+XMNVWod8SXaTVySGan+g5iFZN17uoVKaBHkxxH1b8a7XBn0qh3PjZqqztC0pfGW86TF
	TyFer2mtvIp+5DwRq2yMl8x4uvpgU85nuLiTtZrboZMerI3OgvjvPvnFJiM54cxUNYrR2hNR6Ds
	QnJBUQKcf4jGGTkLpwyq7P0Wy4c4YcPBLN6RpLhbS8W/Pe4fdl5fhlBgqfRtb1wRu20HChkyry1
	2rqZuAokOIQevRTx3IWVeOQh64pxWU66IRyHaTaa51hHzQmxuqh8+dHoyeLg5QaqQRDKYbuYVAz
	YxUI4Pt7u6Y0btPyeEE8RW/LdChX6Zii4KiyofPM9MY4zzNKK2Suyk18l0DcLEwIVdlOaDLeM6Q
	sFqIlHTAlULyFekcubKdekoJzG1tRi4zKzQFrgr0q7jLLWhMF587xBL3/R6lJ/d1FEbgXcSHQ4a
	G125JG23aHR5MxsHx+OshNz5b6iaIMjMx2Ei1HJPWMWPgoBLTMrmyzf1ICtIZaHUoNvlTxf2m2d
	zjHgWAbiNCDAnHuAJVvBbm/U0x6HdiFGKzFP0vn6Isy6tYWANyCH2KUeyj5JRTdK
X-Received: by 2002:a17:907:3e1a:b0:c43:ae92:9ad with SMTP id a640c23a62f3a-c52621ca5ccmr477228166b.17.1796598300496;
        Sun, 06 Dec 2026 15:05:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:59 -0800 (PST)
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
Subject: [PATCH ath-next 13/13] wifi: ath12k: end a reset when the radios it restarted are back
Date: Mon,  7 Dec 2026 00:04:36 +0100
Message-ID: <20261206230436.620621-14-julius@bairaktaris.de>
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

ath12k_mac_op_reconfig_complete() ends a reset started by
ath12k_core_reset() once recovery_count reaches ab->num_radios. But
ath12k_core_post_reconfigure_recovery() halts only the hw that are
started, and mac80211 does not call ->reconfig_complete() for a hw
that is not open: the radios of a hw that is down never report a
restart, so the reset never ends. That is the case for every reset of a
device whose radios are each in a hw of their own, without MLO, while
one of those hw is down, and for any device whose hw are all down.
is_reset then stays set and ATH12K_FLAG_RESET_FW_READY stays set.
Every later crash is taken for a crash during that reset's restart and
counts as a failed recovery, and after ATH12K_RESET_MAX_FAIL_COUNT_FINAL
of them no reset runs at all until the driver is reloaded.

Count the radios of the device in the hw whose mac80211 restart reports
back, those that ath12k_core_post_reconfigure_recovery() halts or finds
restarting, and end the reset when that many have completed. When there
are none, end the reset from the restart work once the firmware is
back, as for a device that is not registered.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.c | 22 +++++++++++++++++-----
 drivers/net/wireless/ath/ath12k/core.h |  2 ++
 drivers/net/wireless/ath/ath12k/mac.c  |  2 +-
 3 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 0a7abd8d97cc9..81abf6dadb135 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1627,12 +1627,13 @@ static void ath12k_update_11d(struct work_struct *work)
 	}
 }
 
-static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
+/* Returns the number of radios of @ab whose mac80211 restart reports back */
+static int ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 {
 	struct ath12k_hw_group *ag = ab->ag;
 	struct ath12k_hw *ah;
 	struct ath12k *ar;
-	int i, j;
+	int i, j, restarting = 0;
 
 	for (i = 0; i < ag->num_hw; i++) {
 		ah = ath12k_ag_to_ah(ag, i);
@@ -1672,11 +1673,20 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 			break;
 		}
 
+		if (ah->state == ATH12K_HW_STATE_RESTARTING) {
+			for_each_ar(ah, ar, j) {
+				if (ar->ab == ab)
+					restarting++;
+			}
+		}
+
 		mutex_unlock(&ah->hw_mutex);
 		wiphy_unlock(ah->hw->wiphy);
 	}
 
 	complete(&ab->driver_recovery);
+
+	return restarting;
 }
 
 /**
@@ -1685,7 +1695,7 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
  *
  * Called once every radio of @ab that the reset restarted has reported
  * its mac80211 restart complete, or by the restart work when the device
- * is not registered.
+ * is not registered or the reset restarted none.
  */
 void ath12k_core_reset_done(struct ath12k_base *ab)
 {
@@ -1717,7 +1727,9 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
+		/* No radio reports back to end a reset that restarted none */
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags) ||
+		    !ab->reset_radios) {
 			ath12k_core_reset_done(ab);
 		} else {
 			/* the reset ends once mac80211 has restarted the radios */
@@ -1818,7 +1830,7 @@ static void ath12k_core_reset(struct work_struct *work)
 	ath12k_coredump_collect(ab);
 	ath12k_core_pre_reconfigure_recovery(ab);
 
-	ath12k_core_post_reconfigure_recovery(ab);
+	ab->reset_radios = ath12k_core_post_reconfigure_recovery(ab);
 	/*
 	 * Only now: post_reconfigure_recovery() took the wiphy lock of each
 	 * hw, so a hw still finishing the restart of a replaced reset has
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 5a996636f4d9f..a121a6a55d30d 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1075,6 +1075,8 @@ struct ath12k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
+	/* radios of this device restarted by the current ath12k_core_reset() */
+	int reset_radios;
 	bool is_reset;
 	struct completion reset_complete;
 	/* continuous recovery fail count */
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e804f60187af8..e296cbdbc9935 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13662,7 +13662,7 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios &&
+			if (recovery_count == ab->reset_radios &&
 			    test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY,
 					       &ab->dev_flags))
 				ath12k_core_reset_done(ab);
-- 
2.53.0

