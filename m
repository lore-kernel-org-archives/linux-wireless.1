Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540682;
	b=NJJGSh9gvYqaCjrTwtW1p14GTLTZbmeJGgeXN/Er+rSlEe8vWWxe+zFss/arjkIZO4IO
	 Z5KK18MTrfDSycx7c9MOk2htZRB8fgSOfICHhUqxVlA/PeyQVrqt7tGqDhDeAL72sWeO7
	 RIYOd+DJyBqZMy9lAmjhBDn2GlqZ8cJ/tLvik6h7pPyposCag1jKu6Ym7Q5Z0JX4B8AWi
	 vie9PvSZhR/t7IY2uv51GDiONKTVujHwkcgNARsJtQjw7b6xdG4bTaHFx3I6mFKLi0pBQ
	 1ariFjCPVcDdTZxjMEpen75kRCt6jo6hhWzg4NvFqTAfTOQ81DZxZM63Uuy+07vswpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540682;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=prSsk9x0V1lh+Ba/9iL3EYdJlrvV52OwcKLvlAKgBZQ=;
	b=hYauQ7a+KD0h4li8LC+RhtFfFXwP8yJqsF3DpgYvHIYL6/i3CHnca5JuFG2GbrYmIsMq
	 0uRsrv3EBjdB3kYmrRhiOeeqh6KjCmw22X9gRW4nhm+Q9zMBuoqynbYDsb/zOCNWVgsSX
	 tw9iALxVT/rGE1Oo9Xz214+thWSoE8Bl0AoI8UwLwlEyo7J4aqxn0S3ZXS1jzTyo4hMtH
	 cwCkWlFgOgIhaB18c54xWWZvtXrkY6pknaIwPBqkiNRrCkaMuGkIySRbyp95FcP84pHKn
	 UGJspy0rRyRmtUCTvM5147ph6G+auHwMag8A2tLzn6Jhcc6fmDVvX64Z4yMvwyEZKnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NZdXPWSG;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DF9606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0DF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NZdXPWSG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540682; x=1829076682;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=E5IRlicHV56G8o+0AaxTClMd5xs7B1RQp9rPH5wkJt8=;
  b=NZdXPWSGjzZXd3SONoo05kEHVhqnbbyY5Pfp6gpPVqfIpZf8qPwOm102
   Rbmv8uaaEZQyltEOh9ygHowb2Vykq4IFU1jkd1zlSlc7M/MzmZtxvHXum
   f/JqcItqaXKQ2WpVn0KYkKF7RGvdFik1z+ed/rxIb9lBH0KS9FMaV3HLM
   qp6yRkixTcoJKwjftjILwC5gviHx33woD5PbFuEuGxGRA1dFRhHqBu1BV
   1bHFq/OOon9H9vg/WCO6X4txDK7e7jD0ZcatDVo0s5S75jlT5MPvySZVJ
   SSrthdOuSz5UXZWTmcb8B2aQGsVA+X3uouDKAVF3MbuHgyDYVxuAQ2WoK
   A==;
X-CSE-ConnectionGUID: an8p15FWSnaeM3+AAc3TOQ==
X-CSE-MsgGUID: Jwp0mDkGSpKtfXPepmkWbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813870"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813870"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:22 -0800
X-CSE-ConnectionGUID: 1sVowHHcQAGTNjeT8CRIhA==
X-CSE-MsgGUID: 1PMtTVFNR22g/nlIIanKOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305865"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:19 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 03/14] wifi: iwlwifi: mld: implement partial fixed rate
Date: Thu, 17 Dec 2026 22:52:55 +0200
Message-Id: <20261217225050.2dfde157075d.I2e2e34f048e6e85b830e01f52dbd5dfbd2bd15ce@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
References: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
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

The current partial fixed rate setting in the firmware isn't
really working correctly, by design, since it can't really
distinguish between e.g. MCS 0 and "unset MCS", nor could it,
the FW doesn't even have the HT capabilities of a STA that's
also VHT capable.

