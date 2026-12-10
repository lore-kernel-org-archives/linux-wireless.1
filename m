Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917374;
	b=ZIrAdpz+8dbTGwcd6neKrFG4YIcC1xH52+F+cLfED0DoRAqN2a4SHTRekJdHbNouBGso
	 3oj/PMw7K3J9mx2A/8c18QPsSxtR2NjggC17CqPgSO/R0CPox4pXheXY8imAWfcaLF6ps
	 KMDUzYBxyK0qkffpzAGaBHhcC3p4BC2tDQ0pkaEotX2VCVCY7XgcWHOjXaa4aGJv47uuE
	 LJBiegCaGHRLAh5maxEpE+DxFdPjCeywINXBUF3eUT1Ao7W8cHuYClgkDGtogZt0HrWGu
	 i+p4k09vi4zFHUz/Wduy13WUn2i/Vfe39byw+4NEdN7Xu/BY+v3iFFId3vJzRdULWXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917374;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=zOomQhy5PWRF+LsFVhSH2FjJ2IjKhMpZImRCfoXruJ0=;
	b=z2H+V35ykUpTvJ5J37fIyGa+Fbjy5cFucCFs27SaR3Rzza2DWWscrWOoN2Ce3NiRRPs5
	 pffo3w80ruLutZFSLgXJLhc0fF3kLLWUOVLnU9ip1e0t0guFg6qkDSFWQh2AuNynCi4ma
	 dCtvtgfbk+XY/lcGyUHoZopYtXICsvzZKlLTAzFhIzImrxhSWnLaRN1i01IHjUUBXx9He
	 NWHMIZ3O4TGxiYiWZqS9rWqxm/XYdvWoYgdq/caTjLlGvbP+VSUxokLS8DNAfM+OkyN3y
	 q9YaN1xytDQHPn4/k9ccIvboft+QW9nW+FYD1m24Xws0vFtn6l7fKSuWSsX1XoKzcsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LxVw2hWj;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D51606A32F
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D51606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LxVw2hWj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917374; x=1828453374;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zOomQhy5PWRF+LsFVhSH2FjJ2IjKhMpZImRCfoXruJ0=;
  b=LxVw2hWjD4xdnCPgF6Syv0hnzMkcq465mzq7/L2T6pEQDPxkTIalE/8F
   wQmi2P8rpeqwigTs9SokLm3UrQCmmDtBNqjrK3lon++9xl7mApt/Dlil0
   cOAvgsn3Syk15j5x/jS1OwlccijZfQbj8f//D24yLqa+kmuMtn1pqB3r4
   qZgSAgAThPmH8bJNtwyNPb4rpHGjpfJcSmfwR7WBoUc5mgNwi66bt0D0w
   twWL/JKbrz1PJh/tRgzP083EVu5gKpnhzf8tK8sRVRdYvONOMGiVFnfwE
   BsxCg+Qxp2vg3blyctenenlcmRP2zoBOe9ceTrbV5bFkjgOSnA80DM1PG
   g==;
X-CSE-ConnectionGUID: ab7ambygSqa/HgDt6f/aeA==
X-CSE-MsgGUID: NFLGJGAmRCqRrTDRNd+I0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831620"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831620"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:53 -0800
X-CSE-ConnectionGUID: uqPaBsNfTCWQth8E55xDng==
X-CSE-MsgGUID: 5tTx1zsWTcW12O2Y/XVldg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097481"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:52 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 12/15] wifi: iwlwifi: mld: fix IM radiotap polarity
Date: Thu, 10 Dec 2026 17:44:23 +0200
Message-Id: <20261210174221.77ee3203b478.I8de126b57f650a19434f8a5650c2747b0cc05319@changeid>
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

From: Johannes Berg <johannes.berg@intel.com>

In the radiotap field I just wrote "Interference Mitigation",
without saying which polarity it has. The UHR preamble has it
as 1 meaning IM is disabled, and everyone is interpreting it
that way, so align the driver to this, and we'll clarify the
radiotap spec as well.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/rx.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index 50710acda22d..d96e78a01515 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -1739,8 +1739,9 @@ static void iwl_mld_decode_uhr_non_tb(struct iwl_mld_rx_phy_data *phy_data,
 		uhr->data[7] |= LE32_DEC_ENC(phy_data->ntfy->sigs.uhr.b1,
 					     OFDM_RX_FRAME_UHR_NUM_OF_USERS,
 					     IEEE80211_RADIOTAP_UHR_DATA7_NUMBER_OF_NON_OFDMA_USERS);
-		if (!(phy_data->ntfy->sigs.uhr.b1 & cpu_to_le32(OFDM_RX_FRAME_UHR_IM_DISABLE)))
-			uhr->data[7] |= cpu_to_le32(IEEE80211_RADIOTAP_UHR_DATA7_INTERFERENCE_MITIGATION);
+		uhr->data[7] |= LE32_DEC_ENC(phy_data->ntfy->sigs.uhr.b1,
+					     OFDM_RX_FRAME_UHR_IM_DISABLE,
+					     IEEE80211_RADIOTAP_UHR_DATA7_INTERFERENCE_MITIGATION);
 	}
 
 	uhr->data[0] |= LE32_DEC_ENC(phy_data->ntfy->sigs.uhr.b1,
-- 
2.34.1

