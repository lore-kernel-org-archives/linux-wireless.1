Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540693;
	b=vAXU7JfkVWRtqi+9bBATAHPwTgXOTtc5Lg83gqz5VU14WJjKfDhX/lQnO+VEdNcbj6OV
	 vDhGbOpwpE+H95YW5o29aIC2vOfkYHpi7Wda6WvY1Ve5kkqxGZ3e1rCMKqXZfQA46JddX
	 hxBihiF0uPg8az853jMzhBE7lel/bn4GFBDmgg6dfanhazGYcSG92LWF4/Inp3TWgZ0WM
	 /aVe2dceqVKnRTQRLyE1jeVkhT2ufgCO+HOcb0CLvu09EcR8rUtRV1X2mMxK3rakJX1eE
	 sq2lYplcuWQ2LB8wLO4HKWOt4xWIuQZpT8oe6ebwm7XSBvS/Y8vvN9D5JfNMrHqnLEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540693;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=aZUmPFLY3mwroyathL48NcFlYKe1oCJSFwX1MTa/UZ8=;
	b=a8feouzeXQbmhpBPtOHAMnF3wJIcOExBYg7iAV/phzFXLeB8w6jmbhX6qFipMI5qwKGo
	 q37Gstxx9nuGazlqZ97p5XDbCezFKFwTPDoYpMJbQwno54TqbltFs8UsNg9KGrA+G4EgG
	 3NEwPTNAn9pNN1fdjUWvfK1Je13pZalheOvL1n7phyGSLL2mkbEHh+PdwTSjoQ5yB7x76
	 wMYGl637qpkeXaElb8Gv4aMcXzM5wuZIxmMJdC7vJ+GgvMzMT4eKZYscJfReJ9uUjGmOq
	 mPqCbLxaWVTyf53qX3+HO62fJmIBz4Q8zKucVYEE/ahnAzvttCi7oFBc6nYLUvCtKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="D1p/7nuf";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7F7606A332
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7F7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D1p/7nuf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540694; x=1829076694;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=kvGjmqM6rMmywILwQE2WdW7S2p4O3QeYmycqGwPYJJk=;
  b=D1p/7nufvlIfujCsUr9pUSbtv+wnXMC2EHeGCDX4nuPysr2r4e+u0GcJ
   tHCfj3Q2pSu4labOe6CzAocyA2QxLqkwDxPnQ/JjBQYREj3Q/OXr3YicR
   goOLyoFViMTwA08s2dNvqyTrNcbh2dCl19TZttUF5vxJdvuT1LBxnwrzw
   U+MhMIFDudllEXs4zs4FKm1BPWKe78zvtDhiXnfGIFaanFt918SdtP+iz
   WU3KayssUI7lUQYvfy9xQt7BUJkKezouKLQG/KzGSunA9+cg+gItwP+kH
   Q0Y6miwC+2J0qkYX9PNdPhbYiecYjRpNTwM67LN0RFehYIXlRTLselks1
   Q==;
X-CSE-ConnectionGUID: djVXAgyOQ6mculUvNeftDA==
X-CSE-MsgGUID: 1r1A9QG6SjO2/5Mznkd5eA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813883"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813883"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:34 -0800
X-CSE-ConnectionGUID: IDJbUit6TOmEWVlsxTSWiQ==
X-CSE-MsgGUID: v9RwTTwER5CZj/KzWzZ+KA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305931"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:32 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 10/14] wifi: iwlwifi: mld: remove redundant RF type cases in ctdp budge
Date: Thu, 17 Dec 2026 22:53:02 +0200
Message-Id: <20261217225050.aeb4358351f9.I292052a62312e57f05fc0ffe40df5e132a1291ab@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
References: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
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

When deciding the max power budget in thermal code, we have special
cases for WH and PE inside a switch case.
But those cases don't have a special treatment - they fall back to the
default. Remove them.

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/thermal.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/thermal.c b/drivers/net/wireless/intel/iwlwifi/mld/thermal.c
index e445b1d7d4b0..4640f8972693 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/thermal.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/thermal.c
@@ -419,8 +419,6 @@ static u32 iwl_mld_ctdp_get_max_budget(struct iwl_mld *mld)
 	case IWL_CFG_RF_TYPE_FM:
 		default_power_budget = 3450;
 		break;
-	case IWL_CFG_RF_TYPE_WH:
-	case IWL_CFG_RF_TYPE_PE:
 	default:
 		default_power_budget = 5550;
 		break;
-- 
2.34.1

