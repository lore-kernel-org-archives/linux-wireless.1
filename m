Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329584;
	b=Fqj12ILPt8KYi+kCsn1X2BgirdcmssclILQuChRahlhkyQTXiksa305ywXDqX8QAJ6NX
	 Gib19r7kcisWrvilxpyVNj00g7ElOsfQ/X1eyk/wV4YeVBAYbwi3/+m9PLI5f1M/yNw6T
	 nU4XEbDYW6DvMNVbnK2DW2fPokoAU3ugZ4l3Jkdj9WaU96tcP91Zonn/iygqemzhiyvHz
	 g+uLFDt2ZSqykYpGTjNBmEaENnBOkqDrRB8KcOTT6+oVE5nIy2oj7M+EoORjCYLMdxojm
	 6L/90ZJWzJ1FEtWjWVLrqSy9SSlzZmIl7goMcblIW6XCW9Cyask29qt3cQwmqRToO7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329584;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=rP+vofP/JMzFE7fztC6d1Mgy766cXhqF5uWIZ3TWELc=;
	b=ikOleNXTav01NMtL2s4wQc7lVFz7V3GrUXZRIWoRPgqRiyBre6nptO2V/bTwmBt3lFOT
	 9UNKHexu8Mo5F/njUlgO8rfVbyBl0+5gYQ2Px4jXOUEWWp9uF0ROE7fap2KLkEsr3Xlry
	 Oj6Su1QXTuFdm/3u1FDA+1JmCkJvuuiiaKDEnusLzULTBzhBHZeHBxOe16l06fUnHNbZE
	 3lfASW9E2F8w9x+66JsAB7J+ofwqFmO59s97MUgYcKNOXhwf/yhMl4IV60LGnCVXpIKfV
	 L1FZILz4RErUXt/VKPX+HYg+QXGQla72w250Wf4Qjmi04tXkdW5sM67WgRBzULlVh7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jqh9U703;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7297606A681
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7297606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jqh9U703
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329584; x=1827865584;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=rP+vofP/JMzFE7fztC6d1Mgy766cXhqF5uWIZ3TWELc=;
  b=jqh9U7039rHB2fqP5vxZ8aOuf+SGB8vSEyZt6aZ5J+0X2gUKQrpOesRK
   yjC0n86iH9XWvcCq0cSmlpu/WiFTfm6D11JNugics3vCjJCWAPLr1HDbk
   vT/abjKmzDf6XHrxFeSYelyXUziSq0rvms/7VJg/0BpT0z/UOB+p6XPI+
   3Gr4OdrO1XQQScnVMpqcIXjHyQVhYTZsEr9znQWa9N+T7bGqSf4MrsH+E
   ypbPcfoXNv4GVSYFwVm3nY7OLXZrMYOX9D9Nc82ycaZYT8m2U1nRp7kcl
   Ag1reJR4onviNWng6/lmjVlDfoyPa8T99HJb+w5kQQMrGmBbqMMcAC/tv
   g==;
X-CSE-ConnectionGUID: ythG++TNT6mfcUyJ43sXug==
X-CSE-MsgGUID: +MtApDSVSVC7zoMGV3ZPHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160141"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160141"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:23 -0800
X-CSE-ConnectionGUID: d4JjO05zSHSdsEF+XlM0Zg==
X-CSE-MsgGUID: akiG5Qg8SB6bnNdqTPRfGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554582"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:22 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 00/15] wifi: iwlwifi: updates - 2026-12-03
Date: Thu,  3 Dec 2026 22:27:59 +0200
Message-Id: <20261203202814.2625864-1-miriam.rachel.korenblit@intel.com>
X-Mailer: git-send-email 2.34.1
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

Hi,
The ususal features, fixes and cleanups from our internal tree.

Thanks,
Miri
---

