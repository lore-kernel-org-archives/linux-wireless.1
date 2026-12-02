Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240776;
	b=1/Myla02vFEmBDuPybBridcyRBgMW4XdY1wyFC39A1r4o0HWroVg2N5u0lCu4CD/Ylf/
	 NuNuLdHxMB0/0g/l4JS9GUlxvA4dpD8vVJVjdGn1zueQM+3q85tTMKqChKvXZA6Cdjwxd
	 CMDmYtale9TFBFIwXzAdNj8iaGRs6AZ1Rau3lMXeem6CT++gFe85KkGgCDloiaC7D6+JZ
	 An+86UNK1pWIRgJ6qc1599X10poeqfFRiZRQJNUZF0KywNB7kjaL8IbKP0HM6NOV/Jzp2
	 JltWs+JyWYD8JweR0VT3PRVpXAAv8FhCIOEhvftC8DKWmfeVNvb/lYuTE+yzZVElFSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240776;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=ybdLUqKdszrwyYEI+iwbYGbbPY7V0ia+cBPHoh5qc8c=;
	b=Bx7K+aUuOtmQWIGxLHjWL0UJRn8Jj8fThjYGYMDtiHs7mOXlKyCtyZcGyctkKfcg1XKb
	 wGwhKU7eliC7apuIETFNWrr+lGs9eKk0XDhni4Os8SDGUMv6o9mR36GOgArXN0UYqeeck
	 lWUE8wQ9kdQGNl3zM3DROuTnJFeE9SetGkYBM5/+4xO77cVYEcdLD7n/Tz8kwkHXz+K3A
	 R5Q44y8IYJZJt2THQaezfBfozBYOqefLn/1q1R0Eg2Xhcs1sYw4XGvHGq0SJTDUEoJAiG
	 G0I8bfRmCR2CMRvgP9zoXW5P2dABGxIq0W99/EYKcSt4pWuBpUEzaSHuyxTTHm2910w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iA0gjzAA;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E024A606A32C
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E024A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iA0gjzAA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240777; x=1827776777;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ybdLUqKdszrwyYEI+iwbYGbbPY7V0ia+cBPHoh5qc8c=;
  b=iA0gjzAAOoQIOwKdowfAWHDf9/HeIqYfg1o2oGrclo251IZZCNftpmL6
   7tVvMcYHv7FTj2AXlIfCiickeh/1mzHdlpr+iE/tt4tFfPLh+yU/eKiol
   EbE2m2fcRva5aFD686tWEhgQvpsgNOYuk1rdNHjBjs4PQbv+eShnKUtx6
   /lDkCMSn/4+g8vcd+zbSVqB6tJWzDk0qPGYWJiYh+VWQ3yqz9zzy5k4qi
   GYyEZo4gynsIefkjidZGR8ZbIkNMFnkP3yNY03BTdPYxuSjTAQ529o906
   GCxQ+HNCFmTr8O2YlUVYaBScc89o3eE9+wPaS1GEw0wC1M7QqJWCfTaT2
   Q==;
X-CSE-ConnectionGUID: iZJBf+NHTKOjeRqWin/EJA==
X-CSE-MsgGUID: 7dB9cCQjQPKxv/70zOVVpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182864"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182864"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:11 -0800
X-CSE-ConnectionGUID: JWwOgiDHSyuHZ+1OXtZFjw==
X-CSE-MsgGUID: T63CKCNfTmiPtB00yjNzOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396218"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:10 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH v3 iwlwifi-next 09/15] wifi: iwlwifi: stop the firmware completely after the reset handshake
Date: Wed,  2 Dec 2026 21:13:43 +0200
Message-Id: <20261202211131.ccd772dc5384.I9a6d783fd36b96638452fb32d0964c24d10bfd3b@changeid>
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

The firmware dump in SC/WH was not complete, we couldn't dump the DCCMs
of the device's CPUs. It turns out we were missing a part that stops the
UMAC completely to unlock the access to the DCCM and that this is needed
starting from AX210 (even though the bug was not seen on this device).

We did stop the UMAC when we dumped the DRAM_IMR section, but the latest
firmware versions don't ask to dump the DRAM_IMR which is maybe why this
bug is seen on SC/WH only.

Add the write to the UREG_CHICK register to stop the UMAC completely as
part of the firmware reset handshake which is run upon firmware dump and
upon stop_device() as well.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c b/drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c
index dce6043fe962..ebd7d5b5a6d0 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c
@@ -147,6 +147,9 @@ _iwl_trans_pcie_fw_reset_handshake(struct iwl_trans *trans,
 	}
 
 	trans_pcie->fw_reset_state = FW_RESET_IDLE;
+	if (trans->mac_cfg->device_family >= IWL_DEVICE_FAMILY_AX210)
+		iwl_trans_set_bits_prph(trans, IMR_UREG_CHICK,
+					IMR_UREG_CHICK_HALT_UMAC_PERMANENTLY_MSK);
 }
 
 void iwl_trans_pcie_fw_reset_handshake(struct iwl_trans *trans)
-- 
2.34.1

