Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240771;
	b=3HKxNIv5CeKOYq/ixvfrPp6O4hohWExjpdg1LfF7qOnGuB7q/92nWwpkwwGvUDlIP5Y6
	 T4Hk4KRPdMGAqZv7snEKH6oPBBiEmpKiI6D+zhhTRo0T0quG8NQPdlYAz/XNgtshqZcVD
	 m3zZMjgwK/ZAAySRD13RwiI7/XsDE3vLw+LpjtdJB3nI+nmI7+F/lY8B4EZr3VETwFCyj
	 GK/2Ld53NbijkYIjN7MaSyqdBL2FxU5S7a1gF/+DcCa402p6z6PHNNVlJZnjFi2vB9FWv
	 2ZUOLf3y9mTHpwAtPM+gJAkuhwcukdE6GIVK7yNKySqlDBU11OyOi1x8fpxxS7fUNew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240771;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=pVJQcINJ3XruDtr1ikXjI8DSPOxkES12IWU4ufdgjDc=;
	b=5dRgEXOb0MeeXoxQcwJ5LFrEGW19WsAFfKNhbpRUQvSYllpmulK+Hg9aFaWoBmpnNOoZ
	 3d1ltKqm5g+gactO2Ga2gBrUM8qz4e7vI7zxl5mYFaILcEG8dXE/+O6/xsPjS9pATi+fJ
	 QqRXpqt7HfZxarN8RAZm5R1NunZ5WmwI8Qt9W1TIjQLaFvYXv8QQAMPcZbXD4/p3w2AZF
	 vlZfkyK/QT0R0YJ5vEYvodolT1EEq4yfbD4aYfjTTI8/NXPMkJ1Y9FWfcZwBOA9rnJtTh
	 FFnIza6C2BiHqyDSdl2pbS2YIiWCr9+x5qUhueU7kcBeKefJA0n5kWFpkp/0SRbRd1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lcUAanzi;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BA8606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6BA8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lcUAanzi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240771; x=1827776771;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=pVJQcINJ3XruDtr1ikXjI8DSPOxkES12IWU4ufdgjDc=;
  b=lcUAanzieUlv3gL4bNuBs7PNv0gKMTvyw8rnLKxwvUCSQC6hnP1obmJM
   4SPu4162x2A2aLurgAkf21Z0uz9M+P7oAlDQ0Wr+IrkvjD0gjpWFsrgT3
   u3WCBqwm2m3ieWdybqm+fk97ksz9FLWfaqz8Tz6J2kQXED6Uybk8TtNn+
   2nkl8SHFRpmnJtO/5Ur6Ze0OWOI3n4MA2EEDCqXFBUceJJGVk4/Akb9i4
   mGROJTTeKLBZhrnMmZL8PMaiHlTLGaurgzGev3Nd5P9t5sD6qIG08WBIo
   CZtGtKEgLXjT1tvRM5J5fUnbIaQeVkuIIhtd+yNFnMc1Pv25BgAauuUYN
   Q==;
X-CSE-ConnectionGUID: cgB2PhX+SKaLDT4xr0jW4A==
X-CSE-MsgGUID: 6FzvUB9hRq+DMXN9l26Xlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182844"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182844"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:11:58 -0800
X-CSE-ConnectionGUID: 7BxyOYYqQTiN9VMRKud2tQ==
X-CSE-MsgGUID: avrbq2X3TN6iHxqRyXH4/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396175"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:11:58 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH v3 iwlwifi-next 00/15] wifi: iwlwifi: updates - 2026-12-2
Date: Wed,  2 Dec 2026 21:13:34 +0200
Message-Id: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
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
Resending since the previous version didn't apply.

Thanks,
Miri
---

Benjamin Berg (2):
  wifi: iwlwifi: mld: handle CIP key installation
  wifi: iwlwifi: mld: enable Control Integrity Protocol support

Emmanuel Grumbach (3):
  wifi: iwlwifi: mld: set cip_defer before association
  wifi: iwlwifi: mld: support CIGTK rekey in D3
  wifi: iwlwifi: stop the firmware completely after the reset handshake

