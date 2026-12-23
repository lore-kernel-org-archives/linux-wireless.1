Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996003;
	b=o2/KMfs5NsojrbEor22wtzNgffZA/nmTESQ/oV9NEnjtC/kw8lenV72IgFz9gz1ULxk4
	 Ds0nj4hdG+ceXaOsYj3ApVXSdRtN1TeeOmkv/C/Io6zhInK5G1uo+18Ej6fR+LnC7YYn+
	 42jCz+9zKlRtvAhQvgyAH0BuKrdNpo3+17qW4cQMOaAAx0beLoSicDZpdPXiZL9D/ONFZ
	 cdoGGXAFUova1DZdmLWSGB1mTFn6Aa5Q9khH6gq/fxkYvDg1hbcUBM15N+uMwMO6uHYhp
	 XSSRNz2dvIszdDMCrmR75LARgUAcxyPMzW0aQH0Pndo3fW+/n4sTAwvsCihOfhc/O8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996003;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VZCBzg4JOFNcBBfA51rnDRI15cZCuymp4IMzcilUwdg=;
	b=jAXP6D0vacw90eQCK3mViDvDEOX3qVzGpbNbzMjW2ZI8gwQlk+A6eKsnATAtKeuzsskz
	 uujpM5q+QRRzYdtJv/lD8a8fcBP2o7RMPhHD0FcJvTfk91v8nMnCrsR8IaY2ajiI67Nwb
	 MlYOX1LZkC6U6D/Ut3aewo1Y9de9G4adtItzoo29+vI1fTNXCQJMZN9UkdVMEc5/SouXf
	 Gsq7E2N2g2u1kNV7viVbWhhP8YV7LdKpljja9VMD0nafE5WGrV/c+oEnyWBry+7bcXY5S
	 CA0i5B0S5qpFPu0cq6f2vnSsNI9b0Xh7iYyM9MuhevFi0ZzLPXKbG1I8Dt7XZ0WNgMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JKPKbsci;
	arc=none smtp.remote-ip=91.218.175.150
Received: from mta0.migadu.com (out-150.mta0.migadu.com [91.218.175.150])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3305C606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3305C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JKPKbsci
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fFPXtvRV9br5XMDynwzH+43V62ofXrjS5jWR/YjGFSg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797996001; v=1; x=1798600801;
 b=JKPKbscid/gYVMzADAsjJl9wSkrvw5P1rj1Kjf+NDy8qFaSEIyBXq153ar1K3S4RwYVGQRRz
 4LpT4OujxTrYH7/Xuqpz7Y3gfGRNchSvEzq805CbftNXEdbMktyQPguryX5MEp/QnjGPxN3zj3B
 ongrMZRWB67dUbGnxGRWArrw=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 619d9b55606e8462;
	Wed, 23 Dec 2026 03:20:01 +0000
X-Mizu-Trace-ID: 619d9b55606e8462
X-Migadu-Flow: FLOW_OUT
From: Chenguang Zhao <chenguang.zhao@linux.dev>
To: johannes@sipsolutions.net
Cc: greearb@candelatech.com,
	linux-wireless@vger.kernel.org,
	Chenguang Zhao <zhaochenguang@kylinos.cn>
Subject: [PATCH linux-wireless 1/2] wifi: mac80211: Ensure sta debugfs is not double-freed.
Date: Wed, 23 Dec 2026 11:19:56 +0800
Message-Id: <20261223031957.368137-2-chenguang.zhao@linux.dev>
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

From: Ben Greear <greearb@candelatech.com>

I saw an instance where use-after-free was found when attempting to
delete sta's debugfs.  Add check to netdev debugfs free logic to ensure
any sta's that still exist have nulled out debugfs entries since
netdev is going to do a recursive debugfs delete.

Signed-off-by: Ben Greear <greearb@candelatech.com>
Signed-off-by: Chenguang Zhao <zhaochenguang@kylinos.cn>
---
 net/mac80211/debugfs_netdev.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/net/mac80211/debugfs_netdev.c b/net/mac80211/debugfs_netdev.c
index 81d18ab83543..dc296f34c4a2 100644
--- a/net/mac80211/debugfs_netdev.c
+++ b/net/mac80211/debugfs_netdev.c
@@ -1023,9 +1023,33 @@ static void ieee80211_debugfs_add_netdev(struct ieee80211_sub_if_data *sdata,
 
 void ieee80211_debugfs_remove_netdev(struct ieee80211_sub_if_data *sdata)
 {
+	struct rhashtable_iter hti;
+	struct sta_info *sta;
+
 	if (!sdata->vif.debugfs_dir)
 		return;
 
+	/* And, same for all stations.  See ieee80211_sta_debugfs_add where
+	 * they are added to the sdata->debugfs.subdir_stations directory
+	 */
+	rhashtable_walk_enter(&sdata->local->sta_hash.ht, &hti);
+	rhashtable_walk_start(&hti);
+
+	while ((sta = rhashtable_walk_next(&hti))) {
+		if (IS_ERR(sta)) {
+			if (PTR_ERR(sta) != -EAGAIN)
+				break;
+			continue;
+		}
+		if (sta->sdata != sdata)
+			continue;
+
+		sta->debugfs_dir = NULL;
+	}
+
+	rhashtable_walk_stop(&hti);
+	rhashtable_walk_exit(&hti);
+
 	debugfs_remove_recursive(sdata->vif.debugfs_dir);
 	sdata->vif.debugfs_dir = NULL;
 	sdata->debugfs.subdir_stations = NULL;
-- 
2.25.1

