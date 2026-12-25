Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798202756;
	b=EhkOgtUG69q8Bq2BP8W5wsqkDATWNvFHYLcQgFVk6Cm2vfTCeLFnxAHp6qMmiXs34LBg
	 LnPKgO4/dHsgyjTK/4xwRYjPpDoFqNkTnuizg9UPdiPSbI88cNUZd+QcVRmC6PbBRdngw
	 zQ3rvACjnTU8bBtzzFliR7yz6hM5XqzJAZotbo53wZXydvjQ8n5dwGO+dXtOrAYSOivHt
	 5TEZ9sRSMA8pBzr26rNv9QIF4D5QxysevGi0A1C/e/SXcyIbms4BbzP9prdgQTpBUo3U3
	 61dvxPQw3J5yReaPk4QLB8yrr7UsUwgo9zRl98csP6MkFeW2Syivi7Ns5NsKnWdEFZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798202756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kbSfCvgvwd4/5QTEnmUoXNmWI8f5RBd5yUA4H/wU2Js=;
	b=ETUdBuYWxlzLqhMFdcK9un5gmpTjDq9u91vy/8sNlHNZrh+cV7gopeDanO3joxaKS130
	 lfy1xPUxmi/3cuSEhCSX1DsOrRiUIDjMQEgLgU9hgAnQMFSN5FH3i+oJzzCawTWMYq3Cg
	 bqySShAvehPqz4KtV3mqK5U0Nfc7vWhRBgJEcQP0KgHmoj3Dn5+UjoeUIQJacO2l3mRMH
	 7uWZ4Ilg7gvZQM79LdMs24MrncS82fDX75Ybk20bFoUqvQkPtav5Uuz2dysuODL/tzU7G
	 h63LwMfjUrAMMYQYOfnahjmZhyVesWH+vq8f0cKxEA4M6El79EakwrQ7j083cwYhArg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=subjective.work;
	spf=pass smtp.mailfrom=subjective.work;
	dkim=pass header.d=subjective-work.20260707.gappssmtp.com header.i=@subjective-work.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=diqU0izl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00AC606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 12:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F00AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=subjective.work
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=subjective.work
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=subjective-work.20260707.gappssmtp.com header.i=@subjective-work.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=diqU0izl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so33041505e9.2
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=subjective-work.20260707.gappssmtp.com; s=20260707; t=1798202754; x=1798807554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kbSfCvgvwd4/5QTEnmUoXNmWI8f5RBd5yUA4H/wU2Js=;
        b=diqU0izlNg/Lcd7DTDVrDbQkp3WD3gJofujZeAATolCYTSzaW9P4u43Y4QAID4gev8
         PJcnGyGf8kBxQEepz4ToZtlhN72llmXsjtRjexcA8CxZJ3VzokyTDnaHOr2WUJoBx8Qh
         YMBw91bhkvtF7ctffUj3Zj7nVZ2cL2xmZzuJQ/Jh1kqZT1MpbFwRyVeentqbg6Rpt3ca
         4Lu0KZHoj6xo00iUMk9lHegxOU25WNlo/j/vMS/rnjkV8C/QtSRoDEGXbhQBs17NtfbC
         K7mz2QyZRPM2yEYMG9/DnvObp3VEGnq05GGO/+mElnFja2zzo/N0jY4Hrqf+lljRNJsx
         KSuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798202754; x=1798807554;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kbSfCvgvwd4/5QTEnmUoXNmWI8f5RBd5yUA4H/wU2Js=;
        b=rgM3JIl9hG15u8bTG/gHKq5JgCupPj8sOR4JmKQYXGs3rw9XNnzHScfVWGcOiM2kz1
         kABMMd2PEiqjqpkhw6WPyC/LeEbHfOwhJgomMEmP+d4cE5jhbjf7PmhiLjOsi6U7aHTC
         qwqhLwmbt1j0HKgySqWHl3m7Ab/std1VMJ2pHWzFIjbPhzH4if0Z84U692S1M5ANl4V0
         D86tWRoqCos4gYr1r7csXOv/HHxUb3toOBVFViJuNzSzUSXVaQJK4tOvUnAKvtB50/d3
         um6dNLGNKu1lPMLINiTJxibBuSe0yDj43Ws6/imFfNz9fHI99OJ2ns4q4g3yfUvND4DI
         12nA==
X-Gm-Message-State: AB4q+uEXyrDp+aEq1N9JqgW0C/IPTjtYOOmEDZR2p0grKuX6VpRdP76j
	ES3wQL2f/Sx3UQDj0yJ8GOaJNe+Lvfm8EB1lXBtDaO9mkdpwcVE/gvyEWWVEsLHd5tOQ
