Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316510;
	b=wF9dr3d/ehs26Q5i4XkxETyt+YbdYBnReRlBkvggrsJqyYmSwnnFnD13fbgOutij1hKX
	 Wp0dLFL8Rk9mQs/fMKMu6v5ifgMYM2cojSRXmLJ0N1irZ4HY8dQFn0bZqZzCy0+VGP4mw
	 FpRFwGNPHajNPooNQlzTb8ZvPaUrdDk15viAaa4ZhTwQYrT1uzmy5+UcIPxDDvv6QJxz8
	 6TFIoUtWwfSBaqkXCGde9c6BaMcxKFA0zJ96ua8Fta94fIvoZwDQRZuQ7BkDrwk6HB3S6
	 OrluqvzlJV+D/x1X61eC23A1tdod8ZLbowp73oHoWwVuWnEs4qybm+FRHkJsA5NA8IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=sSQcgMPTEe3WfEeu1+Nll2CFvX/WCLIkdZStI/FNg/0=;
	b=35imi9CWd5CiJnYi8q974cP7Et9hev6vazv58t34fK+iKr0SILmJgBdBHFgcdOrbDvIC
	 xL59PgTM9w7z62o/b9lOwj0wqQYFw8ImUL7iELNBrxqxjPUpGd1K/pM7ZrKLF/JcEFcFq
	 iM/iIty0bikYb2B71gHOw6tzoiFhdfhU+p8KZep1TTh0JMHRMc/1iY++Jkf20I7IgZAFo
	 QB4jOiBTIGBco6JaOmrmlanZb16jkmKCjJ2KMyX1QJzFirtzBlY1loDrASsV98/5TI7sl
	 8by4ny+ux2pCxPAPAQZ30cWPr060ICGJBVumu6n0jwyxjGIHa9V5duXzhZgn8g3ob5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jUubPhZ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBA9606A32D
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 16:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBA9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jUubPhZ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso175661145e9.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 08:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316508; x=1796921308; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sSQcgMPTEe3WfEeu1+Nll2CFvX/WCLIkdZStI/FNg/0=;
        b=0jUubPhZ2qLpSJzCZkHb0MD29C1sZj/zHsr21O4jO5XGhZkQfZcGfRti9KfAsoZgBS
         oR/o+l83fg4CD+y0i9tt2diuJFG/+jFV+5q4Y3j5ml+/vK3QUvfhMtKMQYIgmH0MT/1j
         KDUhZg82MhURJ0KM9bTe6MV7gKOg0VgqGV/B4xqwdWeqqxD7Dhfa8dyaR+l67b66kZmh
         ZHdrrlyt69k4kyaXYZXtE5Gtz0U6Yw2tgxiXcIMu1i9vP9G3sFHKbIvdjy375ihQJtVc
         ox6GXGnbFb6b//m0CgpksttqlHDwP8zkHHb2+w57Xh/ooDDgUzvG20gfSi852RWnfA6u
         uSVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316508; x=1796921308;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sSQcgMPTEe3WfEeu1+Nll2CFvX/WCLIkdZStI/FNg/0=;
        b=Fqw+2GqYaTyFpm+8LWAhIvDvkFXucwDkfVgU1EJ4BPmywqN1ssS0lI0X7FwRjhF+KQ
         mLoLta8FQ5dz4nH0remAcazyg7zSWfMY05YzMkLXwoSHvgmEGTzq/crch2U6I/CMmdyC
         ILlaum6vc65b2Ei8ik8h8Muse1KefW0d5yxMZevKCQlVkWEM6dP7NPE1mwYUCPWid4V+
         kCNg1x7GXmIEBb9BwdD7Wn6Nyv2Wo7+XDKNHTOi59tfW4loCZn17ZBtmOHdxKqYMavFv
         r7Py5jMY9PSnWTw46SsYDi9kYi0MOno5N+EqfRvPIWUqhosBRW/QB9SjdoOiUdvV1W6V
         3i9g==
