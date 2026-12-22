Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965385;
	b=R0PyzhO1hhKw9zDQ8V0j3Bcg1dp5hP+Lh7R4KRVbswt1LpqHTH0oDRkFYtQAUxRGIPCL
	 Prc22P7IOjAThxxYKHFgeyLC9x7HsreLYhMF/gz7ROtoBw8QkIWGiIp6IofxgrC3wllit
	 zT/RAx59GDtYlf98wSMJ9WOeZx5lng0RbmwyqvZmOeLnm+Scyehe3jzr1J1dYZKvhQo+K
	 wbM7eBPkjAAPUJZT9QRaicXhB0bwAMsGfjOgx/lV96H8EzeS9N4tYzQVab2S1NW+aftiJ
	 IhTGjh+6Sbg8q38GxdS0btrDVQMzFsSZZAZOJ31JZncEIUZy9J7Y7KAu+9ngEdxbaCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CyMOaF1LToIqju43ZqWJyn19eqXNIhJ/GsxmZr0egFQ=;
	b=t0cUBBaplZ58au9bNXJKvrwj3xQcnVVNWRna8kNqXZ8sz/sHxCGc8PNwIX73HJsHxis2
	 EJpFAJBz05DbdOeJAOeX6xM+pRhGUU6vDm8BF/ebermEpTqYEZNEoXheqnfdXSXXp1Vib
	 24ajPo36O88/QvgPPRC/yaIqOYqpchYxpPC+pt4GNaHmy99SRzcoNX3NWR6prE20o4kVG
	 Kror6ZJfRTxWhzdoJrSO5L8xfRsYIU0Es/xrin3GAs0mMt9J7HV49Hdcn1K9iUmEIlFXr
	 2R0PskI2NZkZgyjxdsT+fvoHNv/7SLqICgBS+poaZdBSvUTxCneXPa6cH7uVTvb+n0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCaQxSTy;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68530606A688
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 18:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68530606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCaQxSTy
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so666244f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 10:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965384; x=1798570184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CyMOaF1LToIqju43ZqWJyn19eqXNIhJ/GsxmZr0egFQ=;
        b=BCaQxSTyHLJc2bZ6xIxbKdUknF8mIf/zW9S5WZtE05mqV52x607avRC8u/b9pblsIh
         +Dji3sH5loggREZ4cmg9axAA5MQeUTLIYcSQxLk9Xkvc9DAxyFPoa9ZssmennEb2luPd
         PfZx/zALHrphZJs2hXOqcKbsA7CMONVjjAkr8vCHGE3UtbKBvLuLkw/sNm8UE52T2ZeP
         Gb0lAsaa7ZxTW5ptQcbIVpQUozSgs40lgYvi6EpyQi+cyh0mk6AHdDgJdeZE04M7a+Mt
         e+JBf8G6i87dpTw++b4qStOvYFnOce9s7gdY27gXfuqKe4lcxl0Fw3mIFSarwXS7xOVM
         JhCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965384; x=1798570184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CyMOaF1LToIqju43ZqWJyn19eqXNIhJ/GsxmZr0egFQ=;
        b=K1GXV3t629etEM3sTofOMVeT8KxzR3E0ujva0oc+xWkhab0l8MiKl3sJIykh9xDmNN
         sekfXKR98fMHJYdm3QcIEOCn7ZlpaPoduwxkbbj4daiF1CCCJllgRuFhFS3WD7TCxrE8
         VkwGkdsji3LyrZyBBJdDYuSuV6c+zh01Tm+wGn8ih0OzmCCzo2bcCb3OSoxCLYm/MLJ/
         0g5SPOWw68oq1kC8eRbdvaUjmyG60CmTuMeU7RKqiNRIXsU/Ojp3JukSDTmcOFaXVMtM
         z0AFCDKJ8xjQJaHMIPaNeFFYmV4u1PJrbWe0voP18drfKyw2uur6MCc58byxbNSKXwBr
         Up0g==
X-Gm-Message-State: AB4q+uF9hudE0A8XAWCzfVd1IoSopoDApmWdqSSn0dbucUfsGh3boiSb
	WyQhBAQxZ3A0mxpUsCSq0+oyTA0S/GtYIukLB54OkFNFjFz57L1rT3zJ
