Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967373;
	b=xxmSOUt9AgVU7s/JHjzre4Lgxnaewu+12e1p70Plg5dFEvYEuYjwcwtPxkRUmgiSYPYH
	 obmpNCR7y8b4bNHD1De/Vd5tVd2O2yhocy4lMe995yFtfFowxeBU3w22gUckeeJ77wEAQ
	 ekCrNU87KO4YpPx+JTiDQb56WeuwzVUd+CC6l1F55X+eUyVgSGuH48RdMPOhqJxIwj7wk
	 T5pAtHOQUWb/Oa1/yQKQ4JCe44WzNiUejv5VSpx8NgBujT7SRmaWkdpIgksugYDqngNni
	 wxveMpfepwYN3U3rWdEfQfVsd5tO8xWCcfNtxetsZOIfwUFwiESRxJtZMsHQqZFSm0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=;
	b=3jrWROIxTW5nh8VZM8XxBnbgMe8qGXBCM8HT9GKlzSLdTqejLS/EqCXmDQVcJxU5h3EV
	 /E0mftMY/V6YExeuACTKmK/RqWppWSCuil4nXLQeZWnw2Eou13Gp7HD2qRUCJN5n1EUen
	 HWsyNcIx5FD5FNqklSWZDRkyH/l4QmuGgR267ZvBjOCBmGre5R44UrWBZpNrfWuGAhkSv
	 muWPvxg83XlLrLC0TVLJkAykwZj8SdeA+d9VxEb3nRpjGpfNRWeP4Gw/PdHK6JhQCbioR
	 CkJROszTCSRt+0ITq5VsPXGjb3tbdXKWQcbahtAUh2PdP0Sdmk/xVZw5NNElc6X/PcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sj4infbG;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79053606A333
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79053606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sj4infbG
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c599d98db65so155792566b.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967372; x=1798572172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=;
        b=sj4infbGXU76KRi64o6Hzh756agdEXCaj9g6roA9VoN/FlM2iXdsp2q3q/dKkpQ68y
         XlY1AF8bJXuv7VISLhKxNNz09sU5hu/RnDylBXssQ+OOvIsNCmM/SascBFoQEjACdM4Q
         VSI3S+u3Dadl7BEOsIinNPEA9HeKTvLCqc6cdB0bG0NofE5McLWuiD9yU2Nohlo8d0HV
         /P/JJWjDOVYFRk6tWI2/VYFeVV+xZ2r9k6exujjOMdMtKw8P9/hW27eqzOYtg59Z1iqK
         0WZHhmQ1Uo/IIVBXZ87TTpxcUSROi93p6otvGa/CidOewny4sfUKbQSrMbKSmgcv84Wc
         qZjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967372; x=1798572172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=;
        b=Z4MXu0/TcJH7sXrzyZDfHp2E15ZQ4ZoJrcz6hrO4p43RZj9sLCdwpBoSr2G2iDcQkv
         fkQ62SwWm/Yw47a0NutF1W/lhQnvivAaWauvUlS5R93JLhmX0EktU0X0DhGZ1GuyiKLg
         SSgsmeUUFBJJnNeDYtBeUJcRqQclnv9m/dBPi7R5Ff1lhGhzORGm712xXgcUrNeCG3qd
         ajLCvVAGZ9eUE8L12AnU4iUgV9dNiaOdYQUXO/WgKy1BC8Y9gjaqNvQmlpUH9q0ljJRw
         0bX4CLvOiJAn40dpQd8kqYiYkeOS5atORt6bUZvAx4WkmLLrd3fabc7YrJXpvbdUpOC+
         sTnw==
X-Gm-Message-State: AB4q+uHv6DVLDZNQ9FCGqKZgHSi5Gu7VbpZko1mcnPPyXC1ry+Q50xHC
	/Em1TJhvXwmDwmz/qsIsOAXd0E7SVEXL6J4SszbxZW6HqE5xZZgu3vRx2XOUnBXQ5hcS6WY+yZk
	yxSjQHg==
