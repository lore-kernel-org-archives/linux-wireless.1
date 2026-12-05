Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499141;
	b=P0U8Shn8ymxIMJfjYH2IKMEWoukeX9qNgE5zgx/6nCkBTJ9/c2MDwMu9FoQiFBPKET0g
	 MQz5UZgLEEcS448RbLgmRnmK1ogV3+Mj/Ko8hO3tPVFq7HSOQ6VbXHgnfZSM66YmId6nM
	 eEbQaGqLB+PnnfxiDF5gbhXpG1Gn3j/icC44Xg9yIVB0DPX/fjp2GfiWKZyYpO6uGtRwM
	 wqDFot5dWSi6+P8TwTgN6G+ade5e6JwUhScJndHGVUesnLA6dUhmZ1bpj2E7/VULC1mx5
	 Qqvj2gE4ICyVdy1/Ly5UMR37lXhvtleuMwPjNhNN390wNaVHj+4TpvT9bZEx8YYS27A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499141;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=xjTI6NnJU5wykgPGcYr9Ak0SZSIjWKlLskm7g8Gn00s=;
	b=U46yw0ZbZ54AiHR42D8IdNlk4Fh6MuCNjkkZ8MLtjinxr1RKo+bLSHidfuHIa5oJrRSd
	 I5I0ci4JtXaoX9HLAlu48S2wcNVia0ijTeBPb6Q14PvENnsPjMqjGb10KnpMSd1pqY2id
	 76HtFG/0QZETwt5bYyFUZtgrgHCfXHGv8aem5uCjhM+5dEFu597X8DNcevwu4QR4+3Q4z
	 dsVyfaCd0+VDpIB8Egj19CDyoa5/4nMmLmdjATBKFGiK29z6HbgpXh3I8rGWgIdlqAAL1
	 s7TEYGv0kk+0x2syjtRUwrzEWTtS4qczZkMpKBV2k7ZmJG3i62nv58wGAeuOeC6LdqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mzjOo3wF;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571E7606A330
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571E7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mzjOo3wF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499142; x=1828035142;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xjTI6NnJU5wykgPGcYr9Ak0SZSIjWKlLskm7g8Gn00s=;
  b=mzjOo3wFSzYrRjpUCn/l8eHGwEeg5QspvDgA+MALhkc1cABpviI/1STz
   g2pDhkEpTVuGftL1Yfd10IC7U/kvt4cdtd5dAQoL+Az3bp/Vqg2dGSsMU
   SSK9DNcOgIAPAYxUAlFS55Fe9xP1/mCbq/EoDi8wWPXgbm+uKV87KJ8vN
   zUKpnvm8ZjKXX9bUA4qFVCu8PLoe1GpP30uTNiw3I7XmnLfDvawz3dSUx
   +S5zgvgReScoPwJ/CEJeu9ujcCo//efKBWPEOKK52FaCk9hlPOfE/XaYN
   hPgf4e+CELRwvCuCZAzaVW9uazwDfgxHTJI7RBhMqFTT0cjPHCWfa0j4I
   A==;
X-CSE-ConnectionGUID: tnDAmy/KR8eHfBpm71mChA==
X-CSE-MsgGUID: xN2zDP5fQjSWAh91vXrYMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466658"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466658"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:21 -0800
X-CSE-ConnectionGUID: iRK2FHYASQ6sX9vDCT0chg==
X-CSE-MsgGUID: EB7oodmPQa6vjfE7xjoMMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904048"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:20 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 08/15] wifi: iwlwifi: mld: don't take RTNL for NVM/INIT ucode
Date: Sat,  5 Dec 2026 21:33:54 +0200
Message-Id: <20261205213217.5b56f5954161.Ic25aa8c0fe47dfa6590e05e7026b821362425a60@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205193401.205252-1-miriam.rachel.korenblit@intel.com>
References: <20261205193401.205252-1-miriam.rachel.korenblit@intel.com>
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

The RTNL was only needed here because setting regulatory
required it in the past. Now it doesn't, so drop the RTNL.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mld.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index 59091f392e77..0be947337038 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -438,8 +438,6 @@ iwl_op_mode_mld_start(struct iwl_trans *trans, const struct iwl_rf_cfg *cfg,
 
 	iwl_mld_tx_gp2_init(mld);
 
-	/* needed for regulatory init */
-	rtnl_lock();
 	/* Needed for sending commands */
 	wiphy_lock(mld->wiphy);
 
@@ -461,7 +459,6 @@ iwl_op_mode_mld_start(struct iwl_trans *trans, const struct iwl_rf_cfg *cfg,
 		/* wiphy memory is about to be freed, we should cancel any pending work */
 		wiphy_work_cancel(mld->wiphy, &mld->async_handlers_wk);
 		wiphy_unlock(mld->wiphy);
-		rtnl_unlock();
 		goto err;
 	}
 
@@ -473,7 +470,6 @@ iwl_op_mode_mld_start(struct iwl_trans *trans, const struct iwl_rf_cfg *cfg,
 	iwl_mld_stop_fw(mld);
 
 	wiphy_unlock(mld->wiphy);
-	rtnl_unlock();
 
 	ret = iwl_mld_leds_init(mld);
 	if (ret)
-- 
2.34.1

