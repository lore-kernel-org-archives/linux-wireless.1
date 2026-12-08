Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756263;
	b=l0NdB5IWb5U7qYB4uA4fed1nlhE7sVDVxcU4QxQO1atWMDs/L08kGfK0K3Q2MCR8K+Os
	 BRDTWmhAfIY57QVs6ByuKq4OA12k5PXoGb6QvHXb64sDK3uM7OpD/s5phfHNjAye9BbXH
	 pqV+xkdtIeYUitOqM1Gto4md4yI2xAGu7yjVVr582SzTBAlav3l0l1/EPeATwB6FGMFOa
	 fsl3WRA6bw9O/y+usZnsx8aQwc3cxywjmcH+cVj0lQ2y/zdBHxrPZkQLR8bdNDGAsBQxt
	 U2DrC5+ntXSfidzRatCh1y82Pr+vsGe/4rskcqf9jR5o7lk6OdHWRBkEpdBlvpVRGZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756263;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Session-Marker:
	 X-Session-ID:X-HE-Tag:X-HE-Meta;
	bh=fWzBmxF37Wpt8iZ3QK2SYYUJVX3d+YZc4Ve0ojHpC34=;
	b=EoLPS1t4VfCnkheongo/PsKKgohdIDKtvjc+lYlBa5nkGC2mlTQOC0qY2oNs9jmvHlTT
	 HZkZKeInk6m8W8/sUBy3x4YARQgQsLpkC0nq5U8P/K5I8Uj1CONMbwuWilZR8GmLhkJU4
	 651SgkvKivXHN/OYWZDKMLEOIDHOyQleMTk0YR+3gjnTs0CYwS50U2RCZMzxaQRCXcdM0
	 LKixBWBUK3CS0qep/2r5TjFxg8YFPEzelux3YiTg9KoTzHhIXvTowMBJbyl1msXXCqBMs
	 V33J6HfEC+BCeCJulZkqFnbap/wHieFVyuNJw+w/+ROgkd8FJsSpbGjG+hLyLXOjEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=joshschmelzle.com;
	spf=pass smtp.mailfrom=joshschmelzle.com;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4FB606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 18:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=joshschmelzle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joshschmelzle.com
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 14B75801F6;
	Tue,  8 Dec 2026 18:57:41 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: josh@joshschmelzle.com) by omf05.hostedemail.com (Postfix) with ESMTPA id 9CB522000E;
	Tue,  8 Dec 2026 18:57:39 +0000 (UTC)
From: Josh Schmelzle <josh@joshschmelzle.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	Josh Schmelzle <josh@joshschmelzle.com>
Subject: [PATCH wireless] wifi: mac80211: clear the chanreq when the interface type changes
Date: Tue,  8 Dec 2026 13:56:46 -0500
Message-ID: <20261208185646.3674775-1-josh@joshschmelzle.com>
X-Mailer: git-send-email 2.47.3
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 9CB522000E
X-Stat-Signature: ftn5yw8ofeiw7uutwn9bb7czibocbnd3
X-Session-Marker: 6A6F7368406A6F73687363686D656C7A6C652E636F6D
X-Session-ID: U2FsdGVkX1+2FliRlRPA/Eyd0utqqIys2uaXWfyhLpA=
X-HE-Tag: 1796756259-412790
X-HE-Meta: U2FsdGVkX1+Co+5vfERWKtHoG7OG945RFzykNNTo3hxPT7OpVzgOlpgxCD3BYVdJ+FEj1FGQ00eSMGSJPkV4KSlzaz5aCSxnm4vng5wN9AiCKOmIVzmat6Ky+N6b73/aNfuIQLEu3e7Eph22J5IO5fc6BQyZTcJtEvNFhXTN02aUpZnli3sWE1/hLnpYZjxw8V0u6PXvt06ycRhLu8zs+UMpWocJZkiF2h9h9CYlaybMfCGWyX3mEoQQWi21uC1buoqRMjHeKN1r0LhgIoQLy2HNFrpdU4zTjSYX8SQIV2zZmqsPusI5dyu2n6Bgt1kVOs3nuGIbA7/T6pfXMIRh1o7gT/5rQdtmLloJx0u54SsRqexfVZSwTG+6BkxG5dYo

ieee80211_setup_sdata() clears the type-dependent unions on a type
change, but keeps vif.bss_conf.chanreq. A station, AP, mesh, IBSS or
OCB interface that becomes a monitor keeps the old operating channel
there. Without NO_VIRTUAL_MONITOR, setting the monitor channel never
overwrites the old value, because the channel goes on the virtual
monitor sdata. ieee80211_rx_monitor() then drops every frame that is
not on the old channel:

  iw dev wlan0 connect <ssid> 5180
  iw dev wlan0 disconnect
  ip link set wlan0 down
  iw dev wlan0 set type monitor
  ip link set wlan0 up
  iw dev wlan0 set freq 2437
  tcpdump -i wlan0    # 0 frames

Clear the chanreq in ieee80211_setup_sdata().

Fixes: f92e0cf19ae0 ("wifi: mac80211: filter on monitor interfaces based on configured channel")
Cc: stable@vger.kernel.org
Signed-off-by: Josh Schmelzle <josh@joshschmelzle.com>
---
Tested on 7.4-rc6. Frames on 2437 MHz in 8 s after the steps above,
two runs each:

                  without      with
  mt7921u         0, 0         969, 971
  mt76x2u         0, 0         1936, 1792
  BE200 (card 1)  0, 0         1035, 1010
  BE200 (card 2)  0, 0         1499, 1867
  ath12k          2169, 2511   2123, 2592

Also seen with mt7921u and mt76x2u on 6.13, 7.1, 7.3 and 7.4, and
with mt7921e and iwlwifi (BE200) on 7.1 and 7.4. ath12k sets
NO_VIRTUAL_MONITOR and is not affected.

commit 6d8a03e39262 ("wifi: mac80211: keep the monitor chanreq empty
without a channel") in wireless does not cover this case, because the
interface goes down as a station, not as a monitor. With that commit,
mt7921u and mt76x2u still got 0 frames.

 net/mac80211/iface.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 588f26611a10..694467b27fce 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -1969,6 +1969,8 @@ static void ieee80211_setup_sdata(struct ieee80211_sub_if_data *sdata,
 	sdata->control_port_no_preauth = false;
 	sdata->vif.cfg.idle = true;
 	sdata->vif.bss_conf.txpower = INT_MIN; /* unset */
+	memset(&sdata->vif.bss_conf.chanreq, 0,
+	       sizeof(sdata->vif.bss_conf.chanreq));
 
 	sdata->noack_map = 0;
 

base-commit: 2dcd468aff400f859d8e520e41814e7fd35e35aa
-- 
2.47.3

