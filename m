Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240775;
	b=30535tBhXnqNEzIBq12FRIzitIiCEvpQSdA8rvX/wTBIsV7dh17m9+BtDfCaCXRxwo/f
	 DURhq5xezRUNQG6IsnfZWYnME38GO+2qCkQMLYkKHMvUD6EVDqvUuNbwtxN16NTBtEX/X
	 puCdRrnHFRONRQqiDTQxRgodPfp2njT5oslBuCBVsIF/KySxz20tJtd6cksqnQZ4UIAgv
	 XwZzaM/1ame5XetVZyguUH7lU68CVfB6M+LuLw/rquDl9MCUTx53rt5dBtyELK8H7hl2M
	 3ypZbIrrG26KrM3KcstErB8CvpzM0QYAJzLDqYRP6ZhG/mA0ivGhTfrN6tR7O3tzjdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240775;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=3i6s1e8K1PAoRqZm00kGDrGJpVjlzh7ByiMCypxes2k=;
	b=ZvOVYFSeyus/HA73Xje/5FFufTe7K5CwfvQN4pyUlP9JhtK5HL8jBu4nNzi2hlPN2Yxr
	 POpuanNZIIGdpkeyGZHxgez/DxeH8WkBVJMCu11FC0qyI0MWbNH1toMYnJ761Ou93LDt8
	 fhOfqQyvwdYWSo9OZUqy8fn2tO8D5TI0jDIte8UtOAh6fpgvEm0yg1FBGFtqO6A41mzsD
	 l4AWWvAidjxR7rU2DOXWtOiK1ocyx+OWXiNF1beKJce3UgXqzMcPuD/g4qOUkf7fSwglU
	 D6EgPO0aAudt5N/JCDdSNlopMD13fe+UwusYNZAdDkKT5u0cCawKdbQKtjSJ7zDHwMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="M/rh/tBi";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF222606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF222606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M/rh/tBi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240775; x=1827776775;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3i6s1e8K1PAoRqZm00kGDrGJpVjlzh7ByiMCypxes2k=;
  b=M/rh/tBinuMJHEK8ylhARPx/bGh6f0fgGSOKcC3iJS6olxCMFnp71rxD
   75w81M7OFWzPJk2FrHwwebun//TGRzdjTTgNS+bg+HKxF1sFhS2rQMOQ1
   UZFG+kHYytRF0kCAHxu9luwn8D69Y0tO4lj/fYJeMhcb8iIDrCF7vaMPP
   f1PbK5rnMdj6F4XDBmWYRsEUU5D57T5T0BSDDy89exJ/J1MX3YOrqTMzh
   l20E7IvYDHV79WaLZfly2c7H4oR7BtKLLy+hVsUGs9qYf3hD0I1N/LaQt
   DGGBMWKojV8VBpxURq8YQGVG+KfXTpyzxbIk0AN0Fx9sRF3LO+oUmjXQJ
   A==;
X-CSE-ConnectionGUID: kXqa3h/vRBmqgpZDUVskEA==
X-CSE-MsgGUID: hFQmMZXSQMmRSVdbZpOB1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182852"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182852"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:04 -0800
X-CSE-ConnectionGUID: oMyHUzxOR7GkkMkCGXq3Tg==
X-CSE-MsgGUID: zwU4TmN5SKuscFnaHBWBVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396198"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:03 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Ilan Peer <ilan.peer@intel.com>
Subject: [PATCH v3 iwlwifi-next 04/15] wifi: iwlwifi: mld: set cip_defer before association
Date: Wed,  2 Dec 2026 21:13:38 +0200
Message-Id: <20261202211131.afa200f818e3.I0a412071ed632f81f9c5dda114b940128d893b14@changeid>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

With EPP, user space installs the unicast key before the station is
associated so that the association frames can be protected.
Since the control frame protection parameters (mic_compute_pad_delay/
mic_prep_pad_delay) are determined during the association itself,
the firmware must not use that key for unicast control frames until
we are associated. Till then, set cip_defer.
Clear the field when iwl_mld_add_modify_sta_cmd() will be called
again upon association.

Assisted-by: LLM
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Reviewed-by: Ilan Peer <ilan.peer@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/sta.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index d66b1164b8e2..745f26dfcb54 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -439,6 +439,10 @@ static int iwl_mld_send_sta_cmd(struct iwl_mld *mld,
 		return -EINVAL;
 	}
 
+	/* cip_defer overlaps trig_rnd_alloc of older versions */
+	if (cmd_ver < 4)
+		cmd->cip_defer = 0;
+
 	ret = iwl_mld_send_cmd_pdu(mld, cmd_id, cmd, len);
 	if (ret)
 		IWL_ERR(mld, "STA_CONFIG_CMD send failed, ret=0x%x\n", ret);
@@ -521,6 +525,14 @@ int iwl_mld_add_modify_sta_cmd(struct iwl_mld *mld,
 			cmd.mic_compute_pad_delay = cmd.mic_prep_pad_delay;
 	}
 
+	/* In case of EPP connection, tell the FW to defer unicast
+	 * control frame protection until we are associated, as the
+	 * control frame protection parameters are only negotiated
+	 * during association.
+	 */
+	cmd.cip_defer = sta->epp_peer &&
+		mld_sta->sta_state < IEEE80211_STA_ASSOC;
+
 	switch (link_sta->rx_nss) {
 	case 1:
 		cmd.mimo = cpu_to_le32(0);
-- 
2.34.1

