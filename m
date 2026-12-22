Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979980;
	b=o3XQjG+cBlQ+epCSz3HUVpfb832rqQN0V6DJVUGfnnCWArvVlHh5QXrXYQ1Fim7Yt00q
	 hqHAI0IrcaekTAe+NbofRpzBFtTaybCADkSoaOIqeDnDYyxOsikxt2YdX4zPvSqbq4VZ1
	 +iUFy4VbFetH/Gth1PS5g585I+AydtUJiL+f4kpVmaoqdcIl9tuwadXbbbnRx85Fl3VGf
	 OyGTSdPmBc6xBxdWFjqDvGz/kdB1Jp4ECwO5xMqtsz/eKLRXlktyCdKqtdKG88LShC/AL
	 CHn7q0MYIC9JnqNBPC8lkq77zBAZkBvUaFt9PivkCatTqVqBaICGrEzXlJVxbLaBQtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ntPTmhlpMAeowqByJeoGCBGcB2cNllOlVeHABnvlMck=;
	b=TQlMWaQ/GRjfJ22lK3CY9xJ5liHVoXWQ89jNM6m46Nze/xmoz9ZvuZlnFP7gaTLITO4J
	 DZxCZysziQsIzXF4R6sl5T8BLrbpLxiTTWr/WPt3YKaPrxWyGXFl71A7dWn/w62zvb9fI
	 pDA46JeeOwoMjjoyuj01wHxzW4RF9KftHW2ixdrq1QUjF/GBl79UgKsvrBaVOfywGauqr
	 Alipp69/z0r8Tq10380zheKLtiS4MZ/EPKDUSV6jyO09QRv3UBIhNUU9WDzFo4rmZVOZc
	 rr3eVyfCI6aQbq8oDnWDZuCeN/RR0O4VqE06/Rddi7q0ytB298wsvSvAensoruq9kWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TiSkh9nS;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46459606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46459606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TiSkh9nS
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1494334a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 14:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797979979; x=1798584779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ntPTmhlpMAeowqByJeoGCBGcB2cNllOlVeHABnvlMck=;
        b=TiSkh9nSCgHJ8CjAVnC4bjXB7r4ejEAJNCcJj8OztY/9/ou7+SFngq6J7fMQDQt9pr
         PfLC8cOAJDKxTS/2M84uHU9HX/1B0ZUTqinOINQj2FHkVsSM0bbXFC7u6cwVr0sxr+7D
         s3v8fnMkCf5VN2tgyzHhMEjh7Nsnki9r8hlIe021p5+zCz/79BcvztPKDEaTCTM5avLX
         W0QN5XTu/i1FhyuX0Mk9CxD4IWCHBj/voDryk+SJqlgXTRhH6gzJFjbpeqxqfdsK6p1H
         asUgxjR/WDBusvF4h9YyEWjnB8y9GChYb02q1K3WPBsfqYu2d9QvYR8u57NjhPYvscoE
         N85g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979979; x=1798584779;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntPTmhlpMAeowqByJeoGCBGcB2cNllOlVeHABnvlMck=;
        b=drK7x+w5iMfbBS1UQk0jKra/l1OMiBClTJ6SvOQewEPAgFM7nXV2pjMdvR0TQFlvGB
         aY8btGJatmudkpGI/LoY5e9apGjFRseQ9671fJ532v20+6B4HbytAlR7uY0tjmXoGAy8
         fXqhAb0WPu3L8Z40cbTaqxqadUgkvOC6+dtlrtjzvZ+F+uGOFdIOGLlSj2kaycuHgt2u
         IgS+mHHYl9kOg9BQqIlhGBzhrre0SU6a7KDhGUQN0aVepNhJyf01Yi5IDKFnpkl2roUZ
         XHOuijz2LW/M+ooQhSMnaMyUifgpWLCEdAt9dvqzu0RRytf+OrmflnZ28lDUZB6r9Fcz
         04Cg==
