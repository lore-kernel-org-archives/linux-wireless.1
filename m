Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008372;
	b=JketV87aXzLN/I9vrITjtbkkmIYYcFGjWnN4obkwreUnT5OsJAU6BG447M63arDHzgV7
	 d2sr0BygifTrkVNjx38+1tSI7i9IFiPg5uLkImE590KkbaxI9Mj5SBgNYWDTCjThvohD8
	 87lcMhdB4+77EJo9fIjq26NHr8rpS+A1TNGCa+UdIafk6n3qs9jyoVenjDCeh8EWdKlUj
	 K+pts77fd5b73xTPe4ypH1ABEumIhtw6fpe3ZLgEMkwArYbWjJCDWSM6DnsJgevMcw3Pr
	 nRp2FQUaC9jcsdnw7ltIcQE/r9c6omWV0OneKyM0OVrLgz3HRhArn8yD7wO0lDEfQ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GU5lxEVSeExF/2XRl9/65cuamDXu0IWg60RRLhsG2J8=;
	b=Nmu0NO1ViH/kWUHw3RjEGm9vH4m+LxpiOfEBMCEBgxAN4rL0SqvJ6v4EJ9/5HtjcMmJV
	 MnP04QNXTA6B4bn32RejJi8oxO0vGpDzBnxOCiqZh9t9wA34U9LfvkBy8UAFOeYLkzYmt
	 I6Yi9W/2AbRraxryR5yoGrlPzYchmjqSln2RMM/hHW65LveEhKQ5RiD5Sr7m37R3/tFyg
	 QFlscR6V1bza85ATxJSDS24QqIa/ojPIhdf076pOfv/MX30jTrK+F8NXo7mKyB6Xz2782
	 nzYhEkm/dp8lN8n+DxCjOlK+47PYoTFel8ARg0lenWA9B2ioHLXdipjgarm9rfi+R+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gPFvtJZx;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA93D606A334
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA93D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gPFvtJZx
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c59f8a10782so93926566b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008370; x=1798613170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GU5lxEVSeExF/2XRl9/65cuamDXu0IWg60RRLhsG2J8=;
        b=gPFvtJZxZXHCriltpGetOnR/9+EuoKTE7wA7lCqerPNAUovlyCJ2N1QDS7rstA0GrH
         KzutSzOhEiue/EbLWXza1Xyj+SF82//7QDeeZ3FWOD9GTNHs9BfcHnBd8Ge8FDQUb71E
         hQYEhlpRoEPLM7Sx1lZJyzrAg/6DDFPB16Rb6vOQtpKLBWWbY6td3yydKuZIgHmVcOY+
         Hawe2ecHTMdY6pmB+03DQsLrpXxv6Y1gAW2Astr4QBGyPE7fed93kHhZHybVpoPLLIwq
         YrVjlWJinnKH/y5ZDiGvwbLUc+XrBMn6PG5UT+LXbza32tOjRU4ub1VC5cx++2EhtKps
         shiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008370; x=1798613170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GU5lxEVSeExF/2XRl9/65cuamDXu0IWg60RRLhsG2J8=;
        b=XpFyHsf6RoWnVGi3t9U6rZV9eqQCTGRwLR1eHYGZY3fU3nrC9Ht78Uap6CYbNiYa1s
         gaChg+GBzwrnnzjRFuDmWWhyfQ/wUwiLKKjawqu0AfCh0Nlknml74e+dmCgYXpgn3NaP
         KJ2OGHN3C8g+dOqM1iDG0XzOz8mhuxOsKt3FWslUUSXStXx51+TeQmBNQrN7nac9WB++
         t8Y97qTSYuy0i58/GjNJozvtFZ8/4C9A2OBF7LRqUkPlI261VXOcPfwxYoYaPQ1t8snV
         PjBaSWRAGcWo4UjP/6sDNG9JyYQojbW1wyyu0+SOT3/xCVgy5y5gs42A9zBG2SSkuyjx
         ufNA==
X-Gm-Message-State: AB4q+uEncY6tNPjfjCYpM0Pg7BatauljE0g15ES+7lSFZtaL2j7WanEI
	e2y9AcGw/vLf6PcyXUiNfsP6x41HQBmuBeWJeY28zyNLXDrt1PIu3+qc/ExjYO9IOA==
