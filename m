Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240777;
	b=fyPEBMrFdbKPX+vHoTzAEQC2WTFUhChu9lgZrXTCiaox21yQtyKsM0K4j8iH+NiSRxvG
	 5PWwSymcZjD6acNAJ8O743NKNISx/3Gxv8owL5rzNYEgzA3vH2ZacSJ3PD+MrKtgwmrrS
	 M35pcZ//BvlGfEh0xW+iVVqWXfq/j0LFfmY7IGlMifUYEdhSiS+WMBYjdXyA9OB8nrtZB
	 TCpX0jdVDcewRS/GSk1hHG8c0Kw9J+cOWHV6UJGHe8/JZnZ74Y0SOonFEnMTbafzCMSjz
	 eR1C2PPm803Y6sCkCmrhAf8dAJT/M2UphEJgEvWM56zRJHS2Q8AhZPUQKM7GIZtkJbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240777;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=qEXrrBHW/QIPJkf1gZUlYDHhj9XATRYqIOf2wCj343U=;
	b=bmhzj650fiLCbZhysYp+h1S15B2w11S8qsQLpx9Gvx4xkn/1JPDZd3EKTceq5YWMQXw8
	 TwD0wc83FytbiRZwZGGAaT+O+pi061/nHIVdfpg2yDHTrQ7glweYBA411K/ZR9p7QVGtV
	 yRMZYOJJk8PHLM7xkBO8toCfzB2G4SeeFpj/JuHXVgYuFj2udV7LPxIM/Qahvn+ICg3Kf
	 Ef484xxSmbMr2Z2vQpNNVfSoccqvfm3Oy08+QAuSNHJ+NsCcnfqGMZNVgN80dc893UfGm
	 cPJj4hIorlGoKWAU40UBUkUPe8YLjZ7uYDwzO9AQO8sSfM1LkeIVy3jJP22mRWvvgiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CU2Oxiyj;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3741606A698
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3741606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CU2Oxiyj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240777; x=1827776777;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qEXrrBHW/QIPJkf1gZUlYDHhj9XATRYqIOf2wCj343U=;
  b=CU2Oxiyjgoy1wGIs1l68IKuzPA4met1fts6cIvG/MHyBzbWu5f6gNEfk
   eD9Jp3YtYtAJWYn9kbr5aZ01iikQbQXPvZ53naYD2pd6RwosO9BYTMPcI
   cRgtjBk2vXRzYP5KoRXh8Vwvr+1wfK/SCi124ZgrcymtxPcZmTjhpL7q7
   go4FF6dhODWar+NUkPhZ1ZbNR+r1mDKJjfhxs4WDm54WrMI0AVmQEi+xT
   eJ0tlwLvPPPBewB8QQiAuHAj3GBUY3SgbHLTqxxiU8JHQgtZKb3IMpWtQ
   71agxkHdXsrZr3bjNHfTqH3R+kr8n4dgrntkNG6JnTBRJZXn2QJcM7Bu4
   A==;
X-CSE-ConnectionGUID: jkgYpXf4RaSq/hXDPVOV/A==
X-CSE-MsgGUID: Q/8SXMm+SgKefUnmGzaBCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182870"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182870"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:16 -0800
X-CSE-ConnectionGUID: sViXsM0TRo2qS5BFphotIQ==
X-CSE-MsgGUID: ozWeghs5TESLcKiYlJzgIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396231"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:16 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH v3 iwlwifi-next 13/15] wifi: iwlwifi: mld: PHC: don't read GP2 under the PTP spinlock
Date: Wed,  2 Dec 2026 21:13:47 +0200
Message-Id: <20261202211131.a8827a64d352.Ie50cd66612aed30efab9144c9694119ac150c985@changeid>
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

iwl_mld_ptp_work() reads the GP2 register while holding data->lock.
The lock only protects the software wraparound state, not the register
read. gettime() and adjfine() already read GP2 first and only then take
the lock; a read that races with a newer update is caught by
iwl_mld_ptp_update_new_read() and dropped as an old read.

Read the GP2 outside the lock.

Assisted-by: LLM
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/ptp.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/ptp.c b/drivers/net/wireless/intel/iwlwifi/mld/ptp.c
index 9f7d17dbdee1..eafc261c15bb 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/ptp.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/ptp.c
@@ -173,11 +173,13 @@ static void iwl_mld_ptp_work(struct work_struct *wk)
 	struct ptp_data *data = &mld->ptp_data;
 	u32 gp2;
 
-	spin_lock_bh(&data->lock);
-	if (!iwl_mld_get_systime(mld, &gp2))
-		iwl_mld_ptp_update_new_read(mld, gp2);
-	else
+	if (iwl_mld_get_systime(mld, &gp2)) {
 		IWL_DEBUG_PTP(mld, "PTP work: failed to read GP2\n");
+		return;
+	}
+
+	spin_lock_bh(&data->lock);
+	iwl_mld_ptp_update_new_read(mld, gp2);
 	spin_unlock_bh(&data->lock);
 }
 
-- 
2.34.1