X-Forwarded-Encrypted: i=1; AL+hErFchtPB7ip1P+67dzANkUUmIOUrwhS1wbCUTqgY9ml6xMo1CzSMUIa9vF9lL6P6+xfQjmdZsehVr0Yj1PbXSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6CLXY85dRLISe81YEymaArusRRaB0lwWPutRhh/I0bAvGA7CM
	tnzbtgzOhOVnrUGGAldJxq8Ncp0QXv/Sick9ZCngTU13ikQf2XBeaJLaVf/N9aJpPJJ39DRbUMD
	4uE/8eBW4
X-Gm-Gg: AZFdTZcfeYH568OBnHDYbx1YY2Q3Tcd8035XjKgP5Fc46zQiQnp2S1/niHF8wf3A71k
	+JuhnZ3s8QouGymFNmieNazv3lazhjKZpGkHpAgLjGCtkb74PJ5/hTviOX1gPXA+TSekXxJPzWc
	oTC1vF/O03/pe/cm1uHRVMHEs9ycqNnzP7Y2gk4aK44wVI2L+Tf6mz8nEGWK/CaKgOH1pos9vaF
	hYs1cgxohs34c073+90FvACrGbQiEEu55GdE3D3T/xpFtxq/vDZiVfvRXNnv1ZIvGMLIWyOASBF
	7EHRH0cLW8jC11rRGuOpt4Wc3m09MtVY2rypuuKgPY8OV1ljKuKkXMzojxgWm69scCRt0wxHh/r
	40GUnMfMXlG6uPGHVk1cPoAnSHmZkHd+3TAbIIducQJQAI7c/U1vwShrHgslxm5iwkGI2kAJOZn
	aqCQcprBVsKU7y4zrecfLXPsL6AuolOG/zJkLYmB3SsNbVGQOd3AMSBbxrzseNr6bbTVMqQBYWJ
	9IficWU1+7FsLu2GXFEpMsiUqcUaPXARCrVPQFocele5DJEV4GFq6+5gBBkc1hYUQIlsGlBSUYp
	AEWdG0pMm+UtnSCIhuTL2lANdG+e53pp+wrboQnmImFB8ssDV88D/0lzF+x6cg9X6PcHl2jXn2k
	M7wEMOy914pEB+XY49G8CAoOD841GOpl0jAKGLdDSpTtbReIvmO4Mn+21qSqjoWvV1cgxUB5SuF
	bhMNh6bPmYmmogLhXg2FZAFoc0EO54dwsayxUU7K4YqbTbeJySTDIXCxikUamqd3rwiiITaDmLH
	G9ZEs+dmcPQlDYZs27PsR/TDpA71jCa8v8lrF5hcE3aoC9ZlF0opLv+V9BUJ/1Oi9rjjuScx1le
	9AChyG8P6W9G2NhH+AiAAsf+DAq4msw=
X-Received: by 2002:a05:6402:4504:b0:6d3:46bb:719a with SMTP id 4fb4d7f45d1cf-6d346cab9c0mr1971076a12.41.1797979978592;
        Tue, 22 Dec 2026 14:52:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm796509a12.13.2026.12.22.14.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:52:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: "John W . Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ath11k@lists.infradead.org
Subject: [PATCH wireless-next v2] wifi: mac80211: fix a restart requested during a reconfig
Date: Tue, 22 Dec 2026 23:52:56 +0100
Message-ID: <20261222225256.1828950-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

A driver can call ieee80211_restart_hw() while ieee80211_reconfig() is
still running, e.g. mt7996 does when an MCU command times out. When the
running reconfig then finishes, it clears in_reconfig and wakes the
queues, so the second restart runs with TX and RX enabled. And if
->add_interface() fails in the first one, all interfaces are shut down
even though another restart is already queued.

Set in_reconfig and stop the queues in ieee80211_restart_work() as well,
under the wiphy lock, and end a reconfig early when another restart is
queued. A request that comes in just before the reconfig finishes can
still have the queues woken until ieee80211_restart_work() runs, but
that is no different from the time before the driver notices a crash.

Fixes: f2753ddbadb0 ("mac80211: add hardware restart function")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I used Claude (Anthropic) to help write these patches.

