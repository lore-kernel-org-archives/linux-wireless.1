Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238500;
	b=T6ebVdLHfs3RXnPeDdwsCSDu7QQinhQjGcuHYlBvAY9nEc5P1gZ2VhUGfvkKSfpwvkOs
	 rje+YKd/OXJbbqMxL7JoxyiEURhCBKskRZZyRpLmO78xbCa4/Iq9tGfp4K28DD3Ez97zJ
	 Abj1O3JTscQTwsUDv/fouFAF3wdsrKXvwFdgo2F3YMPD6i+7exSec4gSOv0faZ3hUcIWY
	 hVDwMA9vXtp2+vOVVLkNRPavDtGesz3mldSUjod0hIpXD8rlLC+RuHynqpXCk+UYpudAL
	 RTkq+jCEIIxc1qVkJhINrwBfBmjefeVSmdk5+fIs0j5KViK/PbiHCRK8et2pYAzoGvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238500;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=MdquJfQElKOFsFRXI10erdDz3nHeHgt8Gq1peqb8RWM=;
	b=vBABbcEioxqUVUo1vlBd79cFzyRwsFQoNR1xWCQhwGy6u+VaSh40sBn0TFM99qPVcBCG
	 /hiHVAaXzIxIXDy1JX74v4bJ1duLPKk3793rIBOElHBR21o7xa05JiLStb7ahDYm3iuXK
	 bwRPUuCF1jwpUTqX6A31WJ5ANUaL4spKBmauy27CuUNdGrAVaB4Dif9cbVLSBTRvvDAcI
	 G2v9PpktEeEOTndlW3C34bPcf3JtSuKsonY3STD1k7Bw+TgrD9Tzp9vCoY6vEL/+PdhDZ
	 jIGQRVQz3gB6sC3xiNhD0Pd6VgZh3TkYeJLZ65rX9T83Ss4oFzOtnxh4oqF4XPhnrug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sylf8mbh;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81F3606A32D
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sylf8mbh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796238499; x=1827774499;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MdquJfQElKOFsFRXI10erdDz3nHeHgt8Gq1peqb8RWM=;
  b=Sylf8mbhu/8PnnoS/EIm4oQKrgeWpYWlFjQnVrVsTkqRrUY4T2QEtrZD
   bL/xtjLKHvVHl1MYJBTFrvQcFy2Ei4OFaygOeQnt9Vn7LR0uSEA9VDVfK
   O5ma4eUhV8GQDnC08pS9kCNSWySdOJ7NW+n6XdyYvX24p+Ic+oew+VZUq
   kfQiDSXVe76tt3dk+qYFwAbfuu6TxTPoEIbFRtAwcVbyhxQjcnou2jS1/
   nzAkrj3TXGovCEVBkO+CN8dWCD2Yw0YeCEdijJHmQZrdnasQrVcXtqI8c
   Jh6j8IjCFYjZdsCpHuHBTm+/D4dTHLdhm4FxMFCELDOq57NaghRM9FA8M
   w==;
X-CSE-ConnectionGUID: Z8ZxRUXCRQGipTwCvFXd7Q==
X-CSE-MsgGUID: uCK1IRW2TW+kfJfbVu/5OA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5083220"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5083220"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:08:19 -0800
X-CSE-ConnectionGUID: /OBE2AjOS3SS0irHHOmzFA==
X-CSE-MsgGUID: B37VkjV1QWic+yc0yydYvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15348619"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:08:18 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-fixes 2/2] wifi: iwlwifi: mvm: fix the HE GI/LTF reported by a v1 firmware
Date: Wed,  2 Dec 2026 21:10:04 +0200
Message-Id: <20261202210956.fff75c45c305.I2c8f4a5d3b6e1f0a9c7d2e8b4f61a0d5c3e97b24@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202210956.e28f4b860f86.I0d1fa214b70bf97c32462019febce3c2d4997119@changeid>
References: <20261202210956.e28f4b860f86.I0d1fa214b70bf97c32462019febce3c2d4997119@changeid>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

he_type_bits holds the HE type field of a v1 rate, which sits in bits
23:22, but it was compared against RATE_MCS_HE_TYPE_SU and
RATE_MCS_HE_TYPE_EXT_SU, which are the v2/v3 values living in bits
24:23.
Because of that, the GI bit was incorrect. Use the v1 constants to fix
this.

Assisted-by: LLM
Fixes: 973f02c932b0 ("iwlwifi: fix iwl_legacy_rate_to_fw_idx")
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/utils.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/utils.c b/drivers/net/wireless/intel/iwlwifi/mvm/utils.c
index b2f34d1f2c48..df2677615cff 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/utils.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/utils.c
@@ -1272,8 +1272,8 @@ u32 iwl_mvm_v3_rate_from_fw(__le32 rate, u8 rate_ver)
 			u32 he_gi_ltf = (rate_v1 & RATE_MCS_HE_GI_LTF_MSK_V1) >>
 				RATE_MCS_HE_GI_LTF_POS;
 
-			if ((he_type_bits == RATE_MCS_HE_TYPE_SU ||
-			     he_type_bits == RATE_MCS_HE_TYPE_EXT_SU) &&
+			if ((he_type_bits == RATE_MCS_HE_TYPE_SU_V1 ||
+			     he_type_bits == RATE_MCS_HE_TYPE_EXT_SU_V1) &&
 			    he_gi_ltf == RATE_MCS_HE_SU_4_LTF)
 				/* the new rate have an additional bit to
 				 * represent the value 4 rather then using SGI
-- 
2.34.1

