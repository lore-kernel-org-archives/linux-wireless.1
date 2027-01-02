Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798904024;
	b=WgiXw+f0p+RdjpoajWFB282bvAdQ/mH6h3yFj55qVo13h9nE1kWLxIqaywIrKaMefQXg
	 5uadHEvCubpJcBvR8fRQImOHC7ZxUurEfI0RWVyY95KJ++R3dGjOApcr2OoU8J1FNrloC
	 Hk7jB0H/0uSHH5r/NzkfJx67ayEKKHgAThInQH6d30wmDi+qSxnUziqq1OyAaWykkP3NW
	 mH+KNO7PTk+O+ghoMQR/FBXZgwWdGUUqOAGoX/d/OD4BQrlwHe+bS6Ax9jRpt9jzgqla6
	 tmWtNS/zHpjH41CBt1lTXMvkb5ASf8bMGA0FeZMUh3o/q3esUYWuk43qS082jiJE9Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IBg+macEJpBlAXHniJqEEszz1ENatzc5ug9Hj8SOaPM=;
	b=H7yFMi+7AP/ncstGkeQAgqdMPg5wsCkh34vLBAJq4+Gh9Uj7hNCIz1Pe9nDOJHd+H5Ov
	 hqDKMO6q5Z7zpguJu93Hxw0SY3T9pNuMA0NCxA8jvIw+RMbA69ryUWjQpNAVxdfnw7c0i
	 PjM+6iHoeLbBkmKdMrkfH7S4QXj/dxqUA7t9o0Kil+efYNzKDi8C1xpS+UiHTLKIydSs/
	 MJLpmTvf6/ilxGqamXpSv2cl0yovV6aAnOwkWEHYP0iUfKclGBU9pfhMnZhjBwQcCXPcx
	 K+3msLWru6qSxJGsSEsicdAuGlxf5LvVmojzlDbeemKV80u8yItMNHvuFUB4l7LgMRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OwPLZO+/";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9C6606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 15:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwPLZO+/
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7470ce351so86704475ad.1
        for <linux-wireless@vger.kernel.org>; Sat, 02 Jan 2027 07:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798904023; x=1799508823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IBg+macEJpBlAXHniJqEEszz1ENatzc5ug9Hj8SOaPM=;
        b=OwPLZO+/a4OyF2cn96p2vATz2G7/6PFxR2ZqgP1ARHzCLBUpbqW2Dz4Vf0af6mpQNd
         DJx9DmqR2HD1CEAthcXB4+0gBa21EVeZmzvI74SzhvUfRiAazKeYI+mehsDJq3U8J7aU
         GEEYYr9Zvyo174c4hboj6Z+X52HpCYe2U88KKIi8p6j6Ox/knDylMb3q+B6IFHhPySYU
         K7eajyZ3LuRd/3p1Q0iuZSzSeYJZ4c+SayJC4x6cKBRhl+6FJRcvQYt4nCmGigJyETxC
         UFY1Kvo9xQcw+SoiEP3aNht1eZLOujhvhLDPlKSb5nRDJkP5NYACUlBRYgjvWdiVMNRY
         mutQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798904023; x=1799508823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IBg+macEJpBlAXHniJqEEszz1ENatzc5ug9Hj8SOaPM=;
        b=RVtewWfgaZTuRp2I6zaR+vHcrP9n669gZabILmRZ8H6hsYPBMhdItofh1Yu1smKvOi
         yMlXtF4Se7GzFRSqxCdo2f/+XGPrkbwPyToCuD1QHwtzf/uVIeJZG+xeWDMyEzsfncZ4
         AsM5MqPNbdjqA8eMoSVJMed083tHkXLO/Fu1uSNaVuJSCbeIaTP2F3XSYpo+7/5NRp+F
         gR+V6WVw47DeCK9G7Gqx439XfoamaBmmRmNDBE8X7JF+hf7iBLWi9ghJW8vtK5500wGr
         JSXQlmaIBPsbPdIMLmn7lsBR2lsEFYUBM0u2b9hTohN6D+X0yuscKCDQad9N01P+wmgt
         FrEw==
X-Gm-Message-State: AB4q+uGVnIEriX1t1SI78G7i+kdk6T39CTWx+v9uXIRXIIvYQR9zwwbq
	7F5Oj6et0Hvwdl06dDy7XCvwoMs1WIBzjVEurSn0dCG/hmgjtgyHTAo6
