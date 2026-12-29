Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798577161;
	b=46wAa0ufVL4304gcww8p5E1jY1I/aNRy1hqloJHQXduySUJWicg7M1qR26AXJoQSi4KP
	 +Ne3swT3nO5IE90GN2jEtWlJWBlnxO1STlajfM7Ge/UqxYXlKTOU+YKNMaZ0ehxsMnM+W
	 2kAO6TgW3rDTrhkWsK0UiwZhuZ9VLjmSu+JEMK2dYz3RlZ90WkXdgwp5K6pfvCel4BlUo
	 pnMmbFVTU7Tz+6pS20vWJXUw0W+tJInN57IQWbmhFPdS4jIntTPKPoDUIHFCgqCzRud63
	 eZN6V4A3FqHslMErVj9OJVOc091kuAYO4Xdmud1D7BboEXrYohF390/DMHAxiX5n9/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=r7We0jd8q0A2f5+JBBcyeRzNpOIci0TywqU2hJ9lGvM=;
	b=kEJE7ejVtgtWmqRou4LihymS0RA8aAib8SSUIWyV3fCyMZHuDXkcnHZKK3vgLm2+MYXP
	 OU80cQYrYiTOY7UbSLmCm+vLkGmo567WXtcalbo+14bUlqg+YxFbg1QxoqtlBGxTzhTIW
	 XGUie/YDwMMqIBGcT1a9myPJd2URh0JOIura4ZJlkEXExWzYC/maK+otVitcESag3JvS2
	 kfvNdh02ZSG3pyytolHQf8Fiso+4SwfvoCgpU+c1eQdrU4o+TVNE1UbdrhZbYGstEndeq
	 cquxwUT75G+jMv8UO/Be8Z/flmv/xuGowjDUgfo9UohYnRELB6ONXoM53Oi6EKzEzKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wteMw3sA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A09606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 20:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wteMw3sA
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-682747a729bso1089011d50.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 12:46:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798577159; cv=none;
        d=google.com; s=arc-20260327;
        b=cDDsYxka0YwVFg3OuZ3GxlW0HImCD7ps/PMrVLxSuoW8ddUsPYzEZRa/QfIwy5qmnA
         nDosegdOp+4codOzD4pqTI1M0Wu6vQ3RaCHnPeWYLKNMGjvtCjXphsdMmiLF+y/M4Gq7
         D4sM1G+VGIENOcFD1VbW8nHJ3J1pPAllS0wvu1XW3J2w3E2izlghDv5MrDtEKDmMUkf7
         u/9tWw7186Rs75v0u2H5F54KdO6ORPQq7iSOuNnGsD6RUwiVmVf6A/9W6ZjB6DKaltZ1
         sWCQraGn+bUzKNWIO4eeGb1n6mgjJ3foLYjmuGf0cIPxHt/tJj8t+S7jy3wLcGDC/yDQ
         RvZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=r7We0jd8q0A2f5+JBBcyeRzNpOIci0TywqU2hJ9lGvM=;
        fh=ptY8TA9v9JwX85CzMTHUrVUgvie98S/oV0NurZ2j5tw=;
        b=BMMU8kJ0/01Q0EPD/z7n8I4xuxBMYBIlaRwlMgbUaNIApFuObT0L26VHJjbn6m3c5G
         I4PPTUTm10Y6m8P8WdDVn5SHaGEZJXPH/wgJuQ7+UFn5kai4qcEZPsWsnoo6zqmp8JqH
         6juauWUBF1/9xVAoFHmV+r+30Q4XX7XtGz7v1aShc0pBYPzTsDc8GSmnT05s9lGsc2X/
         txX9CWekb9fPwnfJ9neKpuoW5Fa6hc76kF4HHPMiEKyuwX+peCRA8PI6Dj6Pgjff4NLQ
         6ms4P1IRWBDAMkXX2pCrz4chy0z6INwZMoC41xCFqJEp1/eMoUEBp3cQIYFV2lV3qWRD
         uvkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577159; x=1799181959; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r7We0jd8q0A2f5+JBBcyeRzNpOIci0TywqU2hJ9lGvM=;
        b=wteMw3sAVJT3ZgA4mFnwsMiQmObvjdNRutO4PGNWXD7DaqSkSYtDlwG8xCU9UKv15i
         vgpqlo64ceQrLDiEVJCwS/XVm8zMOG+dwmFjHxkkLcrUT86VBgKbLJAJsx9+7RFPWhzH
         BqMNDelU1vCEt9vNeIeIBV9pKGy9rp4JTbOhdIi8eG8YZzv28Tew79buuBOwGrORhhJl
         hVk1UN9WwHdGcGukwL3VzucH/ylGrY5cVTDUwHzgZ+UzJvJZvS5CpYdc3oK++UaJDKwJ
         QG7XMlXvPhZoiWrGVryoEp6iG6yrLe4t7GmJchoH1SOz3qmxHMymeZBlnThyBEce9a+T
         M61w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577159; x=1799181959;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r7We0jd8q0A2f5+JBBcyeRzNpOIci0TywqU2hJ9lGvM=;
        b=nMSZRbo9e9HZLmUn7pZ72u2GO8rm6M6i6r/mt3LYceW5ABqoW5YBhgoaNHm/Q3hdWo
         hn1TyZ27HM1zyNfHElxzS4Mmw3tjAA/hSHxSQIqLxlkHAOQ8/h4pLxqIJXAZ+/igERAz
         Fm4JQrf9yWKhGM4+ubyGU8GbhI1IeDqQbZl0fzyo6oBzaIhRaB8YRzROE1t8L5P0JIJZ
         825rFBg/aiVNp4X6KfHvjW5935GG2ZfiYtTcxDkpe31dk6r368WfO94GC42abzEn2GFO
         OWDNrk3HwLP8r1ajnoxlDkBOI1r/3zrPpZb2jHJEk0NMTysnG709GuyOqalfn9w8P0YC
         ZlNw==
