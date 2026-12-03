Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329591;
	b=Ve0f9R68kP5O79fiVjSFvSTYno7hh6VUbk26CUQdjUV7zw2OlxLqN+aCW+r/dXc7RyDR
	 ty+DUT2El1OccyAgV3tIdb7P+MxA+CMtkXJXL3pPMLdF6U89aMRBjLPIcSSFdl12Sk7yF
	 vn/i2v6TQifCdpsO2ZukT5dcVsYoWoBxcLn2cEuYqIkPbInAI8+U5j5JSHt5I3PjeSx/k
	 8XbMRUm2u8JZRHzOCV0Spnl4ZNzpsOkl3Jvbb3jHw5gUfKEkE5vwyh0JRl0IYUP1A57Yh
	 8cuzSJ4sdkJTjIW+nxlnH93SquRST76c7ZBKgnCiOBzd+ZsjLcRbencUKWs5YFe++lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329591;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=6+5tFKE0g7l2OIGOKZrMOUz1gy8sA38ZsDAwuf49o5k=;
	b=PW0gHrPaiVRAJA4W1az1SZW+jP4Hv6HjGXClmwWwXQh5Bs4qDD2Vq6X6wfJMCysp6wV1
	 ar9avz7v/5aI8UA3R0LbOamKbtfrQGGlfGiDAIy8Wca0mZ5OEHr9c84r7pFmsjqYamDjz
	 fXzr2b1d4jWs59rYeX5mNbIYvOxI1fVGHlDr6bn/DwzrIBFhqGbWMy1rF05JMyr70VqBC
	 3eUoRkqWHJ59nLWoWVYjp90gwl6RghiXRqyJAu6Pa10hqQnpBHOo+V0d7J1rgCwo9LDzl
	 Seg7gryHktbqZNQv82bIn1rwf9vHXJKcdXLxQKxjfAwDlEavHp/r1PU4IWQCEDdMydg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hKwF9G0L;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26B3606A68E
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26B3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hKwF9G0L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329591; x=1827865591;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6+5tFKE0g7l2OIGOKZrMOUz1gy8sA38ZsDAwuf49o5k=;
  b=hKwF9G0LrBpKcQPfr7uNWUS/Q1BKrYYS4k2/lvXS7/Ho7g1TTZ1RSL8g
   mX+l1MU9oh+N+TY9Jf1BVf6yXySGf4hcTMvwTu5jD4iFsFOVpQrRqzS8G
   xwCuJuyq68qB6uBBXfkPCNgpoYNDezWZVClM/nbw6wbKhHn+1pZ41NFmD
   I11/gtSY6OMD6AIkpMynU2hjVJl+82tjOgplKArLRrTgQDXKMgr4VLBCs
   tKG6tbPpQVoMuyVPJLozt4C7+XCf3hhXZX+MWyZuf++W9X2okOuU1QOtO
   SXlqg4aZmOIY8RyGdKc0nwW10Jd0iNLuD/rrklXoPtUIg+ug++InTIWnI
   Q==;
X-CSE-ConnectionGUID: T7OGBej1RiOQbDSbJ2nAJw==
X-CSE-MsgGUID: KqHpIIzeRgO02g7RIpJdxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160152"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160152"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:31 -0800
X-CSE-ConnectionGUID: RDPEQ9moTJynPZ9pm9qY5A==
X-CSE-MsgGUID: 9dVmpFuMSuaSc91yXcbwDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554625"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:30 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 05/15] wifi: iwlwifi: mvm: enable context analysis
Date: Thu,  3 Dec 2026 22:28:04 +0200
Message-Id: <20261203222627.9bc4191a1b8e.I3d1a4da977d7f09b0f92f230b4163c2f5400110e@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203202814.2625864-1-miriam.rachel.korenblit@intel.com>
References: <20261203202814.2625864-1-miriam.rachel.korenblit@intel.com>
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

Most of the changes are simple annotations, but clang
can't disentangle iwl_mvm_async_handlers_by_context()
so break that function up. The list_del/free don't
need the mutex, they already don't get it in the case
of RX_HANDLER_ASYNC_UNLOCKED.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/Makefile |  2 ++
 drivers/net/wireless/intel/iwlwifi/mvm/d3.c     |  3 +++
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c    | 17 +++++++++++------
 .../net/wireless/intel/iwlwifi/mvm/time-event.c |  1 +
 4 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/Makefile b/drivers/net/wireless/intel/iwlwifi/mvm/Makefile