Johannes Berg (2):
  wifi: iwlwifi: mld: request per-STA GTKs for the AP
  wifi: iwlwifi: partially enable context analysis

Miri Korenblit (6):
  wifi: iwlwifi: rename IWL_MAX_CMD_TBS_PER_TFD
  wifi: iwlwifi: mld: dump the FW error logs from dump_error
  wifi: iwlwifi: dbg: rename the time point sync argument
  wifi: iwlwifi: don't send sync host commands from atomic context
  wifi: iwlwifi: mld: PHC: don't read GP2 under the PTP spinlock
  wifi: iwlwifi: mld: take the PTP lock for the monitor timestamp

Pagadala Yesu Anjaneyulu (2):
  wifi: iwlwifi: move UEFI GUID lock status to transport
  wifi: iwlwifi: add PDGC platform config reader

 drivers/net/wireless/intel/iwlwifi/Makefile   |   2 +
 drivers/net/wireless/intel/iwlwifi/fw/acpi.c  |  43 ++++-
 drivers/net/wireless/intel/iwlwifi/fw/acpi.h  |  16 +-
 .../wireless/intel/iwlwifi/fw/api/datapath.h  |   2 +
 .../net/wireless/intel/iwlwifi/fw/dbg-old.c   |   3 +
 drivers/net/wireless/intel/iwlwifi/fw/dbg.c   |  21 +++
 drivers/net/wireless/intel/iwlwifi/fw/init.c  |   2 -
 .../wireless/intel/iwlwifi/fw/notif-wait.c    |   7 +-
 .../wireless/intel/iwlwifi/fw/notif-wait.h    |  20 ++-
 .../wireless/intel/iwlwifi/fw/regulatory.c    |  28 +++-
 .../wireless/intel/iwlwifi/fw/regulatory.h    |   4 +-
 .../net/wireless/intel/iwlwifi/fw/runtime.h   |   4 -
 drivers/net/wireless/intel/iwlwifi/fw/uefi.c  |  52 ++++--
 drivers/net/wireless/intel/iwlwifi/fw/uefi.h  |  22 ++-
 .../net/wireless/intel/iwlwifi/iwl-dbg-tlv.c  |  22 ++-
 .../net/wireless/intel/iwlwifi/iwl-dbg-tlv.h  |   2 +-
 .../intel/iwlwifi/iwl-devtrace-iwlwifi.h      |   4 +-
 .../wireless/intel/iwlwifi/iwl-nvm-parse.c    |   3 +
 .../net/wireless/intel/iwlwifi/iwl-trans.c    |  10 +-
 .../net/wireless/intel/iwlwifi/iwl-trans.h    |  38 +++--
 drivers/net/wireless/intel/iwlwifi/mld/d3.c   | 158 +++++++++++-------
 drivers/net/wireless/intel/iwlwifi/mld/key.c  |  49 +-----
 drivers/net/wireless/intel/iwlwifi/mld/key.h  |   6 +-
 .../net/wireless/intel/iwlwifi/mld/mac80211.c |  44 +++--
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |  21 ++-
 drivers/net/wireless/intel/iwlwifi/mld/ptp.c  |  10 +-
 .../wireless/intel/iwlwifi/mld/regulatory.c   |   2 -
 drivers/net/wireless/intel/iwlwifi/mld/rx.c   |  11 +-
 drivers/net/wireless/intel/iwlwifi/mld/sta.c  |  31 +++-
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c   |   2 -
 .../wireless/intel/iwlwifi/pcie/internal.h    |  18 +-
 .../wireless/intel/iwlwifi/pcie/trans-gen2.c  |   3 +
 .../net/wireless/intel/iwlwifi/pcie/trans.c   |   6 +
 .../net/wireless/intel/iwlwifi/pcie/tx-gen2.c |  10 +-
 drivers/net/wireless/intel/iwlwifi/pcie/tx.c  |  12 +-
 .../net/wireless/intel/iwlwifi/pcie/utils.h   |   7 +-
 36 files changed, 452 insertions(+), 243 deletions(-)

-- 
2.34.1

