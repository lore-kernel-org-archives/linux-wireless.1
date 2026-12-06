Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572414;
	b=IqKUgcByVUhu5WvYBf2saz/cFuxXQvxVxWHrZv+hBl4iw/sbrSxMOKYzvu87oOTIe1aM
	 xZYSzJq3mD686M/3BVQSeaMzU1tcdUGrYYDXhNBwXYXjm8JbhrrcHfUAxayeVNsrezs6w
	 c4HuG2rnWsjfHv7PcRFW3igMeJc/BJfBOuFQa1512IUClqJ2Et4ITbNk6/K6FrmTTW8Zz
	 j1bmMjCo84YgkhmfVgVwyN3wbpfAnjXgAlmtDmmWrR2Ns/tif/R7pMzLovemJdOgo1rzy
	 P68X2jH9OQKNsH0HoaEr28KPeuxb+QKTPCKbD+EcHrHSsRTfQOXo+1GixF2iqHgsYcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572414;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=6iL+n0HWaqiQKVzlGmI+VflBw40155OejkUQdcoD7NM=;
	b=uj9TMDrGd/kKTXKxLA/oiia3bOXhOCVFSlRgHRYmGudXAnSyW2YaEK3gOBq4WW01ekX2
	 tmsYywcNF1Zqpa3x9mzuPxzmAV8oPcHNs6CcyXkrhqC+odokZ5KUC+psizgR0xEPnQb/Z
	 HAxdh68UbXS4XTNOv19qj/3gmicPoDenmzjLiEY0b8be6avuWiyXyws2wv3pIJKlWbftu
	 DsvnKefBOHOM8SfAtUZbdU4K+VGfEdTqHYaNThr/6sxl6Z3n7ZGu5J0RpML9Ys8HN6Yoq
	 imlHKaNv+l66lpZaG1Ij11kZ9m1ZRTNmpEtwDaWw5IFiFTeTvv+ivIFnwCw0pfYK1OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ybxj1mNX;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86D5606A333
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86D5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ybxj1mNX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572413; x=1828108413;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6iL+n0HWaqiQKVzlGmI+VflBw40155OejkUQdcoD7NM=;
  b=Ybxj1mNXFYqfR2imsbIe5XTTfF8IgtUTbmKF6OUq28rQZmP0OKRORlRz
   woIJuCso3k+PPqO2Ybqx9Mrj9PcIjid/ZnSSteriqDyXMRANQ+ej43fE7
   DGeSd3jM/dwNmGFs4tJi7j59ef9h0eOcjDRtcnvyQcoPgLCp76lQ2s89Q
   gue1d9GE1aFhaz+r/jkm0pd3WmN2A79JGuhsOWGjMOwAM/IOY84HEuje3
   tVkYkrMCpCM0bZQgsn0g/U0GvRJowH43Zlaz+PAQA0ONiwT3co9b3vPp5
   /1LdHBGQDqVWKK70roQn5RQXHX8UUt5j+HwC6AYGoYlstlh0q2klqywPR
   w==;
X-CSE-ConnectionGUID: bkdk+1QoSkOveAYAF3qJuQ==
X-CSE-MsgGUID: 6FrI1eXNS2qbry3LJZttnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503062"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503062"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:33 -0800
X-CSE-ConnectionGUID: oZQAqmvjS2W5GiDIweAGHw==
X-CSE-MsgGUID: X4SOqUtCTg2/8CKR9Snd3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140301"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:33 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 05/15] wifi: iwlwifi: mld: stop supporting TX_CMD version 11
Date: Sun,  6 Dec 2026 17:55:08 +0200
Message-Id: <20261206175328.c11419165508.I41a36c489e4804c385988dc5426ea45e3f426081@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
References: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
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

The oldest firmware core supported by devices that use the iwlmld op
mode is now core107, which uses version 12 of TX_CMD.
No supported firmware uses version 11 anymore, so always maintain the
gp2 timestamp for TX commands.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/tx.c | 6 ------
 drivers/net/wireless/intel/iwlwifi/mld/tx.h | 4 ++--
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.c b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
index 5e57909f5d16..6c3b6a28b5bc 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
@@ -129,9 +129,6 @@ void iwl_mld_tx_gp2_start(struct iwl_mld *mld)
 {
 	lockdep_assert_wiphy(mld->wiphy);
 
-	if (iwl_fw_lookup_cmd_ver(mld->fw, TX_CMD, 0) < 12)
-		return;
-
 	iwl_mld_tx_gp2_refresh(mld);
 }
 
@@ -140,9 +137,6 @@ void iwl_mld_tx_gp2_stop(struct iwl_mld *mld)
 {
 	lockdep_assert_wiphy(mld->wiphy);
 
-	if (iwl_fw_lookup_cmd_ver(mld->fw, TX_CMD, 0) < 12)
-		return;
-
 	wiphy_delayed_work_cancel(mld->wiphy, &mld->tx_gp2.wk);
 
 	atomic_long_set(&mld->tx_gp2.valid_until, 0);
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.h b/drivers/net/wireless/intel/iwlwifi/mld/tx.h
index 4dda0a1a9213..58ed23238121 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.h
@@ -87,8 +87,8 @@ void iwl_mld_tx_skb(struct iwl_mld *mld, struct sk_buff *skb,
  * schedules @wk to refresh gp2 in process context and adds @delta_us to the
  * host clock to timestamp queued frames.
  *
- * A zero @valid_until leaves frames unstamped, including on older firmware
- * without TX_CMD v12. A deadline that wraps to zero is published as one.
+ * A zero @valid_until leaves frames unstamped. A deadline that wraps to zero
+ * is published as one.
  * Failed refreshes clear @valid_until, leaving @delta_us for old readers, and
  * schedule a retry with %IWL_MLD_TX_GP2_RETRY_PERIOD rounded for timer
  * coalescing, even without further TX traffic. Old readers may retry sooner.
-- 
2.34.1