Tested with mac80211_hwsim changed to request a restart from inside a
reconfig and to fail from there on, with KASAN and lockdep, 3 runs each:
without the patch the AP goes down when ->add_interface() fails, and 74
to 104 frames of a flood ping are given to the driver during the second
restart. With it the AP stays up and there are none.

v2:
 - rewritten and smaller: return early instead of going on with the
   warnings disabled
 - handle a failing ->start() like any other, local->started was wrong
   otherwise (Sashiko)
 - don't call ->reconfig_complete() if there's another restart (Sashiko)
 - never return early in resume (Sashiko)
 - return before IBSS and NAN are configured, that still warned
   (Sashiko)
 - return before the virtual monitor is freed, which leaked its channel
   context (Sashiko)
 - return before interfaces are rolled back, which broke the debugfs
   directories of MLD links (Sashiko)
 - return before an MLO station is reduced to one active link, the
   others could stay off (Sashiko)
 - not changed: a crash while channel contexts or stations are added can
   still warn, and in the second case leave an MLO station with one
   active link
 - say in the commit message that the queues can be woken for a short
   time (Sashiko)
 - drop the kernel-doc, add Fixes
v1: https://lore.kernel.org/r/20261206230433.619549-1-julius@bairaktaris.de

 net/mac80211/main.c |  7 +++++++
 net/mac80211/util.c | 18 ++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index e03c2dbf4fb84..cdf51b5a5e065 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -483,6 +483,13 @@ static void ieee80211_restart_work(struct work_struct *work)
 	rtnl_lock();
 	/* we might do interface manipulations, so need both */
 	wiphy_lock(local->hw.wiphy);
+
+	/* an earlier reconfig may have undone this since the request */
+	ieee80211_stop_queues_by_reason(&local->hw, IEEE80211_MAX_QUEUE_MAP,
+					IEEE80211_QUEUE_STOP_REASON_SUSPEND,
+					false);
+	local->in_reconfig = true;
+
 	wiphy_work_flush(local->hw.wiphy, NULL);
 
 	WARN(test_bit(SCAN_HW_SCANNING, &local->scanning),
diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index c8c9ee63c1103..3ba1e705e37d2 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -1927,6 +1927,13 @@ static void ieee80211_reconfig_ap_links(struct ieee80211_local *local,
 	}
 }
 
+/* restart_work is queued again and will redo a reconfig that is not a resume */
+static bool ieee80211_reconfig_superseded(struct ieee80211_local *local,
+					  bool suspended)
+{
+	return !suspended && work_pending(&local->restart_work);
+}
+
 int ieee80211_reconfig(struct ieee80211_local *local)
 {
 	struct ieee80211_hw *hw = &local->hw;
@@ -2037,6 +2044,8 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		/* in HW restart it exists already */
 		WARN_ON(local->resuming);
 		res = drv_add_interface(local, sdata);
+		if (res && ieee80211_reconfig_superseded(local, suspended))
+			return 0;
 		if (WARN_ON(res)) {
 			RCU_INIT_POINTER(local->monitor_sdata, NULL);
 			synchronize_net();
@@ -2054,6 +2063,9 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		if (sdata->vif.type != NL80211_IFTYPE_AP_VLAN &&
 		    ieee80211_sdata_running(sdata)) {
 			res = drv_add_interface(local, sdata);
+			if (res &&
+			    ieee80211_reconfig_superseded(local, suspended))
+				return 0;
 			if (WARN_ON(res))
 				break;
 		}
@@ -2096,6 +2108,9 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 
 	ieee80211_configure_filter(local);
 
+	if (ieee80211_reconfig_superseded(local, suspended))
+		return 0;
+
 	/* Finally also reconfigure all the BSS information */
 	list_for_each_entry(sdata, &local->interfaces, list) {
 		/* common change flags for all interface types - link only */
@@ -2366,6 +2381,9 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		}
 	}
 
+	if (ieee80211_reconfig_superseded(local, suspended))
+		return 0;
+
 	/*
 	 * If this is for hw restart things are still running.
 	 * We may want to change that later, however.

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0

