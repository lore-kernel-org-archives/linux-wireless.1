Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014638;
	b=gxyGtAeXVj/3g05RrMdnvT9qoA23uDzkXXGlx947O1ciYqy/gNcP+mloUJAorMtVF0MU
	 qX72uTI6Vk5uy8oVmEAydmxo0w27az7SRGcdI0jfjFhygsE+mRYZ7uUlAA4VrxEl15YIq
	 tt7Dumfh/lhzo3hPT5lstICSQQT35cuaUJUxzxTfQRO+qZitZqJYJK6W75t3Fz3qnMTNo
	 0gbL5eNcyoSaa2B8HyOCrRMArGPOks7dJl8dXtS226C64kzot9KuCR63HtkXTFdMk/fWS
	 asYDWtKMlCtwV+J8k5hl0Zs5DD+O2FX/YlYHNQKQzjnXi8H05G+lQIgkQxg4lz/XXOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5i4flXZFGPDdpPY2edorYDaSid1pALQ0YGs2+PFG7Zs=;
	b=HG8WmFvMlIG8vAn3LNIGAZ8nizPasDfQFGM83M4fAFppm8WxLN9H/qdPhFbEkA+yJH36
	 d9MOf60PVupt0NM1RxGr5kUxJMqKNNtTeDvZU94MnJIAIPh0bnoviTGkRCUhQOQvOe2g0
	 EOovXRR3RMS1dg2YSXn9B1G1zwCCZ4Q88USjWuDjro+rKMKbABzZh29K2Tm5jVCrzDYG0
	 cyJjqz/2OPgnE9TB2D1LaZsbOhYJaVzl6Y7X61BQxK5FTz2/7uX8Y/XuMvscEgvo8o2sI
	 Q+h5eO/nGTa+1c74BH4bb7MlKl6vs2niB//NtV0ygG26Wt5BNkNQ4aLVr3AzOFxks0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lznHzzlq;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7F1606A681
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE7F1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lznHzzlq
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c599178442fso247603166b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 00:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798014636; x=1798619436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5i4flXZFGPDdpPY2edorYDaSid1pALQ0YGs2+PFG7Zs=;
        b=lznHzzlqnnIkfqdH9C9NK/j56yplyhv50WuLLkoIX6F6oHZlo+4kxHx4RHPF6JhKn4
         6lP9CpOn2hA4a0rwCqeN1B39iwglV4GpLBCX3ogjTF0TFt+NwIsxqjIPLu7GWw7oKQuz
         nclRwSCa6SBGGqH9QJQuWBdFI8BizMkYCYqhhbSZcvI7hdJMXW8L4r91pA7rmUE9xE1S
         tB+HmUMDKZWCQOYjXqszG7np+JSGnWfGN/naEFGjGkOX79WwaBrYz5uJUo7Wxy89PQcA
         xrkeJSGcA625XH4ZDg4Ymg3kf44P4d/NFhO9tCht0+DWH4uzuAoQ/PH775U2xh4RVUkP
         X9xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014636; x=1798619436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5i4flXZFGPDdpPY2edorYDaSid1pALQ0YGs2+PFG7Zs=;
        b=gbzlxXgildcc519tFv8FQVsX4RFKhEVwh1bT+iRNGDmp75knMohXZC86d1lA0dlwPf
         mc+LldDOOmN9k8sEuwy7KrJB7ODzme3cvBtyDZq7wtnytshgy1fpd1TGxXnH/6UkojNg
         y7fBCA3PFBFL1J03r09dQctmTQzUSqtZ0M8wvfbbithFh7/Mx3Qk4DfmX+4MKRxWeR+1
         jfaVi9bE6MV+VZzqG4qbHQUxsHrBtyUyMrYwZdxkOmBKh5NRoW7L0CPcrYLSDGwmasv2
         5UzXf3NVbLHYqbElVj8bOyYmbzVeL6SoqMHa8Jw+P0CdJ7nEeUjnb2hOJKQkYjL8dpVs
         QFng==
X-Gm-Message-State: AB4q+uG/blGeyKhFd4Fdrq+cvVRz1DR4kVuVND97VjWtW31VflTkzj5e
	oIZpQRqZpnOmD6IvRp4z2kQFVVWYTRAkr1yP9fE0ghJXJrieOxDz65CjqOE8hmfqgg==
X-Gm-Gg: AZFdTZdn+DfDApENDy6J+7IKfecOXYS1YfUPFidByxxmfLex4W5TFywmclQDaDEG6wS
	TFF0yv/QXDi2/vIRN7hzKI7+xDH88CZSN/a1NgnJw8OCLIdu08vVq0d1tnFk+Fp872IGamUn6Lr
	PpNzqRZ3XXDrofdoNwBBN/mQ18qN3/dq62AtdOCYpDQT8xSXHzCYPQOlN4t6p24ip1au67l5+b7
	dNISQtUWffs8AC96YuvxjlixWsVMRWD7OKwT2Dk1H+Jbc81+ltzqqxroI0ZST3GcHE4Bw+wCl6h
	XjyC5PB4wmJ0G/VuXvOUEr7dPnC2ZZQ+E7GTmqgey0Eo6FMvavwVX95MudoM/o6I1QiwtbhNBFb
	A2z6C2uTj3gY8QnZiI/6ZaKqkw6wgTFstOz3ItRBEgBWzvc2GcwPov16+7I58SeU2DT5I9WfdAm
	5Fsz51QZ+LNl2zLDXWrccOW4hZiSwlTkvSi0zrkpqc+t7z76QjUVoHtVfak6zi+ecPdKJLgdHaI
	I36LwWzC/apG6jXHMAXc356pXH1A9kLaTunk+WpW41lS/JSU9dA5wVgNhZqlCK18W+Wg307OfHA
	Rv/FWhAR5G2O9w+/8YArAw45W7illpwG31h8FogLHKkLC9/oPElnAFuvvSuiWfkp+V4caZDsNfb
	G6zc1Xfx0clMUjHnmaaRgrqeMIt541ADh28wPWu7jzr4ncRyQjB+PZBvXNdqTat/Vptbdz/xeTb
	sF5O48aktVO7lg3lgspnvS6pZZPTOcdw9EDyFmamF/3jCvUWak3HqSWJvotfSHneD6HuohK1l6t
	bgF1P4m7pepWNpGiF0J9XGFAlY3pW/y/ST/EKiXkcRT+dCc8tYqjD73rzjAAa3uspbTnwJPsnkL
	Uv1cVfFFG/eh4WNn0fAs/NBloGzug5nONw==
