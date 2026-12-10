Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917377;
	b=FGApbdPJ9mjRKcuAxUPQSXnHaHg2c7Y0bMVwd9Mg3er88LfImuJ4aNC2A5UXcFc6VdV0
	 y5ozMB9z50wGV71zESIaMvamjhA4B9pmOX65VBBkeDDejziD9Os0hQhDFqk5hhBNP/5vv
	 MVqdpxtUNsomO05DGSnYHQhwJFjCC47aEzL8f6meSRr9iXOdIl2a69z7oDE/abcpQAyFR
	 nD5wJvbzJHjYdg+TT9nlb5g4dstk3h9D52NQw2ncGPdycb5F86NqRuFjlx9EH8U/Hay4Q
	 6cNh89aHMYZwZ9RTvFhB0Urt7PSTmE5aqsk2C/gK313ymblhXq8880sWsGCitnpwE0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917377;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=LwY1OrlApn77Ug1QMbssaAIHmL36gseAIWicDpZX2wk=;
	b=XhEqCIeMKm9FcXUt/yhPmryz9Kytm87JkyD2/z2+5F0ZS+ptNp4GFbMd1tabKtN3ozg6
	 HVkwsqema1891v+ocjkwP9J+nH3snCagNzoG7rnd8WKN8PQH+1rlk5+OEcsJKY1i+2wZo
	 EvJB2j6WLeOZ32lbxxeCmFsoinHC6HqWgnsYaEXk6smTaZJXvY37FYGRWJBh1opAUP95/
	 0JE4kCX7Ixd+Dcs0DmGnvZefNtlkoDytKCkMX7RdXWsJX1oMdycdBSS5MDfCEWeK5VYKc
	 P0Wlr9+j3KTs0y60TYAQ4QQGh/73N4wHzzKdtKSB3SubskkPyKfsOe7lunP+GugY25Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cX1gQqVk;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73014606A330
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73014606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cX1gQqVk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917377; x=1828453377;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LwY1OrlApn77Ug1QMbssaAIHmL36gseAIWicDpZX2wk=;
  b=cX1gQqVkJyce2rWbf4lMD9Qy2HRBBJKGh9fsOoGCNpNJSBQNlE+1g8vu
   WdZyaJKIkpgKb628D1DlpYGABTSlBZo/gHuegoGZlG1WD3Sp35akWnI9Z
   1hcTrX/0NqW99g5+bL0lGj2MHpCCC+0nRkAEum4e7B0zEfl+Q//2KcguE
   HmC58cEADmO0it26ArAiRNfupzosTrKUWlcm6eSuPvjPMaz9MfhekR02Z
   +1rDXUQ2U1UlpGfH8y6j6njY7zEP1NN0I4ikOWp3H8C1f17nwZ8XivyNU
   afjax3fW/PmZv4On4w2hdBQLikxvZLFYsZgOKoaQnhb+d2/fwSmdAbqnD
   Q==;
X-CSE-ConnectionGUID: TDyAKadoRfyaQSHofa62Eg==
X-CSE-MsgGUID: WZG07g9bRviyFdaNfo/ufQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831638"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831638"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:57 -0800
X-CSE-ConnectionGUID: S4fEjoTmQbaoYiyMpMkftg==
X-CSE-MsgGUID: 23DunXPJTE2k7PUdbEV6mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097518"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:56 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Daniel Gabay <daniel.gabay@intel.com>
Subject: [PATCH iwlwifi-next 15/15] wifi: iwlwifi: mld: enable NL80211_EXT_FEATURE_SECURE_NAN
Date: Thu, 10 Dec 2026 17:44:26 +0200
Message-Id: <20261210174221.f50c2530ece2.Iaa7048a8ec6febaf97e27f315f8893b826fa8a92@changeid>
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

From: Daniel Gabay <daniel.gabay@intel.com>

Secure NAN is fully implemented now, enable it.

Signed-off-by: Daniel Gabay <daniel.gabay@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index b83f2d464f38..2bd1d4d56344 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -273,6 +273,8 @@ static void iwl_mld_hw_set_nan(struct iwl_mld *mld)
 	hw->wiphy->interface_modes |= BIT(NL80211_IFTYPE_NAN);
 	hw->wiphy->interface_modes |= BIT(NL80211_IFTYPE_NAN_DATA);
 
+	wiphy_ext_feature_set(hw->wiphy, NL80211_EXT_FEATURE_SECURE_NAN);
+
 	hw->wiphy->nan_supported_bands = BIT(NL80211_BAND_2GHZ);
 	if (mld->nvm_data->bands[NL80211_BAND_5GHZ].n_channels)
 		hw->wiphy->nan_supported_bands |=
-- 
2.34.1

