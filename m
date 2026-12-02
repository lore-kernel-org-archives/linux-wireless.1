Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240773;
	b=sxBQauudBfqY+eCzGx4BEkFkQ6c2Jqb1YSd7vI3ojtSgGQ2FZe2DB81L58wTEenWUPFb
	 WxDsnaobRMq4Kj53VsHBuvjn0gkRC6WFSO+arK+L7BGzDs1wYrNJ+Vtnuhk9H8iY6E25R
	 Bs+ZtJTY88zRgwVyl9VeFMwERmber4GmRfoFNCclnYw6T6BiEisi/XNj2DjVmPA95VjqY
	 Nc2k5ENUAX/1OjX5/LWUgOUTM0+jb9f7/H/ni9AcPlugb5MpyUcLxwJ5qImkZy800qDD1
	 gmFhEzb4hZ+miysLWv2Wns8JFQz8S96R2jH47NtDC6hyKrGbsrxzNtWJIfdAqqLwyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240773;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=PF77GFZZQLgW8SSIuGTEHPXjSiEdeZ1lsERACIemzjM=;
	b=VGqtq43KeUDDUILkdLtaUuF2q4ZA1d6n2C7OEa/KmTvv9RtUU2ZzGe3EVX7tqqPax03M
	 Iv9jNnp8mNSR17GsPGnVbERbJUj9NYFyzuYxTGd/vydQMrn94yOZCDzXmBf22XTmtj1yU
	 B23669yyfxGYbYtIHkkEagN0auSBJ8Q09/8soEDizneRhC74L4Kv/SqFda5QKvrt4CvhN
	 9YxS1ORll63hRaBmwkmEbjqEqCLfYdjMuCkqPmbCR+L5OdWKPGLysitcCnwETxME1JLyG
	 kj5Y6Wbqnd/i2xp4rb7uQh8cCZTHVZBu7n572BAduR/NPNO6h7q+QS3DStMpmNswexw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=huxuatLh;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E440B606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E440B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=huxuatLh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240774; x=1827776774;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=PF77GFZZQLgW8SSIuGTEHPXjSiEdeZ1lsERACIemzjM=;
  b=huxuatLhFyfFU6EkQOTmWWbBVBWfM5v+MO07HZT+505iS2bpRbkq0rmq
   ZEZfRpTwCqOnezbyJ0Jf767PLLVU9wkPATpPTvuYtwu0hJmBoXVIqf2mF
   623LzsiursBdSkBsQUyo832DCnvUGIYFk3PllYDREmTObadWT4cIp8T13
   FRq5qPssYUuinrbqr5+F5fb4EvwM7yuu92QbgLm423ExKfPiKbqywR43U
   bcmnLJRc2C0u1h1Upunn33ETEX3SEdPIpN76Zh0hcsgZIfFP/NsgAqA5e
   sxyFiQsUrweborqfgkC1Rs5VN2q0dyf9XqUqmjZjS3ULqWwLTkj2dKtYh
   Q==;
X-CSE-ConnectionGUID: zFnynVbeTI63+GUw/OjKhQ==
X-CSE-MsgGUID: +7WV6onrQJeHplyg3SkzPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182846"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182846"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:11:59 -0800
X-CSE-ConnectionGUID: lsnCDM/oQcuF8LMcwNQLMg==
X-CSE-MsgGUID: 2/AeFYKiSG289sjjOZFiOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396178"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:11:59 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH v3 iwlwifi-next 01/15] wifi: iwlwifi: mld: handle CIP key installation
Date: Wed,  2 Dec 2026 21:13:35 +0200
Message-Id: <20261202211131.29627ac6d98f.If45c315ae6b9e1b221c2dc042ef29f9c42a34108@changeid>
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

From: Benjamin Berg <benjamin.berg@intel.com>

The CIGTK and pairwise key needs to be installed with the corresponding
flag when CIP is in use. Add the logic to set the correct flags and
install the CIGTK in station mode.

For AP mode, ignore the CIGTK installation. The firmware will never
generate frames that would need to be encrypted.

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/fw/api/datapath.h  |  2 ++
 drivers/net/wireless/intel/iwlwifi/mld/key.c      |  3 +++
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c | 15 +++++++++++++++
 3 files changed, 20 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h b/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h
index eddf13325df9..78c991719c28 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/datapath.h
@@ -676,6 +676,7 @@ struct iwl_scd_queue_cfg_cmd {
  * @IWL_SEC_KEY_FLAG_MFP: MFP is in used for this key
  * @IWL_SEC_KEY_FLAG_MCAST_KEY: this is a multicast key
  * @IWL_SEC_KEY_FLAG_SPP_AMSDU: SPP A-MSDU should be used
+ * @IWL_SEC_KEY_FLAG_CTRL_FRAME: key is used for CIP
  * @IWL_SEC_KEY_FLAG_ASSOC_ENC: use this key for (Re)Assoc Req/Resp encryption
  */
 enum iwl_sec_key_flags {
@@ -689,6 +690,7 @@ enum iwl_sec_key_flags {
 	IWL_SEC_KEY_FLAG_MFP		= 0x20,
 	IWL_SEC_KEY_FLAG_MCAST_KEY	= 0x40,
 	IWL_SEC_KEY_FLAG_SPP_AMSDU	= 0x80,
+	IWL_SEC_KEY_FLAG_CTRL_FRAME	= 0x100,
 	IWL_SEC_KEY_FLAG_ASSOC_ENC	= 0x200,
 };
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/key.c b/drivers/net/wireless/intel/iwlwifi/mld/key.c
index f2c87f830ba3..74b483783de8 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/key.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/key.c
@@ -19,6 +19,9 @@ static u32 iwl_mld_get_key_flags(struct iwl_mld *mld,
 	if (!pairwise)
 		flags |= IWL_SEC_KEY_FLAG_MCAST_KEY;
 
+	if (key->flags & IEEE80211_KEY_FLAG_CIP)
+		flags |= IWL_SEC_KEY_FLAG_CTRL_FRAME;
+
 	switch (key->cipher) {
 	case WLAN_CIPHER_SUITE_TKIP:
 		flags |= IWL_SEC_KEY_FLAG_CIPHER_TKIP;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index 898e376e2979..a7530e01f8c0 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -2211,6 +2211,21 @@ static int iwl_mld_set_key_add(struct iwl_mld *mld,
 	/* Will be set to 0 if added successfully */
 	key->hw_key_idx = STA_KEY_IDX_INVALID;
 
+	/*
+	 * In AP mode (i.e. when there is no STA and the key is used for TX),
+	 * simply do not install CIGTK but claim we did. Currently the FW will
+	 * never generate frames that would be protected with the CIGTK, so the
+	 * key does not need to be installed. However, these keys require HW
+	 * crypto so we must return success to mac80211.
+	 *
+	 * Note that if we start to install it, we will also need to update the
+	 * bcast/mcast stations to set the correct CIP MIC delays when stations
+	 * join/leave.
+	 */
+	if (!sta && !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE) &&
+	    (key->flags & IEEE80211_KEY_FLAG_CIP))
+		return 0;
+
 	switch (key->cipher) {
 	case WLAN_CIPHER_SUITE_WEP40:
 	case WLAN_CIPHER_SUITE_WEP104:
-- 
2.34.1

