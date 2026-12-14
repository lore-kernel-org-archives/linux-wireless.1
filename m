Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238508;
	b=UaF4Ofx+KiraWy2yCmMwIRAF/MltjHeWalE1ZK15r1j1A5REmRguYFJlhCCSrL3RCY/x
	 pWvri0NWGr9n0rXGE2DTmnLQPf8pTZvIjDPSVIPmWOaNVVIRMwvwUwt74JIHv4j5LylB7
	 xyhPu1Tv7GRHaVtMETUamk07HLSMBDmkrtlBuv65LOQezafC3YBNLB8irdo6XjAKcn4XU
	 Vm+YdR0/SUtSWvT1BLtProl42w+TDME4EFb1/9xYbApDQ8OcHTkDJAmOr0zODJ7iTax62
	 f57q++2DXlEe8yxz5oZKsfUbVfVa9osR6zIzg2PTCpD5o5sWLZjc86AUYmNQKmx+SMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238508;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=BIl/GkXctYez8BC9b7SxSyYaZoMagafReqweBUvfn3Y=;
	b=LWiFIIZ+ka6/FVWfdZf99H0smQhWHxZM7w2082DYe/wxoxtJ1olt/ATPKusX9ojjFdIB
	 9Z365d5SmYfXOgV/bbfPZsoBb5cHhZbgznQYTU7eYuTN3KuwE7EMezQ/zcucKGjDUHy03
	 XfjZzhIbO/V2DPE/ZWxGXjJlf36veGWpmzOgZ1AZO9Z04vzsvrEMN3A73BaQYR33IGu1m
	 /ETeItNwDbXTKrthDgXvhh2Z8o7WwqQxn15LrvMZFUAP2arHyHaQnveXbDXecFpRwqCc/
	 t0aXzpDeCP3+0tmQEk9drNwJwL0U1pnsmB4fRNekNEys45TD1z3ObiQRzzOWY1WtSSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPaYzONr;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5E9606A329
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 08:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5E9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPaYzONr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797238508; x=1828774508;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=BIl/GkXctYez8BC9b7SxSyYaZoMagafReqweBUvfn3Y=;
  b=iPaYzONr1KaHdKAq0ZHMLQiZyVeqfbxi6mTH3XTbLm1BR3uz63upYO6B
   61x+9eHJXG1hJJs0ko7b5ys6B6nvPR2UKsAIOyWYvSoEiU+/GbPoGzSkD
   vqeG1fZyMyih1NaWzpmWp3fDxX+ntlebP4VUvxSGwS3zJpiles1kNVtAG
   tLgcKvEC90VMaLJmHLB3qmIUyEZ3/Y/Kj6xD0gKR7nMQW60UEypJzV3sw
   rfh0c/tewJ6PpbXLim0DbQLi/8dhpjvgcb//EgjEEMOFgS3jZCKIutZCZ
   FhrxttBY1xgAsv+koOydIfDq1kQWirAfjR95aFw1fQcZHRBTKmp+h4KmZ
   Q==;
X-CSE-ConnectionGUID: /ha5ve9ZTLClLyMpjIntQw==
X-CSE-MsgGUID: 1lrQpYEPR5mZgMNIDyTHSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6141341"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6141341"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:55:07 -0800
X-CSE-ConnectionGUID: acjcenUKSzSTgrTdP8+V5w==
X-CSE-MsgGUID: hJS7SkEeTd69l+L4FsUrFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16670244"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:55:06 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH wireless-next] wifi: cfg80211: fully validate IR relaxation
Date: Mon, 14 Dec 2026 10:56:57 +0200
Message-Id: <20261214105651.12ea6b96c802.I59cf711068525a970dd4ee9dea1ef6b25ca14bb4@changeid>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Israel (74) Limited
Content-Transfer-Encoding: 8bit

From: Johannes Berg <johannes.berg@intel.com>

