Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504080;
	b=LFJc4rd+bxrUXykOYm7FYsoaenYHggxi2F8hqaagcv3qSTxGY9yq58WZjlId/RWRTkZY
	 dHZcjUiKQ98Ye/taAjgpzTyFhLv+VDUZjEqXyiuy0bEABHD/RTWFDH5KPpegyb0Vd5nPy
	 FUO4d+Cusm05IEi4y3LvVMFWbOmXiA/DpzOR4YDUmq9N6MXxJO2sRn9w4r/LcmgmBdyHY
	 IRyJRY+xh5zbUFufeZ7VydfBSv6gIM4szNnJES07Y3UNeS40avdpF1ypuIDdML1i6d0Ho
	 coELNmjQpnKAMVJtCbqzONprFRSI8OeM1+9rExSMhL6mXD0Qbl5l8tP2vU2c8037v4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504080;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AKczfqLwMXpEElcbl5H8jnDsaHBefT5je+/jPBoOdO8=;
	b=hSww3MNu0T4iGZ4OQbjD22NtI768o9llkeJ5vtEg0/yCNuqAYOvOQW+jQqueaFoRl/wZ
	 JsYYOb/74KUJeSfRcuq20aWyFs9zYEiFk9Hrs6E6r6BiyV2X6bx7/P+pfALLqSOjOLEog
	 I6AIwmSiu92OGnyyArCg0vGVAFrkKkIBBdYfgBcPZ+rkWAmAB8UwvtcQmnGMi+BrTB8fK
	 rZ4fmesoxEXF97WGGhdiz3QBG8ZkgGanRbitkXRSKcDQcACMla4KcPaeSWic1qf2mhYWS
	 37ruP1qX5Lf0dKfoAkGQIYmw98D8edi7AF3W4bwVPZcrIiQzn10y/5Wtz+l4uJmTYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="WVmta4D/";
	arc=none smtp.remote-ip=95.215.58.152
Received: from mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC184606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 10:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC184606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WVmta4D/
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=T1ttzqe3v5sTnhErhoqCRLkfS+zvbXjz0vX32YiDb2A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797504077; v=1; x=1798108877;
 b=WVmta4D/TcS7TrLvCif0AtYi9hWZA9OikkGKW5ARaxD1MGdDGkWc0sfKZAzEhrD+QyTIXORi
 ffBZYbKf79tYgRgQNnRso4bvqxsIzNoY72o5GXNSi3bSUOxnA0lSNNmAP6RCq87nyjmKA/PBVWg
 kVgFigPv2O0piig5dHFpVgTg=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id b074d22d317d039e;
	Thu, 17 Dec 2026 10:41:17 +0000
X-Mizu-Trace-ID: b074d22d317d039e
X-Migadu-Flow: FLOW_OUT
From: Andrea Cervesato <andrea.cervesato@linux.dev>
Date: Thu, 17 Dec 2026 11:41:16 +0100
Subject: [PATCH] wifi: ath11k: fix status_code debug print
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-ath11k_debug_status_code-v1-1-1e89b5bf7eef@linux.dev>
X-B4-Tracking: v=1; b=H4sIAEu8I2sC/yXMTQqDMBBA4avIrBtwghroVUoJ+Rl1LGjJJCKId
 2/aLr/FeycIJSaBe3NCop2Ft7UCbw2E2a0TKY7VoFs9oEajXJ4RXzaSL5OV7HIRG7ZIqjdDG/v
 OeMQANX8nGvn4rR/Pv6X4hUL+/uC6PmngLfN8AAAA
X-Change-ID: 20261217-ath11k_debug_status_code-5760d547b11c
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 Andrea Cervesato <andrea.cervesato@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504077; l=2552;
 i=andrea.cervesato@linux.dev; s=20251210; h=from:subject:message-id;
 bh=T1ttzqe3v5sTnhErhoqCRLkfS+zvbXjz0vX32YiDb2A=;
 b=bYYqcDjZMH2by8+mWVoUUMVEKUNZlM4fOxS/MqW9lNj0kK0TQadVOZXsDYHsxsB/lwV6anPZ/
 h0XZvhsZJPrCF+LmNoz39nmExIHAxH+OxI88cgGeaaTHrvg5Oumk9le
X-Developer-Key: i=andrea.cervesato@linux.dev; a=ed25519;
 pk=zKY+6GCauOiuHNZ//d8PQ/UL4jFCTKbXrzXAOQSLevI=

The WMI debug print status code is emitted before reg_info->status_code
is assigned from the event.  Since reg_info is zero allocated, this always
logs "status_code REG_SET_CC_STATUS_PASS", hiding the actual reason when
firmware rejects the country setting.

Move the debug print status code after the assignment.

Signed-off-by: Andrea Cervesato <andrea.cervesato@linux.dev>
---
This bug has been found during a debugging session on the following failure:

	ath11k_pci 0000:02:00.0: wmi status_code REG_SET_CC_STATUS_PASS
	ath11k_pci 0000:02:00.0: Failed to set the requested Country regulatory setting
	ath11k_pci 0000:02:00.0: failed to process regulatory info -22

Since status_code is always zero, REG_SET_CC_STATUS_PASS is shown by
default all the times.
---
 drivers/net/wireless/ath/ath11k/wmi.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 08fd6795ed9e..f4e0531422b9 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -5337,13 +5337,12 @@ static int ath11k_pull_reg_chan_list_update_ev(struct ath11k_base *ab,
 	reg_info->ctry_code = chan_list_event_hdr->country_id;
 	reg_info->reg_dmn_pair = chan_list_event_hdr->domain_code;
 
-	ath11k_dbg(ab, ATH11K_DBG_WMI,
-		   "status_code %s",
-		   ath11k_cc_status_to_str(reg_info->status_code));
-
 	reg_info->status_code =
 		ath11k_wmi_cc_setting_code_to_reg(chan_list_event_hdr->status_code);
 
+	ath11k_dbg(ab, ATH11K_DBG_WMI, "status_code %s",
+		   ath11k_cc_status_to_str(reg_info->status_code));
+
 	reg_info->is_ext_reg_event = false;
 
 	reg_info->min_bw_2ghz = chan_list_event_hdr->min_bw_2ghz;
@@ -5581,13 +5580,12 @@ static int ath11k_pull_reg_chan_list_ext_update_ev(struct ath11k_base *ab,
 	reg_info->ctry_code = ev->country_id;
 	reg_info->reg_dmn_pair = ev->domain_code;
 
-	ath11k_dbg(ab, ATH11K_DBG_WMI,
-		   "status_code %s",
-		   ath11k_cc_status_to_str(reg_info->status_code));
-
 	reg_info->status_code =
 		ath11k_wmi_cc_setting_code_to_reg(ev->status_code);
 
+	ath11k_dbg(ab, ATH11K_DBG_WMI, "status_code %s",
+		   ath11k_cc_status_to_str(reg_info->status_code));
+
 	reg_info->is_ext_reg_event = true;
 
 	reg_info->min_bw_2ghz = ev->min_bw_2ghz;

---
base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
change-id: 20261217-ath11k_debug_status_code-5760d547b11c

Best regards,
--  
Andrea Cervesato <andrea.cervesato@linux.dev>