Implement a better partial fixed rate setting in debugfs to
configure individual settings, filling in the remaining ones
from what the TLC would do for the selected mode. This takes
quite a bit of code, but we've always had problems with this.

Assisted-by: GithubCopilot:claude-opus-5
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/debugfs.c  | 405 ++++++++++++++++++
 drivers/net/wireless/intel/iwlwifi/mld/tlc.c  |  57 +++
 drivers/net/wireless/intel/iwlwifi/mld/tlc.h  |   9 +-
 3 files changed, 470 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
index d15f7171d2db..a9bb5e4cbd7e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
@@ -1137,6 +1137,409 @@ iwl_dbgfs_link_sta_fixed_rate_v3_write(struct iwl_mld *mld, char *buf,
 	return _iwl_dbgfs_fixed_rate_write(mld, buf, count, data, true);
 }
 
+static const char * const iwl_mld_rate_mod_types[] = {
+	"cck", "ofdm", "ht", "vht", "he", "eht", "uhr",
+};
+
+static const char * const iwl_mld_rate_bws[] = {
+	"20", "40", "80", "160", "320",
+};
+
+static const char * const iwl_mld_rate_types[] = {
+	"su", "ext-su", "mu", "trig",
+};
+
+static const char * const iwl_mld_rate_nss[] = {
+	"1", "2",
+};
+
+static const char * const iwl_mld_rate_ants[] = {
+	"none", "a", "b", "ab",
+};
+
+static int iwl_mld_rate_set_named(u32 *rate, u32 mask, const char *val,
+				  const char * const *tbl, size_t n)
+{
+	int idx = __sysfs_match_string(tbl, n, val);
+
+	if (idx < 0)
+		return idx;
+
+	*rate = (*rate & ~mask) | (idx << __ffs(mask));
+
+	return 0;
+}
+
+static int iwl_mld_rate_set_uint(u32 *rate, u32 mask, const char *val)
+{
+	u32 shift = __ffs(mask);
+	u32 v;
+
+	if (kstrtou32(val, 0, &v) || v > (mask >> shift))
+		return -EINVAL;
+
+	*rate = (*rate & ~mask) | (v << shift);
+
+	return 0;
+}
+
+static const struct iwl_mld_rate_key {
+	const char *key;
+	u32 mask;
+	const char * const *tbl;
+	u8 tbl_size;
+} iwl_mld_rate_keys[] = {
+#define IWL_MLD_RATE_KEY(_key, _mask, _tbl)				\
+	{ .key = _key, .mask = _mask, .tbl = _tbl,			\
+	  .tbl_size = ARRAY_SIZE(_tbl) }
+	IWL_MLD_RATE_KEY("mod", RATE_MCS_MOD_TYPE_MSK, iwl_mld_rate_mod_types),
+	IWL_MLD_RATE_KEY("bw", RATE_MCS_CHAN_WIDTH_MSK, iwl_mld_rate_bws),
+	IWL_MLD_RATE_KEY("type", RATE_MCS_HE_TYPE_MSK, iwl_mld_rate_types),
+	IWL_MLD_RATE_KEY("nss", RATE_MCS_NSS_MSK, iwl_mld_rate_nss),
+	IWL_MLD_RATE_KEY("ant", RATE_MCS_ANT_MSK, iwl_mld_rate_ants),
+#undef IWL_MLD_RATE_KEY
+	{ .key = "mcs", .mask = RATE_MCS_CODE_MSK },
+	{ .key = "gi", .mask = RATE_MCS_HE_GI_LTF_MSK },
+	{ .key = "ldpc", .mask = RATE_MCS_LDPC_MSK },
+	{ .key = "dcm", .mask = RATE_HE_DUAL_CARRIER_MODE_MSK },
+	{ .key = "extltf", .mask = RATE_MCS_EHT_EXTRA_LTF_MSK },
+};
+
+static int iwl_mld_rate_check_dcm(u32 rate)
+{
+	bool dcm = rate & RATE_HE_DUAL_CARRIER_MODE_MSK;
+	u32 mod = rate & RATE_MCS_MOD_TYPE_MSK;
+	u32 mcs = rate & RATE_MCS_CODE_MSK;
+
+	switch (mod) {
+	case RATE_MCS_MOD_TYPE_HE:
+		/* DCM only with MCS 0 here */
+		if (mcs && dcm)
+			return -EINVAL;
+		break;
+	case RATE_MCS_MOD_TYPE_EHT:
+	case RATE_MCS_MOD_TYPE_UHR:
+		if (dcm != (mcs == 14 || mcs == 15))
+			return -EINVAL;
+		/* MCS 14 is only defined from 80 MHz up */
+		if (mcs == 14 &&
+		    (rate & RATE_MCS_CHAN_WIDTH_MSK) < RATE_MCS_CHAN_WIDTH_80)
+			return -EINVAL;
+		break;
+	default:
+		if (dcm)
+			return -EINVAL;
+		break;
+	}
+
+	if (dcm && hweight32(rate & RATE_MCS_ANT_MSK) > 1)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int iwl_mld_tlc_best_mcs(u32 mcs_bitmap)
+{
+	static const u8 by_speed[] = {
+		/* 14 and 15 are special - ignore them here */
+		13, 12, 11, 10, 9, 8, 23, 7, 6, 5, 20, 4, 19, 3, 2, 17, 1, 0,
+	};
+
+	for (int i = 0; i < ARRAY_SIZE(by_speed); i++)
+		if (mcs_bitmap & BIT(by_speed[i]))
+			return by_speed[i];
+
+	return -ENOENT;
+}
+
+static enum iwl_tlc_mng_cfg_mode iwl_mld_tlc_mode_from_rate(u32 rate)
+{
+	switch (rate & RATE_MCS_MOD_TYPE_MSK) {
+	case RATE_MCS_MOD_TYPE_HT:
+		return IWL_TLC_MNG_MODE_HT;
+	case RATE_MCS_MOD_TYPE_VHT:
+		return IWL_TLC_MNG_MODE_VHT;
+	case RATE_MCS_MOD_TYPE_HE:
+		return IWL_TLC_MNG_MODE_HE;
+	case RATE_MCS_MOD_TYPE_EHT:
+		return IWL_TLC_MNG_MODE_EHT;
+	case RATE_MCS_MOD_TYPE_UHR:
+		return IWL_TLC_MNG_MODE_UHR;
+	default:
+		return IWL_TLC_MNG_MODE_NON_HT;
+	}
+}
+
+/* fill in the fields that weren't given from what TLC would negotiate */
+static int iwl_mld_tlc_fill_rate(struct iwl_mld *mld,
+				 struct ieee80211_link_sta *link_sta,
+				 u32 *rate, u32 set, u32 *sta_max_bw)
+{
+	enum iwl_tlc_mng_cfg_mode mode = IWL_TLC_MNG_MODE_UHR;
+	struct iwl_tlc_config_cmd cmd = {};
+	int bw_idx, nss, ret, rate_bw;
+
+	/* without a requested mode UHR just means "don't restrict" */
+	if (set & RATE_MCS_MOD_TYPE_MSK)
+		mode = iwl_mld_tlc_mode_from_rate(*rate);
+
+	ret = iwl_mld_build_tlc_cmd_for_link_sta(mld, link_sta, mode, &cmd);
+	if (ret)
+		return ret;
+
+	/* the mode can come out lower than requested, e.g. no HT on 6 GHz */
+	if (set & RATE_MCS_MOD_TYPE_MSK && cmd.mode != mode)
+		return -EINVAL;
+
+	if (!cmd.chains)
+		return -EINVAL;
+
+	/* capture max bandwidth (in FW rate format) first for later checks */
+	*sta_max_bw = u32_encode_bits(cmd.max_ch_width,
+				      RATE_MCS_CHAN_WIDTH_MSK);
+
+	if (!(set & RATE_MCS_ANT_MSK))
+		*rate |= u32_encode_bits(cmd.chains, RATE_MCS_ANT_MSK);
+
+	if (cmd.mode == IWL_TLC_MNG_MODE_NON_HT) {
+		u16 non_ht = le16_to_cpu(cmd.non_ht_rates);
+
+		/* bits 0-3 are the CCK rates, bits 4-11 the OFDM ones */
+		if (!(set & RATE_MCS_MOD_TYPE_MSK) && (non_ht & ~GENMASK(3, 0)))
+			*rate |= RATE_MCS_MOD_TYPE_LEGACY_OFDM;
+
+		if (*rate & RATE_MCS_MOD_TYPE_MSK)
+			non_ht >>= 4;
+		else
+			non_ht &= GENMASK(3, 0);
+
+		if (!non_ht)
+			return -EINVAL;
+
+		if (!(set & RATE_MCS_CODE_MSK))
+			*rate |= u32_encode_bits(fls(non_ht) - 1,
+						 RATE_MCS_CODE_MSK);
+
+		return 0;
+	}
+
+	switch (cmd.mode) {
+	case IWL_TLC_MNG_MODE_HT:
+		*rate |= RATE_MCS_MOD_TYPE_HT;
+		break;
+	case IWL_TLC_MNG_MODE_VHT:
+		*rate |= RATE_MCS_MOD_TYPE_VHT;
+		break;
+	case IWL_TLC_MNG_MODE_HE:
+		*rate |= RATE_MCS_MOD_TYPE_HE;
+		break;
+	case IWL_TLC_MNG_MODE_EHT:
+		*rate |= RATE_MCS_MOD_TYPE_EHT;
+		break;
+	case IWL_TLC_MNG_MODE_UHR:
+		*rate |= RATE_MCS_MOD_TYPE_UHR;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!(set & RATE_MCS_CHAN_WIDTH_MSK))
+		*rate |= *sta_max_bw;
+
+	rate_bw = u32_get_bits(*rate, RATE_MCS_CHAN_WIDTH_MSK);
+	switch (rate_bw) {
+	case IWL_TLC_MNG_CH_WIDTH_160MHZ:
+		bw_idx = IWL_TLC_MCS_PER_BW_160;
+		break;
+	case IWL_TLC_MNG_CH_WIDTH_320MHZ:
+		bw_idx = IWL_TLC_MCS_PER_BW_320;
+		break;
+	default:
+		bw_idx = IWL_TLC_MCS_PER_BW_80;
+		break;
+	}
+
+	if (!(set & RATE_MCS_NSS_MSK) && hweight8(cmd.chains) > 1 &&
+	    cmd.ht_rates[IWL_TLC_NSS_2][bw_idx])
+		*rate |= RATE_MCS_NSS_MSK;
+
+	nss = *rate & RATE_MCS_NSS_MSK ? IWL_TLC_NSS_2 : IWL_TLC_NSS_1;
+
+	if (!(set & RATE_MCS_CODE_MSK)) {
+		ret = iwl_mld_tlc_best_mcs(le32_to_cpu(cmd.ht_rates[nss][bw_idx]));
+		if (ret < 0)
+			return ret;
+
+		*rate |= u32_encode_bits(ret, RATE_MCS_CODE_MSK);
+	}
+
+	if (!(set & RATE_MCS_HE_GI_LTF_MSK)) {
+		if (cmd.mode >= IWL_TLC_MNG_MODE_HE)
+			*rate |= u32_encode_bits(1, RATE_MCS_HE_GI_LTF_MSK);
+		else if (cmd.sgi_ch_width_supp & BIT(rate_bw))
+			*rate |= RATE_MCS_SGI_MSK;
+	}
+
+	if (!(set & RATE_MCS_LDPC_MSK) &&
+	    le16_to_cpu(cmd.flags) & IWL_TLC_MNG_CFG_FLAGS_LDPC_MSK)
+		*rate |= RATE_MCS_LDPC_MSK;
+
+	return 0;
+}
+
+static ssize_t
+iwl_dbgfs_link_sta_partial_fixed_rate_write(struct iwl_mld *mld, char *buf,
+					    size_t count, void *data)
+{
+	u32 rate = 0, set = 0, valid_mcs, max_bw, max_gi, sta_max_bw;
+	struct ieee80211_link_sta *link_sta = data;
+	struct iwl_mld_link_sta *mld_link_sta;
+	char pretty_rate[100];
+	char *pos, *tok;
+	int ret;
+
+	mld_link_sta = iwl_mld_link_sta_from_mac80211(link_sta);
+	if (WARN_ON(!mld_link_sta))
+		return -EINVAL;
+
+	if (iwl_mld_dbgfs_fw_cmd_disabled(mld))
+		return -EIO;
+
+	pos = strim(buf);
+
+	if (!strcmp(pos, "off"))
+		goto send;
+
+	while ((tok = strsep(&pos, " \t\n"))) {
+		const struct iwl_mld_rate_key *k = NULL;
+		char *val = tok;
+		char *key = strsep(&val, "=");
+
+		if (!*key)
+			continue;
+
+		if (!val)
+			return -EINVAL;
+
+		for (int i = 0; i < ARRAY_SIZE(iwl_mld_rate_keys); i++) {
+			if (!strcmp(key, iwl_mld_rate_keys[i].key)) {
+				k = &iwl_mld_rate_keys[i];
+				break;
+			}
+		}
+
+		if (!k)
+			return -EINVAL;
+
+		if (k->tbl)
+			ret = iwl_mld_rate_set_named(&rate, k->mask, val,
+						     k->tbl, k->tbl_size);
+		else
+			ret = iwl_mld_rate_set_uint(&rate, k->mask, val);
+
+		if (ret)
+			return ret;
+
+		set |= k->mask;
+	}
+
+	ret = iwl_mld_tlc_fill_rate(mld, link_sta, &rate, set, &sta_max_bw);
+	if (ret)
+		return ret;
+
+	/*
+	 * Do some validation so firmware doesn't get too much garbage, but
+	 * this doesn't check everything against the STA capabilities again
+	 * (whatever fields weren't set get to be set per capabilities.)
+	 */
+
+	switch (rate & RATE_MCS_MOD_TYPE_MSK) {
+	case RATE_MCS_MOD_TYPE_CCK:
+		if (rate & RATE_MCS_NSS_MSK)
+			return -EINVAL;
+		/* long preamble only for 1 Mbps == 0 */
+		if (rate & RATE_MCS_SGI_MSK &&
+		    !(rate & RATE_MCS_CODE_MSK))
+			return -EINVAL;
+		valid_mcs = GENMASK(3, 0);
+		max_bw = RATE_MCS_CHAN_WIDTH_20;
+		max_gi = 1;
+		break;
+	case RATE_MCS_MOD_TYPE_LEGACY_OFDM:
+		if (rate & RATE_MCS_NSS_MSK)
+			return -EINVAL;
+		valid_mcs = GENMASK(7, 0);
+		max_bw = RATE_MCS_CHAN_WIDTH_20;
+		max_gi = 0;
+		break;
+	case RATE_MCS_MOD_TYPE_HT:
+		/* translate HT MCSes 8-15 to 2 NSS FW format */
+		if (u32_get_bits(rate, RATE_MCS_CODE_MSK) >= 8) {
+			rate |= RATE_MCS_NSS_MSK;
+			rate &= ~BIT(3);
+		}
+		valid_mcs = GENMASK(7, 0);
+		max_bw = RATE_MCS_CHAN_WIDTH_40;
+		max_gi = 1;
+		break;
+	case RATE_MCS_MOD_TYPE_VHT:
+		if (u32_get_bits(rate, RATE_MCS_CODE_MSK) == 9 &&
+		    (rate & RATE_MCS_CHAN_WIDTH_MSK) == RATE_MCS_CHAN_WIDTH_20)
+			return -EINVAL;
+		valid_mcs = GENMASK(9, 0);
+		max_bw = RATE_MCS_CHAN_WIDTH_160;
+		max_gi = 1;
+		break;
+	case RATE_MCS_MOD_TYPE_HE:
+		valid_mcs = GENMASK(11, 0);
+		max_bw = RATE_MCS_CHAN_WIDTH_160;
+		max_gi = 4;
+		break;
+	case RATE_MCS_MOD_TYPE_EHT:
+		valid_mcs = GENMASK(15, 0);
+		max_bw = RATE_MCS_CHAN_WIDTH_320;
+		max_gi = 3;
+		break;
+	case RATE_MCS_MOD_TYPE_UHR:
+		valid_mcs = GENMASK(15, 0) |
+			    BIT(17) | BIT(19) |
+			    BIT(20) | BIT(23);
+		max_bw = RATE_MCS_CHAN_WIDTH_320;
+		max_gi = 3;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (hweight32(rate & RATE_MCS_ANT_MSK) <
+	    u32_get_bits(rate, RATE_MCS_NSS_MSK) + 1)
+		return -EINVAL;
+
+	if (!(BIT(rate & RATE_MCS_CODE_MSK) & valid_mcs))
+		return -EINVAL;
+
+	if ((rate & RATE_MCS_CHAN_WIDTH_MSK) > min(max_bw, sta_max_bw))
+		return -EINVAL;
+
+	if (u32_get_bits(rate, RATE_MCS_HE_GI_LTF_MSK) > max_gi)
+		return -EINVAL;
+
+	ret = iwl_mld_rate_check_dcm(rate);
+	if (ret)
+		return ret;
+
+send:
+	ret = iwl_mld_send_tlc_dhc(mld, mld_link_sta->fw_id,
+				   IWL_TLC_DEBUG_FIXED_RATE, rate);
+
+	rs_pretty_print_rate(pretty_rate, sizeof(pretty_rate), rate);
+
+	IWL_DEBUG_RATE(mld, "sta_id %d rate %s, ret:%d\n",
+		       mld_link_sta->fw_id, pretty_rate, ret);
+
+	return ret ? : count;
+}
+
 static ssize_t iwl_dbgfs_link_sta_tlc_dhc_write(struct iwl_mld *mld, char *buf,
 						size_t count, void *data)
 {
@@ -1193,6 +1596,7 @@ iwl_dbgfs_link_sta_fw_id_read(struct ieee80211_link_sta *link_sta,
 LINK_STA_WIPHY_DEBUGFS_WRITE_OPS(tlc_dhc, 64);
 LINK_STA_WIPHY_DEBUGFS_WRITE_OPS(fixed_rate, 64);
 LINK_STA_WIPHY_DEBUGFS_WRITE_OPS(fixed_rate_v3, 64);
+LINK_STA_WIPHY_DEBUGFS_WRITE_OPS(partial_fixed_rate, 128);
 LINK_STA_DEBUGFS_READ_OPS(fw_id, 64);
 
 void iwl_mld_add_link_sta_debugfs(struct ieee80211_hw *hw,
@@ -1202,6 +1606,7 @@ void iwl_mld_add_link_sta_debugfs(struct ieee80211_hw *hw,
 {
 	LINK_STA_DEBUGFS_ADD_FILE(fixed_rate, dir, 0200);
 	LINK_STA_DEBUGFS_ADD_FILE(fixed_rate_v3, dir, 0200);
+	LINK_STA_DEBUGFS_ADD_FILE(partial_fixed_rate, dir, 0200);
 	LINK_STA_DEBUGFS_ADD_FILE(tlc_dhc, dir, 0200);
 	LINK_STA_DEBUGFS_ADD_FILE(fw_id, dir, 0400);
 }
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
index dcf7d27d2330..9919424e966b 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
@@ -844,6 +844,63 @@ iwl_mld_tlc_capa_from_link(struct iwl_mld *mld, struct ieee80211_vif *vif,
 	return 0;
 }
 
+#ifdef CONFIG_IWLWIFI_DEBUGFS
+/* build the command we'd configure TLC with, but don't send it */
+int iwl_mld_build_tlc_cmd_for_link_sta(struct iwl_mld *mld,
+				       struct ieee80211_link_sta *link_sta,
+				       enum iwl_tlc_mng_cfg_mode max_mode,
+				       struct iwl_tlc_config_cmd *cmd)
+{
+	struct iwl_mld_sta *mld_sta = iwl_mld_sta_from_mac80211(link_sta->sta);
+	struct ieee80211_vif *vif = mld_sta->vif;
+	struct ieee80211_chanctx_conf *chan_ctx;
+	struct iwl_mld_tlc_sta_capa capa = {};
+	struct ieee80211_bss_conf *link_conf;
+	int ret;
+
+	lockdep_assert_wiphy(mld->wiphy);
+
+	link_conf = link_conf_dereference_protected(vif, link_sta->link_id);
+
+	ret = iwl_mld_tlc_capa_from_link(mld, vif, link_conf,
+					 link_sta, &chan_ctx, &capa);
+	if (ret)
+		return ret;
+
+	iwl_mld_tlc_capa_from_link_sta(mld, chan_ctx, link_sta, &capa);
+
+	/*
+	 * Drop the capabilities above the requested mode, so that the command
+	 * is built for that mode with the MCS bitmaps that belong to it. The
+	 * resulting mode can still be lower, e.g. no HT on 6 GHz, the caller
+	 * has to check cmd->mode for that.
+	 */
+	switch (max_mode) {
+	case IWL_TLC_MNG_MODE_NON_HT:
+		capa.ht_cap = NULL;
+		fallthrough;
+	case IWL_TLC_MNG_MODE_HT:
+		capa.vht_cap = NULL;
+		fallthrough;
+	case IWL_TLC_MNG_MODE_VHT:
+		capa.he_cap = NULL;
+		fallthrough;
+	case IWL_TLC_MNG_MODE_HE:
+		capa.eht_cap = NULL;
+		fallthrough;
+	case IWL_TLC_MNG_MODE_EHT:
+		capa.uhr_cap = NULL;
+		fallthrough;
+	case IWL_TLC_MNG_MODE_UHR:
+		break;
+	}
+
+	iwl_mld_build_tlc_cmd(mld, vif, mld_sta, &capa, 0, 0, cmd);
+
+	return 0;
+}
+#endif /* CONFIG_IWLWIFI_DEBUGFS */
+
 void iwl_mld_config_tlc_link(struct iwl_mld *mld,
 			     struct ieee80211_vif *vif,
 			     struct ieee80211_bss_conf *link_conf,
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tlc.h b/drivers/net/wireless/intel/iwlwifi/mld/tlc.h
index c7ff209c9ab6..6659cb88afa2 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tlc.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tlc.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause */
 /*
- * Copyright (C) 2024 Intel Corporation
+ * Copyright (C) 2024, 2026 Intel Corporation
  */
 #ifndef __iwl_mld_tlc_h__
 #define __iwl_mld_tlc_h__
@@ -20,6 +20,13 @@ void iwl_mld_handle_tlc_notif(struct iwl_mld *mld,
 
 int iwl_mld_send_tlc_dhc(struct iwl_mld *mld, u8 sta_id, u32 type, u32 data);
 
+#ifdef CONFIG_IWLWIFI_DEBUGFS
+int iwl_mld_build_tlc_cmd_for_link_sta(struct iwl_mld *mld,
+				       struct ieee80211_link_sta *link_sta,
+				       enum iwl_tlc_mng_cfg_mode max_mode,
+				       struct iwl_tlc_config_cmd *cmd);
+#endif
+
 void iwl_mld_tlc_update_phy(struct iwl_mld *mld, struct ieee80211_vif *vif,
 			    struct ieee80211_bss_conf *link_conf);
 
-- 
2.34.1

