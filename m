Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572421;
	b=Pw/ycKskj3ZS6N3GKJiVnWz7FUtNNXl0k8Cxc2iLzDUMVu3Hs253GpbH9va4zkD2qPo3
	 ppPz0+z6NmuQwYLVNk+PQYTccYHEu47p2XOiaUvInbTNE64zZrFJP+9eDbmzdEfNjOhR4
	 yS8npeUz0DmcDuvKp1yp35AK+ozGmYC3+7eqzLwnSMoULCsK9IDZBKEjCvGv8a2fbDGT8
	 j6Dgw7+IBy2h6mpXQgC6EDU07123e7aHuOLqSZ3fhHgsCDQyW0Lg1OWd4MMbN5M0lRnm5
	 Fz0XSYRowR/+PEFHycCeNdqVm1n0/AWuzc15e0wzOYLF6Q5YIEKIK+VxCwOzTjaS+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572421;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=o7zKrCdDn7fzqfBBw5b33jpwVhNMb1lv1EvbdZoJ94A=;
	b=QHilpUN8XfdLDhC7dir4dLYJM+S7Z62YmyOheoposuydvraWz5SYJbDOo2AOgnZA1kVE
	 m7xhv7uTVQji9/7QdpG/qYMH7OG55rlAZRQNtDWuWE+FwEXc12zMl8858H6Yb5PlMjGl1
	 nhFuwcyTsRhv2yI894VT2eeC0zQIhouF9G5/6B0UvgkM9nogVJ+Qxx7zsbYB0e2kUrkaD
	 gt0iGOqoqR5QurHrgB6rveX0N39hoPXWTNin3pcTfzSKoa9rXWg0zjzFXqG72uDV+8uE1
	 9JKNZRcgJOVN8hAOPyOS25q4ZozaGbNHUaxPL8aDqgMzv2GbaiLaR4+Mg1y2fR4wn/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YEXfrcEx;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0640606A330
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0640606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YEXfrcEx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572420; x=1828108420;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=o7zKrCdDn7fzqfBBw5b33jpwVhNMb1lv1EvbdZoJ94A=;
  b=YEXfrcEx9Mw5U9nmJwAjp2dMkapdIAxRtRw30nFmsZh5WPIDMfpxV/8f
   Kh7JRTv/d8+H4+p6kSmCUY03JPb69FvFelEaCkrbaX4fs87zNxD9mRR5k
   l+bkPLToF6jYleymO91DclYvcT4W5Ol9ki5uGiP7JEdQYlUMHpxqUb80m
   YkUzYF0te280gZydRFdmuHp/2r88rN4FfgrdMXpSIZSTg/jcJmruAPB3L
   RF43M9ZSPVJB1267eQHBquES/rPQbqEgez3QtGUnWoz+cqPvlJBpo/ITU
   rbVq6AYpR0jfOP2TZZ6Jbe6Ez7M4oKNiWQuVNBmcczivuheGA9qeuYdlA
   g==;
X-CSE-ConnectionGUID: j0oVyKM3Qf2G0s/4NqNkqQ==
X-CSE-MsgGUID: CazrmsL4RMmTdjByVhXeDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503072"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503072"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:40 -0800
X-CSE-ConnectionGUID: JGRr2goLS1K+CvKTW+XsNw==
X-CSE-MsgGUID: zCiKgVQcRQuMAx/Fm7T2Xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140334"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:40 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 11/15] wifi: iwlwifi: mld: stop supporting MAC_CONFIG_CMD version 3
Date: Sun,  6 Dec 2026 17:55:14 +0200
Message-Id: <20261206175328.63fbcc31cd47.Ifac7a4712806a3162a84e8f0fcda0982f49b150b@changeid>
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
mode is now core107, which uses version 4 of MAC_CONFIG_CMD.
No supported firmware uses version 3 anymore, so remove it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/iface.c | 10 +---------
 drivers/net/wireless/intel/iwlwifi/mld/nan.c   |  1 -
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/iface.c b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
index b652dccb1299..50e89b7ffa70 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/iface.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
@@ -81,19 +81,11 @@ static int iwl_mld_send_mac_cmd(struct iwl_mld *mld,
 				struct iwl_mac_config_cmd *cmd)
 {
 	u16 cmd_id = WIDE_ID(MAC_CONF_GROUP, MAC_CONFIG_CMD);
-	int len = sizeof(*cmd);
 	int ret;
 
 	lockdep_assert_wiphy(mld->wiphy);
 
-	if (iwl_fw_lookup_cmd_ver(mld->fw, cmd_id, 0) < 4) {
-		if (WARN_ON(cmd->mac_type == cpu_to_le32(FW_MAC_TYPE_NAN)))
-			return -EINVAL;
-
-		len = sizeof(struct iwl_mac_config_cmd_v3);
-	}
-
-	ret = iwl_mld_send_cmd_pdu(mld, cmd_id, cmd, len);
+	ret = iwl_mld_send_cmd_pdu(mld, cmd_id, cmd);
 	if (ret)
 		IWL_ERR(mld, "Failed to send MAC_CONFIG_CMD ret = %d\n", ret);
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index 10df33a238d1..ad3dce040785 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -25,7 +25,6 @@ bool iwl_mld_nan_supported(struct iwl_mld *mld)
 	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(MAC_CONF_GROUP, NAN_SCHEDULE_CMD), 0) >= 1 &&
 	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(MAC_CONF_GROUP, NAN_PEER_CMD), 0) >= 1 &&
 	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(MAC_CONF_GROUP, STA_CONFIG_CMD), 0) >= 3 &&
-	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(MAC_CONF_GROUP, MAC_CONFIG_CMD), 0) >= 4 &&
 	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(DATA_PATH_GROUP, TLC_MNG_CONFIG_CMD), 0) >= 6 &&
 		mld->nvm_data->nan_phy_capa.ht.ht_supported)
 		return true;
-- 
2.34.1

