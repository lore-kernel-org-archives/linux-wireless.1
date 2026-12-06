Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572413;
	b=2m0SsO8cbh7w3yvZUlFpxHokJgYB+G6pW5pvAQ+riKIFVZl/iPOthqToc/ZNFiVw3Qp4
	 i5zybpdncWCNTz2Yb6in/dfHOhPTvmdypaQNcmvD27x0SbTKVbgym7k4D6V5k8RG4gCmL
	 TJZ7j3NDmH+W4bbKUZceKNuKEXNfuaatgwjfziPOCeBRFhj8zJ+wEU5Fdn4PqUK3wXRlo
	 Bt26LK6tOZv9lQEW1Up/MsF/jhAYV+40PVkCmnyBm/WnLRpcYJhX2w5dGVdzWG9e8/dQ7
	 mLKxeEDatoL1AtfC99WpVmYoGSLZFDOHifw2DWi/KZoMOTNYP3bMqAVvY2xIp9xUlyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572413;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=BVf/Hu6dIZnh3J0VQmCMEG+57kzQy8VX3DYUFytpnbg=;
	b=tTHJtm+MXFSk2/FQhX+HGO9L02uGT+22be+ALbQdDDyklq4rIPmIrsbQmKXvpH0D1aYC
	 gVIkUahsGGQUwHzBzJim00ZvCRdShFWKzON7z/Dd/UKv2LkiR3cgj6/N21mEKz+fO/cVS
	 lqcuImm1seMLr/mZgxTeWligzkdp3VJMvgGgw1DTGvnbn2A9Tg2Vuw+uSUQ5WuruWyA14
	 eAitoeIjhgAkESwrM/50a54KmWtyOHq1NVGvxkfXeDj4EayPXBqVqUNcViCm6OaSnu5Mh
	 b34kJcQTTPj+je89WaLHD41NxGuFc9kzPvjWJ671vmEMzOz6y/4+CNCkPQeTBiGsv5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dnAVrdka;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1083606A32F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1083606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dnAVrdka
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572412; x=1828108412;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=BVf/Hu6dIZnh3J0VQmCMEG+57kzQy8VX3DYUFytpnbg=;
  b=dnAVrdkaGtU0XFWSxuFY8Xku2hXmJh+rVt4tNvN/TQXKjfF5I8Djhapc
   4uQSOo4wawRBOPOZRAJpq24e1qPT8MamshwjDJkDld2sFOVThrsJbxIK6
   ghLIqxF8OFfzRJhMqaL+YbJMDRT8ggux9fYMfCAz+6JHwDUqN8Ob3Fhxl
   i3ExDnADy7X1wfJwcRKgzHr/AADE8kLuqn8CYeM6NJKa5cmCLpYsnMSbL
   4oievjM7VrFLbXLvC4JBNxophSImYC/lfCKgH6GXEgnSquCYPaHcTIQA5
   FAmg/hCOSZBskOPEaVFMo6WMqFN22GHZouZtbMFTX76P4hdwu2vMe9khd
   g==;
X-CSE-ConnectionGUID: BJ3PRZsfSSe2Oy+8R4l3Sg==
X-CSE-MsgGUID: 0WnSwYMJRw6v2hn4dNxhyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503060"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503060"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:32 -0800
X-CSE-ConnectionGUID: HnvSwHLhTfyeM/gv08s0UQ==
X-CSE-MsgGUID: CHC3lOzkSvCeWUYI3DBEgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140297"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:32 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 04/15] wifi: iwlwifi: mld: stop supporting UCODE_ALIVE_NTFY version 7
Date: Sun,  6 Dec 2026 17:55:07 +0200
Message-Id: <20261206175328.061b1f68f3c4.I6b8b97215870f897b24bd08e532b514bf2960be6@changeid>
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
mode is now core107, which uses version 8 of UCODE_ALIVE_NTFY.
No supported firmware uses version 7 anymore, so remove it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/fw.c | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/fw.c b/drivers/net/wireless/intel/iwlwifi/mld/fw.c
index c749b2abc69b..a4c8102d27a4 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/fw.c
@@ -112,12 +112,9 @@ static bool iwl_alive_fn(struct iwl_notif_wait_data *notif_wait,
 			 struct iwl_rx_packet *pkt, void *data)
 {
 	unsigned int pkt_len = iwl_rx_packet_payload_len(pkt);
-	unsigned int expected_sz;
 	struct iwl_mld *mld =
 		container_of(notif_wait, struct iwl_mld, notif_wait);
 	struct iwl_trans *trans = mld->trans;
-	u32 version = iwl_fw_lookup_notif_ver(mld->fw, LEGACY_GROUP,
-					      UCODE_ALIVE_NTFY, 0);
 	struct iwl_mld_alive_data *alive_data = data;
 	struct iwl_alive_ntf *palive;
 	struct iwl_umac_alive *umac;
@@ -127,18 +124,7 @@ static bool iwl_alive_fn(struct iwl_notif_wait_data *notif_wait,
 	u32 umac_error_table;
 	u16 status;
 
-	switch (version) {
-	case 7:
-		expected_sz = sizeof(struct iwl_alive_ntf_v7);
-		break;
-	case 8:
-		expected_sz = sizeof(struct iwl_alive_ntf);
-		break;
-	default:
-		return false;
-	}
-
-	if (pkt_len != expected_sz)
+	if (pkt_len != sizeof(*palive))
 		return false;
 
 	palive = (void *)pkt->data;
@@ -190,9 +176,8 @@ static bool iwl_alive_fn(struct iwl_notif_wait_data *notif_wait,
 	IWL_DEBUG_FW(mld, "FW alive flags 0x%x\n",
 		     le16_to_cpu(palive->flags));
 
-	if (version >= 8)
-		IWL_DEBUG_FW(mld, "platform_id 0x%llx\n",
-			     le64_to_cpu(palive->platform_id));
+	IWL_DEBUG_FW(mld, "platform_id 0x%llx\n",
+		     le64_to_cpu(palive->platform_id));
 
 	iwl_fwrt_update_fw_versions(&mld->fwrt, lmac1, umac);
 
-- 
2.34.1

