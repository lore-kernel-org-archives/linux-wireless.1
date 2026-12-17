Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540683;
	b=xbZnNy+oiQf2aypEggtBV4N0W/FChNs/IaaJHc7PEQ7a7k2urUW4wy4V6d8II1Lo7xX9
	 mWUYn2iNPMn0ZTzpEK1uTxVTWTCA7AnOPgfCu6JVJO188fcJ92gXDnz+fEONxj2VALyVf
	 g1LkiQ3cO29R0tR/uIo5DEjObxl/VzDSlD7iaQTqXeYrsZd5WjlI6SDIBZjr1pntaiX0U
	 xckTFtV8XmSt2sGeXEQO13QzOXyu0VF7Gq/vY2kkpeZHTbobfxMknD9xyY/3NzTetSKp0
	 nzm4CxoT8QHZFwSkv1oCXkIgQIdY/jD3wKCYQzwW4Qyuhi+5j2Y0N9xiBy+ym53MRug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=MfQO4sF2W1wzGlO7yMOCrTL1qTt3PMM+gnZglkFQE6M=;
	b=E720L1MaB6shHEwb+F8epQVO7IwRVXA4uIZQdQqxHIuJQ3qzJTUUeDVmo+R4TjkcrqWC
	 8lM9dxmiGTIiojxjnSN9JbNIRo4JcKRY+QnXy9TeIv/aZ8DMwI6bSBdqK62whAmEnW5HR
	 PlnfktOxASDrwOaHgpB/Ge+rhuyEez0qnq17uO6R5CJZcTYAI6+MKMY55PM2dRBQjlmF1
	 Pf/A9kQNjxsauXxxYXr/1sXLthhll8Jyz5OM7s2Rqrga6uqzmsH/DeQsh1Wig7/3qXqtl
	 Fi+7Q5qFUR2YkreC/tYgwXOqm8IPY5WYdyG3RmUB+lSydcK+zHGvf6rA+505sAFkttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IRaX+VkT;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45722606A331
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45722606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IRaX+VkT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540684; x=1829076684;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hnEvHvIgFPNSDksOWod4eJVo/teLSmMt+iD5EI4ks7k=;
  b=IRaX+VkTiPfiiTYptsIJvFWS/JKPOyblwkpbvEjertBR/fDMAkIOETV3
   su8Qf+SsiNUMHNi9VSQLa1e2hnw1S16WythNlez/3PV/rMkzhp8OVN2Ib
   vi4T736Ty5ljRr/BdCCG/Y/gsVkAz7PlwKJjH3WoSuTKnstcMHpzP4U1H
   ioxhUn+v63ZzRcL1JLmMaBBgbhJXV7smdPrXibRpcZJ1DkIB0G11ht3rE
   WNEQjVuPKljR0Vxy+qXPfGtENpSyYq/XVfqxNlymfl6j4JF9+iDp3kiry
   OHdHRxGLIgz8na2Ou9CpaBZxN8pCfYKq15TMjlfn4hqbFHmzps13Z4+zs
   Q==;
X-CSE-ConnectionGUID: TNqnPBeWQpmuTjwei0RXBg==
X-CSE-MsgGUID: 58aYvhAxRDqHb10kv0LJNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813871"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813871"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:24 -0800
X-CSE-ConnectionGUID: 2CmRr1GBSKyc57mmzdkBUg==
X-CSE-MsgGUID: rP5HmQkmQb2mMl2HkpLhUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305875"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:22 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 04/14] wifi: iwlwifi: mld: always update the FW STAs on authorized
Date: Thu, 17 Dec 2026 22:52:56 +0200
Message-Id: <20261217225050.b2a6a1f45814.I55e541c223799b63a551f136cf881a068daab18e@changeid>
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

In UHR, 2x LDPC only takes effect after the MAC was updated
to support UHR, so we need to resend it. Since UHR requires
encryption, setting the station authorized happens after the
vif is associated (in open, it may not). Therefore, this is
after the MAC context is updated. Send the command (with the
2xLDPC bit) unconditionally, it's just one more command to
the firmware, and checking if it's needed is tricky.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index 2bd1d4d56344..4789cfa29515 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -1932,11 +1932,13 @@ static int iwl_mld_move_sta_state_up(struct iwl_mld *mld,
 				return ret;
 		}
 
-		/* MFP is set by default before the station is authorized.
-		 * Clear it here in case it's not used.
+		/*
+		 * update the station:
+		 *  - if MFP isn't enabled need to drop it
+		 *  - UHR 2x LDPC needs to be resent after MAC update
+		 *    (UHR requires encryption so the order is fine)
 		 */
-		if (!sta->mfp)
-			ret = iwl_mld_update_all_link_stations(mld, sta);
+		ret = iwl_mld_update_all_link_stations(mld, sta);
 
 		/* We can use wide bandwidth now, not only 20 MHz */
 		iwl_mld_config_tlc(mld, vif, sta);
-- 
2.34.1

