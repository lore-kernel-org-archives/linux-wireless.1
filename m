Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716026;
	b=GiIQlsEvzw60GPIQccTKnhLnvMLw+5OzhXFGLJ8ICiP7ChD7N75b4l4kT3Wcc+rhFQDu
	 ttLZdTJfoOlBDi2Heu775fem/eB00aEFLOeRiZ0HyjYWIwFZ4t4cZNm5jSErqhj93KQUn
	 BPWHZceijlMeU/RH+l7W9WPw5B1rC1pyTFlpSnpS8Mz55qVTdw93LEl8h8MhyTeLNtJ8r
	 kvgR+bWC+/wDpgnixdCNOo8JNdfj7P5Wy+vc/BzKOC2Fb8r66RaLyOY952f4rPl6xCfQP
	 iJ/7dfEGwS1lAO66XRPc1SG7DUL6yYU1DA55uyNcLy958IvOah3SujcY+L5kg3ws/GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716026;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=txB8QQRdPVGl2P0dZ0sOZavLB59I04DzGY/CWyn8W3E=;
	b=46MN6uF3Dt+HeLPjoQvFaLmIFGf1oJPJaitWqHvVZpcRfg9cJyF/xvTW0W3/gGevxIE8
	 fzUtWLewfsaqCadjQ9zyq8UEh2ndO4f5/lI2wr0iDdoCH6k8Cf5ZirAXO+YQvilhIJT18
	 7qlp/2APMpojz7Cw7qzF1BkjpJUkcFmV5PvD8TGt2WfRcPP9k/gjk+UMRkiZUqP7Ji9uo
	 8n2TbKFo+WMkCAAYXHCvPi3h2w++pjpFyYe4bxJXrUhRUAlgzxPxr+A8eNoO4wanjuP4X
	 Vgn52DJUWR/vK8LwHtuGkIA1VHVNX9attTc3adw7ZXD3GfskKdn38deumAERt/I0yWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fVCZNeLR;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A559D606A32F
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A559D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fVCZNeLR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716025; x=1828252025;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AHD0iS2X9778J1KtPtcG6uxxflXUiH7UDnF9U8uS/18=;
  b=fVCZNeLROAXLexioI5ApvrRooot5dt6A8uIe4m5ubHMNiv38XIOonE4d
   XyYNo91uWCCBppWiTpdlDBCix6n81Lm6DppILBZ9OT8K7PlTXZMzgMgT+
   cXf8VcsdodMRSxEDDDUoZl1thnHv4EVxaNySFUozBltuL0cNQ++y4czCp
   8BxzH1QZ+dqzCesTmZwGwGzNS9TScdAULpHGDf7pm5Zh2vTskjCy2+k0k
   ix6SnPt7P55uNVFfVAh1UCfaRVf41cUAm6hcBuQhPSVgQw3/wkCa7q0zs
   HABgSleTEk8WYbLFIZpPVTSGPuwQ4hUlQwJwQiHPnphTJlj91QXstFAjf
   Q==;
X-CSE-ConnectionGUID: xKdPPRV/TFKHZzwlctE2sA==
X-CSE-MsgGUID: OIpCK0azTm6BJm5XiuV9vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232281"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232281"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:05 -0800
X-CSE-ConnectionGUID: gOwU4rYmSTWItGqGEWvQpQ==
X-CSE-MsgGUID: dz6clo5GR4q3hOtO1+VPcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716228"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:04 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 03/15] wifi: iwlwifi: mvm: clamp offloaded TID before storing it
Date: Tue,  8 Dec 2026 09:48:40 +0200
Message-Id: <20261208094658.963a6caa438f.Ia0639a8735f57d097abaa127995a63d85529f6b8@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
References: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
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

The tid_offloaded_tx bounds check clamped only the notification copy,
leaving the raw firmware value in the WoWLAN status. On resume, it is
used as an array index, causing an out-of-bounds write.

Store the TID only after validating it.

Fixes: 79f4b6934dbd ("wifi: iwlwifi: mvm: remove unneeded NULL pointer checks")
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/d3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
index 3bd3b57907f9..bf2ba9ef1ddc 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/d3.c
@@ -2155,13 +2155,13 @@ static void iwl_mvm_parse_wowlan_info_notif(struct iwl_mvm *mvm,
 	iwl_mvm_convert_bigtk(status, data->bigtk);
 	status->replay_ctr = le64_to_cpu(data->replay_ctr);
 	status->pattern_number = le16_to_cpu(data->pattern_number);
-	status->tid_offloaded_tx = data->tid_offloaded_tx;
 	if (IWL_FW_CHECK(mvm,
 			 data->tid_offloaded_tx >=
 			 ARRAY_SIZE(status->qos_seq_ctr),
 			 "tid_offloaded_tx is out of bound %d\n",
 			 data->tid_offloaded_tx))
 		data->tid_offloaded_tx = 0;
+	status->tid_offloaded_tx = data->tid_offloaded_tx;
 	status->qos_seq_ctr[data->tid_offloaded_tx] =
 		le16_to_cpu(data->qos_seq_ctr);
 	status->wakeup_reasons = le32_to_cpu(data->wakeup_reasons);
-- 
2.34.1

