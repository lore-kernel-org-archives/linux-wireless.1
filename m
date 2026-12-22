Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974809;
	b=wbOZMdyjmQ/kG+NQ7sRUyN9ojAiMYU6HyOOkJrpAvuEKuq11PiPpJEuKp1zHkGwsIDYa
	 G0XptbiAdJuQ62lDjuQG0TIeChQ3c9axl5HeGFjS+WEaJjr2cN8S66KG/9VO8t5bLPgfo
	 bS6GdHTb+ZTbzGNRGQEIDiEpqpKelnU+2F2dxrfzqP0huBw0kye6427yvisRe4BeN/ERx
	 Z1N/xRNfui9MxAxv9TASoNnZN84WsitADKWvGmFmBpDlSCeEFWuiKLouc//18TiPzP9wD
	 mZTWO0qfbWshsU14TbV9F1Ta87izZ7PcGQE2dPCxttReDsegpEwjtQkMDvq8ylaLf0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dNC0P94aaHbI2SsYTFEGVlNfa0PYMVIzKuBpE5BudKY=;
	b=AlEP0cT4VQAX5v9ctkf9gAS5z9T01aTJlrHH6DcQrBaTSmaJPMaCIZwA5ubGjHlXmJQo
	 GPPt7q+PGwhDF9LU0F9FsDM0O2C/n2XnqVmJSU/8e01Y5LjqrVCX8UxjR0lvoWUSYvVRK
	 HM4PW52WuFvBcHAtJrJrXxm2RKBVuYjGEHWGnuifSlMitrKh9YvGGRUMqZtR49zqgHFBm
	 zlPjUAAbdo5ZrRXURFCrnIX6kGDwaU1pAdCgjQ/PTonCWHmRclES3qpEwotGOQF/Zqiqt
	 SqYmNqfqE4YTuxRJL94/t5L+PejX+MTUnTDnMA8OWEDRCpx4qvZ6vwEqw654xxdUWbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FxyNag+/";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144EB606A333
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144EB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxyNag+/
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f13c94e364so332737f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974807; x=1798579607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dNC0P94aaHbI2SsYTFEGVlNfa0PYMVIzKuBpE5BudKY=;
        b=FxyNag+/ytro/zRSdkcKpMWB3JSlWoDhsupQvNMO7QsotIM3o4pWfhDEFm+HXiwvoM
         yi8/hbZp8T5WWmz2/Zx7EJm/ifsKeftOlHJf9l/CQ/SmU6MuoI8hk93JBldLMLCKwENG
         mSQ/h1pofQw8IEJfMgftU0Ua3esTLZv30s1/Z0Gr4burRyp8ZDoUD+AgCwHWUfz6lE4p
         zY4jHleOV4ICH45n0uySI/m1mXwUyxzmurN3dXOc0p4DVRxDpPj1YDwlM0ZbdsnpBbL6
         +gx49QrOi3f3+Y588VBBtRuS0UKidkNgnkfyhApYen4qEvGKrHbySy3M5pKlEhLGR0rH
         9yVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974807; x=1798579607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNC0P94aaHbI2SsYTFEGVlNfa0PYMVIzKuBpE5BudKY=;
        b=IypnPjbQoi8dT9l2DmSnINGvH3r6AymIdMjV/zYnOk5t0AT0QpsjWR0W5aSuWRBq+V
         9I/a7IvWsLCA3PDHhp91+CGtmCdUFSqjMLyj6FSbmzNV27QxCPhImKJkjSDdVN0IfREr
         M9Pd1jZfWm6dSbAGOOO2p7/ymmXlADFFzWQHBR6KoNz0sQM1JzqyIF46RS5m7OmzSIBB
         2Ds83WW4c+E5EZFpdqmoQsVc4UzKPEW4VMBN/KHkmut8aGqwtwZv6Hx2W2ezlSOKrCBN
         QY3Po1Nqw8lr0IMcMMn4qmkxVYK1H3AZTOYW9PCRVI73C81Wcz3k62Jeu/SgeIABGu7P
         ycPQ==
X-Gm-Message-State: AB4q+uGbCXWMt4v2ffypMWQ4aZDmN+LSerEKWw2OjDG7ZSPUAagWufs0
	P/+HGf/4b/Hbpbsxq+5eLmF7MgWhGPg9rJ2WXfy0UDokufLaEf61xtwl
X-Gm-Gg: AZFdTZfaj7AnIOGYrJsYn7LzYtFDkAlsTtUb+JexNGdtEuZJy646wZY1ALBv8AAsDNO
	QSVvYtmel7bY1PUZPydzVwCK6X82m4KjAAXZ68hdQQrCzO0277bo051oxRLxXa74eqlPSxNg2E7
	whielWEhOHbM9mUmJD2LGZRZTTW89hPV54Xidf3/atbDt3ZAxMgw+I1uBhpoqGLKvmnuSVJlVFl
	jn6SIIXg2zmpeXb6u/smIajpOHtLV27910gf9MouzLt3DUcoQOPc7LSNBEdEsFAUaIS2cyFnOks
	oDdnXa3u2vSsftAkpVTd32vzRRc4IG35I6PSihiDGL2lDDOCwb7gvh/DE7EKlbXaIrDh74noIgD
	ml3VX8ZkdretblILqWvZdfJDdFmd9Fbe+esinhO3HbgaW2l70PolcN0uMneK8oyHrcCN4Ikh+Mj
	0tPCg3tw5YDyJ5bUVlrky86UpiYT3pb6CvNoVFlZdy9+vFCGd/WMND0lW4KWxCK7WYZk+NpIJom
	crfaQ3wHDjW/vAwNJ+96DzyLf2tMrDF0Vu6mUYkTKMDqsnpvL7S9Q8r5xN6gYLD/CaHZ2iZ++TM
	yYDgtLNg5W83UNjK34zsSD0U9JO/btV+Ihd82+fB4JJhslkiWlzQHBII7Z9DDF0EAfLYdHV9cD+
	3Mx6bFOrBg7PlnpqbrZeTRSKoBNPyxelED080D27ciGN3pdH5ZVrUylonvd/xgYmZOfjYgqh12H
	nTBmVtMc6KTASu0j5g9l5aeTbkbCXzaCuEIxepPjxii6QAyR444K9KW4m7T5FIWU0r7rQKTg55R
	Wc=
