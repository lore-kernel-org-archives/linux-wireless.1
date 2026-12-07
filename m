Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673070;
	b=U74YkSEilbIOF6zwE71J4hKCoKTQSaTv0a6ax9Bl2jdMfDy7BoVFj5i31V+bi9C7XgKJ
	 UhDMzVLGMjJ94e82PMaQp9uPTC2a4o7qeRq7oMngRqYM2a11JFOwMhnpb3yHwuX9jTZju
	 bIerYon1NFgjjnpbZee0CDhIb72ID9/ezQr70V+snp2n6+N0kHxUKAWq0+3YmGfW22vsx
	 OJS5v+dkwZ9hJiB1nGxKuAia/pXzzrqQJpNADkIQ5uP51AwXNea1EZ5pJu1rxApkehSgR
	 D9V/QRyk2XLDnztSjPsgwPvgBX7SYpZFGd1kHrtMHMCUeXo3pAvWlMTzioqY23txc+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673070;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=Jfq87vSGU0ZKPgAKshfSznV4gYpaaKpft/pcpr19tFE=;
	b=X1mfrOTX75B8TlejfVIUvwn31uxsvykxc/cT85PL1KztWDdFuEtH7OL18AGW6mk1Q2v1
	 5sorY+4PAPCWf7wShOIEnStkzub0ykOgNIjsnUXu+p1Gl7kx46Ifhz7f4MWM/+oY0j0aa
	 ZR/sV8yjxZj63Ah1a4AU3Lase40O/HRcYgmMJWEg3ZusU64d++Th42KQ69YJKoKaxOkaz
	 A0p2ZKxNPZbK30rnFZNBJteE57Wi0Ei0isu7sGHb/T9sttM8oaayASt1KiZJ//bdNNae9
	 vWp0alEUN9W2a88gu53rrhmN3B4BvTFlLsH3UKYxNHvWWSp8VOqhh+g6MqGPrQ7z5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dnrtKTow;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A253B606A330
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A253B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dnrtKTow
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673069; x=1828209069;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Jfq87vSGU0ZKPgAKshfSznV4gYpaaKpft/pcpr19tFE=;
  b=dnrtKTowu5Y8gxBpQCkDD6EX6XQDH0C9msSK+hmUgp23oSEYwkG7SUmV
   5DLI+XuP61NgvVLX73xLmZIZWxtwBz8LK4e/JUyITL4MwupWhyAsIt0vd
   zO9SFQVe3873pAi0go5mjksXzbp7ymStliXypZgUc+gAEabPvtWgoJ9/j
   E3ywybdnipKpVpFLELj9wvPcb8ohLZ9OC5qTKn6n3kf7iPCKHlvptgSXn
   ZyyD3S5h6AunwmGjTbd38udGNTMtJQ1/F6ZKdB8wIZkESx5NzhRhcNVHl
   ba3W18vacB8OrwflkkVh+wgm9us7Sjrq7NkcJHyS78crAE4sp8przj9pT
   w==;
X-CSE-ConnectionGUID: ksirIAQbRiGymPC3jgy3eQ==
X-CSE-MsgGUID: KMTMLGTWSsiODFwe5SDcDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605482"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605482"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:51:08 -0800
X-CSE-ConnectionGUID: /xGrh492RK6PEYRDt3TVYg==
X-CSE-MsgGUID: chi49YJXT32+H/VqDB73DQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240232"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:52 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 08/15] wifi: iwlwifi: mld: fail change_vif_links if the FW is dead
Date: Mon,  7 Dec 2026 21:51:26 +0200
Message-Id: <20261207214940.888471363e02.I5289acb2b10dbd35be243ff4a31294a2e30038f1@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207195133.2286294-1-miriam.rachel.korenblit@intel.com>
References: <20261207195133.2286294-1-miriam.rachel.korenblit@intel.com>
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

When the FW dies while adding a link in iwl_mld_change_vif_links(), we
remove the links we added but still return 0, so that reconfig would
add them back. mac80211 however continues the flow (e.g. an active
links switch) and calls add_chanctx, assign_vif_chanctx and
change_sta_links for a link that doesn't exist in the driver. The
restart has not been requested yet at that point, so mac80211 isn't
in reconfig and we hit a cascade of WARNs in mac80211 and in the
driver, and the leftover inconsistent state causes more WARNs during
the recovery.

Return the error also when the FW is dead. mac80211 then aborts the
flow and restores the previous links, and reconfig restores that
state in the FW. Also remove the WARNING since we report failure to
mac80211 and that will be visible in tracing.

Note that instead of reconfiguring the links to the new layout, the
links will now be reconfigured to the old layout.

Fixes: f5f6b9d9a495 ("wifi: iwlwifi: mld: don't return an error if the FW is dead")
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index 9daad4c0d84e..e9925430a52c 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -2791,11 +2791,7 @@ iwl_mld_change_vif_links(struct ieee80211_hw *hw,
 		iwl_mld_remove_link(mld, link_conf);
 	}
 
-	if (WARN_ON(!iwl_mld_error_before_recovery(mld)))
-		return err;
-
-	/* reconfig will fix us anyway */
-	return 0;
+	return err;
 }
 
 static int iwl_mld_change_sta_links(struct ieee80211_hw *hw,
-- 
2.34.1

