Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499144;
	b=OGt5GqE9qofN2cspfyAjEmwTH7HdrGGQAx+Pk3nfMyDOrbmW+xQqNqgjPOmE1BPWTzqP
	 6CHXApvNhQSColzFzjcLTCajsaqo8OqslTBAtqFbUnsVRVtAYE7LdFV05rbmXq1rIy0qo
	 7ByALl6G+wFWcz2LOSfDSoBMciLiywOEahPLze6OcITOdzInnsJKJ3W9Z6TaFfF+8UoSH
	 TM90mBMoWHxniz0WBbBj3xUvnUzQp/xTbrkOJYpsbCWoR6S0qVSRuucaY8W1RNlVPkFJ9
	 5L1umujyTMPfVtYySWXOPw7PHqKBaGZEqMFLfI5W96qltL/yjo674I4gcIbzBegHsnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499144;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=L67A5zx49j7EXUyVEO9fjFDSXlkykMSPFIe8hQSB9GQ=;
	b=HDElFZcggPQJzd4PJ8nvuRdCF6kXxNfP/GOjJolMqh/SS3z2oQIDvuFbQQf1lLWdcwm4
	 AtGf9d0I4+6Xv6h59DBBVQUIi1MtOwwmhvUL3RNjIUdSvpBec2Qx6FhQeSRI+TtRnJYKM
	 CajooWzosOXsnbEZsFMYqsNmJ8yucZU48aO5LgXt7xZ7DGy7lnxKg1AkCB8azl9jg6dUd
	 huOKIrWNnEBLEIIqveHtcxn1+ugiJIbPo5S3jjTmuCfsMB5Hmze3g1zy8gX+94BCS719A
	 tFyn4lnRgc1EHZt/JaZqpLnzG3xDtipROGRj2ao5AnfM9EQELn0KUpQVzLLImjWHnVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YtMNz+Bd;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0857D606A330
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0857D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YtMNz+Bd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499144; x=1828035144;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=L67A5zx49j7EXUyVEO9fjFDSXlkykMSPFIe8hQSB9GQ=;
  b=YtMNz+BdrnNwrpTij7GfwHF/xwcfmKGQXoI86jtdaGzsKzEbPdM3+p9D
   OwRKmjv7nhUldzJcr1ivsuGgFqNMsA9X8JKJEMTNE1EgmvKe+r6F5RWdd
   VnSR7pHNXRTlOd7s5byBzLSEzeslF9QGGQnfYo5J1y//q/se39cmjKw0+
   DUG2vI9Of3xpG0ik6bakqMoXTaqu3DKwn0BRf4Pb16NJ9n2yUAqmxYuZ6
   b3UuhMt1zgStr6WY8fLT1vLnj96LuOAeNEZ33C6/WWPUJ2NFbXZO/eoro
   pdA/jmH4dOC8G7uCsMJM7zUE9AF4uXjktM+YcCEERFQ1cJKbmHIFXV1f3
   g==;
X-CSE-ConnectionGUID: kLNw16vCStKjtJwglZHiLA==
X-CSE-MsgGUID: SScc3gafT5KFWVKqAuUYsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466660"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466660"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:24 -0800
X-CSE-ConnectionGUID: bcEiqmioRpOJrzJmOfO/ag==
X-CSE-MsgGUID: O+vlrs7PSyefwIUMc13qYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904056"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:22 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 10/15] wifi: iwlwifi: fw: api: update BAID modify API
Date: Sat,  5 Dec 2026 21:33:56 +0200
Message-Id: <20261205213217.0aabaacb0426.I74e22d04181c3dbe9dfc4a89c839bf42bb061de5@changeid>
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

Update the firmware API for the BAID modify command to
the latest version, in preparation for SMD Transition.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/fw/api/datapath.h  | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h b/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h
index 78c991719c28..9ff3b4fd0f6c 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h
@@ -533,20 +533,37 @@ struct iwl_rx_baid_cfg_cmd_modify_v2 {
 	__le32 tid;
 } __packed; /* RX_BAID_ALLOCATION_MODIFY_CMD_API_S_VER_2 */
 
+/**
+ * enum iwl_rx_baid_modify_flags - BAID modification flags
+ * @IWL_RX_BAID_MODIFY_RESET_SN: reset SN/NSSN to zero on this BA session,
+ *	after flushing as with %IWL_RX_BAID_MODIFY_FLUSH_REORDER, and send
+ *	another %BAR_FRAME_RELEASE notification with NSSN 0 so the (empty)
+ *	reorder buffers restart at zero as well
+ * @IWL_RX_BAID_MODIFY_FLUSH_REORDER: flush reorder buffer (fill all holes)
+ *	and send %BAR_FRAME_RELEASE notification with the new NSSN to the host
+ * @IWL_RX_BAID_MODIFY_BA_WIN_SIZE: update BA window size, only together
+ *	with %IWL_RX_BAID_MODIFY_RESET_SN or %IWL_RX_BAID_MODIFY_FLUSH_REORDER
+ */
+enum iwl_rx_baid_modify_flags {
+	IWL_RX_BAID_MODIFY_RESET_SN		= BIT(0),
+	IWL_RX_BAID_MODIFY_FLUSH_REORDER	= BIT(1),
+	IWL_RX_BAID_MODIFY_BA_WIN_SIZE		= BIT(2),
+};
+
 /**
  * struct iwl_rx_baid_cfg_cmd_modify - BAID modification data
  * @old_sta_id_mask: old station ID mask
  * @new_sta_id_mask: new station ID mask
  * @tid: TID of the BAID
- * @reserved: reserved
+ * @flags: flags, see &enum iwl_rx_baid_modify_flags
  * @win_size: RX BA session window size to apply to the modified BAID,
- *	0 means keep the current one
+ *	when %IWL_RX_BAID_MODIFY_BA_WIN_SIZE is set
  */
 struct iwl_rx_baid_cfg_cmd_modify {
 	__le32 old_sta_id_mask;
 	__le32 new_sta_id_mask;
 	u8 tid;
-	u8 reserved;
+	u8 flags;
 	__le16 win_size;
 } __packed; /* RX_BAID_ALLOCATION_MODIFY_CMD_API_S_VER_3 */
 
-- 
2.34.1

