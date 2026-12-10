Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917363;
	b=kR7xg+lNlk1S8COltupmHyjCpskK/15uB5SkKYkIT0BCkSVdEQkdYba/FAt+Z/29VbVZ
	 jI98sWDiZuKTxhuWZBDiSk+W+MDR2o35Ct0A14OQqmUTDv4vYZ9998WMrCGIyfrfX7mSb
	 5FNKtuVm2msbNYEMAAq90qZIYIKSWnt9Z3izHizPUJrvfJ0d0fI4uFQaDJBwXJx3F+71L
	 VzA72mZ8UV90i/McmDYzbk+yjXZpN4ZpCxqEtmN4OIu5JrUUnZ4cwj/jCtHm2MO9Nbxc+
	 XItRykccqTdvzEBaTz5eRgL0BzN6ZkSa1RnFbpvGyldXqdQfaoLGAKNXy95OaGxT8iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917363;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=Au3IkNBWWoz4Mpj2yvuHlGcO5YiO1d24v7HMtiWss18=;
	b=oyr9IOMsVRJ1fxfgjb3i9tBaGN5zMU/D45TeyHqE5ziOHFB8GSxNvQbWZ1KsOoYdzOfh
	 jxJv1z/q1KBzHr4lhxQCigglx+1EPA7Uu6RKuOJ/J1l53YoO+6YzNclY0YxZym9MTHwLF
	 QsfMwO0xw3BSPHFKKnmW3V8Q8RliHm7wxjoRYnHgBhw1SvZ5rRJn8C67elbUDMQTLs6Iq
	 dSUmHc/46pfAXDHhgOvzKGCg2Epi1i0OV+a6GyS2ghiaK0BI5slRWYobzj880oIXXdmU4
	 CnjYGpCuvHy/fFCLFlYmEV67oLIsmcsaN5QupT1+5gTt+aa4WvkCf/ZsvtnRsBBbd6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NcQBW9iW;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA92606A33B
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA92606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NcQBW9iW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917363; x=1828453363;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Au3IkNBWWoz4Mpj2yvuHlGcO5YiO1d24v7HMtiWss18=;
  b=NcQBW9iWlPh8ViRh35WwW1RgTT5rGKS4u6smgBbgHtayFa0LNtfHdrAi
   ODrsVaey4fZoZGDe3W2f/DeDBsl6AXqBS1dtHGCqz+gspS6WzXAzzpluY
   3c/s3N2LoouFTVw1a5zmgvLoeBSyKZerOu+TcZZSqEILkIrkGz4CuDagp
   PQQ1tTqRwDkNNjzlIodCF4hAQVsJwEgADhXQPOuZ6zJ2agqa3iAOrfQ9A
   6Efk4ZgORLpJdUsY22DN28ZJShtAHwvfJarOaiLL8NEAw1ne9I62IAEY8
   9akIDmOyZkR0smL5kFmjzc6kS6HkX1RoNHxh0WiQ4j+BB+ZyPkse9zVJw
   A==;
X-CSE-ConnectionGUID: zowUFPYFSZuhsFUbgmpKIA==
X-CSE-MsgGUID: RvFBJg+kTtmfDl/9oPGzKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831549"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831549"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:43 -0800
X-CSE-ConnectionGUID: iLzYpDp3S0GgsfcTkLR0iw==
X-CSE-MsgGUID: h22hAzDOSXGHfuC/1E6e2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097457"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:41 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 05/15] wifi: iwlwifi: mld: add support for HAS_CTRL_PROTECTION
Date: Thu, 10 Dec 2026 17:44:16 +0200
Message-Id: <20261210174221.f1d5484e04b7.I9723bb9e5dfc29fdb887fff4f53e78f2f4a4e1d8@changeid>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

When we enter wowlan, we need to tell the firmware that we
need support for rekey for CIP.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/api/d3.h | 1 +
 drivers/net/wireless/intel/iwlwifi/mld/d3.c    | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/d3.h b/drivers/net/wireless/intel/iwlwifi/fw/api/d3.h
index 327a8c05f4db..d0520c059486 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/d3.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/d3.h
@@ -368,6 +368,7 @@ enum iwl_wowlan_flags {
 	ENABLE_DHCP_FILTERING	= BIT(3),
 	EPP_ROBUST_CONNECTION	= BIT(4),
 	HAS_BEACON_PROTECTION	= BIT(5),
+	HAS_CTRL_PROTECTION	= BIT(6),
 };
 
 /**
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/d3.c b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
index 0251c6451c86..e128299e63e6 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
@@ -1864,6 +1864,9 @@ iwl_mld_set_wowlan_config_cmd(struct iwl_mld *mld,
 	if (iwl_mld_beacon_protection_enabled(mld, link))
 		wowlan_config_cmd->flags |= HAS_BEACON_PROTECTION;
 
+	if (ap_sta->cip)
+		wowlan_config_cmd->flags |= HAS_CTRL_PROTECTION;
+
 	if (wowlan->disconnect)
 		wowlan_config_cmd->wakeup_filter |=
 			cpu_to_le32(IWL_WOWLAN_WAKEUP_BEACON_MISS |
-- 
2.34.1

