Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522390;
	b=eQeJIZxApgl6JUaZcF5Ea3PeY8BAiklhBO6M8/B62O16hg2mdtILu5jMa8xjYzidB3hE
	 5gHqNQ/eKnoasTP/4KaLEiCZ92dEGblYv6i4AZYFKB3wt1WQeo4d/63oT8xZ6gTJX7Oi6
	 fR2zZxGJq9XzrL/aVtpBNO5vTRnrzIsGjYnSWD/POOTTZWq9k17d3Eu0Qcmqg5YbeLyfo
	 E045a8ZcHxRLnM22vXfDTmGy4DlsmY46rvQYMUl+XFSdNN3FFyLyZ2zY/E0XEzkzVcRlT
	 pQObxh86vgtsyFN8LM0x11fhzO58M3MS+EOz9XZxof2aYRAcvddu/mAxsCBNgNxcl9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VG1vlCfjAJ5Twum8kkiwMDnJ4Z8xxe4t6p5HC/Ydpt4=;
	b=0xPDgjS9OQ2+KQSy5kwPxNOx8UpVc2161Hj2v/hK3uyEt+lYBM981A9tsDp/YlOajHDX
	 4cAWTT8xlsTD79FDOc4qmFTIOzDD95sr6VhWgH+UK6k/Se5yuC1BYQ5erGMCCn8qlyTxf
	 2l6RnLxTeQEngaK54j+kNQZrAPKzf1uDqxP103ULuWj89ahlh2TzuKLNneCLu3+e6V5EN
	 +Q4DpqAfu1gkzGisnNviqXZK1tTvqbsmu2LVvP2/SuRytyB1PHSKgCqy1YWRD9dM9DcPH
	 hSrBOuSfBEM2ln7XleYtcDLyIdoHmus3DTp5uEmJnx7Nl/3Aezbf4ui8FjqeCX2Gn8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoZeDTbs;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EA1606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EA1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoZeDTbs
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f402a8ae66so11841705ad.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798522389; x=1799127189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VG1vlCfjAJ5Twum8kkiwMDnJ4Z8xxe4t6p5HC/Ydpt4=;
        b=SoZeDTbsBUiFW9DT2mWVMXzWfPpblkIgoY+JfQh59Z8BRUNc+MboiNo7JmcvW8pjVF
         5dawpc9gGkYX/qajX48PJJl2VsAcQ59mC/NhojVcPAO1meNAyGVTXHfNuhKjjJESaRnN
         aNcVzk88XheZoqgyfZmhLZMXnVIktUAjyFP71nZbIN2AuWHhQ6hMev1sqjgXu0XZ33eU
         +RSQ8+Q6MHZJIWWiCesMEBI0//5LsQAnerclqaBZICrj2Rt3r3pnj0vigLjlSTapHgN8
         gt3kxKuB9ry7EHrTTwksquO3poNUjk9ou03YdV4EqNIKwDTAIr0zJ4hrtoul/k3fYwJM
         2Fng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798522389; x=1799127189;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VG1vlCfjAJ5Twum8kkiwMDnJ4Z8xxe4t6p5HC/Ydpt4=;
        b=TbeVeqGRrIvgr9+1lSs4trGmLJRBnzUzBmup6M7eX5yUX6uaBv9b/Dzua6IJxXkWIW
         4xaNSotjzNpRLN4YNqcGxoYBOXwm65sHRtOX/9FHIppqjdqj6v0CMDu+SblSLkLV18tp
         1gd7P26jBNNAj+7cgd+fmlgvlqRfACF36ovkBhlFCNzo0L3mbuFS/KTVJ074mcGcCAE9
         M8I+bJCOSS41mlr/+061f+uBP3pgvySMi/wG0wTeLx8Kqp8F0pL9UPG/Miy1cm67G4Ue
         Y9yuR5wlXIgcmpXJKBtLLuXxFKtI8nTf2+bPRykV0f9GtYkquTaGy3QnZWgW8vjTgNPL
         m84Q==
X-Forwarded-Encrypted: i=1; AL+hErFBu4zFvVZpJYU7M5bFtEFbxwVktBg9SeNLTc59/VSor2DhzYxApUy7ZhdATYK74oixSem3zCPytRvZ4nhB1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTGgFmzpQEI11wztVEyMwHQnhXxU655vQwrntYA82BHd1ATf0g
	YFW/ZiVEHPS1iq/TbsQScAsO3MH5sFohDfrFsznSyJskznie/JKZZIIw
