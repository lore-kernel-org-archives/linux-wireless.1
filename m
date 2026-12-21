Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839118;
	b=2+mD5us0Hl5YQIUGhTV4B9JEq9uWqmgWwagHLyLgip9UOHUo6ONhqTqDr5VdEgPs/BEW
	 GrMgB077eZ3FoemRn+kgaDM2y5kFPI7js/Hsnojgq1hHk7yqV5G7Oltjhj67mNQO+4Fzv
	 /tTfZbO+iMj7hoMd6GxzgLD8VsfeqbRIHTy4HEKL+QP95077ncL6F+qkmO8kS2Uvq8lpw
	 zZTseLtGnm9NEGUhULwrTpRu4bAHq8wlNcPDQcwKvJAit95e1hN0UIk7uCBxNDMaHhP7o
	 68HyFtyZaLDoUHHyLarcsHlnn39BTVS3POsOQ1wDmWGGx9VGEWuQbbH7z6lsEK4YPPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VUeAwryLzoAe/HlLeVC2LPJfWuOnUV7XvOqQiI4GdEQ=;
	b=Cdm8iV2f5lSwCwf0eB1FPd4NWv8CoeQJxw/DQX/TpHN++JwEKULB6FOxxJO0T1xYNzC9
	 eCJY4WThHAmulGsRxpwBtOf3qBH/phZDVV7wjNoClH/R9nKf5LdtjB3bwFYX3lp7sqj9S
	 I070z8747wOKw0XPJ9iMb8K8UaBvUn1GfasoKb37mqqEVRKlYLjBv0gpaySTo4nL95wUZ
	 wHRHKg9nVhmwOI8CcXisVZGbU/l8gBckrT0PmQ7Ve78ekClokLwgfof1e/9g3V/2k3tA8
	 E7ch5JB83TnxoGDBK1SYLwL+FjKMTIMJJg0oPAxKrpROMrsltJq1ZZVPjKkB9o1IPlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YSHFcMTq;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F99606A68C
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 07:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F99606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YSHFcMTq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8a4f9e8dso1467035e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 23:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839117; x=1798443917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VUeAwryLzoAe/HlLeVC2LPJfWuOnUV7XvOqQiI4GdEQ=;
        b=YSHFcMTqFGTfdKy/oP3sGMU7c1oadBzUca1BrSiBwDMHMkzmpoAJt0m+kflW5yfYfV
         IVHaAPT00jXJwzTCiq9s1Mb4h+1CgaKhnTIB04YvNYFTXfVUeHT6tr+Q/qXQ0WAvAA7J
         C27j2FZWsf6/Y1SON9oA6NasYcdESEtZUQb/n8GsG/OtWlYe92bl/eWJI7UI7d+CF0Bu
         S/TJ7zFYZt5cPIEbPdN0Xa13VGxA2l3ehQcXrb5IJS51LDL2yoH5WDPI/Bmf65QLxa8p
         n8aAo7DvSjA2FrNifHgYTZizOaHZ0WtU3h41cjWZGQf2ijJAVBeIoExMbz18cnw+kqwu
         hWSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839117; x=1798443917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VUeAwryLzoAe/HlLeVC2LPJfWuOnUV7XvOqQiI4GdEQ=;
        b=HiMX5P1hfkRyda6dQ5cnvmm+kCb3zSSWxxUnmV5+HtD7fv7TrXed5SSiUAZnX3xFB6
         93nNKLr4KdgPcCvuhh7cEr6JcqbfxU7aKyXAJ+MT6kLSI+XtiJpDdfpI9rMUldOVgiXw
         nube0npEIW/6DziOjoLshUGIDH8Sy88jaUCLAoIAnNQj+6O7wSc1SimlWDnPvtFoaun7
         zPKaSP4AKnonvhz31c4ltZADuWOsBUweqFBSNif6yKROL+5KhEf7ghOPn4omUHcetA8F
         NJM7jbphX9Wubew+/PaCkHk8sp7tWxYcRO+h5GDOqKAAKZSvu6jN/LhFzcgBg8cusi9w
         uPSQ==
