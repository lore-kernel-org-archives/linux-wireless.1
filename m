Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862547;
	b=DCOA1uv7a4AJ3/69cVrnG/YyoPq0tKMu+rKgGBdVW1T8FNc64kFX+rOc9W4RHlHu1+Lb
	 N7djySda5fryhdwoR34cXMK4VuwtG5iKh9WG4EvVQ199ceC3Ivuq/9T76qKm6QaAgI5hR
	 tyJN656hb6v6KMMQWtRQMeIiQAFIB1Aag7m/C0aS5YbnADvf0MDYxSLSBMWr1IrT3pa/f
	 LY9q8mQOqWtX3f2py8CGk8jFqSH0kRj9aZ9w/CMd9f72vnzhTkRp3054By3l1l7sDFRJ5
	 ADQb9/VqIBbyf/hEf3nvZI54T/js4pRjlmfIEYbl3+lHz6tgd0idJd1JEzmIhnH075w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862547;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oHxbbptGeTomqi0rB4ktVFsLol5EJbbUAcagQm1aMIk=;
	b=DrO1q2C0jyaLAr1sX/bYlxs53lKp8OPfx7uFxYDT+2Il1xmmjELhzTv8PywsQgi3zZDE
	 F/R0SQ+d6dFrFZfwP8+8RKIiwVvL9uX1f2R+hjXDNJfzgKXkjdG/cOmLapB1eUGkgGemH
	 cibFpD3CmQXcqp8/xgj1doKNEXqhZP5QeJZ1yfw7SZRPMvBxke4+2uFPKvPRi6Pm51eZU
	 PiF8h8wtwI/S6KFM/b0ODqYwRLpWmXosvdBGI2EYhukIcG+sjpPRwt2CclQ8Q447wyX41
	 NYdfquGBmeLlDOv8oMYoVDGunI2kotCwkzhGan+Ph/usplqRCTdzhSaLx/jW574r8pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kH/Qngcl";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65085606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 14:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65085606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kH/Qngcl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797862548; x=1829398548;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=B5ZxJKsEIKU3V/eQkDdshfRDiJZqXcT4GiU4kmySG6k=;
  b=kH/QngclIyN2FvuRq9hmYlmtBPZS3P5XEqqfNise2hFli3iA1EOreXNu
   kqDB8fofEnO+mOijHcs3lwUOOR8EHUrlwe2yaLBOqiDWRk0AHgMVSIJga
   BEZSva/2cqrYN9pN8sX4CxhWHAo4E+Abx7p/PJYq48SaW0/njhmoTUgGE
   N7EIII5WJfmnd9d9aHBOAKSs0hzxoWJ97TyHY7nLAMBq7ITerBt5+N+Xd
   5IXdTf8GfOJpboSIqPSPV0/dcVRw8vu/Sap85XWGVSJvoZaJx8rvNCCV7
   Ta/k7+tioAy73j/c8vw210yDLjViJx8if5g7FPNbiBah4cKlt3a+pmCz8
   g==;
X-CSE-ConnectionGUID: MdE9A5QPR8qqMkKXP5F9QQ==
X-CSE-MsgGUID: AsaNy+QeT+2qxSclZJejQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="962083"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="962083"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:15:47 -0800
X-CSE-ConnectionGUID: uNI0wBnGSpyf1gH3rhGMrQ==
X-CSE-MsgGUID: fSIbjcAzQii5ILG/7sXb6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18905254"
Received: from weis0041.iil.intel.com ([10.12.217.187])
  by orviesa007.jf.intel.com with ESMTP; 21 Dec 2026 06:15:45 -0800
From: Ilan Peer <ilan.peer@intel.com>
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	Ilan Peer <ilan.peer@intel.com>
Subject: [PATCH v2 1/2] wifi: cfg80211: allow auth data and EPP peer with FT authentication
Date: Mon, 21 Dec 2026 16:13:27 +0200
Message-ID: <20261221141328.1316558-1-ilan.peer@intel.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Allow NL80211_ATTR_AUTH_DATA with FT authentication. The first FT
message with the PQC AKM carries the PQC Parameter element, which is an
Extended Length element and is therefore rejected in NL80211_ATTR_IE.

