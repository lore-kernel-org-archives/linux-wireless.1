Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953733;
	b=ZgGHqGFxG0Iz9iyGAK/0hRGOXNFfltPWSO9PDQmQ6bu8BWfKR7sP5LKaYhAb4gaR/bLO
	 MKSNgVo9Lgar/XWDiu7aEFoSqo1aCTiwzHCjvmkJQMXSAAB24SbAO4G3XclbhZg0OXVID
	 5AykTSvdadTqIB6NcJsIQZBQFpDHQDJ3eP0t2+ru2lekOCZkt8sYUSyQqAf50q6zFZLzj
	 ynzdF0c1rSr4I6z3MtGw4OhfxrbTAfPvpswCWXch6graz5941RMCHUwLf4eKs5WveXTsl
	 urWiDJfHFdp9y8XH5AitRkvF09XRy2OCNrirrDt690k01hpXrL7VCBNgzBMQvhmJBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P1YBFHx59LxXaJdWsd0LkqKvqKifH2VVIdQpzXQUGa4=;
	b=tLF5uGRoVZYxg97l/WkL8H7l/FyyEcW4hBXXeaQWni/TSFzDEl/md1NCKgoc7t2wjBuq
	 +m30zKhtTA3Ucvtc6EoGMyAgiS6Hw1IfcTqRJ3P6+DLm0JUlzYcqFkY7/3tAsoyddZURr
	 a9AvWZ4s6+bbKI6G9yieBOE1x07o0lhX17gm+TWjBVh4AptMZG61ad5U+rq7Iw+5R/fwl
	 WosoKqqWuo2KNSe/9TMJGDSZGfW7a0A3P+TmUPKs6ZwAsuJZagrEraAGDY9HlUxYaD+us
	 Q2NvWgcJtkXdx5ykQS3jW9U7I7nyVLjHxEvYwgfniyBgpU9fcxD7A0FYkgDtkVtX4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DY5lWy2e;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F66A606A327
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F66A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DY5lWy2e
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-18818daa3e7so74834c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953732; x=1797558532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P1YBFHx59LxXaJdWsd0LkqKvqKifH2VVIdQpzXQUGa4=;
        b=DY5lWy2eYmc/esYg9XdUcEHqpvJ605RQdAS/c7ax2Yx/gtblnGwWOre7y1UbDQud3q
         4V0pxiI/97QDQlbI57GRKnv3Lda8RqmtpZhr0/HmPIiLpigFXnawca7c3CEUumGCOfK6
         Vaw2mwIQDGi6uZuLeA6n+v6LdVZ6xlGBPSYDIVmGjyUi1mq1s244SqXafNTFHoU/aCr1
         fVXmc9Y2wM7M5PntKiTvhkiuLAAL8P7RioJtQOcRCTUAOlUyE4VhWutJUffjF+K6glFe
         HEn699Gh+uuEWUi0b48jwQ35/LlkJ3A42GJSmwi58TtaXsZD9r28Smn6DAr7iNlPxCMu
         NUTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953732; x=1797558532;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P1YBFHx59LxXaJdWsd0LkqKvqKifH2VVIdQpzXQUGa4=;
        b=aUC48XvWXn4WogR7Nq9HnQQoFsRdJtx9+oq0iD+TcI5fF7Jq6InBJFT9RliNAv2BVF
         NYuR2zdQ90WMvPjVtjVE7N+OpYLIq7lhDrpWjQmBS7wNMtLFRna8gAiJMjBegMEtbG82
         ToFS0hpz2OQucJbxjDE5hc4LfXqGUvj4511EvSWNDqbm+l/uWJwoAj88XUrvhzn7MxBH
         MGzO73EGk0YtXFUyLSrcqkewi51fUP0rDg/1EEmoy1BOexi7Igk81eUPp0mGE3FZhCJ+
         /y797x05wqC3u0bhF7ZUK/xjK7bAENjv/2sH/yvRRT9yTowS+7D4QLvbvnB6daYIuMv1
         a0ww==
X-Gm-Message-State: AB4q+uFZ3i5Vq7CRoFS+pkAwyyg2bqSKGZbaFy1pR4OlQiECrrqvAVJv
	5LwwEMNFHRP/1Fn1tAPtYyOC5ItVL7Ckso1w0Li8fxRikMivg+X0yw6hzQ9tAQ==
