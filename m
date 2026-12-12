Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101510;
	b=JPga74oBpLSSBNMU92Jrw3dz5uY/U9sOWn4XbT585BObUv/m9CAoAX6joxloHcozIwzb
	 wgZ5fnrDmYLQbc7wXelylD+Lx/cE0W5mUYHdzabhjGBy6zIEsWDzLOH+MDFPB3OxSkgJ8
	 seB8nttcH5+Xpyac3UIQ/Toa8blPmNkaU8ef9UEsn1dNzPsf1YaHi7IS9sRpDHeAJne8G
	 jhFpM7lC2gBbcEXNo0M+MAdWpi5thLeeGW92T/WVXEhIFdjxKf4Nt/W7ojBjjqDwuCrnY
	 DXxR1BtpA0nW6FDvDvkFj8LYGhV1LbfTSBMQe7r8GsmdvwQJ8WsM+C87VGoO273zagw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101510;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=hvfNPMMm+uakXlnnFMHN6kf2XzFWAZShNDZS62cclcw=;
	b=VVPtSqjBLuGsuO9U4cC58GbJOK3bhAuMm1UjECNMUMcf+O0pXSi2voH8D1sqDTFdr6hQ
	 CEMy7VVyWDW/Dgg+HgLNiXXjoZk4wPYOV4bv/Jdah+d8vJvDuzObL9YwuO0SylRwudCRV
	 ZMDQFeBHh8zcEk5KCQrn4oShHllpQz7kM3Zb8i6zCjfVJzc7qCQewh7Oxpbjgi76pMkDV
	 4cZoIr0FlhuTzYxx9868Xbe/4kw+Q2iuQSSnOaVlCHVn7qyCQQDsHW9C+9IMITyRtiY1+
	 1XyC6uZZUzMveZ/gdo3orDsCbntVISWmvQv45JKdzduKlSiVjrJ9YiQB7Pe+eB2i/7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gXhrFPZS;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F0B606A325
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 18:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F0B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gXhrFPZS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797101510; x=1828637510;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hvfNPMMm+uakXlnnFMHN6kf2XzFWAZShNDZS62cclcw=;
  b=gXhrFPZSpcFEQjbgaM9X4qRGR1riTLsKSfwjVcCASUQIwMxzsI87bUDM
   xNmg6EBvbOmH3WG0TxZICCNacakiuB5tJ1U/jLKAPf9RY1VUNSSnLoZHW
   tkX+t17UCCSuKWbGccdz1skFSJMjLw2OVWpcP5/eb2D2XJLgwDWlu/6nb
   ZSqT0DOf+8Rqp4VVFvrvU7Ee9gGgyyb0618vJh/K6EorvNRHfP8udovUo
   66McRlSotWSC1vNmScJ/I6coGIUvOKEhY7xXAdZ5MbyBa2ITVbc6vw4De
   vtNR875Hl2pslZA661GakKhZXFWXMmdjJmmb5YHvY9o4bR1gEJGOUIjKK
   Q==;
X-CSE-ConnectionGUID: aONo+HDwQuGaMbpR4agnrQ==
X-CSE-MsgGUID: Pw7EAd3IS8ilqvUDm+MLmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6155165"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6155165"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:51:50 -0800
X-CSE-ConnectionGUID: /FjyGMqaTyOjc9o+KTYKjA==
X-CSE-MsgGUID: XBnrlCA0S++oqpwzKdMjGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16355432"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:51:48 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-fixes 2/3] wifi: iwlwifi: mld: fix STA data double free on add failure in restart
Date: Sat, 12 Dec 2026 20:53:37 +0200
Message-Id: <20261212205322.ec7f33d839c8.I0e9590488c4dc8ca42e4d960f211f271ce6b4c85@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212185338.3295903-1-miriam.rachel.korenblit@intel.com>
References: <20261212185338.3295903-1-miriam.rachel.korenblit@intel.com>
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

During a HW restart, iwl_mld_init_sta() doesn't allocate dup_data and
mpdu_counters, and the existing buffers are kept for the station that
mac80211 still holds. However, if adding the station to the firmware
fails during reconfig (e.g. the firmware crashes again), then
iwl_mld_add_sta() frees these buffers without clearing the pointers.

mac80211 only warns about this failure in ieee80211_reconfig_stations()
and keeps the station. When the second firmware error escalates to a
reprobe, the stations are torn down through the regular removal path
and the station data is freed again:

 BUG: KASAN: double-free in iwl_mld_destroy_sta+0xd6/0x123 [iwlmld]
  iwl_mld_destroy_sta
  iwl_mld_remove_sta
  iwl_mld_mac80211_sta_state
  drv_sta_state
  __sta_info_destroy_part2
  ...
  ieee80211_unregister_hw
  iwl_op_mode_mld_stop
  ...
  iwl_trans_reprobe_wk
 Freed by task 502:
  kfree
  iwl_mld_destroy_sta
  iwl_mld_add_sta
  iwl_mld_mac80211_sta_state
  drv_sta_state
  ieee80211_reconfig_stations
  ieee80211_reconfig
  ieee80211_restart_work

Clear the pointers when freeing the station data so it can't be freed
twice. While at it, allocate the data whenever it isn't there rather
than relying on the restart flag, so the pointers are never left
dangling or NULL for a station that is added.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/sta.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index 97f013330f06..aaf5bc714b06 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -737,7 +737,9 @@ static void iwl_mld_destroy_sta(struct ieee80211_sta *sta)
 	struct iwl_mld_sta *mld_sta = iwl_mld_sta_from_mac80211(sta);
 
 	kfree(mld_sta->dup_data);
+	mld_sta->dup_data = NULL;
 	kfree(mld_sta->mpdu_counters);
+	mld_sta->mpdu_counters = NULL;
 }
 
 static int
@@ -745,8 +747,11 @@ iwl_mld_alloc_dup_data(struct iwl_mld *mld, struct iwl_mld_sta *mld_sta)
 {
 	struct iwl_mld_rxq_dup_data *dup_data;
 
-	if (mld->fw_status.in_hw_restart)
+	/* Kept across restart */
+	if (mld_sta->dup_data) {
+		WARN_ON(!mld->fw_status.in_hw_restart);
 		return 0;
+	}
 
 	dup_data = kzalloc_objs(*dup_data, mld->trans->info.num_rxqs);
 	if (!dup_data)
@@ -774,8 +779,11 @@ static void iwl_mld_alloc_mpdu_counters(struct iwl_mld *mld,
 	struct iwl_mld_sta *mld_sta = iwl_mld_sta_from_mac80211(sta);
 	struct ieee80211_vif *vif = mld_sta->vif;
 
-	if (mld->fw_status.in_hw_restart)
+	/* Kept across restart */
+	if (mld_sta->mpdu_counters) {
+		WARN_ON(!mld->fw_status.in_hw_restart);
 		return;
+	}
 
 	/* MPDUs are counted only when EMLSR is possible */
 	if (ieee80211_vif_type_p2p(vif) != NL80211_IFTYPE_STATION ||
-- 
2.34.1

