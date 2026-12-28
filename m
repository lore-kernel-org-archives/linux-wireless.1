Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494095;
	b=oUo4wAHzHUp72C0msZVxABm0hF4we9z6dtTnkEGW8SBlA5ogLH7TNQds1cELdblSkHwJ
	 7yL7rOA9hOmcSFBNfplZOPVZqbpf8hZXn3g0/X4dZeC9+xyfE1QmDb2UWB8WJb1n3G7a2
	 m9e2J9s4U0p5H2vfLfqDC4y24FhcIBCBWEBnMVB8hdwWeTFfTbLrLADXoTcq7yy9fQYkJ
	 IYNKLVq6PkcZc3k/Ug8y75WVSA72rj0jwJPIvl4JHG82nHlRMJLPcc7HE9Is2roKZTwJu
	 a7RW5vE6rK31ewakwGpFQecIN/0zfh8o7R+t63p2YSjajU9HyJ4Ee60An6DKZdVxsVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QB3AgfXd8Wre4Qk5XI3zEEywHA/83RITHOcOgOghTCI=;
	b=3q8LZSeFfkjl/7GW5owjKzFvEJunDhVBz3ngxuQQIIHqId5uRl20FgLHhTlrRf6iTtzO
	 mClD1LXQARQ5h2bL4QPAAyRfY5W6ffu/KzMIETZpHmm2XZwvl9E9Z1Qy4vzVbBFgXgUoT
	 tE1VLh2seg55SqH140pFLFVdjl5VdA/HAYse7H6l+nT6qD9gSjp90o4L3dSYAwpRLlj5/
	 LVaKnylceBEmGaLWk4DcdhXkRyEC7HxmqTbvwV6ACFaZYA/zrMo3A3vkluk25zZd6jvsz
	 70XuJaShNmfaly48bI0j12DS2m/KzFuDcNE1WqCRXdpZXcj2KlzNtJ/A4+3FFlAPd8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e46ATw4Y;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412ED606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e46ATw4Y
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92683777baeso14988416d6.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798494094; x=1799098894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QB3AgfXd8Wre4Qk5XI3zEEywHA/83RITHOcOgOghTCI=;
        b=e46ATw4Y0dbDhg4RjH6u0t5JzrFIN4cvEEq7EyogiknoQ9b9PrSr1KI2/qxycRNyoq
         a27A++mHkH7NCtqsFQjLg4lZunGdhIgYq0sRDsLPi2aMQsKZ74d+R9ryeoY1uN+yscrl
         XixtOsiBVPAyqt7medmQJdZKFZUOPLFwWI1OeJY8ojrOIHE2o9j9rmhX6DUUGM9wdftW
         eCZmnjEk/RPYZHVTOo3dFz9eG2ybsFWXMehqTbnO+msYzan72OsDcYL9yCiA7yzKBrnG
         PMBLQWDeX8NgMPwebNjjJVygMVE5RwhbjzFFeZT/lipKekbRsU/E90n8RVXUyTulfv7c
         twhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798494094; x=1799098894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QB3AgfXd8Wre4Qk5XI3zEEywHA/83RITHOcOgOghTCI=;
        b=nJ/Unq+qoVcGyFf9K7g7KzqTeueaS3rWEmVlFHZ2PU6iLL8sGzD3omG895sXpSaaP9
         FpftCzUag5fzfvTogDeivIMkLMwxl58RrJcFpcp4kZpSbJcMRRFP0SVQ2dILQ+BGsyOv
         XqQJiL9PkQ8WCcv3Vsi28IUvcQj0xzXmOGRmItiWYl+oKghr0qCfyqYO6gdguHBMbXct
         Nsxp6CaSkiamjvTAv7+vdmSthgfbjpmYvyGhMgoABnCfbTb/gXETvsegQmKgby0RMfXy
         W5U5KfCLs/3/QX/tsNSq+NnB499T6+4RI1qo/oj3AfNsvM+FKpN2T23vrvAyRss5fWTk
         M+Fw==
X-Forwarded-Encrypted: i=1; AL+hErGQqGvShmV7ZBpZ7g0gQ29xZ7pVA6DPxeJR7Po41aSzJI8jIsrfnZ1taLS8rke6lfuij7hVuODII6fG7XFVyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwGIn6qXM9LwCfVxlwSDeaxdWXDJotLFNJfLjcMeUlHPx3LjyJ
	sELlrJZ+KCb8qYGc7jRA/X5yEhogIwjHr4SM8IhyepMyY2nDR2a+aSTI
