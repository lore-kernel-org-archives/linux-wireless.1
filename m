Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540676;
	b=hHRmNwz2Hd/pADvuDOaDa3+/4iKL75sVdE57f+hkHsoOZfGnz/+Xq9A6A/6caLkxmyIV
	 VW1xg0pnymt/TqIOKnT6E678iv1dH2GFKhhTk6Udfs3fGqfQZRXF1/rwhiOzILPavSfJl
	 NIgmNXyCQk1wHG6y88jhbZ+TEw3qQEg7qFPRD5F40L+YubZQlzl34ki29+YP1k28KHCPO
	 qWyZQnR85BHwTslNBdXhq54O1M6VkMfkSTpYXysltoRP5SkERAn1IxUNABkhOSxjSju9w
	 CrP13WH7Z2WdnbcMyl7hvJQ4O15gXUu8wGAVjHMlKpZ41aE+VqVpCjSK0Ta1j5l3kGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540676;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=YiWR/xFaISDCMyEiDSSyhFr+SoWbgs5g2g6nkI0h9iE=;
	b=BhuKBFqpkfuWCHlmp7IVxFFy/kor67mYQ2lz2Q0Nt/Fr5lndrbIF2iOgVkcmdkvY7X68
	 tLfn33Xp4RFnI79gRqcEak+EgNL+nTTmdJI1guwiSxtvPMFxre5BE/eeHTm0wqlPXldK/
	 Tl4aUr9q+BgffrZazbjapr2GpL9P7e9sxAsOQKkdVws9B9uSCsnfcDfnFnQmZVPHU1Ftv
	 XDd3zEkYg3mHICpcA3hbVcK30DIL6l9ePamQKAWKlMd+a7Lzv99Vr/EjDTJ6sF2+sA+LA
	 qb1A2ikeftbi9XPn25PgiJtruP+Zd6+Wvt4hwsogVlVR7qSNKlSIDV1kAgpDQykVayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMwcUsvf;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECFE606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMwcUsvf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540677; x=1829076677;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=7PpQbsxye6otsp40GrH4jDZAghYLhjHZIzGHLxIrAqI=;
  b=jMwcUsvfC+nwxSFwzhafPTkvv+ABAU0yWU2si6Jk7XsmDMKGh066Gzq8
   fcfjGrAs6YcZiUcke5GIhhK6JXnAyemT1BNauU9iACNedfIkb1EMTkWZB
   PZVc+mIWlQyqIWVzhHsTS5n5niFvNHO/Utyjr6YmKs89kzTa+9gC0b6Wn
   5OA4cVFa4dYysF2KSGz6DaNFcf3kjprO6dW+hiOP3IB2cXKHxd5JqRyiG
   +qAeqnGmymqPUoOnFJRc0TaqjzVtZvDpkRlOQlsicA47gs4WLA+afl3ah
   uBmhFeve5EhXgS9wWAVODiu0K7nO+5SjiF5VsmLQox0L1VP2RygLnQ1oO
   Q==;
X-CSE-ConnectionGUID: xvzHH1T8T6G8Zd9HKH3lQw==
X-CSE-MsgGUID: 1ZBLgm8qQxaskhfZRhHaKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813867"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813867"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:16 -0800
X-CSE-ConnectionGUID: Zk24CBoGTp2KBu3rBVtjPQ==
X-CSE-MsgGUID: zIkQRwTuSrGiH7pJzEUxOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305844"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:15 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 00/14] wifi: iwlwifi: updates - 2026-12-17
Date: Thu, 17 Dec 2026 22:52:52 +0200
Message-Id: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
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

The usual fixes, features and cleanups from our internal tree.

Thanks,
Miri

Avinash Bhatt (1):
  wifi: iwlwifi: regulatory: add LARI config v16 support

Daniel Gabay (1):
  wifi: iwlwifi: introduce the operational part3 statistics notification

Emmanuel Grumbach (5):
  wifi: iwlwifi: mld: separate NAN data vif removal
  wifi: iwlwifi: mld: separate NAN data vif addition
  wifi: iwlwifi: mld: free host state when restart fails
  wifi: iwlwifi: add support for EG and SC3
  wifi: iwlwifi: pcie: cancel the RX allocator before freeing RBs

Johannes Berg (3):
  wifi: iwlwifi: mld: refactor some TLC functions
  wifi: iwlwifi: mld: implement partial fixed rate
  wifi: iwlwifi: mld: always update the FW STAs on authorized

Miri Korenblit (3):
  wifi: iwlwifi: mld: remove redundant RF type cases in ctdp budge
  wifi: iwlwifi: remove support for the discrete BZ
  wifi: iwlwifi: bump maximum core version for BZ/SC/DR to 111

Pagadala Yesu Anjaneyulu (1):
  wifi: iwlwifi: mld: use resolved chandef for TLC link config

 drivers/net/wireless/intel/iwlwifi/Makefile   |   2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/bz.c   |   2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/dr.c   |   2 +-
 .../net/wireless/intel/iwlwifi/cfg/rf-eg.c    |   7 +
 drivers/net/wireless/intel/iwlwifi/cfg/sc.c   |   2 +-
 .../wireless/intel/iwlwifi/fw/api/commands.h  |   6 +
 .../wireless/intel/iwlwifi/fw/api/nvm-reg.h   |  20 +-
 .../net/wireless/intel/iwlwifi/fw/api/stats.h |  36 ++
 .../net/wireless/intel/iwlwifi/iwl-config.h   |   5 +-
 drivers/net/wireless/intel/iwlwifi/iwl-csr.h  |   1 +
 drivers/net/wireless/intel/iwlwifi/iwl-drv.c  |   7 +-
 drivers/net/wireless/intel/iwlwifi/iwl-prph.h |   1 +
 .../net/wireless/intel/iwlwifi/mld/debugfs.c  | 405 ++++++++++++++++++
 .../net/wireless/intel/iwlwifi/mld/iface.c    |  25 +-
 .../net/wireless/intel/iwlwifi/mld/iface.h    |   3 +
 .../net/wireless/intel/iwlwifi/mld/mac80211.c | 223 ++++++----
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |   1 +
 drivers/net/wireless/intel/iwlwifi/mld/nan.c  |   6 +-
 drivers/net/wireless/intel/iwlwifi/mld/nan.h  |   3 +
 .../wireless/intel/iwlwifi/mld/regulatory.c   |  28 +-
 .../net/wireless/intel/iwlwifi/mld/thermal.c  |   2 -
 drivers/net/wireless/intel/iwlwifi/mld/tlc.c  | 206 ++++++---
 drivers/net/wireless/intel/iwlwifi/mld/tlc.h  |   9 +-
 drivers/net/wireless/intel/iwlwifi/pcie/drv.c |   5 +
 drivers/net/wireless/intel/iwlwifi/pcie/rx.c  |   5 +-
 .../wireless/intel/iwlwifi/pcie/trans-gen2.c  |   3 +
 .../net/wireless/intel/iwlwifi/pcie/trans.c   |   3 +
 27 files changed, 848 insertions(+), 170 deletions(-)
 create mode 100644 drivers/net/wireless/intel/iwlwifi/cfg/rf-eg.c

-- 
2.34.1

