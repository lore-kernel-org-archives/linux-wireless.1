Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463743;
	b=RGgYrBJHBXhQIWuoTYAO5SNtPoVs2iw1pGP3kuAPjD6SC8pgB7AjsSmxeHZXVyYyqqIA
	 laVfvyaD9PEfdffB8KO7LgMXtPOnXykf4hkZO0Wwa5XZMGt70oeculslUc8oCaFP5/W4H
	 KXzWT8K0VnNlaoG9liArx+2cLioWvqBBsXGuIZdyORlnndWSEE2g1bW+yYqBLweTTmJ8t
	 Ygf4bV/6l6qXPn93Ecg7FrfWF757KiYbYMHrtXkD4kciNrT85nFLnLynDXWd+hcDIMc2e
	 wpG7m9YCr0o5pFcCqMU+683CdCm6vpvu/GT5fjVe3rPO6O8fTbdhLfj5nFyTaVD79Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=;
	b=1tGmDevCnerlvC7elHGfoExOyjjhgI94HxXyHDEvoiRSpWxdQ+06yR0IjiMAL8Xu4G3Q
	 yZV37c/3RxzPKS456TEogVKdaKuBT/2wgw1Pm+jj9ejGmwGh6RKQJfbPyEI1lOe0xYGGA
	 8GmT5ZyJzY5KZX0f4CK7i46LqR4myJgWokQAgHY4Iz5Iap9qQbGyRVvHVhk4HJqpIKGrD
	 HfzVvB5bOXE8M7QLc9kzNnFDB7f/ftNd/H/JxFZHE00G6/Mij7RIg+VuL4l7c47AeL4eu
	 YZB777AqVz5pASF1mcfoFyEHaqDFncL0wn/N7ffdEnUstf8vKceNSksPCyg5njWqlxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="hs/FBvhZ";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D7D60A3809
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D7D60A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hs/FBvhZ
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c59da68672dso834729166b.3
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463742; x=1799068542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=;
        b=hs/FBvhZx6zuwDmkn+E0ZMIyj3+IA9hn8SaTV3i2kLpswoZmDAr1rKhACZSjLnLWwD
         ujPLiya+oVp9h4Dz99Q2ohv0Eg9TxbAYQkOtCT1hVRVbQuKBiALCugadm9y9oBpVH5/O
         +bYBzQlE4dxTVAoPo5KgmbyZHT79cu1ykuOT8b22t2GyVaoj5ZwDIBprLTKAfxstovk/
         lp56F/Bzs6+tUs2JIaMiBHh8BrU1jSr1nDBfwVI3iwgQda9ybXpuU9vYjJ/oSwLy/w1p
         Bw1aDCG3JnmjFX1xxrpqknMLEE9eLTajORpEwHZh8y3bfexe55t4x3Vh5QtwCSn4e0b7
         5vNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463742; x=1799068542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=;
        b=AtUQxjfWnIeLKwz7t2BY9dPSJ4QFvE3lehvppUlpt7vAFe3zbvmWOoluz4l+xvG9G4
         qOu3QZram5GedS2q03ZEMIh48ef4kxnXF1pyuEWylqtdk+61q4yoxvMl/4gnc0rDE1b0
         op4Yez6Ap1R+2cG+XjiXbJCwXCjaf5KVe7TnySpi1UodUs69Wuo40LTi8HnN1eTMQ5em
         YHRckVGCkwc3/Gj3dkBDvEM49XXvFXo2q5n9XTozZXbgrV9gWuQoOXGnPtihC28FydPd
         lMmde78dZcao/I9UvtD3hctcGIQITIZRanD/3Zr4ILk/vDVknNk/QX+212TE0bYR8Zu0
         q/Dg==
X-Gm-Message-State: AB4q+uEJ1hkiNnrpiBQ3J6DIrGw+Jc0I/AAyP+ACXwtADyTAraRmJbjO
	HVOplf0QNjXPYfDb3VKwHS5NYz6WHt7Um2dxlTzB2/AcI4PxUw4qNcPV52XfbTbzOs/BVNLiLOi
	FYbeiEQ==
