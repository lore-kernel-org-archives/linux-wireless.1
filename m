Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540696;
	b=ICdTRZDHNpGG7/VcWCMoobK3H2tbsqVkuoPf1FWS3gBqXHtInfq05qcdS7E/OX428VSX
	 7cq4A/NrzxKwYEvhHzHVt02/mCKw8/SCc//ldoZqFSXWBtRm7F2GzIEVMiLAPFVOtU5mJ
	 /VrdofN1nx0hw3kFP/W0idg5VVZg4U4kM/oeSGhWGCUEJ2BIKjJrbG+deqVSTFdLaHBwj
	 eYATbjma2qoBsQp3T70wWtgvGKiIK8aai2F/f1gbJZb8+CamtQwd9VD0janz14NWIzSqH
	 +0ilrkPjpLnOHJ/Vn02whcIYEkqDcEM76dk1W9GBPFJQ/NWXBF47Md/M/aogQ++LWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540696;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=eiGSyPMFML3BHcA1WWUiN9/fXJgSTxdz8R/+yYzqaOk=;
	b=R+ymRXB+LxiyHVx5pM4XGSvMIH4eyx6PSPMDCVLROV7/pAsWr1R7chbHQMk4FWvD6Wis
	 7j33DcwsoMAQCCL3dYOPk6YtYP+fTtKtSpdNNYSNa3a+LuZjwSCUJeJ11yES815bZ6TH0
	 xRQdxnat4RKFhhIukArSSEfOI4ey9bZyw1nXs3/hCG8lCjJoF+o8CbegoLF4//qymuPJT
	 DskSNirUdbZbxQ/rMGtPTrlmqIzKxW9xTnjdoVbYc/Dnb7JrwYSZdcX0XGZeSYkyuHQGD
	 IqSF7Qd188B3Vvv5mNdV4xnKtO/3MuTJqz1D2cXzMBix3oZYv24kSvGY+AZm2a/Rsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VIpHT3o7;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6AD606A333
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6AD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VIpHT3o7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540697; x=1829076697;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jzusNpMZwkBz54b+S6sx3NW21BnpyhoZbVGg7kaHmqM=;
  b=VIpHT3o7xJcdoS8JpzuK/53PdEenI/4kgxyb2jqELLPuBBXw661+3u80
   qxB0OCZZZIyNAqXO+6KYuPsPe39MVFM5TStlcC7TrjJmpHC/rtOPFu6nW
   TDr9yPHlM2sALMqz+sAZ4Bh7BVdmamfVIAHV0Z4ZDY1CR1gZC0eUsfHO2
   4d8Ia2jScsg4Eox2sw+5vZcFPMJVLZ0AeUZolCEkKUSjql5r6Nc3ZSoSf
   jD3Js4SiK5eGSafdaHvbJsMJCb0KlrQfKYsIV74/bHmH2nOFrz00tzuzo
   oNgGNAenkV/ntG1ChzQlyOQJn0lwVHy3Cmj1BNujGZGrS2H286K89Ejy6
   Q==;
X-CSE-ConnectionGUID: btBIL9hTSwWC8lrHgv29UQ==
X-CSE-MsgGUID: 9sT0iAJBSRW6C3aaWdsHhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813889"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813889"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:36 -0800
X-CSE-ConnectionGUID: TEz3nRrjRg+zcDvfMyZ62A==
X-CSE-MsgGUID: vye+8bMDQdGEz3IV5DsKqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305946"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:35 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 12/14] wifi: iwlwifi: remove support for the discrete BZ
Date: Thu, 17 Dec 2026 22:53:04 +0200
Message-Id: <20261217225050.e35147b710ca.I4afae2eb32816ae9a8038bba8156cb5d5c95d67dx-iwlwifi-stack-dev: f8f544302cb347610de43bd75d9afda4ee47c772@changeid>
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

A BZ dicrete device (as opposed to the BZ MAC) is no longer supported.
Remove it.

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/iwl-config.h | 1 -
 drivers/net/wireless/intel/iwlwifi/iwl-drv.c    | 3 ---
 2 files changed, 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-config.h b/drivers/net/wireless/intel/iwlwifi/iwl-config.h
index 39658bf3c65e..5473b2538ee9 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-config.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-config.h
@@ -479,7 +479,6 @@ struct iwl_rf_cfg {
 #define IWL_CFG_MAC_TYPE_SC2		0x49
 #define IWL_CFG_MAC_TYPE_SC2F		0x4A
 #define IWL_CFG_MAC_TYPE_BZ_W		0x4B
-#define IWL_CFG_MAC_TYPE_BR		0x4C
 #define IWL_CFG_MAC_TYPE_DR		0x4D
 #define IWL_CFG_MAC_TYPE_SC3		0x51
 
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
index 8fb3ba798528..8dcfd56df875 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
@@ -248,9 +248,6 @@ const char *iwl_drv_get_fwname_pre(struct iwl_trans *trans, char *buf)
 	case IWL_CFG_MAC_TYPE_SC3:
 		mac = "sc3";
 		break;
-	case IWL_CFG_MAC_TYPE_BR:
-		mac = "br";
-		break;
 	case IWL_CFG_MAC_TYPE_DR:
 		mac = "dr";
 		break;
-- 
2.34.1

