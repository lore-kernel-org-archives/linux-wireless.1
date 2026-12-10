Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917369;
	b=lmIY24IJ+pysnya4CQaUBx7vAeqwaNLcJ3lQcilw0pGKe3DYOcQFyOAbqCs/VLIa2cZm
	 69rI1//ZiHHwNE50AwWwDKzeoEVofW8a4rcufMVA1Kz/WgBq4Tk514p90Z37E8Etd2gqN
	 2tRl1ZKN10iYjlcqlAhkHlEn51qJR6pmRl1Vyyd854H4iXL0VFTTSw07jwgNvT5Yels9p
	 NM668l11n+M5ZZXk03+2f3JofZLhZZiMeLAZdjxKwIvVgCkMktdw80BBjpZck0nU0ygt4
	 VxoIUDytT4vwKMhrIYbK0uYkVWlH1o6J3uCfOaQ8YwSzz9+AAHQwIO1aLNh9GG5atlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917369;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=pjlQK7UajCLZZIJq4dpxt0IKVXrKn5HrGZQXT0p8G5w=;
	b=w3c0AwDVoquzAJCu1r7paImpCJdYEFen2bydn/k1jdavxHjuxaOFN3H/Noa4GmMBFZe6
	 /fiqVmA9QiIZepuUP83KRU2fWHZNungsRv9bXcz2Q0myXw5NR5W/h4wyiM3Ijv4HRSTTB
	 gaXESFa6hvpDrkyVlFClbqH50tp+9nzA8TXrn5qpm9z2D+uGG+QMwXpTIfE1F+Hou4FzD
	 VRK3MHfKMFBEMPj676rwNlHmwXMp070e8pRQtMeMMRn9SXBwmilGBU/Bef7pp6i1wtkLl
	 5/BdNrE806hNlErZ8HeEAITwnlWwZfFtYuaLJUznFgqS+2a1S8VdIFINJPufOM9DCpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AK03Veev;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5FE606A325
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5FE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AK03Veev
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917369; x=1828453369;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=pjlQK7UajCLZZIJq4dpxt0IKVXrKn5HrGZQXT0p8G5w=;
  b=AK03Veevm40UiwnHK3xYlodVjVq27ElmvqKxBHs1kPCSsc3gtC6AJurc
   SG6iFXr1Uzfys+ARL1Zn7LyyGju1egFh+EatsIqEkKMzOUrKXyjctoM5Q
   ThNUGO6Ti08wutOu40fBCTySe11tLHstA6rBbKLjzTGibWPG7i3qkpDyB
   y9viX2C/7OUWtZVuedxHMVV+pSGaBmw37WLiyHiWEm9rQNnFW+m8ocarT
   51Zdq/pX15j7veHosXUka+2yjYFr7k7oarhHInw9BMrYfLd+do3fb5nn7
   Vvt+NC37wICW15LLcaXTa/A/Ycn7zPaIqfJnTZBbaWedfk2i89YNS5L1s
   A==;
X-CSE-ConnectionGUID: Bjqj45LLQxC/O8dk8XXUTQ==
X-CSE-MsgGUID: BYMP42x5RgiZWzwVsJx+zA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831584"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831584"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:49 -0800
X-CSE-ConnectionGUID: YPbwWc6mTz61ZYQ5dXR7ww==
X-CSE-MsgGUID: 0kSKVXbwR1ClkzOBnNlb4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097472"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:47 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	nathan errera <nathan.errera@intel.com>
Subject: [PATCH iwlwifi-next 09/15] wifi: iwlwifi: mld: nan: support Instant Communication
Date: Thu, 10 Dec 2026 17:44:20 +0200
Message-Id: <20261210174221.1cd132be5c1c.I072ca950e4400557b046dfece8c35037f767419d@changeid>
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

Version 3 of the NAN configuration command adds a flag to enable
Instant Communication (IC), in which the FW joins a cluster without
the initial NAN scan, sends discovery beacons regardless of its NAN
role, and forwards the received NAN beacons to the host.

Advertise IC support when the FW supports version 3 of the NAN
configuration command, and set the flag when IC is requested. No RX
change is needed, as the NAN beacons are delivered as regular frames
and mac80211 passes them to the NAN interface when IC is enabled.

Signed-off-by: nathan errera <nathan.errera@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c | 3 +++
 drivers/net/wireless/intel/iwlwifi/mld/nan.c      | 5 ++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index 3f458f919c2a..b83f2d464f38 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -280,6 +280,9 @@ static void iwl_mld_hw_set_nan(struct iwl_mld *mld)
 
 	hw->wiphy->nan_capa.flags = WIPHY_NAN_FLAGS_CONFIGURABLE_SYNC |
 				    WIPHY_NAN_FLAGS_USERSPACE_DE;
+	if (iwl_fw_lookup_cmd_ver(mld->fw, WIDE_ID(MAC_CONF_GROUP, NAN_CFG_CMD),
+				  0) >= 3)
+		hw->wiphy->nan_capa.flags |= WIPHY_NAN_FLAGS_INSTANT_COMM;
 
 	hw->wiphy->nan_capa.op_mode = NAN_OP_MODE_PHY_MODE_VHT |
 				      NAN_OP_MODE_PHY_MODE_HE |
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index 65203c3a7d67..80f576f7d638 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -163,7 +163,10 @@ static int iwl_mld_nan_config(struct iwl_mld *mld,
 			cpu_to_le32(IWL_NAN_DISOVERY_BEACON_INTERNVAL_TU);
 
 	if (conf->enable_dw_notification)
-		cmd.flags = IWL_NAN_FLAG_DW_END_NOTIF_ENABLED;
+		cmd.flags |= IWL_NAN_FLAG_DW_END_NOTIF_ENABLED;
+
+	if (conf->instant_comm)
+		cmd.flags |= IWL_NAN_FLAG_INSTANT_COMM_ENABLED;
 
 	/* 2 GHz band must be supported */
 	cmd.band_config[IWL_NAN_BAND_2GHZ].rssi_close =
-- 
2.34.1