X-Gm-Gg: AZFdTZeMqPRSdbN6C+iXn1cCbVgdgEtLdAcZAAp64/PUdZa8/EkC2dgjIW1Hnn2WRjW
	8mgXpLsGFyg5tx0TT4yB3ze7kom7DynHgCUxJX/+aIp/MTMM95dX9UYQhfcylOOBP6tgv6QSw6m
	qSURizs7gBD+okFHLGc/kBJGn4Z5cwuSWqr/952OwAVgqjMCrgDlqiU9GFHtju7h5d48q27j99m
	SB9KslEC3NZ7Z35cIwxDYUj/8Ivl7Hd7EBs9RMeG/SlSaPS0XNjH4rvQE5uC6c8lYy5A0J67sIS
	f9PVsvmGylzndTFpLC+JQ9v+8zt2MNoDEky2ThYTiYGdaVct9koUKf+hsp/3XwMz3ZnQOFXPvIk
	cT3IgfQyGC4birKwPmuCHJ9XOzhPXv4BYGCny3PHzsxvIHvfjtx20EQdKWmB7SILv9Vf+LmFyhm
	5JDLZMmwpBnvojCNNfsOJTdGtiIy3ForyHOsWiqIJbV/2ELjHJTwQ0t8hj7CyVtri4OJ3GJ4Klb
	XQfiyCxoWaBOy0YRP15/Yy23IyKX0qqswU2B1O5dGVMT4WLEwrQkl4NfIltCfLihq4BJwW1Y0Ub
	XZd7I8nwpEFdG5xyt4K7GsrYiZOxYuzQoKWeLSgFrAyFdwH0/8yuscXM9bVuueO/YqnRR5fTdfL
	Hazq91rFku2VJj6DtUka6FESUTSH74HUHArtKYf+AqM6BI+dIV5NdFPt420HTYISNzGGJjUt0oW
	A05xj1o0FUBUFFfBL/X0Ce6Ow1QiloMJRZ/4St3iVZ6kEaBqVm/YEANBJGYi64auSCsX/aUcqJy
	nqFh9JkQhQ8yYIsmO/9d9u9H58dveZA44IyfStsjEFFjaxVNrOx4up8Z2pQqDmi75kCdR8pCFwX
	d+qjBqEVDCNfttrUdn5QA7AunQBnUWEOZm2aR2rGNoq+QhEPat/D0BSvldTmR/2oTsPkgn/cXjI
	FFcUwUlrr
X-Received: by 2002:a17:907:d405:b0:c55:90dd:4ab9 with SMTP id a640c23a62f3a-c59ea5fc976mr1123005666b.5.1798463741482;
        Mon, 28 Dec 2026 05:15:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 08/12] wifi: ath11k: keep the HE settings of a BSS over a restart
Date: Mon, 28 Dec 2026 14:15:28 +0100
Message-ID: <da74f31a944438a4bfe0cd8f2002fdd2a2903dca.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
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

mac80211 passes the BSS color, the OBSS PD thresholds, TWT and FILS
discovery or unsolicited probe responses to the driver when an AP starts
or when they change. ieee80211_reconfig() repeats none of them after
a firmware restart, and the new firmware does not know them. The AP then
sends its HE frames without the BSS color its beacons announce, and it
has lost spatial reuse, TWT and, on 6 GHz, the frames that make it
discoverable. As a client, BSS color collision detection and TWT are
gone.

mac80211 still holds all of them in the BSS configuration. Take them
from there while the interfaces are added again.

Fixes: 6d293d447670 ("ath11k: add TWT support")
Fixes: 3f8be640077a ("ath11k: add spatial reuse support")
Fixes: beb2f77297b0 ("ath11k: add handling for BSS color")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 29 +++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 0dd59651880fc..9d1e15aa6c876 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3554,6 +3554,32 @@ static bool ath11k_mac_supports_station_tpc(struct ath11k *ar,
 		chandef->chan->band == NL80211_BAND_6GHZ;
 }
 
+/*
+ * The settings of a BSS that mac80211 passes when they are made or change, but does
+ * not repeat after a firmware restart.
+ */
+static u64 ath11k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
+					  struct ieee80211_bss_conf *info)
+{
+	u64 changed = 0;
+
+	/* the setting is one of the radio, leave it alone when this BSS has no TWT */
+	if (info->twt_requester || info->twt_responder)
+		changed |= BSS_CHANGED_TWT;
+
+	if (vif->type == NL80211_IFTYPE_AP && info->he_support)
+		changed |= BSS_CHANGED_HE_OBSS_PD;
+
+	if (info->he_bss_color.enabled)
+		changed |= BSS_CHANGED_HE_BSS_COLOR;
+
+	if (info->fils_discovery.max_interval ||
+	    info->unsol_bcast_probe_resp_interval)
+		changed |= BSS_CHANGED_FILS_DISCOVERY;
+
+	return changed;
+}
+
 static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					   struct ieee80211_vif *vif,
 					   struct ieee80211_bss_conf *info,
@@ -3576,6 +3602,9 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 
 	mutex_lock(&ar->conf_mutex);
 
+	if (ar->state == ATH11K_STATE_RESTARTED)
+		changed |= ath11k_mac_bss_lost_on_restart(vif, info);
+
 	if (changed & BSS_CHANGED_BEACON_INT) {
 		arvif->beacon_interval = info->beacon_int;
 
-- 
2.53.0

