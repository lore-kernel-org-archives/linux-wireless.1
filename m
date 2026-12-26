Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316271;
	b=ysValOmQx8NGikrRp17/b3sqlWqveMz1Qwwzrpl7LTc/RP0EfZolBiR843xHA/AOLINu
	 dqGU34CJtMz/Iqj75Hhn0qNW4KOzsQYeNPq87nZOUa0I+DYTp4vFXVlESb7V8MUIwYtRr
	 ZWpKNOZJbkkXHfenJzIuHELT07uzj9c1nXn5URSMDdHRck0cm+Hf1Tu2BnSQqlMY2KtRZ
	 TIbISefzSnAcAfj5tioENOj+bxe1myzIrAPqqD46ZcEwrZIRMpueHmdYQDeC1Vs/lqGcW
	 ulIRw7MQCgYmxbAsE6dARIiYdx/5XqJgYbeqVagxe/NcNXvIquicqpCRQBMFeINwaCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vRA5vpjREJUfwD7GALTuWx4ulM+mHKUoQPr6CXlYQ0Y=;
	b=Y1De896O+ynrg4jxESaaY0GHVyp83MA7jIe+WrPSK/ROvVGamfGMryrFcoyww3PFNlXy
	 efCaIJy7RUH7V6jWs+HYZd/BMI/t607g8DF2uAe075l8jNlWew9uKgHDbIe+/srYT6VNJ
	 66C1p/q4u6dTsQq2ysu0Uw2yhTPqS8TrKV4L52RspxhZPZhX8Y6E9nPUIxUW9x90NnOyR
	 2Rq4C0/0uwKgRjDUVS81oCmjDP3cg95qdScqmvIKsgtMo2LJ0s0/EaRLaFTTpoo8wYeRN
	 v4coRlisupwI5os/4+Cm0TSEkm0mhOpxS6kyLzdcgJTJhuP5aw6Cxpfav51HNpIfx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/9FlAEY";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF209606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF209606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/9FlAEY
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so33092155e9.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798316269; x=1798921069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRA5vpjREJUfwD7GALTuWx4ulM+mHKUoQPr6CXlYQ0Y=;
        b=m/9FlAEYGgjoxiIoj173CzIe5jBQOSIuqTgZd9d0LeiWrbeIq+S6X0u6q0J5wq+d82
         SZl14aDrK9eIsg1a3JaPf2cfMStoNEh+Fs/Iga6B0c+J3NbObojp1IPlWYQxS/hGBlPj
         f2cqMkC9eAp9JpebJmvTr4J4an36JezPZCE/tPZxFT2geeRTlqMBSeSMIcwIFqllfMf0
         oSXZjsCpomhaBIHawOWwCQHa1/xVzouUVqQdzexW7X/28ArBpwY+Pnwk6wPf62lxYkiJ
         AEY/N/94knsgyCPDwxqcb43ndqA0GEO7sD8BaQqv1/9KOAFdIeiKC8QNQCQ8RHB8TGww
         fMDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316269; x=1798921069;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vRA5vpjREJUfwD7GALTuWx4ulM+mHKUoQPr6CXlYQ0Y=;
        b=wuS2AayvWqCdePMJ0j9tzfNhrpBGBT72WCZwCthyfZirS26H8AgJ5gtKegTiokPNsj
         VGxI2u/WD5peMaKicOT0FZr0sVWxBcp9ulJDpyNEdFcZP3vBHikKXGQUrm+p5JBtio4S
         sPMdz90VTpdTbeMUTksdiATzV5vcKm+KEjMHXhInL4OE/SVY1i6MDnPFAmF9DeOQAcm3
         8UVOv+S4m/BmPQdciFiHu9YxNCWIE8AYN+/iLyFsFq3MuUtCGqNxvlo4crFpZjIix0YB
         Zb7VPD1+YRRlTuUecIeoEBRhz58uzWLvu+z4759vEELnLil3wSVeNiE04xNI2NTf4UFQ
         +sAQ==
X-Gm-Message-State: AB4q+uFHf00Mdx3H+VvYqDoHfe+rLPC75OplWvw4fJZZpBU+tDqG1WtO
	cfFPSbkOLR0nN/9bNlsgdQgEhFOZSLqVahESYMR/3Oeu7dkO7uo14iBC
X-Gm-Gg: AZFdTZdSRrZ3nlJhmqc+0ZTjlTpmLrqpObxcNLqpzPVDUbOTkyUjuK+B6VcjJm0wQce
	bGqZe519h6nnKu5KYKx5r4Eb8B1Azl7TXct1bHS7GpCOitoL9Yu8kh6dGr0Gz+s8GYVm5jlwEYJ
	PVPE14LNUAoXv+fvktHhvs5Dax89TDG8AwlB1MTk6jIC/s2L+AMqUKQ7WwgLM1OkS6QNa896Qs/
	oV5hIZWx7cSng/4pl5QKw0Lfvk2BijicvwZa3jx5Q2aht87lMZnOEWJrntVLhuOG76AglJXICPq
	zkstJLc+f57ey0IwkU4mUJuuxdpyaG5UtD2TsqY5E50NRDu633tkhi4nGLWAEei5zAC8/djp1/A
	BTqkKscf2E4RhNDixwdXePHp51NMGfvrisqPM7FNUxe4cxqAzMqaH8tH+B43cXtfSCW9OtYGCut
	A/M6q8qhAOEKLVK38zwmzKfJnsCpxMDQ5l535xGkweAmCN4FFgiyhOdwiSbIWPaY7a+79065Xoc
	+dAmRrJHZ8RDMKc+IQAngLB2yd78T4EHPCd/467ihWTWy6F+GL6RMsmCMNzJwz3NaN8jNQiFySm
	lldpVYKl8Evt4qQNH/xVJYSZsCyfWetALnpN4jxhqzDDri7OE5s3wmYPbbvms+leQnbyhqU5shb
	EfXeh
