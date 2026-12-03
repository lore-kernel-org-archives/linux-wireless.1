Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329593;
	b=Tp8420E93gS4rPA1dslyJSJoOXyM/Z5sWNfCX1P3FIOUcoxtjU/LT5vs+QecWfsVHE26
	 ywyUivnL6yhWTArodvZJcjcMQHYs+lzi8dhXR9ougcN8oz4GqUa+5rRIU36SG9JnGDHrU
	 uq6AtpXyqQJyGx1k3scR0HclXMKv0AnzV0i3yza70rxcIpsPKQIopz6Eao5DeR7isETlk
	 wehGZaajEGeYbqjaqdOZp4RXNGnTsgfijCbxUHValRTq8oa+8oFJk2n2xfrG1py5jHqXG
	 gnWLdUslF+Wq9z1wiWHIRlsQ2AyJq/u6nkoerL/B3OqUpv+XNcBLfhKilGoRdlT2HKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329593;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=SopVUzZsfftNwEmdN7z6Tv7iWGFveuWl2MeCPm4yf7c=;
	b=Jtw3w8XQRfrB3wSCVGRwoP11qJMu932+GMl0l6WbV0INSIin1xvvtAzymqUXTI8SuMUJ
	 9G/jVuGVy8CGVHSuzjtjFC+7/khnaxE0pj6bCm2TDCmjcMQa4g6sFNbDh/5rhaFR0j4vJ
	 5BYZzw91BoTa9yhBqhSy/TAruo43lpEFLoLudGBwDyWmivntt8xfRQXF0p9c9uXzcHl6P
	 NA8uM3OQCcNWR9IHTQn+eSbRrJzXDEO6WeeA0Ex+tfl3NMW4KAWsCpHYt+8GJpZVNhr1F
	 Rj8Kl6cdtOx/0EM9sNkmapqC802oIl3Fe2+yalID8XoGBQGLmSlG09pt67l1/r6I5BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TDv6WVTq;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AE2606A33D
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75AE2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TDv6WVTq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329594; x=1827865594;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SopVUzZsfftNwEmdN7z6Tv7iWGFveuWl2MeCPm4yf7c=;
  b=TDv6WVTqVq5u48tCUmJdh6p5K5+JBEO+CPes6Z1aew6MpCvqkOfp5DC9
   lg4mBAkh4cLjKIpc+1vM1pIdhG2K6stdD6HlXtjuqp/vQjImOjvCn7okM
   qSCb96L73y26CORYmGly2wlY64SUC+CIU2aNCbdJiGgHLhbpMfcFegEyP
   gMldD/UTjEVDbuCSnZAxxOHfuprT4U1u8lX65VGGKxdCyp/vZ0gm3Rgck
   SouE6BI/q96WtBrF6aPivSwMqFba93NJCwtfZM64gCn54E0/wQ0nobI9T
   9uaDELz9ySplmH6yopPzEec8wUI09SFXRYezspbGiD2NamUsfe4YE4Kzv
   Q==;
X-CSE-ConnectionGUID: Nt3o1ugPSqWO8gbdSL9g5A==
X-CSE-MsgGUID: VGH37HtMQTe+mOpc/2UJqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160160"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160160"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:34 -0800
X-CSE-ConnectionGUID: cpW8ZrGDROSHrYNMg8z84Q==
X-CSE-MsgGUID: e46PnFmiQKyt4jXLrJlwDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554633"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:33 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 07/15] wifi: iwlwifi: mei: enable context analysis
Date: Thu,  3 Dec 2026 22:28:06 +0200
Message-Id: <20261203222627.bcfa916ac811.I0bac5aa3549dc0cfa2357dab5a3c087c09910d9b@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203202814.2625864-1-miriam.rachel.korenblit@intel.com>
References: <20261203202814.2625864-1-miriam.rachel.korenblit@intel.com>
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

This is clean, except there's some code that clang can't
follow (the retry loop), so simplify the code there to
avoid warnings.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mei/Makefile | 2 ++
 drivers/net/wireless/intel/iwlwifi/mei/main.c   | 8 ++------
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mei/Makefile b/drivers/net/wireless/intel/iwlwifi/mei/Makefile
index e05f9421be4a..ae9b8e792685 100644
--- a/drivers/net/wireless/intel/iwlwifi/mei/Makefile
+++ b/drivers/net/wireless/intel/iwlwifi/mei/Makefile
@@ -6,3 +6,5 @@ iwlmei-$(CONFIG_IWLWIFI_DEVICE_TRACING) += trace.o
 CFLAGS_trace.o := -I$(src)
 
 ccflags-y += -I $(src)/../
+
+CONTEXT_ANALYSIS := y
diff --git a/drivers/net/wireless/intel/iwlwifi/mei/main.c b/drivers/net/wireless/intel/iwlwifi/mei/main.c
index b69ebdc5060f..b01c51b03493 100644
--- a/drivers/net/wireless/intel/iwlwifi/mei/main.c
+++ b/drivers/net/wireless/intel/iwlwifi/mei/main.c
@@ -1446,17 +1446,13 @@ int iwl_mei_pldr_req(void)
 		if (ret)
 			return ret;
 
-		ret = wait_event_timeout(mei->pldr_wq, mei->pldr_active, HZ / 2);
-		if (ret)
-			break;
+		if (wait_event_timeout(mei->pldr_wq, mei->pldr_active, HZ / 2))
+			return 0;
 
 		/* Take the mutex for the next iteration */
 		mutex_lock(&iwl_mei_mutex);
 	}
 
-	if (ret)
-		return 0;
-
 	ret = -ETIMEDOUT;
 out:
 	mutex_unlock(&iwl_mei_mutex);
-- 
2.34.1

