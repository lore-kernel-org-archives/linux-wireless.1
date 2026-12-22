Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932781;
	b=FEb3dbaZEhjZeZmMVZ1z4X/W23F/C/hNaaEdC2MbGLVU0Uc0BFoiHwfv7NG9GFyiE0E0
	 x78/o6m5egdTPwwOQ5a5aosiZpYXio18R+HPZwsgiX60LXcV1T3R4C/mCanBmC0xHgWBz
	 3axfmiN61TpFPBbvY+xip8QW0GfTXCGK2BIK/XIv4BEWn82TvuWAiFLpyq/5z9F6k1vUl
	 Gip8bHeM9gWAND9qqNIF6d4RJ2cAQIwHmmUS8Hk2OzVsBgUCVQRo+LvgQmkY4bb6PB+c6
	 198v8BhhN21//jJUR/iXCr2Y4Wn3Zwd6cCZ+CdMY2k7tXdc5vBT7QrhFmG+AKqEQGYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932781;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Z9dnqk62bAwSd4mun6jhn1YTUChga/KQFkIHjZB6RI=;
	b=X+EtBLwTyNQU94gDdSUCUmxBHCMrWrDs5QDk77pm+MLGujbTLJbX1lG7a2tCc+FkGFQw
	 B02mDrF/oHMJ8ko2ZDf4rvleMu75s67f6FGR/CssQTV0350q7MXB1wW/0y0HHUmX40d9t
	 fSvEDRW2hUaRoLgKuKS/u08vTgAtag2EeRbKkomuhu2f8+9hddAfHF6TSrbRh9URuD2JB
	 cGZSsaL2Cjv5TUjfNscmAyNQz2wdGIKSb0mbnrF+DfpXji9/jmjWh62TdWYlrddl5Duey
	 QpyfCwmVCZaSVoBWyU64xxL6IhutuC5WBSKLpjQR8JrEl38XbXft77HbQmjwJX9M72Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=vcDnGkfy;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FEB606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 09:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=vcDnGkfy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=1Z9dnqk62bAwSd4mun6jhn1YTUChga/KQFkIHjZB6RI=; t=1797932779; x=1799142379; 
	b=vcDnGkfy73O3Jr/mpuH18bc3gA4xGOBMTg02L+mUK06WQEMz0eMuPZuy9uzK5n4vpQFtxKh0fwc
	Ze0wKT5JSwa/GWxU03SAV2qWcPLcr01vi1tzS6QHJxoPA1h4ZhP9L7ZNfA84NFtY8th2osO9n28Me
	bYvkazOy5W5rLxSxsLyngHYXt9Ba9mtP88HF6hGgQ4ZAb3zOaGmwzFkuT7u+Cytau2RvXUgaRaQZN
	f5/TnSuNN200AZVvp2HM47nxdoOyuqn3ZMpH37RAUzfZkdrMq6IUvkKFofJsmqBYbPIIPEoclw/ke
	wFkVpRa5HTgttvg3yDo8KZ90dAyhYUKWRsCA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xfwRd-0000000AjW0-2nkf;
	Tue, 22 Dec 2026 10:46:10 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH wireless-next] wifi: mac80211_hwsim: allow radios with custom regdomain
Date: Tue, 22 Dec 2026 10:46:06 +0100
Message-ID: <20261222104606.d2ba10a68c30.Ib0b707cd551c9f9fcc0a507cd049ea81840dee66@changeid>
X-Mailer: git-send-email 2.56.1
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

From: Johannes Berg <johannes.berg@intel.com>

Add the necessary plumbing in the netlink interface so that
new radios can be created with fully custom regdomain, this
is useful for various tests such as bandwidth fallbacks,
which might otherwise depend on an ever-changing regdb.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 drivers/net/wireless/virtual/mac80211_hwsim.h |  44 ++++++
 .../wireless/virtual/mac80211_hwsim_main.c    | 137 +++++++++++++++++-
 2 files changed, 180 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim.h b/drivers/net/wireless/virtual/mac80211_hwsim.h
