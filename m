Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244420;
	b=y6qL+98R58J3jiXMrJZwTtgTTLCqkl1oHX5/8hW+5xeWKzQyxRft8PM6caukc4veDeWg
	 QBmA/b6V+zwukvjeIs6OK1poiH1WWcigqFNAvUXQmu6LF37ao2UuZBcHANwVI0Dbm57wy
	 J7uZHMC8uBdqQKcEnqaDCsc+el3Yp+aodpXIFDwt8z4ExtYkLHOSeO8sHUFtc/kWsxB5h
	 XBU85OAuAzHiPOwFH3WFeD+OOMZqYWJLOpycwjyxnCqeSYAHpgLh2CSEZA7v9u4GnNvhz
	 ZIcx3zFVVhBirmp/Ea3iG5Kag9xMyzp2Dvz4OwN4N3g7YKgqrHNMtErQglc3SR/sHEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8f5sewmzkhZSQgJnEx3/IDhZveyJw2K+HfKD/DIubVM=;
	b=JEA70WSlMuGejJk5ZAMFf486q9sxhSydVwsptRS2NVrA+L/GTWrNeopd/CarBC2AKsJ2
	 KFCS9cKQhoEeAwDlRGoGuINGeNht55IjD+LAC2GGlLUV11vbzJrbOOrw+mNiXTntVze0t
	 U72BsxUnnxQsniB5NAyaDa3fvx7xn5AGMIVPdBX52MPRCGcLs2iYUhH1Bx04YVqGUXIPI
	 oASaz3U6CTb+IJ/68uHGkHcn+MQo6vLWuCqJIGIRODXXvNYlUNuLGYGlal5wawJwDOxia
	 sgnErD2aGnZ3r7gnrwQH4zU6OT3hN9FUA5l7FqAd302uTsmU95jePae17NrUk/dCFkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lknb7tOa;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E46606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 00:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lknb7tOa
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso5997425ad.0
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 16:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244419; x=1798849219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8f5sewmzkhZSQgJnEx3/IDhZveyJw2K+HfKD/DIubVM=;
        b=lknb7tOaTqsPfcFmfUQkmA8FSyKYqH/dTTxZvhz45kNYxOLOE5bnVPqzv57TYpSKX/
         o4bVPescm66dI686kKweXiemj9w3fcViDTK3BixpahALiq5QaGn0htUlpswo2NibjjX8
         44FuQe63jKXw71eiWdK7HlYMgjiwUTjSp8AIDQcLWU+dvivy1ps11OJLnIckmIz9ZqWy
         VgpX6UOnkOLanWfM1GyAwRDeczl5k0+ILTc8t1qw4HaVzZrbLDapHJ+XmTLC3bMY7PxI
         od4MUFsGSJzTkqh70kClkfHe+0V+NFKs6KB1fLhDb6cQ0gH893ClHutCLfJbfdwtjuy6
         KmvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244419; x=1798849219;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8f5sewmzkhZSQgJnEx3/IDhZveyJw2K+HfKD/DIubVM=;
        b=OQArxjXgei4hOHt8QnqORdakXmGcJ+zRmeSWC2/2BbyzmsY8GfQI/zG2mUMU4zFH88
         qO3QnPBF+rjPjG+V7W6xaomcgHH4ZI9k9126S1Xm5Tgz8fZvG5jyxjRd+nKHv1aANnWk
         M6B7Af3mZOEL7tXB+ByIcf0SMwtQSq3GaKwECE0QsSVtJfs4i+ri3OG3bS3YuZc7bVYt
         fhG7enyHR6Q7gWUppxwJwDhajLVP0LjtZc4rvLA04HL6w0jcAjQK2pXf/t5OMP09yVDE
         WQ3L45PyF+OqrBXtGVPT2/xnm6anQhon+X1u07VAo4RB2VnVaZSCUfklwHKLUuiXX/s7
         1hZQ==
X-Gm-Message-State: AB4q+uH7wnD+U+TBrli3wOMBlr7YrvAllC/1Nrntez0tt63SX5dLqMo3
	7otxhLNcUSf36syLIN85jy6MNpKgr8c+2aG7UsSitx+QgEJZT/TavHeW
X-Gm-Gg: AZFdTZft1hARcxhklCd0DDJ/oLfGpvF2vZW+klW168f1bXPNmRrMJA5RNcLbpZDBXbR
	44k/W/0DYd2M/ubi/i620HKx2bLm2VPwISxrLQuh1sUKWQIbjHFUfCL8Ke/Hj7BK/H3hqDSDgzt
	uu+6CIvwaiC8umyeXe8VSsJpRfExr5jJUUGWIL8T69c7LKPT1xWEZYV/uAW8aPRKJn3DXa3W/JK
	p22lYBkTnKIh5ZaXrB3diHwL1qaOEtGWPOhvdRcstfuJZtmFCvyI8hsag1RWSDWsYy/S+Sg5/Sp
	8pxAZZc7cKvwNPi+hurqANETnpv3bKxRvSwhgiADVFkyaGXjOr9FHTjztCjqj/3yoVS/PBFidq/
	e+WjiNBRUp31YTT02Yc9nUXZC6ZrkRRA9yYjwyr8iKjxjZ3pYFWFQEwamFj/5iGUAJjgvqKVKn4
	rVUK+tQJg9CSyWRBLiNz/bnNNZBCf14Fwx4MCnjvOOH8f8qqTbdCO0E1bscqt21k1m7ITbAWl/v
	PsmxBE7MdgUBXYgUVRyq/cBb+G1mUSTzcb23h57XCiMLsHLmBKs7FAm1x0DT58sSXwLMC1kZdG7
	yLFqNF4AkNFIksEEeGKehFmmhxLNS1VztAz0+fc/ZSo9VA26M6SpzpC2bgBgdfBWEuyxxPM1Abo
	=