X-Gm-Gg: AZFdTZczi59R4z9m5qx7N75xbnp0ZOeYJP5Rpp8ufnnDH1KRUkA/8cGISzehxGr43VE
	7tbY8o3TOMYiS7Gdh0gYObuQcV8QfYxord0ijdEis/ppGFVuWCZ17Z8zSL/BadyiZ81KBNWTiSC
	xfdwY5j2EmzUmZWcFsxyv+40h3wywvcC1fMU+6fiLiR3aZPPdUO8OOXtl848y2bXF8sr0sNohVB
	Pw0terThpY0oGWrPlEw0eK8ewcKBqbjQK0yygelncyJAb10MQjbUqYcWqF25F0bsx/vdoK50GJ9
	tapxWDw8F6j6/fFiv/YzW5+zsKGGPK/jDWoYHbbj4VziVkdsd81kqOyNXsih/zDlmagjjl+jFEF
	Bq7JG5pOQCQmPhqPTJ2jPm4TsoXuJ+FN1l5T7awRYFTHHyqZfLogLxDDx9XGan+Bq5QuMWdRxF2
	m+eBl7UPHFoT2yyk7hcatBZaoPaC0M3s+j0STg5Tpd7EcnMOWFOEXLqhYMSeGD6zMGCuGyCH3hP
	dYlTDfuM+ODM9nXcjZX7wGIXkx+BbkfsjosDRfqDgBq/8LjSQCkyo2rEIiC+g+J04a/wsZgbQv8
	QTH12ImDyWB5D6P627e8xYZZSk+4lvwdBdTu83JwmanDD1BKtG2x8gbjPGMZuSeZKi0T5PyYAgQ
	m4ApvWd8+G4KROBQR9AdfwIOAK+zhd7dU3/rin6CXZILrXhzly/D+1y1pURBxeUJljoJZ0uQ0FF
	QzBckhtfRoVMmF7oecXJegOi5naYXWv5m3Hj2++ICC6gGNvr2ARQ0xFtFeIKjyYcC3QOle11ovN
	8I=
X-Received: by 2002:a05:6000:470c:b0:4ed:d73d:654c with SMTP id ffacd0b85a97d-4effb7b54cemr5896589f8f.8.1797965383711;
        Tue, 22 Dec 2026 10:49:43 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm4686155f8f.4.2026.12.22.10.49.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:49:43 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable+noautosel@kernel.org
Subject: [PATCH ath-next 3/7] wifi: ath6kl: report the AP channel from a wiphy work
Date: Tue, 22 Dec 2026 19:49:37 +0100
Message-ID: <20261222184941.63865-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
References: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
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

The start event of an AP is handled in the receive path and takes the
wiphy mutex to report the channel. cfg80211 ops hold that mutex while they
wait for a WMI reply from the same path. If the event comes in during such
a wait, the reply is not handled until the wait times out.

Report the channel from a wiphy work, and only for an AP that is still
up. Drop a pending report when the AP starts again or the interface is
removed. The report now comes after the carrier is on and may come after
the first station event.

Also skip a frequency without a channel, check HT support on the band of
the channel, and drop the mode argument, which was always the same.

Fixes: 076fc8775daf ("wifi: cfg80211: remove wdev mutex")
Cc: <stable+noautosel@kernel.org> # part of a series, not tested alone
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/cfg80211.c | 94 +++++++++++++++++++---
 drivers/net/wireless/ath/ath6kl/cfg80211.h |  3 +-
 drivers/net/wireless/ath/ath6kl/core.h     |  5 ++
 drivers/net/wireless/ath/ath6kl/main.c     |  8 +-
 4 files changed, 92 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.c b/drivers/net/wireless/ath/ath6kl/cfg80211.c
index 9fe846329..b7391d130 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.c
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.c
@@ -1115,24 +1115,88 @@ void ath6kl_cfg80211_scan_complete_event(struct ath6kl_vif *vif, bool aborted)
 	vif->scan_req = NULL;
 }
 