X-Gm-Gg: AZFdTZeterSwxWS+TCiu29HoWXWqp7ceF49Zcy4oFfN6Wc7JDBtAxsp41dGIVqBJLvM
	GVhGgipIO/surr7FlrXYULh5WTv4/Qk54gkfzwUPeZd8FWQrTFiqmR0TG/aY0tUgnHJ+wXImhya
	x+s9gsbc/ZQmXHFkskI6mUmi5jOe30701X2ZKjgucg1Y9fGN5ixq+pVvU7Ncst9cFPurcmY1arI
	MbK1zS2GLE2X5l6wfQpFKADnrFM12iR9l4cLHdDCgUK0fPIKOBnggeSpfpjlKvdZv8al/dpZKDH
	xSyDxInKvq9ITPqgDFeyTiWCnX8FYrzczO/4eJ1/8sdihBfTRgNH3UcN+lp2MFImiNL6fVMejAm
	/Zjt+xwjNsmOxAG2oJhDKGGdOMbAcz6p2eLLemX/Jc0eknAROvcEGGUubErzKcfeb7Z3EV95AjM
	G8ak3VKnRVDgq3gjVIR8U8qvYyKMM0SmQo0pJRDew4dvlA8Kelo6xJHTLtm1FvGXaiXUtuqtjUu
	1lrn2S22sjh7bNvXbFD5bgm+RUrcfa5V4H6TNDhmGOCsbiJ0rArlK3z4t5e2tGyehhmmbkMLnoj
	MJ9GSv9TUvHJ0Xz4OSkzctXmuCPa478Gd1WZ9GvW0IVhVafDqIK1ei6/n4qW6hFuVKb2ddxTvU9
	7S1NuNqIp98HjH9TcLJTBE+0ct8nDT429mDBr2+gAkn9Qj7fg
X-Received: by 2002:a17:903:2285:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f772375286mr311942985ad.36.1798904022941;
        Sat, 02 Jan 2027 07:33:42 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm255930505ad.74.2027.01.02.07.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 07:33:42 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH wireless-next] wifi: mac80211: follow the BSS color of the AP's beacons
Date: Sat,  2 Jan 2027 23:33:34 +0800
Message-ID: <20270102153335.1277384-1-hjf3108@gmail.com>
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

A station takes the BSS color of the AP only from the HE Operation
element of the (Re)Association Response. When the AP changes its color
later, the driver is not informed. With rtw89, the connection then drops,
and needs a reassociation.

Look at the HE Operation element of the beacons as well, and report a
new color with BSS_CHANGED_HE_BSS_COLOR.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
Changes since RFC:
- HE Operations is covered by the CRC, I only looked at care_about_ies
  previously, so this patch reflects the real state of the code.

 net/mac80211/mlme.c | 32 +++++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index ab296c966aea..20efc932d533 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -5908,6 +5908,24 @@ static bool ieee80211_twt_bcast_support(struct ieee80211_sub_if_data *sdata,
 			IEEE80211_HE_MAC_CAP2_BCAST_TWT);
 }
 
+static bool
+ieee80211_update_he_bss_color(struct ieee80211_bss_conf *bss_conf,
+			      const struct ieee80211_he_operation *he_oper)
+{
+	struct cfg80211_he_bss_color old = bss_conf->he_bss_color;
+	struct cfg80211_he_bss_color *new = &bss_conf->he_bss_color;
+
+	new->color = le32_get_bits(he_oper->he_oper_params,
+				   IEEE80211_HE_OPERATION_BSS_COLOR_MASK);
+	new->partial = le32_get_bits(he_oper->he_oper_params,
+				     IEEE80211_HE_OPERATION_PARTIAL_BSS_COLOR);
+	new->enabled = !le32_get_bits(he_oper->he_oper_params,
+				      IEEE80211_HE_OPERATION_BSS_COLOR_DISABLED);
+
+	return new->color != old.color || new->partial != old.partial ||
+	       new->enabled != old.enabled;
+}
+
 static void ieee80211_epcs_changed(struct ieee80211_sub_if_data *sdata,
 				   bool enabled)
 {
@@ -6401,15 +6419,7 @@ bool ieee80211_assoc_config_link(struct ieee80211_mgd_assoc_data *assoc_data,
 		ieee80211_twt_bcast_support(sdata, bss_conf, sband, link_sta);
 
 	if (bss_conf->he_support) {
-		bss_conf->he_bss_color.color =
-			le32_get_bits(elems->he_operation->he_oper_params,
-				      IEEE80211_HE_OPERATION_BSS_COLOR_MASK);
-		bss_conf->he_bss_color.partial =
-			le32_get_bits(elems->he_operation->he_oper_params,
-				      IEEE80211_HE_OPERATION_PARTIAL_BSS_COLOR);
-		bss_conf->he_bss_color.enabled =
-			!le32_get_bits(elems->he_operation->he_oper_params,
-				       IEEE80211_HE_OPERATION_BSS_COLOR_DISABLED);
+		ieee80211_update_he_bss_color(bss_conf, elems->he_operation);
 
 		if (bss_conf->he_bss_color.enabled)
 			*changed |= BSS_CHANGED_HE_BSS_COLOR;
@@ -8920,6 +8930,10 @@ static void ieee80211_rx_mgmt_beacon(struct ieee80211_link_data *link,
 				erp_valid, erp_value);
 	}
 
+	if (elems->he_operation &&
+	    ieee80211_update_he_bss_color(bss_conf, elems->he_operation))
+		changed |= BSS_CHANGED_HE_BSS_COLOR;
+
 	/*
 	 * There are some other things that we can only do when the
 	 * real non-transmitted profile was actually parsed, so exit

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.98.0

