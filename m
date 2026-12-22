Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967363;
	b=RLP1SsDFdVeLuN8FuEprdyfqS1AVJi7bbgIzSeNJOCKKA72P5Dl8SGLaihHNQFzbgco5
	 dIZm2Xiu2v1g3XyfrjNyx24jfXSU21Oitjf6SA5zxouYFYxPXWsuPH9dlmEIiWJ8+p/d0
	 wkD5z9QmYgj3jhX6nNlhybVnHG0NWhmvePJerczweHbQ7eP6QuB1U36feb4P4Ws2stRPr
	 WQAiW2qIvo9pk0mVmwfc3jQr6Y8pAyifxCii1F8tmUG2mSmZ+ISVPotfmiDItCkTjAoeP
	 HLuHkrtjvOyDj2XNF5xQ+IpTXgxiQf0ZYniI/fgnY2Js8Mm7dh9eK6jaemvtlCS+xbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=;
	b=iVhsT51Sc/Nh9xGHhwAialm4DbK4+7LX7px20dsTobHdNpl+YwPaSOcNeBhetup4Uwbo
	 0EdMdpwtbzl8Sd3M2gwjHCalfaraoJCCmmmb6/AFmATqo0nGSKM+gP9int3oltfixPwUa
	 M76JF7r/q26RXhjFNZkBrJd1I0X0BuDSGSTk1mJsQatepYOAwKsffq94txf1lwZt4Lc5H
	 p8uMKrRHo1CI/1kVhlZAR94qDx1LP538HlSVZnzZt4gif76sFMmlKE2hhLz2jbMUokFTr
	 mYos9tWQ1BrblGaqAR51Cp8kicdATZXoKUu6cLfBs8b9Xt4i4ghNSXPv/nxlpEL27iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yuJVb2wP;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACA4606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yuJVb2wP
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so1515250a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967361; x=1798572161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=;
        b=yuJVb2wP3MpK4udL1VZP4wTvdF7huCjeantPukGaW/uPeBNC6msvUy/gc1nsMHhnZ7
         4TW5QnSpcXjSMo6g2klroX4+UOKPDPGHIIdS0/6fiVUsqt0DjlVt3VJud5u5jfldXtmj
         E1ibz/YUpVf1feweYJ4MObV8jJ2bLyCm4EENNwXpe8AzUMNqv3o2Fc+tuN7zno382Kj2
         PVpl6ly3UOxgfwpFg3pHI1S8MvyEb6mqagQMliTo/PzbMeTGTze02micYzZZXLSC7cLp
         KfXtf+A7qnXXJmW1pr76mVIsrqCWaU9Db/FiPu719emtDh4z78N3OCZ0GBtvpqUedvyr
         AxDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967361; x=1798572161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=;
        b=lPDgNUQhBRxUCewLtDZEzBy/hqxMOj5W0Km9rBlucaz/ijnTtuY8HigDf1BpfXURyb
         zhA0hWidtSSmfKup5NUR2qt2XsOmBuEhdoybfRo3P2bpcun+ZpEuK0bj0VweFGT6i87H
         Y/HBfodPd0qq3PAw610cJiGSD3WOACzFR8/LNi2SoiqUAPiMfquyTTpY9A++U5RTbrZf
         13yMB921xV1w0ljIY4Wy/dbJZcO+Fij9e8p3ZIrXcg0HmeerU/xzZnWGpEeJ3f+bj1up
         kyfwQyWC+5M0hbr/wC6iNmeozwPCwWrZU35wOnlATWbqJsWr3R0uX0i24+LwlyeYDdxp
         mLlQ==
X-Gm-Message-State: AB4q+uFhn/PQyisYz2eMGW2qUUa9M0MwNQNo9Rt5Q4Zh46aQZN01P5CN
	sYhtuleJ0Lp4RiW6SFZRjlXVFU1LunRHKa0rt8fewgO4KYW//GCP3ZYG/fmlkaUGuYLhu1p3W6O
	R2zgPAw==
X-Gm-Gg: AZFdTZcu+kI36Zrfn60hq4ZJ7OejUijh6Er1OLEMeVfwzq3Fpl6XoTflFei4DpMNvCB
	IekwAy2WxbJ3/LZwr1wAtdyIPD2e0EGq30sE/sNztTvmE00NYvvyeFg9/N4uGieZP8MBpVngZjL
	RmB5NmqRh2YGNIZu9E1ArU4PLYPnjdlqE/GQhjvsxbIf09PbHYW9wQGDx+YlslmUxnobAqYGNEo
	07B9gFOmdx4NTk/FBs+9USG9DI+loWZUZY260Nrv7DwKrPPDWn7Apr2bLgf2lnyDV5WWAkCD2wR
	l6w3VxN0VEmEMq1CLvAslu2q9HDIqYMGasrRZWOgEMNHpptyiqGY0A5/qnrnbsE55+fnhxGEf1g
	S3p6ftsSfb91n0o/v6JV8Dcq8H2y0Dzuk8PFOt/t9RZ2pUyiat3O+Hv+Ci5f8+ifONcMI+YFlWW
	zqRguHyVhAs1RScgpbSjOpZKdXDoYa/ysFI3rlhlg6GXsY/IaCmiPn+ZLTwasu8TrHZPuDhrlsk
	2woQwWVf46ie7FkFG4wudmbWsi2XXQ6tnKhYkoRu3AauuQFU2dku1K7n6rcxZeDYWGq3lK7KBpQ
	m/VMLqX9rhtzbOAMPUO6a0ebhBjz+OCjNwgRa/LTqbknKU8YX5AhjsKtcti+u5ItSU7J8uPVXGM
	hUdzMWwPK/gC9Q1ISknyhEcbhbhWqG1ifcd579x8fAOYpbQ1vLran26zN8virxyu8zeGl9Mut4S
	2Sechm6ANDbNYHFK6ltNzA/F0V2brMg2JRdZWaW/CQEcasua2a5o4juTG0c6QJSusn9xP8sNvGA
	3a/DKV/l63bZscNfrfkQmwDMsijgF+03Kvrgfrois/trJtPEbEuqqvQL5DZB2aKqk8zY2VIcFts
	HwnIHdW1Z5Wr6306RTOeHhnvCDwAKsc=
X-Received: by 2002:a05:6402:3511:b0:6d3:d8b9:f92a with SMTP id 4fb4d7f45d1cf-6d3d8ba0130mr913722a12.37.1797967361352;
        Tue, 22 Dec 2026 11:22:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb3195fsm2894341a12.2.2026.12.22.11.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 3/3] wifi: mac80211: let drivers look up the RX netdev of a station
Date: Tue, 22 Dec 2026 20:22:35 +0100
Message-ID: <20261222192235.294999-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192235.294999-1-julius@bairaktaris.de>
References: <20261222192235.294999-1-julius@bairaktaris.de>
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