X-Gm-Gg: AZFdTZd7QOS5pCaCFRHxRg6aDZwZ4f/ZV5ohkthT5GFVqt+IjgkHlusjpQjyJtl1l/M
	kunZFbM6bDMo7eJRf7FkAOVRtVNiz6lvPq2Q0vJEHBTzTpECX8puzP1qmUXPBY7F+0Mf5bs+hdO
	ufjsJ2CMnkKTzgGUW6yDwCPoUoIZJ7Ui/uw8GxsrzM5wxZkwe4de8xrL9hVDWrsVGfcaWOfDoCj
	31eM2W0xMGYf0uPos586s6ANNUKMQ9eGI9kOA7Trnp54RXpFitKFMaAL3Q74ZJy6tX/OzEXlRHw
	ItLsoznkisHAoCjaQED7rniv/xDGX/VswMsNtM8ksWhWGwG3iKxmgCjgwYW74KCeiBUwz7lLYIX
	CiXLtWCseAzwDvca60ss0w0QC0GVIruNiC85YAykHvNwVwvtOzliqVOHPIUiUa44paRfixUd406
	HUPmNQPovc6lCFISVJNWKTvYac9glOhRCJWQyssdhaHN4NMR4E3xCer5mbxl6i8JjPZs+qkIk9F
	RM9pPLXrGVuGE8GxG8WVFtXSB6qSO4J2F3fe/juN8l5CpzmDzhe0ZI9rTWuEW8bpCBxQQgxHa9/
	HEc9J7xLSDu/WY8V6McVOwU3vQ9SRNVUoNM6
X-Received: by 2002:a05:693c:63d6:b0:386:ab85:a011 with SMTP id 5a478bee46e88-389e7b09327mr100277eec.27.1796953731975;
        Thu, 10 Dec 2026 17:48:51 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77bd117sm463190eec.26.2026.12.10.17.48.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:48:51 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: validate retry limits before driver callbacks
Date: Thu, 10 Dec 2026 17:48:47 -0800
Message-ID: <20261211014847.2956428-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ieee80211_set_wiphy_params() invokes drv_set_frag_threshold(),
drv_set_coverage_class(), and drv_set_rts_threshold() before validating
wiphy->retry_short and wiphy->retry_long against IEEE80211_MAX_TX_RETRY.
A single SET_WIPHY request carrying both an RTS threshold and an
out-of-range retry limit can therefore reprogram driver and firmware
state and then return -EINVAL, causing cfg80211 to roll back its cached
thresholds while the driver retains the new value.

Validate retry_short and retry_long up front before invoking any driver
callbacks.

Fixes: 8bc83c24638b ("mac80211: support VHT rates in TX info")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 net/mac80211/cfg.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9608c07bc..493628632 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -3959,6 +3959,13 @@ static int ieee80211_set_wiphy_params(struct wiphy *wiphy, int radio_idx,
 	struct ieee80211_local *local = wiphy_priv(wiphy);
 	int err;
 
+	if ((changed & WIPHY_PARAM_RETRY_SHORT) &&
+	    wiphy->retry_short > IEEE80211_MAX_TX_RETRY)
+		return -EINVAL;
+	if ((changed & WIPHY_PARAM_RETRY_LONG) &&
+	    wiphy->retry_long > IEEE80211_MAX_TX_RETRY)
+		return -EINVAL;
+
 	if (changed & WIPHY_PARAM_FRAG_THRESHOLD) {
 		ieee80211_check_fast_xmit_all(local);
 
@@ -3999,16 +4006,10 @@ static int ieee80211_set_wiphy_params(struct wiphy *wiphy, int radio_idx,
 			return err;
 	}
 
-	if (changed & WIPHY_PARAM_RETRY_SHORT) {
-		if (wiphy->retry_short > IEEE80211_MAX_TX_RETRY)
-			return -EINVAL;
+	if (changed & WIPHY_PARAM_RETRY_SHORT)
 		local->hw.conf.short_frame_max_tx_count = wiphy->retry_short;
-	}
-	if (changed & WIPHY_PARAM_RETRY_LONG) {
-		if (wiphy->retry_long > IEEE80211_MAX_TX_RETRY)
-			return -EINVAL;
+	if (changed & WIPHY_PARAM_RETRY_LONG)
 		local->hw.conf.long_frame_max_tx_count = wiphy->retry_long;
-	}
 	if (changed &
 	    (WIPHY_PARAM_RETRY_SHORT | WIPHY_PARAM_RETRY_LONG))
 		ieee80211_hw_config(local, radio_idx,
-- 
2.43.0

