Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917360;
	b=ZU18y3lDgYkiv0yRW6goaYNP23nr0tFyUZCSXCwoIFgr14Tv8qN3OBduIHaLkOBLsrPO
	 22YCpKAqNU60deiifBxBlXehd1aUOpPdGOH13oWORJ6wrsKhcKDTgMJZt1cQ8U9MS1IVC
	 K7E7WiYkqzWI/c8aejr2hJk9DgP56Hk6oP9yKppKBJl3bssbP3MsxaAzvdOHtMBcp9ama
	 l62MOwaFCFMV91ZRWLUvJh944c5NjHh2L6mmLkTfafVCwHuzbnEMUcY4Qq6e+FRIfjscD
	 sUBDBUYL8qKY2MLp46+eIbFqItn/U9enpv97FhJfqHhKsCTjJMPaz0FtKdx6VjS9nUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917360;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=sbYL0orauZpJW6J4WKwZBtq29QuvnIR77QgsWimB9+8=;
	b=GF2hXS3Z75lUBg6pp8vEndtGS7ie6P1ppDAtKVwNnpkib9NtaZCzIipACmIoqCP7a0uI
	 jmcccFHOL9csjS+h1o4dYzV1gfhKVQjGWcv0JuunydoMcRD6U2LUHJCLPa6+H3B3cUFVp
	 7/DV/GlnjxAdKZVVZgb91KDglc4zbozOncD8Ony6meW04mD8jSS791LeuVZsJ2/s1m6yJ
	 AZmDghVXybUkveTY0xGfLskahRBIvKVFlJysCjtW1zHZxTHs5ZSsCfwUC24bfiSW37jPq
	 ln04bHa4E7mGpYPNYevVkrE+dOMK79eknPljkDkJogyoc85dvSQGph/z7C7zbY28hPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EgvqQOP5;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C23E606A330
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C23E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EgvqQOP5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917360; x=1828453360;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=sbYL0orauZpJW6J4WKwZBtq29QuvnIR77QgsWimB9+8=;
  b=EgvqQOP5oey95zkvtRuwMxiWSQeyyNqAFOHVoyoYPX8BIeY51152UGmx
   wuoiij1yGhbhp3DA3s7UmVWl/o5/138c2Tp+3CvABwVrRXP4ng3gu+Dq2
   lGPtsctmRu6DMfnJfKjICiiwjAEk240vAKG0J0JYwMIDxCyWeLNj8nNcY
   sQVQa71w5/8bp0WSXicAYBO1TDC4qXw7UsWBBNQIIY4iyfviZWpJIN5SS
   QH+9vHS0HnoB/sgIariUmOa1o6jAcPiTqGiLZqzUUDJ6YGlJxeot2+MwD
   H8NAS5cbbGEp/4w5uRm6xqn36hHM/hZYb4iVld9XsWtZoeVTIC5ikxm0r
   g==;
X-CSE-ConnectionGUID: 5Q3q0APmQu+OjgzMSbEH3w==
X-CSE-MsgGUID: G+8pSEsxTpan8Ev0ycYmEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831544"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831544"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:40 -0800
X-CSE-ConnectionGUID: EyOkMJarQGe7YagMFtD+qQ==
X-CSE-MsgGUID: e1W+tJXTR7mOECwtpP1MrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097451"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:38 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 03/15] wifi: iwlwifi: mvm: fix IGTK use-after-free on D3 resume
Date: Thu, 10 Dec 2026 17:44:14 +0200
Message-Id: <20261210174221.337f68b844f4.I9176b518f8ad5e26d2d661a8c9a961fee601404b@changeid>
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

When the FW reports an IGTK rekey for the key index that is already
installed, mac80211 replaces and frees the old key. As we are still in
D3, the driver's set_key returns early and mvmvif->deflink.igtk is not
cleared, so it is dereferenced after being freed when marking the old
key invalid.

Only invalidate the old IGTK if it has a different index and thus is
not freed by the rekey.

Fixes: ac0c6fdc4c56 ("wifi: iwlwifi: mvm: update IGTK in mvmvif upon D3 resume")
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/d3.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
index bf2ba9ef1ddc..6524945b55e2 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
@@ -1918,10 +1918,15 @@ iwl_mvm_d3_igtk_bigtk_rekey_add(struct iwl_wowlan_status_data *status,
 	struct ieee80211_key_conf *key_config;
 	struct ieee80211_key_seq seq;
 	s8 keyidx = key_data->id;
+	bool old_igtk_freed;
 
 	if (!key_data->len)
 		return true;
 
+	/* a same-index key is freed by the rekey, the driver is not notified */
+	old_igtk_freed = mvmvif->deflink.igtk &&
+			 mvmvif->deflink.igtk->keyidx == keyidx;
+
 	key_config = ieee80211_gtk_rekey_add(vif, keyidx, key_data->key,
 					     sizeof(key_data->key), -1,
 					     false);
@@ -1934,7 +1939,7 @@ iwl_mvm_d3_igtk_bigtk_rekey_add(struct iwl_wowlan_status_data *status,
 	ieee80211_set_key_rx_seq(key_config, 0, &seq);
 
 	if (keyidx == 4 || keyidx == 5) {
-		if (mvmvif->deflink.igtk)
+		if (mvmvif->deflink.igtk && !old_igtk_freed)
 			mvmvif->deflink.igtk->hw_key_idx = STA_KEY_IDX_INVALID;
 		mvmvif->deflink.igtk = key_config;
 	}
-- 
2.34.1

