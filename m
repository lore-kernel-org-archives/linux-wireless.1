Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240778;
	b=d+Wtebo/aytx89oURqN/olsdi4pH6DLOt5eUuBDsfvTcULm1dPWGUFOUwVKzZcz7XFcZ
	 RWRAm5ao74up3FUNrzDtovhsP8l5i7pxWqYF7wIm3geuuY7UGdoP3wPApxHm+N6EYr5Oh
	 lHhWsPFZAn1U1dcf9gtjZnuhVbtZRY4ZYYgbZM3Q1UatsC0fnb/yesZFuC5dr8QFVtV31
	 G11RXtNcH4mjL9HitC9xPwpVGQGFqP/K/qwl9Xi2ZUSW81yizHE4f0I7db42pZ9FHjxpF
	 T0JdjYQnwOJSR199+m7SqAYMLCzBt/UFr9OBQjkImLQtyhGv2Pp68ZseproPbE1m8DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240778;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=wUfA2l5mxnlidUSI/TPmYmITOlEKBlef5NqpUXPMXbs=;
	b=M39T8q4/321MyyhBwCTdWqSqN4nFdlEVEa6ot2T1AX2kUkt1LJgthMbLGNsVOdVQ5kKH
	 gQi/tPrUTqTqzGchjCZzJpXGwpXW3gzOKFNFP3jU8CVSIJnhtVSI1bk7MKhIc926s9dFu
	 HaOP5P7+0xtUZXOQtCKpyPAgYP7Z1tOVCzJonFiWxwhamLaN+uSOFzpsI7IUYShCLTvtl
	 QHub9YsHCOrMRxWz9sq/5Phm498YWUilgybLLjEZ2bea04kHvRE+NRBzcgjTDfURptx1E
	 BzGBa+rQLXwjmaB23F/JFGU3enl7hbvvrXcpnv0eJYfioGnpLhDSc/qlI3F3ny7N0ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJDPGjg2;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981F1606A6A0
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981F1606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJDPGjg2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240778; x=1827776778;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wUfA2l5mxnlidUSI/TPmYmITOlEKBlef5NqpUXPMXbs=;
  b=PJDPGjg2fmuEiR51obKeTR9IsrotOWUJ2Eoz5n2Yuq4ch59ntGNoDnGk
   K9Q8a6ebUG2AA7yQKNvj2K5a1ZCy8banbJzgMymMKN6glXje1qJzAaUUT
   85hD0IkCz3XYmRGa/tAyqgLCetHAYEVIEKhEwFA53GEb29O/AeBgDEYpl
   jUsUwf2ic4PGP3aFZUkUKlJmrQaUVYItQHpc9lOaEETBmk3Nh7RbGIx/q
   CgdSvr44+V7xI6v6R0IxeHSA5iJzgfX/rFT3mDVA3c38ZOi511jQtVASq
   bNJtWRM3S15rEJ2IvwZHhFuon611Jsx9O+0fW+mWkAeVF2I+VCrzqcsIY
   A==;
X-CSE-ConnectionGUID: LCxBjHmZS7OF0eEShG2uNw==
X-CSE-MsgGUID: ky1+HDKtS+6de8gd802teA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182868"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182868"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:15 -0800
X-CSE-ConnectionGUID: DA+kEX2HRpG2xMpMhn/r9w==
X-CSE-MsgGUID: Tq5fXBOzSmqNXQgIocLPfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396228"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:14 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH v3 iwlwifi-next 12/15] wifi: iwlwifi: don't send sync host commands from atomic context
Date: Wed,  2 Dec 2026 21:13:46 +0200
Message-Id: <20261202211131.9688faf95e8f.I608d9635a5c427a0ba9e427f609cd3529517cd5a@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
References: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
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

Some time points are reached from atomic context, e.g. FW_RSP_OR_NOTIF,
TX_FAILED, FAKE_TX, and more.
The debug commands of a time point are always sent synchronously,
which means that we sleep in atomic contexts.

The reason we didn't have issues so far is probably because we never had
to send hcmds in those timepoints.

Simply send the hcmd asynchrounously.

Assisted-by: LLM
Fixes: 3ed34fbf9d3b ("iwlwifi: dbg_ini: support FW response/notification region type")
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
index a64f958bbe5f..6636c21f3704 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
@@ -881,6 +881,7 @@ static void iwl_dbg_tlv_send_hcmds(struct iwl_fw_runtime *fwrt,
 		u16 hcmd_len = le32_to_cpu(node->tlv.length) - sizeof(*hcmd);
 		struct iwl_host_cmd cmd = {
 			.id = WIDE_ID(hcmd_data->group, hcmd_data->id),
+			.flags = CMD_ASYNC,
 			.len = { hcmd_len, },
 			.data = { hcmd_data->data, },
 		};
-- 
2.34.1

