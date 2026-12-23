Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032396;
	b=sS8r4MTz4PGPVtCEOBItFi+UlG5cQDava4jOx4o7j7lDPs+QiPtOd/4yOSGsCw8P3GJ3
	 4gdVzxNoxleZNhQouACTITeyU88pq3WPRQvlzqfshx8XT7wVJqpolaT3LNnQbJQQfk0rH
	 ZJA5maZQgqSp9ju1rWsNHzPyV1pjAk5NhQpsY/48Fl77AIX7omplUgEQvUs6hw+pef1pJ
	 YZPUQeIvFEP66YEsCEymtU/nBhhIvYYOxYpXpIHIb60mC3iri+R3YCMcqwvPXweh7CQHP
	 HOQ0k55LyHMJlJcGBBSMv6y3VLBO++WI2UEu95XM14Fa48kB2SRHg3jrnR5tiE5kg/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lTfpgCfnwSPuyUyfC3rhMGa8hp7K9HaXMr1TR8HMt5g=;
	b=TDWN0dtvehfhe7y/2I5nyLIzK3hnRh6L+UgJlXhuCBbrnDSM8ImKkPmy/xjYrYj+FoYa
	 KRUDZh4wg7sm58GhoymFItYSLxmoLDpC7mluxaXlpuwk7oKBzEOfO/unMh5RszPZT+ccp
	 T6vxgsW1kLVauxwEgmumN1y1ITRXBQjwyrqyzENKQyl8tRaGjS4H5po6D+OhTjrmTjdBo
	 KFwkjetiPnId+F2eu5CNHT1cRXXVKXrg5VRVghOLdwTFFhr6+6fYYOzi8NkQCg6NywBLc
	 WfZN2orPTxU0MWUMk8d3bm99n7z6Xi9TxYRCkz3Eqjtg4Jn3wlF3uxEewTPuMe/Ffpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pTCK3tXx;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42947606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42947606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pTCK3tXx
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59fa9b695aso135340166b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032395; x=1798637195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTfpgCfnwSPuyUyfC3rhMGa8hp7K9HaXMr1TR8HMt5g=;
        b=pTCK3tXxBwZtSHfbJIO9y0j7TYQUl5/T2oztNVLYiMpFhw0kOiJDPzPIniE3rvnpCi
         kUVgyhc8cQ79iKipltdyYz31PphfZrc344W9oahlYep/eZxMHw1HnnkyjfjAjzc577FY
         V3+kpfrYeYGm2sLTK4G3p5QjWQhSi1WO6ssgkfbhO1K7TvikqTYWtQzWIaANaG6td6Wr
         tL0yfGbcSMomWiJ39pIwE7R8+0pk5hiCcdPobgEDHFv3Vk/Yxm/Idh7njD+QT0Z63+m3
         LcPhWksbA3a7Pm9ha7zl1oZ2Jmxcmnrp+qotvFjlZSvwfCuQUuHMnf800v+ttJ45EEuI
         zi1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032395; x=1798637195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTfpgCfnwSPuyUyfC3rhMGa8hp7K9HaXMr1TR8HMt5g=;
        b=Wi4Pe2V7Tj0zCZNZnt9W3Ga7VvjDWcSuqyZCrJX4RKnH87QWy2+7QT6JOr6wMVGKhR
         ku6a7tUwI4O2MnWd3UzyUAhYKJtnL6IRkRu7cBBydvS9CI72Vzlqw+CybLIFAYnYGnJe
         6Ffn5nUNCoSGHVcTLOUNb4CIAt+KFkA6qf3Tpqjwx81KDmIWd1uMEPrZGf+mVZ+w8XGi
         tdyKrPvf02B8q4kNHcP1oLeG4Ab/lYYoZ/e6LjNrHuRip+yfq3bbZRRUvv8xT5M1lCmN
         dDIjRkCRCAJDs8vOxkipnlTDSlm/S1mn8oaQMRgibo7wlmVSqqLlSbiY9TCjNbp5p1gv
         ZHKg==
X-Gm-Message-State: AB4q+uFYu1CmVbiVC9wgTD33ijgPJhNpvrxs+WrcmJquDZCjkp/WmjFQ
	pAT7e6iAt2mLPCVvo15AUeTTzBNcc+rxfE/CVKBrMlhmv8X17lDfl9SY3boPZSg5zsTDTSyQqtQ
	bfg+2PzWA
X-Gm-Gg: AZFdTZesVw0n+7cWMkd0QjhLY7OIHrFUCQhQpomWzKUH+xzJX5zvMJGTZgBdbiW+dS4
	FxhhDt8Yk7OdAg4ozuY9wtcdtPUWaa/whWiNrP2vN3ZTbke5dxU+5aOe4lfigYE0HyuEftPxRCO
	JI1AgaTIUL7IegGxW202ITcWP15APlpZjctW53O5UthxbtE4Bf2Jr2SUYNrKpE3cLAvWfpfQVjw
	b4sK7Q98sjNU1UzbHrROkNkxodteSduzszkE9Uxq4RBYN8gFZwPJQUrGvODrqL5o3GAa8NaXu3M
	KFeOYCNI16FgPUY2xFi4sldT48Vm1xno3PB2N0FeADQBTNuLNz8EClZKb3GzEFZqyHBNr9DZrTy
	ibxqTWFZPOAViqS+0iV7vTYZYSnoWSAV3qFHXQPlHBCQqJbel/0agkzFdSoraFaxL9b0DFvGMW2
	ubxzmDWjVbSAgC1oOI6P9TY/7RIDNt0NwaKFnxpZFKTStIDTXuPBz5OurZGUIFNrWa/xrp4TdHm
	qsRSld8sWk6iDi2sRhfvaO1KdaxBpAthxgPGMfbQOjLWbF0bKRt7VdMcl/1WHzTRsw7XGsDb3Ws
	aKYcrIyN+rOWFu/x1XcwP4Jh1tnAxvuLrukAdapv2C+gaVtQwi7B9QcgW3cmc9DgshJOqzpVMdJ
	3UtuYRdd09HiUnBVq4SALr1rRQqO76eSDr+/KJtBCa+T8tkm04+Agp4otQz/LMa8sj0AAbJXoOH
	i5V2NSl9syP09jmJaVLIA+QbEL59FSWiQE12HCHaVsz0OF1dRYaORQAF54B35E2J5w+QTjGk4aB
	utRsOsy5eaOgkphGsY8BvtkbuMctE+2ZCAnvnWnw82TeTV1CrqEtXyH6bhSQFGeeqOXCCECQsaD
	pNinrhlzZ8eqekFovL+x0EsFB0h9Ba+K8A==
