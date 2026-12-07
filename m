Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673070;
	b=jUdRDUv9jpc6zWvkIsGJB8vWWixgqKE6hKJl4ArmAiinif661S/SB8ZP9YdwP57297Bz
	 CV5aICPa76zfgWhq3/1PyA++1G56HhlyoNWqFjtNlxVsHKvvvS7YKy4ePd5yeQ6ucwzVv
	 3g7+kjcmQDM08g8/NBr7gkj/igS3J2KW7zpwlDJ4Lz408mU8nv2noyuu46Q7WVbO23fxt
	 OEuK9mRtsBaRT67kbhxhyj0VSZ/tcnU3C57PqErdoBLhpT3piYg3WOE6C0n66z9EOBf6u
	 Rfh7S6iXqfbXr2XLGGt91ajblyBNQEUxjGuBSnA/jS/hs8GozYWrvhyrrhFVuAYD6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673070;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=vr4WSavBAxnJ6LKszeVdoXQuUKeZHU+ALfwLNHRE0F0=;
	b=NWK+/T/5FkZc+Emjm9/vv1BqVE1F4I0zyPVxplTgjeVjaGZWOv93llL3fOOp36aNh3aX
	 t7qTVR+HkwGGUvtDkSPWVboiqw1WYX0QE+jwHUmURA/DjdsKonS9P/BZT0G9U21A0Y9T0
	 B1598XwzAGqOrUZUBSdCSaY2M9dBFFihQxqqq4QuR1jWCP/2bhV+NuT7yGRaQ6EpeU3Gt
	 q+h2e+JZRbZ9KUJtwrK1gpwlqeoGVBvfrmma3oj4QFPNlcLizj9EYSMGN8pAF7sXtDgBz
	 /Ajes5KQPujoLskkAO9MnCSocUAhB961ZeZ5hzDSv85nHqbwuOQWiT7XHM9m0i60eKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cFuTEIXz;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38815606A33C
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38815606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cFuTEIXz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673070; x=1828209070;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vr4WSavBAxnJ6LKszeVdoXQuUKeZHU+ALfwLNHRE0F0=;
  b=cFuTEIXz49CMhobPhSlO48zExK5n6aOz6YAQdt17oF33yl2TQFJlkzQd
   KSFk0fByjpZMgPbJLVOnYk5AmmHvzR6dCCqnjk1JTkWw2fSvyhcGeFxsM
   Q8hRRkH+o89I/RLma8ihdgK68O7mSx2/FrzeAgz7sO3htSmy6DRtU3IGa
   WLLJL8r7QncsG8PrflKigVirO4T5mtTmj9S3DoMK6WXtWeSXxFxiJy/ly
   /PyjgVRbO2td8MPgjIZG9u9SBIhhr0JOjRxNn/gLyTqMpQQ7Z/+5w6jmi
   LgyITzHU++dqta1a83IXsZdz5x0DUUxkSt0+9195KC6Q8+TWWsesKQVLP
   g==;
X-CSE-ConnectionGUID: G8bYcBnZTaCDO7Qs4SUHRQ==
X-CSE-MsgGUID: lO36vR0+R9uhhZS/xps1CQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605483"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605483"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:51:08 -0800
X-CSE-ConnectionGUID: ngdIfonbTEOfiY+SHD7Nwg==
X-CSE-MsgGUID: Q4ZwvqpnQlmii9PC23Rn5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240239"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:54 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 09/15] wifi: iwlwifi: pcie: release partial allocation page
Date: Mon,  7 Dec 2026 21:51:27 +0200
Message-Id: <20261207214940.ad3363eb2d2a.Ifb499abb31c9c5a45c6e71888e96ca1ef40564b4@changeid>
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

From: Johannes Berg <johannes.berg@intel.com>

When the RB size is smaller than a single page, we keep a page
around to allocate multiple RBs from, using it as needed. When
deallocating the RB pools we need to free this page as well,
as RB size could change, causing the partial (half) page to be
used as a full page RB buffer later. Move the code so this is
done on pool dealloc rather than only on HW release.

Fixes: d8d663970234 ("iwlwifi: pcie: indicate correct RB size to device")
Assisted-by: LLM
Signed-off-by: Johannes Berg <johannes.berg@intel.com>x-iwlwifi-stack-dev: 177db372f1be0268f83c1d53e34f4151bc631d1f
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/pcie/rx.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/rx.c b/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
index 0693568f5e9f..30371f35e709 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
@@ -504,6 +504,14 @@ void iwl_pcie_free_rbs_pool(struct iwl_trans *trans)
 			     trans_pcie->rx_page_order);
 		trans_pcie->rx_pool[i].page = NULL;
 	}
+
+	spin_lock_bh(&trans_pcie->alloc_page_lock);
+	if (trans_pcie->alloc_page) {
+		__free_pages(trans_pcie->alloc_page, trans_pcie->rx_page_order);
+		trans_pcie->alloc_page = NULL;
+	}
+	trans_pcie->alloc_page_used = 0;
+	spin_unlock_bh(&trans_pcie->alloc_page_lock);
 }
 
 /*
@@ -1245,11 +1253,6 @@ void iwl_pcie_rx_free(struct iwl_trans *trans)
 	trans_pcie->global_table = NULL;
 	kfree(trans_pcie->rxq);
 	trans_pcie->rxq = NULL;
-
-	if (trans_pcie->alloc_page) {
-		__free_pages(trans_pcie->alloc_page, trans_pcie->rx_page_order);
-		trans_pcie->alloc_page = NULL;
-	}
 }
 
 static void iwl_pcie_rx_move_to_allocator(struct iwl_rxq *rxq,
-- 
2.34.1