X-Gm-Gg: AZFdTZclleqIrqN7RNcN+IwrAH6YsA4Hfd/ZYJOdGaQJ+ATwy9SRpvQRkdBv+tgFFjb
	CndZuGPiBY0Q2yjC+vfooFp2Lj9anXgQupnnUVYyY54EqYxOgyPdi2J3DGmR4fpZreu9UzDCugq
	c+pkezbVUD7mPwZuz9dj5FfBQOB8hdxOuyw5oJUUjkT1Ym1wEeBYJmRpq2FtxrQpoOvcieLjy/r
	RmUXmMzAh5j6MSGgMh/ZGYkV0g+jN8wVLI3F85M42ZqKT9Cea/VcHhhdT//20W0wHd/qgOwsCy3
	6KY+ETHLGxmSvJAobn8gUz6UkKvwJjRfPs2KWC3sLRt6U36+BO0MWuse5yw+k+Y3RyccCxAyXHu
	0XDQIGGLJrtqKodx5auZmk0JVFed37U+rWwAz2Umzir+8UZgQSLmDW2nb3lBEV2Xws7qyrxu03r
	67toDIz00IFthuTEejdAHaELDuBh7nfhiOoXdchPo7yCSnAZd3MfCDTyKoAh9pceS54BRL+estI
	c7Vju6xc2dNMzRxwi4VumWDvnAgWNpJWwNbNME1cjYHEqkPUC74IV8yfVqJ1lpCC6OCMyvC3FJ4
	9M5xH54JEQ734hGq6ixTO623Eqo5nmbsQEwBVMYYY5vVgkU+BaNWlzXD+KtU2WKVnvHcGrnTbTc
	CwpKRh/JH
X-Received: by 2002:a05:6214:831c:20b0:924:ae4b:c2 with SMTP id 6a1803df08f44-924ae4b02c2mr263382116d6.28.1798494092735;
        Mon, 28 Dec 2026 13:41:32 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:44c7:5c10:112b:1cdc:d1a2:7b62])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm167560336d6.31.2026.12.28.13.41.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 13:41:32 -0800 (PST)
From: Christopher Hill <ch6574@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Christopher Hill <ch6574@gmail.com>,
	linux-wireless@vger.kernel.org,
	=?UTF-8?q?Miroslav=20R=C3=BDzek?= <miroslav.ryzek@gmail.com>
Subject: [PATCH wireless-next v3] wifi: mac80211: apply ap_isolate to AP_VLAN stations
Date: Mon, 28 Dec 2026 16:40:47 -0500
Message-ID: <20261228214056.37353-1-ch6574@gmail.com>
X-Mailer: git-send-email 2.98.0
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

ap_isolate is set via nl80211 SET_BSS, which is only accepted on AP and
P2P GO interfaces, so ieee80211_change_bss() sets
IEEE80211_SDATA_DONT_BRIDGE_PACKETS on the AP sdata only. AP_VLAN
interfaces never get it, but the intra-BSS forwarding decisions in
ieee80211_deliver_skb() and ieee80211_check_fast_rx() test the flag on
the station's own sdata, which is the AP_VLAN for stations assigned to a
VLAN (e.g. hostapd dynamic_vlan). As a result, mac80211 keeps forwarding
frames between stations of the same AP_VLAN although ap_isolate is
enabled, and client isolation is silently ineffective for them.

Copy the flag from the AP to an AP_VLAN when the AP_VLAN is opened, like
the control port settings, and apply a change of ap_isolate to the open
AP_VLANs of the AP as well. ieee80211_check_fast_rx_iface() already
re-evaluates the fast-rx state of the AP_VLAN stations afterwards. An
AP_VLAN that is not open takes the current value when it is opened.

Fixes: 7b7b5e56d7bd ("mac80211: implement ap isolation support")
Closes: https://lore.kernel.org/linux-wireless/20E87267-920A-4FD9-9443-050AE7676E45@gmail.com/
Signed-off-by: Christopher Hill <ch6574@gmail.com>
---
Changes in v3:
 - Rebased on wireless-next (9074143fb6); no functional change. The
   copy in ieee80211_do_open() now sits before
   ieee80211_apvlan_link_setup(), which moved up in wireless-next.

