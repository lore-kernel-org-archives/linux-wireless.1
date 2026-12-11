Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953728;
	b=oGZX1kvlEmkpJLBJjsw8q6nJjmDWb8F5NTKKFt4TpIJe11yGYuuWbrzOk0hKENRTPFlL
	 svThkLcv2l+6dfLHldmcMD8GBTUZwigrQwCm0manAW+g5J45sUMxCf+ZDB8FkKNFEKfpw
	 QEir7X+1l0pEsOFRKacuOWKc9vEpPIvfvj/kI8RZ3e2fvL0l3DC6HzZd2Mf9GX7bA+bNa
	 76ib0SeoeE2gRinyC9z3Id2//AOf7CHdjR9Z+1Qap7klBRA/WNfloHmk/H+u3DH27ZNPp
	 fHq4WcLSFiX/FYqvHuoOyl+jM5ldfCw/guM9pfZeEp00g7jgPGQP2CaSmQfWpZGvcWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BwWocDWPCLxqguCtOGjehQ98WVwBcZi+PcuLstQQxdc=;
	b=HA6fQbnkI3GU8IZpNWMt7V2Aw0PrlO+GOBknsci8akH14mnjsOs1jkx/4bWeEVsdFEnO
	 ZYQl5wjDZzeZYU09UFaY095B9uVF2yw7LIMk7gF5qwnh4J6QShe55EPTC2HlV5fCCcs/H
	 Qc/YeZryCX0MfRqdS8RsF1TIGcmO8k4vHbn4exL3mwW7SStMjReyyNcpWibLSoO3o2muZ
	 G+7ZGtqm9JGA3/Xl8EEkd3t+3pTP3OZ7afhLIKaxLrHH6Fxk/pFe59R5SOv9I84eZgFKv
	 aJ2+Viy5Co2rtlKeEobBlQpdgXgQLMacwLtsEruNuGI98XfaMYcHG8GiTKErJL4BU0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yT2uPxM2;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BD9606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yT2uPxM2
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1225295c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953727; x=1797558527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BwWocDWPCLxqguCtOGjehQ98WVwBcZi+PcuLstQQxdc=;
        b=yT2uPxM2slGNTz5kWOoydknHUrHu5ekPkeos/Rd/Jto+r5L9GbMKKMJRTypymR4phB
         TS/9f1e5Pveh6fupzdY313OsYc/jXWz/Terur7kixZYCMHRo1FyMBit7pvki0RF9hdWZ
         QnvmZeAA8nMNU9sEaKUN4oa9ITfLTNPoQ/K0Jo7jKL6EsqknCZdQTnjI6ehe6RBy9vg7
         LounyCHm44qJ9LPILP61IR9shI9hfn46SEARv36JBQNUzPNei/gBEKlf7zA8uNhtHoG7
         SjGCnCgzgDS3IK7bIjUiS6hy24BivR7VB1PF576Py+G1MX5TZ/qyoGck3/J/OvlKB5a5
         mVQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953727; x=1797558527;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwWocDWPCLxqguCtOGjehQ98WVwBcZi+PcuLstQQxdc=;
        b=0zhMql881005sCComsYHQwG45NTace9exhriTPqo1DkcriYmrlfmizmDDOwpoU/VM1
         10VtsCIw39G/UGwTGyS6Fk9l8YTBE2RQcZfBeBaOFLQyHFRvzGNIJSGW0AIriYXM6+18
         7Tw1LmommNGHsS7JHqgPT6LW3aCayA3y35onbH9r2GItKnvNAR8mF33RTNfXg2Be8isy
         2J8Kmq7lx6q4/779NLPXGKYZ32mi38sdkCdj878t3G3B8vMI+G+u6lDZaMbcOV+hdxfy
         g5p6lEUGIb5CxSiY+Fr4YdDjGDZwSEWykD2N1qbTRQ8J2qAt4vSgGFzNQLu3Kth5KveO
         ADAg==
