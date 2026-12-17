Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540692;
	b=pOdmMOhm1CcGocZQecmQ2lVS158/PelE5NEF44kwYmOX7uw/mLESncSRM+6u1y9JH8OM
	 9ntt7X2bjADKE45njNTCwsXzmjdPoNTvTCBU5kk0crtXgJ6HbGeU1UXvcK7B5nJTznd5O
	 MK3TmJ7KCto3Yl1WSKsHtp7/YzNjzRk6/aipNZAkKm6jNtjnMRZvQNYw+886Usy6IGLlG
	 pQbvy8hMh+6HnwLsgmh9VY7Ue2T0/aMmq9FDD7RgBx4Gr9zZjgyn5A5LRAxks4InKFs49
	 K4mTQ7shfGvU1GOoZ6Pk1saqZjAyg1nBW5+7WlWbeH5i+VBz9yvro9wwWaAYw6pvy/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540692;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=zXxTM/Uwh5/reS1waN2Dke4TxcRlgf2cvCS+LBtxDW4=;
	b=Scpq6t9aiQli7UhTW2EH9Vub+ehscgdgG10AYEQSlT9cH+rLra/k71ebcXZyK7iASyqK
	 t7Ul2dPw4ObK9rTxjW9WwNqbSGx5eDVIxce6Ti7IxTNkBEJF4D7XIa9NlSukPNfnuHmNV
	 B8u6G692qA/3qkiwi381RipprX8F3eYUAkAUQGHrC/8j2JG+hY74IMi5W2G2NTwbae4WK
	 CeeEeH1ixU5pCghm4TbX7OLY1Xqgtn5I1XljwsrxSlAfXaWHPBwWk8cU9AEMntwEut03J
	 +E5VjfMGelGNboESdeMzeuZ9V6bpRlkamARHGwOCjAvAdQT7m/pMsqBrImZbSnamPDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IO5l9lPD;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB79F606A32E
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB79F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IO5l9lPD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540692; x=1829076692;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=smQm/zAnxsJFcBhBSHpOUCfDI/ZMQFrgSH/gticzqEc=;
  b=IO5l9lPDUSHUbF475Jujary9ntjRktfOdG1EzdcaLRWxrkKLgS6KVmh8
   ayeIP89SlK3pk242RfqC7ZQLTKXa3BKh+S6izYN+9y5sz9mYoU+68WgAB
   6YPKo+FQfpvFvyZS/QTo2p0YMURR6m+D32sRLn222RT4rmnE6hi1oGiyH
   72LMfUMoPQXPqtICAX5X7hMOppL/eKcBZE21zgso2IzP6upn/cYkXIepp
   n8RlUA/qOEI9gkkp2DAUtEv3v2ufihCJtXf3Vib43xZ8ShSVllvhY7mmG
   hMBdxDdTzLTNQaoqA+nP17PfiTJSAnLX/bZ45S6qEpjqTiW2yxtDCsmWm
   Q==;
X-CSE-ConnectionGUID: LHzocmvXTp6LQhEZE1Ge6A==
X-CSE-MsgGUID: OGxwh60kRpuxzx/b88eh8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813882"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813882"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:32 -0800
X-CSE-ConnectionGUID: E0g+KSTRTqS5CCrL3HssiA==
X-CSE-MsgGUID: vmUSUcFFSDKX/6ZFeZSFvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305927"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:30 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Daniel Gabay <daniel.gabay@intel.com>
Subject: [PATCH iwlwifi-next 09/14] wifi: iwlwifi: introduce the operational part3 statistics notification
Date: Thu, 17 Dec 2026 22:53:01 +0200
Message-Id: <20261217225050.9437a8bd8d02.Ib97077a40d6253f499fda6de866400e46672b19f@changeid>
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

From: Daniel Gabay <daniel.gabay@intel.com>

Introduce the firmware API of the operational part3 statistics
notification.

Signed-off-by: Daniel Gabay <daniel.gabay@intel.com>

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/fw/api/commands.h  |  6 ++++
 .../net/wireless/intel/iwlwifi/fw/api/stats.h | 36 +++++++++++++++++++
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |  1 +
 3 files changed, 43 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/commands.h b/drivers/net/wireless/intel/iwlwifi/fw/api/commands.h
