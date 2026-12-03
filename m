Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327645;
	b=zRCn31zsTAdSWj1EsQRiACpg3UMXyCkLfnvbLJRZ10JGpd/ZEL4YL9VTJn6KPjhiZOcv
	 m4aKeSgqhnLUlV3WA7SYZbYO+gPHKxURI1ixBXbN0yT0CYvCaLL7JEiR+P9JS76jtw1rk
	 pVriLKMOku+hsF59XdKMcyvBAa56FDuTKPp9aqt3JlAj5DgRItI2giV1pSSbyU7ShN1bz
	 Lu/+V0OXyryjrxwt854nU3lEIcocTqBBlgq+afcHZB+BP4egI7Aa+EJ93ibR1kkyLfYqr
	 Cd2duc24ryO3VzbtEl1t6Bh15JHkjbC7UB253oD7P34FbD9trJH8U1aKepHojejT39Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327645;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=5FpnpxsrPgoXYKVNS2LgxeTtOaOvHzlr92SePnGjeis=;
	b=J7TPWL3/aDZ8Hu/3V+WqTguv/5rH7XxEeGFpDqioC2RCSRmkmAhnSMRRYvCshrF+kXA/
	 sI7zHYK5CjEsVI4XZZLB0Ey1IQBYgEhhLrU6K1JgLHpQMX86W1Xw7hYYXOKiShoojN7DS
	 y+S2CeInSAihCy1thhyJKz4gjFYQPgAqRAYWIO5X6jtBsmNY24nl4LSTFvGGyeyDWE1Bn
	 94YUQJfu1vE7+HoKnmHY6F2yP+ukZKq3VJEi7oh+8GJx0qluxYwxnw+sqXT0j4d4K5vQZ
	 hV3k+a4rf4l0bfIB7YZTnZf7q8xAHqty3931RLWjaHHnQmzYpMpTctFTj8rsMxSaDpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DarPGWKO;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90640606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 19:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90640606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DarPGWKO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796327645; x=1827863645;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=5FpnpxsrPgoXYKVNS2LgxeTtOaOvHzlr92SePnGjeis=;
  b=DarPGWKODHN6oT1eO3v+lRNuLx2IRyKZ+7TMzWe8yDA87xCe4T6ww5PZ
   f7F7eEa6ho7vZ5i+fKkGExDX7byMvRKhjAZqUyVzjUbd/5JSv2M18d2TI
   cm7HGcheA1NxqM3FVctuYvwlm6NRkFssVOZ2apr6YPvmrapLXG3holw8X
   j1d7442u/a2lH7Pnt+Fd+IQkTJL5m/CvQs2Bn+dU/sobmkcvTX5jP4yb5
   +m75KM8LMxlx9sBgrEE/9XnHGJPL1KydJaN1Eb+kHDpEnYCuG1p46aKOI
   sAhho3Mbp/L/da1A34r4MVaZWgzU0OXX3P7XG2E76u65h+N/uXP+z1pVo
   w==;
X-CSE-ConnectionGUID: PK/KsIifSVWjSysLMU37qA==
X-CSE-MsgGUID: adKSyvczTsKSaSurRF3rEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5308307"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5308307"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:53:54 -0800
X-CSE-ConnectionGUID: QKF+7w9mTjOq4qlNfSClsg==
X-CSE-MsgGUID: ivdXOINYS6iVaNM1wKfvDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14085687"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:53:53 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: johannes.berg@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH wireless-next] wifi: radiotap: add field for information about observed energy
Date: Thu,  3 Dec 2026 21:55:45 +0200
Message-Id: <20261203215535.9884b69617d1.Id8d5f0036705f42e496984c269956088bd85e067@changeid>
X-Mailer: git-send-email 2.34.1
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

From: Benjamin Berg <benjamin.berg@intel.com>

This can be used to report some information about frames that are
duplicated across multiple channels. The reported information may just
be an estimate based on the energy observed on each subchannel. An
example of such duplication are RTS frames that are sent using a legacy
rate but are duplicated into multiple subchannels for compatibility.

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 include/net/ieee80211_radiotap.h | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/include/net/ieee80211_radiotap.h b/include/net/ieee80211_radiotap.h
index 782c3dcd8b52..1881ebf8c713 100644
--- a/include/net/ieee80211_radiotap.h
+++ b/include/net/ieee80211_radiotap.h
@@ -96,6 +96,7 @@ enum ieee80211_radiotap_presence {
 	IEEE80211_RADIOTAP_S1G = 32,
 	IEEE80211_RADIOTAP_EHT_USIG = 33,
 	IEEE80211_RADIOTAP_EHT = 34,
+	IEEE80211_RADIOTAP_OBSERVED_ENERGY = 35,
 	IEEE80211_RADIOTAP_UHR_ELR = 37,
 	IEEE80211_RADIOTAP_UHR = 38,
 };
@@ -651,6 +652,25 @@ enum ieee80211_radiotap_uhr_usig_elr {
 	IEEE80211_RADIOTAP_UHR_USIG2_ELR_B20_B25_TAIL		= 0xfc000000,
 };
 
+/* for IEEE80211_RADIOTAP_OBSERVED_ENERGY */
+enum ieee80211_radiotap_observed_energy_known {
+	IEEE80211_RADIOTAP_OBSERVED_ENERGY_KNOWN_BW		= 0x0001,
+};
+
+/**
+ * struct ieee80211_radiotap_observed_energy - Observed Energy (type 35)
+ * see www.radiotap.org/fields/observed%20energy.html for details.
+ *
+ * @known: Bitmap indicating which information is present
+ * @bw: The bandwidth in MHz sufficient to contain all subchannels where energy
+ *	likely belonging to the same transmission was observed. This may
+ *	indicate that the transmission was duplicated on multiple channels.
+ */
+struct ieee80211_radiotap_observed_energy {
+	__le16 known;
+	__le16 bw;
+} __packed;
+
 /*
  * ieee80211_radiotap_uhr_elr - content of UHR-ELR TLV (type 37)
  * see https://www.radiotap.org/fields/UHR-ELR for details
-- 
2.34.1

