Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028482;
	b=yMoC8vgI2u5+xMJUt9NtLk/aVZSZzR4tmUhxuubyJcWKMb+6+6oqZkidysS+WrEMXwnn
	 oRnuIcpTwrS/slTm3xTU+78UjHm1mMzZPExpR1nim3TNE0v9BXGpHa7N+AcV1OvVPTzOw
	 s2V3F+5VOkE+9l/XH1awuFOx2NDaAfGEhcusfFn4nV4o0OWCuIInX3OXIMmm7/d+Xk21C
	 WIm3ANkCmTdQioqj6yWoxE+7ON+5W1XWk3bRNeLoRFvEl+1CyH2erJWdbh+p9Ti0XOXiI
	 8wpFoMXl5KwBvjTY6D1ht5xZ9M3mB5XoakitcPoRgh6uiEbB6m11Wom/L9cWbQfhKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gbf0dA6DLwqmtVclNib3091xv1bn4RIzBB/xcH9mCKQ=;
	b=Z91fNuovC6NwgsfyrpMHf3/cM12YyVkfKaLs0UTobWw3AoZ9GXZbNZOgJKEB6qgMRCoa
	 z1e3sM/MyU18/Sj2n5SORkBPOjvbkObPmVpEEP61N8fuBwqwEc2sJmaC+vx+2/6j5nLFb
	 MhcSLKg3CLnW4obHAevPbMdZcR2PJJsjQKEGZZ/+ZJV1ksiO+3ezSGal2BJccXyERqFhq
	 Gm56nWrgswwd37PxTMcr3oXSMPegR880vwxh3Ze1Er29x1RVD6MPrDnzAncJxjy4ElJtp
	 OJq2Tm7np/I6xOhmTVfypLa5BoSKd03k9Oqx52elLRNc1FziI380EzeXXKE0kATur+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aw8a3tlr;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CE1606A684
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CE1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aw8a3tlr
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c567aacc198so289985866b.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028480; x=1798633280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gbf0dA6DLwqmtVclNib3091xv1bn4RIzBB/xcH9mCKQ=;
        b=aw8a3tlrvUjgdm9aUE0z1MWbYemNdkXfguKqbc7dNaojlmllKSzhmHb8vG+HaQtOuZ
         XfNgeo4qz/oSnv524CMPAmygVqtmfj/a4GVo8Zs+hPb8szaRa4mNh8cDCgDUZuAic095
         owgtCrenmU1fZgl/jeclTLGQeZOxVlaprj3oiQ1pUk+ZwJvS4yhCh1W1SdmEVUzQtYKL
         FWg2JqR5l1kjVRnVd1kSiyGsqqANon2WeFMwom63eXH583zx5yo+ZWHprCYFmg1sfgok
         XioP24NeJdmlmZAQE3zb3jbhKf6vNWxWzm7sdUiCi2pw9XcnxLGaKnKJLt2ijWvg2Ton
         mxvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028480; x=1798633280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gbf0dA6DLwqmtVclNib3091xv1bn4RIzBB/xcH9mCKQ=;
        b=b0cQefJHtqxmfIRB+9F/kVDlAvC576uTcXt5dp/ZXfFcctJJL6XAFVdf9ulBopZ/5S
         Mh4iB/3kg9d3r2C+YBhcs0uUdMtYhezA5Pgb9NPM7/2m4V3lGVg/r0vLCEtdfDR31ZYN
         f9cs2XaUHNMrufXZirtxg2oJPPP5CzCYl/Ixdqsr8zB+7scncPnulZaDk7n1SayoXZSL
         E/3okBgjOxe70KPNaRvMuJtgKJU4F7n83DRW7Pdo9FqLkdNbwJk77YwS2T5gqmqiKIDM
         QYdE/sOh98uisv5fgkAcmIAWSpM0NZOXD725p9cQgSuncqeOuw7lAuv28Wm7jH6ILfch
         kHFw==
X-Gm-Message-State: AB4q+uG6sa101vXX6JRqErbwrwIir9/R8wMnmjDVH4eP3do9S9XojeM9
	zkEk+E3c2WbX0rRPfvflyspx63+vyULsNF8eg8cBOqCIadCJsD+IQ/rU/urPrYQkTg==