X-Forwarded-Encrypted: i=1; AL+hErE6aJx6KZ90IRdnqlf5jTEvyeossZKtfgrbS1uZxugmbFZBkpUUjbDPqGM5A7HW06rJICEocBC4ITRR581o8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2ud5k4H+8BwS+8o9K6pH9YYgzDxvIH9uk338tcz5LOu9SryFI
	gNDur9Oisw6idnMMCMMNR3DQkdC2uoJ7chtBt2M1/qxEJW119cNZnK/u
X-Gm-Gg: AZFdTZeT4x5jwi08p5BvRIv15e1Q7WU7RN8FKzgO9cN1scOcOWjc5jDV5AfOO7nfUnM
	FywKHlxA7XwFdlJ5QHLdDT3t3qPcfcpbFx++BHJC46V+LIE28FSigtFQ/1jdThUx9EyIlh9IsbM
	zzfO/Gkr6MExaNhMM8JrtoewYN7CCNJbX+dIcCsgeM8fFPhlip45aTDgj4aXh5DBjnZOgZB/7Ow
	5To8vt3KJCHHWUEEsJHOmeBp4yIaH0Vz3tifBTaqvF+M8himoxkC3nISh+59Y1ummm48NHp44oD
	l0eyqvzNsksnn+kcTHSzAL6F+cXLefBUOZdL0gUO75UsVMVrVhQKQwiHwcA8pd4JDVKCxGUbnBj
	XLdB0X7KMVlpTJk6W797FCcC6ghMaj2Q7qoVlgU7bwu8yrozEZXS0nz4JUcUl2+0gvbU5rfj47/
	0iupVgaerYoCMwb1MTGeBME6wSqIzIth9PKR1uioeJtQ813+/AgXuLmtgHd7UF0GJGCB5+Zmxkt
	vRZcNN/xdkph81rUqEZSWDTPjdjPo5M1y0sVyQZHTxL49aOSBbRxU939HvAuUeab2VoBvYWpPAH
	qF0cFW7F/6gb2TBigXNN2yBQ+xNlz7GeEaGdcmGnmjzd+P7hSbRucHOYJVTcEIBIXatgar19TCe
	4bhy+EkC6VAdgROtG/V/3s2g4K5R7I1XSrGK5D8N+TDpmf64Gq/HV+S4eLKnNXf3k6ZUeLCUjvw
	/yPNsZJTgTydgkmmtngYRQiMjHvHg+Qid7r+V9nHQWwjegTSHEI4dKxFljvZs0OL+HxFUDqXvEF
	9pABXbjf/aIxW6P7G9V
X-Received: by 2002:a05:600d:82c6:b0:4bd:bc2e:8baf with SMTP id 5b1f17b1804b1-4bdbc3dd068mr54666415e9.2.1797839116874;
        Sun, 20 Dec 2026 23:45:16 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:15 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 3/6] wifi: mwifiex: retry and time out an unanswered authentication
Date: Mon, 21 Dec 2026 16:45:06 +0900
Message-ID: <20261221074510.27297-4-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221074510.27297-1-antoine.pichot@gmail.com>
References: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

When a laptop returns to an access point it has just left, reconnecting
sometimes takes 5 seconds or more.

With host MLME the firmware sends an authentication frame once. When the
AP does not answer, the driver neither repeats it nor tells cfg80211, so
wpa_supplicant waits for its own timeout. This patch sends the frame up
to 3 times, 200 ms apart (1 s for SAE, all within the 2.4 s the firmware
listens on the channel), and reports cfg80211_auth_timeout() when the
firmware stops listening, as mac80211 does.

Tested on a PCIe 88W8897: returning to the AP just left after an upload
on a WPA2 network, the login failed in 9 of 19 tries before, 2 of 50
after. An unanswered SAE confirm is not answered on retry either, but
the timeout report cut the time offline from 8.2 s to about 5.5 s.

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Fixes: 36995892c271 ("wifi: mwifiex: add host mlme for client mode")
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 .../net/wireless/marvell/mwifiex/cfg80211.c   | 64 +++++++++++++++++++
 drivers/net/wireless/marvell/mwifiex/decl.h   |  7 ++
 drivers/net/wireless/marvell/mwifiex/main.h   |  5 ++
 .../net/wireless/marvell/mwifiex/sta_event.c  |  5 ++
 drivers/net/wireless/marvell/mwifiex/util.c   |  2 +
 5 files changed, 83 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index 61ef682a3fd0..de09876961fd 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -2181,6 +2181,53 @@ static int mwifiex_cfg80211_start_ap(struct wiphy *wiphy,
 	return -1;
 }
 
