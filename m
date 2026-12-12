Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101512;
	b=ygJJ8oetQekBb1qlDQ5KH+XEqmqTQs85rMQCXXABZ3it/M4+0/i7uE9XJq01dV30xCd7
	 4sQcgRl8sPPxkiWEqrM7RI8bmvitEu+z5D9yUeNccxuoMWCYrRv0Wjr2+6N92X14zm/UJ
	 668R2pfGrgmbUji0OXUl/Jlzr59ff3jMb665OLwGOi/+EWFOz+KYNIo+DlMFDdj8oFET9
	 ITEWCC1fklKSFO/JCcFM3JHcFgclRHCTiQNKcCyEZ5BvizuP4B8QyQt/FL9Tz8ADAeLIG
	 wCAk+Ay8uzi/gLBmnvZKI2GWBgc/X2Tm3DUP5rD1ifHSeMJhy3S8E7kgTFlR7I29skA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101512;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=L5wXL5/TgcK1PJPnbUSTrYHPi+VP1TS0brU75RbOYrU=;
	b=0LAOkPdB+xZZDDW7lBRyenREPc86S5hq5jtC80hqgHbLkRdD8Gg9MX1e23owlyssjGCK
	 nILAcWbbp2PvsB0ZrhgRGgHXvUE9pJGnJiBlxjdyfGKFmkNC/LU114pQylUVK1EbGx2FQ
	 00dWp0GJaMOabsb1DQp3ENv8FmIcxO3h43UZ0SdmWEDD6clc4Im4GODlinKlUEA44lttY
	 yM9YXE2N2uceDNY/5CRZIsD8TaBQD8wq/WeoMgYOEALyXFM/sQAWy6wKB2WqUrWZsmSbh
	 DKJlPFezkpaiqCDuMvxFvdrqrNPXalot+m7Xj2riWxYXEYL8HUCLkeljsbZvjlwaDBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GfOiVhLO;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A057B606A325
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 18:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A057B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GfOiVhLO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797101512; x=1828637512;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=L5wXL5/TgcK1PJPnbUSTrYHPi+VP1TS0brU75RbOYrU=;
  b=GfOiVhLO2erlPNkGC5xLBfRzxKCHZcb8EyHCURG6AWBttwg0ViZRCUXC
   t8876SfQsFhL6WOoS0q6l2DfjcSWdWntidZi7HVGLqWn2CXLFYITOG1lW
   yNpCaAgRGgnBh3MdBlXrKdpKA5/ddZzoel2L3ssJ0YXj1x3w/yBkxcdI5
   gjiryDtoRxjUYpQdWDQ5JVMZOXmYpHqh4ws6EjRx/4QF3oG3QulNf0F7N
   oGaAgvv1xpyjDdfx6NaoNPfaiJcEPSHSzpk12UIwaBL8QXDlsUHxtr5Sh
   AelctqFm8fGYVBZsp5ASdypNXrtxKBrCoCumLBrhqh6DIfv5BPUNA4OW2
   Q==;
X-CSE-ConnectionGUID: f2aCwCpFRWqueJHgtS8EoQ==
X-CSE-MsgGUID: nmlM3ziDRjaR4vlVZ+3lqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6155166"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6155166"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:51:51 -0800
X-CSE-ConnectionGUID: YZd4FakgSxyQOWs3+DSIXA==
X-CSE-MsgGUID: OJMGbr5mQ4OmLo60XBzynQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16355441"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:51:49 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-fixes 3/3] wifi: iwlwifi: mld: init everything before registering the hw
Date: Sat, 12 Dec 2026 20:53:38 +0200
Message-Id: <20261212205322.0cd722a35155.Idd6790098c04826ada6c14d94d0d2ffa69647670@changeid>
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

Once ieee80211_register_hw() returns, userspace may immediately start
using the device and add an interface, especially after a reprobe.
Thermal init may then block on the wiphy mutex (thermal_zone_device_enable
calls get_temp, which acquires it) while userspace holds it, delaying the
rest of the iwl_op_mode_mld_start for a long time.

Some state was initialized only after the registration:
- Thermal: ct_kill_exit_wk may be queued on CT-kill before it is
  initialized, and with power_budget_mw still 0 the cTDP budget
  calculation wraps around, so the FW gets a huge budget and doesn't
  throttle.
- PTP: the RX path (monitor with PTP timestamps) may take the
  uninitialized ptp_data lock and queue the uninitialized work.

Initialize thermal and PTP before registering the hw.

Fixes: d1e879ec600f ("wifi: iwlwifi: add iwlmld sub-driver")
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mld.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index 71832d92024d..cb31661d851f 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -487,20 +487,23 @@ iwl_op_mode_mld_start(struct iwl_trans *trans, const struct iwl_rf_cfg *cfg,
 	if (ret)
 		goto free_scan_cmd;
 
+	iwl_mld_thermal_initialize(mld);
+
+	iwl_mld_ptp_init(mld);
+
 	ret = iwl_mld_register_hw(mld);
 	if (ret)
-		goto low_latency_free;
+		goto ptp_remove;
 
 	iwl_mld_toggle_tx_ant(mld, &mld->mgmt_tx_ant);
 
 	iwl_mld_add_debugfs_files(mld, dbgfs_dir);
-	iwl_mld_thermal_initialize(mld);
-
-	iwl_mld_ptp_init(mld);
 
 	return op_mode;
 
-low_latency_free:
+ptp_remove:
+	iwl_mld_ptp_remove(mld);
+	iwl_mld_thermal_exit(mld);
 	iwl_mld_low_latency_free(mld);
 free_scan_cmd:
 	kfree(mld->scan.cmd);
-- 
2.34.1