X-Gm-Gg: AZFdTZdsSOgLQirabjLnz5HA7LIVJMf9tq553oV/CILAeSz7tblmiC7ueiwSZPY/7zd
	rG4M7nAidIOKu8s/vWF2KoIKf0lWwD2JS7rT08Rvmc4bVRj+vRPCeHH/Wv0U0MrvAoNVw/aAJjy
	LenwbOSE3EbwzsbBN0oMywvoRAPYLmV7g44Kld+rbQxkINODHg9qWj+iu7A0wWWOqQLabWVtyyR
	KSDhskIEd66/pAoiBJnvEPZcTd74ln6lP4d4m583nCFmHGu1ckQ8H0uvD6eEG1AgpjTuLscc6Cp
	HE6Y7G3K0Z+o0jK2O0zn4fMY3y0ujKKpiuDUrbX+CC/iET/+pmGXlQzPGqz+RUV4DNM82Iw3w04
	A9O/ZsxQvXU7nUfzON6+hWe4T8pNNt5Y9txaeEc8skWJO1b35etBCyKUWkugEJOToFFEiM5q87U
	wb7YfkEhjHBOFPk2nXQEckBrwsBTFfSZ2jcX9ZZeVMKIhxlbEWZSNqU5Edld/6KHvLQGywJsJK9
	W1VbqTAdhIsVrb8bJHU5PFW/suflzusQkqZnOq3iheVZHx783cEmsB5qZXBTzI65vCnoz5XQkT+
	CVb5qN4vRUf3lCO16VwoIutchKKlHQvnADBfaQoRO9eWeA6jzwsfzto4uxQupQ==
X-Received: by 2002:a17:90b:4b89:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3bbbaf64feamr30581109a91.2.1798522388957;
        Mon, 28 Dec 2026 21:33:08 -0800 (PST)