index 1d2fd06c585a..174043b598a7 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim.h
+++ b/drivers/net/wireless/virtual/mac80211_hwsim.h
@@ -71,6 +71,7 @@ enum hwsim_tx_control_flags {
  *	%HWSIM_ATTR_DESTROY_RADIO_ON_CLOSE, %HWSIM_ATTR_CHANNELS,
  *	%HWSIM_ATTR_NO_VIF, %HWSIM_ATTR_RADIO_NAME, %HWSIM_ATTR_USE_CHANCTX,
  *	%HWSIM_ATTR_REG_HINT_ALPHA2, %HWSIM_ATTR_REG_CUSTOM_REG,
+ *	%HWSIM_ATTR_REG_RULES, %HWSIM_ATTR_REG_DFS_REGION,
  *	%HWSIM_ATTR_PERM_ADDR
  * @HWSIM_CMD_DEL_RADIO: destroy a radio, reply is multicasted
  * @HWSIM_CMD_GET_RADIO: fetch information about existing radios, uses:
@@ -164,6 +165,14 @@ enum hwsim_commands {
  * @HWSIM_ATTR_SUPPORT_BACKGROUND_RADAR: background radar/CAC support (flag)
  * @HWSIM_ATTR_NO_MONITOR: skip monitor report for this TX status, e.g. in case
  *	the frame was never reported to any receiver (flag)
+ * @HWSIM_ATTR_REG_RULES: nested attribute used with %HWSIM_CMD_NEW_RADIO to
+ *	give the radio the custom regdomain specified by the nested attributes,
+ *	see &enum hwsim_reg_rule_attrs.
+ *	Not compatible with %HWSIM_ATTR_REG_CUSTOM_REG,
+ *	%HWSIM_ATTR_REG_HINT_ALPHA2 or %HWSIM_ATTR_REG_STRICT_REG.
+ * @HWSIM_ATTR_REG_DFS_REGION: u32 (&enum nl80211_dfs_regions) DFS region for
+ *	the domain given in %HWSIM_ATTR_REG_RULES (only valid with it),
+ *	defaults to %NL80211_DFS_UNSET.
  * @__HWSIM_ATTR_MAX: enum limit
  */
 enum hwsim_attrs {
@@ -200,10 +209,45 @@ enum hwsim_attrs {
 	HWSIM_ATTR_SUPPORT_NAN_DEVICE,
 	HWSIM_ATTR_SUPPORT_BACKGROUND_RADAR,
 	HWSIM_ATTR_NO_MONITOR,
+	HWSIM_ATTR_REG_RULES,
+	HWSIM_ATTR_REG_DFS_REGION,
 	__HWSIM_ATTR_MAX,
 };
 #define HWSIM_ATTR_MAX (__HWSIM_ATTR_MAX - 1)
 
+/**
+ * enum hwsim_reg_rule_attrs - regulatory rule attributes
+ *
+ * Nested inside each entry of %HWSIM_ATTR_REG_RULES. The values mirror
+ * &struct ieee80211_reg_rule; see &enum nl80211_reg_rule_attr for the
+ * equivalent nl80211 attributes. Only the frequency range and bandwidth
+ * are mandatory.
+ *
+ * @__HWSIM_REG_RULE_ATTR_INVALID: invalid attribute to catch errors
+ * @HWSIM_REG_RULE_ATTR_START_KHZ: u32, start of the frequency range (kHz)
+ * @HWSIM_REG_RULE_ATTR_END_KHZ: u32, end of the frequency range (kHz)
+ * @HWSIM_REG_RULE_ATTR_MAX_BW_KHZ: u32, maximum bandwidth (kHz)
+ * @HWSIM_REG_RULE_ATTR_MAX_ANT_GAIN_MBI: u32, maximum antenna gain (mBi),
+ *	defaults to 0
+ * @HWSIM_REG_RULE_ATTR_MAX_EIRP_MBM: u32, maximum EIRP (mBm), defaults to
+ *	20 dBm
+ * @HWSIM_REG_RULE_ATTR_FLAGS: u32, rule flags (&enum nl80211_reg_rule_flags)
+ * @HWSIM_REG_RULE_ATTR_DFS_CAC_MS: u32, DFS CAC time (ms), 0 for the default
+ * @__HWSIM_REG_RULE_ATTR_MAX: enum limit
+ */
+enum hwsim_reg_rule_attrs {
+	__HWSIM_REG_RULE_ATTR_INVALID,
+	HWSIM_REG_RULE_ATTR_START_KHZ,
+	HWSIM_REG_RULE_ATTR_END_KHZ,
+	HWSIM_REG_RULE_ATTR_MAX_BW_KHZ,
+	HWSIM_REG_RULE_ATTR_MAX_ANT_GAIN_MBI,
+	HWSIM_REG_RULE_ATTR_MAX_EIRP_MBM,
+	HWSIM_REG_RULE_ATTR_FLAGS,
+	HWSIM_REG_RULE_ATTR_DFS_CAC_MS,
+	__HWSIM_REG_RULE_ATTR_MAX,
+};
+#define HWSIM_REG_RULE_ATTR_MAX (__HWSIM_REG_RULE_ATTR_MAX - 1)
+
 /**
  * struct hwsim_tx_rate - rate selection/status
  *
diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index 49ec2948c68a..ca939de2535c 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -862,7 +862,18 @@ hwsim_pmsr_capa_policy[NL80211_PMSR_ATTR_MAX + 1] = {
 	[NL80211_PMSR_ATTR_PEERS] = { .type = NLA_REJECT }, // only for request.
 };
 
+static const struct nla_policy hwsim_reg_rule_policy[HWSIM_REG_RULE_ATTR_MAX + 1] = {
+	[HWSIM_REG_RULE_ATTR_START_KHZ] = { .type = NLA_U32 },
+	[HWSIM_REG_RULE_ATTR_END_KHZ] = { .type = NLA_U32 },
+	[HWSIM_REG_RULE_ATTR_MAX_BW_KHZ] = { .type = NLA_U32 },
+	[HWSIM_REG_RULE_ATTR_MAX_ANT_GAIN_MBI] = { .type = NLA_U32 },
+	[HWSIM_REG_RULE_ATTR_MAX_EIRP_MBM] = { .type = NLA_U32 },
+	[HWSIM_REG_RULE_ATTR_FLAGS] = { .type = NLA_U32 },
+	[HWSIM_REG_RULE_ATTR_DFS_CAC_MS] = { .type = NLA_U32 },
+};
+
 static const struct nla_policy hwsim_genl_policy[HWSIM_ATTR_MAX + 1] = {
+	[0] = { .strict_start_type = HWSIM_ATTR_REG_RULES },
 	[HWSIM_ATTR_ADDR_RECEIVER] = NLA_POLICY_ETH_ADDR_COMPAT,
 	[HWSIM_ATTR_ADDR_TRANSMITTER] = NLA_POLICY_ETH_ADDR_COMPAT,
 	[HWSIM_ATTR_FRAME] = { .type = NLA_BINARY,
@@ -896,6 +907,9 @@ static const struct nla_policy hwsim_genl_policy[HWSIM_ATTR_MAX + 1] = {
 	[HWSIM_ATTR_SUPPORT_NAN_DEVICE] = { .type = NLA_FLAG },
 	[HWSIM_ATTR_SUPPORT_BACKGROUND_RADAR] = { .type = NLA_FLAG },
 	[HWSIM_ATTR_NO_MONITOR] = { .type = NLA_FLAG },
+	[HWSIM_ATTR_REG_RULES] = NLA_POLICY_NESTED_ARRAY(hwsim_reg_rule_policy),
+	[HWSIM_ATTR_REG_DFS_REGION] =
+		NLA_POLICY_MAX(NLA_U32, NL80211_DFS_JP),
 };
 
 #if IS_REACHABLE(CONFIG_VIRTIO)
@@ -4391,6 +4405,7 @@ struct hwsim_new_radio_params {
 	unsigned int channels;
 	const char *reg_alpha2;
 	const struct ieee80211_regdomain *regd;
+	struct ieee80211_regdomain *configured_regd;
 	bool reg_strict;
 	bool p2p_device;
 	bool use_chanctx;
@@ -6156,7 +6171,13 @@ static int mac80211_hwsim_new_radio(struct genl_info *info,
 
 	if (param->reg_strict)
 		hw->wiphy->regulatory_flags |= REGULATORY_STRICT_REG;
-	if (param->regd) {
+	if (param->configured_regd) {
+		hw->wiphy->regulatory_flags |= REGULATORY_WIPHY_SELF_MANAGED;
+		err = regulatory_set_wiphy_regd(hw->wiphy,
+						param->configured_regd);
+		if (err)
+			goto failed_hw;
+	} else if (param->regd) {
 		data->regd = param->regd;
 		hw->wiphy->regulatory_flags |= REGULATORY_CUSTOM_REG;
 		wiphy_apply_custom_regulatory(hw->wiphy, param->regd);
@@ -6907,6 +6928,90 @@ static int parse_pmsr_capa(const struct nlattr *pmsr_capa, struct cfg80211_pmsr_
 	return 0;
 }
 
+static struct ieee80211_regdomain *
+hwsim_parse_reg_rules(struct nlattr *rules_attr, struct nlattr *dfs_region_attr,
+		      struct netlink_ext_ack *extack)
+{
+	struct ieee80211_regdomain *regd;
+	struct nlattr *nl_rule;
+	unsigned int n_rules = 0;
+	int rem, err;
+
+	nla_for_each_nested(nl_rule, rules_attr, rem)
+		n_rules++;
+
+	if (!n_rules || n_rules > NL80211_MAX_SUPP_REG_RULES) {
+		NL_SET_ERR_MSG_ATTR(extack, rules_attr,
+				    "invalid number of regulatory rules");
+		return ERR_PTR(-EINVAL);
+	}
+
+	regd = kzalloc(struct_size(regd, reg_rules, n_rules), GFP_KERNEL);
+	if (!regd)
+		return ERR_PTR(-ENOMEM);
+
+	regd->n_reg_rules = n_rules;
+	memcpy(regd->alpha2, "99", 2);
+	regd->dfs_region = nla_get_u32_default(dfs_region_attr,
+					       NL80211_DFS_UNSET);
+
+	n_rules = 0;
+	nla_for_each_nested(nl_rule, rules_attr, rem) {
+		struct ieee80211_reg_rule *rule = &regd->reg_rules[n_rules++];
+		struct ieee80211_freq_range *range = &rule->freq_range;
+		struct nlattr *tb[HWSIM_REG_RULE_ATTR_MAX + 1];
+
+		err = nla_parse_nested(tb, HWSIM_REG_RULE_ATTR_MAX, nl_rule,
+				       NULL, NULL);
+		if (err)
+			goto err_free;
+
+		if (!tb[HWSIM_REG_RULE_ATTR_START_KHZ] ||
+		    !tb[HWSIM_REG_RULE_ATTR_END_KHZ] ||
+		    !tb[HWSIM_REG_RULE_ATTR_MAX_BW_KHZ]) {
+			NL_SET_ERR_MSG_ATTR(extack, nl_rule,
+					    "incomplete regulatory rule");
+			err = -EINVAL;
+			goto err_free;
+		}
+
+		range->start_freq_khz =
+			nla_get_u32(tb[HWSIM_REG_RULE_ATTR_START_KHZ]);
+		range->end_freq_khz =
+			nla_get_u32(tb[HWSIM_REG_RULE_ATTR_END_KHZ]);
+		range->max_bandwidth_khz =
+			nla_get_u32(tb[HWSIM_REG_RULE_ATTR_MAX_BW_KHZ]);
+
+		if (!range->start_freq_khz ||
+		    range->end_freq_khz <= range->start_freq_khz ||
+		    range->max_bandwidth_khz >
+				range->end_freq_khz - range->start_freq_khz) {
+			NL_SET_ERR_MSG_ATTR(extack, nl_rule,
+					    "invalid regulatory rule");
+			err = -EINVAL;
+			goto err_free;
+		}
+
+		rule->power_rule.max_eirp =
+			nla_get_u32_default(tb[HWSIM_REG_RULE_ATTR_MAX_EIRP_MBM],
+					    2000);
+		rule->power_rule.max_antenna_gain =
+			nla_get_u32_default(tb[HWSIM_REG_RULE_ATTR_MAX_ANT_GAIN_MBI],
+					    0);
+		rule->flags = nla_get_u32_default(tb[HWSIM_REG_RULE_ATTR_FLAGS],
+						  0);
+		rule->dfs_cac_ms =
+			nla_get_u32_default(tb[HWSIM_REG_RULE_ATTR_DFS_CAC_MS],
+					    0);
+	}
+
+	return regd;
+
+err_free:
+	kfree(regd);
+	return ERR_PTR(err);
+}
+
 static int hwsim_new_radio_nl(struct sk_buff *msg, struct genl_info *info)
 {
 	struct hwsim_new_radio_params param = { 0 };
@@ -6942,6 +7047,21 @@ static int hwsim_new_radio_nl(struct sk_buff *msg, struct genl_info *info)
 	if (info->attrs[HWSIM_ATTR_SUPPORT_BACKGROUND_RADAR])
 		param.background_radar = true;
 
+	if (info->attrs[HWSIM_ATTR_REG_RULES]) {
+		if (info->attrs[HWSIM_ATTR_REG_CUSTOM_REG] ||
+		    info->attrs[HWSIM_ATTR_REG_HINT_ALPHA2] ||
+		    info->attrs[HWSIM_ATTR_REG_STRICT_REG]) {
+			GENL_SET_ERR_MSG(info,
+					 "cannot combine custom regd with other regulatory settings");
+			return -EINVAL;
+		}
+	} else if (info->attrs[HWSIM_ATTR_REG_DFS_REGION]) {
+		NL_SET_ERR_MSG_ATTR(info->extack,
+				    info->attrs[HWSIM_ATTR_REG_DFS_REGION],
+				    "DFS region requires custom regd");
+		return -EINVAL;
+	}
+
 	if (info->attrs[HWSIM_ATTR_REG_HINT_ALPHA2])
 		param.reg_alpha2 =
 			nla_data(info->attrs[HWSIM_ATTR_REG_HINT_ALPHA2]);
@@ -7059,9 +7179,24 @@ static int hwsim_new_radio_nl(struct sk_buff *msg, struct genl_info *info)
 			goto out_free;
 	}
 
+	if (info->attrs[HWSIM_ATTR_REG_RULES]) {
+		struct ieee80211_regdomain *regd;
+
+		regd = hwsim_parse_reg_rules(info->attrs[HWSIM_ATTR_REG_RULES],
+					     info->attrs[HWSIM_ATTR_REG_DFS_REGION],
+					     info->extack);
+		if (IS_ERR(regd)) {
+			ret = PTR_ERR(regd);
+			goto out_free;
+		}
+
+		param.configured_regd = regd;
+	}
+
 	ret = mac80211_hwsim_new_radio(info, &param);
 
 out_free:
+	kfree(param.configured_regd);
 	kfree(hwname);
 	kfree(param.pmsr_capa);
 	return ret;
-- 
2.56.1

