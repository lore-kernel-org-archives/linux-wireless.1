Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917375;
	b=PM1nYvAQCjJd8ddf5NN7YLBVYKQ5MGHXeoq2NRasgeHTZz8rUnfsDzSiRbPsx/r71vIf
	 N6RnFQUkRr7hW/6mc1G90jlvmLNeVfLd8ZaasB+qm/+XEj1H2ER2GhTc9+Hx5LflTijwQ
	 8LaY5Q6WYReYdjNOgEKfRf4YS8kWWIYqzcAi4kZXPSV9Bun2M4bAFGv/o5nP0dYUabDAB
	 SFUaHiQBHyx9wDpoqf6FpaC8k/mkzqnF5UfrBtHVta/I5u4Kw/47/V2WJ5B8ordLXhEhs
	 T6k0BTADVVYM9dsRyhkKGB5qCz0AulQb5ka9apFHRMh+WKacnpbD9llWvRuq2s9uEFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917375;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=4EYU1/MYzRfJy6Io9j3E9UKcAamWG7Pq8ycXrFi5Tk8=;
	b=tWZGfvRTy7jFccwc57yKaY/KuDLH2jUnrPwkq1o5cz1Uu7+/3fGJtpzQ1WNU1BT86xR2
	 wpkX3zuVXvbtUfcLdQXsmbnElegHSvsVBtwnOsvojqp/052EqflfJsKoARMX7mYh4MDy6
	 YFxQCJ+GTidx3AOLrApVpMn7tnJiXyqzFqE+xwHDakPIjiGEhAplWHZNUIEyhF0HZvbhd
	 TyPy1PJg9+ihLxyilX4UqAl4QUP8k9VYCP4NYTIoqMSYFjs7lR2TI8hncXD0+6CFTtEVw
	 EDrdKDpeBI11dbNamEK4+Pyyi6L4pKpgHRnN0KCc8ExNwBZUfbO4vucrP9ZGiuK76cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m22yeGz1;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88CF606A33A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88CF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m22yeGz1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917374; x=1828453374;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4EYU1/MYzRfJy6Io9j3E9UKcAamWG7Pq8ycXrFi5Tk8=;
  b=m22yeGz1aldKAFyabX+14xx2iiUabj/O1aEP7CuK8+ZmRnneTZouSdIJ
   vAOMRZe3M8lhL/dhAepva69KT5DMNsnGbKqOWQyfsA9W8X9COPIZ9XV1Z
   fewTB0fwtQZiH7b43behT9ZsXWMgslG+t/0ryupIcO8Apin1fYToNFlrX
   yggN9UD3BPj+/o7zxvTYHLftuiKvVeMxroytW2TXt0h9nFqRBdlgQBNpE
   p2b+pLVbPd+Nc1ZiCO0OB8JZWlD6N/V72pBgDx3ZoIfYZ4nMciOgu8mJb
   04jF4wl9i+w+buBB7+tKNUV3XqOF9QJ97ALY7da6FPcRnWToKexFDw/iN
   A==;
X-CSE-ConnectionGUID: v7lLfRhaQp+8qB6WIvZ4Qw==
X-CSE-MsgGUID: TMZyLPuKQpuZRwOEuyQOlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831623"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831623"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:54 -0800
X-CSE-ConnectionGUID: HG6nHB75Qp6kXfkQCUzRJw==
X-CSE-MsgGUID: 7yC5dNZvQyuS1/sgaBWtHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097490"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:53 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 13/15] wifi: iwlwifi: mld: return early before allocating the TX command
Date: Thu, 10 Dec 2026 17:44:24 +0200
Message-Id: <20261210154426.1262116-2-miriam.rachel.korenblit@intel.com>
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

If IWL_MLD_NON_TRANSMITTING_AP is true, we leak the allocated tx
command.
For now IWL_MLD_NON_TRANSMITTING_AP is always false, so it is ok.
Just prepare if it will change in the future.

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/tx.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.c b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
index 32df7f7228c2..636ba1afb991 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
@@ -944,10 +944,6 @@ static int iwl_mld_tx_mpdu(struct iwl_mld *mld, struct sk_buff *skb,
 	if (unlikely(ieee80211_is_any_nullfunc(hdr->frame_control)))
 		return -EINVAL;
 
-	dev_tx_cmd = iwl_trans_alloc_tx_cmd(mld->trans);
-	if (unlikely(!dev_tx_cmd))
-		return -ENOMEM;
-
 	if (unlikely(ieee80211_is_probe_resp(hdr->frame_control))) {
 		if (IWL_MLD_NON_TRANSMITTING_AP)
 			return -EINVAL;
@@ -955,6 +951,10 @@ static int iwl_mld_tx_mpdu(struct iwl_mld *mld, struct sk_buff *skb,
 		iwl_mld_probe_resp_set_noa(mld, skb);
 	}
 
+	dev_tx_cmd = iwl_trans_alloc_tx_cmd(mld->trans);
+	if (unlikely(!dev_tx_cmd))
+		return -ENOMEM;
+
 	iwl_mld_fill_tx_cmd(mld, skb, dev_tx_cmd, sta);
 
 	if (ieee80211_is_data(hdr->frame_control)) {
-- 
2.34.1

