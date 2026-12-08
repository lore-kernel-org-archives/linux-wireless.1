Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716023;
	b=QKDqyVexA+wzQc4vamEU84+T3YL96F/h8oH7NHq5dSAwraJFuPNsXzej2SkHsLbWWvVK
	 ZaLt2bTFN7f4rC+mffnyS5VnVgGDOckNJ1RvNV5xX+M0JWSdZlGRi5SqXCgdQ8VktWimW
	 S5QgO1HlyX3mc82IHxM5ocE4a9a0GswmrHahPngkxrZBI5EsWq+ve3jHvduJx51MQ2dwm
	 yLFf/DPE9bX1plIzm2CuXsAXpaal3T85I3ETDVL3DwFvd32KVJqJe+3vbbx5Ds2vJg7ea
	 PLhYH3/zvwtpFd57LQSKpv4HDyXlbBCLzKSaYDiYhJ9CXHJaEx3Z+6oYcHwH4LEMCRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716023;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=3IpGyrvXbau5tbEhU35EL5mTY6Au722LciS3Bht4lBU=;
	b=ETKUsbDe6Exu1oRk9HpRr6DdvieYyIibIA4I8Mezengt5wVocki6Ab8RydNwedjRtqdF
	 4NQ6LMmis8p5Yy0JJWykaLbhEsdWGkXxXCTHSba+MAZbmiFHViGKYT0YslVcSN6PPA5VG
	 laYvl297drZK8mshZj7yitfFamBuVtzJ4GMu64V91nU85FFOEfzra++1DclARA1oYy6hp
	 ZLHoBICElv7GcatcRYjZGnbFgCiJm4FA38OOuoH73EBCtzphqz5gb2am4TdiUq6MO7ddv
	 5EXlQaOMSYMJ8AGOB72GPnAz/3EFCEYvYTgj/n5UtkVwvzgzVLOvcUW7eEz2GrLy32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bFS3zwRN;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77C9606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bFS3zwRN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716022; x=1828252022;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HEOAnIkC9GsU5jdlY1Avn0KownFpEYt/C/Acyqm1Tws=;
  b=bFS3zwRNgiD0N+W9B+aK/Uv/I3t9qIK8enbOxW25YGAXjX5Zi/icOjay
   QqcHuq2iOktEieTFmfeqq7bf4ckjNetO0ELM5t/LWb8o2sr7uhdFZXwvV
   s6stlFog7HkDZmMWrVcwXH1bVbUdZKyLTkuUv4gMdPhN9e/50cniIIWGZ
   C1BE+ql05FVSBG18tPfHmQLDHSV4ItX8Swg8NAIOam/1fchR1vzDtuh8t
   EdjByvLJLff1gglHRZinsx0YTEIkuNKyieOuA3uGaZu1JWxoivIhZvFzK
   TziSPv5VOmu7CyWmuUr4j9bdcoS8T5dRu4Vd59mPlhjrTuJAQKYkl8BYT
   A==;
X-CSE-ConnectionGUID: UOs7VOW8TMWKzwaH3lEsOw==
X-CSE-MsgGUID: s3aqwPElSCCRYfh7SoUqyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232277"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232277"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:01 -0800
X-CSE-ConnectionGUID: jQJF783HRku2pgm0agfFUg==
X-CSE-MsgGUID: BjeUX/zCTFiKmv5FOEW29A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716216"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:00 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 00/15] wifi: iwlwifi: updates - 2026-12-08
Date: Tue,  8 Dec 2026 09:48:37 +0200
Message-Id: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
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
The usual features, fixes and cleanups from our internal tree.

Thanks,
Miri
---

Emmanuel Grumbach (6):
  wifi: iwlwifi: mvm: clamp offloaded TID before storing it
  wifi: iwlwifi: mvm: validate TID in TX response
  wifi: iwlwifi: validate BAID in per-MPDU RX paths
  wifi: iwlwifi: mvm: clear vif_id_to_mac on AP/IBSS interface removal
  wifi: iwlwifi: mvm: clear vif_id_to_mac on add_interface failure
  wifi: iwlwifi: mvm: validate FW TX queue ids before reclaim

Johannes Berg (5):
  wifi: iwlwifi: mld: use wiphy-locked debugfs for reads
  wifi: iwlwifi: mld: don't buffer wiphy-locked debugfs reads
  wifi: iwlwifi: mld: enable DPS/NPCA only from debugfs
  wifi: iwlwifi: mld: add a stricter fw-link lookup variant
  wifi: iwlwifi: mld: handle EMLSR failures in UHR

Miri Korenblit (4):
  wifi: iwlwifi: mld: stop supporting NAN_SCHEDULE_CMD version 1
  wifi: iwlwifi: bump core version for BZ/SC/DR to 110
  wifi: iwlwifi: remove stale comment in iwl_tx_tso_segment()
  wifi: iwlwifi: simplify selection of the next fw_index

 drivers/net/wireless/intel/iwlwifi/cfg/bz.c   |   2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/dr.c   |   2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/sc.c   |   2 +-
 .../wireless/intel/iwlwifi/fw/api/mac-cfg.h   |  55 ++++++---
 drivers/net/wireless/intel/iwlwifi/iwl-drv.c  |   2 -
 .../net/wireless/intel/iwlwifi/iwl-utils.c    |   8 +-
 .../net/wireless/intel/iwlwifi/mld/debugfs.c  |  83 +++++++++----
 .../net/wireless/intel/iwlwifi/mld/debugfs.h  | 115 +++++++-----------
 drivers/net/wireless/intel/iwlwifi/mld/link.c |  92 +++++++++++++-
 drivers/net/wireless/intel/iwlwifi/mld/link.h |  15 +++
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |   1 +
 drivers/net/wireless/intel/iwlwifi/mld/mld.h  |  17 ++-
 drivers/net/wireless/intel/iwlwifi/mld/mlo.c  |  32 +++--
 drivers/net/wireless/intel/iwlwifi/mld/mlo.h  |   5 +-
 drivers/net/wireless/intel/iwlwifi/mld/nan.c  |  41 ++-----
 .../net/wireless/intel/iwlwifi/mld/notif.c    |   5 +
 drivers/net/wireless/intel/iwlwifi/mld/rx.c   |   4 +
 drivers/net/wireless/intel/iwlwifi/mvm/d3.c   |   2 +-
 .../net/wireless/intel/iwlwifi/mvm/mac80211.c |  14 ++-
 .../wireless/intel/iwlwifi/mvm/mld-mac80211.c |   5 +-
 drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c |  10 ++
 drivers/net/wireless/intel/iwlwifi/mvm/tx.c   |  24 +++-
 22 files changed, 355 insertions(+), 181 deletions(-)

-- 
2.34.1

