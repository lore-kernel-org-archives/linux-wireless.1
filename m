Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612483;
	b=CacICJCXERzfSxmobFsKGmc8Gcrx8U9UMWS077Xz2NhyDQFoMDOY0o3VTrQxZvOsbIIh
	 T6t+M4j7Uz1sVliTgCJsyWdx+NEjbuXANt1pPh6jXqyiASNQX8GOjBtqqrPgGJ3McI3M6
	 8yyYrlyRhjKC7+E9kst8haTYJuqs19F2zSFWtoPiHdg2XntL/7nYuULvDT0a3TG2Vnzki
	 OwwdNloa0jf3UNK3nVoY2i2YEahgGWivM84Q36E05HEb3fMDpZPzhakSw1IU3DwIEFHbx
	 R5iq1IR32AshB9We3j3FPg1HgNoOIzrkvxOELeGAOwhv4wIAvT5MLFMjKF86BAdkY5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9PeePptBveP3nn31lpXTiLBukCiGw/bEU5lgjqaA99I=;
	b=fdLONzYU4BBn69+CtWr42zGqXYfeIWMYq0z7xYvS4P7OoRmVZFAfGDXqlki10JP5+GWz
	 yV1tSasxJIJMTW3Y5aP0/aqTpIccYMUvhIOX6ZgeDthusaBEGmq/KcXFkYVZc03IprdCy
	 468di+zBeySaeriLKnf6j4LVIuefvVZEe0+z8vtWRpx/INd1FKLrr6IOVXJUh1MGGQWMC
	 J4dCG2bou6ZBmWKhjhOyc6cyRDIgrlO9XHmTxBq8cozYNi2wnKfAm3tSnApyPs1+U+/zM
	 IjxduuSbT4nd1ZhOx2V0EY4A5I+PKEreUDq/eQ+9S5FEfOISdwSHQtnBmBbWcyKAV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTLCDF1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F53D606A33C
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTLCDF1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0978B1F000DB;
	Fri, 18 Dec 2026 16:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612483;
	bh=9PeePptBveP3nn31lpXTiLBukCiGw/bEU5lgjqaA99I=;
	h=From:To:Cc:Subject:Date;
	b=OTLCDF1HYtGqZrVk80PrXUSy7Q3tj+icBaLoMueWL0jIFpRYMvtngsZvFQ4BzrA5l
	 yLVxbitYSL6vEDocK83+QpyI/I5T9+I7yG9tlWMwN7SeBdq3tVLLwQqsaFkszkuQcC
	 CikgKymgSLtHlcNVnqP8MI1tRgyCX0HOVwO4R4S8RnMPBUpHSchstW7P6S193LDsfA
	 5RgsXVAfqvD+7jgYobYp0JHPDnVF6UsTZeF4wkUC3tKVx8fbRFqWKOyZtq1G2NvU/8
	 kmkA80D66qNY5YCYaD6brMxmK0KoX6OyKrrWey00y/udwuPe0WoBHc485HpTjHZIbW
	 PzDDWzkUEbPVA==
From: Sasha Levin <sashal@kernel.org>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>
Subject: [PATCH] wifi: cw1200: fix conf_mutex self-deadlock on a failed join
Date: Fri, 18 Dec 2026 11:48:01 -0500
Message-ID: <20261218164801.3544278-1-sashal@kernel.org>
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

cw1200_join_complete_work() takes conf_mutex and calls
cw1200_join_complete(). When the firmware reports a failed join, that
calls cw1200_do_unjoin(), which takes conf_mutex again, so the cw1200_wq
worker deadlocks on itself and every later conf_mutex user hangs.

Move the body of cw1200_do_unjoin() into __cw1200_do_unjoin(), which
expects conf_mutex to be held, and call that from cw1200_join_complete().
cw1200_join_complete_cb() has already cancelled the join timeout before
it queued the work.

Found with slockdep.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/st/cw1200/sta.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 5d8eaa700779e..8d8159e2ea209 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -23,6 +23,7 @@
 #endif
 
 static void cw1200_do_join(struct cw1200_common *priv);
+static void __cw1200_do_unjoin(struct cw1200_common *priv);
 static void cw1200_do_unjoin(struct cw1200_common *priv);
 
 static int cw1200_upload_beacon(struct cw1200_common *priv);
@@ -1170,7 +1171,7 @@ static void cw1200_join_complete(struct cw1200_common *priv)
 	if (priv->join_complete_status) {
 		priv->join_status = CW1200_JOIN_STATUS_PASSIVE;
 		cw1200_update_listening(priv, priv->listening);
-		cw1200_do_unjoin(priv);
+		__cw1200_do_unjoin(priv);
 		ieee80211_connection_loss(priv->vif);
 	} else {
 		if (priv->mode == NL80211_IFTYPE_ADHOC)
@@ -1375,15 +1376,14 @@ void cw1200_join_timeout(struct work_struct *work)
 		wsm_unlock_tx(priv);
 }
 
-static void cw1200_do_unjoin(struct cw1200_common *priv)
+static void __cw1200_do_unjoin(struct cw1200_common *priv)
 {
 	struct wsm_reset reset = {
 		.reset_statistics = true,
 	};
 
-	cancel_delayed_work_sync(&priv->join_timeout);
+	lockdep_assert_held(&priv->conf_mutex);
 
-	mutex_lock(&priv->conf_mutex);
 	priv->join_pending = false;
 
 	if (atomic_read(&priv->scan.in_progress)) {
@@ -1391,16 +1391,16 @@ static void cw1200_do_unjoin(struct cw1200_common *priv)
 			wiphy_dbg(priv->hw->wiphy, "Delayed unjoin is already scheduled.\n");
 		else
 			priv->delayed_unjoin = true;
-		goto done;
+		return;
 	}
 
 	priv->delayed_link_loss = false;
 
 	if (!priv->join_status)
-		goto done;
+		return;
 
 	if (priv->join_status == CW1200_JOIN_STATUS_AP)
-		goto done;
+		return;
 
 	cancel_work_sync(&priv->update_filtering_work);
 	cancel_work_sync(&priv->set_beacon_wakeup_period_work);
@@ -1431,8 +1431,14 @@ static void cw1200_do_unjoin(struct cw1200_common *priv)
 	       sizeof(priv->firmware_ps_mode));
 
 	pr_debug("[STA] Unjoin completed.\n");
+}
 
-done:
+static void cw1200_do_unjoin(struct cw1200_common *priv)
+{
+	cancel_delayed_work_sync(&priv->join_timeout);
+
+	mutex_lock(&priv->conf_mutex);
+	__cw1200_do_unjoin(priv);
 	mutex_unlock(&priv->conf_mutex);
 }
 
-- 
2.53.0

