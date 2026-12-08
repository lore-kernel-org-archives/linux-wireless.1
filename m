Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716042;
	b=C48Hx2rukXUKzr+cha/PyOY0+I6YHbWMlFMohiTakVBw3wQM2dhATV5/g+SkR4asFc/h
	 XydTQsRvRL9QGRzbDuavbVLTrxzBrW3HJNVE2EMYHJhNC+w8QquU7G6xtsdJdJ43o0+oG
	 a/2kBCe1iPV+LvVix0imGe3NrwVXNdOJj58qiMMdjTM8fAQhsz2C4QTTpN88gKZboOykf
	 bmoLofOCspM60Qd/g7T/DmhS3tXK7Ybjm4q2XCowAs5wmHPce+V/Bno6Av0YQomRPT0WI
	 plS43QJvpYqpPkNNNZaWU050Ae4QROCwUKoH39mqEfg+4qV/oN3vU3XtUPenfcWFs5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=91aUtKok3MrP7BI8y2LPuMRCPXNzjU7mweOpFeL4fbY=;
	b=g1O/bQlRt0c14e7XjOf/hQKGTVIKerNbqOz3NmKIOZVNiojjqwWkZhog4MWnl9+NmHFB
	 5SnbC7rL7U941J5BVDAnZjWM8z0D4hrf8jid/8LxBLrsQUJjOIUpHryJ1+YP5g+3lOTJm
	 udCssm1TnQr4iPslmj0llUGQEPr2rSEDmD0PMcbL6Uk9oisrWeUvdG4aXUNM8bW+teGNB
	 TZVZ8xmdBI+LNur9eQmRNdsJF6VTQ/Mr1bpcYXO31XwOIsIU+WKhea84sb4uigkzDnggw
	 BqFhaDovvcNb43HbzMeb0H6sUwBC+vIZvbRvUF5XP3k1Frq0k/3rLJwSLlZPCNATlMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kOPKuIlj;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57822606A334
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57822606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kOPKuIlj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716041; x=1828252041;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Mvzv3P1dTkl4X3U4W5QISXyLY+0osIuEdDyRQCA+3lU=;
  b=kOPKuIlja0v6YK4dpWOc81a2cD4PIZzJ6gLtrzEz3BOoZV1XlaADineX
   vdSrsTUwZGvhMOGScSVWf1OMQ8UFiCrPySEpMsGQxmlavaOXJm7NVvnwS
   2h6nwNTITMhIEY3rzra60Tjb/arV1pv3hg2pnM8Pz30sKK8n1HCWVOnqS
   BvnFHfuvRcPhlOsQMQpErH0C/x8LOAYuKPIEBhJJ0QMv8CHOry9kjFBq1
   eECM83OkR6xEA6OS4hScvQtht7A74VI5jnXvkymUCiiUmh5sT7bM/6cRV
   BqYCF26S6wg6Uf5IpVOCIC1FaolZg6UuXYorAZ1jUglFq7k66pN1rt/MC
   A==;
X-CSE-ConnectionGUID: 7/46/VujSJy7e0xkG8I/mA==
X-CSE-MsgGUID: HAE9y+LVQ6uq4aIEKdvitA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232294"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232294"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:21 -0800
X-CSE-ConnectionGUID: OIqjnZY8QCGhdE8uNSni7g==
X-CSE-MsgGUID: DWJIGPBrQPCAf1niM9CKZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716270"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:20 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 14/15] wifi: iwlwifi: simplify selection of the next fw_index
Date: Tue,  8 Dec 2026 09:48:51 +0200
Message-Id: <20261208094658.5196e21f96a4.I782509a79763e485d13c5a7657c6b27337dd02cc@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
References: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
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

There are 2 schemes of fw file names: at the beginning we had -X.ucode,
where X is core+3, and then we moved to -cY.ucode, where y is the core
number.
The first core of the new scheme was 100.
In the time we switched to the new scheme, there were devices that
supported a range of files that included both the old and new scheme
Therefore, if we failed to load -c100.ucode, we needed to treat it as a
special case so that the next file we attempt to load will be of the old
scheme.
Since such a range is no longer supported by any device, remove the
special case.

Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/iwl-drv.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
index b664f542c710..79d82980021b 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
@@ -352,8 +352,6 @@ static int iwl_request_firmware(struct iwl_drv *drv, bool first)
 
 	if (first)
 		drv->fw_index = ucode_api_max;
-	else if (drv->fw_index == ENCODE_CORE_AS_API(100))
-		drv->fw_index = 102; /* last API-scheme number below core 100 */
 	else
 		drv->fw_index--;
 
-- 
2.34.1

