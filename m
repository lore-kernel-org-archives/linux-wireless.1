Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499140;
	b=4iuGRUNI/zqUpu4b0i5wuVp25TLKdbG+flWBnT7jXR+gP/6KPtqJ0OLFc+9aVmAFisSr
	 6ElM5LrrLZ2ltY1+qtWHuHUiq82f1daEl2NOGeW1MYBKtJ1YgCNDtcAa9hVxz+3IQnGeJ
	 JSmDJMs4JXKIEFDzUircfuoMzTPdK908mIksxN4YlmKuoiZGpJ/1+ONPS+FtZorXO2tvS
	 azub4qXenUTW/rnRQdpq12VEpJt78hBLvQTUwXLE2qWwg9SUIUr1pKkVFvaAd0KHei0fW
	 PG6jaRPA/W9Vx7kb0MsiuxIMKh1uvaqMeLVohlKqyTYRhqKpwhTM3H1Rh8AIx/YyI4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499140;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=NnbwSDNvZacjofkppG9JmS7Tp6OcUfnKJwiuanMqkyA=;
	b=TLDvKtC/Sq4Lt7bfnAaYaFPEc6VV/6CRTgacaut96kfg+DpOEizWThwlwKH21AXkLfL2
	 ujgIXx4/nAGrsudD9PbcUrc9E6ayN5Mxu1iKgJV9b5TXUrERj4wbNdlU0Zd0PqAWPHFsO
	 r64kbnyGCRsoKmasSGud9bsDhP2/qMA/eD2WJQqUka6wAxg+bibm3quZw2XZGSxwmFnuH
	 xq/fLSlg7y3wqymF1caUK1F+DIs3rEqZvFSPRBS85F1wH3zqml0BiMrAsaGh4r0htkzqc
	 R4na0biuY287sCVKeVDhMtcEldznM8iNypV0Htcm2adWyqYXEqy+tJQLlIQRpsb5YIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LE+Q9riZ;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C81606A332
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C81606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LE+Q9riZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499140; x=1828035140;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NnbwSDNvZacjofkppG9JmS7Tp6OcUfnKJwiuanMqkyA=;
  b=LE+Q9riZG8hP9Q5WhvBhYStc+M378A/exuZJHa0SVPpKLVnlwf1ihZa1
   M8B9V9ZT5z67o0u+bZZYZWy6JuVZ/tKJEHmm11AbIaEOD3MDYxe3mBMRE
   Ve0EQkwyKV8P5UvUZQhRG1Q8/U6Q2C8de2Ducbbv5zeNUzezpitGx+zww
   1Gz6LCRp/fRPsU+DmhlYOpfUuSoKhlH1DcykFWTY917oxABqB9tSnZ7+P
   /vdypzRmAMsEluhmY8BHD3BHiF0F64nZwp6SIq5tjR7v5yeE7XxDLuN7K
   me07Wo4fRXHbgkkc8v8lYaYpQBvPTbq/SfSsk6N3FCfXMQJQxVV6e1GU7
   g==;
X-CSE-ConnectionGUID: 4yI7vsi7RVmlJx6UiXGFQA==
X-CSE-MsgGUID: Dp8MPFgQTcG4GjwK3Ys0Sw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466656"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466656"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:20 -0800
X-CSE-ConnectionGUID: AjtBGe3oSb6GOvxLA+S/GQ==
X-CSE-MsgGUID: Mji9l5IFQ5yhVRQAK1GQEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904034"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:18 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 07/15] wifi: iwlwifi: mvm: don't take RTNL for NVM/INIT ucode
Date: Sat,  5 Dec 2026 21:33:53 +0200
Message-Id: <20261205213217.71f9955efee4.I4e316abf9fedbc2a5278083ad76674fd01f514a4@changeid>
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
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
index b81ecc98bcba..c8035023c724 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
@@ -852,7 +852,6 @@ static int iwl_mvm_start_get_nvm(struct iwl_mvm *mvm)
 	}
 
 get_nvm_from_fw:
-	rtnl_lock();
 	wiphy_lock(mvm->hw->wiphy);
 	mutex_lock(&mvm->mutex);
 
@@ -860,7 +859,6 @@ static int iwl_mvm_start_get_nvm(struct iwl_mvm *mvm)
 	if (ret) {
 		mutex_unlock(&mvm->mutex);
 		wiphy_unlock(mvm->hw->wiphy);
-		rtnl_unlock();
 		return ret;
 	}
 
@@ -876,7 +874,6 @@ static int iwl_mvm_start_get_nvm(struct iwl_mvm *mvm)
 
 	mutex_unlock(&mvm->mutex);
 	wiphy_unlock(mvm->hw->wiphy);
-	rtnl_unlock();
 
 	if (ret)
 		IWL_ERR(mvm, "Failed to run INIT ucode: %d\n", ret);
-- 
2.34.1

