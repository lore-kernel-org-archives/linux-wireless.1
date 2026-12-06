Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572411;
	b=oBgQRvQrqXY/CxZmOakO1XaV7SKwHXpyfGUG/nQ9Tu4TJD/In2JQS7ZpgmErycXGavYv
	 kxZROa6x3E74QupAdKx+aGuy/OrdySwfwB46lVhv+JKGfR5AlhwxYpRkNvQGVt+Arz/N1
	 wVySpD3AVGosqgRUZCYG66rSqdSaOZs9ZrEOTHZ11C/ooDBvfY+IusUdHZXxOrQhF11Nc
	 LwXbRFNeHOUQbKAu6GAEdNuHjwJd2c6tkTiUZRcLNibrUeCgn5ZAA5gqlH4kR06TYqsBL
	 LL9RvpAxlK19IsjCMvDrqW7l3cgT6ecsGT5MkUHuoBSQG4OQR75STnY9YX+3H3XmKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572411;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=LdBGiHuHwvTJ4nqYcKB03u6HgwBEENjtOZni9ek2zHQ=;
	b=dhDkYH3HSSy8JzZRr1BM2BNAGF32peoLhRc3XmdttaHIslQ/2Z/HgfmRTeOke6wYWExK
	 cUkr0MuI3E3NtnwBhx2AtHaUMal44HjW2uPQx6T4ksOq0H+hehE5UqervJ6CwSBW5GXBr
	 JbDdmWzhdgSVvUVQa557V9RG/FUV8/nm2an4EhS0VDiRoyIVGsXpgwmAJXNvuY11r2us+
	 Tjutba4z5Vbgi2DI1nj+D5KUIVtBkF8awP1hGokpc1tqkaIDj661IG6cHsrT9VsoCh3y/
	 yKD4GnHzoRBKVEZyMH50KJen47hw3ZSIPzkQDvu0pbEy066YfH8YxZXpLR3D13JIlvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="h/JkXO4u";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B61606A322
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h/JkXO4u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572410; x=1828108410;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LdBGiHuHwvTJ4nqYcKB03u6HgwBEENjtOZni9ek2zHQ=;
  b=h/JkXO4ugfGq5PKF/e1YumzvoDnNWBwpDN5B4X3B8v8HXpQdKlqyCJ88
   G8kDq+rsmhCsPpAJRh7t+2Q84cLggz9fchx/gnD2qoJGZAe+0l+KPnona
   61FLvm4r6TqiGyuLRrQo6fXZYRobsz6wraXaykKbaYvUhTpoR6enw9Xsx
   0o/3xob+OVGhj0lksj3U4rFM966SK9w9+l5opj4slKLDH3BqOkOIIiG9S
   cQB88HzzZ+2yPBSZGyjybp26fKKYTG+BwSmJFVzEh2tVAgNer5uwKopXe
   9lQ4xbAm+dDqd8e4Er7r+05Jk5ncstX9H1hFjyGC+AXCwjY2MESEkD6md
   A==;
X-CSE-ConnectionGUID: D9pvXqOdTXaYiETed3x8ww==
X-CSE-MsgGUID: rtaFvMn6Rsa/e1dJ7NHCDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503057"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503057"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:30 -0800
X-CSE-ConnectionGUID: gxhXd//2RLyQaV0NHmC0wQ==
X-CSE-MsgGUID: YMLCWAKHSE6uaZj6MZiesw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140288"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:29 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 02/15] wifi: iwlwifi: mvm/mld: use 2K RBs when split RB mode is enabled
Date: Sun,  6 Dec 2026 17:55:05 +0200
Message-Id: <20261206175328.f35ecd539b06.I8637a9ad61eff6e0d2c2f03040d4936000c2e2de@changeid>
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

From: Benjamin Berg <benjamin.berg@intel.com>

With split RB mode the RB size no longer limits the frame size, so there
is no reason to keep the RBs large: pick the smallest ones to cut the
memory used by the RX pool.

In case the device is not trusted, override the size to be a full page
to avoid the overhead of requiring a bounce buffer.

Assisted-by: LLM
Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mld.c    | 7 +++++++
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c    | 6 ++++++
 drivers/net/wireless/intel/iwlwifi/pcie/trans.c | 7 +++++++
 3 files changed, 20 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index 0be947337038..25ed773bc127 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -374,6 +374,13 @@ iwl_mld_configure_trans(struct iwl_op_mode *op_mode)
 		trans->conf.ext_32khz_clock_valid = !!eckv_value;
 
 	trans->conf.rx_buf_size = iwl_amsdu_size_to_rxb_size();
+
+	if (trans->info.rx_split_rb &&
+	    iwl_fw_lookup_cmd_ver(mld->fw, WIDE_ID(DATA_PATH_GROUP,
+						   RFH_QUEUE_CONFIG_CMD),
+				  1) >= 3)
+		trans->conf.rx_buf_size = IWL_AMSDU_2K;
+
 	trans->conf.command_groups = iwl_mld_groups;
 	trans->conf.command_groups_size = ARRAY_SIZE(iwl_mld_groups);
 	trans->conf.fw_reset_handshake = true;
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
index 25e8c0524855..de6f2de9899c 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
@@ -1393,6 +1393,12 @@ iwl_op_mode_mvm_start(struct iwl_trans *trans, const struct iwl_rf_cfg *cfg,
 
 	trans->conf.rx_buf_size = iwl_amsdu_size_to_rxb_size();
 
+	if (trans->info.rx_split_rb &&
+	    iwl_fw_lookup_cmd_ver(mvm->fw, WIDE_ID(DATA_PATH_GROUP,
+						   RFH_QUEUE_CONFIG_CMD),
+				  1) >= 3)
+		trans->conf.rx_buf_size = IWL_AMSDU_2K;
+
 	trans->conf.wide_cmd_header = true;
 
 	trans->conf.command_groups = iwl_mvm_groups;
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/trans.c b/drivers/net/wireless/intel/iwlwifi/pcie/trans.c
index 283ef8db705c..7dd7c4818665 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/trans.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/trans.c
@@ -1939,6 +1939,13 @@ void iwl_trans_pcie_op_mode_enter(struct iwl_trans *trans)
 	/* free all first - we might be reconfigured for a different size */
 	iwl_pcie_free_rbs_pool(trans);
 
+	/* a sub-page sized RB would have to be bounced */
+	if (trans->conf.rx_buf_size == IWL_AMSDU_2K &&
+	    trans_pcie->pci_dev->untrusted) {
+		IWL_DEBUG_INFO(trans, "untrusted device, using 4k RBs\n");
+		trans->conf.rx_buf_size = IWL_AMSDU_4K;
+	}
+
 	trans_pcie->rx_page_order =
 		iwl_trans_get_rb_size_order(trans->conf.rx_buf_size);
 	trans_pcie->rx_buf_bytes =
-- 
2.34.1

