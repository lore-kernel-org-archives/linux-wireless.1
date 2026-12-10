Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917359;
	b=VcLgff+Jds3Z10DI4b8oKrzQJYhdA1fNJkwjUr1j5zjacSc5UuWcrsvqKN656PokeMjT
	 skviC8ceYf9ZVuYwfYMjw5SHiLSo7I4byK+z8OwJ9WZE4zX1wBKQYSkastK9ah2YDiPUk
	 zC0Jw8DwZMNLmXOUS7Lda6PAfVuE2opR8vaPGcIbi8iE3UN6e/qFXSfFxORV+OzT1NyQk
	 GPN3MqqfaLfgOjMI6p2cUswUFfkznemFT+DVvC+OewN64AtixtGadaoL3+nQEPOr4nOyF
	 Nt1unnBod0KcfL32X78wsspOvdBUvBseQvGZ0HH/z767hzr+5olOiCrEbfKRBHrVDag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917359;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=H2UsgFtgQjAbwYoVltrIgpCdVLu0wVzwNMKPE6U0NoE=;
	b=DtR0bexiMCxTfrlxXa8TgkVT2QdB8XYAmZGPeOzQkPXvglg6bbqlC3tWop4yESfjH+yR
	 +5Fe5p9aoYmVhus7VHT4KBJvKoOGctqct6bPFElkIKEsdkPOOgCHrl5N4r95TcDd+5OYK
	 n7nbJywLF9b1LKVQ574Hs3Ym5TAaukkxbZAZbY3RntRmswlUGceYYVbecsJEjFL8P8Z0C
	 VKRuYQlovzC96Oqj4wZcXbooNHr8bl3K2F0r72stKf2722lmjMOqxAmbB8GpsTin+dqXL
	 s+eFDaZj1brYa/DdysitJAX896KeHvcvrYNKBD7el+wSKj/Y8TrX/Zd9Iv0AJvC1Bgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LtIXDsEC;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDB2606A334
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDB2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LtIXDsEC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917359; x=1828453359;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=H2UsgFtgQjAbwYoVltrIgpCdVLu0wVzwNMKPE6U0NoE=;
  b=LtIXDsECjrok1nKyud+c48dOSHbJ+cpkj9oc8GfKvFhqG4ZWewXLamt/
   Khx2hvgqmbcTfY8JQEsVPJ+cO+Fus72arpVNJWDdzWkDp1zzyGuemUebL
   hP7zJilmIwvyd2QwCYQ5VM/HimMqCm1AwqPEMry7WuZ/4usIBFCa4FriA
   spE8VkOBinyoHrq1cLKrAxykf8pwRuJ518NwPnl/fKrOR5Y69Y2WHEJ+L
   0Qg7DBal2j1N8EcE/lVrS9alXkXd0RXlFVATiu/kDE5MuO9uLAoSjSRHR
   4QKbZ4Z/GKcOcnxUUQ2XlJfFOuhDglzDduSjA98eTNYmvNks2n0J3wczz
   Q==;
X-CSE-ConnectionGUID: C9LPJsE3Q3mcN3ioXXj/cA==
X-CSE-MsgGUID: TxwxvCHrSuuIQ8C+Trlr5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831543"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831543"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:38 -0800
X-CSE-ConnectionGUID: jmx3kDXtRDCPkpKaA7iMtA==
X-CSE-MsgGUID: qDA9F92XTm6s6QdcadDe9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097448"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:37 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 02/15] wifi: iwlwifi: mld: always shut down RX BA session timer
Date: Thu, 10 Dec 2026 17:44:13 +0200
Message-Id: <20261210174221.64711ca28625.I1eb468ded7b99dfcbb94bb19f15cac04754e5ab2@changeid>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

iwl_mld_ampdu_rx_stop() only called timer_shutdown_sync() when
timer_pending() was true. The timer callback can re-arm itself and is
detached while running, so timer_pending() may be false while the
callback is about to call mod_timer(). The shutdown was then skipped and
the baid_data was freed by kfree_rcu() with the timer still queued,
leading to a use-after-free when it fires.

Call timer_shutdown_sync() unconditionally, as MVM does.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/agg.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/agg.c b/drivers/net/wireless/intel/iwlwifi/mld/agg.c
index ea1f02380ad4..1efe64b28fe0 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/agg.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/agg.c
@@ -637,8 +637,7 @@ int iwl_mld_ampdu_rx_stop(struct iwl_mld *mld, struct ieee80211_sta *sta,
 	if (WARN_ON(!baid_data))
 		return -EINVAL;
 
-	if (timer_pending(&baid_data->session_timer))
-		timer_shutdown_sync(&baid_data->session_timer);
+	timer_shutdown_sync(&baid_data->session_timer);
 
 	iwl_mld_free_reorder_buffer(mld, baid_data);
 
-- 
2.34.1