X-Gm-Gg: AZFdTZcwbRvgqLbzygOlcR02mpfo/pscaFKCZExX1lfjMI5hP9B6z7M9M8AKmS06mDa
	eKrNb4yIRvkBM0jlUtZakkn9Wa1MpYEBKjzZln/aOSnz4GW+h8qZiAmdUmycm/GH5EL5BGaSZrj
	iGYypgs43SyEVPEtXSOHxEnAx668PEjPsuCs2lv6tSF6ZFgD77YAyy1ZMOuXH4yZgnx/WGkWoAp
	jrFV8f42IjVZYn+37aO34/suMVpZwhNtrxVyD80OYh4fytp2lNahP4MHfeMvNg4bEh/aXuoOog7
	9yyQj3biXEt2i9XWRyQzX6kD0+TsLWhLRnVFD54sc0arpcVuA5wRs04VSgvp5TMJhtNj/gjkt0M
	gGbdwnN5VpkX3OUgwoUyp/rTs/n/Ev2rApaTX1J+nxgjFbbXzYCiGJ2DNfqaKhT5fEu0gI58ztV
	sXF1QX08U8ofGZG2SU98AGRfW0WLfwKEJ+nByEV0IHBzCrXt0G8fBbY4nnjdECISo6xIL89+BKw
	pfOOqJPDqpyS/MTWGNYJNaF0+L9iHjV1rvQmwzFgOktewJfowwINMGT37yLlSS05JoXrM0DxGho
	X92URbFHx4Q6MYhzUDvfnBuwD0Oe7vaze4Z9dfqsMSx/ZspeywY4nFVi/CRadJE67wuixlAjVUm
	TZcDMLF+aJhgndtG7yGyguo2d6V2MvA7T2lrxMOFV32v8QGfS7I7OSNZGKuGM/bQF1RgbhFOybU
	k3o8v8JhHkVnsg7cw8iftW/6CJthOqVQI3siEv5aG3zkcRxfJ7/dWdREfVx7gYhINH9aRz45U7M
	U4cmSQh90A/jhb1KpBh7lGjBx/I1jHDZHA5vcaqnRwpLLQSoxei5pDpi/Q1SaKpXfXmK2Wbg4Tq
	GBQsa+KM3JM9VkprigrQTz7g6esbCpVm7w==
X-Received: by 2002:a17:907:da5:b0:c56:5dfa:d22b with SMTP id a640c23a62f3a-c59ea80cc66mr381538466b.31.1798028479774;
        Wed, 23 Dec 2026 04:21:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:18 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 2/7] wifi: ath12k: report radar hits during a channel switch
Date: Wed, 23 Dec 2026 13:21:10 +0100
Message-ID: <79d2e4d71def8fb8c5f0097230a9138903966cea.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

The firmware can report radar while mac80211 switches the channel context
of an AP: on the old channel until the vdev is restarted, on the new one
from then on. ath12k reports the hit for the context of the radio that the
driver knows at that moment. During the switch this is the old context. It
is freed before the work that handles the report gets the wiphy mutex.

A hit on the new channel is then lost, and the AP keeps transmitting on a
channel with radar. A hit on the old channel is lost as well, and the
channel stays available although it has to be left alone for 30 minutes.

Handle the event in a wiphy work, which runs after the switch. Find the
context by the frequency in the event and report the hit for this context
only. If the frequency belongs to the channel that was left, mark that
channel unavailable. If the channel is not known, report every context of
the radio.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h | 13 ++++
 drivers/net/wireless/ath/ath12k/mac.c  | 96 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/mac.h  |  1 +
 drivers/net/wireless/ath/ath12k/wmi.c  | 12 +---
 4 files changed, 111 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..4a2503202de55 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -766,6 +766,19 @@ struct ath12k {
 #endif
 
 	bool dfs_block_radar_events;
+
+	/* Radar hits wait here for the wiphy mutex, so that a channel switch
+	 * in progress is over when they are reported.
+	 */
+	struct wiphy_work radar_work;
+	/* protected by data_lock, 0 when the channel is not known */
+	u32 radar_freq;
+	bool radar_pending;
+	/* The channel that a switch left while a radar hit was waiting,
+	 * protected by the wiphy mutex.
+	 */
+	struct cfg80211_chan_def prev_chandef;
+
 	bool monitor_vdev_created;
 	bool monitor_started;
 	int monitor_vdev_id;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..b5604fa08355c 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -10248,6 +10248,9 @@ static void ath12k_mac_stop(struct ath12k *ar)
 
 	synchronize_rcu();
 
+	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &ar->radar_work);
+	ar->radar_pending = false;
+
 	atomic_set(&ar->num_pending_mgmt_tx, 0);
 
 	spin_lock_bh(&ar->data_lock);
