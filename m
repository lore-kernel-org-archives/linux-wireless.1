Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979987;
	b=nL1fafcXxI7qzd0AYLodf73IIkUdZPhueyo4TXK1MSs97XC7XAonH+cIj2zjIFqFejcc
	 6Ly28GoNRz0Zrmjq4orRPHgOM4+TWoFGUH0FxzZhrmPxRQpRkrt1lJL3pyaGf7fApbNRC
	 7g3yKPSbmQvWZvpIrAlmEkdEF+Jddf+y14fQvtkNeHV1k+ZEZj42R13bAtxdSM9Iola8w
	 hQPVHuy8/SfuggUAqEcN5Ctv//NVoLW+339aszfMvxBh7AqXmFafXx66VHxHpB+lAnrxd
	 4+5mmnhAwrFYO8tYwiBXTwlrwphtjww8AGdQZIvq4lIV5SDp4sBtnTzPD8cc6K9JaLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J63VKKHr5ObEC9W75VCvhFV5U82usPf8nGe5+1Xbl1U=;
	b=HhQrNkdkFHK/9G6jcojTKtkUAVz8YEL7Lbjnzlak+E1FonG7a8OZZzjdvcfIcj6Am5Xx
	 qfsQhGdkhEprr7dzBOL3RhyZJqH1TYBwjCknIKuucHiqW1ZHGinZJGzXRuL5MHcLLB7cv
	 GoH+B7QH+IDduCAdx+/5rIljKkqyIPcQY0E2dJozoJvy7eBXvJ8Weayd/owtOWXlpFz+3
	 J5ZKDLrv38WtRJPWj/Q111j6di8xePOq7Yo72bb4TVn8iRsekf9sg5+A23GfvLj+yT42F
	 bJlQiD8kNqlXzpY+2mDpf2StgNR8kLK40G567AHggba3652Lq8ipV5WwP0CgnfAP/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=I0yNkSNh;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AF1606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2AF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=I0yNkSNh
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so194833566b.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 14:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797979985; x=1798584785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J63VKKHr5ObEC9W75VCvhFV5U82usPf8nGe5+1Xbl1U=;
        b=I0yNkSNhqv0L6cupyn6rOgMp6Mmd28ctLfxeda0SyvEruGkCp7OZLecm68+07vFFHc
         4lamwHmm+V+/3A6U8nlquccttUsr7tB/31qzzfLszWLuPgSGDpkJCuWRLrY49p4bu9I3
         /WK04MxVXChWFWICuauVMW+4RLKTnZxpWjm30fVyrg3LHMG4uPyStrtI33lfAGDCzmOO
         pbGA2/bmmJ3/HKEssvseQcJqHVxtyP0NppwNzDImc8DJGpGdg+R0Rv8IYUcEuG2HePBY
         TRAUOfCHxCD8VsH9ZsjhnzeYPpMCitOIhTZvIgdYGRoY8Kdw1iEZNh4L/SzwX6HaA+P6
         vazg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979985; x=1798584785;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J63VKKHr5ObEC9W75VCvhFV5U82usPf8nGe5+1Xbl1U=;
        b=gDu0Mar0wSE1JATFbixxI5MJWnXmOGWI8VBsZacZGp4ErIDRbytVDLbgc0CjIRwdyV
         /8jaIL01j+Q4hahEsA9T2yuIzVoXKtB/MRRY4FnUUBqBRZpkFlxcqypPJ44sP7BS2StE
         mrRH5ocLa4kzIFQ5mpVcVvtzh4CdiPo+n3TVrNiyPnPP2oso0EowiNOVvpU6wP7haIXf
         oTJ4Wt+exBG9zHVYxSkK/bAEHrmTZ2bkO2/ZDRW6sGs5iqnkXm2UQRi4ytcxoKpCc8Q5
         +mevwdhMVnPshNx2bzQnaMw2rwL1CKVOC1JF/2cKVa5bmdhaoQ6zUcD9CmccOw40cyzy
         RPuA==
X-Forwarded-Encrypted: i=1; AL+hErFvqt26kemGr8N+y+6606e33NdDS72urBUIU5DUvx9cjWCLysX9LH12IztY3/zKZaxZpV8nYzEFSSoXjKwfWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhq5DkW1BAVcr9D0LHGvkEx9qvONuUL9uGteMJ78ZPnPS2NYIJ
	5JKwyc5Y5J5mtWv7ZrD/Y+4AKmXkT6PyCMSfVfJtYMiWMaVN1sddw90/NmLCgFZahQ==
