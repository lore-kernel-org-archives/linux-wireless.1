Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996006;
	b=gZFsoWoeS8QBnBLdPp3KtKeVty7p4efuydTq7//pv0ze7AJv0ULBvYyuEV/bC0JPVpU7
	 +4cB+YDtXmE+0ddKNWMsKsyhe/pmWPwPByIYgKs8w7s2/rcoT07uGwkcBrS8mF+mjmVYu
	 bRDd5TMUK5bu8D+1Y1ulPPAm5otCoH8UB/cW9e9H6OhQr90kcPMkZ1ixAXUvRdrzFwfH1
	 5x0UlD0y1U6qUghyo/Gb1cSM1k2Y9wzlxiDkKA74rTvn/WVVDkQyz8ON2HNUxKwVKLgzW
	 H6kfEljwX+Oks4POI4OWv8hRHlHp3ErX+++LOcsf1ksZs42aujkz5OhA2yDKertItgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996006;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xfzaN+Ww3WnVY+wmS/3bYCu7l+rZb+TwUSoblt6k5XM=;
	b=vHkdMXCKiTcAjftmQPXK/HRRDf8DJJuleZZVeE4qJItAzqBrOODV5KpNnQH/sh/CdRT7
	 fAQHH1hPl2YUb7DXmCydzJ11B60wQLzx27KAZfJBRi+RsFLFcoZimAJAdcoQ3JRef0owk
	 AowLx1UgzLKNn9B2wHH8nEaeY4DAl8DEA8Zy7GESx4R9VBW7phrE7ZIeKIqdLCZ9zo+OR
	 c4MDxTI6ZNkZ7R889yBDwUvkT/z8vz+fdNjNkCSHen8Pbl+VEejDZPEdYfAV3XIv+i19N
	 xwEesNpfpJTuvE62wlSAX1Dh47gRoEYbxnP/31DizNwr72bDyPXP4OHGTGm9qa1yDhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ldOnrhtG;
	arc=none smtp.remote-ip=91.218.175.152
Received: from mta0.migadu.com (out-152.mta0.migadu.com [91.218.175.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E86606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ldOnrhtG
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8Gvtsf+kRu1OuUqApG71YrV1BE7FF8SdaK5SpwSnUfc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797996003; v=1; x=1798600803;
 b=ldOnrhtGOyWQ/ablXbhny3MzAQ2KEG5dBP+Hg+S+d20jyvUQCr1kbCTuRL2IhufR3Hyuooux
 xT3W8sbwei/R+lJC+3NX15i3YkzLZAZuSsr6//Pp1aTHiEOy3YcRH+YTVzbiyB3Lf78P+9npCv0
 uAn73NhC0mXHYnEEX01QpBZ4=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3047bbefe79ff29d;
	Wed, 23 Dec 2026 03:20:03 +0000
X-Mizu-Trace-ID: 3047bbefe79ff29d
X-Migadu-Flow: FLOW_OUT
From: Chenguang Zhao <chenguang.zhao@linux.dev>
To: johannes@sipsolutions.net
Cc: greearb@candelatech.com,
	linux-wireless@vger.kernel.org,
	Chenguang Zhao <zhaochenguang@kylinos.cn>
Subject: [PATCH linux-wireless 2/2] wifi: mac80211: clear stale default key debugfs symlinks
Date: Wed, 23 Dec 2026 11:19:57 +0800
Message-Id: <20261223031957.368137-3-chenguang.zhao@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223031957.368137-1-chenguang.zhao@linux.dev>
References: <20261223031957.368137-1-chenguang.zhao@linux.dev>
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

From: Chenguang Zhao <zhaochenguang@kylinos.cn>

debugfs reset removes the netdev directory while the default key
symlinks still point at the removed dentries. ieee80211_stop_ap()
then calls ieee80211_debugfs_key_update_default() from
ieee80211_remove_link_keys(), and down_write() faults on a NULL
inode.

Null those pointers before the recursive delete, and create the
symlinks again after the directory is rebuilt.

Signed-off-by: Chenguang Zhao <zhaochenguang@kylinos.cn>
---
 net/mac80211/debugfs_netdev.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/mac80211/debugfs_netdev.c b/net/mac80211/debugfs_netdev.c
index dc296f34c4a2..34b2c6942505 100644
--- a/net/mac80211/debugfs_netdev.c
+++ b/net/mac80211/debugfs_netdev.c
@@ -20,6 +20,7 @@
 #include "ieee80211_i.h"
 #include "rate.h"
 #include "debugfs.h"
+#include "debugfs_key.h"
 #include "debugfs_netdev.h"
 #include "driver-ops.h"
 
@@ -1050,6 +1051,15 @@ void ieee80211_debugfs_remove_netdev(struct ieee80211_sub_if_data *sdata)
 	rhashtable_walk_stop(&hti);
 	rhashtable_walk_exit(&hti);
 
+	/*
+	 * Default key symlinks are children of the same directory.
+	 * ieee80211_stop_ap() removes them after the stations are gone.
+	 */
+	sdata->debugfs.default_unicast_key = NULL;
+	sdata->debugfs.default_multicast_key = NULL;
+	sdata->debugfs.default_mgmt_key = NULL;
+	sdata->debugfs.default_beacon_key = NULL;
+
 	debugfs_remove_recursive(sdata->vif.debugfs_dir);
 	sdata->vif.debugfs_dir = NULL;
 	sdata->debugfs.subdir_stations = NULL;
@@ -1071,6 +1081,7 @@ void ieee80211_debugfs_recreate_netdev(struct ieee80211_sub_if_data *sdata,
 {
 	ieee80211_debugfs_remove_netdev(sdata);
 	ieee80211_debugfs_add_netdev(sdata, mld_vif);
+	ieee80211_debugfs_key_update_default(sdata);
 
 	if (sdata->flags & IEEE80211_SDATA_IN_DRIVER) {
 		drv_vif_add_debugfs(sdata->local, sdata);
-- 
2.25.1