Currently, when checking for beaconing with relaxation, only
the control channel is checked, although the regulatory flag
for this is per channel.

As a result, a wide P2P GO could end up being allowed to use
NO_IR channels as secondary ones that don't have relaxation
set by the regulatory domain.

Check each channel in the whole chandef instead of just the
control channel to fix it, and add a few tests.

Assisted-by: LLM
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 net/wireless/chan.c         |  52 +++++--
 net/wireless/tests/Makefile |   2 +-
 net/wireless/tests/reg.c    | 276 ++++++++++++++++++++++++++++++++++++
 3 files changed, 317 insertions(+), 13 deletions(-)
 create mode 100644 net/wireless/tests/reg.c

diff --git a/net/wireless/chan.c b/net/wireless/chan.c
index 9183cd19dbdc..b5cb1ccc613f 100644
--- a/net/wireless/chan.c
+++ b/net/wireless/chan.c
@@ -1735,6 +1735,32 @@ static bool cfg80211_ir_permissive_chan(struct wiphy *wiphy,
 	return false;
 }
 
+/* check every chandef channel for relaxation */
+static bool cfg80211_ir_permissive_chandef(struct wiphy *wiphy,
+					   enum nl80211_iftype iftype,
+					   const struct cfg80211_chan_def *chandef,
+					   u32 permitting_flags)
+{
+	struct ieee80211_channel *c;
+
+	if (cfg80211_chandef_is_s1g(chandef))
+		return cfg80211_ir_permissive_chan(wiphy, iftype,
+						   chandef->chan);
+
+	for_each_subchan(chandef, freq, cf) {
+		c = ieee80211_get_channel_khz(wiphy, freq);
+		if (!c)
+			return false;
+		if (!(c->flags & IEEE80211_CHAN_NO_IR) ||
+		    c->flags & permitting_flags)
+			continue;
+		if (!cfg80211_ir_permissive_chan(wiphy, iftype, c))
+			return false;
+	}
+
+	return true;
+}
+
 static bool _cfg80211_reg_can_beacon(struct wiphy *wiphy,
 				     struct cfg80211_chan_def *chandef,
 				     enum nl80211_iftype iftype,
@@ -1783,18 +1809,6 @@ bool cfg80211_reg_check_beaconing(struct wiphy *wiphy,
 	u32 permitting_flags = 0;
 	bool check_no_ir = true;
 
-	/*
-	 * Under certain conditions suggested by some regulatory bodies a
-	 * GO/STA can IR on channels marked with IEEE80211_NO_IR. Set this flag
-	 * only if such relaxations are not enabled and the conditions are not
-	 * met.
-	 */
-	if (cfg->relax) {
-		lockdep_assert_held(&rdev->wiphy.mtx);
-		check_no_ir = !cfg80211_ir_permissive_chan(wiphy, cfg->iftype,
-							   chandef->chan);
-	}
-
 	if (cfg->reg_power == IEEE80211_REG_VLP_AP)
 		permitting_flags |= IEEE80211_CHAN_ALLOW_6GHZ_VLP_AP;
 
@@ -1804,6 +1818,20 @@ bool cfg80211_reg_check_beaconing(struct wiphy *wiphy,
 	     chandef->width == NL80211_CHAN_WIDTH_20))
 		permitting_flags |= IEEE80211_CHAN_ALLOW_20MHZ_ACTIVITY;
 
+	/*
+	 * Under certain conditions suggested by some regulatory bodies a
+	 * GO/STA can IR on channels marked with IEEE80211_NO_IR. Set this flag
+	 * only if such relaxations are not enabled and the conditions are not
+	 * met for all the subchannels.
+	 */
+	if (cfg->relax) {
+		lockdep_assert_held(&rdev->wiphy.mtx);
+		check_no_ir = !cfg80211_ir_permissive_chandef(wiphy,
+							      cfg->iftype,
+							      chandef,
+							      permitting_flags);
+	}
+
 	return _cfg80211_reg_can_beacon(wiphy, chandef, cfg->iftype,
 					check_no_ir ? IEEE80211_CHAN_NO_IR : 0,
 					permitting_flags);
diff --git a/net/wireless/tests/Makefile b/net/wireless/tests/Makefile
index c364e63b508e..ae4da5f8d8c7 100644
--- a/net/wireless/tests/Makefile
+++ b/net/wireless/tests/Makefile
@@ -1,3 +1,3 @@
-cfg80211-tests-y += module.o fragmentation.o scan.o util.o chan.o
+cfg80211-tests-y += module.o fragmentation.o scan.o util.o chan.o reg.o
 
 obj-$(CONFIG_CFG80211_KUNIT_TEST) += cfg80211-tests.o
diff --git a/net/wireless/tests/reg.c b/net/wireless/tests/reg.c
new file mode 100644
index 000000000000..ca9d9199083d
--- /dev/null
+++ b/net/wireless/tests/reg.c
@@ -0,0 +1,276 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * KUnit tests for regulatory
+ *
+ * Copyright (C) 2026 Intel Corporation
+ */
+#include <linux/ieee80211.h>
+#include <net/cfg80211.h>
+#include <kunit/test.h>
+#include "../core.h"
+#include "util.h"
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+#define CHAN5G(_freq) { \
+	.band = NL80211_BAND_5GHZ, \
+	.center_freq = (_freq), \
+	.hw_value = (_freq), \
+}
+
+static const struct ieee80211_channel channels_5ghz[] = {
+	/* UNII-1 */
+	CHAN5G(5180), /* 36 */
+	CHAN5G(5200), /* 40 */
+	CHAN5G(5220), /* 44 */
+	CHAN5G(5240), /* 48 */
+	/* UNII-2A */
+	CHAN5G(5260), /* 52 */
+	CHAN5G(5280), /* 56 */
+	CHAN5G(5300), /* 60 */
+	CHAN5G(5320), /* 64 */
+};
+
+#define NO_IR_CONC (IEEE80211_CHAN_NO_IR | IEEE80211_CHAN_IR_CONCURRENT)
+
+static const struct beacon_relax_case {
+	const char *desc;
+	u32 unii1_flags, unii2a_flags;
+	u32 sta_freq;
+	enum nl80211_iftype iftype;
+	u32 control_freq, center_freq1;
+	enum nl80211_chan_width width;
+	bool relax;
+	bool expected;
+} beacon_relax_cases[] = {
+	{
+		.desc = "no restrictions",
+		.iftype = NL80211_IFTYPE_P2P_GO,
+		.control_freq = 5180,
+		.center_freq1 = 5250,
+		.width = NL80211_CHAN_WIDTH_160,
+		.relax = true,
+		.expected = true,
+	},
+	{
+		.desc = "NO_IR without relaxation",
+		.unii1_flags = NO_IR_CONC,
+		.sta_freq = 5180,
+		.iftype = NL80211_IFTYPE_P2P_GO,
+		.control_freq = 5180,
+		.center_freq1 = 5210,
+		.width = NL80211_CHAN_WIDTH_80,
+		.expected = false,
+	},
+#if IS_ENABLED(CONFIG_CFG80211_REG_RELAX_NO_IR)
+	{
+		.desc = "80 MHz GO, STA on primary",
+		.unii1_flags = NO_IR_CONC,
+		.sta_freq = 5180,
+		.iftype = NL80211_IFTYPE_P2P_GO,
+		.control_freq = 5180,
+		.center_freq1 = 5210,
+		.width = NL80211_CHAN_WIDTH_80,
+		.relax = true,
+		.expected = true,
+	},
+	{
+		.desc = "80 MHz GO, STA in same UNII band",
+		.unii1_flags = NO_IR_CONC,
+		.sta_freq = 5240,
+		.iftype = NL80211_IFTYPE_P2P_GO,
+		.control_freq = 5180,
+		.center_freq1 = 5210,
+		.width = NL80211_CHAN_WIDTH_80,
+		.relax = true,
+		.expected = true,
+	},
+	{
+		.desc = "80 MHz GO, no STA",
+		.unii1_flags = NO_IR_CONC,
+		.iftype = NL80211_IFTYPE_P2P_GO,
+		.control_freq = 5180,
+		.center_freq1 = 5210,
+		.width = NL80211_CHAN_WIDTH_80,
+		.relax = true,
+		.expected = false,
+	},
+	{
+		.desc = "80 MHz AP, STA on primary",
+		.unii1_flags = NO_IR_CONC,
+		.sta_freq = 5180,
+		.iftype = NL80211_IFTYPE_AP,
+		.control_freq = 5180,
+		.center_freq1 = 5210,
+		.width = NL80211_CHAN_WIDTH_80,
+		.relax = true,
+		.expected = false,
+	},
+	{
+		.desc = "160 MHz GO, only primary UNII band is NO_IR",
+		.unii1_flags = NO_IR_CONC,
+		.sta_freq = 5180,
+		.iftype = NL80211_IFTYPE_P2P_GO,
+		.control_freq = 5180,
+		.center_freq1 = 5250,
+		.width = NL80211_CHAN_WIDTH_160,
+		.relax = true,
+		.expected = true,
+	},
+	{
+		.desc = "160 MHz GO, NO_IR secondary 80 MHz",
+		.unii1_flags = NO_IR_CONC,
+		.unii2a_flags = IEEE80211_CHAN_NO_IR,
+		.sta_freq = 5180,
+		.iftype = NL80211_IFTYPE_P2P_GO,
+		.control_freq = 5180,
+		.center_freq1 = 5250,
+		.width = NL80211_CHAN_WIDTH_160,
+		.relax = true,
+		.expected = false,
+	},
+	{
+		.desc = "160 MHz GO, IR_CONCURRENT secondary 80 MHz in other UNII band",
+		.unii1_flags = NO_IR_CONC,
+		.unii2a_flags = NO_IR_CONC,
+		.sta_freq = 5180,
+		.iftype = NL80211_IFTYPE_P2P_GO,
+		.control_freq = 5180,
+		.center_freq1 = 5250,
+		.width = NL80211_CHAN_WIDTH_160,
+		.relax = true,
+		.expected = false,
+	},
+	{
+		.desc = "160 MHz GO, NO_IR primary 80 MHz, permissive secondary",
+		.unii1_flags = IEEE80211_CHAN_NO_IR,
+		.unii2a_flags = NO_IR_CONC,
+		.sta_freq = 5260,
+		.iftype = NL80211_IFTYPE_P2P_GO,
+		.control_freq = 5260,
+		.center_freq1 = 5250,
+		.width = NL80211_CHAN_WIDTH_160,
+		.relax = true,
+		.expected = false,
+	},
+	{
+		.desc = "160 MHz GO, only secondary 80 MHz is NO_IR but permissive",
+		.unii2a_flags = NO_IR_CONC,
+		.sta_freq = 5300,
+		.iftype = NL80211_IFTYPE_P2P_GO,
+		.control_freq = 5180,
+		.center_freq1 = 5250,
+		.width = NL80211_CHAN_WIDTH_160,
+		.relax = true,
+		.expected = true,
+	},
+#endif /* CONFIG_CFG80211_REG_RELAX_NO_IR */
+};
+
+KUNIT_ARRAY_PARAM_DESC(beacon_relax, beacon_relax_cases, desc)
+
+struct beacon_relax_test_ctx {
+	struct ieee80211_supported_band band_5ghz;
+	struct ieee80211_channel channels[ARRAY_SIZE(channels_5ghz)];
+	struct cfg80211_internal_bss bss;
+	struct wireless_dev sta_wdev;
+};
+
+static void beacon_relax_test_remove_wdev(void *data)
+{
+	struct wireless_dev *wdev = data;
+
+	list_del(&wdev->list);
+}
+
+static struct wiphy *beacon_relax_test_setup(struct kunit *test,
+					  struct beacon_relax_test_ctx *ctx,
+					  const struct beacon_relax_case *params)
+{
+	struct ieee80211_supported_band *sband = &ctx->band_5ghz;
+	struct wiphy *wiphy = T_WIPHY(test, ctx);
+
+	memcpy(ctx->channels, channels_5ghz, sizeof(channels_5ghz));
+	for (int i = 0; i < ARRAY_SIZE(ctx->channels); i++) {
+		struct ieee80211_channel *chan = &ctx->channels[i];
+
+		if (chan->center_freq <= 5250)
+			chan->flags = params->unii1_flags;
+		else
+			chan->flags = params->unii2a_flags;
+	}
+
+	sband->band = NL80211_BAND_5GHZ;
+	sband->channels = ctx->channels;
+	sband->n_channels = ARRAY_SIZE(ctx->channels);
+	sband->ht_cap.ht_supported = true;
+	sband->ht_cap.cap = IEEE80211_HT_CAP_SUP_WIDTH_20_40;
+	sband->vht_cap.vht_supported = true;
+	sband->vht_cap.cap = IEEE80211_VHT_CAP_SUPP_CHAN_WIDTH_160MHZ;
+	wiphy->bands[NL80211_BAND_5GHZ] = sband;
+
+	wiphy->regulatory_flags |= REGULATORY_ENABLE_RELAX_NO_IR;
+
+	if (params->sta_freq) {
+		struct wireless_dev *wdev = &ctx->sta_wdev;
+
+		ctx->bss.pub.channel = ieee80211_get_channel(wiphy,
+							     params->sta_freq);
+		KUNIT_ASSERT_NOT_NULL(test, ctx->bss.pub.channel);
+
+		wdev->wiphy = wiphy;
+		wdev->iftype = NL80211_IFTYPE_STATION;
+		wdev->links[0].client.current_bss = &ctx->bss;
+		list_add(&wdev->list, &wiphy->wdev_list);
+		KUNIT_ASSERT_EQ(test, 0,
+				kunit_add_action_or_reset(test,
+							  beacon_relax_test_remove_wdev,
+							  wdev));
+	}
+
+	return wiphy;
+}
+
+static void test_beacon_relax(struct kunit *test)
+{
+	const struct beacon_relax_case *params = test->param_value;
+	struct cfg80211_beaconing_check_config cfg = {
+		.iftype = params->iftype,
+		.relax = params->relax,
+	};
+	struct beacon_relax_test_ctx *ctx;
+	struct cfg80211_chan_def chandef;
+	struct wiphy *wiphy;
+	bool ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	wiphy = beacon_relax_test_setup(test, ctx, params);
+
+	chandef = (struct cfg80211_chan_def){
+		.chan = ieee80211_get_channel(wiphy, params->control_freq),
+		.center_freq1 = params->center_freq1,
+		.width = params->width,
+	};
+	KUNIT_ASSERT_NOT_NULL(test, chandef.chan);
+	KUNIT_ASSERT_TRUE(test, cfg80211_chandef_valid(&chandef));
+
+	wiphy_lock(wiphy);
+	ret = cfg80211_reg_check_beaconing(wiphy, &chandef, &cfg);
+	wiphy_unlock(wiphy);
+
+	KUNIT_EXPECT_EQ(test, ret, params->expected);
+}
+
+static struct kunit_case beacon_relax_test_cases[] = {
+	KUNIT_CASE_PARAM(test_beacon_relax, beacon_relax_gen_params),
+	{}
+};
+
+static struct kunit_suite beacon_relax = {
+	.name = "cfg80211-beacon-relax",
+	.test_cases = beacon_relax_test_cases,
+};
+
+kunit_test_suite(beacon_relax);
-- 
2.34.1