X-Received: by 2002:a17:903:9cc:b0:2f4:f8ec:3501 with SMTP id d9443c01a7336-2f772372536mr137952465ad.53.1798244419077;
        Fri, 25 Dec 2026 16:20:19 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b6f4b66esm36264485ad.7.2026.12.25.16.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:20:18 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless] wifi: mac80211: do not complete association while interface is going down
Date: Sat, 26 Dec 2026 08:20:15 +0800
Message-ID: <20261226002015.3608893-1-zong.carry@gmail.com>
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

When a managed interface is brought down (e.g. via dev_close() /
__dev_close_many()), cfg80211's NETDEV_GOING_DOWN notifier sets
wdev->is_running = false, then calls cfg80211_leave() and
cfg80211_remove_links(), each under a separate wiphy mutex section.
The mutex is not held between the notifier and ndo_stop()
(ieee80211_stop() -> ieee80211_do_stop()).

If an association is still in progress (ifmgd->assoc_data != NULL,
wdev->connected == false), cfg80211_leave() -> cfg80211_mlme_down()
returns without disconnecting, and SDATA_STATE_RUNNING remains set until
ieee80211_do_stop() acquires the wiphy mutex.  In the unlocked window
between NETDEV_GOING_DOWN and ieee80211_do_stop(), ieee80211_iface_work()
can process a received Association Response via
ieee80211_rx_mgmt_assoc_resp(), call ieee80211_assoc_success(), insert
the AP station, assign link channel contexts, set sdata->vif.valid_links
and ifmgd->associated = true, and report the connection to cfg80211 even
though the interface is already going down.

When ieee80211_do_stop() runs immediately afterward, ieee80211_mgd_stop()
only tears down pending auth_data/assoc_data and assumes cfg80211_leave()
already disconnected any established association.  ieee80211_do_stop()
then hits (observed on v7.4-rc5+ with mac80211_hwsim and no out-of-tree
modules loaded):

  [   84.792393] w0: associate with 02:00:00:00:57:10 (try 1/3)
  [   84.792795] w0: RX AssocResp from 02:00:00:00:57:10 (capab=0x1 status=0 aid=1)
  [   84.792816] w0: [link 0] local address 9e:fc:36:42:da:87, AP link address 02:00:00:00:57:11 (assoc)
  [   84.792951] w0: associated
  [   84.799592] WARNING: net/mac80211/iface.c:538 at ieee80211_do_stop+0x25f0/0x2cb0, CPU#0: guestd/1933
  ...
  [   84.837593]  ieee80211_stop+0x1b2/0x210
  [   84.839261]  __dev_close_many+0x361/0x6c0
  ...
  [   84.894728] destroying interface with valid links 0x0001
  [   84.894737] WARNING: net/mac80211/iface.c:565 at ieee80211_do_stop+0x257f/0x2cb0, CPU#0: guestd/1933

and removes the interface from the driver while ifmgd->associated,
valid_links, and channel contexts remain active, triggering subsequent
driver-ops warnings (ieee80211_vif_cfg_change_notify,
drv_unassign_vif_chanctx, drv_change_vif_links),
_cfg80211_unregister_wdev warnings, and chanctx list corruption in
ieee80211_free_chanctx().

Since commit bf4911463318 ("wifi: cfg80211: track netdev running state
under wiphy mutex"), wdev_running() reflects NETDEV_GOING_DOWN under the
wiphy mutex.  Check wdev_running(&sdata->wdev) in
ieee80211_rx_mgmt_assoc_resp() and ignore the response when the
interface is no longer running, leaving the pending assoc_data to be
cleaned up by ieee80211_mgd_stop() in ieee80211_do_stop().

An earlier patch for the same race deauthenticated in
ieee80211_mgd_stop() instead [1].  Ignoring the response avoids setting
up the station, links, and channel contexts only to remove them again.

[1] https://lore.kernel.org/r/20261101201251.1106968-1-kernel@cubiculum.net

Fixes: 95de817b9034 ("cfg80211: stop tracking authenticated state")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/mac80211/mlme.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index b5efc6ccc..aee4c64cf 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -7240,7 +7240,7 @@ static void ieee80211_rx_mgmt_assoc_resp(struct ieee80211_sub_if_data *sdata,
 
 	lockdep_assert_wiphy(sdata->local->hw.wiphy);
 
-	if (!assoc_data)
+	if (!assoc_data || !wdev_running(&sdata->wdev))
 		return;
 
 	info.link_id = assoc_data->assoc_link_id;

base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
-- 
2.49.0

