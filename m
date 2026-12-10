Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917365;
	b=NFgW8Nf+ZJJxa5Pi4Ls/olX2rMqYmv9ytE5VtZ12b6kwSivw0UhzyLa99YzFax6U82Qa
	 JCsHQ8WhrV2yItK/eGzDLr1DeUrCH/sC2OmVtzmOV6sx6ud/hSA+umcfeM1yrKewTm9NM
	 Zz3kNE/P9SHb5TJqyVAqmrTk+c4dd3HwwoQdd1uXJWMfsjHRJ1U+F5RnNBY+clTKknkWB
	 Cu5u3ZqABTdV2VLU58KwTppvliuIiRtr7e3ReLeXy8qytxq+wwzsqlsQjpOLuD3mvgLK6
	 hQ81oq3AymxvYDD7OZ9sPX3f32uk2Y1q8NUvddbPecpvybKu9LPnqBrSit/YZ+hPFgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917365;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=qvBEBXOnSZefEWvATfIATNgwWvPQ6TZsUO8W4Em8hKk=;
	b=ir6SFD53iFfvz6vWyTIuHT0XALxt4czPJeAcpamdy+Ubukc1O2CqvO6GoRNWsMeX74eu
	 5Xxh6qZr1tkg1IMvlL0TAo05QOGmlfOQrxMB00ySLe1FQpGDP/Mx3302XYFHtyvJngJz/
	 lUMHtOQo8g6vUIHBtfS4WPk1wdGVM8g36csE23FnlwzkVAqdi1BJGCE0qgrsRHiKj1+/+
	 3JGBgphOTk4N0/hlJPrA6nb7WHYLSjmKqxAJvek+ecZ6qMAgW9J5L9xpwqLIcTgEN2LZe
	 eLyqcVwJgc4N9+dvwLzUa1H7Z7Xz6RoHqu/lIwI/7SNMGfND+geeSFYoSJWkMERmxaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ovu5763A;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CEE606A336
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CEE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ovu5763A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917364; x=1828453364;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qvBEBXOnSZefEWvATfIATNgwWvPQ6TZsUO8W4Em8hKk=;
  b=Ovu5763Aa45QU4QyfwOZ/f5GOz52woSF33NiJG99dvGMkzQOD6v/fcd9
   v9N/qn+TN9dTSoPrLwHgeXUmmAsu7mdg4uz5j4uRhD32BjgxmbgqvtteE
   IkzpqiHYYJbEr5oBX4ihYLTRzhK8dVsW5UWR+RvldYteeOMY3HpiDtbXN
   0TWdPHNA1/9Fi6dqaj8/dmTXSVQ3pT1rXnHss0Qyt2Fg4u+AQbc90G1vl
   w5VjChzLFe/Qw/0qkpPE74lzqWXKuL48iYymJ308FFRvT1V+JgUUNFnOP
   IQmVnnwJpiO83StDUsKCZkkNfQhka0vpoOAm+IwZJslogUx/6BXz+XXYS
   Q==;
X-CSE-ConnectionGUID: b3EWE4r8S/25aGVgexkpPg==
X-CSE-MsgGUID: AF3WrnMjRqW07l3WYc+9hQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831553"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831553"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:44 -0800
X-CSE-ConnectionGUID: Ln5IKmfRQluOl6tzWHzsow==
X-CSE-MsgGUID: ABoBKCtAT563nFzdysxnqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097460"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:43 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	nathan errera <nathan.errera@intel.com>
Subject: [PATCH iwlwifi-next 06/15] wifi: iwlwifi: mld: nan: don't pass NAN vendor elements to the FW
Date: Thu, 10 Dec 2026 17:44:17 +0200
Message-Id: <20261210174221.3fa18526da4e.Ie72876a6d73c0df896c87a811baf1383fb0d7d3d@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
References: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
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

From: nathan errera <nathan.errera@intel.com>

A NAN beacon carries only the NAN element, and any vendor information
is carried in NAN attributes inside it, so there is no need to add
vendor elements to the NAN beacons. Pass only the extra NAN attributes
to the FW.

Signed-off-by: nathan errera <nathan.errera@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/nan.c | 28 ++++----------------
 1 file changed, 5 insertions(+), 23 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index 83446dda0920..99c3bcc25973 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -26,7 +26,8 @@ bool iwl_mld_nan_supported(struct iwl_mld *mld)
 
 static int iwl_mld_nan_send_config_cmd(struct iwl_mld *mld,
 				       struct iwl_nan_config_cmd *cmd,
-				       u8 *beacon_data, size_t beacon_data_len)
+				       const u8 *beacon_data,
+				       size_t beacon_data_len)
 {
 	struct iwl_host_cmd hcmd = {
 		.id = WIDE_ID(MAC_CONF_GROUP, NAN_CFG_CMD),
@@ -122,7 +123,6 @@ static int iwl_mld_nan_config(struct iwl_mld *mld,
 	struct iwl_nan_config_cmd cmd = {
 		.action = cpu_to_le32(action),
 	};
-	u8 *data __free(kfree) = NULL;
 
 	lockdep_assert_wiphy(mld->wiphy);
 
@@ -170,28 +170,10 @@ static int iwl_mld_nan_config(struct iwl_mld *mld,
 			conf->band_cfgs[NL80211_BAND_5GHZ].awake_dw_interval;
 	}
 
-	if (conf->extra_nan_attrs_len || conf->vendor_elems_len) {
-		data = kmalloc(conf->extra_nan_attrs_len +
-			       conf->vendor_elems_len, GFP_KERNEL);
-		if (!data)
-			return -ENOMEM;
+	cmd.nan_attr_len = cpu_to_le32(conf->extra_nan_attrs_len);
 
-		cmd.nan_attr_len = cpu_to_le32(conf->extra_nan_attrs_len);
-		cmd.nan_vendor_elems_len = cpu_to_le32(conf->vendor_elems_len);
-
-		if (conf->extra_nan_attrs_len)
-			memcpy(data, conf->extra_nan_attrs,
-			       conf->extra_nan_attrs_len);
-
-		if (conf->vendor_elems_len)
-			memcpy(data + conf->extra_nan_attrs_len,
-			       conf->vendor_elems,
-			       conf->vendor_elems_len);
-	}
-
-	return iwl_mld_nan_send_config_cmd(mld, &cmd, data,
-					   conf->extra_nan_attrs_len +
-					   conf->vendor_elems_len);
+	return iwl_mld_nan_send_config_cmd(mld, &cmd, conf->extra_nan_attrs,
+					   conf->extra_nan_attrs_len);
 }
 
 int iwl_mld_start_nan(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
-- 
2.34.1

