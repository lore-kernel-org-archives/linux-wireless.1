Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572422;
	b=04QWRU57TEkWbjeJj/WLnLXW9JXiJZusc0+LOK2M5FrQl2zy4OWrhBvv076cQq3k1dJm
	 U+TzN3Mb9/BD+qOeWEMpHt7SPhgB7sqv3H/3fXpbjxKScTenGUUaQEkQKmH3BMQXd1w1W
	 NYKOADerp28NcwYwKYtqG27tXsF2p95NPtxFCoE92ksZdhopnRDipZWRAHPvSJaT8SUPx
	 qwAqbFv+Z84Wa3IseABfJRRNRwdeB7N6hTGUQkpfStMDOWamciew4ZuNoko9fnlINNa0X
	 id73wjZOdM6Bsf0j1oSQqt9MsVBPCoM9k7Ev/TPiqp0Z7YNWXm/fjqV5vq6aPhlpxqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=qYr9y295e4WMv+vRperlH186KTrH2AnH3dVjBtoSwxI=;
	b=V+n6gy8BQmU0UKisGlvnDn7fFWFBoPUWWcK+5gpF5kpCZMfgdK/Z+Fi96sLWMMyF8iUD
	 zmbsFC1D/A0pDyPj4Jm4nJdHE/VxL/rxh8mSqw+xLgzMAv6GVXfOspn6XqtilhaZUF+1r
	 TKMS0ToaSpAK9NoNN0dpg+vS5c1l9/KFwnAe1klwrJJqyssx4Vy1ZjJ/ZIveY9JaICpBd
	 apU19Wjr8Fv/y/cAsa+KnAJ6ZWWd1KtTcmCV5Ulchkn/LxFr6h4HGzvpxKSc/ZRysrbBf
	 Fmnkfl/PTVbEffbb/57qqL6jDfLE09oMRf/AW42DsZXXUgR9ER3rPBPTkUESKTPMxjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CdQmfSiN;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F7F606A326
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F7F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CdQmfSiN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572422; x=1828108422;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qYr9y295e4WMv+vRperlH186KTrH2AnH3dVjBtoSwxI=;
  b=CdQmfSiNP7ubVVXBfcEFiy/TA7dblO1t1M5khykATl/wcOgvP88q43Y9
   q8TH2ECmjzP3Kad+n3kTQitJ7Hm8lBYaOeyUTBSkef1ffBAjTVBlQ9gLt
   pOFKU06/v9Yaecg7QG5FePy8DH/OEUN6fTZbbOqGqKpwMPwaljXU8JKhh
   Yp3mLpZiW0YUd81Aw00EPFBMAma9Wr20BrBzDD7JAmxsQpsn9DZOObM73
   DLuhjhDNxOBcAPJKuiSCqeB5kSP6vBkeudwPWz8H2vkfBi8A6y7bCyqOC
   cErl/D519vz/hJ7FHyLFNXrPdCuT/av96VV5j0hWiZg3BcDRlNkPislNz
   Q==;
X-CSE-ConnectionGUID: zyyCGWkZQNSzj/llrFGB1A==
X-CSE-MsgGUID: mWU2eqtZQGWARCN6Y/uvRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503073"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503073"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:41 -0800
X-CSE-ConnectionGUID: 6vKi5aqBQrO+9jKERvNYlA==
X-CSE-MsgGUID: XueXUeKSR8y40JNwBQdEow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140338"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:41 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 12/15] wifi: iwlwifi: mld: stop supporting STA_CONFIG_CMD version 2
Date: Sun,  6 Dec 2026 17:55:15 +0200
Message-Id: <20261206175328.5ba926869d56.I23126bbe8da952c970c64a0947a95823be53be65@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
References: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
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

The oldest firmware core supported by devices that use the iwlmld op
mode is now core107, which uses versions 3 and 4 of STA_CONFIG_CMD.
No supported firmware uses version 2 anymore, so remove it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/nan.c |  1 -
 drivers/net/wireless/intel/iwlwifi/mld/sta.c | 21 ++------------------
 2 files changed, 2 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index ad3dce040785..9f9a675e1371 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -24,7 +24,6 @@ bool iwl_mld_nan_supported(struct iwl_mld *mld)
 	if (fw_has_capa(&fw->ucode_capa, IWL_UCODE_TLV_CAPA_NAN_SYNC_SUPPORT) &&
 	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(MAC_CONF_GROUP, NAN_SCHEDULE_CMD), 0) >= 1 &&
 	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(MAC_CONF_GROUP, NAN_PEER_CMD), 0) >= 1 &&
-	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(MAC_CONF_GROUP, STA_CONFIG_CMD), 0) >= 3 &&
 	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(DATA_PATH_GROUP, TLC_MNG_CONFIG_CMD), 0) >= 6 &&
 		mld->nvm_data->nan_phy_capa.ht.ht_supported)
 		return true;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index d97b3a13a8ab..c5db200267b4 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -405,29 +405,12 @@ static int iwl_mld_send_sta_cmd(struct iwl_mld *mld,
 {
 	int cmd_id = WIDE_ID(MAC_CONF_GROUP, STA_CONFIG_CMD);
 	int cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw, cmd_id, 0);
-	int len = sizeof(*cmd);
 	int ret;
 
-	if (cmd_ver < 2) {
+	if (cmd_ver < 3) {
 		IWL_ERR(mld, "Unsupported STA_CONFIG_CMD version %d\n",
 			cmd_ver);
 		return -EINVAL;
-	} else if (cmd_ver == 2) {
-		struct iwl_sta_cfg_cmd_v2 *cmd_v2 = (void *)cmd;
-
-		if (WARN_ON(cmd->station_type == cpu_to_le32(STATION_TYPE_NAN_PEER_NMI) ||
-			    cmd->station_type == cpu_to_le32(STATION_TYPE_NAN_PEER_NDI) ||
-			    hweight32(le32_to_cpu(cmd->link_mask)) != 1))
-			return -EINVAL;
-		/*
-		 * These fields are located in a different place in the struct of v2.
-		 * The assumption is that UHR won't be used with FW that has v2.
-		 */
-		if (WARN_ON(cmd->mic_prep_pad_delay || cmd->mic_compute_pad_delay))
-			return -EINVAL;
-
-		len = sizeof(struct iwl_sta_cfg_cmd_v2);
-		cmd_v2->link_id = cpu_to_le32(__ffs(le32_to_cpu(cmd->link_mask)));
 	} else if (cmd->station_type ==
 		   cpu_to_le32(STATION_TYPE_NAN_MCAST_DATA)) {
 		if (WARN_ON(!hweight32(le32_to_cpu(cmd->link_mask))))
@@ -444,7 +427,7 @@ static int iwl_mld_send_sta_cmd(struct iwl_mld *mld,
 	if (cmd_ver < 4)
 		cmd->cip_defer = 0;
 
-	ret = iwl_mld_send_cmd_pdu(mld, cmd_id, cmd, len);
+	ret = iwl_mld_send_cmd_pdu(mld, cmd_id, cmd);
 	if (ret)
 		IWL_ERR(mld, "STA_CONFIG_CMD send failed, ret=0x%x\n", ret);
 	return ret;
-- 
2.34.1

