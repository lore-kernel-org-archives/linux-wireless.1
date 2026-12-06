Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572410;
	b=B1LDdbVPJl2GLuzIMKFTjWBE3qzvzPbOiqlXquAK0NWZ4UDhoJ7cpv1LdaG8C1+lF+hC
	 wNFK/bReXnIDtBNZpQyqV32V0SG2miFVLQHfzHmUhg5XDCWlZhuxuNkZ7FG9CB+eUviCe
	 bVXDQ0IKt8nipKy4JCosViEEh1f+1AOhnZGeQI+3ia/cNlqi800Mr11lYxrSrOT4a1qTp
	 lhIuIb/8PlgsJ18nIDTocvPDl2MHDMIGIowbS/RchgZibyyDk+pjlGI3ZDiboE+gsq+AX
	 WM0QlkntpS9LUxlseji68DTDKZWej/SRanUNHNOFlF1sppzJd/hNdHi2IgOIzH7LCPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572410;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=+cI78VUTtrel9JgyKJ+C40TFsdbLxW8Fpn4DQD7gR4E=;
	b=yxoUZcS5YSs63p7B1cq7Z0zkd3LDQEttNSI9hg0EI+aNgO1/JSyqZEpj7mAZzdY1eE85
	 DMDMnseTIA3ByarFSx+HpN28TJXs9W8m1BOINpV37VnQd5WEKSGVu/tcjkrhpoL1bG9sd
	 jPLt/CuNhIJuqxoAtzWXucMmq0FpI5eMkbD16rhOl0F9GtsUKaa/RA+QjW1/aQUXd00v7
	 l4eQJSPHMqji6Ditkv0COj7B3YsyG1wLcQx7fbyNwn0XHlEY51RilLt/FgHHPDGQiHTcd
	 YFtFetU1xHDFlHcrcJIeBSg0NsbaYpXPjepqzrK6H+UroMXOPj6X4ioEMCc0nneJhPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aVzVGkLW;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427E3606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 427E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aVzVGkLW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572409; x=1828108409;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=+cI78VUTtrel9JgyKJ+C40TFsdbLxW8Fpn4DQD7gR4E=;
  b=aVzVGkLWlY/CIdBgsB+L6AJQquiC0zsk/pQ5gCiTBXKblzEw/ZhZ40HA
   sAyPPAFoH+uVtalfLejReDTunSVLwvJ9EsbxNLTHujgOj0juLwcemv79g
   J9KiAveVw47pcjAXMP1v+OqDyjOCNDuCEN3acNeGYEYY32OL+NUKIsw8o
   rZOSXcQ96YgEaOECR5PjIzWVse7MdnXJQcb2My9GIB/sZXFoor7FFgfic
   WQjQbiifApq43a2CFL5uJeOfusrGhrmL5jJIOOS0jGiLGKkeDYSEmV4mV
   oFBHUSQa3B/qslY5d8tTNgUJcY0orCuZBx5MYkr2i3UqY+ZmznUp24h9T
   A==;
X-CSE-ConnectionGUID: YnAuHGEaR5aVn5nsXA9vrg==
X-CSE-MsgGUID: /b6DEsWtT0aybSLhBxPlwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503053"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503053"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:27 -0800
X-CSE-ConnectionGUID: NFnGN+dISwS+vXkBu1bZZQ==
X-CSE-MsgGUID: Ni3IWLFnTDubrbPZCG5QvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140274"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:26 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 00/15] wifi: iwlwifi: updates - 2026-12-06
Date: Sun,  6 Dec 2026 17:55:03 +0200
Message-Id: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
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

Benjamin Berg (2):
  wifi: iwlwifi: tell the firmware to split RX packets across RBs
  wifi: iwlwifi: mvm/mld: use 2K RBs when split RB mode is enabled

Miri Korenblit (13):
  wifi: iwlwifi: stop supporting cores 102 to 106
  wifi: iwlwifi: mld: stop supporting UCODE_ALIVE_NTFY version 7
  wifi: iwlwifi: mld: stop supporting TX_CMD version 11
  wifi: iwlwifi: mld: stop supporting SCAN_REQ_UMAC version 17
  wifi: iwlwifi: mld: stop supporting BEACON_TEMPLATE_CMD version 14
  wifi: iwlwifi: mld: stop supporting REDUCE_TX_POWER_CMD version 10
  wifi: iwlwifi: mld: stop supporting MAC_PM_POWER_TABLE version 2
  wifi: iwlwifi: mld: stop supporting MCC_UPDATE_CMD response version 8
  wifi: iwlwifi: mld: stop supporting MAC_CONFIG_CMD version 3
  wifi: iwlwifi: mld: stop supporting STA_CONFIG_CMD version 2
  wifi: iwlwifi: mld: stop supporting PER_CHAIN_LIMIT_OFFSET_CMD version
    5
  wifi: iwlwifi: mld: stop supporting PER_PLATFORM_ANT_GAIN_CMD version
    7
  wifi: iwlwifi: mld: stop supporting RFH_QUEUE_CONFIG_CMD version 2

 drivers/net/wireless/intel/iwlwifi/cfg/bz.c   |   2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/dr.c   |   2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/sc.c   |   2 +-
 .../net/wireless/intel/iwlwifi/fw/api/rx.h    |  10 +-
 .../wireless/intel/iwlwifi/fw/regulatory.c    |  16 --
 .../wireless/intel/iwlwifi/fw/regulatory.h    |   1 -
 .../net/wireless/intel/iwlwifi/iwl-trans.h    |   2 +
 drivers/net/wireless/intel/iwlwifi/mld/ap.c   |   4 -
 .../wireless/intel/iwlwifi/mld/constants.h    |   7 -
 drivers/net/wireless/intel/iwlwifi/mld/fw.c   |  29 +--
 .../net/wireless/intel/iwlwifi/mld/iface.c    |  10 +-
 drivers/net/wireless/intel/iwlwifi/mld/mcc.c  |  20 --
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |   4 +
 drivers/net/wireless/intel/iwlwifi/mld/nan.c  |   2 -
 .../net/wireless/intel/iwlwifi/mld/power.c    | 176 +-----------------
 .../wireless/intel/iwlwifi/mld/regulatory.c   | 130 +++----------
 drivers/net/wireless/intel/iwlwifi/mld/scan.c |  42 +----
 drivers/net/wireless/intel/iwlwifi/mld/sta.c  |  21 +--
 drivers/net/wireless/intel/iwlwifi/mld/tx.c   |   6 -
 drivers/net/wireless/intel/iwlwifi/mld/tx.h   |   4 +-
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c   |  12 +-
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c  |   6 +
 .../net/wireless/intel/iwlwifi/pcie/trans.c   |  10 +
 23 files changed, 81 insertions(+), 437 deletions(-)

-- 
2.34.1