index 59751f123571..20bf3715d9f6 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/Makefile
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/Makefile
@@ -17,3 +17,5 @@ iwlmvm-$(CONFIG_PM_SLEEP) += d3.o
 iwlmvm-$(CONFIG_IWLMEI) += vendor-cmd.o
 
 subdir-ccflags-y += -I $(src)/../
+
+CONTEXT_ANALYSIS := y
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
index 2abc4bc3eb34..3bd3b57907f9 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
@@ -2386,6 +2386,7 @@ iwl_mvm_send_wowlan_get_status(struct iwl_mvm *mvm, u8 sta_id)
 static bool iwl_mvm_query_wakeup_reasons(struct iwl_mvm *mvm,
 					 struct ieee80211_vif *vif,
 					 struct iwl_wowlan_status_data *status)
+	__releases(&mvm->mutex)
 {
 	int i;
 	bool keep = false;
@@ -2617,6 +2618,7 @@ struct iwl_d3_data {
 static void iwl_mvm_query_netdetect_reasons(struct iwl_mvm *mvm,
 					    struct ieee80211_vif *vif,
 					    struct iwl_d3_data *d3_data)
+	__releases(&mvm->mutex)
 {
 	struct cfg80211_wowlan_nd_info *net_detect = NULL;
 	struct cfg80211_wowlan_wakeup wakeup = {
@@ -2779,6 +2781,7 @@ static bool
 iwl_mvm_choose_query_wakeup_reasons(struct iwl_mvm *mvm,
 				    struct ieee80211_vif *vif,
 				    struct iwl_d3_data *d3_data)
+	__releases(&mvm->mutex)
 {
 	lockdep_assert_held(&mvm->mutex);
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
index b8c82cd835c7..34e7cfac420e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
@@ -785,14 +785,16 @@ static void iwl_mvm_tx_unblock_dwork(struct work_struct *work)
 	RCU_INIT_POINTER(mvm->csa_tx_blocked_vif, NULL);
 }
 
-static void iwl_mvm_fwrt_dump_start(void *ctx)
+static void
+iwl_mvm_fwrt_dump_start(void *ctx) __acquires(&((struct iwl_mvm *)ctx)->mutex)
 {
 	struct iwl_mvm *mvm = ctx;
 
 	mutex_lock(&mvm->mutex);
 }
 
-static void iwl_mvm_fwrt_dump_end(void *ctx)
+static void
+iwl_mvm_fwrt_dump_end(void *ctx) __releases(&((struct iwl_mvm *)ctx)->mutex)
 {
 	struct iwl_mvm *mvm = ctx;
 
@@ -1655,13 +1657,16 @@ static void iwl_mvm_async_handlers_by_context(struct iwl_mvm *mvm,
 	spin_unlock_bh(&mvm->async_handlers_lock);
 
 	list_for_each_entry_safe(entry, tmp, &local_list, list) {
-		if (entry->context != RX_HANDLER_ASYNC_UNLOCKED)
+		if (entry->context == RX_HANDLER_ASYNC_UNLOCKED) {
+			entry->fn(mvm, &entry->rxb);
+		} else {
 			mutex_lock(&mvm->mutex);
-		entry->fn(mvm, &entry->rxb);
+			entry->fn(mvm, &entry->rxb);
+			mutex_unlock(&mvm->mutex);
+		}
+
 		iwl_free_rxb(&entry->rxb);
 		list_del(&entry->list);
-		if (entry->context != RX_HANDLER_ASYNC_UNLOCKED)
-			mutex_unlock(&mvm->mutex);
 		kfree(entry);
 	}
 }
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/time-event.c b/drivers/net/wireless/intel/iwlwifi/mvm/time-event.c
index 5a800d3f2a98..baab85dcc387 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/time-event.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/time-event.c
@@ -44,6 +44,7 @@ void iwl_mvm_te_clear_data(struct iwl_mvm *mvm,
 }
 
 static void iwl_mvm_cleanup_roc(struct iwl_mvm *mvm)
+	__releases(&mvm->mutex)
 {
 	struct ieee80211_vif *vif = mvm->p2p_device_vif;
 
-- 
2.34.1