X-Forwarded-Encrypted: i=1; AL+hErGlyxlzIHACTAe8K5HM41Y+TZHMb74aRVULgCBglenXj+FOhHZlh90Ss+hCR8TOLm/4fQ4m3/Mq2n2wWYShZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+NYWgCr62pot2LOUw/kN00vJoZ6md4tED7/oIcKa29MSF3y6ya
	++ifPt9mLWy2RZtGn5RZ/uIwcW5YQbDAKKqMvpover05IqyWvBSLLbJ2
X-Gm-Gg: AZFdTZe+RAoEUL60HwJ7GQMmx94aekhVhh6sVEKPiPG4HCSiLUwc1Wupf7isanTvmeR
	ZMTGpEEGWEb7T4ng+MrYSOx6cwt1o1MAttjj8ZYtneW90U+GsFGLkCBudNYcWky4d7xVgNJ6RFY
	c/splrY7+CsA/w4rbWfGllq7EgGX6N7kSh9Y7rY+ChNYSbmUqjtL83hSJPw7k8f23ocaFOKIFyt
	bMa5hcuTA9IFKIucE2D4UhwhaPpbez3xz3jvH7DaBX8dENyZcD5Yfkn2PWuvrH8E+ldDxCxvs9j
	wXMIHd7OwVGiUk8qx/YHbjYxEJZh0Pf1kWBDzdY6RLWs7PBHJjFsCs7pjA9biXYTQ4Of8b+dHSM
	v3a7nE4D8Rl8g7M1eUKfxb1YFFU5kTmhRebD2WqEwh4Ni1LMDJbuEMqog60XA2Y+emdWUxpvjlz
	C4yL9qS/VDEyAR3YIiehqmm8vSGImKLI2dz9vpH4+TZ/PPOitaVy7ZxbSLQsLfyrK1ToV6A7SVo
	KqXrrVu0eMDRQmy6pofx82cOWpW+12j8aDJwNV3ZCmVPagI6KwlScQ7f8rcGyBh3onKcDYMzkVa
	F/SoQEe9hChoItkRuO5bXnzay7fhbVxSjrUXWopC0NP+Zpp0zCkJ
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr856512715e9.13.1796316507584;
        Thu, 03 Dec 2026 08:48:27 -0800 (PST)
Received: from localhost ([94.53.77.213])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm98594315e9.5.2026.12.03.08.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:48:27 -0800 (PST)
From: Catalin Iacob <iacobcatalin@gmail.com>
Date: Thu, 03 Dec 2026 18:53:41 +0200
Subject: [PATCH REGRESSION] wifi: mac80211: also accept RX frames reported
 on channel center frequency
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMTQrCMBAG0KuEb92BJi2t5iriIk1m6ihUmfgHp
 XcXdfk2b0VlU66IboXxU6teF0TnG4d8SsvMpAXRIbRh8KHt6KWiNBmnS5qZRurJsqfSD9LtZM9
 lFDQON2PR9+89HP+uj+nM+f7NsG0fmrqx5nkAAAA=
X-Change-ID: 20261203-wifi-breakage-7-4-rc1-d46f38f9ed7f
To: Johannes Berg <johannes@sipsolutions.net>, 
 Benjamin Berg <benjamin.berg@intel.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, 
 regressions@lists.linux.dev, Catalin Iacob <iacobcatalin@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4185;
 i=iacobcatalin@gmail.com; h=from:subject:message-id;
 bh=DX7+oxrE+QGecxFRXmX51DXVR5Sp38sXclXnnsWtQvY=;
 b=owGbwMvMwCX261qtXAKXKjvjabUkhmzBeXM0fFe/kZw179UT1SrR8niXL699gkvidvsLlvxVt
 ErV3z+jo5SFQYyLQVZMkeXFuettG/acCbiXZNcCM4eVCWQIAxenAEyk+xYjw9QegRPzTPXXpObP
 VV1yO+jE2mbjAqekx8s8k48tm2x5eD3D/9RTGzY8uHtih/GL9afPPvpjfXzt6RmLgrdZ3BB7Oz1
 OYwEPAA==
X-Developer-Key: i=iacobcatalin@gmail.com; a=openpgp;
 fpr=F609BFABD84EB5C9DDDC37EDE89C6A3571CD0E33