X-Received: by 2002:a05:600c:6207:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bdcf8c1d01mr249659755e9.16.1798316268831;
        Sat, 26 Dec 2026 12:17:48 -0800 (PST)
Received: from oldium-gen2 (smtp.home.oldium.net. [77.48.26.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm556781515e9.9.2026.12.26.12.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:17:48 -0800 (PST)
From: =?UTF-8?q?Old=C5=99ich=20Jedli=C4=8Dka?= <oldium.pro@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Old=C5=99ich=20Jedli=C4=8Dka?= <oldium.pro@gmail.com>
Subject: [PATCH wireless-next] wifi: cfg80211: honour user and country element hints in DFS checks
Date: Sat, 26 Dec 2026 21:17:11 +0100
Message-ID: <20261226201711.584-1-oldium.pro@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flags REGULATORY_WIPHY_SELF_MANAGED, REGULATORY_STRICT_REG and
REGULATORY_CUSTOM_REG keep the limits of the driver's regulatory domain in
force. If a driver sets none of these flags, a user or country element hint
ends these limits: the channels of the wiphy then follow the global
regdomain.

regulatory_pre_cac_allowed() and reg_dfs_domain_same() miss this rule. For
such a wiphy, both functions still use the regulatory domain hinted by the
driver (wiphy->regd).

For example, the driver hints "US" and the user sets "CZ". The channels
follow CZ, which belongs to the DFS region ETSI, so a finished CAC should
stay valid. But regulatory_pre_cac_allowed() still checks the DFS region
of the US, which is FCC, so the CAC result expires after 2 s, although the
ETSI rules allow keeping it. For the same reason, cfg80211 refuses scans
and other off-channel work with -EBUSY while the AP runs on a DFS channel,
although the ETSI rules allow both.

Fix this by honouring user and country element hints in both functions.
Drivers that set one of the three flags keep the DFS region of their own
regulatory domain, as before. For drivers that set none of them, the DFS
region of the global regdomain applies after such a hint. Wiphys still
share DFS state only if their DFS regions are the same.

In mainline, the issue affects mwifiex and nxpwifi (checked from the code).
Both drivers support DFS in AP mode and hint the country stored in the
chip. They set none of the three flags, unless the firmware provides its
own regulatory rules. The hint can differ from the country of use: commit
b4572cc94830 ("wifi: mwifiex: add dt flag to avoid conflict with platform
reg domain") describes a mwifiex radio that always hints "US", also on
units sold outside the US.

The issue was seen on an ath10k AP running OpenWrt. The EEPROM of the radio
has no regulatory domain set. For such radios, OpenWrt patches ath to set
none of the three flags. The driver still hints "US" as a fallback, but a
user hint can override the fallback, so the user is not limited to the US
rules. On this AP, I use the country code "CZ", so the CAC result should
have stayed valid. Because of the slow boot, hostapd needed about 2.7 s
after the CAC to start the AP. By then, the CAC result had expired and
start_ap failed with -EINVAL.

This patch does not fix the slow boot. It only corrects which DFS region
the two functions use.

Fixes: b35a51c7dd25 ("cfg80211: Make pre-CAC results valid only for ETSI domain")
Fixes: 8976672736d6 ("cfg80211: Share Channel DFS state across wiphys of same DFS domain")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Oldřich Jedlička <oldium.pro@gmail.com>
---
Tested on this base with mac80211_hwsim in QEMU (x86_64, PROVE_LOCKING,
PROVE_RCU): driver hint, user hint, 60 s CAC on channel 52, AP start more
than 3 s after the CAC.

The radio columns show the driver hints. The first radio does the CAC and
starts the AP, so the results before and after the patch are for the first
radio.

  first radio      second radio  user  before     after
  US               -             CZ    -EINVAL    AP starts
  US               no hint       CZ    -EINVAL    AP starts
  US               US strict     CZ    -EINVAL    AP starts
  US strict        -             CZ    -EINVAL    -EINVAL (intended)
  US self-managed  -             CZ    -EINVAL    -EINVAL (intended)
  DE               -             US    -EINVAL    -EINVAL (FCC, expected)
  no hint          -             CZ    AP starts  AP starts

The self-managed radio needed a test-only change to mac80211_hwsim.

Radios still share DFS state only within one DFS region. The patch corrects
the DFS region of a radio without the three flags after a user hint. The
table shows the corrected DFS regions:

  first radio  second radio     user  DFS regions  before      after
  US           no hint          CZ    ETSI, ETSI   not shared  shared
  US           US strict        CZ    ETSI, FCC    shared      not shared
  no hint      US strict        CZ    ETSI, FCC    not shared  not shared
  US           US self-managed  -     FCC, FCC     shared      shared
  DE           US self-managed  US    FCC, FCC     not shared  shared

Without REGULATORY_STRICT_REG, a CZ user hint already gives a US wiphy
channels 12 and 13 and more power on other channels. A US wiphy with
REGULATORY_STRICT_REG gains nothing on any channel (tested).

No lockdep or RCU warnings. Built with W=1 and checked with sparse, no
warnings.

One test run hit the WARN_ON for an early CAC end in cfg80211_cac_event().
The race exists without this patch: nl80211 records cac_start_time after
the driver has started the CAC timer. With a 20 ms delay between the two
steps, mainline without this patch hits the same WARN_ON.

The ath10k AP now runs this patch in OpenWrt's cfg80211 from Linux 7.2,
with the helper written slightly differently. The AP came up on the first
attempt after a boot, 2.3 s after the CAC.

Made by Claude:claude-opus-5-6 and reviewed by Claude:claude-fable-5-2.

 net/wireless/reg.c | 55 +++++++++++++++++++++-------------------------
 1 file changed, 25 insertions(+), 30 deletions(-)

diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 090d21739..3e4ad9369 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -1155,6 +1155,25 @@ static const struct ieee80211_regdomain *reg_get_regdomain(struct wiphy *wiphy)
 	return get_cfg80211_regdom();
 }
 
+/*
+ * Returns the DFS region whose rules apply to the CAC results of the wiphy.
+ *
+ * Strict and custom wiphys keep the DFS region of the driver's regulatory
+ * domain after a user or country element hint. reg_get_regdomain() can return
+ * the global regdomain for such wiphys.
+ *
+ * Requires RCU protection.
+ */
+static enum nl80211_dfs_regions reg_get_cac_dfs_region(struct wiphy *wiphy)
+{
+	if (wiphy->regd &&
+	    wiphy->regulatory_flags & (REGULATORY_STRICT_REG |
+				       REGULATORY_CUSTOM_REG))
+		return get_wiphy_regdom(wiphy)->dfs_region;
+
+	return reg_get_regdomain(wiphy)->dfs_region;
+}
+
 static unsigned int
 reg_get_max_bandwidth_from_range(const struct ieee80211_regdomain *rd,
 				 const struct ieee80211_reg_rule *rule)
@@ -3010,23 +3029,12 @@ reg_process_hint_country_ie(struct wiphy *wiphy,
 
 bool reg_dfs_domain_same(struct wiphy *wiphy1, struct wiphy *wiphy2)
 {
-	const struct ieee80211_regdomain *wiphy1_regd = NULL;
-	const struct ieee80211_regdomain *wiphy2_regd = NULL;
-	const struct ieee80211_regdomain *cfg80211_regd = NULL;
 	bool dfs_domain_same;
 
 	rcu_read_lock();
 
-	cfg80211_regd = rcu_dereference(cfg80211_regdomain);
-	wiphy1_regd = rcu_dereference(wiphy1->regd);
-	if (!wiphy1_regd)
-		wiphy1_regd = cfg80211_regd;
-
-	wiphy2_regd = rcu_dereference(wiphy2->regd);
-	if (!wiphy2_regd)
-		wiphy2_regd = cfg80211_regd;
-
-	dfs_domain_same = wiphy1_regd->dfs_region == wiphy2_regd->dfs_region;
+	dfs_domain_same = reg_get_cac_dfs_region(wiphy1) ==
+			  reg_get_cac_dfs_region(wiphy2);
 
 	rcu_read_unlock();
 
@@ -4283,26 +4291,13 @@ bool regulatory_indoor_allowed(void)
 
 bool regulatory_pre_cac_allowed(struct wiphy *wiphy)
 {
-	const struct ieee80211_regdomain *regd = NULL;
-	const struct ieee80211_regdomain *wiphy_regd = NULL;
-	bool pre_cac_allowed = false;
+	bool pre_cac_allowed;
 
 	rcu_read_lock();
 
-	regd = rcu_dereference(cfg80211_regdomain);
-	wiphy_regd = rcu_dereference(wiphy->regd);
-	if (!wiphy_regd) {
-		if (regd->dfs_region == NL80211_DFS_ETSI)
-			pre_cac_allowed = true;
-
-		rcu_read_unlock();
-
-		return pre_cac_allowed;
-	}
-
-	if (regd->dfs_region == wiphy_regd->dfs_region &&
-	    wiphy_regd->dfs_region == NL80211_DFS_ETSI)
-		pre_cac_allowed = true;
+	pre_cac_allowed =
+		get_cfg80211_regdom()->dfs_region == NL80211_DFS_ETSI &&
+		reg_get_cac_dfs_region(wiphy) == NL80211_DFS_ETSI;
 
 	rcu_read_unlock();
 

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.55.0.windows.5

