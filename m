Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835996;
	b=MMmxmP5C+wbKsDhfZWbb8QCk07eIc8601XEc0g4Foxg4A78n4TjIIUVTa7Tdn7EEZ3Qp
	 vHMbeOtvaxImXGLC86BHFAu5hAr+m0hGFjks5EyJn3TPNLPAJZpX3lgb3K7FnJ8iR6MDB
	 /gxxY5zwu5lXYsqI+vqDG8G9xi4fvEAWBgyrhUb26HahZg2wYcrVz1RPfegF4vgTKGMeQ
	 HW8a4SV9F/PAsCOmeXVMFKbAiehRRKsSbHyFc1V6eVKJEz6+9QfowusilrsH0rfsHFClV
	 2MZOKFnlJ6eY7ii3pjYZZKOmFQ1vP8UOi9R2V0BPjvC6b3+uuAWh2Tkd1WekBMpEJAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mYmTWsuY2d7ZZFBtGnL3hTrQUe2Yh8usbjV+u0mog44=;
	b=lDUHze2GIk3/f2Fj/LEVJREzCOIZTfCaSbUgqSzt8RCra1A4s8mOjY9zA7DcYnz34N1c
	 /JqtPYrq/bPcHTzdMnczaYSU4C2mzW6aRRufo/ebrS4q35a0Lpn14SF3gmTQHeKlJq9Zp
	 9AY38+//RaFXAZgO+DjoFWAWkF3X4DJApuF+yqyKcPu9EN+iSyif0q4/WbI5iF8A/ljVa
	 bpRyibhmbFSM6kojqs28HWb006ht9gy5TwPKtTh1VmDTVeKibaD/cORdzn66rVEHmwgcu
	 kG0o2oiyp+TwRPbro8gP3cRdHG4/IsBui9Mup82ov7+Klbk5pqGypGVQUwi/aAcYZ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zomp.com;
	spf=pass smtp.mailfrom=zomp.com;
	dkim=pass header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=SKYR21M4;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5751A606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 20:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5751A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zomp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zomp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=SKYR21M4
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-95284f2cf2aso923596885a.1
        for <linux-wireless@vger.kernel.org>; Fri, 01 Jan 2027 12:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zomp.com; s=google; t=1798835994; x=1799440794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mYmTWsuY2d7ZZFBtGnL3hTrQUe2Yh8usbjV+u0mog44=;
        b=SKYR21M4ssMDHedwTz2oBXSrGPRXzOCHJhLCNEtnfHwvH091MGUcjMQISORZpQ8FOF
         MjrV3uYbrIMov8p/lI6A5xQoztoVmAPa5yLmO1DNL+LY2QmAv7AsUUy0i4tsBwBHIN8l
         dXSp1daTXJ9rbLp78exNL+PaxlSM+gLYaWSeuI7mc/f8+pqVIOZ1C1Ns7s/L0Gnvi/cW
         pUTdFUj5ri1iSr506gUFede8HGTRaEm1uCA7dd0/LD+CE/qhYGWWeweYfapPoIL1DiQ0
         GOWnt/ReixMGT7g5Lo8/+nqwoEgZ+bb2NWv4nR4bh2fhfsCtxj2Iuv6RYDM14dvf6vwt
         8HVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835994; x=1799440794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mYmTWsuY2d7ZZFBtGnL3hTrQUe2Yh8usbjV+u0mog44=;
        b=cq9bRcXKYPCl8vnBZ6DOmN9JzUsYhpD6MbiQhnBJnyEQ+iC98I9cheBdED7XR0sLtz
         5kozO3WkNjZcChfprIEHqYoQhkYWgRk33+C2w1Co+92d5DkbfQwSMt926j7Xh+MFBHp7
         5JASgpekfYqgkZMpH0ZopaSjBLCEY6P3bhMvZv6hwV0r7KYV84CQBqLUVHUgnk8Pfsjw
         Whc/iuLQIUhi0dtPdwxn2tQ3w/vo1ovJMD7uPckU/cQ6WmCUWXzNKFTzReKDlvZqmWts
         ZUgAZYLBIRIAIiugPhxz4ZI/z+r2cWmr9O+tjGsWDC3t0FlSmTBZ2Bc/qr9S5BBQPUa8
         1Rwg==
X-Forwarded-Encrypted: i=1; AL+hErH0QTAjLUYYFKFuhZHInFYeIxAVdD+hnrRF9I7llfU9pe+w440R2rl+dPAU2Wl8ur19NAYlATmIfTVpjLPiAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Ip/ti1GHSnXC9gRiKMjO4E0Xz3zAx7GJf33k/xr0BD5KuWAO
	ZdB8HO5UIK/IGyVizEeRs/8KSpG/1oTPT9VE6/9ExThHM9jMya1h+yP0qxi8OITZHU4=