@@ -12691,6 +12694,87 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL(ath12k_mac_op_unassign_vif_chanctx);
 
+static bool ath12k_mac_chandef_has_freq(const struct cfg80211_chan_def *def,
+					u32 freq)
+{
+	int half_width = cfg80211_chandef_get_width(def) / 2;
+
+	if (def->width == NL80211_CHAN_WIDTH_80P80)
+		half_width = 40;
+
+	return abs((int)freq - (int)def->center_freq1) < half_width ||
+	       (def->center_freq2 &&
+		abs((int)freq - (int)def->center_freq2) < half_width);
+}
+
+struct ath12k_mac_radar_arg {
+	struct ath12k *ar;
+	/* 0 for each channel of the radio */
+	u32 freq;
+	bool reported;
+};
+
+static void ath12k_mac_radar_iter(struct ieee80211_hw *hw,
+				  struct ieee80211_chanctx_conf *ctx,
+				  void *data)
+{
+	struct ath12k_mac_radar_arg *arg = data;
+
+	if (ath12k_get_ar_by_ctx(hw, ctx) != arg->ar ||
+	    (arg->freq && !ath12k_mac_chandef_has_freq(&ctx->def, arg->freq)))
+		return;
+
+	ieee80211_radar_detected(hw, ctx);
+	arg->reported = true;
+}
+
+static void ath12k_mac_radar_work(struct wiphy *wiphy, struct wiphy_work *work)
+{
+	struct ath12k *ar = container_of(work, struct ath12k, radar_work);
+	struct ieee80211_hw *hw = ath12k_ar_to_hw(ar);
+	struct ath12k_mac_radar_arg arg = { .ar = ar };
+	struct cfg80211_chan_def prev;
+
+	spin_lock_bh(&ar->data_lock);
+	arg.freq = ar->radar_freq;
+	ar->radar_pending = false;
+	spin_unlock_bh(&ar->data_lock);
+
+	prev = ar->prev_chandef;
+	ar->prev_chandef.chan = NULL;
+
+	if (arg.freq) {
+		ieee80211_iter_chan_contexts_mtx(hw, ath12k_mac_radar_iter, &arg);
+		if (arg.reported)
+			return;
+	}
+
+	if (prev.chan &&
+	    (!arg.freq || ath12k_mac_chandef_has_freq(&prev, arg.freq))) {
+		cfg80211_radar_event(wiphy, &prev, GFP_KERNEL);
+		if (arg.freq)
+			return;
+	}
+
+	arg.freq = 0;
+	ieee80211_iter_chan_contexts_mtx(hw, ath12k_mac_radar_iter, &arg);
+	if (!arg.reported)
+		ath12k_warn(ar->ab, "failed to find valid chanctx_conf in radar detected event\n");
+}
+
+void ath12k_mac_radar_detected(struct ath12k *ar, u32 freq)
+{
+	spin_lock_bh(&ar->data_lock);
+	/* The work reports one channel. After hits on two, report all. */
+	if (ar->radar_pending && ar->radar_freq != freq)
+		freq = 0;
+	ar->radar_freq = freq;
+	ar->radar_pending = true;
+	spin_unlock_bh(&ar->data_lock);
+
+	wiphy_work_queue(ath12k_ar_to_hw(ar)->wiphy, &ar->radar_work);
+}
+
 int
 ath12k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 				 struct ieee80211_vif_chanctx_switch *vifs,
