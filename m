Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673053;
	b=M5PO/0zY3xRy8TVtkkfJFHYP1MsfO5ripN6GLmH04gEORcPweU2l3k4xCzvrMpEkZBoO
	 yZqgQpfTD23TJl2JRr8xoj3FrpTlXltc6b1hihm2wBROBPwG7IG9KPJQHO179hitswf4E
	 Snm9U4whBdkC+NSEHKC4Cd4TCn6k83+LFgTezGBjcW9NBmvn2qA94nwhBbXWuJpEB8qis
	 RGH42D5ErJYP7i9a8xV4Lc4ExMRaiPyvDwaxJERmthigjk2CuIR5bfTjAPhs7/J4EltDS
	 XL9NpHBPeT5BOwUfrGeKn0OJoIouWsmEQG43x7aqwgbEkUebMeIJT4N/4a33Ov31XzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673053;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=h4EwZOhL70J9mhvnpIx1MTrFeNo/xmBHCSjFkqxYe7o=;
	b=fE8/w8YDb3GsSPUHoNUsfbRKF8IwkegGNNUW2JbQtvdM7s0i7tT1oeIRlL+LMcEFVhOQ
	 0Vv9g10t3xN8Cd4FQDMa8cPGnoEDLEPYI/mYV6BA9IkC5qoB+UPigHV/J1WN7F62eBmq/
	 LEz+ybPFsVpBqYLh9RXU1yXuDXcNTDNyU8TxO/gw2SJnU2+cO0fhQ/WT4SDYQHMTn2lik
	 licrsxlwX7KKcQJ3X5NOsRtwoIzIe0IPR0lfgmb3ph1jM1jXlldOcckjkAY4kHhg2DwRV
	 eybhgEd3G/e9FoFf2DLhjQxOtuHA8lgxZFWEnFz+unjJ12LfOKjkFKypZ6YQzPRJjog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="dZ/mjuMn";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724B6606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dZ/mjuMn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673054; x=1828209054;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=h4EwZOhL70J9mhvnpIx1MTrFeNo/xmBHCSjFkqxYe7o=;
  b=dZ/mjuMnCYTV+p2ozegMrySkz5AmcQ2UDl5XQtpxxjI3rcxohNOYsls8
   hewZKgDXxxpASfJ+vNtjzL4JQNiRtoPsIj98CfePJ63T1rRLl87KGiE7/
   WjAu09wnpSWYCPILPxT48azXUjBn8d9s8X/zTj780F3dvGaHMSFlAIKw6
   MrtSxo9y4f1kLPrcgMYzqWa7ujfgpVrZWUiVev1M0h64ZzdIJkVGJTETy
   vjjaZnfWzXuK5Q+y2LFBIDM2x0mWSIHJ2MbvfwPpIIJyWwoBcBOtrZrvf
   kSTm2nD1fWymacJ14yGRnCGnwSbCr1/HbMMU0pU3tNQ7/y/td+j8qmd8Z
   w==;
X-CSE-ConnectionGUID: VLjGVlLxQBSmJZw/ezhOWQ==
X-CSE-MsgGUID: m+BSwSIqT5+5UB2gqJ3Wkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605462"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605462"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:50:54 -0800
X-CSE-ConnectionGUID: NwbPQwVMTNuL4lkjAGO8gA==
X-CSE-MsgGUID: uit5GC5PRd+JtdFpZsLBhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240212"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:41 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 00/15] wifi: iwlwifi: updates - 2026-12-07
Date: Mon,  7 Dec 2026 21:51:18 +0200
Message-Id: <20261207195133.2286294-1-miriam.rachel.korenblit@intel.com>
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

Usual features, fixes and cleanups from our driver.

Thanks,
Miri
---

Benjamin Berg (4):
  wifi: iwlwifi: mld: keep sniffer configuration over HW restarts
  wifi: iwlwifi: mld: export BSS2 color in usig1 when valid
  wifi: iwlwifi: mld: report UHR user information without data
  wifi: iwlwifi: mld: handle MU-MIMO UHR user info format

Emmanuel Grumbach (1):
  wifi: iwlwifi: mld: fail change_vif_links if the FW is dead

Johannes Berg (3):
  wifi: iwlwifi: pcie: release partial allocation page
  wifi: iwlwifi: mld: use link_sta->link_conf
  wifi: iwlwifi: mld: fix 2 MHz narrow RU checks

Miri Korenblit (6):
  wifi: iwlwifi: mld: stop supporting WOWLAN_INFO_NOTIFICATION version 5
  wifi: iwlwifi: mld: stop supporting LARI_CONFIG_CHANGE versions 12 and
    13
  wifi: iwlwifi: mld: stop supporting MCC_ALLOWED_AP_TYPE_CMD version 1
  wifi: iwlwifi: mld: stop supporting STATISTICS_OPER_NOTIF version 3
  wifi: iwlwifi: mld: assume RSC_NOTIF is always supported
  wifi: iwlwifi: mld: stop supporting NAN_CFG_CMD version 1

Pagadala Yesu Anjaneyulu (1):
  wifi: iwlwifi: fw: add Alienware to TAS allow list

 .../wireless/intel/iwlwifi/fw/regulatory.c    |   5 +
 drivers/net/wireless/intel/iwlwifi/mld/d3.c   | 239 +-----------------
 drivers/net/wireless/intel/iwlwifi/mld/key.c  |  18 --
 .../net/wireless/intel/iwlwifi/mld/mac80211.c | 229 +++++++++--------
 drivers/net/wireless/intel/iwlwifi/mld/mld.h  |  65 +++--
 drivers/net/wireless/intel/iwlwifi/mld/nan.c  |  67 +----
 drivers/net/wireless/intel/iwlwifi/mld/nan.h  |   2 -
 .../net/wireless/intel/iwlwifi/mld/notif.c    |   1 -
 .../wireless/intel/iwlwifi/mld/regulatory.c   |  62 +----
 drivers/net/wireless/intel/iwlwifi/mld/rx.c   | 114 +++++++--
 drivers/net/wireless/intel/iwlwifi/mld/sta.c  |  28 +-
 .../net/wireless/intel/iwlwifi/mld/stats.c    |  33 +--
 .../wireless/intel/iwlwifi/mld/tests/utils.c  |   1 +
 drivers/net/wireless/intel/iwlwifi/mld/tlc.c  |   9 +-
 drivers/net/wireless/intel/iwlwifi/mld/tx.c   |   3 -
 drivers/net/wireless/intel/iwlwifi/pcie/rx.c  |  13 +-
 16 files changed, 315 insertions(+), 574 deletions(-)

-- 
2.34.1

