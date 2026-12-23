Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016138;
	b=clJrFsdyFr3u5C0RmfU1HVjxip95cz/xYIGlN6kWkg8SSOwgC7C3rQZx0OFAEzqjxHr9
	 oM0HFgKeRdb/WR2oiGNJTZAW3ZfPHNpf7qKsVVQqxcBeNAlkChXRcecwb3Vrn40waSk5i
	 a9ACq7YESrqLbjOzfnjckUpbLCYqEx075Q2zNHvqE1O8pfptKYCNnEFrQ4AlybS6wbd2E
	 uJAGnIMaz2SgNlof7KJP5z0BPrAQO2yvU3AcVdLuA3sp5EdGJfrWP//+lbxVtH8JJ0z52
	 7h8lJPmr14IZlAFZvIDZ3tw/Nv+jLg9cbRTMNOEmZ+CNbt6q675NPLw/7jvP1cO4BvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4hpzTlrO0a3j2WDLTgpwDGu2q6Z3fD2lPw0REMrdndo=;
	b=UWPZsQIv3kcH9pEoTaG3nOS68EmAtvfJXXZqssY/0i+rb4LjJrfpOY4NNi8W4AzBbeCm
	 ehl0qOb0GQnTjfgUl907WHJMWy7E7Q4+txX9JOVGz6OIh856+2drTjjgR6exmQSSCJk1G
	 lii08J13QJCa9AI0hF1UljJlh9lcs+c9PXZaujguHqk87KIpvZQIsRcn/WyKOL5tUfuOI
	 ef7HFXFbV93MKn++o4mEUBzUDFCiOAQ6qsDzJYt88Me7KncjbRA5rlUpSJx+qZ7xys0nN
	 w9ByDic0t1qXPgLYyxAmH2p8pcbf1R4GwPxZWxSrpAOm1kkZFiZPWGP/2OLCM2Kgdxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWtWuVYj;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7D8606A333
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7D8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWtWuVYj
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cc758830601so1187945a12.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 00:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016138; x=1798620938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4hpzTlrO0a3j2WDLTgpwDGu2q6Z3fD2lPw0REMrdndo=;
        b=yWtWuVYj7OB9WQbieg51G3dnJZDQmQRAG1dPyIzJ1bp59h4VqLsLxJFYF8KDrG/r85
         av4tEy6jW4JPxAm9My6x1bzVMReo8Z3INEMZujf/tNtOcHG7VIgd9gFmgRmHlXKO791p
         +gkTGXOigllo6WNQAZXb4ohYKSYxTS88VGEbSgZICRCV7K6mhpe9aUUctvTuVqm6iJZc
         SrnP5kGBjBJP03il5+cbmOLA1fYYQc1wL116pOFN9EdCh/y3uwA8u95mBc7k8RsG/mvJ
         o59UckCfu7X7pJzdUtX9vlNFuhgbmrLogfXaPrdT46KhnvMttHoJjE53ZtQ/s7gyLm4c
         KcGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016138; x=1798620938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hpzTlrO0a3j2WDLTgpwDGu2q6Z3fD2lPw0REMrdndo=;
        b=TOKeZAvaAOqBaLbyFNj47n/i9hk6pe8C3e8Z/6JSBxhka1XiQUbD2/uSub+VGOC4Ng
         cMHro/OeYc8nv4Hc9e9r4sNA1cl6jgbLlX9N+B08J9ZBermK4v4CIOWTW0n0P7FKUd6r
         vNwM1k8EDPUufzmUTQEA97on5quwR/WphYKs/lKT7+TOWb/Mi0Tebk6Ep3qxeUoHP6vi
         CszPTwagx7DtnvONgG4c7KRnx/YF/QPE9UYTjG7E67MkaIjEDVAB8mFJS2xKEdrj1+NC
         S9QPBuM0lzsmiMW3NEfTXdHB2GPO7zoY0sLV/NiB9dpY5teQP0chTNM8vVCjCNQQw4Sz
         Jwxw==
X-Gm-Message-State: AB4q+uE7zmjdlDz3mie3DJf/X6K3j3sZi4BLza2QQtIXwZcAv9aMCsfL
	0THo4axtIhLYd5LWdnbRTlXLAbJ3QP1hwGqgrPrxkzLHerp75bFEr1TO