+/* The firmware sends an authentication frame only once */
+static void mwifiex_auth_retry_work(struct wiphy *wiphy,
+				    struct wiphy_work *work)
+{
+	struct mwifiex_private *priv =
+		container_of(work, struct mwifiex_private,
+			     auth_retry_work.work);
+	struct sk_buff *skb;
+
+	if (!priv->auth_waiting ||
+	    test_bit(MWIFIEX_SURPRISE_REMOVED, &priv->adapter->work_flags))
+		return;
+
+	/* The firmware does not listen on the channel any more */
+	if (!(priv->auth_flag & HOST_MLME_AUTH_PENDING)) {
+		priv->auth_waiting = false;
+		mwifiex_dbg(priv->adapter, MSG, "auth: timeout with %pM\n",
+			    priv->auth_bssid);
+		cfg80211_auth_timeout(priv->netdev, priv->auth_bssid);
+		return;
+	}
+
+	if (priv->auth_tries_left <= 0)
+		return;
+
+	skb = skb_copy(priv->auth_retry_skb, GFP_KERNEL);
+	if (!skb)
+		return;
+
+	mwifiex_dbg(priv->adapter, MSG, "auth: no answer, sending it again\n");
+	mwifiex_queue_tx_pkt(priv, skb);
+
+	if (--priv->auth_tries_left > 0)
+		wiphy_delayed_work_queue(wiphy, &priv->auth_retry_work,
+					 priv->auth_alg == WLAN_AUTH_SAE ?
+					 MWIFIEX_AUTH_TIMEOUT_SAE :
+					 MWIFIEX_AUTH_TIMEOUT);
+}
+
+static void mwifiex_stop_auth_retry(struct mwifiex_private *priv)
+{
+	wiphy_delayed_work_cancel(priv->wdev.wiphy, &priv->auth_retry_work);
+	priv->auth_waiting = false;
+	kfree_skb(priv->auth_retry_skb);
+	priv->auth_retry_skb = NULL;
+}
+
 /*
  * CFG802.11 operation handler for disconnection request.
  *
@@ -2196,6 +2243,8 @@ mwifiex_cfg80211_disconnect(struct wiphy *wiphy, struct net_device *dev,
 	if (!mwifiex_stop_bg_scan(priv))
 		cfg80211_sched_scan_stopped_locked(priv->wdev.wiphy, 0);
 
+	mwifiex_stop_auth_retry(priv);
+
 	if (mwifiex_deauthenticate(priv, NULL))
 		return -EFAULT;
 
@@ -3168,6 +3217,8 @@ struct wireless_dev *mwifiex_add_virtual_intf(struct wiphy *wiphy,
 	}
 
 	INIT_DELAYED_WORK(&priv->dfs_cac_work, mwifiex_dfs_cac_work_queue);
+	wiphy_delayed_work_init(&priv->auth_retry_work,
+				mwifiex_auth_retry_work);
 
 	priv->dfs_chan_sw_workqueue = alloc_workqueue("MWIFIEX_DFS_CHSW-%s",
 						      WQ_HIGHPRI | WQ_UNBOUND |
@@ -3237,6 +3288,8 @@ int mwifiex_del_virtual_intf(struct wiphy *wiphy, struct wireless_dev *wdev)
 	if (priv->sched_scanning)
 		priv->sched_scanning = false;
 
+	mwifiex_stop_auth_retry(priv);
+
 	mwifiex_stop_net_dev_queue(priv->netdev, adapter);
 
 	skb_queue_walk_safe(&priv->bypass_txq, skb, tmp) {
@@ -4446,6 +4499,17 @@ mwifiex_cfg80211_authenticate(struct wiphy *wiphy,
 	mwifiex_dbg(priv->adapter, MSG,
 		    "auth: send authentication to %pM\n", req->bss->bssid);
 
+	mwifiex_stop_auth_retry(priv);
+	priv->auth_retry_skb = skb_copy(skb, GFP_KERNEL);
+	priv->auth_tries_left =
+		priv->auth_retry_skb ? MWIFIEX_AUTH_MAX_TRIES - 1 : 0;
+	ether_addr_copy(priv->auth_bssid, req->bss->bssid);
+	priv->auth_waiting = true;
+	wiphy_delayed_work_queue(wiphy, &priv->auth_retry_work,
+				 auth_alg == WLAN_AUTH_SAE ?
+				 MWIFIEX_AUTH_TIMEOUT_SAE :
+				 MWIFIEX_AUTH_TIMEOUT);
+
 	mwifiex_queue_tx_pkt(priv, skb);
 
 	return 0;
diff --git a/drivers/net/wireless/marvell/mwifiex/decl.h b/drivers/net/wireless/marvell/mwifiex/decl.h
index 84603f1e7f6e..46e17b7f1e22 100644
--- a/drivers/net/wireless/marvell/mwifiex/decl.h
+++ b/drivers/net/wireless/marvell/mwifiex/decl.h
@@ -44,6 +44,13 @@
 #define MWIFIEX_AUTH_BODY_LEN     (AUTH_ALG_LEN + AUTH_TRANSACTION_LEN + \
 				   AUTH_STATUS_LEN)
 
+/* Like mac80211: 3 tries, 200 ms apart. An AP may need longer to answer an SAE
+ * frame, but all tries have to fit in AUTH_TX_DEFAULT_WAIT_TIME.
+ */
+#define MWIFIEX_AUTH_MAX_TRIES       3
+#define MWIFIEX_AUTH_TIMEOUT         (HZ / 5)
+#define MWIFIEX_AUTH_TIMEOUT_SAE     HZ
+
 #define HOST_MLME_AUTH_PENDING    BIT(0)
 #define HOST_MLME_AUTH_DONE       BIT(1)
 
