Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240777;
	b=j049fYBjzDfM4+yD2GUTKFeV3damtUq8qb+Ts4dqW4QGU41V5CtEZ2piJ64WUu26HsSg
	 YcweUm3u5hu9ZN3TV6JJzQXsW4Ng2Dmt8hNcBSUXPwdmughpNoDwrUo+bUOQJLGrO9FXI
	 S2s3neo/5Z9a5DF9EXuNt4mKhA2lFSDvSdmjFHiADip6HHKHOK5RpDRfJYBRXTlBkmlmb
	 Oy9KxguVCNHZD6EwY1VjZJeDWtKIOViZJYuLY9VMYjLMNAzBsGc5rOV5T7+het38Gk7+6
	 tzTI3bX+0nfh4n2CUhBnH8eriNNMok5ercZBAkUsVAn5d2OX+RsBdOEASCyA0e44wjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240777;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=aXJIdeKgB/y/v9VsoxHbKoAEiZIb/HV/Q7gi7iFtvC0=;
	b=4bS7pcU5ggDOsTE6culTtau1XiCBggnuxpV/NzWZojGO7E3bqlTlDNPDNVcsq3EbNdHH
	 c3mB/orIyHpK3eIBZGDaZEmHjNl+VrKYnrA9wVOHH3Ahgc0uBcY0sTaXldXz7HKckwWsk
	 PzUjW+l0T2Nnh2Yn99Pny36zrVL99vvnHy49GSm6M3xI71U6iu8nZ3fboAxBknlAa96Ex
	 nwnRndWUbpun4NnooNaUO1iaM9kE+5CJK8d9ctmQNeVZIMgkjLxnXwkW1mu3PBXUetUAZ
	 oh/+06v97LOqJRX6/SEBnA+HZq30QQOV2HEcC0vrbyT4o5SXpUCnNmauWWAx+PCpJLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VC5DElMm;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB01606A690
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB01606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VC5DElMm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240777; x=1827776777;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=aXJIdeKgB/y/v9VsoxHbKoAEiZIb/HV/Q7gi7iFtvC0=;
  b=VC5DElMmhz75BpONTwPskxQ5kjKiC1NlEmBhw6dBlgwP7WjcQo4BIpXX
   kQLp94VyrDZr1HAGM4mgZoS23EpXH6EGcajAaH9oiQioz1//AFNd/8mwv
   7xtCi0SCiCij6uyDozbKwKIOdXoPOQd+Q9D8siMqqetUSymFbbXom/F4u
   GHfi1QUeFBXEWON4tPRbGRWsGIDPm05zuXJu/J8Cr3qJBZm4Q3Vr8v9JY
   j4GE5AHcJyYto4IHCWgusn0lQhMBvzeYkN+9ahSPWsLc7yJHmMFVrYaPx
   YOHoLjwz/cxfGL/xx9VhsZi1HKWZ+ILRZ90QlF9XUpYDXr+C6W+o5fGmO
   g==;
X-CSE-ConnectionGUID: e5UnyaQAQa63sKYYU8b13A==
X-CSE-MsgGUID: ++NjqryeRoS9n9kaPSvFYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182866"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182866"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:12 -0800
X-CSE-ConnectionGUID: 7Mq5W2AIS6CQcxV73XkAkA==
X-CSE-MsgGUID: i27VSaLlTZGH6TcIGsMQug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396222"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:12 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 iwlwifi-next 10/15] wifi: iwlwifi: mld: dump the FW error logs from dump_error
Date: Wed,  2 Dec 2026 21:13:44 +0200
Message-Id: <20261202211131.049dac400b5f.Ie743c51b74024019c00d176fa650a439830b1301@changeid>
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

The nic_error op must be atomic, but dumping the FW error logs reads the
error tables from the device, which may sleep on some transports.

Dump them from dump_error instead, which can sleep.
Reading the tables later is fine: the FW is halted after the error,
and dump_error always runs before the device is reset or stopped,
so the tables are still intact.

This also fixes a race: do_not_dump_once shares a bitfield with other
fw_status flags that are modified under the wiphy lock, but nic_error
cleared it without holding that lock. dump_error holds it.

Assisted-by: LLM
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mld.c | 21 ++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index 71832d92024d..57ff811964bd 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -671,14 +671,9 @@ iwl_mld_nic_error(struct iwl_op_mode *op_mode,
 		  enum iwl_fw_error_type type)
 {
 	struct iwl_mld *mld = IWL_OP_MODE_GET_MLD(op_mode);
-	bool trans_dead = iwl_trans_is_dead(mld->trans);
 
 	if (type == IWL_ERR_TYPE_CMD_QUEUE_FULL)
 		IWL_ERR(mld, "Command queue full!\n");
-	else if (!trans_dead && !mld->fw_status.do_not_dump_once)
-		iwl_fwrt_dump_error_logs(&mld->fwrt);
-
-	mld->fw_status.do_not_dump_once = false;
 
 	/* It is necessary to abort any os scan here because mac80211 requires
 	 * having the scan cleared before restarting.
@@ -709,6 +704,17 @@ iwl_mld_nic_error(struct iwl_op_mode *op_mode,
 	iwl_mld_cancel_async_notifications(mld);
 }
 
+static void iwl_mld_dump_error_logs(struct iwl_mld *mld,
+				    enum iwl_fw_error_type type)
+{
+	if (type != IWL_ERR_TYPE_CMD_QUEUE_FULL &&
+	    !iwl_trans_is_dead(mld->trans) &&
+	    !mld->fw_status.do_not_dump_once)
+		iwl_fwrt_dump_error_logs(&mld->fwrt);
+
+	mld->fw_status.do_not_dump_once = false;
+}
+
 static void iwl_mld_dump_error(struct iwl_op_mode *op_mode,
 			       struct iwl_fw_error_dump_mode *mode)
 {
@@ -717,11 +723,14 @@ static void iwl_mld_dump_error(struct iwl_op_mode *op_mode,
 	/* if we come in from opmode we have the mutex held */
 	if (mode->context == IWL_ERR_CONTEXT_FROM_OPMODE) {
 		lockdep_assert_wiphy(mld->wiphy);
+		iwl_mld_dump_error_logs(mld, mode->type);
 		iwl_fw_error_collect(&mld->fwrt);
 	} else {
 		wiphy_lock(mld->wiphy);
-		if (mode->context != IWL_ERR_CONTEXT_ABORT)
+		if (mode->context != IWL_ERR_CONTEXT_ABORT) {
+			iwl_mld_dump_error_logs(mld, mode->type);
 			iwl_fw_error_collect(&mld->fwrt);
+		}
 		wiphy_unlock(mld->wiphy);
 	}
 }
-- 
2.34.1

