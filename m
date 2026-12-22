Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976511;
	b=jwZoK43rny0PHnSilsmczCdr/56cBMPBLHSGiFL33DzGGmQq6HGbLUNIJO+Iw42dwcxX
	 E1Z+soMdR/U1OSDRcP5ZGs4OKlKql/elzHyZ9EbhWjW08wH4dJqxPA4JgeOfoOBbKXnLb
	 zsT2qKN7T/l0B/sbEWx1Wv74/onQkzJqKMkc8YziuPhODP/owHopxKvJ9B1+UjDw5zJmb
	 M5e6unbtkxTvWByBsIh7dH4MyrgoL1TcBKpkVg0NMNE7fDlWIvxMFGv0EQ2R3HoyMTaPp
	 Wo60CyTRN7iBivH8RIsny4kdgVbeIYZuKT0HV/ZSl+UcunjPDnyNna9QevMgEoVeFzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Fx26NMsr1mwEJVOfzn4jO+QftYMWncvoozn4UezbfQ=;
	b=xNX7mjSUidHdNnHU0QyeL6Snv5FmrQ5T5ogG3+0xMyM+5qg5fNNQ72tpIFANY2hVEBnD
	 6oM4GZ/7qF1PvSANuTcvEvVVGhHaWx7Skr5e4xBQkvlj98gVjN5bpFPDEB3rATZlM1uQp
	 eupEmU9E41/hOKfoqdisXc1J6qFPjLTrI7ZoFX3Klh8ZC4Mtvop/d1P2o9oTk1qXWyAjF
	 Hvmg8fFRKJfOlu1nhXOusz5RAYA7UZlipvnXE/OODQq9fZmNuxcJz9Ynt9rCZbuzDsBKM
	 A8pRi0KQ+KR15jvUCfKvibWoiVcQm7boYiywvbJr40YOyTrl0Qvpt7H04BTgeCjTtFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Zn5Cg30z;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659AE606A334
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 659AE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Zn5Cg30z
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso1095548a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976510; x=1798581310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Fx26NMsr1mwEJVOfzn4jO+QftYMWncvoozn4UezbfQ=;
        b=Zn5Cg30zO5DCEUDGPSboT+hZapwqbk2+Dq+AoVV4K7wkVee0lttyVhY7OsLMqDdJ6R
         973dmVEfV27b9Shr3eKKLJYcxZ3LTN0+whuluk5WTDUNJwcVj/SZpORQJp6ezC0TU9ev
         fFW7Xuz0Qmvxpdp8BzWA4WtW6bMpgaMJ0n9Cpyv9wzj4CPRY6/pv62KsFDRsYyt5XjD5
         cZm56axDXlyciJALPm5lxN7nXPgdJn7HOVfAde3nRO0Z0tA10yzU+oNMWVYjYb/b2dup
         FAYN5ClngHcNgNS4JSNl6JIbpJL7kAEud3K9B1k7rR3DWwuOPIXHBALch8+kMfLT53FQ
         sEKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976510; x=1798581310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Fx26NMsr1mwEJVOfzn4jO+QftYMWncvoozn4UezbfQ=;
        b=YqcONLQqkc7Uwym5RGUr9BN2WCMcyUhR2NwJE+OjWvzOY5/iy9sMXufLTNqqzIF/ct
         rxrSrOT8jxqP+rLIMQEvNwZPiFQgCLecFjj7DgXds+6K+7HwToAPBxf5XOq8k3LaFlXa
         boZM/NNFHsK7MZLPTNfJDP/NJyp552HegJVN+kz9LoGEO/NcvsNUQQsN2Oq1EMK4UzvJ
         hTw7DMWlh1lXG+t+V9WWLO1m1H0/aQTCw6QSaiKmGoryO8qBaQpcUitPsoUqcUXgncr/
         sPj33P8iyrAi9ACeB9gPGlsnXrChFXeIpxemJtq/6BhOdGOqcDVN6pByGUzaz4NeWP4/
         7UIA==
X-Forwarded-Encrypted: i=1; AL+hErEypHnHT9l3CGg0U0LfnwyVXS05kOvB33xYNeuxuOznXIcFRR5QLU6LKksZNcd0o5Ry40WzKw/CAjh41BECWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlO79Yw8LFbXWbLJxhG1cpQcBIr1sEgLI6V7ak2LV4ZmuKmsRC
	K9e9WLYzfNIfCaITsWsNM8aKN8zjjJZaxypjADzZjk37w1bInnTakbv6LuxypvylMg==
X-Gm-Gg: AZFdTZdcWGbHBQbzLKcWjkKS01eZcP6CyhFnq6fBhTtifxx7BywvRNLpS4DkfZDxMNG
	1jWRgczIKsIiriP9Js4DfO52L0ikKgXzWyGCLqLiEQuRPwTuzUVJ1zf3EyTXORCHKshebkgiAdE
	gtvHEGf8h04VYJnqWFZLzJQB952hnCD0Gcn9QW6D1LNtn+HZ2MNjI80RprGLqoDAnw73H3fat/y
	QzgcPQCrDYZtLLfIQfdJurWLrrZuYwIDPkhawTfoI5HR47sGdsReph6AIdj5s2I7O7wxCve2Db/
	KjFgbTPnB9BAS24oIjDwsc6jw/DeWlv7I3UOXre2cr5pIIXCIUA+hgEYhl7QMe+ad5XbCKAtDOs
	1xz6WiGk4F0dDYMYhP1FcNvwxEqYfZjuXM/Ykzap9mWN1lgh3LxOceZ2luAJkkU+8dfSgdcwiH3
	WiS0D/Ov90t2g4eLyuYFnzCuH0R/yRu4mL5a8Kfmglms3FNxNC/cIv0e8iOZV+5u3xcA3kGgNHE
	U2byQrh4rFOiViEyzD+FMYH0bepUlseJzvggucIcO4q1E6FtcRPenvmqa4gUGM2gFTrpia/F6hU
	8dl+oehMGfx2LA64vQTtm4P2g6QgRkRX9bBkU8jsGm90y1+h8XkZhSeFxUqVC7aDxgWg/kXk2Ht
	CMOCfissB20zQoYUCCVZh5Ej5E96/SPc4TXb4H7aRFFyU+4eSKwsnWw+jcPHwHcI+5FeqWvioH/
	+Sl/NNIcjbD0jQGjheuVXBzre+AEgnjlyY4rXv5Ac4ieuDdjNNbzPJzX8Bu6seZ2xMXX1Dh6Hjv
	UhtivECxRvKslGF8pV97aJudYJ0BN286xQ67Ee/wkxcvvGns0gHInacdQa0TvNM6fy2gt+B7Uk2
	uTaHC3XL1x47U8COEJKv+RPBIGMR4Rc=