In addition, allow NL80211_ATTR_EPP_PEER with FT authentication to
indicate that the reassociation following it is encrypted, i.e., both
the FTO and the FTR support association frame encryption. This
requires the driver to support NL80211_EXT_FEATURE_ASSOC_FRAME_ENCRYPTION.

Add NL80211_EXT_FEATURE_FT_AUTH_EPP, required for both attributes
with FT authentication, so user space knows they are supported.

Signed-off-by: Ilan Peer <ilan.peer@intel.com>
---
v2:
- Add NL80211_EXT_FEATURE_FT_AUTH_EPP so user space can know whether
  NL80211_ATTR_AUTH_DATA and NL80211_ATTR_EPP_PEER are supported with
  FT authentication, and require it for both. Drivers setting it must
  also set NL80211_EXT_FEATURE_ASSOC_FRAME_ENCRYPTION.
- Validate NL80211_ATTR_EPP_PEER before the local state change check.
---
 include/net/cfg80211.h       |  3 +++
 include/uapi/linux/nl80211.h | 30 ++++++++++++++++++++++++------
 net/wireless/core.c          |  6 ++++++
 net/wireless/nl80211.c       | 18 +++++++++++++++++-
 4 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index c166f97dcf81..7ab99507724a 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -3347,6 +3347,8 @@ static inline const u8 *ieee80211_bss_get_ie(struct cfg80211_bss *bss, u8 id)
  *	given an MLD address) by the driver
  * @ap_mld_addr: AP MLD address in case of authentication request with
  *	an AP MLD, valid iff @link_id >= 0
+ * @epp_peer: the AP is an EPP peer and the (re)association following the
+ *	FT authentication is encrypted
  */
 struct cfg80211_auth_request {
 	struct cfg80211_bss *bss;
@@ -3362,6 +3364,7 @@ struct cfg80211_auth_request {
 	size_t auth_data_len;
 	s8 link_id;
 	const u8 *ap_mld_addr;
+	bool epp_peer;
 };
 
 /**
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 439a08654274..4f2e19b25169 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -2460,11 +2460,20 @@ enum nl80211_commands {
  *	excluding the Authentication algorithm number, i.e., starting at the
  *	Authentication transaction sequence number field. It is used with
  *	authentication algorithms that need special fields to be added into
- *	the frames (SAE and FILS). Currently, only the SAE cases use the
- *	initial two fields (Authentication transaction sequence number and
- *	Status code). However, those fields are included in the attribute data
- *	for all authentication algorithms to keep the attribute definition
- *	consistent.
+ *	the frames (SAE, FILS, EPPKE and IEEE 802.1X), and with FT to carry
+ *	elements that cannot be given in %NL80211_ATTR_IE (e.g., the PQC
+ *	Parameter element, which is an Extended Length element). Using it
+ *	with FT requires %NL80211_EXT_FEATURE_FT_AUTH_EPP. The elements given
+ *	in %NL80211_ATTR_IE are added after the content of this attribute, so
+ *	when used with FT, all the elements need to be given in this attribute
+ *	(in the order defined in the specification) and %NL80211_ATTR_IE
+ *	should not be used.
+ *	The Authentication transaction sequence number and Status code fields
+ *	are always present. The values given by user space are used only for
+ *	SAE, EPPKE and IEEE 802.1X. For the other algorithms these values are
+ *	ignored and the corresponding octets are set by the kernel (which uses
+ *	fixed values for the transaction sequence number and status code as
+ *	defined in the specification).
  *
  * @NL80211_ATTR_VHT_CAPABILITY: VHT Capability information element (from
  *	association request when used with NL80211_CMD_NEW_STATION)
@@ -3201,7 +3210,10 @@ enum nl80211_commands {
  *	the 1 MHz primary subchannel within that 2 MHz primary.
  *
  * @NL80211_ATTR_EPP_PEER: A flag attribute to indicate if the peer is an EPP
- *	STA. Used with %NL80211_CMD_NEW_STA and %NL80211_CMD_ADD_LINK_STA
+ *	STA. Used with %NL80211_CMD_NEW_STA and %NL80211_CMD_ADD_LINK_STA. Also
+ *	used with %NL80211_CMD_AUTHENTICATE for FT authentication to indicate
+ *	that the following reassociation is encrypted. This requires
+ *	%NL80211_EXT_FEATURE_FT_AUTH_EPP.
  *
  * @NL80211_ATTR_UHR_CAPABILITY: UHR Capability information element (from
  *	association request when used with NL80211_CMD_NEW_STATION). Can be set
@@ -7289,6 +7301,11 @@ enum nl80211_feature_flags {
  * @NL80211_EXT_FEATURE_UPDATE_BEACON: Driver supports
  *	%NL80211_CMD_UPDATE_BEACON.
  *
+ * @NL80211_EXT_FEATURE_FT_AUTH_EPP: Driver supports %NL80211_ATTR_AUTH_DATA
+ *	and %NL80211_ATTR_EPP_PEER with %NL80211_CMD_AUTHENTICATE for FT
+ *	authentication (%NL80211_AUTHTYPE_FT) in non-AP STA mode. Requires
+ *	%NL80211_EXT_FEATURE_ASSOC_FRAME_ENCRYPTION to also be set.
+ *
  * @NUM_NL80211_EXT_FEATURES: number of extended features.
  * @MAX_NL80211_EXT_FEATURES: highest extended feature index.
  */
@@ -7373,6 +7390,7 @@ enum nl80211_ext_feature_index {
 	NL80211_EXT_FEATURE_PROBE_AP,
 	NL80211_EXT_FEATURE_FAST_ROAM_OFFLOAD,
 	NL80211_EXT_FEATURE_UPDATE_BEACON,
+	NL80211_EXT_FEATURE_FT_AUTH_EPP,
 
 	/* add new features before the definition below */
 	NUM_NL80211_EXT_FEATURES,
diff --git a/net/wireless/core.c b/net/wireless/core.c
index 96cd601cf0e0..274a67560dff 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -1033,6 +1033,12 @@ int wiphy_register(struct wiphy *wiphy)
 		    (!rdev->ops->set_pmk || !rdev->ops->del_pmk)))
 		return -EINVAL;
 