Johannes Berg (6):
  wifi: iwlwifi: load external FSEQ if present/needed
  wifi: iwlwifi: mld: enable context analysis
  wifi: iwlwifi: mvm: enable context analysis
  wifi: iwlwifi: dvm: enable context analysis
  wifi: iwlwifi: mei: enable context analysis
  wifi: iwlwifi: enable 2x LDPC TX support

Miri Korenblit (7):
  wifi: iwlwifi: mld: remove unused variables
  wifi: iwlwifi: let the op_mode send the TXQ allocation command
  wifi: iwlwifi: ctx-info: align structure layout to the FW
  wifi: iwlwifi: give each op mode its own configure_rxq()
  wifi: iwlwifi: dbg: apply the debug config only when the FW isn't
    running
  wifi: iwlwifi: mld: validate the iwl_wowlan_info_notif
  wifi: iwlwifi: pcie: don't send commands with irq off

Pagadala Yesu Anjaneyulu (1):
  wifi: iwlwifi: support mandatory external FSEQ images for SCP2
    platforms

Shahar Tzarfati (1):
  wifi: iwlwifi: mld: return standard errno from iwl_mld_tx_mpdu()

 .../net/wireless/intel/iwlwifi/dvm/Makefile   |   2 +
 drivers/net/wireless/intel/iwlwifi/dvm/agn.h  |   5 +-
 .../intel/iwlwifi/fw/api/ctxt-info-v2.h       |   8 +-
 drivers/net/wireless/intel/iwlwifi/fw/file.h  |  12 +-
 drivers/net/wireless/intel/iwlwifi/fw/img.h   |   5 +
 drivers/net/wireless/intel/iwlwifi/fw/init.c  |  62 -----
 .../net/wireless/intel/iwlwifi/fw/runtime.h   |   1 -
 .../net/wireless/intel/iwlwifi/iwl-dbg-tlv.c  |  14 +-
 drivers/net/wireless/intel/iwlwifi/iwl-drv.c  | 232 ++++++++++++++++++
 .../wireless/intel/iwlwifi/iwl-nvm-parse.c    |   6 +-
 .../net/wireless/intel/iwlwifi/iwl-trans.c    |  15 +-
 .../net/wireless/intel/iwlwifi/iwl-trans.h    |  67 ++++-
 .../net/wireless/intel/iwlwifi/mei/Makefile   |   2 +
 drivers/net/wireless/intel/iwlwifi/mei/main.c |   8 +-
 .../net/wireless/intel/iwlwifi/mld/Makefile   |   2 +
 drivers/net/wireless/intel/iwlwifi/mld/d3.c   |  93 +++++++
 drivers/net/wireless/intel/iwlwifi/mld/fw.c   |  56 ++++-
 .../net/wireless/intel/iwlwifi/mld/iface.c    |   8 +-
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |  13 +-
 drivers/net/wireless/intel/iwlwifi/mld/sta.c  |  12 +-
 drivers/net/wireless/intel/iwlwifi/mld/tx.c   |  93 +++++--
 drivers/net/wireless/intel/iwlwifi/mld/tx.h   |   2 +
 .../net/wireless/intel/iwlwifi/mvm/Makefile   |   2 +
 drivers/net/wireless/intel/iwlwifi/mvm/d3.c   |   3 +
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c   |  59 ++++-
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c  |  23 +-
 drivers/net/wireless/intel/iwlwifi/mvm/sta.c  |  88 ++++++-
 .../wireless/intel/iwlwifi/mvm/time-event.c   |   1 +
 .../intel/iwlwifi/pcie/ctxt-info-v2.c         |  75 +++++-
 .../wireless/intel/iwlwifi/pcie/internal.h    |  19 +-
 .../net/wireless/intel/iwlwifi/pcie/tx-gen2.c | 119 +++------
 drivers/net/wireless/intel/iwlwifi/pcie/tx.c  |   7 +-
 32 files changed, 877 insertions(+), 237 deletions(-)

-- 
2.34.1