@@ -12774,7 +12858,18 @@ ath12k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 		ath12k_dbg(group_ar->ab, ATH12K_DBG_MAC,
 			   "mac chanctx switch n_vifs %d mode %d\n",
 			   count, mode);
+
+		group_ar->prev_chandef = group_vifs[0].old_ctx->def;
+
 		ath12k_mac_update_vif_chan(group_ar, group_vifs, count);
+
+		/* A hit on the old channel is reported before the answer to
+		 * the restart, so none can follow.
+		 */
+		spin_lock_bh(&group_ar->data_lock);
+		if (!group_ar->radar_pending)
+			group_ar->prev_chandef.chan = NULL;
+		spin_unlock_bh(&group_ar->data_lock);
 	}
 	return 0;
 }
@@ -15471,6 +15566,7 @@ static int ath12k_mac_setup(struct ath12k *ar)
 
 	INIT_DELAYED_WORK(&ar->scan.timeout, ath12k_scan_timeout_work);
 	wiphy_work_init(&ar->scan.vdev_clean_wk, ath12k_scan_vdev_clean_work);
+	wiphy_work_init(&ar->radar_work, ath12k_mac_radar_work);
 	INIT_WORK(&ar->regd_channel_update_work, ath12k_regd_update_chan_list_work);
 	INIT_LIST_HEAD(&ar->regd_channel_update_queue);
 	INIT_WORK(&ar->regd_update_work, ath12k_regd_update_work);
diff --git a/drivers/net/wireless/ath/ath12k/mac.h b/drivers/net/wireless/ath/ath12k/mac.h
index 61c2ec8865a39..c93ef21222c3f 100644
--- a/drivers/net/wireless/ath/ath12k/mac.h
+++ b/drivers/net/wireless/ath/ath12k/mac.h
@@ -191,6 +191,7 @@ int ath12k_mac_mlo_setup(struct ath12k_hw_group *ag);
 int ath12k_mac_mlo_ready(struct ath12k_hw_group *ag);
 void ath12k_mac_mlo_teardown(struct ath12k_hw_group *ag);
 int ath12k_mac_vdev_stop(struct ath12k_link_vif *arvif);
+void ath12k_mac_radar_detected(struct ath12k *ar, u32 freq);
 void ath12k_mac_get_any_chanctx_conf_iter(struct ieee80211_hw *hw,
 					  struct ieee80211_chanctx_conf *conf,
 					  void *data);
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index d082d043837f9..6414230ceb572 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -9594,7 +9594,6 @@ static void
 ath12k_wmi_pdev_dfs_radar_detected_event(struct ath12k_base *ab, struct sk_buff *skb)
 {
 	const void **tb;
-	struct ath12k_mac_get_any_chanctx_conf_arg arg;
 	const struct ath12k_wmi_pdev_radar_event *ev;
 	struct ath12k *ar;
 	int ret;
@@ -9629,22 +9628,13 @@ ath12k_wmi_pdev_dfs_radar_detected_event(struct ath12k_base *ab, struct sk_buff
 		goto exit;
 	}
 
-	arg.ar = ar;
-	arg.chanctx_conf = NULL;
-	ieee80211_iter_chan_contexts_atomic(ath12k_ar_to_hw(ar),
-					    ath12k_mac_get_any_chanctx_conf_iter, &arg);
-	if (!arg.chanctx_conf) {
-		ath12k_warn(ab, "failed to find valid chanctx_conf in radar detected event\n");
-		goto exit;
-	}
-
 	ath12k_dbg(ar->ab, ATH12K_DBG_REG, "DFS Radar Detected in pdev %d\n",
 		   ev->pdev_id);
 
 	if (ar->dfs_block_radar_events)
 		ath12k_info(ab, "DFS Radar detected, but ignored as requested\n");
 	else
-		ieee80211_radar_detected(ath12k_ar_to_hw(ar), arg.chanctx_conf);
+		ath12k_mac_radar_detected(ar, le32_to_cpu(ev->chan_freq));
 
 exit:
 	rcu_read_unlock();
-- 
2.53.0