X-Received: by 2002:a05:6402:2353:b0:6c3:4ef2:dade with SMTP id 4fb4d7f45d1cf-6d2ff5e4c51mr2045269a12.13.1797976509873;
        Tue, 22 Dec 2026 13:55:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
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
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 05/15] wifi: ath11k: hold back WMI commands while the firmware restarts
Date: Tue, 22 Dec 2026 22:54:47 +0100
Message-ID: <20261222215457.2646267-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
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

ath11k_core_restart() brings the firmware up outside mac80211's restart,
so cfg80211 operations keep sending WMI commands while the HTC services
reconnect and before the firmware reports ready. These commands crash
the restarting firmware again, and recovery then fails on the unified
ready timeout:

  ath11k c000000.wifi: failed to receive wmi unified ready event: -110
  ath11k c000000.wifi: failed to reconfigure driver on crash recovery

With iw setting the RTS threshold in a loop from the moment the firmware
stops, the firmware crashed 15, 15 and 11 times on three triggers
before recovery succeeded. With this patch it crashed once per trigger
(5 of 5).

Return -ESHUTDOWN for commands from outside the restart worker while
ATH11K_FLAG_RECOVERY is set. mac80211 replays the configuration when the
driver restarts the hardware. Test the flag on every try of the send
loop, not only on entry: a command that already waits for a WMI credit
or a CE descriptor when the firmware crashes would otherwise be sent once
the restart worker's own commands free one. Wake the waiters for CE
descriptors in ath11k_core_pre_reconfigure_recovery(), as it already
does for credits, so they return when the recovery starts.

On targets that do not restart the firmware after the cold boot
calibration, the QMI FW_READY handler clears the flag also during a
recovery, while the restart worker is still bringing the firmware up.
Clear it there only on the first boot.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c |  2 ++
 drivers/net/wireless/ath/ath11k/qmi.c  |  2 +-
 drivers/net/wireless/ath/ath11k/wmi.c  | 21 +++++++++++++++++++--
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 844199edda2d2..d5212895ab924 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2464,6 +2464,8 @@ void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab)
 	}
 
 	wake_up(&ab->wmi_ab.tx_credits_wq);
+	for (i = 0; i < ARRAY_SIZE(ab->wmi_ab.wmi); i++)
+		wake_up(&ab->wmi_ab.wmi[i].tx_ce_desc_wq);
 	wake_up(&ab->peer_mapping_wq);
 
 	reinit_completion(&ab->driver_recovery);
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index a176e6498ec92..aee32aec8732b 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3291,10 +3291,10 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 			if (ab->hw_params.cbcal_restart_fw)
 				break;
 
-			clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 			if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags)) {
 				clear_bit(ATH11K_FLAG_CRASH_FLUSH,
 					  &ab->dev_flags);
+				clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 				ret = ath11k_core_qmi_firmware_ready(ab);
 				if (ret) {
 					set_bit(ATH11K_FLAG_QMI_FAIL, &ab->dev_flags);
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 5f2412982229d..82b8481ba8186 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -303,6 +303,17 @@ static int ath11k_wmi_cmd_send_nowait(struct ath11k_pdev_wmi *wmi, struct sk_buf
 	return ret;
 }
 
+/*
+ * While the firmware restarts, only the restart work talks to it.
+ * Tested on every try, so that a sender which already waits for a
+ * credit or a CE descriptor when the firmware crashes is held back too.
+ */
+static bool ath11k_wmi_cmd_held_back(struct ath11k_base *ab)
+{
+	return test_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags) &&
+	       current_work() != &ab->restart_work;
+}
+
 int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
 			u32 cmd_id)
 {
@@ -314,7 +325,10 @@ int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
 
 	if (ab->hw_params.credit_flow) {
 		wait_event_timeout(wmi_ab->tx_credits_wq, ({
-			ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
+			if (ath11k_wmi_cmd_held_back(ab))
+				ret = -ESHUTDOWN;
+			else
+				ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
 
 			if (ret && test_bit(ATH11K_FLAG_CRASH_FLUSH,
 					    &wmi_ab->ab->dev_flags))
@@ -324,7 +338,10 @@ int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
 			}), WMI_SEND_TIMEOUT_HZ);
 	} else {
 		wait_event_timeout(wmi->tx_ce_desc_wq, ({
-			ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
+			if (ath11k_wmi_cmd_held_back(ab))
+				ret = -ESHUTDOWN;
+			else
+				ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
 
 			if (ret && test_bit(ATH11K_FLAG_CRASH_FLUSH,
 					    &wmi_ab->ab->dev_flags))
-- 
2.53.0

