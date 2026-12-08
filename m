Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716030;
	b=n4uG6/6mer7MSvcPYMd8oVN73wTFa0/qh/TGy17naNnWkz4EuDqaLD6yNRE71Jr7UWUW
	 Ux+/+IGY/Xrwpp2guUzlR+VqLytw/zrH2xQ+a/owLYUYEBWo9bobLuQD917+TTRod+j/X
	 bttnEbZSGDEiCA1CnAKLecm5i4APmI/3a4Uae6v2qUFiyThivbRBf/qCyjLRp8iF/2/Dp
	 ZfdM1c3ztyJLnq0Fu7y9TzbfrTOz52GBYRx0OBLWw9FlYSRPdR8oV9Zv2Tfbr5tE9Us2a
	 +YzoDiKvg8XS1YSoFa5sDKI28DRswSWBPSoXUMKEvUBG3IS2RBh/vjOVhPrFbgTRbJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716030;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=AWxee1Vy2GxvfDxKjOOPiZrWMiqeNkYZmq8MfNFBnAw=;
	b=a7wxXgn/KBN87mMpJNChqCT43BnIiHWWTOCl5yPjU7gBLFkarjeOdraRC9xWpEbepJt/
	 mLpDl1S2bLlCJhAvDPS2KHwnnDBdNbcoLJoJbr7nAGLYKjnVqsp+X5D0SiqblMKewbNJY
	 TUQTz250fqpNBmAdG1RpBHA7vi/pJFGKyqjCBUCx1yNWeNjjdQITTmtyDZLJkbq4sEBkC
	 T2mnvwOgT1j2Oa+QeF+W3HYHohmAU0gWrHJe4ACSsVUOehkibCMKS84P1cpswsMAahON3
	 KgBKQxe/dahmPA9rDAMWmZ+vrPwYjI+BCJi5Lko/OS3wnLu6CKiXmqp3qXLm/Yx7Ufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="cV1j5n/s";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15934606A335
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15934606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cV1j5n/s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716030; x=1828252030;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NpbAd2u2sXANRQBSeh40/q08A7yvAoRpxVgEp80qUA8=;
  b=cV1j5n/s4xcNi0tB6pRfINGFcmC5a3BQBUwdKI2GtBYBrNlhF/xGKA1v
   ZAYqAACDvrpRkBenmKx3VHy4JCwnyv7awIPp094WcyYiIaPGlvFT04v61
   8GAl34fHFO0bAp5O5HoJ8GWF6hJPMqn94xuTxdO265IkKB9h+eZj5l5gC
   6lCIraz/oOg8EkRlzk8nucYIl6Jh9ACn9gvSldX3Q96avNIHMiW+QPgLZ
   AadD+8J60Msdmg4YVe5pImiaDi+h5q4ew2cFv0kVWkr+tiDlxz9MuYyHD
   ERQjnsq7ShiZviBC7LrtTUuziC177qZj6xBBsuAmMRTx6MXv0AwueH7oP
   w==;
X-CSE-ConnectionGUID: j1lZ7CxETjOXSQ4VULWOng==
X-CSE-MsgGUID: Bdj4wXykSB2pQFtVzSjUoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232284"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232284"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:10 -0800
X-CSE-ConnectionGUID: L4m+5vCvTuCxDkZhrwmB2A==
X-CSE-MsgGUID: TEbo0AHPRVqVe58bURQj5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716237"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:09 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 06/15] wifi: iwlwifi: mvm: clear vif_id_to_mac on AP/IBSS interface removal
Date: Tue,  8 Dec 2026 09:48:43 +0200
Message-Id: <20261208094658.8e23f39127b8.I36764d6538e008cd7b7ff11c30b401ab7ca4c647@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
References: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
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

iwl_mvm_mac_add_interface() sets the vif in vif_id_to_mac[] for all
interface types, but iwl_mvm_mac_remove_interface() didn't set it to
NULL for AP and ADHOC interfaces, jumping straight to the out label.

The slot was left pointing to the vif after mac80211 freed it. A
firmware notification carrying that mac_id, such as the probe response
data notification, then dereferenced and wrote to freed memory.

Clear the slot for AP and ADHOC interfaces as well.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
index 0f7f03b03037..cb54528fc2c4 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
@@ -1863,8 +1863,10 @@ static void iwl_mvm_mac_remove_interface(struct ieee80211_hw *hw,
 	 * interface is be handled as part of the stop_ap flow.
 	 */
 	if (vif->type == NL80211_IFTYPE_AP ||
-	    vif->type == NL80211_IFTYPE_ADHOC)
+	    vif->type == NL80211_IFTYPE_ADHOC) {
+		RCU_INIT_POINTER(mvm->vif_id_to_mac[mvmvif->id], NULL);
 		goto out;
+	}
 
 	iwl_mvm_power_update_mac(mvm);
 
-- 
2.34.1

