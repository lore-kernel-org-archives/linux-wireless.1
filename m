Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716034;
	b=QJitDwazwe/ZmPt4WrDACMYrzeBOSwXCDwKTLnxU9ue3fcfdWj5gZdTkJ2e/4ZtJSPUh
	 0/xmwCI0Se2fpfLZOzG6so6PDSeSGzsCvrbsYI6XsQ58V17vWcwLaukHsj92a38YVHfyy
	 +qxJ9BQc2q6yYyLTffmX53k+Fb9f1cGR2n1sMnb8UDkc/tkcBKF8uETiqGHvPFpMW1JJT
	 /HEyJpjqlhnqVpk4WPqCm7eQcIYaRaa1dh5sHAHPT+AIz/91I5SNskkRxb5Osd1zeRhHE
	 HrDIQBzeGEArlfJjeMrsEQbzY8nUjqrg1xDW9u215tO8M/XNyC0oRK3I6IFNgl2dfRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716034;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=iD4BnNV960s3BfiCR7N8eLZFPQxk+9xyw11UlRBlRBM=;
	b=JSkDHPjOlzAAjhLlu30KB6zAiw+Rg/cjKDhy61ONTVCM5iWMaJ1DjDXeOcwm7cJS8Tph
	 ndCI5atXkRjWxCLBXufau08BNKEf14Iry9MQIDMfFP7XYhJtEDe1RsZTVtasKOdGvwBJy
	 qY+2qMJS218kERciX7vdq1I2o6xUyoa8RoSplzboEnBOGzL/dP0AtUsnehkyeMBpKqSNQ
	 iKYnwLCfqEPjwSrPsE1qvwPNFUsbqzCLJt1Id/vWLZdzeNhdfZ6Hwq2cDXst5d/YYBItU
	 sB+bKyElTOGZkgzm3q9SDtI9jWGBl3s/NAoOlEc9e1yEu89xLIG09ctn0DXd8ykEfhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JE34IlbP;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76399606A338
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76399606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JE34IlbP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716034; x=1828252034;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+fJ/RDyCvw/NlBFRzzraoQTJ1hMkLxyOymVXfIrcNzU=;
  b=JE34IlbPakiRIDcpvOs+u1D5bZ64OzvORMP1wTFSRmYcCfxszS9YtTWd
   dqktAYQ1y7/9CBVz8f0OFvlYOcYtlkLAHfC6wy0/X6dMLV9guPJIYG47A
   H8MCrGiHX1CMl6Rwfsd+xgu/UkStJoMaBvlW8XqYKNjmocOujo0AACtR9
   daZiWYw7FK0ujtzSluyJWkZvWfPCfbuLVuHe2TqqHeuagip3g9jnmPrDW
   cLKcn879kdvylaOlaJ2ZkOGa5xIPSMFcz6P7v0deH/h/XfNVuRfnSEr1F
   L4GIVUeiKTMmX/zNmjoGTm1Et5RnNNubVQ4bw8nFbXHMFllohQe0Gxbob
   Q==;
X-CSE-ConnectionGUID: S5K9PlhdRDCU+AJVIO/H+w==
X-CSE-MsgGUID: E9wb0SLwQpC0nTpsaL4Pqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232288"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232288"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:14 -0800
X-CSE-ConnectionGUID: oPvf26BKSRKIAz9qFA1NrQ==
X-CSE-MsgGUID: rOr8x2e6Tbavlg7n/1TNPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716249"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:13 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 09/15] wifi: iwlwifi: mld: add a stricter fw-link lookup variant
Date: Tue,  8 Dec 2026 09:48:46 +0200
Message-Id: <20261208094658.fd8db338e1c3.I5609e5e94c3964089e3b965622017dae1bb38af5@changeid>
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

From: Johannes Berg <johannes.berg@intel.com>

Add a variant of iwl_mld_fw_id_to_link_conf() with another
argument indicating whether an unknown link is a FW error,
and do an IWL_FW_CHECK() in that case. The next patch will
use it for the OMP notification.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mld.h | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.h b/drivers/net/wireless/intel/iwlwifi/mld/mld.h
index 4ada4c5f8c43..c1cdb451574c 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.h
@@ -6,6 +6,7 @@
 #define __iwl_mld_h__
 
 #include <linux/leds.h>
+#include <linux/args.h>
 #include <net/mac80211.h>
 
 #include "iwl-trans.h"
@@ -567,7 +568,7 @@ iwl_mld_allocate_##_type##_fw_id(struct iwl_mld *mld,					\
 static IWL_MLD_ALLOC_FN(_type, _mac80211_type)
 
 static inline struct ieee80211_bss_conf *
-iwl_mld_fw_id_to_link_conf(struct iwl_mld *mld, u8 fw_link_id)
+_iwl_mld_fw_id_to_link_conf3(struct iwl_mld *mld, u8 fw_link_id, bool null_ok)
 {
 	struct ieee80211_bss_conf *link;
 
@@ -580,9 +581,23 @@ iwl_mld_fw_id_to_link_conf(struct iwl_mld *mld, u8 fw_link_id)
 	if (IS_ERR(link))
 		return NULL;
 
+	IWL_FW_CHECK(mld, !(null_ok || link),
+		     "No link for fw_link_id %d\n",
+		     fw_link_id);
+
 	return link;
 }
 
+static inline struct ieee80211_bss_conf *
+_iwl_mld_fw_id_to_link_conf2(struct iwl_mld *mld, u8 fw_link_id)
+{
+	return _iwl_mld_fw_id_to_link_conf3(mld, fw_link_id, true);
+}
+
+#define iwl_mld_fw_id_to_link_conf(...)				\
+	CONCATENATE(_iwl_mld_fw_id_to_link_conf,		\
+		    COUNT_ARGS(__VA_ARGS__))(__VA_ARGS__)
+
 #define MSEC_TO_TU(_msec)	((_msec) * 1000 / 1024)
 
 int iwl_mld_get_systime(struct iwl_mld *mld, u32 *gp2);
-- 
2.34.1

