Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917371;
	b=fCYoi/uHDhUsIx3qTID2TpvZ14+IfZvPiHC4ZkDVxcQXqkn9xJwoo1JoLCZM8qhEzkoh
	 dvFH4vZY9FAEjfABrNED3nYq1FePsjoHH5tPWJj2WPePh6ob3gwXf6cQZnjTNGh7X6a+E
	 tcDrwevoKYs0o78ZAb7EnzMwu1gO7RFf2EtV/O4qRzDsz2LXhyUGv9JuZoAP8iJUlPDmt
	 /ujf4mnirDx/wof8U07RVnephFzUEqvRVpej3g61MueTXemG14Xrar46fYERdCTJSGWsN
	 fhDyWp8N67rk9b+3mPboN7wEwOjF+s4KMIM7JtxMv4Cg/uF1Tn4DlIEMljBzRJKBUBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917371;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=lmIV2rF+6QeNgwDNf4U8davrtBRfla6QMa8m3yRhchM=;
	b=Cp3a9zLabn2q3PMf9yoDAklJ3lyqNV1e8xi81RtJ5D7Z0yZd/O8Qhs7Xg3awH7J616tL
	 rWjqBBYML6z9Epmp0qoBQelv/NdNIjqr8jCqmDooHcarwiaGTktWbnBOrpd6D7gdRFeGM
	 Zc72CdFf+Kfcnm/yrzJ7Slgs0FvmPkBylyGrvmj+MuHr6jqAMFqgPbnN5f+W9Uiew/PHm
	 e2wlkIwb953ssCZ7xkTpV+NAIbnh6TnTulmnuBE/5Pc8WvLqMwqx9pvaP7FDgUzNnI3MQ
	 8rMSljnfhJ1p7sLAF8NscF7B0N67sLa53x+KcaKOvn0uTP11gIC3ttqyyFZtE2T4hMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YPmxMxBx;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85743606A32E
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85743606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YPmxMxBx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917370; x=1828453370;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=lmIV2rF+6QeNgwDNf4U8davrtBRfla6QMa8m3yRhchM=;
  b=YPmxMxBxGG8vu2ZfM+ZS02iQ1KnLh8GOg/x2M4CiU6Y4m5oOgE60Cp+X
   Lm/QmK6IpXS1I56vemNrjzD/J0UPNrqHw1ZCbKAtcdjc9zhnxBpDRlUh4
   zyrX6bcwNBegmliwEWwfnQhWHVEncSf8XrHrRMzePhVvgnC9f8M5k3Txq
   9t3IwyzecBs/BnkcQxFkx99eJaOuWvhxII+bNRbbVm4fP2Dz/Ve/dFHwd
   SPEo8H9uMSqMrWCGhWEXsV0AwHPFaPEZW/2sIVeLYKKxobQz9wcr0lhw+
   SfYoez+Pd3N9k2Nj/wG0y3cGLKM7MSgqrywLbZ+L2H+4oB8WFoWg64cyw
   Q==;
X-CSE-ConnectionGUID: BsGRg2ryQtOX1dPJeaUwPw==
X-CSE-MsgGUID: w8Y+igevQtKMb4CHIGZuNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831593"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831593"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:50 -0800
X-CSE-ConnectionGUID: KAsnTWBiQBmbawDwoOrpLA==
X-CSE-MsgGUID: 6rG0JAFtQDC/HrrczNgLqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097475"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:49 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 10/15] wifi: iwlwifi: mvm: unpublish BIGTK before D3 rekey frees it
Date: Thu, 10 Dec 2026 17:44:21 +0200
Message-Id: <20261210174221.2f615a44251b.Ib824bc59a59b2c1ce77b51a14e8d3bbd65e4a857@changeid>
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

When the FW reports a BIGTK rekey on D3 resume for a key index that is
already installed, ieee80211_gtk_rekey_add() replaces and frees the old
key. While still in D3 the driver's set_key callback returns early, so
the DISABLE_KEY for the old key doesn't clear the beacon protection key
pointer. The pointer is only updated after the rekey returns, so RX of a
beacon with a failed MIC in that window dereferences the freed key and
writes to freed memory via ieee80211_key_mic_failure().

Clear the beacon protection key pointer before the rekey so that the
synchronize_net() done by mac80211 before freeing the old key covers
any RX reader, and restore it if the rekey fails.

Fixes: 50dc4270ba60 ("wifi: iwlwifi: mvm: don't remove all keys in mcast rekey")
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/d3.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
index 6524945b55e2..7e583a093544 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
@@ -1915,10 +1915,12 @@ iwl_mvm_d3_igtk_bigtk_rekey_add(struct iwl_wowlan_status_data *status,
 				struct iwl_multicast_key_data *key_data)
 {
 	struct iwl_mvm_vif *mvmvif = iwl_mvm_vif_from_mac80211(vif);
+	struct ieee80211_key_conf *old_bigtk = NULL;
 	struct ieee80211_key_conf *key_config;
 	struct ieee80211_key_seq seq;
 	s8 keyidx = key_data->id;
 	bool old_igtk_freed;
+	bool bigtk;
 
 	if (!key_data->len)
 		return true;
@@ -1927,10 +1929,22 @@ iwl_mvm_d3_igtk_bigtk_rekey_add(struct iwl_wowlan_status_data *status,
 	old_igtk_freed = mvmvif->deflink.igtk &&
 			 mvmvif->deflink.igtk->keyidx == keyidx;
 
+	/* unpublish the BIGTK so RX can't use it once the rekey frees it */
+	bigtk = vif->type == NL80211_IFTYPE_STATION &&
+		(keyidx == 6 || keyidx == 7);
+	if (bigtk) {
+		old_bigtk =
+			rcu_access_pointer(mvmvif->bcn_prot.keys[keyidx - 6]);
+		RCU_INIT_POINTER(mvmvif->bcn_prot.keys[keyidx - 6], NULL);
+	}
+
 	key_config = ieee80211_gtk_rekey_add(vif, keyidx, key_data->key,
 					     sizeof(key_data->key), -1,
 					     false);
 	if (IS_ERR(key_config)) {
+		if (bigtk)
+			rcu_assign_pointer(mvmvif->bcn_prot.keys[keyidx - 6],
+					   old_bigtk);
 		/* FW may send also the old keys */
 		return PTR_ERR(key_config) == -EALREADY;
 	}
@@ -1944,7 +1958,7 @@ iwl_mvm_d3_igtk_bigtk_rekey_add(struct iwl_wowlan_status_data *status,
 		mvmvif->deflink.igtk = key_config;
 	}
 
-	if (vif->type == NL80211_IFTYPE_STATION && (keyidx == 6 || keyidx == 7))
+	if (bigtk)
 		rcu_assign_pointer(mvmvif->bcn_prot.keys[keyidx - 6],
 				   key_config);
 
-- 
2.34.1