diff --git a/drivers/net/wireless/marvell/mwifiex/main.h b/drivers/net/wireless/marvell/mwifiex/main.h
index a4255253402d..ce5eba776fe5 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.h
+++ b/drivers/net/wireless/marvell/mwifiex/main.h
@@ -527,6 +527,11 @@ struct mwifiex_private {
 	u8 bss_started;
 	u8 auth_flag;
 	u16 auth_alg;
+	struct wiphy_delayed_work auth_retry_work;
+	struct sk_buff *auth_retry_skb;
+	int auth_tries_left;
+	bool auth_waiting;
+	u8 auth_bssid[ETH_ALEN];
 	u8 frame_type;
 	u8 curr_addr[ETH_ALEN];
 	u8 media_connected;
diff --git a/drivers/net/wireless/marvell/mwifiex/sta_event.c b/drivers/net/wireless/marvell/mwifiex/sta_event.c
index ab9f5a97dfcb..022051fb4cfa 100644
--- a/drivers/net/wireless/marvell/mwifiex/sta_event.c
+++ b/drivers/net/wireless/marvell/mwifiex/sta_event.c
@@ -1006,6 +1006,11 @@ int mwifiex_process_sta_event(struct mwifiex_private *priv)
 		    (priv->auth_flag & HOST_MLME_AUTH_PENDING)) {
 			priv->auth_flag = 0;
 			priv->auth_alg = WLAN_AUTH_NONE;
+			/* No answer can arrive any more, report it */
+			if (priv->auth_waiting)
+				wiphy_delayed_work_queue(priv->wdev.wiphy,
+							 &priv->auth_retry_work,
+							 0);
 		} else {
 			cfg80211_remain_on_channel_expired(&priv->wdev,
 							   priv->roc_cfg.cookie,
diff --git a/drivers/net/wireless/marvell/mwifiex/util.c b/drivers/net/wireless/marvell/mwifiex/util.c
index b3258c281c0c..266b2e9d4e3f 100644
--- a/drivers/net/wireless/marvell/mwifiex/util.c
+++ b/drivers/net/wireless/marvell/mwifiex/util.c
@@ -484,6 +484,8 @@ mwifiex_process_mgmt_packet(struct mwifiex_private *priv,
 				return 0;
 			}
 
+			priv->auth_waiting = false;
+
 			mwifiex_dbg(priv->adapter, MSG,
 				    "auth: receive authentication from %pM\n",
 				    ieee_hdr->addr3);
-- 
2.56.1