X-Forwarded-Encrypted: i=1; AL+hErE+Qnqeba5an8LlS+e9eCSyi+/sxv3m+mY553GHsnVTj9EIKACq+wejmhCECFGP9rdQRmBM5hdRI2w0icHFeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7RBDo8vczKG3hGyCa0UKscWeJFy73xQV5ow3j7Q82+ipQtRpB
	8Z4A8Atljy5eeIpDDvk0GAP82Wn5LYYmlb4DOS8wizAAw4lnupAgbZaip695i3YL2Gbc+dCjm0E
	8RUQnffdRRZ4KA+Qps4Lw7/lek37tsXclIRjE
X-Gm-Gg: AZFdTZdh0I/va4O6p0mCBQ5NKeAgcG25c7SPypRPvqXDjDe8THbvAuy2IyZZHvAW3Vd
	BVP/sJ0D0oYglTlZf4c8h2qw9l7cHut2HLp1jFqC9hZPya+7gD7Zbf8Njn7Q/kluxZM1YeNLdsu
	WTpF2Sj/iVG4V/2s4+t5VtofekIjCOSc1tGAb8QEaIbFZzdmLmORojBFvhS/feO+b6+v4r27kQv
	RQjy5Mn1szqdbWgAJEJKIwmbyZdBxblxbR1K21iQc7Le4gSIjv6FdWqVPmKFl+tlRBY370Hxsxc
	mseHR/kK+rH58uv4C87ulu7GLsKj/c/+r9lYKoPHfIb83kRFkm8lH+6idPlBEkLj5icRc1gY2Jq
	3XKwinAaem+OEAnRWwVWa9D2+PZtRSwsncS3Bv7QLu2GgSePtF02CELgQ4Dgyb2CepgKh2Rj/kw
	GxJJ8ZquUY9MIfaA==
X-Received: by 2002:a05:690e:4106:b0:682:6509:af01 with SMTP id
 956f58d0204a3-6826509b92cmr1632400d50.53.1798577159221; Tue, 29 Dec 2026
 12:45:59 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Aashish Sharma <aashish.sharma007.as@gmail.com>
Date: Wed, 30 Dec 2026 02:15:46 +0530
X-Gm-Features: Aa3M54pQoSMjMI8R0s83sX2OzYRqg0DNzvXcnKFwREh37ggpZbAE8oCocRkObdc
Message-ID: <CANTG8c2Zr-WD9EiwbpAoksE99TuMngKtkM5jqJDCLqLMCftRUg@mail.gmail.com>
Subject: India (IN) 5 GHz DFS region and AUTO-BW: DFS-ETSI vs. DFS-FCC
To: wens@kernel.org
Cc: wireless-regdb@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Chen-Yu and list,

I would like to communicate regarding the preferred regulatory
settings for India's
(IN) 5 GHz entry in wireless-regdb before proposing a db.txt update.

Currently, the country IN: entry does not declare a DFS region in its
header leaving the kernel in DFS-UNSET and preventing drivers from
running CAC on 5250-5350 MHz and
5470-5725 MHz, as reported in [1] and omits AUTO-BW on the adjacent
5150-5250 MHz and 5250-5350 MHz rules, preventing 160 MHz operation
across 5150-5350 MHz.

