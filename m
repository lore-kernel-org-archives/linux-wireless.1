Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028497;
	b=YXTk+Yx9RDgRdGF3hwRze7DQAJghRkkJt+SbS9OjjUwBwig+6OTBVAiRe1mVqCucyKS9
	 99jlN/RgG1zGjJyz3ENKmrn/Lo+22XrBTwPmyjo28sVqCJ//UM637bCZbmhuIT6iw14J0
	 Ek/xeCRIF3JX8hlViwaHSS2+O7jNwwkjIBZTx0XLuP+OH2V3hue98cqjY33C74wyvyQKj
	 77kgQDln8YosT5oOd56iEf3U/BsMaqPVgic757bjjberKgrtcuHQiqZ5olqB44Cv7OL1N
	 t9zQt4wDE2OX0iAEs/m6YKK8hUaiJDWi61202NL3sbSbDb61NZ+bBPp4SysK8TfRsnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=thB1B+cHNFfPS7WUvjI+Xlfp3kxi976RCFahDB7jhpI=;
	b=OOTgLXgHwJP3AZ93Q5DX7q3AVNaQbuqc1HoBvGulz6h9N89mEjnUKmmPtdwj4o0kvO5k
	 ESYy6XCtBQwkaNfdHxDpLtAdpjYuU3TjkAASX4OU2V0snLCKDVHKFg0/LrORveE89tapJ
	 QIYXWBqRNFTSmmUpPN7NJR0kwvv4xyqkhYNrACmb+zcYOa+Mn9wlOhU92gg0/ocWVJKRM
	 rhaS/AMh1lG1Eqf7y/EDSMUJeSqXru73UnMf+F2u0tkiKl9x14V67OGV8zGuA6BoFZGV4
	 kN6xU4b40V+9PLs4XdzVMj3V8uupHvS/oiWSfFXGlyHcXoGiub5/7+8f/rgiDmvJpZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="tWoFy69/";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C41606A6B4
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C41606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tWoFy69/
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55995a9ca3so210573566b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028495; x=1798633295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thB1B+cHNFfPS7WUvjI+Xlfp3kxi976RCFahDB7jhpI=;
        b=tWoFy69/uTfpyyCzvekSVTk1rsmZY3ru/yiL/1x/q4WO6/cg2qVEEah0MXWB4yo7ag
         xydcxILtV5bD/iRhLczZgZd1dikR0u75UwZfJLXkFGrTz5k2nz59kBu/GI/p6/ed9crD
         V7tjuybLOTerVlx3z3kRpVNOdyxhjGcnEbqZQ/PZxROvcqMJGiofBhT0CFJ4YUUAKkBk
         IumcPTjNUYCv6qo2dv7rdE/WcZP+GgSUy+b3JvG5BdQQYshvNRI4M3U2A346tKWOovL4
         wQhwJNKNbbZmm0fwH9/T5vSZGwOQcNSZcmdS1MyGOnwWK5raWd5NMwX97HiBX6ceDKIb
         JOFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028495; x=1798633295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thB1B+cHNFfPS7WUvjI+Xlfp3kxi976RCFahDB7jhpI=;
        b=qj0S+gYd5tV8AsDlhC8VJYp3ToGHvz2AFyuFc1LDz7zNjD2JFSQaGuxqBLHEv/Al8T
         4je/ky2tYfSvkDGIWHhMZFJp163d8jCU41jFroVazeZsBEHthEfIrm8DDpSryCPaRwT8
         K0KgaKDfAePFZjpWjr7EEDK04Ud/FJbxN+/cMkHHN1H+T17WYEowrhNeKti2mY7CkxOD
         psNmTTL1eZpJBTvzm8yI8/ahbrLCf/PyEoYGDx14ALRAX8075BzMxOTvD7CLX0keX+kR
         +KR/pPdjESapKEwF1yxzwYh47qIgTVo7lk8vs6Lyub8n9XiuQaJlUP4mNndKDugsxqVA
         C5FA==
X-Gm-Message-State: AB4q+uEH+a5C1rPL8h3yuBN2lJ+aGRWBiekQyaLF2IcmfZ5p5vgl5UpQ
	HZI/v2viMXjca/pH+1th5h5yrbrR9jHln0BqEMZ1dv9v46bRAU32zwtZjH51xif5rg==