X-Gm-Gg: AZFdTZfmqLSNK+I7QuhorLnwukubU7u9W1zvrOeIfujhg0AxzHAGRuMIGiSPFTw86Ax
	muNrbC/1J+4/HFOvVKQhtxhhWvQ+ZQ7hHASsX6LKjvKIku8NQkBHDw+xnnyyr9iwmEqYG7bWkqI
	7eDqyq0btcvdzhONw9yhuFN4FNEVIeiFrvuuWKJI0eng4azNbRAFszkiNDOw9Eglip+6dNC8ePc
	J5s8s8u4jFtUMzos5GEyQl735h5cMlFcEoc9w/qWO++3umm784VxmpXt4koO8Fa6vLPr9VAaS43
	nAq5rZkUHTnMWplBfVwnBxD8y4nchrwxBatJUrOh/G9gPTlNh/4AUsKOljzUC8r6Ion2GT0Prad
	Y2I6wxASw5LaU+9MdjUhZznNCLAhNUfsnCM1pBpm3wswismTQCFR8hsTbOPAfLKfgjTXIb+O4vy
	j8jkY6LjuornDrbHYeOksrLEDKuWmtu5W+AUzckJ0a4zuBPgbTK2yDQG7AIpBvoeL/6gR0gZkn0
	XTodN6LdpbeULok1GaGQbidFjVh4vY715VanI1bFJAtVxgEf2zK/zAx+4dWSr4K3zjEK2j1pmGC
	cddUXPEeORkJEZqg33IQbB/YTbS9jJQuCiFfonUqNEIciymSIB1ywUA4qSzodmA0g5Gm1WyBPZi
	zStmAPetaB0WPTK4Jfyi3E52CM57O0OcUs2ffEZQvm7Vwu1migeeFHngVJFcnelNxBgK+OqIdwh
	HLY0b2cdDD/laDgHTIAp7kKdZejhSgYOVof9eVwo/WrK68x/lhKZUCUDvtgPv2cTkDO2hxUnG7U
	nuocGX/+6xapP7CkCxOeVU5aTw0jnaWsJLpcyXlOPor7DouGhGhclaDbs3mJEkf7+UO0fWGGN4X
	g+wCYlgZLeIRnRrRNY3QWqMdBIyLcHk=
X-Received: by 2002:a17:907:cb88:b0:c51:9ab1:d1e8 with SMTP id a640c23a62f3a-c59ea954b51mr250381366b.47.1797979985193;
        Tue, 22 Dec 2026 14:53:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637566sm279154866b.61.2026.12.22.14.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:53:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
	Gregory Greenman <gregory.greenman@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ben Greear <greearb@candelatech.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next] wifi: mac80211: fix debugfs use-after-free after interface removal
Date: Tue, 22 Dec 2026 23:53:02 +0100
Message-ID: <20261222225302.1830374-1-julius@bairaktaris.de>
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

drv_remove_interface() recreates the debugfs directory of the interface
to get rid of the driver's files. That also removes what the links,
stations and default keys have in there, but not the pointers to it. If
the interface is only removed for suspend, or because a restart failed,
they can still exist, and removing one of them then removes its freed
directory again, e.g. for a link of an AP MLD after resume:

 BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x2c/0x40
 Call Trace:
  debugfs_remove+0x3f/0x60
  ieee80211_link_debugfs_remove+0x99/0x160
  ieee80211_vif_update_links+0x103a/0x2280
  ieee80211_vif_set_links+0x8e/0x110
  cfg80211_remove_link+0x146/0x4f0

Clear the pointers when the directory is removed, and add the link
directories again. A station can then be without a directory, don't warn
about that. An MLD doesn't use deflink, so don't add debugfs files for
it when an MLD is added to the driver again on resume.

Fixes: 0a3d898ee9a8 ("wifi: mac80211: add/remove driver debugfs entries as appropriate")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I used Claude (Anthropic) to help write these patches.

I found this while testing hardware restarts with mac80211_hwsim and
KASAN. These crash without the patch and are fine with it: suspend with
an AP MLD and then remove a link; a restart that fails (I made hwsim do
that) with a station connected; and the debugfs "reset" file with a WPA2
AP, for the group key.

Ben Greear posted patches that clear the link and station pointers [1],
[2]. This also covers the keys and stations that moved to a VLAN, and
the link directories are still there after resume.

[1] https://lore.kernel.org/r/20260312170026.285494-8-greearb@candelatech.com
[2] https://lore.kernel.org/r/20260312170026.285494-11-greearb@candelatech.com

 net/mac80211/debugfs_netdev.c | 39 +++++++++++++++++++++++++++++++----
 net/mac80211/debugfs_sta.c    |  4 ++--
 net/mac80211/driver-ops.c     |  5 +++--
 3 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/net/mac80211/debugfs_netdev.c b/net/mac80211/debugfs_netdev.c