My goal is two changes on country IN:
1. Setting a DFS region on the header (DFS-ETSI vs. DFS-FCC below).
2. Adding AUTO-BW to the 5150-5250 MHz and 5250-5350 MHz rules so the
   kernel can combine them into a 160 MHz channel and apply the 24 dBm
and DFS constraints across the same.

Existing 2.4 GHz, 5470-5725 MHz, 5725-5875 MHz (5 GHz rules last
synced in commit e78c450), and 6 GHz rules (updated in commit 5db6ce7
following G.S.R. 47(E)) would remain unchanged.

Regulatory basis
----------------
India's 5 GHz RLAN de-licensing rules are governed by DoT WPC
notification G.S.R. 1048(E) dated 18 October 2018 [2] (consolidated
reference: NFAP 2025 [3]):

- 5150-5250 MHz: up to 30 dBm (1 W) AP / fixed PtP (up to 23 dBi
  directional gain, 17 dBm/MHz PSD); 250 mW client.
- 5250-5350 MHz: 24 dBm (250 mW) or 11 dBm + 10 log B, 6 dBi limit,
  11 dBm/MHz PSD; DFS and/or TPC (TPC exempt below 500 mW EIRP).
- 5470-5725 MHz: 24 dBm (250 mW) AP; DFS and/or TPC (TPC exempt below
  500 mW EIRP).
- 5725-5875 MHz: minimum 6 dB bandwidth at least 500 kHz, 30 dBm (1 W)
  conducted (antenna gain up to 6 dBi), 30 dBm/500 kHz PSD.
- Out-of-band emissions: -27 dBm/MHz in the lower three sub-bands.

The problem being G.S.R. 1048(E) defines DFS only functionally ("dynamically
detects signals from other systems... notably radar systems") and does
not name a specific radar pulse-pattern standard.

Under Telecom Engineering Centre (TEC) Essential Requirement
TEC59432610 (notified via S.O. 6180(E) on 9 November 2026, in force
12 November 2026), conformance testing is separated from DoT/WPC band
and power limits (annexures defined in TEC/SD/DD/TCP-222/02/June19):

- Operating frequency (Annex-G1) and EIRP (Annex-G2) defer separately
  to DoT WPC G.S.R. 1048(E) and the latest NFAP.
- Radio conformance (Annex-G3) accepts ETSI EN 301 893 and/or ETSI
  EN 302 502, OR FCC CFR 47 Part 15.407 / 15.249.

TEC-designated labs (CABs) are accordingly accredited under both DFS
frameworks side by side (for example, ETSI EN 301 893 V2.1.1 Clause
4.2.6.2 and ETSI EN 302 502 V2.1.1 Clause 4.2.6 / 5.4.6 alongside FCC
CFR 47 Part 15 Subpart E, 15.407 Clause (h)).

Question for discussion: DFS-ETSI vs. DFS-FCC
---------------------------------------------
Because G.S.R. 1048(E) does not mandate a specific radar waveform
standard and TEC59432610 accepts both ETSI and FCC conformance suites:

- Case for DFS-FCC: The power, bandwidth, and PSD text in
  G.S.R. 1048(E) closely mirrors FCC rules across all four 5 GHz
  sub-bands (including 30 dBm in 5150-5250 MHz, 24 dBm or
  11 dBm + 10 log B in 5250-5350 MHz, 24 dBm in 5470-5725 MHz, and
  FCC 15.247-style 500 kHz / 30 dBm / 30 dBm per 500 kHz wording in
  5725-5875 MHz, which is not open as a standard RLAN band in EU
  EN 301 893).
- Case for DFS-ETSI: ETSI EN 301 893 is explicitly accepted as a test
  method by TEC59432610 and designated Indian labs (with results
  checked against G.S.R. 1048(E) limits), rather than tying IN to FCC
  radar rules alone.

Which DFS region would be preferred for country IN: upstream, and
should the AUTO-BW addition for 5150-5350 MHz be grouped with the DFS
region change or handled separately?

Thanks and Regards,
Ashish Sharma

[1] https://lists.infradead.org/pipermail/wireless-regdb/2026-September/001955.html
[2] https://www.dot.gov.in/static/uploads/2025/07/84f33f09e137fa81930f44bcd5f2d238.pdf
[3] https://www.dot.gov.in/static/uploads/2026/02/b110cdc386d3a4e41c8483d7ffd7c410.pdf
