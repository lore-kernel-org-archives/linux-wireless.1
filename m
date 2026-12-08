Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716029;
	b=TB+ashFYyab0erxPg31YCkcuxx1YUe5qT1oZWZyRpVzRxsBDVWMzWR1vwD3b6j+3yjFe
	 ebkpm8m69fWvBxW2r2kEG1Ycp9Ov/JHh16oQP3ELDQpU1GhefhIt6jDpCpzOPtd+UE3We
	 st/kXQOFbQZicEtcFO50ttQo+TnbefjOeaGDraiSX9oNj+zyPPLQN96gopm7N/Ci1Vh4g
	 gEqx1KqHAJXyh69xKGbxNN2eq+7HErCTsRmVPupFiCV+LcnAHyn8b+1qMK41g265G6Xgt
	 NqCJ6CXhR/+Uidnv83jgeSz75FKVC39wYe2MUPLCq04Tr+NsVWmrn6iCWNMRhWN/LpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716029;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=io9zrR/kAlHVZ64yMnzcWA8RvYUKqEsnks8evx9PmuE=;
	b=spAhuVABjSgi96n+KWy9ssvpCyO8DohKKH/cj+QPVCsHvK4JW0E2eg7U2rxa7IP05tXn
	 fcMy6+SDXUuC6YOLRcZcaRaQrXgGilgMe2/UzTtov039EjXgZ/sqe+xi8H1IESHpdhPMs
	 Kz7+wTDDp6B7WM/vPC54WX3P+kndh/DkzorIzP6hgOGxIDgPu2oh4ogHoHD5Rux0DLl/r
	 9RAkJqcrtoL9rwYaPZGZt8zQ6OWaRJ59UQO/X/zFk8YqXZR8HidtwIgLNm7QJfBj/iyWh
	 Wgxrp1ZuzfHLS4IE6o5OrlQ3+g+FQfFKw9ciTOWI011TlnNZEEqVXWFc+c8mXD0RO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hOdp5aR8;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97589606A333
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97589606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hOdp5aR8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716028; x=1828252028;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5cj3Wa8GBsQR2vCOriMICTVx7mEJfCWLzU2hOMA4pbU=;
  b=hOdp5aR86k/Sh9NN8CBngAUDAr4sBdP4iLbiFwZcJoDEYL3g84OSR1Vn
   LJ2ZvLfiko1d+oVoXFKLtRry2w72uYhvXwI2bCXaEDKN2ZVesLPD35FaZ
   VGqqyH+hsmF7iWBc01VxF3uGQpgnE93wH7Ga9A+7TmxVHnEXC0vsRwNos
   mIZEznpoGQZvlA3yEl7KQE+TtxiWGo0n8KHDPl4j7fZvLP8y9WBmqc1Yy
   uXGxlfJFE0bFRRjL8Y/cuw/ZdHi6De+RM4oUFXSaT6b4OSBE8yOvIkyQw
   3Nxu8mu82h3DPx4jiL1D/3nzmYUxxiBri6CYlamr5jIKsPyqZbdpwWGJP
   A==;
X-CSE-ConnectionGUID: PIF+kYVvTYamhIg3PKbbRQ==
X-CSE-MsgGUID: XRa6jrymSCCPrEociGhMfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232283"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232283"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:08 -0800
X-CSE-ConnectionGUID: E8ZrTf39Ql+gTCE3YpB3jg==
X-CSE-MsgGUID: vPnGi6rYSH667g69KhMOqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716234"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:07 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 05/15] wifi: iwlwifi: validate BAID in per-MPDU RX paths
Date: Tue,  8 Dec 2026 09:48:42 +0200
Message-Id: <20261208094658.939e8cc4765d.I81caf2abaaf7eb0944ed2abc9a8a8bb6aa714cfc@changeid>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

The BAID in the RX MPDU descriptor is a 7-bit firmware-provided value,
while baid_map/fw_id_to_ba hold only IWL_MAX_BAID entries. Only the
invalid-BAID marker was checked, so an out-of-range BAID made the MVM
reorder and last-RX update paths, and the MLD last-RX timestamp update,
read past the array and dereference a bogus pointer.

Reject out-of-range BAIDs before indexing, like the other BAID users.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/rx.c   |  4 ++++
 drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c | 10 ++++++++++
 2 files changed, 14 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index f8116689b7c7..50710acda22d 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -2382,6 +2382,10 @@ static void iwl_mld_update_last_rx_timestamp(struct iwl_mld *mld, u8 baid)
 	unsigned long timeout;
 	struct iwl_mld_baid_data *ba_data;
 
+	if (IWL_FW_CHECK(mld, baid >= ARRAY_SIZE(mld->fw_id_to_ba),
+			 "Got out-of-range BAID %u\n", baid))
+		return;
+
 	ba_data = rcu_dereference(mld->fw_id_to_ba[baid]);
 	if (!ba_data) {
 		IWL_DEBUG_HT(mld, "BAID %d not found in map\n", baid);
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c b/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
index d0a92c2e1f92..7bdbca3e9f40 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
@@ -816,6 +816,11 @@ static bool iwl_mvm_reorder(struct iwl_mvm *mvm,
 	if (baid == IWL_RX_REORDER_DATA_INVALID_BAID)
 		return false;
 
+	if (IWL_FW_CHECK(mvm, baid >= ARRAY_SIZE(mvm->baid_map),
+			 "Got out-of-range BAID %u in reorder_data=0x%x\n",
+			 baid, reorder))
+		return false;
+
 	/* no sta yet */
 	if (WARN_ONCE(IS_ERR_OR_NULL(sta),
 		      "Got valid BAID without a valid station assigned\n"))
@@ -939,6 +944,11 @@ static void iwl_mvm_agg_rx_received(struct iwl_mvm *mvm,
 	unsigned long timeout;
 	struct iwl_mvm_baid_data *data;
 
+	if (IWL_FW_CHECK(mvm, baid >= ARRAY_SIZE(mvm->baid_map),
+			 "Got out-of-range BAID %u in reorder_data=0x%x\n",
+			 baid, reorder_data))
+		return;
+
 	rcu_read_lock();
 
 	data = rcu_dereference(mvm->baid_map[baid]);
-- 
2.34.1