Received: from gmail.com ([219.142.237.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm4244547a91.3.2026.12.28.21.33.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 21:33:08 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Hari Chandrakanthan <quic_haric@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH] wifi: ath11k: Skip spectral disable command during crash recovery
Date: Tue, 29 Dec 2026 13:32:59 +0800
Message-Id: <20261229053259.48979-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

During hardware restart, ath11k_mac_op_start() holds ar->conf_mutex and
waits up to 10 seconds for ab->reconfigure_complete. However,
ath11k_core_restart() only completes ab->reconfigure_complete after
ath11k_core_reconfigure_on_crash() returns, and that path calls
ath11k_spectral_deinit(), which takes ar->conf_mutex to send a spectral
disable WMI command:

  ath11k_mac_op_start              ath11k_core_restart
  -------------------              -------------------
  mutex_lock(&ar->conf_mutex)
  ath11k_mac_wait_reconfigure()
    wait_for_completion_timeout(
        &ab->reconfigure_complete)
                                   ath11k_core_reconfigure_on_crash()
                                     ath11k_spectral_deinit()
                                       mutex_lock(&ar->conf_mutex)
                                   complete_all(&ab->reconfigure_complete)

During crash recovery the firmware has already been reset and
ath11k_core_halt() has cleared ar->arvifs, so sending a spectral
disable WMI command is unnecessary. Pass a fw_reset flag to
ath11k_spectral_deinit() and skip taking ar->conf_mutex and calling
ath11k_spectral_scan_config() during crash recovery. Leave sp->mode
untouched under sp->lock (it is protected by ar->conf_mutex,
ath11k_spectral_get_mode() already returns ATH11K_SPECTRAL_DISABLED
once sp->enabled is cleared, and ath11k_spectral_init() resets
sp->mode before re-enabling).

Fixes: 161c64de239c ("ath11k: disable spectral scan during spectral deinit")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/net/wireless/ath/ath11k/core.c     | 11 ++++++++---
 drivers/net/wireless/ath/ath11k/spectral.c | 18 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/spectral.h |  4 ++--
 3 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce133244..a17856886553 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2070,7 +2070,7 @@ static int ath11k_core_pdev_create(struct ath11k_base *ab)
 	return 0;
 
 err_spectral_unregister:
-	ath11k_spectral_deinit(ab);
+	ath11k_spectral_deinit(ab, false);
 err_thermal_unregister:
 	ath11k_thermal_unregister(ab);
 err_mac_unregister:
@@ -2121,7 +2121,7 @@ static void ath11k_core_pdev_suspend_target(struct ath11k_base *ab)
 static void ath11k_core_pdev_destroy(struct ath11k_base *ab)
 {
 	ath11k_cfr_deinit(ab);
-	ath11k_spectral_deinit(ab);
+	ath11k_spectral_deinit(ab, false);
 	ath11k_thermal_unregister(ab);
 	ath11k_mac_unregister(ab);
 	ath11k_core_pdev_suspend_target(ab);
@@ -2336,7 +2336,12 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	ath11k_thermal_unregister(ab);
 	ath11k_dp_pdev_free(ab);
 	ath11k_cfr_deinit(ab);
-	ath11k_spectral_deinit(ab);
+	/*
+	 * The firmware has been reset and has no spectral state to clear.
+	 * Sending a disable command would take ar->conf_mutex, which
+	 * ath11k_mac_op_start() holds while waiting for recovery to finish.
+	 */
+	ath11k_spectral_deinit(ab, true);
 	ath11k_ce_cleanup_pipes(ab);
 	ath11k_wmi_detach(ab);
 	ath11k_dp_pdev_reo_cleanup(ab);
diff --git a/drivers/net/wireless/ath/ath11k/spectral.c b/drivers/net/wireless/ath/ath11k/spectral.c
index 03af39071839..e01cda7f1f8f 100644
--- a/drivers/net/wireless/ath/ath11k/spectral.c
+++ b/drivers/net/wireless/ath/ath11k/spectral.c
@@ -897,7 +897,13 @@ void ath11k_spectral_reset_buffer(struct ath11k *ar)
 		relay_reset(ar->spectral.rfs_scan);
 }
 
-void ath11k_spectral_deinit(struct ath11k_base *ab)
+/**
+ * ath11k_spectral_deinit() - tear down spectral support
+ * @ab: the ath11k base
+ * @fw_reset: true during crash recovery when the firmware has already been
+ *	reset and must not be sent a disable WMI command
+ */
+void ath11k_spectral_deinit(struct ath11k_base *ab, bool fw_reset)
 {
 	struct ath11k *ar;
 	struct ath11k_spectral *sp;
@@ -910,9 +916,11 @@ void ath11k_spectral_deinit(struct ath11k_base *ab)
 		if (!sp->enabled)
 			continue;
 
-		mutex_lock(&ar->conf_mutex);
-		ath11k_spectral_scan_config(ar, ATH11K_SPECTRAL_DISABLED);
-		mutex_unlock(&ar->conf_mutex);
+		if (!fw_reset) {
+			mutex_lock(&ar->conf_mutex);
+			ath11k_spectral_scan_config(ar, ATH11K_SPECTRAL_DISABLED);
+			mutex_unlock(&ar->conf_mutex);
+		}
 
 		spin_lock_bh(&sp->lock);
 		sp->enabled = false;
@@ -1034,7 +1042,7 @@ int ath11k_spectral_init(struct ath11k_base *ab)
 	return 0;
 
 deinit:
-	ath11k_spectral_deinit(ab);
+	ath11k_spectral_deinit(ab, false);
 	return ret;
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/spectral.h b/drivers/net/wireless/ath/ath11k/spectral.h
index b582f2c36c08..5c85c80692d0 100644
--- a/drivers/net/wireless/ath/ath11k/spectral.h
+++ b/drivers/net/wireless/ath/ath11k/spectral.h
@@ -42,7 +42,7 @@ struct ath11k_spectral {
 #ifdef CONFIG_ATH11K_SPECTRAL
 
 int ath11k_spectral_init(struct ath11k_base *ab);
-void ath11k_spectral_deinit(struct ath11k_base *ab);
+void ath11k_spectral_deinit(struct ath11k_base *ab, bool fw_reset);
 int ath11k_spectral_vif_stop(struct ath11k_vif *arvif);
 void ath11k_spectral_reset_buffer(struct ath11k *ar);
 enum ath11k_spectral_mode ath11k_spectral_get_mode(struct ath11k *ar);
@@ -55,7 +55,7 @@ static inline int ath11k_spectral_init(struct ath11k_base *ab)
 	return 0;
 }
 
-static inline void ath11k_spectral_deinit(struct ath11k_base *ab)
+static inline void ath11k_spectral_deinit(struct ath11k_base *ab, bool fw_reset)
 {
 }
 
-- 
2.34.1