index dbb0e7c194df..1cb092cfde25 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/commands.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/commands.h
@@ -660,6 +660,12 @@ enum iwl_statistics_subcmd_ids {
 	 *	statistics &struct iwl_system_statistics_part1_notif_oper
 	 */
 	STATISTICS_OPER_PART1_NOTIF = 0x1,
+
+	/**
+	 * @STATISTICS_OPER_PART3_NOTIF: Notification about operational part3
+	 *	statistics &struct iwl_system_statistics_part3_notif_oper
+	 */
+	STATISTICS_OPER_PART3_NOTIF = 0x3,
 };
 
 #endif /* __iwl_fw_api_commands_h__ */
diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/stats.h b/drivers/net/wireless/intel/iwlwifi/fw/api/stats.h
index e3bf5d08c7e7..d1e94d742e94 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/stats.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/stats.h
@@ -532,6 +532,31 @@ struct iwl_stats_ntfy_part1_per_link {
 	__le32 beacon_filtered;
 } __packed; /* STATISTICS_FW_NTFY_OPERATIONAL_PART1_PER_LINK_API_S_VER_1 */
 
+/**
+ * struct iwl_stats_ntfy_part3_per_link - part3 per link statistics
+ *
+ * @one_and_above_missed_beacons: streaks of at least 1 missed beacon
+ * @three_and_above_missed_beacons: streaks of at least 3 missed beacons
+ * @five_and_above_missed_beacons: streaks of at least 5 missed beacons
+ * @seven_and_above_missed_beacons: streaks of at least 7 missed beacons
+ * @ten_and_above_missed_beacons: streaks of at least 10 missed beacons
+ * @twenty_and_above_missed_beacons: streaks of at least 20 missed beacons
+ * @total_missed_beacons: how many of the @expected_beacons were missed
+ * @expected_beacons: the TBTTs at which the firmware listened for a beacon
+ * @sleep_duration_usec: firmware sleep duration, in usec
+ */
+struct iwl_stats_ntfy_part3_per_link {
+	u8 one_and_above_missed_beacons;
+	u8 three_and_above_missed_beacons;
+	u8 five_and_above_missed_beacons;
+	u8 seven_and_above_missed_beacons;
+	u8 ten_and_above_missed_beacons;
+	u8 twenty_and_above_missed_beacons;
+	u8 total_missed_beacons;
+	u8 expected_beacons;
+	__le32 sleep_duration_usec;
+} __packed; /* STATISTICS_FW_NTFY_OPERATIONAL_PART3_PER_LINK_API_S_VER_4 */
+
 /**
  * struct iwl_stats_ntfy_per_mac - per MAC statistics
  *
@@ -755,6 +780,17 @@ struct iwl_system_statistics_part1_notif_oper {
 	__le32 per_phy_crc_error_stats[IWL_STATS_MAX_PHY_OPERATIONAL];
 } __packed; /* STATISTICS_FW_NTFY_OPERATIONAL_PART1_API_S_VER_4 */
 
+/**
+ * struct iwl_system_statistics_part3_notif_oper - part3 stats notification
+ *
+ * @time_stamp: time when the notification is sent from firmware
+ * @per_link: per link statistics &struct iwl_stats_ntfy_part3_per_link
+ */
+struct iwl_system_statistics_part3_notif_oper {
+	__le32 time_stamp;
+	struct iwl_stats_ntfy_part3_per_link per_link[IWL_FW_MAX_LINKS];
+} __packed; /* STATISTICS_FW_NTFY_OPERATIONAL_PART3_API_S_VER_6 */
+
 /**
  * struct iwl_system_statistics_end_notif - statistics end notification
  *
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index 4981b35298fb..d24cbf5120e7 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -317,6 +317,7 @@ static const struct iwl_hcmd_names iwl_mld_phy_names[] = {
 static const struct iwl_hcmd_names iwl_mld_statistics_names[] = {
 	HCMD_NAME(STATISTICS_OPER_NOTIF),
 	HCMD_NAME(STATISTICS_OPER_PART1_NOTIF),
+	HCMD_NAME(STATISTICS_OPER_PART3_NOTIF),
 };
 
 /* Please keep this array *SORTED* by hex value.
-- 
2.34.1

