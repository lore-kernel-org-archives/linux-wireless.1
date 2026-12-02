Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202312;
	b=SdDj5rAZ7nCIZCcz8qiv72SglQUVMpSthlTJ9I12zzqdH7ER88F5p4ueHdRnc4aAtBRF
	 WzQYHMjjSZrmjz03UMQNU7TnEKpPkH1lF7ddXGJQ+uPs6m1UzVZuLhVcmuu+0jYhld5qD
	 Lzt54ggFLa8CYmzkWMc50Kjjg50DskthfxL+E0qCMo3xQV/cUSuZglYzBoTCv9jcO5rlf
	 AXZ4JiEi7yUdyZXSkf2zqcYfc0yv5rLteZFETEh57vTAHC3QbLQB3HHLt0aVEH1JNBcFe
	 XZHOLxJCVhxcfDVgTMA6tq9C+o189ZA7D3pm8mIuBVKrIgKEjvBy1Ip7phPm8bax4kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+nxv0O6G/ulBLn3wg517/mwHO6H2XeTt4tIHpHPPpG8=;
	b=5mTKQXMnp9DTsepnGUlDVXgZCs30YyxLNyx0OddL0b83SBbduhCBlIredkqsrbCm5JeU
	 a58knOwWhjYuxmAn/iD2J5/eC8NPMQVPQE48VSb1qMCdZxWgOdIrcknqEcjaHohS47MTu
	 oYnrBbSpMRIrK9bHih/l7ff7bHeIWdXvlPXexu2z65uYe9ffdBomm9CNdN8CMb+Qt450u
	 iCTwQm49wXCnomoyexMhbdRr7DjBF+NDzjBVgy3JEvv6beK7ejcBIXINuRRLlX0Tri3Z4
	 UVHS8i4rtpB8mwJ0wU31sKA7BgKyTahKRmFAV8VDB+zuVgYzFqz7Niz7lTGJLTkXq0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQeuYY5x;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE51F606A325
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE51F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQeuYY5x
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8447894eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202311; x=1796807111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+nxv0O6G/ulBLn3wg517/mwHO6H2XeTt4tIHpHPPpG8=;
        b=WQeuYY5x3VMwjkBXEI7hAOOFcaDfe/Pl3nYqEowNFV+DeaKOszSmlip2PnnpxejM2T
         LlnLneuRfF+UqvAzer9BrxOzP5vE8K2Ny27H2fpOdJgOSzjSJuPtQpvn7IsAC0tgDb3y
         fZEH54w+bjhQChSQXBuSAMUaJuiGrdAifWeGANNod8uIL6EdhKUI0KWGmQlmrfNqnpPl
         oU0juw+1nkPBbxma1GuHOmbTpwlyjmhJKZoyrICN2dM0NRiVCTD/H37NOAMr9f8DblEA
         Ssxpqo15mR1ovydbEAqEqj+Y9ZOqh0ueM/uq0F3YBrL+E6/s1x/t3sypsPGpsPBY10+L
         B/ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202311; x=1796807111;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+nxv0O6G/ulBLn3wg517/mwHO6H2XeTt4tIHpHPPpG8=;
        b=zInyfkO1fjViJpeyoSsG+LEszgP4SnLMMDPLC0VgWDu/yoh98R7tnkx9XLp625UaIT
         1FEVAl6niEFbL+BoSyPhrncSF0ivQjdfRmgqJmac7g5ZjByvlOxC3QFGmlL0E8jZwi2b
         aPPKSrTsAsfxw+JiZWOwv1eFp0quF633mU8X+y6pJixaTZVzv0vC9gGbhdDZYMWPmxhH
         /nvnnUrb656h2bXBbzm6/4+P6DJR2AOFDQK7jx4E3S72vsErwUBQyk6cM81LTXYm0FC8
         FnHLv1FWDx7XLPp4B6BguGiGCDxthrn2lD/+XGqoahSKXYUpLvBP2gPGo5QVgkiM6cn1
         kXZg==
X-Gm-Message-State: APuU4Z9lmOR8Cv6xQ6bR9YD7TEgRL9I2vziULf/WpjeyGIXbW+u8gGBO
	Ndm3dfZFtqgLdyknrmJO63wVFGXPrtIT77Gg81K3MMHwH9H3jOPBplZa
X-Gm-Gg: AZFdTZebKsMCGqum5KXitOQRxibhN7z399ZtzEPDJBsfFVuA+emGSjHjTKe/85Heaa4
	wGVrWxnSWwneFWriaCYX0RGI3gXRNVmc1aqqjmmJNqWeMSbVZihxpE3Ljxc01g5poArmDTcEpUD
	xuuc6fVQXNIRXEZpGoTH1F18+gaLO7xiKnpVe6zp2mQDJgMEK+TINDPGetXRlmySJPeS6WIc6Z/
	u+QStbjgjqcMaJ0WDO2v+VUr1/epxwncVFnmVR/BpML+VoHNePquYCrv8DXVqhtuH75MjKihSdu
	ffC3vFmE4s0JYx/A8SrqRsSqp7oFVRnF+WYN5yWZsYZWkRMvCrLfzLlWLOaLxhsxfoKupF6gmkH
	Z4gGJJEWOP7LzM1y1RmJXVV0Kxh+AO6A3k020Aqsh0DJ3/DXhz+idkS/ZmrCVOcwr4TRblJ9aoo
	Eh7ZlyuA/PscnF1kDhwK4mSBRTYWpVb90Y069p+ip2sDJlY0mTynXtReVIOJw5e77UVBWJF3hg9
	nYGjf5O4R7jG73WRJMb13glNB1pKn1GVjD9uTcLj4XxwhV3CD7hGr595EGsZHWPn6foVATc1quq
	dJUqm2c97pwSBxRNHJhj8wgcGZBvC65eT76PR8nfOMce1UN8ke/adQ==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr59364507eec.35.1796202310699;
        Wed, 02 Dec 2026 01:05:10 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm116526757eec.23.2026.12.02.01.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:05:10 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v2 0/4] wifi: rtw89: check lengths and indices reported by the chip
Date: Wed,  2 Dec 2026 17:05:03 +0800
Message-Id: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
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

These patches add checks for two lengths and two indices that the chip
reports. The patches are independent.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on rtw-next.

I used an LLM to help write the harnesses and these patches.

Changes in v2:
- 1/4, 3/4: check the lengths earlier, as Ping-Ke Shih suggested.
  3/4 has a new subject.
- 2/4, 4/4: add Acked-by.

v1: https://lore.kernel.org/linux-wireless/20261201090138.3652600-1-maoyixie.tju@gmail.com/

Maoyi Xie (4):
  wifi: rtw89: pci: reject oversized RX packets
  wifi: rtw89: pci: validate hardware index of BD ring
  wifi: rtw89: fw: check C2H event length
  wifi: rtw89: phy: check cur_idx of TAS power report

 drivers/net/wireless/realtek/rtw89/fw.c  |  3 +++
 drivers/net/wireless/realtek/rtw89/pci.c | 23 ++++++++++++++++++++++-
 drivers/net/wireless/realtek/rtw89/phy.c |  6 ++++++
 3 files changed, 31 insertions(+), 1 deletion(-)

-- 
2.34.1