X-Received: by 2002:a05:6000:2485:b0:4e9:36a7:f96a with SMTP id ffacd0b85a97d-4effb7712f8mr6684142f8f.4.1797974806800;
        Tue, 22 Dec 2026 13:26:46 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm25008278f8f.30.2026.12.22.13.26.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 13:26:46 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath6kl: report AP clients in get_station
Date: Tue, 22 Dec 2026 22:26:45 +0100
Message-ID: <20261222212645.3295-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ath6kl_get_station() only knows the BSSID of a station interface. For a
client of an AP it returns -ENOENT.

hostapd asks the driver about a client when its inactivity timer runs
out, after 300 seconds by default. It runs that timer unless the firmware
has the INACTIVITY_TIMEOUT capability. hostapd 2.12 takes -ENOENT for a
lost station and disconnects the client, even a busy one.

Report a client of a running AP as known, without statistics. No inactive
time is given, because hostapd would use it to poll an idle client.
Without probe_client that is a null data frame, which cfg80211 rejects,
and the client would be dropped.

A client that leaves is still removed by the disconnect event of the
firmware. One that vanishes without a word is now only removed when the
firmware reports it.

ath6kl_find_sta() takes a const address now, as get_station passes one.

Fixes: 6a7c9badab15 ("ath6kl: Add functionality for starting AP mode")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested on an AR6006 over USB with OpenWrt 25.12.6 (backports 6.18.55),
together with the AR6006 series that I sent earlier. A busy client was
disconnected at the limit before and stayed connected past it with this
patch.

This does not depend on the series below. They touch neighbouring lines in
core.h, so whichever lands second needs git am -3:
https://lore.kernel.org/r/20261222184941.63865-1-pepe.schlehofer@gmail.com

 drivers/net/wireless/ath/ath6kl/cfg80211.c | 15 +++++++++++++++
 drivers/net/wireless/ath/ath6kl/core.h     |  2 +-
 drivers/net/wireless/ath/ath6kl/main.c     |  2 +-
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.c b/drivers/net/wireless/ath/ath6kl/cfg80211.c
index c91560d55..f45ef79a2 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.c
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.c
@@ -1795,6 +1795,21 @@ static int ath6kl_get_station(struct wiphy *wiphy, struct wireless_dev *wdev,
 	int ret;
 	u8 mcs;
 
+	/*
+	 * The statistics of an AP client are not read here. Report a client
+	 * of a running AP without them, so user space does not take it for
+	 * a station that the driver has lost. No inactive time is given,
+	 * because user space has no way to poll a client of this driver
+	 * once that time is up. The station table belongs to the device,
+	 * as everywhere else in the driver.
+	 */
+	if (vif->nw_type == AP_NETWORK) {
+		if (!test_bit(CONNECTED, &vif->flags))
+			return -ENOENT;
+
+		return ath6kl_find_sta(vif, mac) ? 0 : -ENOENT;
+	}
+
 	if (memcmp(mac, vif->bssid, ETH_ALEN) != 0)
 		return -ENOENT;
 
diff --git a/drivers/net/wireless/ath/ath6kl/core.h b/drivers/net/wireless/ath/ath6kl/core.h
index a0b236eee..545cc74b4 100644
--- a/drivers/net/wireless/ath/ath6kl/core.h
+++ b/drivers/net/wireless/ath/ath6kl/core.h
@@ -929,7 +929,7 @@ struct htc_packet *ath6kl_alloc_amsdu_rxbuf(struct htc_target *target,
 void aggr_module_destroy(struct aggr_info *aggr_info);
 void aggr_reset_state(struct aggr_info_conn *aggr_conn);
 
-struct ath6kl_sta *ath6kl_find_sta(struct ath6kl_vif *vif, u8 *node_addr);
+struct ath6kl_sta *ath6kl_find_sta(struct ath6kl_vif *vif, const u8 *node_addr);
 struct ath6kl_sta *ath6kl_find_sta_by_aid(struct ath6kl *ar, u8 aid);
 
 void ath6kl_ready_event(void *devt, u8 *datap, u32 sw_ver, u32 abi_ver,
diff --git a/drivers/net/wireless/ath/ath6kl/main.c b/drivers/net/wireless/ath/ath6kl/main.c
index 9c023d7ce..21d4229dd 100644
--- a/drivers/net/wireless/ath/ath6kl/main.c
+++ b/drivers/net/wireless/ath/ath6kl/main.c
@@ -23,7 +23,7 @@
 #include "target.h"
 #include "debug.h"
 
-struct ath6kl_sta *ath6kl_find_sta(struct ath6kl_vif *vif, u8 *node_addr)
+struct ath6kl_sta *ath6kl_find_sta(struct ath6kl_vif *vif, const u8 *node_addr)
 {
 	struct ath6kl *ar = vif->ar;
 	struct ath6kl_sta *conn = NULL;

base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.54.0 (Apple Git-157)

