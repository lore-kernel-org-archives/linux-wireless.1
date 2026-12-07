Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673069;
	b=ZJHrAIWpLtTYDP/Ok343fR/XzThY4Fi/HBGLXm/oqpoXtvKc8pBaAXyu5nEp/zLrTluT
	 ZkyRfExanmww5/Cd4s6yXz+hHpE0lN9UYsRoq+IRGSgya1sCQHhbNp7KSyFrkYaz/BTa5
	 VxGSB6aH9hkEwaVrQOimjalsSss5Bq4JzMW0OeexbFvMfU8wcBk3jHaV9SZ7Tr3dsMBbh
	 Zn75HW4+yQ0EAtsf+yjLK22op/Y/BJduiTHLUMcy9PeoCG/pHM2LulnWXGzx781V9Kte6
	 Zytv/H9xdh7dXxCqABCFX2Ns+OItzo0//8J/B7uYWgGLYfQHRj4emdbyehoCUYleKDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673069;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=Hy1tZELOGaRuiP3RSh0oVvD+AYGXvqBQ1d86iIwdPZE=;
	b=bLibLqq0eSEePl8/Tp+kit0D32FCQc+6zYm5qsWAHaymQSHBR/lxNXGgVLlcQgteiHAg
	 te18Xu3EqKYz9RsqcGWBVqthM/6nwoThPgNmG8muhyo0rGJ85usknS37mqc5QmWklMp9w
	 eho/LPaPqyTstwmmZcHurYl2VLEDOQWuRTfiDFlmMUH4Q90hp0Czo/1OR93nr/rRrasoE
	 32jicYRUXP1D+lohHAeoeQvXeKRnvWAKbsPyC8P6EcGMJJGxKnZBKl94vx5vNLO2F4zqP
	 fIIcjJfq5fy2BOyHJeYIsg8mvLUFDA7W34o5RsTefTCC7MhbUX8eYgS8a8zxAWepqnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JOPqdOvr;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14525606A338
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14525606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JOPqdOvr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673069; x=1828209069;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Hy1tZELOGaRuiP3RSh0oVvD+AYGXvqBQ1d86iIwdPZE=;
  b=JOPqdOvr/vLABCPE/KXkWa14XRTmUTa4a0pBJRKNNwliFlbSYtr8zi6u
   eBlZVI8KgVmnbIPGYCW71l9lk2PVKEtP4Ucu6TdcJVniAY9CHbQab4+XR
   66s5WiH2zH2+jcPJCmgm3d7yBRITrW6ekGxELr6g/B9JsnKk4aDYJOhBG
   BhCnt0CLVFNDh8faPFM1h+PG3OVeRBSpCkDroqwN/2uchEWYzdT+UGHVy
   PKvcczanrLTUi3w5vY6RigZGJN5lCVR/mePGTYSpVT63b+pwBHvpqlvfp
   ki6CTu5j1ez6PlFTvEF2rniS9f1SiFNF6K7AJwYILHN8QGNlh0/dyifOS
   A==;
X-CSE-ConnectionGUID: P6Zx8aEdTwyC3HDDaQoPOw==
X-CSE-MsgGUID: KVKteNLiSIaEnxZb3r+vqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605481"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605481"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:51:08 -0800
X-CSE-ConnectionGUID: 1s9bLrFNRQ2mtgoiP6ayqw==
X-CSE-MsgGUID: j27lKhiySwmlEnswiuxQAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240228"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:51 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Subject: [PATCH iwlwifi-next 07/15] wifi: iwlwifi: fw: add Alienware to TAS allow list
Date: Mon,  7 Dec 2026 21:51:25 +0200
Message-Id: <20261207214940.ddf9ade06614.I7c5696911661ed9584c024437a423e076aa707eb@changeid>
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

From: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>

Allow platforms reporting the manufacturer string "Alienware"
to use TAS under the Dell authorization.

Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/regulatory.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
index fd65c4730733..aca20a730e5c 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
@@ -161,6 +161,11 @@ static const struct dmi_system_id dmi_tas_approved_list[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 		},
 	},
+	{ .ident = "DELL",
+	  .matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Alienware"),
+		},
+	},
 	{ .ident = "MSFT",
 	  .matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
-- 
2.34.1

