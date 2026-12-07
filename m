Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673055;
	b=J1ebiMOker5JozGpWqHi9jPwC2eBC3PcpOOTWcOUzLrVAnHnjaMhoq6SoVfyVuWvfNKe
	 FK7vTw5SxCI2QSXO7m/Xp8Chx9mATBfCRuXy0SpWpvfT7IK7iIKZ3ChKriVt7dM5fiE9c
	 vpJEOMO50JzZ78cONXIrbKiriA5uD5JhAcbsj0VexAhhI0472f6Bj8ruug3Od9LMxIIv4
	 YjS5tqgAyiq1+xiIJdzuPfpumw9HZWHfrndFOQW8rQ2nUD9iW6HpdlTw0m1T/g4ElsRTN
	 /8TPnI/ivf0zZt1etb26WDhU1BsClbbuz0U5IPNc7/hlfrxM/gZZv2Hxl3NBCC6r3yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=2iw8Rhd8AjICrhEYmvd0qiAmCDU07jg1lxy2VP/mBNs=;
	b=uXEaUnsz/wiWhFaWftDRb+Ds0S12f8NtWo3i8K9mgDI6kWJNwXX1ENMxhSWWoPuZ/sqH
	 0jSHABKH1oIvcYfXJ79Z+KbeEBkUAHW6hIDp9VPA/pw5XEYDx7ryT2oJIeCdBGXupLno+
	 f2SSLUIsXKhF/sS70xSEBSEUJYhVMq7cPMi3+Bb7G5jaS0/ricawTCI74mN9wqKHr5R/6
	 NgpYcEMPWYSEPVq6G/EJFf9Itd5HNZWgbfAuMlcpehIi316jg2l+TtDjIo1Hyfa0Gppkj
	 5ewtJda/wjt9uXDJO8Jpgv75K54pd2/OwvXRY7DUlMiqZGJJXV8/2ICRmBG+iuALtXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bk+2XfZO;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA73606A33C
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA73606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bk+2XfZO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673056; x=1828209056;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2iw8Rhd8AjICrhEYmvd0qiAmCDU07jg1lxy2VP/mBNs=;
  b=bk+2XfZOvmfX2L0idrc4xGgoH/YjDk5jt7zrivxCBkRv7pFx5OPlnCbX
   zPDau3JndBatLYwEhwp+5yfLcOaysDfFBX3o8cL6xsJoHoYQOO/IpcMZb
   pmlGwtSvOQlj1A5Rv/XLaGJe654f3hiWIHGghF3Py12srYG3pHkADscz6
   7EoBzUVMeGJNLiDzyoQeobK5yMwewmT9DeeU5TwLo4KqadiM0ZumZ+Dz4
   98hEQV4sJBe5mn46qeGYphhSORJMaLKoRgWz7EA1O/YzqjpYzmEJzQvxO
   d8a1NVLBsjZOE1Wv0cundZN74Iml4/QXbOTJFchPvVbWLa9aKPHoqB0eu
   g==;
X-CSE-ConnectionGUID: HjTScTp6Rxil2Lk08AvpCw==
X-CSE-MsgGUID: O5pQdJ6pSjOcbGv+3See4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605465"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605465"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:50:54 -0800
X-CSE-ConnectionGUID: MOo/+ix9RXq+jX8EkJlLaA==
X-CSE-MsgGUID: nkJNzJ/dQ7C8ISgjfkQMvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240219"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:45 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 03/15] wifi: iwlwifi: mld: stop supporting MCC_ALLOWED_AP_TYPE_CMD version 1
Date: Mon,  7 Dec 2026 21:51:21 +0200
Message-Id: <20261207214940.465e77ef73b9.Ieec5f01f36c7237c9f749aa01cc39a78ff5ac29a@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207195133.2286294-1-miriam.rachel.korenblit@intel.com>
References: <20261207195133.2286294-1-miriam.rachel.korenblit@intel.com>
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

The oldest firmware core supported by devices that use the iwlmld op
mode is now core107, which uses version 2 of MCC_ALLOWED_AP_TYPE_CMD.
No supported firmware uses version 1 anymore, so remove it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/mld/regulatory.c   | 22 +------------------
 1 file changed, 1 insertion(+), 21 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
index 470d0298d064..6f7e9f5d9f04 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
@@ -474,27 +474,7 @@ void iwl_mld_init_ap_type_tables(struct iwl_mld *mld)
 	if (!mld->fwrt.ap_type_cmd_valid)
 		return;
 
-	if (iwl_fw_lookup_cmd_ver(mld->fw, cmd.id, 1) == 1) {
-		struct iwl_mcc_allowed_ap_type_cmd_v1 *cmd_v1 = kzalloc_obj(*cmd_v1);
-
-		if (!cmd_v1)
-			return;
-
-		BUILD_BUG_ON(sizeof(mld->fwrt.ap_type_cmd.mcc_to_ap_type_map) !=
-			     sizeof(cmd_v1->mcc_to_ap_type_map));
-
-		memcpy(cmd_v1->mcc_to_ap_type_map,
-		       mld->fwrt.ap_type_cmd.mcc_to_ap_type_map,
-		       sizeof(mld->fwrt.ap_type_cmd.mcc_to_ap_type_map));
-
-		cmd.data[0] = cmd_v1;
-		cmd.len[0] = sizeof(*cmd_v1);
-		ret = iwl_mld_send_cmd(mld, &cmd);
-		kfree(cmd_v1);
-	} else {
-		ret = iwl_mld_send_cmd(mld, &cmd);
-	}
-
+	ret = iwl_mld_send_cmd(mld, &cmd);
 	if (ret)
 		IWL_ERR(mld, "failed to send MCC_ALLOWED_AP_TYPE_CMD (%d)\n",
 			ret);
-- 
2.34.1