X-Gm-Gg: AZFdTZesc+XV61ETjl3Ep/duBK4fV/Uq1RCED60EnbCTCc/xHMLtaLt3ApINXGTHC1y
	A/MKbF6XaHia5yVaD0mojY0MbNFh8cQLc2Oo2bGuZUYA8s0sDHVEP6gaPqzmP5viwC9ibK8dwZZ
	9JTlkYw2apMWjhINLh79PEtQxbwJuAXJbI5z/ek2gajc9ZkL2IV9Vr0EVSHFPVCqSj+4YIoHYgA
	ZAOVXkMxPRppSMzQysrzndL5eHubPnI2VdRChW5AlOQW1McAA0Go6RlllMHGUIiIMWb9vv+X7BH
	0E+K6/CdgrByFdk3c1s31KTW2HdS4WPSQkyPafFuY74a0l4yRuXtznGQtNliw7xsYvB4mN4WVxN
	YGtV2e0GGKqbSQfBcMtM14BTwPHgdQX7Ynesk//GsOl3aElNH2sPlErP4hz5OOG8/imcu/XB7Vr
	hBuKAVHR7nrPD4ZuY0R5LZkYRTictbnxEQTJ6GoOVJAaV7sqhuAsumlkr/R5W1t14o6QWpXECAj
	9kDM6uKFbNCDwCzYDD93s183jPfTjvwnOgrTzhghXsOq+h+C1+y7BIbJGs6BB1RLtZAKwMqEW9z
	rYLAQM0C2r2xXKKvz493ZALcQ7IX5pHwMsKW6wO5nZwGJIOK//LA+Rt+CS5+84Qj7cHESHkxS8C
	zmEWWDCMOAMlZcb582Q1nTYuD91XXMQtT2wLmMI94PebCUhhw/TzBCh43giH0xjPKHz+Xd8OO2i
	rYxyRXey462fAG
X-Received: by 2002:a05:620a:4456:b0:96a:37fa:75e1 with SMTP id af79cd13be357-96a37fa7998mr1922447185a.27.1798835994219;
        Fri, 01 Jan 2027 12:39:54 -0800 (PST)
Received: from zompbox.tail109f3e.ts.net (bras-base-toroon0648w-grc-95-70-49-188-60.dsl.bell.ca. [70.49.188.60])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42a410sm3094622485a.16.2027.01.01.12.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:39:53 -0800 (PST)
From: Victor Irzak <victor.irzak@zomp.com>
To: Sebastian Salmhofer <sebastian.salmhofer@salmtek.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	jjohnson@kernel.org
Cc: Christopher Griffin <christophergriffin05@gmail.com>,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: ath12k: flush REO queue extension descriptors before freeing the qdesc
Date: Fri,  1 Jan 2027 15:39:31 -0500
Message-ID: <20270101203931.191360-1-victor.irzak@zomp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <376dbf6f-ecda-49ca-a7c0-af2a4077e945@salmtek.com>
References: <376dbf6f-ecda-49ca-a7c0-af2a4077e945@salmtek.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Independent reproduction on a host without an IOMMU, where the late
writes land in freed memory, and a data point on the open question
about FLUSH_QUEUE_1K_DESC.

QCN9274 hw2.0 PCI WLAN.WBE.1.4-01734-QCAHKSWPL_SILICONZ-1 on an
IPQ9574 board (TP-Link Archer GE800), OpenWrt, backports 7.2. After a
few days of normal use we got a kmalloc-2k oops. With
slub_debug=FZPU,kmalloc-2k it was caught as "Poison overwritten" at
0x100-0x1ff of a freed object: "94 ef be bd 00 ..." at 0x100 and
"94 ef be cd 00 ..." at 0x180, the headers qdesc_setup writes for
ext_desc[1] and ext_desc[2].

To measure it, I kept each retired qdesc DMA-mapped for 30 s, filled
with a poison pattern, and logged any 128-byte line that changed.
Load: one station deauthenticated every 20 s, with large ICMP echo
replies in between to generate uplink aggregates.

- stock (single flush with FLUSH_QUEUE_1K_DESC): 2 of ~1500 retired
  qdescs written to, 2.5 s to 12.6 s after the FLUSH_CACHE status.
  One got 0x100 and 0x180, then 0x200 in a later burst; the other got
  0x200-0x300 and 0x400-0x580. Never 0x000 or 0x080.
- this patch as posted (per-line flushes, flag kept on the base
  flush): 0 of ~2000, 135 deauth cycles, no FLUSH_CACHE send failures.
- per-line flushes with the flag dropped from the base flush (the
  pre-b706fb4e580b sequence): 0 of ~2300.

So on WBE.1.4 no late writes were seen with either variant; the flag
made no visible difference.

Christopher's patch [1] looks like the same problem and holds the
buffer for 5 s instead. The latest write here came 12.6 s after the
flush status, so that hold would not have covered it. The per-line
flush may also answer the question there about a sequence that covers
the extension descriptors.

The test code and this report were prepared with Claude, an AI
assistant.

[1] https://lore.kernel.org/r/20261207-b235-reoq-v1-1-464bd0e2ff6a@gmail.com

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.4-01734-QCAHKSWPL_SILICONZ-1
Tested-by: Victor Irzak <victor.irzak@zomp.com>
