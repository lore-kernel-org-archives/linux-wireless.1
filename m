Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116340;
	b=duVabzg4+syPAEyCClbI0dBk+C4JKbYWoNb4gJIXyFhDOQnb9yMqDHW/Vk5qnlJOf93K
	 DIx+dL3l4Pih42XCZQoipJ85QEatY+a9tCcPAHV0B53uqJLsl7I679RpXUa3VQR3hcTko
	 qff8tZ5xhewPqsxwF192m19gkNyGG9HbjG+DuoASenuEVdEzHwdxsPY3eQ9lqoH5J1ERD
	 exIJ0MkvbLsN36hIAhuRmF+vKOrwE7lPLEQkqAmWdH8ywIiICtcx1W8BhnutyWmO063df
	 +7CdFyfJZs+YchFwTuOVpw6twtKkYxgLAk0ueBW9+6YTEOujcu2XINyLXdkx2cdz2lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b2WBIYR4vw6Hv5C7gxVCZ9XULc218gFgH4DqTDTtBEY=;
	b=5aXVoZTLjd7lovMBBz947SAkgT+tGfTHoR9w7wrUXnWbZOtmWw3wupDvgXIjtf9h7+eV
	 vjVNIta5W24fm2yMLBcJeHNLHKWhoSSx2y/MUqcNzKzNF1tLl/inIAw0HK5MMTwqrZ1rm
	 sjDsYF6ZM7VwRoEuPpgWCiA7VSQc2XQtqqwPY2A7s366GFklOPABiBdT9Z98gfF+JhJ4k
	 i/BwWaMac+LO+zMGMKMI4tKJOOsAYvFI4zQvGq6D0swun/5Rv0xMaON2iZkVBIRwBj3hQ
	 bmOumd1D/wxj1pwzUvD917gO14IRFiFWp7VI19ukY4MDGXyx54XVj1ycuf0Nwupm2oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnxSZL+p;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF90B606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF90B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnxSZL+p
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38644aedba1so19469591eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116339; x=1796721139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b2WBIYR4vw6Hv5C7gxVCZ9XULc218gFgH4DqTDTtBEY=;
        b=PnxSZL+pdjITsiCGXmWPHUNPxPmFglCv4qPlMV3aFRISEw3WkNTgzo/rgxtVDW206k
         sSAg14Gue8uHZMYeCykjEH3EgPf41hOqo5TJd2FKYYQlf3owHc/f9QihjFOaSI2M3YPJ
         BChdaCrwlGhqPIxbGbG6j/Gitnffvnk7XY6UWDSdDCHE4f63UrcaGfMbKBlQTzyYxu24
         M+sRjqPRtbCyGzw2V8pzlJ8g0h5YS+jcOY9GDxOtlmJW49cBUMOFj47oza/GF+6Gk6r+
         GsAZHGzXrrOBpF3LkaeQx2w4QDJ8uInMtLljU9LyxjuS0DBr5R1tkB23dxRfu3fShRPc
         FVBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116339; x=1796721139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b2WBIYR4vw6Hv5C7gxVCZ9XULc218gFgH4DqTDTtBEY=;
        b=mPUBTDDclGEY3OiyXFhsuYGt0XxC2+kLjAO9Vt+RzbtQSxGpiBGGEMwHsZrL3Uh9IT
         o0+/OFeQD1aN8RsWaUu0OC1KiSj8W1CXibC664O5IXgCBgRs3bh2Uvcz/byP2cv4bHq3
         h23vGFEdtIk82nqKo5qFavcLmk7v5YR7roUzzNFICfzwraiHh5H5agsTd5/2SypFPp+m
         nBl09y1X95Ep+9Hyp0ewEkEAiqeKQrmQGUOVPXjF0B+eD0AnlX8dWkT/fq3+haqnZlfk
         UnJByHs9+gv5BVUBfiz6CKc0qTi9YP7B4Qk/DX3/aH7wPgImjjDVM6zMvUJhGvhBkuU6
         ATCg==
X-Gm-Message-State: APuU4Z9APscf6gtPG76Fyauy5RQ1fEi2lxTkIWXGTF9e7KyEXxm/rcwD
	onVmMnPdbgkkdYrkVc4Bcuah4lOUPyk6kl5j+InrjwgSOrMYnUN/PAUb
X-Gm-Gg: AZFdTZddbBH0MSZqSCBKEs938Cu43z/uxF41ro9e7R0RfV/xBuMSCETTH8jZa7tBjlx
	Gym3r+4i0+srjLOmYyXz7EAfhZ5IbfczX5pfKdJ5ftUhx9V0rEagO/40B5sq8jmX/WbY3P+DOA9
	biQczbf/K9jNr1Tg4qAMO69N+0flAkMz0huMKuKhCerdKgY51QUbo2TvUThpqMTLAPV/fGWFn3Q
	+HpBJAdmV2k9Fp7j2c4i8lOdQtMpFq5c7kQkA0eDpN5uFYyl5D3vr8AosZJhBN6Fo9wpkdQbVGI
	u7ob/KHmEkw1Mhlw0+voRKTNDLVYAO8VyJHi2JoU+57OQOyxeAz02YQdtUXKDgsoXVKxK2ofCy6
	gZs5Cm3TjCt6lTG47DkYkhGmiyyaxr61WDa/6q3wA74LU7kIBUY1HFutNfZ87YjDsnzzbxX/FxA
	CCuBpAXPsLaAn9cLxRy254P53F9U30X1Ls2o2t+FDxhx9yJ9rtqyXDIJZX7jzp2x730PrzzFdHX
	025Pxnz4Syjf68+u+jSiJxW7nv/xC/395ke76tlxi0zRpw1vMvaxpgTIBEy/WKK13Ip6XCuRGIH
	Ai7FKssYokHatHfk+VbqRSbQViIKOfT5SPbRuP0u0J1UFhjigAXsAQ==
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr32867679eec.11.1796116339017;
        Tue, 01 Dec 2026 01:12:19 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm107323886eec.28.2026.12.01.01.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:12:18 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: [PATCH wireless 0/2] wifi: brcmfmac: check a glom length and a ring index from the device
Date: Tue,  1 Dec 2026 17:12:13 +0800
Message-Id: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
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
Content-Transfer-Encoding: 8bit

These patches add two checks on values that the device sends. Patch 1
rejects an SDIO glom descriptor whose lengths add up to more than
U16_MAX. Patch 2 rejects a D2H ring write index at or above the ring
depth on PCIe.

Both bugs were found with a CodeQL-based static analysis tool that we
are developing. Each bug was reproduced in a userspace harness under
AddressSanitizer. Not tested on hardware. Compile-tested with W=1 on
next-20261116.

I used an LLM to help write the harnesses and these patches.

Maoyi Xie (2):
  wifi: brcmfmac: sdio: reject glom chains longer than U16_MAX
  wifi: brcmfmac: msgbuf: reject an out-of-range D2H ring write index

 .../wireless/broadcom/brcm80211/brcmfmac/commonring.c    | 8 ++++++++
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c  | 9 ++++++++-
 2 files changed, 16 insertions(+), 1 deletion(-)

-- 
2.34.1