X-Gm-Gg: AZFdTZesNTs/03sSzvDthSM0OOP46usIqefHJYr6AYTAdM2vQZ66MK4ziv9/ttfU+l3
	9cz4tryqrFLBaz1dcs9zUZ25s2aQVWVjCQoM5PBtdHlGKZ8yRrbxBe+jXOIlT/NJcxpn+YG0REH
	VqTe2WAIbdmF6v5cb1vgKs8gi6u1h1CidUuMCPLQut8SVe0Rca9RvMK7atiUR/gmVr2cT8EyALx
	eSfrRN1AQQ1LIhfXMVq7eQDjXdH/FXG2CRn0P+YDJFwWjLOJorpriXgCApziYT0sIBZ+k6rgvlp
	KBOxMIT5Tju/nsGJWsjuu08ZG5ojUy6Gsdb8olQTbBMEHcV4B0cDSHwfyOg9qIvxwUWhHURwn8k
	1CJ0E5GOgEo/Vjk0FVoHVfB8E6FeDUabbxxlgfZrBwB+nvUq4GlDyQ/0UPWNymy+wOwX9rVluj6
	Hgm7uLVIe0F5RtcSfLTZffZkH0AwoRBuJVLoeDOHTid9SHiiUfcDkJ33C0IvX9rkLYxMtrwukPC
	x2ck1IElDtJWwnJAWyAHG5Yhj2zflC6NBNV00vwR3lg05k6l4YoV65JDSVyob5G3JBOAwy/Mej5
	1wSugXe+3nSX0OcqyDTX0T1XgyyEes8htlaFvwQG+/A/WWTP1K7sLU/6zC1klxzPyhEbYBAL2qM
	TBDZZS1REAwOrpacpkGNKSN2KVpu2liNnvtVgHDe1L5KW2d8/ilTIQ43hwYAosBgdvENRb+uFaA
	6AoGJ0CngxfWEw5K6/EmA7kzJYhpawW1urlD08on0bBfY1mJnLr8KNhenBNNP1h423Bw/XwcZgJ
	VtsVKYcY7pZHxVfEiwP0TSCvwUooXeVMRBOae1PGWKVMRJRONCoh9K2Th1CJnri2Riblby5sH0B
	jfVF2LFdS2ISFciu9Qz6HsU2u0Ccjnzv8Q==
X-Received: by 2002:a17:907:3e0b:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c59ea82e4e1mr373482566b.37.1798028495332;
        Wed, 23 Dec 2026 04:21:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 08/11] wifi: ath12k: move the monitor to the new channel on a channel switch
Date: Wed, 23 Dec 2026 13:21:23 +0100
Message-ID: <613490b3e565d0cd6239fd251a54347083f5fd2e.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

When the channel of a radio changes, ath12k stops the vdev of the monitor
interface and starts it again on the channel of a channel context of
mac80211. The context that replaces another one is listed only after
switch_vif_chanctx() has returned. ath12k finds the old one and starts the
monitor on the old channel.

ath11k has the same code. There the firmware divides its time between the
two channels, and an AP sends only every second beacon.

Start the monitor on the channel the interfaces are switched to.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 29 ++++++++++++++++-----------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..92f54e5078dc0 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1454,7 +1454,8 @@ static int ath12k_mac_monitor_vdev_delete(struct ath12k *ar)
 	return ret;
 }
 
-static int ath12k_mac_monitor_start(struct ath12k *ar)
+static int ath12k_mac_monitor_start(struct ath12k *ar,
+				    struct cfg80211_chan_def *chandef)
 {
 	struct ath12k_mac_get_any_chanctx_conf_arg arg;
 	int ret;
@@ -1464,16 +1465,19 @@ static int ath12k_mac_monitor_start(struct ath12k *ar)
 	if (ar->monitor_started)
 		return 0;
 
-	arg.ar = ar;
-	arg.chanctx_conf = NULL;
-	ieee80211_iter_chan_contexts_atomic(ath12k_ar_to_hw(ar),
-					    ath12k_mac_get_any_chanctx_conf_iter,
-					    &arg);
-	if (!arg.chanctx_conf)
-		return 0;
+	if (!chandef) {
+		arg.ar = ar;
+		arg.chanctx_conf = NULL;
+		ieee80211_iter_chan_contexts_atomic(ath12k_ar_to_hw(ar),
+						    ath12k_mac_get_any_chanctx_conf_iter,
+						    &arg);
+		if (!arg.chanctx_conf)
+			return 0;
+
+		chandef = &arg.chanctx_conf->def;
+	}
 
-	ret = ath12k_mac_monitor_vdev_start(ar, ar->monitor_vdev_id,
-					    &arg.chanctx_conf->def);
+	ret = ath12k_mac_monitor_vdev_start(ar, ar->monitor_vdev_id, chandef);
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to start monitor vdev: %d\n", ret);
 		return ret;
@@ -11990,8 +11994,9 @@ ath12k_mac_update_vif_chan(struct ath12k *ar,
 
 	/* Restart the internal monitor vdev on new channel */
 	if (!monitor_vif && ar->monitor_vdev_created) {
+		/* mac80211 lists the new context only after the switch */
 		if (!ath12k_mac_monitor_stop(ar))
-			ath12k_mac_monitor_start(ar);
+			ath12k_mac_monitor_start(ar, &vifs[0].new_ctx->def);
 	}
 
 	incumbent = &ar->incumbent_signal_interference;
@@ -12595,7 +12600,7 @@ ath12k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 	}
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
-		ret = ath12k_mac_monitor_start(ar);
+		ret = ath12k_mac_monitor_start(ar, NULL);
 		if (ret) {
 			ath12k_mac_monitor_vdev_delete(ar);
 			goto out;
-- 
2.53.0