X-Gm-Gg: AZFdTZeDHcXjkB8HOsJgUiUE9EugaIC3v+WiSemyBz71SCT5J3jXDBFJqPayhkoBTiP
	+CxNh1wRJx1a4wMPFetVcydCDq2Nh2oxE6eozYBijE4Q4oQsfohd+/gvP/3ChkseXz6TVJgbBvk
	G3VlUy7pITBstdTcIvtMVOGCz6zEHthtXLsYnQPBtFG0uKWZR/uzw/iwaON4MTmEiwCiFfvwZR8
	Q4HjmZvb0V0HQBglt5E8n/9zkXpE/tFUHfBv0JjD6Q4Wh2yK2r0qvMpTnVOERa5n+sg5tNqhyge
	UZY7dsmktq4bKBDlG/GyxuNescSW96FTd7aSD8VOBCkoZjY6vFzhiQivxeN3nXcXKUQMhZTtC5X
	DyMLr1/zfR6fiWHc9cumANMAPoVQdwSqYeOMiRVZTFQqPt+OC6dntVnK8Uz+nQQhOIzAr5shP5L
	SmNL/h2J/PuaR5j3UMKrPMAE3Ix+oL7Zdvv/D6PMcISwaElKcUi6xlKCt9J41C7uSMKCzSfs2/L
	BG7emEZGj//mpFfuO9PUUEHhKwoVAxvdG/tjmSmObfME6b6AcgEaB4RP8MDr110nJZlPtVSUCpW
	I/Wiz3OSDoclZo3gjLBMkk+XZe8jjQYbdgHUgFJEe/JDcGJkIo4zgovYaitGBITZ1L2HoyGxrXs
	=
X-Received: by 2002:a05:6a20:10eb:b0:425:d31:36b8 with SMTP id adf61e73a8af0-430daddce7amr5101491637.3.1798016137507;
        Wed, 23 Dec 2026 00:55:37 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm10611418a12.14.2026.12.23.00.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:55:37 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>,
	Ilan Peer <ilan.peer@intel.com>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless] wifi: mac80211: set link BSS for dormant links on association
Date: Wed, 23 Dec 2026 16:55:32 +0800
Message-ID: <20261223085533.2303569-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

Commit aaba3cd33fc9 ("wifi: mac80211: Create resources for disabled
links") updated ieee80211_assoc_success() to prepare link resources for
disabled/dormant links so that they can later be enabled, but the first
loop in ieee80211_set_associated() still skips links that are not in
ieee80211_vif_usable_links().  As a result, any MLO link that is dormant
at association time -- for example because the association response
carries an advertised TID-to-link mapping (TTLM) leaving a partner link
unmapped, as added in commit aebc29dec67a ("wifi: mac80211: apply
advertised TTLM from association response") -- never runs
ieee80211_link_set_associated(), leaving link->conf->bss NULL and
link->u.mgd.bssid zeroed.

When the AP later ends the advertised TTLM (e.g. by omitting the TTLM
element from beacons on an active link) and the driver activates the
previously dormant link, _ieee80211_set_active_links() assigns a channel
context without setting link->conf->bss.  On the first beacon received
on that link, ieee80211_rx_mgmt_beacon() calls
ieee80211_rx_our_beacon(bssid, bss_conf->bss), dereferencing NULL at
offsetof(struct cfg80211_bss, bssid) (0x54) while holding wiphy->mtx.

Reproduced with mac80211_hwsim and KASAN on v7.4-rc5+ (d14d00a5fea1
plus local KCOV instrumentation that does not modify net/mac80211,
net/wireless or drivers/net/wireless) with a two-link MLO association
where the AP accepts links 0 and 1, advertises a TTLM mapping all TIDs
to link 0 only (leaving partner link 1 dormant), sends a beacon without
a TTLM element on link 0 to end dormancy, and after link 1 is activated
sends a beacon on link 1.  The excerpt below is from an earlier run of
the same scenario that also carried ML reconfiguration elements, with a
read-only kprobe module loaded:

  KASAN: null-ptr-deref in range [0x0000000000000050-0x0000000000000057]
  Workqueue: events_unbound cfg80211_wiphy_work
  RIP: 0010:ieee80211_rx_mgmt_beacon+0xe1b/0x3950
  Call Trace:
   ieee80211_sta_rx_queued_frame+0x661/0x5920
   ieee80211_iface_work+0x59a/0x10d0
   cfg80211_wiphy_work+0x2d1/0x460

Drop the ieee80211_vif_usable_links() filter from the first loop of
ieee80211_set_associated() so every accepted link initializes
link->conf->bss and link->u.mgd.bssid, matching the ML reconfiguration
add-link path.  cfg80211 already holds current_bss references for all
accepted links (including dormant ones), ieee80211_link_set_associated()
makes no driver calls, and the second loop keeps its usable-links
filter for driver notifications.

Compile-tested on v7.4-rc5+ (d14d00a5fea1) with CONFIG_MAC80211=y,
KASAN, and W=1 -Werror; the fix itself was not runtime-tested.

Fixes: aaba3cd33fc9 ("wifi: mac80211: Create resources for disabled links")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/mac80211/mlme.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index b5efc6ccc..34fc46d7d 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -4415,10 +4415,6 @@ static void ieee80211_set_associated(struct ieee80211_sub_if_data *sdata,
 		    assoc_data->link[link_id].status != WLAN_STATUS_SUCCESS)
 			continue;
 
-		if (ieee80211_vif_is_mld(&sdata->vif) &&
-		    !(ieee80211_vif_usable_links(&sdata->vif) & BIT(link_id)))
-			continue;
-
 		link = sdata_dereference(sdata->link[link_id], sdata);
 		if (WARN_ON(!link))
 			return;

base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
-- 
2.49.0