X-Received: by 2002:a17:907:9281:b0:c56:beaf:13d3 with SMTP id a640c23a62f3a-c59ea819959mr342063066b.22.1798014636352;
        Wed, 23 Dec 2026 00:30:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376f3sm311144766b.64.2026.12.23.00.30.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:30:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Janusz Dziedzic <janusz.dziedzic@gmail.com>
Subject: [PATCH wireless-next 2/2] wifi: cfg80211: do not complete a background CAC after radar
Date: Wed, 23 Dec 2026 09:30:33 +0100
Message-ID: <2c7b389761a5b7c56d99bba9083078a39e566710.1798014513.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798014513.git.julius@bairaktaris.de>
References: <cover.1798014513.git.julius@bairaktaris.de>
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

background_cac_done_wk has to wait for the wiphy mutex. When radar is
reported in the meantime, cancel_delayed_work() no longer stops it: the
work sets the channel, which was just marked unavailable, to available
and tells userspace that the CAC is finished. An AP can then start on a
channel with radar.

An abort by the driver has the same problem, and when the interface goes
down the work finishes a CAC without an owner.

Return from the work when nobody owns the CAC or the abort work is
pending. The abort work runs next, both are on the same ordered
workqueue. mt7915 and mt7996 report radar without the wiphy mutex, so a
short window is left for them.

The abort work took from cancel_delayed_work() whether userspace already
knows about the radar. Remember the radar event instead.

Fixes: 1507b1531981 ("cfg80211: move offchan_cac_event to a dedicated work")
Fixes: 92fecd274455 ("wifi: cfg80211: fix background CAC")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/wireless/core.h |  2 ++
 net/wireless/mlme.c | 12 +++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/net/wireless/core.h b/net/wireless/core.h
index ef1a428d79245..76eadf6dfac97 100644
--- a/net/wireless/core.h
+++ b/net/wireless/core.h
@@ -112,6 +112,8 @@ struct cfg80211_registered_device {
 	struct cfg80211_chan_def background_radar_chandef;
 	struct delayed_work background_cac_done_wk;
 	struct work_struct background_cac_abort_wk;
+	/* radar ended the CAC, userspace has been told */
+	bool background_radar_hit;
 
 	/* netlink port which started critical protocol (0 means not started) */
 	u32 crit_proto_nlportid;
diff --git a/net/wireless/mlme.c b/net/wireless/mlme.c
index 4e347c7594fe9..33a52f7890139 100644
--- a/net/wireless/mlme.c
+++ b/net/wireless/mlme.c
@@ -1274,6 +1274,7 @@ void __cfg80211_radar_event(struct wiphy *wiphy,
 	cfg80211_set_dfs_state(wiphy, chandef, NL80211_DFS_UNAVAILABLE);
 
 	if (offchan) {
+		rdev->background_radar_hit = true;
 		cancel_delayed_work(&rdev->background_cac_done_wk);
 		queue_work(cfg80211_wq, &rdev->background_cac_abort_wk);
 	}
@@ -1359,7 +1360,8 @@ __cfg80211_background_cac_event(struct cfg80211_registered_device *rdev,
 		break;
 	case NL80211_RADAR_CAC_ABORTED:
 		cfg80211_set_cac_state(wiphy, chandef, false);
-		if (!cancel_delayed_work(&rdev->background_cac_done_wk))
+		cancel_delayed_work(&rdev->background_cac_done_wk);
+		if (rdev->background_radar_hit)
 			return;
 		break;
 	case NL80211_RADAR_CAC_STARTED:
@@ -1383,6 +1385,13 @@ void cfg80211_background_cac_done_wk(struct work_struct *work)
 
 	guard(wiphy)(&rdev->wiphy);
 
+	/* The CAC can end in another way while this work waits for the mutex.
+	 * The abort work runs after this one.
+	 */
+	if (!rdev->background_radar_wdev ||
+	    work_pending(&rdev->background_cac_abort_wk))
+		return;
+
 	rdev_set_radar_background(rdev, NULL);
 
 	__cfg80211_background_cac_event(rdev, rdev->background_radar_wdev,
@@ -1448,6 +1457,7 @@ cfg80211_start_background_radar_detection(struct cfg80211_registered_device *rde
 
 	rdev->background_radar_chandef = *chandef;
 	rdev->background_radar_wdev = wdev; /* Get offchain ownership */
+	rdev->background_radar_hit = false;
 
 	__cfg80211_background_cac_event(rdev, wdev, chandef,
 					NL80211_RADAR_CAC_STARTED);
-- 
2.53.0