X-Gm-Gg: AZFdTZcaGoMv2hfQlYcYigzN2FCSibNIe39i1RnFuyvF7TKCdQplw2j8m20jW642KuF
	W3S79oNBrRylZScsBDo+yNjxItwvr4pM5Kripq/reU/I6CaEZKlYmQJEDmHD+qQEPY4OivA0BKZ
	rJodbsELdpmYglF2OQj2t4lxbV4r7uL1mBzXohimR8PAkodUyVVaHHmYKPpkuXDUFwW1DLIqQTf
	k2SfkrLatDEk2GY+meriSWmAp+klGYsfeEJKO9H4TDejesAKXQLsGUMmrxMMuFm3N76YNHU/tJM
	NXnmZ7Nn1aF0BZXZKM/ddDR61CSKNA3xst1H1Vq7iLyjeHbqGNTHeVnKTVSTl5AaaaG2byeOlR+
	PDY3uY1qqBThFTFq3BDhUYI3vpyG8OA8eeMkIaAvTexM64lSt/VEB6ryV0VM986aYJyk42pNZYp
	FP6YMbXRUBLwoMEOdO6KsPIKevQ7tBrEV7r5IAYKD/jixWVGHQSxuY5YJ2xbQ69FpSgG64FuA7g
	7xWtEf57d+JqjEp6KOHS3MMwJ25ZvD75nYKndu2wVo5s7j1CV1S2F+3FuV5nzqFgFE3Tp/5Jp0U
	53gnGvENXSVmhW+BZEAZAg+emrmxafUZgw0jJUlHBMVaEOKj5dYkWQS28/HXMnZVyYWeRlguaPs
	PNsLhLMZV6yEmA0aTx+MOsI3tzL4SKu1BsW6ZBFW+y8/dbIGB3gCflLsb7yUNwFDqVCSyQ/riOa
	IV+oKqbbxJtMybF//jzQZDiD9UWYIFyD0Dm9NZqh62ZbXg
X-Received: by 2002:a05:600c:3ba3:b0:4bd:af3c:990e with SMTP id 5b1f17b1804b1-4bdcf85ebc3mr199691465e9.4.1798202754258;
        Fri, 25 Dec 2026 04:45:54 -0800 (PST)
Received: from localhost ([150.228.105.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm409452955e9.12.2026.12.25.04.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:45:53 -0800 (PST)
From: Mohammed al-Ramadany <me@subjective.work>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org
Date: Fri, 25 Dec 2026 12:45:52 +0000
Message-ID: <20261225124552.873292-1-me@subjective.work>
Subject: [PATCH wireless] wifi: cfg80211: ignore Multiple BSSID elements in
 mesh beacons
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmp_bss() matches mesh entries by mesh ID and configuration, not by
BSSID. For a mesh beacon with a Multiple BSSID element, the entry of a
nontransmitted profile can therefore be the transmitter's own. That
entry is added to its own nontrans_list or, since commit f3c45d5b741a
("wifi: cfg80211: release rejected nontransmitted BSS reference"), freed
while still in use. A station that scans, or an AP even when it does
not, can crash or loop in softirq after receiving such a beacon.

Only APs use this element, so skip it if the capability field is that of
a mesh station.

Found, fixed and tested with an AI coding assistant. Tests used
mac80211_hwsim only, no real radio.

Fixes: 0b8fb8235be8 ("cfg80211: Parsing of Multiple BSSID information in scanning")
Cc: stable@vger.kernel.org
Signed-off-by: Mohammed al-Ramadany <me@subjective.work>
---
Without the patch KASAN reports a slab-use-after-free in is_bss(), called
from cfg80211_inform_single_bss_data(). A reproducer exists.

 net/wireless/scan.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/wireless/scan.c b/net/wireless/scan.c
index 09ed5d78667f..c573167e985a 100644
--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -2569,6 +2569,11 @@ cfg80211_parse_mbssid_data(struct wiphy *wiphy,
 
 	if (!source_bss)
 		return;
+	/* mesh entries are matched by mesh ID, not BSSID (see cmp_bss()),
+	 * so a profile in a mesh beacon can resolve to source_bss itself
+	 */
+	if (WLAN_CAPABILITY_IS_STA_BSS(tx_data->capability))
+		return;
 	if (!cfg80211_find_elem(WLAN_EID_MULTIPLE_BSSID,
 				tx_data->ie, tx_data->ielen))
 		return;

base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
-- 
2.43.0

