Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240778;
	b=bqUYE/7EPDH/XmCsfnKEHSUXCC+nNIEsjh0mv/H5Uh7lk3e+prbDKWD3yicj7dJhnFf/
	 DZeMPD6aCIBhZETnWjyS2IeAGIoZ/b+ros+U3CdRMel+sXXbkIahB6N16fjSSt9AkUU6M
	 AvLpq3Z5ZKd9TIlE8oSeXJrmQDJM65UaGzbc921/ShzZNmhm4ag0YNVyzA8e4wvnNIOrF
	 JqxuLF3cZyFq+RotxZQZOWEUWaEIBJxOIGCQgIrdHbLMRG8xkKEpc/NLxd6v7PSES4V0Y
	 5sIJHjhkjv4p09MJtMshpTMLMdQqEST98AmHMZJVy9oQLd+6iu30ZakxeUEdV8V5Vqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240778;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=r45t286e5iGJ8dYBzR3dt5j05JjFFpi23Zi7g2mTS9w=;
	b=XHeh3PCQC/FXrxt7im6qX70wMVZxkf+7+VK071EEW6zkMC6fkayy+J9mF2XKzeeX6/t5
	 tYcQ2VLws2ZqUPC8Kc4+vtERdJrNGSpLwlalZHVNfHYGw1AQRkdXjw1bJiT+C/zc58i7U
	 fRyEp4X2LrexGzHyJ/XKbRIQ7tZZPdsn4PmvZu23joSq2EDfVEi6ncZhj0ch4m+15eIBQ
	 9NPAtTXa0a9g+ihep95cJ7l4i4OaLC/hllXoCInv8mmw/K3d/64kVjNkw6MxVRJ9g57Qc
	 IK5fDHekmoLCHvfvin6M6cpbnAXCZFfdqUrJXLfKYEnix0D5NCiXMJfed+E5ANS6Jyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cvVQPhVM;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D23606A684
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D23606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cvVQPhVM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240778; x=1827776778;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=r45t286e5iGJ8dYBzR3dt5j05JjFFpi23Zi7g2mTS9w=;
  b=cvVQPhVMSZ5iwvWA7+Yx8x4nv4hVlojtlZhSrH1fEEBOWEB9MV3jWyJb
   pqqZwPt0D2PPabCNEeNqmc9Iz2jujFOAAmOkCNovZgAC1NbUR7a6h+ziv
   S/EvgnB4c1R7uY/PbFpq+nAvjNHMfLi0bxQT4KFsME8uIOmr7DpMhU8l5
   GeOIBCEATuXw1abcCogjt8dL0M8DAhDdJ11DYL9kAvfSyUWI9qcbAlBTh
   FKiWfmW71DxOZ9dlswgx9Gvh1M+a8Alxaf6SKcKQxMlz5r04kcf7GoAvt
   mC+7IfMbehN6d4Nby1FSjwxG3cZUBNOT2QJJgQs6N+GSG46+jKfELU1Yz
   A==;
X-CSE-ConnectionGUID: IvnjRFq6QlCeja8lfrPwSw==
X-CSE-MsgGUID: loWVkwYAQZWsY4XVl2A1Qw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182874"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182874"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:18 -0800
X-CSE-ConnectionGUID: aaknruTZTuK4vHebU0DmBg==
X-CSE-MsgGUID: 7SeVzlZoQyW9hJhlBHEJ8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396235"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:17 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH v3 iwlwifi-next 14/15] wifi: iwlwifi: mld: take the PTP lock for the monitor timestamp
Date: Wed,  2 Dec 2026 21:13:48 +0200
Message-Id: <20261202211131.e6b6ae733a00.I74b545a13bf928036d6884855353e20031adf632@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
References: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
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

iwl_mld_ptp_get_adj_time() must be called with the PTP lock held: it
updates the GP2 wraparound tracking and reads the scale data that the
PTP adjfine/adjtime callbacks modify. The monitor RX path calls it
without the lock, which races with those callbacks and triggers the
lockdep assertion.

Take the lock around the call, as the other callers do.

Assisted-by: LLM
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/rx.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index e1964e570012..0401b19f8b09 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -2131,10 +2131,13 @@ static void iwl_mld_rx_fill_status(struct iwl_mld *mld, int link_id,
 		iwl_mld_add_rtap_sniffer_config(mld, skb);
 
 		if (mld->monitor.ptp_time) {
-			u64 adj_time =
-				iwl_mld_ptp_get_adj_time(mld,
-							 phy_data->gp2_on_air_rise *
-							 NSEC_PER_USEC);
+			u64 adj_time;
+
+			spin_lock_bh(&mld->ptp_data.lock);
+			adj_time = iwl_mld_ptp_get_adj_time(mld,
+							    phy_data->gp2_on_air_rise *
+							    NSEC_PER_USEC);
+			spin_unlock_bh(&mld->ptp_data.lock);
 
 			rx_status->mactime = div64_u64(adj_time, NSEC_PER_USEC);
 			rx_status->flag |= RX_FLAG_MACTIME_IS_RTAP_TS64;
-- 
2.34.1

