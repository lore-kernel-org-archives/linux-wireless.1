Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499143;
	b=XXp67Yin70saTFwmn6DlrnmtTmpX/zeqAFTnLI/DVctzi6mMxC52dXWN9ZPC5tcVHCrX
	 JjRGRpoB59O2Xme/HhoCVZqEw6uxeKRuuKrSU2sUPGX7IAZ2RtAnLq9geNQsGCLi1vHHk
	 gEpHGwoU8m/NW8XRemGXdYL6vGPgVf/u3pQTkLIVHBQetoNMUTGpxR1nHztg4h+Q7Hypy
	 i8fhi+KF/dpR7HZVkg4v0SfYqe0nODmpDyyvBGOspgU3Fo3bA6najSEZAkDLVhxkEn/cl
	 XgMXi1cbHe6V2l5xOSCwWlAQ95/faCGAdznvvPyDoZzHu8rb12cFzQDwgqGI8PCmqtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499143;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=uKNANCkMUSqxWlE+okiZKlYa6QIDMzMhio0qRS6pK20=;
	b=fWcYDF/wf+xtPDUZw9w4XSH6aKVtfUzoECMaculSESNtds3kGJfPpf4LPIiQEBQC77H2
	 B2eRaVTgRe58GSM7/nUwnYMWjGF3SeC/cjRxg+7MhU9mcsggwKp6NMcdJiYsTaU98eC6s
	 gt6/6KLu+g165jOfVO8M5zljXKg9vWUicGTY8YbP0St+bwiW5IsPB2ciLsruGGQnGT+uE
	 0GZko/PwWKjWdNILHoc/AU3b6H1shSnTYyGc61kTSwAgerNPbTz9sqwaUQSy3IrRkl3t9
	 ErrYLZaPMV6abnUvsDpjeoP/omjvr04kRg5zW2ot5l2CtyGetZ6BkkRScwts89hvidA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P+rE1kn7;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87A4606A337
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87A4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P+rE1kn7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499143; x=1828035143;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uKNANCkMUSqxWlE+okiZKlYa6QIDMzMhio0qRS6pK20=;
  b=P+rE1kn7X2LklJy+M3pSlsU481U9+PgmOYt+fvIvXfi7b2xUo4+Rg2cb
   2mu+pXXQWEvTjF4xKL4DxhmOe+P1HtxvGke9PXGBHZ3D1zO+8fuOK+z42
   F52tMRX7JxlWj2keveofKsCzU225l1/IvSJGIhYqZ8E8jpGNN5CelBc3g
   cGL9gUdpjsE8dYBLHAbyyjwgyyKxHZ+kQRNidnQHzImO8gx9sGFUxnm/i
   1ZWUd37ylxa1sUdAv36E8+HkLaF1zcw9IVvsDKaEf8WBJlojbD2OLV521
   EMhZmjid97gRqFN+gKAcKEZ2PAHE0nppugQynFHij0Y4phJOpVkL5ko8q
   A==;
X-CSE-ConnectionGUID: cX1/aQGvQPKSdzGE7+nRFQ==
X-CSE-MsgGUID: ErqA3LaRSy2nH1clAjwZVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466659"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466659"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:23 -0800
X-CSE-ConnectionGUID: vHlVp0eJSZ+6mWBRyKew9w==
X-CSE-MsgGUID: 2qApxIEKRoiA3UXu3E4neg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904051"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:21 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 09/15] wifi: iwlwifi: mld: unify SCD command flags check
Date: Sat,  5 Dec 2026 21:33:55 +0200
Message-Id: <20261205213217.26aec8ceaf38.I5e71018e1e68b1c5103b6a3a145d109195be5ef3@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205193401.205252-1-miriam.rachel.korenblit@intel.com>
References: <20261205193401.205252-1-miriam.rachel.korenblit@intel.com>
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

From: Johannes Berg <johannes.berg@intel.com>

Instead of having one check, provide an inline for the
check whether or not flags are needed.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mld.h | 8 ++++++++
 drivers/net/wireless/intel/iwlwifi/mld/tx.c  | 4 +---
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.h b/drivers/net/wireless/intel/iwlwifi/mld/mld.h
index a9e65b216fd3..b50f97d336a5 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.h
@@ -625,4 +625,12 @@ static inline bool iwl_mld_error_before_recovery(struct iwl_mld *mld)
 
 int iwl_mld_tdls_sta_count(struct iwl_mld *mld);
 
+static inline bool iwl_mld_queue_cmd_has_flags(struct iwl_mld *mld)
+{
+	return iwl_fw_lookup_cmd_ver(mld->fw,
+				     WIDE_ID(DATA_PATH_GROUP,
+					     SCD_QUEUE_CONFIG_CMD),
+				     0) >= 4;
+}
+
 #endif /* __iwl_mld_h__ */
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.c b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
index 43056206a1d8..5e57909f5d16 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
@@ -1543,9 +1543,7 @@ int iwl_mld_update_sta_txqs(struct iwl_mld *mld,
 
 	lockdep_assert_wiphy(mld->wiphy);
 
-	if (iwl_fw_lookup_cmd_ver(mld->fw,
-				  WIDE_ID(DATA_PATH_GROUP, SCD_QUEUE_CONFIG_CMD),
-				  0) >= 4)
+	if (iwl_mld_queue_cmd_has_flags(mld))
 		cmd.u.modify.flags =
 			cpu_to_le16(IWL_SCD_QUEUE_MODIFY_FLAG_STA_MSK);
 
-- 
2.34.1

