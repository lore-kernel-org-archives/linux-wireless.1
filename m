Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499139;
	b=m0/RHQVn1GM+qjSOpRRNW3hKeJ75mFSQ9M0DnzFv348mqYBOutY7Hqoj5nlRele+POEC
	 edpUaBjb0HpBtO/AD6CWsDcl9NKagZ3u+pv369vzQRy+7zsdFO9p4K+5189MxOeOrctWJ
	 5P/YkenUgvfJ9FjiA5Kh3ce6Af3Ld5cMyBAYUkWxctXtcuAM3YR4P3e+MXuhRSnCmDiEB
	 64/x+cSeltd3ltfwZ3oZpwZjko7Ax1Xzn25sb7WYWHSEHO1FDghMELwHW7q2PZWWSeJ7J
	 8fARXJbqWG0m67LUtgEltWwGG75Kdzn7t1cLJMnPYHH4ozJCUasSJVC3ArpUH0hxLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499139;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=v+ta3zG3VrmOZQGlc/yFTa1MkvIkRhhX8jME2t3bltc=;
	b=s2577N5WoZjfiwQwFqM+7ZKloDi6NZ6g+3d8nxYcLTzk+pKRhjs/6FbsN8PlzsZH8YU3
	 vWU5Xgt3Wv6eqbQSgiRRBQJ+Dq29RiQQ9+9jmPev3WMMjGmGGvmTf3sUgQLyWv43HcYw1
	 F1/I3mLTDvHUEDfCfw23HSkeT0vM7HxI0exlbXWoC78VoxNJ4ex659twm2+srQGGZyKG3
	 LE+U9U5SVAWofmWZCBKNWgPNWntaSC5844gl47XCn0+Dz5ld7GXmp64Uejb/ER8999feo
	 jlOLY453wuRVhTYC+Wbf2D+gEjlrt+9h7EbmAVIIvCsD8pfGn7XaVjHLoGLCdGdckEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="giu/phpT";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A95606A333
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A95606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=giu/phpT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499139; x=1828035139;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=v+ta3zG3VrmOZQGlc/yFTa1MkvIkRhhX8jME2t3bltc=;
  b=giu/phpTMlLgAiCI0MzEZJ++vXscOf/1J45eK2o1aXRE5xMNPiO/C0he
   hLXuBahAERSkxsNfwA6OhoI7jSanBQjl342JJDqPvvfOFopMqV83qXw7h
   8s7Mp8q0hrrrbZB2BkvQHwHfap6G1rIMbUdLuYGJRFzEt8ya1V70RiAKN
   rJPO8HMeuS0Nfp5S2zHPJNmKsiJy1BSxlbA1SIPDDVa5++4iFniARh8UX
   Rd0MLGJMvU490KxpU5384OydJcZV3IoWL5fCJi2ybvqqXt/gOyF0zjAXW
   4RDAFsEBiPVN38enw/0F2au7m+jkQndBQ83JqHAcjD1YHjEqoy5/5/bOH
   Q==;
X-CSE-ConnectionGUID: iFjrmZypSqus/S7ePMknNA==
X-CSE-MsgGUID: M+Dc+LA0SqiJcMLTXqS3kw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466655"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466655"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:19 -0800
X-CSE-ConnectionGUID: JO/NPg6xSCaHdPb5yMYvhA==
X-CSE-MsgGUID: 9spqUNvxRau0fbysvvSUJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904030"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:17 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 06/15] wifi: iwlwifi: fw: poll the right LMAC when dumping PHY prph
Date: Sat,  5 Dec 2026 21:33:52 +0200
Message-Id: <20261205213217.1b32424e78c5.I1bec426cc548412b03e95ac9f40c488e29d0d776@changeid>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

When dumping the PHY periphery registers, we check the status register
before reading the actual value. This status register is duplicated for
each LMAC. If we use LMAC1's copy of it while reading PHY prph from
LMAC2 we will get an error value and we won't get the actual data for
LMAC2.

Also make sure we properly check against error values since we also
need to match for 0xA5A5A5A1 as an error value.

Poll the status register of the LMAC being dumped, and abort the PHY
dump on any HW error value.

Fixes: 7a7cb2eb5459 ("wifi: iwlwifi: phy periph read - flow modification")
Assisted-by: LLM
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/dbg.c   | 7 ++++---
 drivers/net/wireless/intel/iwlwifi/iwl-prph.h | 1 -
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
index 95103b9fb649..513ad2aa888f 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/dbg.c
@@ -147,6 +147,7 @@ static int iwl_dump_ini_prph_phy_iter_common(struct iwl_fw_runtime *fwrt,
 	__le32 *val = range->data;
 	u32 indirect_wr_addr = WMAL_INDRCT_RD_CMD1;
 	u32 indirect_rd_addr = WMAL_MRSPF_1;
+	u32 stts_addr = WMAL_MRSPF_STTS;
 	u32 prph_val;
 	u32 dphy_state;
 	u32 dphy_addr;
@@ -161,6 +162,7 @@ static int iwl_dump_ini_prph_phy_iter_common(struct iwl_fw_runtime *fwrt,
 
 	indirect_wr_addr += le32_to_cpu(offset);
 	indirect_rd_addr += le32_to_cpu(offset);
+	stts_addr += le32_to_cpu(offset);
 
 	dphy_addr = (offset) ? WFPM_LMAC2_PS_CTL_RW : WFPM_LMAC1_PS_CTL_RW;
 	dphy_state = iwl_trans_read_umac_prph_no_grab(fwrt->trans, dphy_addr);
@@ -182,10 +184,9 @@ static int iwl_dump_ini_prph_phy_iter_common(struct iwl_fw_runtime *fwrt,
 		    fwrt->trans->info.hw_rf_id != IWL_CFG_RF_TYPE_HR2) {
 			udelay(2);
 			prph_stts = iwl_trans_read_prph_no_grab(fwrt->trans,
-								WMAL_MRSPF_STTS);
+								stts_addr);
 
-			/* Abort dump if status is 0xA5A5A5A2 or FIFO1 empty */
-			if (prph_stts == WMAL_TIMEOUT_VAL ||
+			if (iwl_trans_is_hw_error_value(prph_stts) ||
 			    !WMAL_MRSPF_STTS_IS_FIFO1_NOT_EMPTY(prph_stts))
 				break;
 		}
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-prph.h b/drivers/net/wireless/intel/iwlwifi/iwl-prph.h
index 50acfe0d4f79..66d23bcbda4d 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-prph.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-prph.h
@@ -523,7 +523,6 @@ enum {
 #define WMAL_MRSPF_STTS 0xADFC24
 #define WMAL_MRSPF_STTS_FIFO1_NOT_EMPTY_POS 15
 #define WMAL_MRSPF_STTS_FIFO1_NOT_EMPTY_MSK 0x8000
-#define WMAL_TIMEOUT_VAL 0xA5A5A5A2
 #define WMAL_MRSPF_STTS_IS_FIFO1_NOT_EMPTY(val) \
 	(((val) >> (WMAL_MRSPF_STTS_FIFO1_NOT_EMPTY_POS)) & \
 	 ((WMAL_MRSPF_STTS_FIFO1_NOT_EMPTY_MSK) >> \
-- 
2.34.1