X-Received: by 2002:a17:907:3f9b:b0:c56:8acd:e851 with SMTP id a640c23a62f3a-c59ea5d8ac0mr378622866b.5.1798032394590;
        Wed, 23 Dec 2026 05:26:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 00/14] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Wed, 23 Dec 2026 14:26:19 +0100
Message-ID: <cover.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

TX completion and peer lifetime fixes for ath11k, and the ath12k
siblings of four of them, found by an LLM review (Claude) of the code.

1/14 and 12/14: a frame is encapsulated a second time when it goes to
the next TCL ring because the first is full. In ath11k a completion can
also find the frame before it is set up. 5/14, 6/14: a peer is read
after the lock that protects it is dropped. 7/14: a completion that runs
while a station leaves can use the station after mac80211 has freed it.
8/14: a station whose vdev start fails keeps its data path state.
13/14, 14/14: the deauthentication of an AP that is taken down can be
dropped instead of sent.

2/14: the MAC id of a TX completion indexes ab->pdevs[] without a bound
check; the radio is taken from the frame instead. 3/14 and 10/14: an
entry that is not the completion of a TX frame is taken for the
completion of the frame its cookie names. 4/14 and 11/14: the TX buffer
of an HTT completion with an unknown status is leaked. 9/14: a peer
unmap event for a peer the host has not deleted frees the peer while it
is still in use. These six and the early completion of 1/14 need values
from the hardware or firmware that no released firmware is known to
deliver.

I ran dp_tx.c, peer.c and mac.c of ath11k and wifi7/dp_tx.c of ath12k in
KUnit tests with KASAN and lockdep, on rings, firmware events and a
station teardown made up by the tests: 20 of the 30 tests fail without
the series, all pass with it.

7/14 was 9/15 of "wifi: ath11k/ath12k: reset and teardown fixes" v2 [1]
and replaces it. 1/14 moves the lines that "wifi: ath11k: dump TX data
before DMA mapping" [2] has as its context; whichever is applied second
needs that adjusted.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- 1/14: new, set the frame up before it enters the TX IDR (hosted
  Sashiko).
- 3/14, 10/14: also skip the entries the WBM marks with its internal
  error bit (hosted Sashiko).
- 5/14: new, read the station under base_lock (hosted Sashiko).
- 6/14: new, the same in two WMI events.
- 7/14: replaces v1 4/8 "wait for the data path before a station is
  freed", which waited for a grace period per station (hosted Sashiko).
- 9/14: mark the peers the host uses instead of looking them up in the
  hash tables: a band change takes a peer out of these while it is still
  in use, and two peers can share an id for a moment (hosted Sashiko).
- 10/14: count the release source in one place, for every entry (hosted
  Sashiko).
- 12/14: new, the retry of 1/14 in ath12k.
- 13/14, 14/14: new.

v1: https://lore.kernel.org/r/20261218115251.1475297-1-julius@bairaktaris.de

[1] https://lore.kernel.org/r/20261219055956.3803827-10-julius@bairaktaris.de
[2] https://lore.kernel.org/r/20261130103746.1072617-2-ooonea@gmail.com

Julius Bairaktaris (14):
  wifi: ath11k: set up a TX frame before a completion can find it
  wifi: ath11k: take the radio of a TX completion from the frame
  wifi: ath11k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath11k: free the TX buffer of an unknown HTT completion status
  wifi: ath11k: read the station of an HTT TX completion under base_lock
  wifi: ath11k: do not read a peer after dropping its lock
  wifi: ath11k: clear a station's peer before mac80211's grace period
  wifi: ath11k: clean up the data path of a station whose vdev start
    fails
  wifi: ath11k: keep a peer the host has not deleted on a peer unmap
  wifi: ath12k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath12k: free the TX buffer of an unknown HTT completion status
  wifi: ath12k: encapsulate a TX frame once when a TCL ring is full
  wifi: ath11k: send the queued management frames of a removed interface
  wifi: ath12k: send the queued management frames of a removed interface

 drivers/net/wireless/ath/ath11k/dp_tx.c       | 115 +++++++++---------
 drivers/net/wireless/ath/ath11k/mac.c         |  25 +++-
 drivers/net/wireless/ath/ath11k/peer.c        |  27 ++--
 drivers/net/wireless/ath/ath11k/peer.h        |   5 +
 drivers/net/wireless/ath/ath11k/wmi.c         |   4 +-
 drivers/net/wireless/ath/ath12k/mac.c         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c |  65 ++++------
 7 files changed, 132 insertions(+), 110 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