Commit 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
intentionally made mac80211 more strict by checking the RX frame's
frequency when determining the link. However, it did not account for
drivers reporting the center frequency of the configured channel rather
than the primary channel frequency. Relax the check to also accept
configured channel center frequencies, including both centers for
80+80MHz channels.

Fixes: 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
Signed-off-by: Catalin Iacob <iacobcatalin@gmail.com>
---
Since 7.4-rc1 my wireless card doesn't work at all on a 5GHz access
point, not even ping to the default gateway. This is perfectly
reproducible at every boot since rc1, I just did not get the chance to
debug and report it so far. lspci identifies the card as:

 c0:00.0 Network controller: Realtek Semiconductor Co., Ltd. RTL8922AE 802.11be PCIe Wireless Network Ad

From code analysis I expect more drivers could be broken the same way
though it's dependent on channel frequencies which I guess explains why
this one is rare enough that it wasn't reported yet based on what I see
in the wireless tree and on lore.

I bisected the issue to 6d531b9af16e ("wifi: mac80211: rework RX packet
handling")

I don't know the code at all but, with some LLM help, I poked around,
added some debug prints and this one added to ieee80211_rx_valid_freq
when it would return falso best shows what's happening:

 pr_warn_ratelimited("wifihangdebug: mac80211: rejecting RX frame on %s: fc=%04x reported frequency %d MHz, expected primary %d MHz (channel %d), width %d MHz, center_freq1 %d MHz, center_freq2 %d MHz\n",
                     link->sdata->name, le16_to_cpu(hdr->frame_control),
                     freq, conf->def.chan->center_freq,
                     conf->def.chan->hw_value,
                     nl80211_chan_width_to_mhz(conf->def.width),
                     conf->def.center_freq1, conf->def.center_freq2);
prints:

 wifihangdebug: mac80211: rejecting RX frame on wlp192s0: fc=4208 reported frequency 5210 MHz, expected primary 5180 MHz (channel 36), width 80 MHz, center_freq1 5210 MHz, center_freq2 0 MHz

See the patch for what appears to me as a correct fix: drivers can
report both frequencies so both need to be accepted. In my tests this
works and fixes wifi for my card. But take the code and expecially the
commit message with grains of salt, I don't know the area to trust that
it's a proper fix explained with correct terminology.

#regzbot introduced: 6d531b9af16e
---
 net/mac80211/rx.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index f8cfd04c0c6c..2d8c160d84b0 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5346,6 +5346,14 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	dev_kfree_skb(skb);
 }
 
+static bool ieee80211_rx_freq_matches_chan(int freq,
+					   struct ieee80211_chanctx_conf *conf)
+{
+	return freq == conf->def.chan->center_freq ||
+	       freq == conf->def.center_freq1 ||
+	       (conf->def.center_freq2 && freq == conf->def.center_freq2);
+}
+
 static bool ieee80211_rx_valid_freq(int freq, struct ieee80211_link_data *link)
 {
 	struct ieee80211_chanctx_conf *conf;
@@ -5358,7 +5366,7 @@ static bool ieee80211_rx_valid_freq(int freq, struct ieee80211_link_data *link)
 	if (!conf || !conf->def.chan)
 		return false;
 
-	return freq == conf->def.chan->center_freq;
+	return ieee80211_rx_freq_matches_chan(freq, conf);
 }
 
 static struct ieee80211_link_data *
@@ -5374,7 +5382,7 @@ ieee80211_link_from_freq(struct ieee80211_sub_if_data *sdata, int freq)
 			if (!conf || !conf->def.chan)
 				continue;
 
-			if (freq == conf->def.chan->center_freq)
+			if (ieee80211_rx_freq_matches_chan(freq, conf))
 				return link;
 		}
 

---
base-commit: 2dcd468aff400f859d8e520e41814e7fd35e35aa
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless.git main
change-id: 20261203-wifi-breakage-7-4-rc1-d46f38f9ed7f

Best regards,
--  
Catalin Iacob <iacobcatalin@gmail.com>

