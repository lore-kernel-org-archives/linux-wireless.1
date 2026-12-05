Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499131;
	b=k0l+kHMtjzkSh3mRnvk79EYwlAbFaHZGXIwcFrv0DSK+02eczBlt94gWkviERPhPpMd3
	 emWswU+AZbIc1G13YwdArRtWC1JK4PPUYLwZR2yHaNLTTcrQF5k9/Qs9aAFGvTNlY3ll9
	 YEKuskSaYV5DKBQwnUvaYoTgy86Zg2RHw1V3Z7QN88qaQYb9ROKZ9vX2WVJWj8cGAKZnz
	 YfulzvSHZllVyxZYaZXXg27eWBuC3wCFpJ0ydpL38sSY+QM/2cFaVf9IR+J5JrBQo7Sob
	 +qQbC9Qx6k2UKuo1V1eKkYuqeytGVgNFYtZXKBigBtzGngWxPYoyUKJh5uFRwAYKxKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499131;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=llJCJM1OPkkjbE1Y/J+hcD87VFnKF3h4rDlrSWO36Pc=;
	b=xw7OZp6dgXILJEHB3949QlYhDQxtCZhGCNd6p3CcODmvczyvFtZN7b3XyKRDNslpw/HS
	 C6YZqMmJ0BOfpuE+5Tf1UhhJT9NGcFABOcRwh4lJIZusEbdBRoASkakp/L2Pom2U2d4Fp
	 YVEub2BXDAzxK6g9fg4p9+oleFUebiBqyxCtqtpYmUyX5gK5E7r2c3fiyA6/U2E5FFgot
	 eV+UkBQy0knisVheNW1QMmP3b3qYDFIPnQptRThF14/xQAoDpj3IUVah8KKwgjwwfed0l
	 Gzic8nATcG6UhfIovdEWmVUZXXeWATS5ojrh/HxIuw/EmQR2BPrJPWbTzGKA2m/Aanw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CteWBVA7;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC032606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC032606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CteWBVA7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499131; x=1828035131;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=llJCJM1OPkkjbE1Y/J+hcD87VFnKF3h4rDlrSWO36Pc=;
  b=CteWBVA7y/hZi25Ak8iaosBW2ONxMpdMe0e2Ak1f6yGG1xQDA4i1Ph7X
   r1ORQ5IlL5Cns/Fy5onCoyVJ6JDXf0coz+UkbhQ8lyhFeCjHAmNkk/lpq
   Kjjz3Sl/QnCYCvT54aPbBSI137p6X31v1fGSc93soB2lh0oxPmncj8jeX
   A3tRLGOTcRt5boTmOnC62SXMttE+Kiv0p9gUFHrwQF827scet48zXXVBK
   olqcKuVivgptjJ9ZrzM9zu5ubC1/GbBUxLmPT0YUVsYXZqOdQcMgo+j2+
   Xc+XZKj/1G3cdS9MPqhj6tLuwIfXBwRD+vuOWlNFmIDylVvousELFbXZx
   A==;
X-CSE-ConnectionGUID: DdJ2UVy7TXSH9ICYxt3aGA==
X-CSE-MsgGUID: nFJcDEd1QD6azJtYWugWMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466646"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466646"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:10 -0800
X-CSE-ConnectionGUID: KY9fh+2qTQWt9tJk3U1qdQ==
X-CSE-MsgGUID: 226aFjteR6WPoHiN44GGDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904006"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:09 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 00/15] wifi: iwlwifi: updates - 2026-12-05
Date: Sat,  5 Dec 2026 21:33:46 +0200
Message-Id: <20261205193401.205252-1-miriam.rachel.korenblit@intel.com>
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

Hi

Usual features, fixes and cleanups from our internal tree.

Thanks,
Miri
---

Benjamin Berg (6):
  wifi: iwlwifi: mld: simplify status decoding
  wifi: iwlwifi: mld: remove TSF_OVERLOAD flag usage
  wifi: iwlwifi: pcie: split iwl_pcie_rx_handle_rb
  wifi: iwlwifi: prepare for split RX command buffer handling
  wifi: iwlwifi: pcie: handle split RX buffers
  wifi: iwlwifi: mvm/mld: build fragmented SKBs for split RX packets

Emmanuel Grumbach (1):
  wifi: iwlwifi: fw: poll the right LMAC when dumping PHY prph

Johannes Berg (5):
  wifi: iwlwifi: mvm: don't take RTNL for NVM/INIT ucode
  wifi: iwlwifi: mld: don't take RTNL for NVM/INIT ucode
  wifi: iwlwifi: mld: unify SCD command flags check
  wifi: iwlwifi: fw: api: update BAID modify API
  wifi: iwlwifi: fw: api: update key API

Miri Korenblit (3):
  wifi: iwlwifi: validate host commands in the transport layer
  wifi: iwlwifi: move the fragmented PNVM indication to trans conf
  wifi: iwlwifi: rework the PNVM transport APIs

 drivers/net/wireless/intel/iwlwifi/dvm/rx.c   |   6 +
 .../wireless/intel/iwlwifi/fw/api/datapath.h  |  39 +-
 .../net/wireless/intel/iwlwifi/fw/api/rx.h    |  30 +-
 drivers/net/wireless/intel/iwlwifi/fw/dbg.c   |   7 +-
 drivers/net/wireless/intel/iwlwifi/fw/pnvm.c  |  23 +-
 .../net/wireless/intel/iwlwifi/iwl-devtrace.c |  12 +-
 .../net/wireless/intel/iwlwifi/iwl-devtrace.h |  10 +-
 .../wireless/intel/iwlwifi/iwl-nvm-parse.c    |   1 +
 drivers/net/wireless/intel/iwlwifi/iwl-prph.h |   1 -
 .../net/wireless/intel/iwlwifi/iwl-trans.c    |  86 ++--
 .../net/wireless/intel/iwlwifi/iwl-trans.h    | 140 +++++--
 .../net/wireless/intel/iwlwifi/mld/debugfs.c  |  10 +-
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |   7 +-
 drivers/net/wireless/intel/iwlwifi/mld/mld.h  |   8 +
 .../net/wireless/intel/iwlwifi/mld/notif.c    |   8 +-
 drivers/net/wireless/intel/iwlwifi/mld/rx.c   |  18 +-
 drivers/net/wireless/intel/iwlwifi/mld/tx.c   |   4 +-
 .../net/wireless/intel/iwlwifi/mvm/debugfs.c  |  10 +-
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c  |  23 +-
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c   |   6 +-
 drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c |   9 +-
 .../intel/iwlwifi/pcie/ctxt-info-v2.c         | 151 ++++---
 .../wireless/intel/iwlwifi/pcie/internal.h    |   5 +-
 .../intel/iwlwifi/pcie/iwl-context-info-v2.h  |  16 +-
 drivers/net/wireless/intel/iwlwifi/pcie/rx.c  | 394 +++++++++++-------
 .../net/wireless/intel/iwlwifi/pcie/trans.c   |   6 +-
 .../net/wireless/intel/iwlwifi/pcie/tx-gen2.c |  40 +-
 drivers/net/wireless/intel/iwlwifi/pcie/tx.c  |  50 +--
 28 files changed, 631 insertions(+), 489 deletions(-)

-- 
2.34.1