X-Gm-Gg: AZFdTZd4vEb2xFGkON+ixu6HMHcpKQHtsif/TTxl0YPFnY4LW4+wiIHPJn8vyWoUVBO
	MTvDvgMGEGjyIWX8FINxqkzmDDyZuWDZ4eWlZZhurI4suP9RbyXC4qJKj+W7ddedOOo+Sor66k0
	O02eEUSpAcmAaNVCuCBOU/m+RF20kVPT5hprGOAHvTK2eymFpeJ6huX98wH78BJuRDxP/GQB7zd
	7xNgq4ma/5eVbmgd+Q7k+RIRt8rDeHFghu1oXv7UBXyBA+MA+QQ0eLkCne94X0SsFxu2CT8UDDp
	G8k87sSmozS4fE0fwsiD0NcntDr/tHZ4OYxYAy3Rj7y7ES76+8Bfh2reAYl5HKRezv9O9e90xS2
	rsluiuAXkkMLc0EqpX7xaouOeeTmiLOunYykepZLiOM2Sy3pwdHHuK9haFxg+pyGqjY0vSmxyLZ
	eqOsp7WAi/P7g9eE34HjeCGbm2SKz89/WszPysLNp3wQVu/8RTW4JnSqlDoTf5ROwYypTZTAfRO
	SprlG962CnKEB2sOsx/kv0BU8NuxzgIUG75Bhq3K9oQkR7fNS42aya1hyYjX8A4//t0TIz/44eg
	Ai/uwMhiN06Al6Uouw4LY5rUf4YYxoLYVLjslGDXfQihljpP+Upf+wwfTy1zTPXPMgbAKyVpWWj
	xY1hHlBfXDGGKVnSO+kU8ff0MotwbyJJX67m0mSri2Z3kIK1awj24MLqB4+yjTj5hOhdw66N8P1
	dcVna7gIE9UQKvERdi3CnW2YGr8JKMqgki0Tw60Akwg1ROD/zrg9t3HIrARdOPxdn4K71ALhAFJ
	YGse+Su1UCrcvA8kvjyhrTkWpu3D0nGual9Of1fIKnhBoCrlknzTIWSLfg62rOI73lkdC97shrD
	SGXGph3gCZScUxLSxFUyQTM8DTfhcADO/w==
X-Received: by 2002:a17:907:a0c9:b0:c56:c2ac:cd22 with SMTP id a640c23a62f3a-c59ea7f915cmr317284066b.26.1798008370500;
        Tue, 22 Dec 2026 22:46:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm303738766b.83.2026.12.22.22.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Alexander Wetzel <alexander@wetzel-home.de>
Subject: [PATCH wireless-next 1/4] wifi: mac80211: use the encap offload on AP_VLANs opened before the AP
Date: Wed, 23 Dec 2026 07:46:05 +0100
Message-ID: <77ef0bb8893b13472bef8ee8ebb42f966f5c5c32.1798007919.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007919.git.julius@bairaktaris.de>
References: <cover.1798007919.git.julius@bairaktaris.de>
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

ieee80211_do_open() selects the netdev ops for the encapsulation offload
of an AP_VLAN interface only while its AP is active. hostapd creates and
opens the interfaces of a vlan_file before it starts the AP, and
ieee80211_start_ap() then only sets their carrier. They keep the 802.11
transmit path, whatever the driver offloads, until they are closed and
opened again.

Select the ops when the AP starts as well.

Fixes: 6aea26ce5a4c ("mac80211: rework tx encapsulation offload API")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/cfg.c         | 4 +++-
 net/mac80211/ieee80211_i.h | 1 +
 net/mac80211/iface.c       | 2 +-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index ae01f87c3f7bb..1771be937af79 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -2001,8 +2001,10 @@ static int ieee80211_start_ap(struct wiphy *wiphy, struct net_device *dev,
 	if (ieee80211_num_beaconing_links(sdata) <= 1)
 		netif_carrier_on(dev);
 
-	list_for_each_entry(vlan, &sdata->u.ap.vlans, u.vlan.list)
+	list_for_each_entry(vlan, &sdata->u.ap.vlans, u.vlan.list) {
+		ieee80211_set_vif_encap_ops(vlan);
 		netif_carrier_on(vlan->dev);
+	}
 
 	return 0;
 
diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index a74b1e7117337..803cf9470630c 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -2281,6 +2281,7 @@ bool __ieee80211_recalc_txpower(struct ieee80211_link_data *link);
 void ieee80211_recalc_txpower(struct ieee80211_link_data *link,
 			      bool update_bss);
 void ieee80211_recalc_offload(struct ieee80211_local *local);
+void ieee80211_set_vif_encap_ops(struct ieee80211_sub_if_data *sdata);
 
 /* link handling */
 void ieee80211_link_setup(struct ieee80211_link_data *link);
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 7fe0aca2545bf..4b4cbdd38f8f2 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -1170,7 +1170,7 @@ static bool ieee80211_set_sdata_offload_flags(struct ieee80211_sub_if_data *sdat
 	return true;
 }
 
-static void ieee80211_set_vif_encap_ops(struct ieee80211_sub_if_data *sdata)
+void ieee80211_set_vif_encap_ops(struct ieee80211_sub_if_data *sdata)
 {
 	struct ieee80211_local *local = sdata->local;
 	struct ieee80211_sub_if_data *bss = sdata;
-- 
2.53.0