-void ath6kl_cfg80211_ch_switch_notify(struct ath6kl_vif *vif, int freq,
-				      enum wmi_phy_mode mode)
+/*
+ * Tells cfg80211 the channel of the APs that the firmware has started. The
+ * work runs with the wiphy mutex held, and an interface is only unregistered
+ * with that mutex held, so an interface found on the list stays until the
+ * work is done with it.
+ */
+static void ath6kl_cfg80211_ch_switch_work(struct wiphy *wiphy,
+					   struct wiphy_work *work)
 {
+	struct ath6kl *ar = container_of(work, struct ath6kl, ch_switch_work);
+	struct ath6kl_vif *vif, *found;
+	struct ieee80211_channel *chan;
 	struct cfg80211_chan_def chandef;
+	u16 freq;
+	bool ht;
+	u8 idx;
+
+	for (idx = 0; idx < ATH6KL_VIF_MAX; idx++) {
+		found = NULL;
+
+		spin_lock_bh(&ar->list_lock);
+		freq = ar->ch_switch_freq[idx];
+		if (ar->ch_switch_pending & BIT(idx)) {
+			ar->ch_switch_pending &= ~BIT(idx);
+			list_for_each_entry(vif, &ar->vif_list, list) {
+				if (vif->fw_vif_idx == idx) {
+					found = vif;
+					break;
+				}
+			}
+		}
+		spin_unlock_bh(&ar->list_lock);
+
+		/* the AP can be stopped or the interface gone by now */
+		if (!found ||
+		    (found->wdev.iftype != NL80211_IFTYPE_AP &&
+		     found->wdev.iftype != NL80211_IFTYPE_P2P_GO) ||
+		    !test_bit(CONNECTED, &found->flags))
+			continue;
+
+		chan = ieee80211_get_channel(wiphy, freq);
+		if (!chan)
+			continue;
+
+		/* we actually don't know the phymode, default to HT20 */
+		ht = wiphy->bands[chan->band]->ht_cap.ht_supported;
+		cfg80211_chandef_create(&chandef, chan,
+					ht ? NL80211_CHAN_HT20 :
+					     NL80211_CHAN_NO_HT);
+
+		cfg80211_ch_switch_notify(found->ndev, &chandef, 0);
+	}
+}
+
+/*
+ * Called where the firmware events are handled, which must not wait for the
+ * wiphy mutex. So the notification is left to a wiphy work.
+ */
+void ath6kl_cfg80211_ch_switch_notify(struct ath6kl_vif *vif, u16 freq)
+{
+	struct ath6kl *ar = vif->ar;
 
 	ath6kl_dbg(ATH6KL_DBG_WLAN_CFG,
-		   "channel switch notify nw_type %d freq %d mode %d\n",
-		   vif->nw_type, freq, mode);
+		   "channel switch notify nw_type %d freq %u\n",
+		   vif->nw_type, freq);
+
+	spin_lock_bh(&ar->list_lock);
+	ar->ch_switch_freq[vif->fw_vif_idx] = freq;
+	ar->ch_switch_pending |= BIT(vif->fw_vif_idx);
+	spin_unlock_bh(&ar->list_lock);
 
-	cfg80211_chandef_create(&chandef,
-				ieee80211_get_channel(vif->ar->wiphy, freq),
-				(mode == WMI_11G_HT20 &&
-				 ath6kl_band_2ghz.ht_cap.ht_supported) ?
-					NL80211_CHAN_HT20 : NL80211_CHAN_NO_HT);
+	wiphy_work_queue(ar->wiphy, &ar->ch_switch_work);
+}
+
+/* Drops a channel report that is still pending for the interface. */
+static void ath6kl_cfg80211_ch_switch_cancel(struct ath6kl_vif *vif)
+{
+	struct ath6kl *ar = vif->ar;
 
-	wiphy_lock(vif->ar->wiphy);
-	cfg80211_ch_switch_notify(vif->ndev, &chandef, 0);
-	wiphy_unlock(vif->ar->wiphy);
+	spin_lock_bh(&ar->list_lock);
+	ar->ch_switch_pending &= ~BIT(vif->fw_vif_idx);
+	spin_unlock_bh(&ar->list_lock);
 }
 
 static int ath6kl_cfg80211_add_key(struct wiphy *wiphy, struct wireless_dev *wdev,
@@ -2970,6 +3034,8 @@ static int ath6kl_start_ap(struct wiphy *wiphy, struct net_device *dev,
 	}
 
 	memcpy(&vif->profile, &p, sizeof(p));
+	/* a report still pending from an earlier AP is not for this one */
+	ath6kl_cfg80211_ch_switch_cancel(vif);
 	res = ath6kl_wmi_ap_profile_commit(ar->wmi, vif->fw_vif_idx, &p);
 	if (res < 0)
 		return res;
@@ -3660,6 +3726,9 @@ void ath6kl_cfg80211_vif_cleanup(struct ath6kl_vif *vif)
 
 	aggr_module_destroy(vif->aggr_cntxt);
 
+	/* a pending channel report is not for the next user of the index */
+	ath6kl_cfg80211_ch_switch_cancel(vif);
+
 	ar->avail_idx_map |= BIT(vif->fw_vif_idx);
 
 	if (vif->nw_type == ADHOC_NETWORK)
@@ -4043,6 +4112,7 @@ struct ath6kl *ath6kl_cfg80211_create(void)
 
 	ar = wiphy_priv(wiphy);
 	ar->wiphy = wiphy;
+	wiphy_work_init(&ar->ch_switch_work, ath6kl_cfg80211_ch_switch_work);
 
 	return ar;
 }
diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.h b/drivers/net/wireless/ath/ath6kl/cfg80211.h
index 5aa57a763..ccd0be79e 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.h
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.h
@@ -28,8 +28,7 @@ struct wireless_dev *ath6kl_interface_add(struct ath6kl *ar, const char *name,
 					  unsigned char name_assign_type,
 					  enum nl80211_iftype type,
 					  u8 fw_vif_idx, u8 nw_type);
-void ath6kl_cfg80211_ch_switch_notify(struct ath6kl_vif *vif, int freq,
-				      enum wmi_phy_mode mode);
+void ath6kl_cfg80211_ch_switch_notify(struct ath6kl_vif *vif, u16 freq);
 void ath6kl_cfg80211_scan_complete_event(struct ath6kl_vif *vif, bool aborted);
 
 void ath6kl_cfg80211_connect_event(struct ath6kl_vif *vif, u16 channel,
diff --git a/drivers/net/wireless/ath/ath6kl/core.h b/drivers/net/wireless/ath/ath6kl/core.h
index a0b236eee..6351fe9b0 100644
--- a/drivers/net/wireless/ath/ath6kl/core.h
+++ b/drivers/net/wireless/ath/ath6kl/core.h
@@ -751,6 +751,11 @@ struct ath6kl {
 	u32 want_ch_switch;
 	u16 last_ch;
 
+	struct wiphy_work ch_switch_work;
+	/* AP starts that the channel work reports, under list_lock */
+	u8 ch_switch_pending;
+	u16 ch_switch_freq[ATH6KL_VIF_MAX];
+
 	/*
 	 * FIXME: protects access to mcastpsq but is actually useless as
 	 * all skbe_queue_*() functions provide serialisation themselves
diff --git a/drivers/net/wireless/ath/ath6kl/main.c b/drivers/net/wireless/ath/ath6kl/main.c
index 9c023d7ce..0f4c78838 100644
--- a/drivers/net/wireless/ath/ath6kl/main.c
+++ b/drivers/net/wireless/ath/ath6kl/main.c
@@ -411,13 +411,13 @@ void ath6kl_connect_ap_mode_bss(struct ath6kl_vif *vif, u16 channel)
 		break;
 	}
 
-	if (ar->last_ch != channel)
-		/* we actually don't know the phymode, default to HT20 */
-		ath6kl_cfg80211_ch_switch_notify(vif, channel, WMI_11G_HT20);
-
 	ath6kl_wmi_bssfilter_cmd(ar->wmi, vif->fw_vif_idx, NONE_BSS_FILTER, 0);
 	set_bit(CONNECTED, &vif->flags);
 	netif_carrier_on(vif->ndev);
+
+	/* after CONNECTED, which the channel work checks */
+	if (ar->last_ch != channel)
+		ath6kl_cfg80211_ch_switch_notify(vif, channel);
 }
 
 void ath6kl_connect_ap_mode_sta(struct ath6kl_vif *vif, u16 aid, u8 *mac_addr,
-- 
2.54.0 (Apple Git-157)

