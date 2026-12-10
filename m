Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917362;
	b=v6MBXAZMO1rwLBSWYQp0i6JUN35WmtA072IOx36WIODi4sOzZ5PB2YPV+EMuVFkuimdr
	 21UwrbrcPSu9yjNumq2zgYn7lJ2rpbzTa3FKm5D6OFutRUJYU/fHa8tDJD6hqqvrvUrl+
	 y04NK2IZNI+Dx/vt0aYz0O136ne4P8gurfWA7QQV5q8ZQdcqM6zoJ94H/KFflfyvAtcqb
	 KOTef2PFhf2kRLOH0v5cBHhYf/Ubz/y0RJQZkBQn2VgEoWzWHZnZJFcZW26/yndHj6cG1
	 Gla8UMJD7+K0Xo13xTlsTAbmoc6T9ER3bXZuHJRj0YGMGue1bM5tCcpNzwWO+Htv7cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917362;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=HQ99C63blG7UHkqK5N9WZsqeUVkP3mYfOGIyoEPQsUw=;
	b=cYHGXkJfrAGdonWgybCBg9bTdw1d6Hc3zCwUsHfFoY9ZHZnTS/GJuWwZvcK/RC3hRmVU
	 7gexJYx/wmCJo69HpaEc3ObO0rIexx6imxtdItI8liPe6pYaz0c2WURc9/145YYVImcyn
	 N2RumxBMN6+DkMSm/fMxwiuUH05MXb8bqJ47SRX4OL8Ng61YOKqWhUpaiUMj9VS7PbGqd
	 B3M/H7tRlH33RKfArgILEjoy+Wycyksnw7kLe5lmDUPzDjWWXe9HEgtun1h8CuPKlKUEF
	 PfUmx0Vr1oBB2QMlvVboK3u01HQQDGQs1oP/axokJhDA/yrjdcLRNvif890tH8vIh4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n3Ca6FM+;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E54B606A336
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E54B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n3Ca6FM+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917361; x=1828453361;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HQ99C63blG7UHkqK5N9WZsqeUVkP3mYfOGIyoEPQsUw=;
  b=n3Ca6FM+M2jbOPB5mXLXid6TvYMRH4ierAvyd0mQQoxD2SyoVMX474T+
   pzTTmLU8RMpKPZgOT8fei1QxBYa6hMhyeXLZkJmkoYl3RkB1Xc4/VCca6
   EPF0Znq8esLhPS8fKpjChMtH5QLNGW8JjUNDkiQ7kysLSANN4Nk1V01lN
   nBBGO8/ITwvbIQER46RYzENgG0YeFHaW94JDd6KSh16fylzIbb+hr3IF8
   qdYKQ8ytqOLo6bKlEEVQ2QduOYCMnUuI1HALd18HAQnheCjIfF5z/vJak
   zgauxyE0dV7s87ldfQSRlS+8Tr/IxJ+bUpiMzs2d4jA8dw4Ey1ha9t2A8
   w==;
X-CSE-ConnectionGUID: wyhGX2DMTyW33nN9fTUr0Q==
X-CSE-MsgGUID: vgMperMMTOOI0WkAU0ktYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831548"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831548"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:41 -0800
X-CSE-ConnectionGUID: Z2t3vTohRYKaeFXzOtn0ug==
X-CSE-MsgGUID: y2b0FmrtQIWAXTbTfuY7NQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097454"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:40 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 04/15] wifi: iwlwifi: mvm: don't build an empty A-MSDU in TSO
Date: Thu, 10 Dec 2026 17:44:15 +0200
Message-Id: <20261210174221.78d830374eb1.I0a03fac8aa66653cdcc1a6cd159030d49da4978d@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
References: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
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

The maximal A-MSDU length is limited by the TX FIFO size reported by
the firmware and by the A-MSDU size the TLC reports. If this length is
smaller than a single subframe, num_subframes is computed as 0 and the
GSO skb is then segmented with a gso_size of 0, which leads to a
segmentation explosion.

Fall back to segmenting the skb into single MPDUs when not even one
subframe fits in the allowed A-MSDU length, like the mld op mode does.

Fixes: 5dd9f6c703e8 ("iwlwifi: mvm: honor the max_amsdu_subframes limit")
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/tx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
index 89dc3306b781..e5ee46525756 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
@@ -962,6 +962,9 @@ static int iwl_mvm_tx_tso(struct iwl_mvm *mvm, struct sk_buff *skb,
 	 */
 	num_subframes = (max_amsdu_len + pad) / (subf_len + pad);
 
+	if (!num_subframes)
+		return iwl_tx_tso_segment(skb, 1, netdev_flags, mpdus_skb);
+
 	if (sta->max_amsdu_subframes &&
 	    num_subframes > sta->max_amsdu_subframes)
 		num_subframes = sta->max_amsdu_subframes;
-- 
2.34.1