X-Gm-Gg: AZFdTZeT5yh9K9Wu1pR3aaKLWdYX/IMm640TfpgEm09jows/lgmwTMne/yUJZq3/PDQ
	gx+Gq8SUl6X/I0wp10bydzUUxB01RbAN5H2oPbHmCmbMzKfwLl1gOP1/3vs3gclmcmu6vnog05m
	HiLI8JAxPv60/RyHpI5/Q8M42nmaZqQ3zPqRlZxiytbSNe4oCYKNRdVHFTu6kFRlbyG8+Rr3UTP
	n/gC7ppOGmJORrSwMxhuIzBsXavG/zX0Us/44G/fW8/zvfnPtvkhxZEyeA9fUcQyYF1mRg9cBh6
	XJGZ3mUwe1RkrtPCXF8UobhMI9XWwlahn4MudEkGMZfnu+3m9Gx1ALWwY+Qy28EW05/qIKnvF6c
	hYIyZogrR62zbHvX49eIGdHGO1wCVuFrrMftr1Q257y0fSgc0wbw4RBeTfRpsFvckRVo+C497XJ
	PGGX0LlaoEJn8vAUwp/cRY1oxQCeMgKMvQI+nLGJU7O8mywNpMDSLz46HcnEqnN1PtKsQi3VPxz
	JSssN1TpP5FuSCKeZBVqVsEFsZONetxGXp2U4xwnj14IhPB/CnLf8Qv9sQW4HwnaIrXTVM+Drdd
	1piEOJBLdyII+t4AStNg1ZRYS70Cyr5yi5q/kt4eJSLPNR1zw6exAED0dGfZFNjMqP+L1EI1i0z
	9g7DbP7ZacLOfJtof0U4byQycSL2cfQ8mjBaLgj9IqvoUqUG7UwcSdpUBF47dUKDgfFL2gAZCdl
	dWdenuJXvnW+9USAF0x3J7Y85YxVKhmTgZrHcM7VB9DXMifmmeGCsGTLYRajt/N5xv2cvDKPgMy
	01RQr5O14QNXbMOU3QSzYNlQSRxiFENcRD62thtRp5EFeuBWj/tM3CtuuTS/c0DNb8M4joFAh8b
	6WVQm4sXS352QsoqU8WVQ6m/I9i/U0g=
X-Received: by 2002:a17:907:7b83:b0:c55:5775:2705 with SMTP id a640c23a62f3a-c59ea9641fcmr221145466b.49.1797967371919;
        Tue, 22 Dec 2026 11:22:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm272828966b.50.2026.12.22.11.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 3/3] wifi: mac80211: let drivers look up the RX netdev of a station
Date: Tue, 22 Dec 2026 20:22:45 +0100
Message-ID: <20261222192245.297995-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192245.297995-1-julius@bairaktaris.de>
References: <20261222192245.297995-1-julius@bairaktaris.de>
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

A driver that merges received TCP segments has to follow the GRO settings
of the netdev the frames end up on. For a station on an AP_VLAN that is
not the netdev of the vif, and only mac80211 knows it.

Add ieee80211_sta_rx_netdev().

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/net/mac80211.h | 13 +++++++++++++
 net/mac80211/rx.c      |  9 +++++++++
 2 files changed, 22 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..5fd59a9105aa4 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -5484,6 +5484,19 @@ void ieee80211_rx_napi(struct ieee80211_hw *hw,
 		       struct ieee80211_link_sta *link_sta,
 		       struct sk_buff *skb, struct napi_struct *napi);
 
+/**
+ * ieee80211_sta_rx_netdev - the netdev the 802.3 frames of a station reach
+ * @sta: the station
+ *
+ * This is the AP_VLAN interface of the station if it is on one. Drivers that
+ * merge received frames look up the GRO settings there.
+ *
+ * Must be called under RCU.
+ *
+ * Return: the netdev, or %NULL if frames of @sta cannot take the 802.3 path
+ */
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *sta);
+
 /**
  * ieee80211_rx - receive frame
  *
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 4ce44127e6f8a..c32f5c814757b 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5335,6 +5335,15 @@ static bool ieee80211_prepare_and_rx_handle(struct ieee80211_rx_data *rx,
 	return true;
 }
 
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *pubsta)
+{
+	struct sta_info *sta = container_of(pubsta, struct sta_info, sta);
+	struct ieee80211_fast_rx *fast_rx = rcu_dereference(sta->fast_rx);
+
+	return fast_rx ? fast_rx->dev : NULL;
+}
+EXPORT_SYMBOL(ieee80211_sta_rx_netdev);
+
 static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 				       struct ieee80211_link_sta *link_pubsta,
 				       struct sk_buff *skb,
-- 
2.53.0

