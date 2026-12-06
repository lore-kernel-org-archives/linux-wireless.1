Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572425;
	b=zJmQ9SKzNTVzDUo6C6YhDpqcOAeqhTaiIYSIrn8mFwUUCxMHBJcE2aWYW7JLyfhmf5qT
	 8AeKOO1R8YHRh98oZZENFxInQGpTd+Q0TEKubKAQRoEGDvVbJduQOEDAuXqelA84/lqlD
	 yctIsdoDQQbqLIDZ1KZVXhRqMF1IQyc+uGq4hQ2YyH9RgbdCoXKtTxR9dBBTLaG8GsWti
	 ySeO25+Q5kc+fZRQHoKhHRDlWZSU/pqtarufnJoLwsnmqSQHEo14UyBLkP1SRxEuPeSEj
	 IRTwEg21MKu7fipyEpe5L2OdXd+mGm7upae4kDEuXPFjqCooWKtKyXQbg6RF3KFZf9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572425;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=HB0LFNH2Ql4wOJUi1VYM+5yTSWfYlm7+9SseL79gAvo=;
	b=f26GxnyNYKkZovI42m8hoWo96bHn5ltGEWQiQqyGOPDXI5zB9UXf7crUSAYRZvbYeKpz
	 mipCxGitiACCE9zvs9a/43mLaHG2bEzQp3wsZNqgn9fVIDeUGpxAX9b9+mvwFZKRXHKde
	 OxGg+hQ+8ah3fhmEF8hEjYbTbgSq7ARqRi8UHTqd0pGosAt0+82m9YUBtx6IQy3sax3Ht
	 aKi9+syfdLpd9j/gwd0t5HIalSYBUNyz/jxkvpPRFdwKiYOulvqCbu7wITiHHwoqe35u5
	 lTCTwRVFPvNACOMpiz6H1Pp+0GhXpY7N/hh1ZFjtLuiCvdOCuc6fJYFrxYOMjQRnPOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T13VgSoU;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794D4606A337
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794D4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T13VgSoU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572425; x=1828108425;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HB0LFNH2Ql4wOJUi1VYM+5yTSWfYlm7+9SseL79gAvo=;
  b=T13VgSoUitU+Uh09ka+NPPyBlV/1hKb7AD8llfUMW2pvBmhywtUImOJt
   1m/ubKNaWGfc/TzX68vVfJSJ39BNk7kKchnTHBLEAVOR3GQrAGrALERgZ
   DC0USjT2twBZCR/p0smmRDUnF2fTyZlmVygnBUycWid0sxf2DIMKDBHIK
   oVXzXHqx7lZAZw4e0R56XkkHoZPWVbP+NWV/Rq0OuMG5Ndx5OVKaY48pn
   bnOjMwsF23V7WR4xlujoxaJc07wm68JGru0VGl5rc+PC2hCZvS8V0oa+y
   FbNmjIVm4oQPWdKY777UG5WlVpA4W79rpDIVW/wT7U4pj/w9qrbQ+EjJh
   Q==;
X-CSE-ConnectionGUID: kOzibxGtQiel6FNkzXsTVA==
X-CSE-MsgGUID: //OqUGUTSAWpmNMWf3rf+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503077"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503077"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:45 -0800
X-CSE-ConnectionGUID: 5eenUYCsRyWpcx6nHKLLjQ==
X-CSE-MsgGUID: NfT1+vusQayRycQxx/fGIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140356"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:44 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 15/15] wifi: iwlwifi: mld: stop supporting RFH_QUEUE_CONFIG_CMD version 2
Date: Sun,  6 Dec 2026 17:55:18 +0200
Message-Id: <20261206175328.72f003ab30ba.I3e89763e21c3789de612ec1b97f9a1cdb64085ca@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
References: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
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
mode is now core107, which uses version 3 of RFH_QUEUE_CONFIG_CMD.
No supported firmware uses version 2 anymore, so enable split RB mode
whenever the transport supports it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/fw.c  | 6 +-----
 drivers/net/wireless/intel/iwlwifi/mld/mld.c | 5 +----
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/fw.c b/drivers/net/wireless/intel/iwlwifi/mld/fw.c
index a4c8102d27a4..f3cd075eb319 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/fw.c
@@ -457,11 +457,7 @@ static int iwl_mld_configure_rxq(struct iwl_mld *mld)
 		return -ENOMEM;
 
 	cmd->num_queues = num_queues;
-	cmd->en_split_rb = mld->trans->info.rx_split_rb &&
-			   iwl_fw_lookup_cmd_ver(mld->fw,
-						 WIDE_ID(DATA_PATH_GROUP,
-							 RFH_QUEUE_CONFIG_CMD),
-						 1) >= 3;
+	cmd->en_split_rb = mld->trans->info.rx_split_rb;
 
 	for (i = 0; i < num_queues; i++) {
 		struct iwl_trans_rxq_dma_data data;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index 25ed773bc127..fa3092fa46ce 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -375,10 +375,7 @@ iwl_mld_configure_trans(struct iwl_op_mode *op_mode)
 
 	trans->conf.rx_buf_size = iwl_amsdu_size_to_rxb_size();
 
-	if (trans->info.rx_split_rb &&
-	    iwl_fw_lookup_cmd_ver(mld->fw, WIDE_ID(DATA_PATH_GROUP,
-						   RFH_QUEUE_CONFIG_CMD),
-				  1) >= 3)
+	if (trans->info.rx_split_rb)
 		trans->conf.rx_buf_size = IWL_AMSDU_2K;
 
 	trans->conf.command_groups = iwl_mld_groups;
-- 
2.34.1