index 81d18ab835435..c27f7308452a6 100644
--- a/net/mac80211/debugfs_netdev.c
+++ b/net/mac80211/debugfs_netdev.c
@@ -1012,23 +1012,48 @@ static void ieee80211_debugfs_add_netdev(struct ieee80211_sub_if_data *sdata,
 	sprintf(buf, "netdev:%s", sdata->name);
 	sdata->vif.debugfs_dir = debugfs_create_dir(buf,
 		sdata->local->hw.wiphy->debugfsdir);
-	/* deflink also has this */
-	sdata->deflink.debugfs_dir = sdata->vif.debugfs_dir;
 	sdata->debugfs.subdir_stations = debugfs_create_dir("stations",
 							sdata->vif.debugfs_dir);
 	add_files(sdata);
-	if (!mld_vif)
+	if (!mld_vif) {
+		/* deflink also has this */
+		sdata->deflink.debugfs_dir = sdata->vif.debugfs_dir;
 		add_link_files(&sdata->deflink, sdata->vif.debugfs_dir);
+	}
 }
 
 void ieee80211_debugfs_remove_netdev(struct ieee80211_sub_if_data *sdata)
 {
+	struct ieee80211_link_data *link;
+	struct link_sta_info *link_sta;
+	struct sta_info *sta;
+
 	if (!sdata->vif.debugfs_dir)
 		return;
 
+	/* these are all below vif.debugfs_dir */
+	sdata->deflink.debugfs_dir = NULL;
+	for_each_link_data(sdata, link)
+		link->debugfs_dir = NULL;
+
+	list_for_each_entry(sta, &sdata->local->sta_list, list) {
+		/* it doesn't follow a station that moves to a VLAN */
+		if (IS_ERR_OR_NULL(sta->debugfs_dir) ||
+		    sta->debugfs_dir->d_parent != sdata->debugfs.subdir_stations)
+			continue;
+
+		for (int i = 0; i < ARRAY_SIZE(sta->link); i++) {
+			link_sta = wiphy_dereference(sdata->local->hw.wiphy,
+						     sta->link[i]);
+			if (link_sta)
+				link_sta->debugfs_dir = NULL;
+		}
+		sta->debugfs_dir = NULL;
+	}
+
 	debugfs_remove_recursive(sdata->vif.debugfs_dir);
 	sdata->vif.debugfs_dir = NULL;
-	sdata->debugfs.subdir_stations = NULL;
+	memset(&sdata->debugfs, 0, sizeof(sdata->debugfs));
 }
 
 void ieee80211_debugfs_rename_netdev(struct ieee80211_sub_if_data *sdata)
@@ -1045,9 +1070,15 @@ void ieee80211_debugfs_rename_netdev(struct ieee80211_sub_if_data *sdata)
 void ieee80211_debugfs_recreate_netdev(struct ieee80211_sub_if_data *sdata,
 				       bool mld_vif)
 {
+	struct ieee80211_link_data *link;
+
 	ieee80211_debugfs_remove_netdev(sdata);
 	ieee80211_debugfs_add_netdev(sdata, mld_vif);
 
+	for_each_link_data(sdata, link)
+		if (link != &sdata->deflink)
+			ieee80211_link_debugfs_add(link);
+
 	if (sdata->flags & IEEE80211_SDATA_IN_DRIVER) {
 		drv_vif_add_debugfs(sdata->local, sdata);
 		if (!mld_vif)
diff --git a/net/mac80211/debugfs_sta.c b/net/mac80211/debugfs_sta.c
index 8d6b4a1bb8d66..bf89b077a2fcf 100644
--- a/net/mac80211/debugfs_sta.c
+++ b/net/mac80211/debugfs_sta.c
@@ -1328,7 +1328,7 @@ void ieee80211_sta_debugfs_remove(struct sta_info *sta)
 
 void ieee80211_link_sta_debugfs_add(struct link_sta_info *link_sta)
 {
-	if (WARN_ON(!link_sta->sta->debugfs_dir))
+	if (!link_sta->sta->debugfs_dir)
 		return;
 
 	/* For non-MLO, leave the files in the main directory. */
@@ -1379,7 +1379,7 @@ void ieee80211_link_sta_debugfs_remove(struct link_sta_info *link_sta)
 
 void ieee80211_link_sta_debugfs_drv_add(struct link_sta_info *link_sta)
 {
-	if (WARN_ON(!link_sta->debugfs_dir))
+	if (!link_sta->debugfs_dir)
 		return;
 
 	drv_link_sta_add_debugfs(link_sta->sta->local, link_sta->sta->sdata,
diff --git a/net/mac80211/driver-ops.c b/net/mac80211/driver-ops.c
index f810df400f6b3..573928efb4e9a 100644
--- a/net/mac80211/driver-ops.c
+++ b/net/mac80211/driver-ops.c
@@ -80,8 +80,9 @@ int drv_add_interface(struct ieee80211_local *local,
 		sdata->flags |= IEEE80211_SDATA_IN_DRIVER;
 
 		drv_vif_add_debugfs(local, sdata);
-		/* initially vif is not MLD */
-		ieee80211_link_debugfs_drv_add(&sdata->deflink);
+		/* initially vif is not MLD, but it can be on resume */
+		if (!sdata->vif.valid_links)
+			ieee80211_link_debugfs_drv_add(&sdata->deflink);
 	}
 
 	return 0;

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0

