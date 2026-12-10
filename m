Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917358;
	b=CiYfXBlkQ3hX1WQw+/613tIsD2kqBPoQQJuX97m25EAZiWetlu+SK9EjYCexW+RMEExI
	 QfZ1ApHiAp3My1ww69NS0UrwgrijY71x+aZvrTYorF/dvcoAOCDA8WTDy9sO1jfRyWZqy
	 zab9YFALNS/GCrG3+suvDNtKd8ZGH+7zjNKJ9mMWAQWPQadR1gxFSNsefovW/9pepWel5
	 MTyHF9iz12Gb5IkHxahdteK8zlsq1yZGZT5C0OcW14NdMAVguVi1d49XEgggRngwViXz2
	 Q9HfIPm3+xeY2xXVqFmoURyTlyj3oevHk1ULw16KKsHZAk4zC/8dg5XaYl/a5Ys9u1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917358;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=/wwpF51BfPNiBS15Hxn74kKEVFZgwpHYHV/e8eA0gCc=;
	b=QchupdCDDtI8y0f28wPoMKO0crTSKy6Sh7yVT5eJvQZn+vw6J7WYlqRoIust8zaKNG/B
	 XLN6zGOz+yLJFf7uOtWeCneTdIky2dcmzbGsGckDM+soSSfr2Vla/Nt8uW68YkNw2LhP+
	 o3PV9JGMcZ/G86C5E2t/Rkk6ExzMEn0nuBotKFp5zmIeLmSTXoOp3qqwV5xCZWQzq4++X
	 2w1c3FicGt73kmY4QsTkicQRLvpRaSEDPNQjhJvqgf2y30YnQLvmQfA0wjJNcXOajgEeZ
	 X2Kv1nvNlx5M3Jwo9BirtFYF5dRnGf6q/HjNk1ZrQ3FfKUcdk+P1RZvWD04n7c0D8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jeQR9jWR;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5494606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5494606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jeQR9jWR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917357; x=1828453357;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=/wwpF51BfPNiBS15Hxn74kKEVFZgwpHYHV/e8eA0gCc=;
  b=jeQR9jWRmMBren7owp9jstymQYrsRk0gbNQWevMJLh0MrRdmsZXozACd
   xTzMn7zZ3LMpeFxhj1A0Pqkuqt2iuPP3fMHIV8a+n4XM6flk8a3VotqQc
   QuHM6M7Ts+nVtT3LcQdK+bUisCzVVLWNY0oHbGkGWHFKcoNlrtTd15ELY
   9VPAJgcMgtozSv9dI4WqdQgOyDCjzLB/enHZFgwXFzvETnGK/KyjOiifg
   8OHIrfoDdBn+LR++4ujtpDHs4N0DWhQEV7bbG7T3TdVpVgf8SDzsIy2RP
   cY/V7Jo7/3mogujfwlyDgHoSUqG+9ZRNXqQ248YNUK1SXUyr85c7HzB+0
   w==;
X-CSE-ConnectionGUID: 9wbg60a5RM+asjCWVrTWWA==
X-CSE-MsgGUID: kEP9PEibRFG2cBdS57/alw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831540"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831540"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:36 -0800
X-CSE-ConnectionGUID: n3Y+txafSrywfNjPMpCUGQ==
X-CSE-MsgGUID: D8AR1gdyTGKRDSWVucy0KQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097442"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:34 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 00/15] wifi: iwlwifi: updates - 2026-12-10
Date: Thu, 10 Dec 2026 17:44:11 +0200
Message-Id: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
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

The usual features, fixes and cleanups.

Thanks,
Miri
---

Daniel Gabay (1):
  wifi: iwlwifi: mld: enable NL80211_EXT_FEATURE_SECURE_NAN

Emmanuel Grumbach (6):
  wifi: iwlwifi: mvm: always clear the sta pointer upon sta removal
  wifi: iwlwifi: mld: always shut down RX BA session timer
  wifi: iwlwifi: mvm: fix IGTK use-after-free on D3 resume
  wifi: iwlwifi: mvm: don't build an empty A-MSDU in TSO
  wifi: iwlwifi: mld: add support for HAS_CTRL_PROTECTION
  wifi: iwlwifi: mvm: unpublish BIGTK before D3 rekey frees it

Johannes Berg (2):
  wifi: iwlwifi: mld: set MAC context UHR support
  wifi: iwlwifi: mld: fix IM radiotap polarity

Miri Korenblit (2):
  wifi: iwlwifi: mld: return early before allocating the TX command
  wifi: iwlwifi: mld: fix copyright

nathan errera (4):
  wifi: iwlwifi: mld: nan: don't pass NAN vendor elements to the FW
  wifi: iwlwifi: mld: nan: support version 3 of the NAN config command
  wifi: iwlwifi: mld: nan: add discovery channel links to the bcast sta
  wifi: iwlwifi: mld: nan: support Instant Communication

 .../net/wireless/intel/iwlwifi/fw/api/d3.h    |   1 +
 .../wireless/intel/iwlwifi/fw/api/mac-cfg.h   |  54 +++++++-
 drivers/net/wireless/intel/iwlwifi/mld/agg.c  |   3 +-
 drivers/net/wireless/intel/iwlwifi/mld/d3.c   |   3 +
 .../net/wireless/intel/iwlwifi/mld/iface.c    |   4 +
 .../net/wireless/intel/iwlwifi/mld/iface.h    |   2 +
 drivers/net/wireless/intel/iwlwifi/mld/key.h  |   2 +-
 .../net/wireless/intel/iwlwifi/mld/mac80211.c |   5 +
 drivers/net/wireless/intel/iwlwifi/mld/nan.c  | 105 +++++++++++----
 drivers/net/wireless/intel/iwlwifi/mld/rx.c   |   5 +-
 drivers/net/wireless/intel/iwlwifi/mld/sta.c  |  12 ++
 drivers/net/wireless/intel/iwlwifi/mld/sta.h  |   4 +
 drivers/net/wireless/intel/iwlwifi/mld/tx.c   |   8 +-
 drivers/net/wireless/intel/iwlwifi/mvm/d3.c   |  23 +++-
 .../net/wireless/intel/iwlwifi/mvm/mld-sta.c  | 125 +++---------------
 drivers/net/wireless/intel/iwlwifi/mvm/sta.c  |  29 ++--
 drivers/net/wireless/intel/iwlwifi/mvm/tx.c   |   3 +
 17 files changed, 220 insertions(+), 168 deletions(-)

-- 
2.34.1

