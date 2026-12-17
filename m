Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540678;
	b=v1TjGvBHLl4u/oIaB7Fq4v0tYkPfqwv1LcYO7kzkCZUCkVx3wGc1mvFdtVpGI/mVIHDP
	 YWlG+R1quuVi0VcgNK0ngxu+qEVIPu2uO5CZvEPgdFSq+KrT2g0TnGB1OAIeMr6ApNRH1
	 Ezk4nq1PQ4fn19BtjV1ieK5/IuXJfm6mP/3Q/gM/9dyJwQ4gB9cSROpbNygcenDdvh/9S
	 DHEICxF+J/eVQx08E+24ygvw9ktF4m0g3UtP4HF9WDnpiYcxpTu5OoYeIWHlJasnH2drt
	 GSZvShRoZAi3O3NkWNmdya0ti9bLjJsaQIyMahnb9GZ1knexoj2l3z2USPXImaY6KyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540678;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=wMrGr3Dyf9PIzjhhr5B8/5GgHVuNN3+cp2vca5HVTT0=;
	b=JkKIafPjXlCC7hNIv0pNQQNOLeys4Ke1ilCv9sQ++igCarmAM+i0BkOOEZJEQgdAkCvd
	 p+leUveJemLxp4wy37UR47REybMSPGlN4ytXpyC8+feDuI2NPVlnKPkwqZFTln9AqpzJy
	 JFQop5zc4u8e4qAzbltHlfHOtowiNWOpi/WRhJV32ZberAokdrt5NlK6fJoPpOpbOWNHu
	 YDaFfMVKpM+w8VGFKrWOagzbt6OY+Epi2/mwqAPy4eWe2NtCTD+6F6jUh4eC9KaYugmr5
	 VTHfgS6hqnJVbEM9T9LtyE1YbkTGn4mCIXH/+Scrnuw/cq6fAmdLsW/HMJFyWHLy4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHS1Gf8n;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD414606A32F
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD414606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHS1Gf8n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540678; x=1829076678;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VBxTCDNs+nDGOgiN+hZYuYJbXTEaeJZk9Yc8E5w05u8=;
  b=OHS1Gf8nzJDgL0Sj4lY8nWcAWGtDsakIQUlB20YZX9ync3kPmv7TMs3W
   Ct7fObUjAQxXhB73xZ1kVWgzSu4aHfRipiIcduSJfyWZRry73JzWU/L1I
   f1+2WcRiC4Str0QahEST1zJAirKCiJXa3W8XILxi9VimBGAC9cJaVe/ZP
   N12S101nKXbHqhuYCf73ZCRrkDb4IwVpxiFnhkBfldZKEkgPHPf9pj8Aq
   baAoJRv+sywhX8kUVkkPto91pFcjvBm3AdyW9rXErqf6zPQFtJjujp54h
   Lu3xAmYTRhvxrxQlob/ghwipVgq2WeB/8GUsuueyMx/sPM/qHsljheirv
   Q==;
X-CSE-ConnectionGUID: 4n9lKPSYQhelKXUXzGz3bg==
X-CSE-MsgGUID: f6YWP3C9QAuMw9D84iEIgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813868"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813868"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:18 -0800
X-CSE-ConnectionGUID: 9e/za7hvQ5Kc1aLmN08v9Q==
X-CSE-MsgGUID: V/nUvlL1RVauQaHm8FEEbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305848"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:16 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 01/14] wifi: iwlwifi: mld: use resolved chandef for TLC link config
Date: Thu, 17 Dec 2026 22:52:53 +0200
Message-Id: <20261217225050.5688eda86c2b.I20bf388d642ad2d57c68c8822f1ff873dce4e79b@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
References: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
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

From: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>

Use chandef from PHY in TLC link configuration instead of reading
chan_ctx->def directly.

The helper resolves the effective chandef according to interface type
and context, so deriving the band and RX bandwidth from it keeps TLC
capabilities aligned with the actual operating channel. Compute
capa.bandwidth from chandef->width and limit the bandwidth
to not exceed link_sta->bandwidth.

Keep TLC capabilities aligned with the actual operating channel.
Prevent sending mismatched channel/bandwidth capabilities to
firmware and triggering a firmware assert.

Fixes: bc2f28ead224 ("wifi: iwlwifi: mld: add TLC support for NAN stations")
Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/tlc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
index af28c3bd5c90..51a2be17e393 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
@@ -616,6 +616,7 @@ static void _iwl_mld_config_tlc_link(struct iwl_mld *mld,
 {
 	struct iwl_mld_sta *mld_sta = iwl_mld_sta_from_mac80211(link_sta->sta);
 	struct ieee80211_supported_band *sband;
+	struct cfg80211_chan_def *chandef;
 	unsigned long rates_bitmap;
 	enum nl80211_band band;
 	int i;
@@ -630,7 +631,8 @@ static void _iwl_mld_config_tlc_link(struct iwl_mld *mld,
 	if (WARN_ON(!chan_ctx))
 		return;
 
-	band = chan_ctx->def.chan->band;
+	chandef = &iwl_mld_phy_from_mac80211(chan_ctx)->chandef;
+	band = chandef->chan->band;
 	sband = mld->hw->wiphy->bands[band];
 
 	/* Before we have information about a station, configure the A-MSDU RC
-- 
2.34.1