+	if (WARN_ON(wiphy_ext_feature_isset(&rdev->wiphy,
+					    NL80211_EXT_FEATURE_FT_AUTH_EPP) &&
+		    !wiphy_ext_feature_isset(&rdev->wiphy,
+					     NL80211_EXT_FEATURE_ASSOC_FRAME_ENCRYPTION)))
+		return -EINVAL;
+
 	if (WARN_ON(!(rdev->wiphy.flags & WIPHY_FLAG_SUPPORTS_FW_ROAM) &&
 		    rdev->ops->update_connect_params))
 		return -EINVAL;
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index deb0ae2ca5c4..05dbdc5b93de 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -13414,12 +13414,28 @@ static int nl80211_authenticate(struct sk_buff *skb, struct genl_info *info)
 		    auth_type != NL80211_AUTHTYPE_FILS_SK_PFS &&
 		    auth_type != NL80211_AUTHTYPE_FILS_PK &&
 		    auth_type != NL80211_AUTHTYPE_EPPKE &&
-		    auth_type != NL80211_AUTHTYPE_IEEE8021X)
+		    auth_type != NL80211_AUTHTYPE_IEEE8021X &&
+		    auth_type != NL80211_AUTHTYPE_FT)
 			return -EINVAL;
+		if (auth_type == NL80211_AUTHTYPE_FT &&
+		    !wiphy_ext_feature_isset(&rdev->wiphy,
+					     NL80211_EXT_FEATURE_FT_AUTH_EPP))
+			return -EOPNOTSUPP;
 		req.auth_data = nla_data(info->attrs[NL80211_ATTR_AUTH_DATA]);
 		req.auth_data_len = nla_len(info->attrs[NL80211_ATTR_AUTH_DATA]);
 	}
 
+	if (info->attrs[NL80211_ATTR_EPP_PEER]) {
+		if (auth_type != NL80211_AUTHTYPE_FT)
+			return -EINVAL;
+
+		if (!wiphy_ext_feature_isset(&rdev->wiphy,
+					     NL80211_EXT_FEATURE_FT_AUTH_EPP))
+			return -EOPNOTSUPP;
+
+		req.epp_peer = true;
+	}
+
 	local_state_change = !!info->attrs[NL80211_ATTR_LOCAL_STATE_CHANGE];
 
 	/*
-- 
2.55.0

