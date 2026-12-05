Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499145;
	b=JXKX3yKHbeXbihx/arCQQTFGhs5ioYZZcfNJodrXHt8vA/hjUfWzvQBk1wglBfH8Nook
	 sE04Yjs5+V+yUmQ9ageNe5bSdGzVSNKF6yQVPouUqvbNvu2Kz3uDjG00f+1SpoBcoLQMq
	 HS1cd+u/Und7efLrXS0gyVycc8dngx2/bTdgd4GSwhSg3r7KCU6NPPZl0Gl5dOe4QNDhP
	 QuNTb5dkHhpusjVq+PLHXQwICT8K6NxeetzmhCxwzC450VV2Ds79663SokjCLgKKmUfsi
	 47mN0SZqLqS5/QETYFOrfC7bo3mftUGHoGKCAYrkITUMDr9izkUCld15ugtbvUH4BMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499145;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=eR50TeT6A9GvVV+5QKhlj7caaFsVfsGaaHqkY6E8b2Y=;
	b=EzrbCdgOFJ+mN1gs0h2lxxoYCbMpMQuDOU3c3zhanRQdNJ/tHXPGiiRBtcii2/lcxJuP
	 UOVtluTH2alVfBevAivqur13lufJLFOL41ITV8uaegX2SE+D5y//CWaTE//yzsl+21LOF
	 ilqbxxaXZ627wWZpHxF0lJ7rY8mXpeKYCb/wq642TPscWYNZDHqHD7FGSjXeb76YcGXOg
	 qv0jBlLd/GmjmCnR7YRRjyGOvyoiKw1aPZiBtDyMNOMKeepxdUkxixSiC0O4AXngtwgjh
	 BMkA95z3uA6Fd+BZIlcUOe6bTyGh79P1NgFdgsyyKKibW+75vTu/ptkKf4lZrbwWvvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L+xOf5p9;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572DD606A335
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572DD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L+xOf5p9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499146; x=1828035146;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eR50TeT6A9GvVV+5QKhlj7caaFsVfsGaaHqkY6E8b2Y=;
  b=L+xOf5p9GtvyjQdF7fQGBTArd/q0mFDhl7ra1io4ge/qKl30v6bYZYlf
   KbI/9hZJxKBF/SUNyo6iJFRjMyFp+GKajypvqY3P6kkEzDDWf84HX57J5
   Nq+89Y8sTIJNoaK+3M1ZKuZF+oLUu9aB3WAZzAjLVKs/pX0gTXOFsguJn
   an/LvrQGVyfznrYjdLZV7TQvnTSNe7yOrtlKbQTyKdIlJft0ZD3xvDwuh
   Ow/Kf6AAYtjCNwAwK7ME6VnFjg2bQwk7a2+rMhPHf2gi/KVVrkf0biquT
   R8ny+2U3aXtfGXb3QnelVpfHG8iw3Gij1PvLVUIrR0pPC74cxACGLPoDI
   w==;
X-CSE-ConnectionGUID: +vBkplLISvuo5VvK6e++jQ==
X-CSE-MsgGUID: MNeuSQvNSZGik8qZaHJeJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466662"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466662"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:25 -0800
X-CSE-ConnectionGUID: u7+T3tVBRwKJWczGYLyBZw==
X-CSE-MsgGUID: Sdpi0MadQ76yOEGRH/JisA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904059"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:24 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 11/15] wifi: iwlwifi: fw: api: update key API
Date: Sat,  5 Dec 2026 21:33:57 +0200
Message-Id: <20261205213217.b5a80905ad52.Id929c55bb6553c2a309130c7c61d0768d4bf1d1d@changeid>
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

For SMD transition in per-AP MLD PTK mode we need to
be able to continue with the PN/replay counters of
the old key when adding the new one. Update the FW
API to the new version enabling that transfer.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/fw/api/datapath.h | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h b/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h
index 9ff3b4fd0f6c..255bf6a484b4 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h
@@ -695,6 +695,11 @@ struct iwl_scd_queue_cfg_cmd {
  * @IWL_SEC_KEY_FLAG_SPP_AMSDU: SPP A-MSDU should be used
  * @IWL_SEC_KEY_FLAG_CTRL_FRAME: key is used for CIP
  * @IWL_SEC_KEY_FLAG_ASSOC_ENC: use this key for (Re)Assoc Req/Resp encryption
+ * @IWL_SEC_KEY_FLAG_SMD_CONT_PN: (add only, version 2) continue the PN of the
+ *	existing key with the same key ID (SMD transition), in this case the
+ *	station mask must have both old and new station (but the old isn't
+ *	actually persisted), the key will be copied and the old one must be
+ *	removed later
  */
 enum iwl_sec_key_flags {
 	IWL_SEC_KEY_FLAG_CIPHER_MASK	= 0x07,
@@ -709,6 +714,7 @@ enum iwl_sec_key_flags {
 	IWL_SEC_KEY_FLAG_SPP_AMSDU	= 0x80,
 	IWL_SEC_KEY_FLAG_CTRL_FRAME	= 0x100,
 	IWL_SEC_KEY_FLAG_ASSOC_ENC	= 0x200,
+	IWL_SEC_KEY_FLAG_SMD_CONT_PN	= 0x800,
 };
 
 #define IWL_SEC_WEP_KEY_OFFSET	3
@@ -745,19 +751,19 @@ struct iwl_sec_key_cmd {
 			u8 tkip_mic_tx_key[8];
 			__le64 rx_seq;
 			__le64 tx_seq;
-		} __packed add; /* SEC_KEY_ADD_CMD_API_S_VER_1 */
+		} __packed add; /* SEC_KEY_ADD_CMD_API_S_VER_1, _VER_2 */
 		struct {
 			__le32 old_sta_mask;
 			__le32 new_sta_mask;
 			__le32 key_id;
 			__le32 key_flags;
-		} __packed modify; /* SEC_KEY_MODIFY_CMD_API_S_VER_1 */
+		} __packed modify; /* SEC_KEY_MODIFY_CMD_API_S_VER_1, _VER_2 */
 		struct {
 			__le32 sta_mask;
 			__le32 key_id;
 			__le32 key_flags;
-		} __packed remove; /* SEC_KEY_REMOVE_CMD_API_S_VER_1 */
-	} __packed u; /* SEC_KEY_OPERATION_API_U_VER_1 */
-} __packed; /* SEC_KEY_CMD_API_S_VER_1 */
+		} __packed remove; /* SEC_KEY_REMOVE_CMD_API_S_VER_1, _VER_2 */
+	} __packed u; /* SEC_KEY_OPERATION_API_U_VER_1, _VER_2 */
+} __packed; /* SEC_KEY_CMD_API_S_VER_1, _VER_2 */
 
 #endif /* __iwl_fw_api_datapath_h__ */
-- 
2.34.1