Changes in v2:
 - Keep IEEE80211_SDATA_DONT_BRIDGE_PACKETS per interface and copy it to
   the AP_VLANs, instead of moving the setting to struct ieee80211_if_ap
   and reading it via sdata->bss. The debugfs "flags" file keeps showing
   the isolation bit, now on AP_VLAN interfaces too. No change for
   userspace.
 - Dropped Miroslav's Tested-by from v1, as the code changed.
 - More idiomatic code style.

v2: https://lore.kernel.org/linux-wireless/20261202140941.16134-1-ch6574@gmail.com/
v1: https://lore.kernel.org/linux-wireless/20261107035220.50480-1-ch6574@gmail.com/
v1 RESEND: https://lore.kernel.org/linux-wireless/20261120235359.3424212-1-miroslav.ryzek@gmail.com/

Tested with v2 (same code) on a Linksys E8450 (MT7622 + MT7915E, mt76),
OpenWrt 25.12.6 with mac80211 from backports 6.18.55, hostapd
dynamic_vlan=2 with VLANs from wpa_psk_file, four AP_VLANs per radio,
hairpin off on the AP_VLAN bridge ports, two stations on the same radio
and AP_VLAN:

- ap_isolate=0, with and without multicast_to_unicast=1: debugfs flags
  AP 0x20, AP_VLANs 0x1; the stations reach each other.
- ap_isolate=1 on both radios: AP 0x28, all AP_VLANs 0x9 (before: 0x1);
  no unicast or multicast replies between the stations, wired hosts
  still reachable.
- ap_isolate changed at runtime on one radio (hostapd_cli SET ap_isolate
  and UPDATE_BEACON) with the stations associated: that radio's AP_VLANs
  followed (0x9 -> 0x1) and the stations reached each other again; the
  other radio's AP_VLANs stayed at 0x9.
- No warnings in dmesg.

v3 build-tested only, on wireless-next/main (9074143fb6) with W=1
(partial build of net/mac80211): cfg.c and iface.c compile without
warnings.

Not tested: the copy in ieee80211_do_open() on its own (an AP_VLAN
opened after ap_isolate was set), mac80211_hwsim, lockdep, 4-addr
AP_VLANs, MLO.

 net/mac80211/cfg.c   | 10 ++++++++++
 net/mac80211/iface.c |  5 +++++
 2 files changed, 15 insertions(+)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9a7a392..9bee1fe 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -3682,10 +3682,20 @@ static int ieee80211_change_bss(struct wiphy *wiphy,
 	}
 
 	if (params->ap_isolate >= 0) {
+		struct ieee80211_sub_if_data *vlan;
+
 		if (params->ap_isolate)
 			sdata->flags |= IEEE80211_SDATA_DONT_BRIDGE_PACKETS;
 		else
 			sdata->flags &= ~IEEE80211_SDATA_DONT_BRIDGE_PACKETS;
+
+		list_for_each_entry(vlan, &sdata->u.ap.vlans, u.vlan.list) {
+			if (params->ap_isolate)
+				vlan->flags |= IEEE80211_SDATA_DONT_BRIDGE_PACKETS;
+			else
+				vlan->flags &= ~IEEE80211_SDATA_DONT_BRIDGE_PACKETS;
+		}
+
 		ieee80211_check_fast_rx_iface(sdata);
 	}
 
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 4c4f1f8..37ffdd7 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -1464,6 +1464,11 @@ int ieee80211_do_open(struct wireless_dev *wdev, bool coming_up)
 		       sizeof(sdata->vif.hw_queue));
 		sdata->vif.bss_conf.chanreq = master->vif.bss_conf.chanreq;
 
+		if (master->flags & IEEE80211_SDATA_DONT_BRIDGE_PACKETS)
+			sdata->flags |= IEEE80211_SDATA_DONT_BRIDGE_PACKETS;
+		else
+			sdata->flags &= ~IEEE80211_SDATA_DONT_BRIDGE_PACKETS;
+
 		res = ieee80211_apvlan_link_setup(sdata, master->vif.valid_links);
 		if (res)
 			goto err_stop;
-- 
2.50.1