X-Gm-Message-State: APuU4Z/31Fr33wEme1La+akpExq4TQihHIiVQwNMpSUWiLYqBNhAK37j
	V4JNI1he4S1LtqbS29dMXBR0wESt0yQ0kV+Tbm0d+dsDojNK+K8B5HiS
X-Gm-Gg: AZFdTZcV2hxFXDlv4B5teFBjJRbxUrXjpSItMKlEALpRfi5QcLfxK56vGfI6hvwCeMP
	yzHBXn5OjshAiXn8PWK49u5pQOLC1j1RAt1vNdfC++Q7CYWv5b3i3DP663dwieoSTqmrI7s6mHs
	b7Focaf6W14ydGPrsv7udBOI7VJh8VLlItWpfeA+YpC/ZxGY118AoVn6G3aK4ZoIQG9c0YbOtRa
	o68d7Sx8bO5Qomm8jqcjqVt78YnJ4QuXnO+wsARKgFli8eW50TgRRSXFAhiWyvJZKTT7xm907/W
	3Wq8hikT8blLHj/IBXiC5Whi1KQ1uQAPIUdHCxhp6NrWAELVoN1gdK6hzkvnLwNwjpLdSqNsh5q
	++NY3uHnzonBRVq/MqxxWilKfDMKZjMbqBOPDAu2TQ6x/U8nmJrdApqbq33iJyqsPsDX7phXUIK
	x0bCzmEquGVs8+A/joK6gZK3DO2MpMqqStBrr2D82VDyZGBDdZSofIZXGgbniJrIdEQjsfM4LmF
	OCcB5qDa9JauP8DduyKvHx33NQlhEjT0QtfTPdKf3XKoZxEVRhOSUT8nnOK+yMd1W272kqeqLvM
	c3OHUZv7EJbZpfnFgBwyTxfHuVPQiAexFhO049RVrEvvqAyIFXy73kXd3g==
X-Received: by 2002:a05:701b:2906:b0:1b5:3878:aa29 with SMTP id a92af1059eb24-1b614df0203mr956555c88.38.1796953726833;
        Thu, 10 Dec 2026 17:48:46 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm487271c88.1.2026.12.10.17.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:48:46 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Peter Chiu <chui-hao.chiu@mediatek.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: use sta.mlo when selecting ADDBA buffer size
Date: Thu, 10 Dec 2026 17:48:42 -0800
Message-ID: <20261211014842.2956264-1-yyh94306@gmail.com>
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

From: Peter Chiu <chui-hao.chiu@mediatek.com>

When a non-MLO HE station associates with an EHT MLD AP,
sta->sta.valid_links can be non-zero for the active link, causing
ieee80211_send_addba_with_timeout() to advertise an EHT-sized ADDBA
window that the HE station does not support.

Check sta->sta.mlo instead of sta->sta.valid_links when deciding whether
to use the full EHT/MLO aggregation window.

Fixes: 3979c8e6205b ("wifi: mac80211: aggregation: remove deflink accesses for MLO")
Cc: stable@vger.kernel.org
Signed-off-by: Peter Chiu <chui-hao.chiu@mediatek.com>
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 net/mac80211/agg-tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/agg-tx.c b/net/mac80211/agg-tx.c
index f3ecdd860..e94ca3640 100644
--- a/net/mac80211/agg-tx.c
+++ b/net/mac80211/agg-tx.c
@@ -463,7 +463,7 @@ static void ieee80211_send_addba_with_timeout(struct sta_info *sta,
 	sta->ampdu_mlme.addba_req_num[tid]++;
 	spin_unlock_bh(&sta->lock);
 
-	if (sta->sta.valid_links ||
+	if (sta->sta.mlo ||
 	    sta->sta.deflink.eht_cap.has_eht ||
 	    ieee80211_hw_check(&local->hw, STRICT)) {
 		buf_size = local->hw.max_tx_aggregation_subframes;
-- 
2.43.0

