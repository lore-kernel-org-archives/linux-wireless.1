Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008371;
	b=tczDF7JEpHqSgcBwAjBFi7dv+38pwrYwE8PLYcGXHkQDWPANYqqouZHgFOMjeuIo2T1J
	 XdbPMn1EyV5DuPcuLBhnvTO0fbI2luiqq6zO+uwI7HjZowzZ15mUVsyttLMkD5zyHzBhB
	 Mn5LV/CMSaXkjSdsUREG+rnNfcwAO9Au0Nv1+i7cdbV2TWVSHMipG8LHRQqKpDfvQ34S/
	 d4M2Eua0g/5Y4VhKQT4GBB/OZfNMcUHo2KttU68zZaYQDzAqFl5sy3O7uZO14IRWLzr1g
	 zB2a1JetpyN8DmilxrTXgG+gswnhko13XNE48J8XWll0H7GDxwqvfV+6b1/geXvRqwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+S8Wx1o6csWVP41xnftUT3Ynxd5U2IrMtnu/qMmeLDM=;
	b=IB3+TA7p8g2N1FW0bL1Gr7thihJ8GMsXnT82FagbBmU4AMWGhxvspOYUD8OUMnB3Pc4+
	 6S0N8wLGaTGFAShYrwFu/yBX/PdpwpEN/zk7QXVMpjMr8ReNyp+FFck6p+4X4zYQl6zZ0
	 2Dmud/P5W0qlMMXZLmr7ewZJu3k/1mWxvdsUKAkIe7X/3/AcPeTiT7gZxnNVRD3n1qRAn
	 L1pF2kaXmsxTREt4f/xfNASUG/M+OwWk02iGgIR5mIJ3RHzqu+2UaMYcgq9B0B930rd3T
	 H9+pFaXqCwa7+VD4aL9dFO2XZ8FusCVPK0oNAJQVNgRzc/xXKEUXdO8UIJeFjw6+uCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="I/8KQX3z";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2CB606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B2CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=I/8KQX3z
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ca0025c1so253665166b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008370; x=1798613170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+S8Wx1o6csWVP41xnftUT3Ynxd5U2IrMtnu/qMmeLDM=;
        b=I/8KQX3zOnpiQgepJT06IKg1BblOZWF3vzrxCCZS1f59QPbEUCEOzW1M9YUvoM/eeo
         CWyATbEiHgwoIPzxj/FSrM5XCFsbKJoySn1WSUjxW1WsSPLegCMeA3jgnPRsQBDx4u8w
         XMovS0ItFsZjb5nxvoNZCk6lCiMZLXxMO0/u+AaxulOLItC5L9ue2pmWAJtC8C7U6UMi
         FSqDCXNWhARLXwlxQx3MrpGjFNLr1svCbf4FEd2grp56oJ8scq5c9Z9o+D/NphJXNvCP
         9z4jiAXv6RDrFWg9QN934SAJw8SnMvQwpkchPAj3UDHMJuIfnMFhA58XKmIqxaKLtDEu
         Frvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008370; x=1798613170;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+S8Wx1o6csWVP41xnftUT3Ynxd5U2IrMtnu/qMmeLDM=;
        b=ikgVEr1uH1qoweAq6KdliZinKeOHAUb0x78XEaqcWOTn9+5dkZGBvCgLPHhHHf9pkL
         nwJpv4hlixcoRE0d/wAgd3VJGjVuWTKeBM0V9ctVfKH/WyLlXQjPn1WhD9+DTsDOmKKl
         5l4Fpl5kbemYcMfGsE/9r9vhFTZWALJ8b0VLJkSp9jVOcc3Qs3MkiY4qIvUSJy9leTe3
         27Gzw3tLtK2G37pghMVQG9N4ki0sC2xb6oMWTlgp/whDFkReCv61yvnPJtqVYj1KKs00
         k9jT1IshEvOpb2r7nJrizsFoYae0ysi8b1Js7fvEuCXMgNCb3NymUjHtJ0HQpki6ImBh
         WLWA==
X-Gm-Message-State: AB4q+uE1QU2jNbynsdxNOPAm9ZRKZxhfrrY2AuYMNfu799jkTYOQ/GjX
	CKTPrKKXDcTOh2GBaVnxrpRZimbQnogaE7LbZq4VnY65MCWX4/UH/TthI55TsHeq674LnqPzDRW
	O9CNP6t+W
X-Gm-Gg: AZFdTZct2EvXu6RtUnlKEcpveuCNYwTGDnwtfG0U4A+HlxL0ZN2UOd6f1mv5H2dqR8N
	OIWr2RKHE4g4B18xYg41zprF0GSWAthv8yO+fJ0OSSdMiqy1uJmJgoVaLUQKRpz6X+V5oXWqtoL
	D/D4TTp4QIGSL6EKDx4I00WHpxBA+VI51dvkoBYZoL/t10UF92xEAJj4PTRlbuUDsgeyxYTHRcT
	w/j+tkpa1EsA0SAXVCoNuV7ydqxPWZbhoWEKcYaIVGDDCBLKGQn/OdeznY78NA5wVc23eU47LWw
	d1ngD5f/gbJtVnHoaKUjlfhYTnyefyf9xmFmvf0ZkvGP/Ljg04bOweV+WGiAZtGYt+BDoeJf6qe
	5po7N0sboEngTfHfNevbc8GY3Q5uFfkHSrolzlVxgAmDCn7YyE/v/Qibv4crO7bCDfkX1odAyen
	M4j8snoW2W0d4hYIDPYMVsualck5OeLRTS79JythKRmKw0beZ+s6CeVJGy25KbHXpZl8bUVpV5E
	7LJgebgkyZfKA7bMf2AheqqV7rFhhJDVVAtq3HjbjpS0tr08D96OCp9TDrNIN8LpcopCxClOn1b
	7dJ/BYZyTrBXlUdv7qHcqdDM8YHDqfzKLGXs80YujKGqMj7NStJkFBTqhF4VZnjPZPurhdq4byr
	XF+NQIQCFnV+zfQ0OAqpSe2i0LKWUK1dPqBFRrQEfcUPZKCALaucqfqIDlyGyOphaflkZQFvsA7
	0pIETFnTCt0igPz33/58QHe5XgvgnMYUzyXVVv2poHESEc8HPioOub6Gtd6z/Nv0LYVDAOAwTo2
	ZKVivOLpple1FbpbfMr7htpGKwStxa8KnzaY22JxwgeRIWg4K3zWDc6KODbdSuE4uEmUhKNOWS9
	OlfGrTou8ZlhA3eXseMea5c8oFAA1k76Og==
X-Received: by 2002:a17:907:3e99:b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c59ea7d3b51mr348396866b.9.1798008369746;
        Tue, 22 Dec 2026 22:46:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm303738766b.83.2026.12.22.22.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Alexander Wetzel <alexander@wetzel-home.de>
Subject: [PATCH wireless-next 0/4] wifi: mac80211: hardware group keys for AP_VLAN interfaces
Date: Wed, 23 Dec 2026 07:46:04 +0100
Message-ID: <cover.1798007919.git.julius@bairaktaris.de>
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

The group frames of an AP_VLAN are encrypted in software, because mac80211
has no way to give their keys to a driver. With the keys in hardware,
multicast to one VLAN on an IPQ8074 access point (ath11k) takes 15 % fewer
CPU cycles per frame with 1316 byte frames, and 18 % fewer with 200 bytes.
All cores together are 3.9 % busy instead of 4.9 %, and 5.0 % instead of
6.3 %. Patch 3 has the setup.

Patches 1 and 2 fix what I ran into on the way: an AP_VLAN that is opened
before its AP does not get the encapsulation offload, and a driver that
once left a group key to software is not offered the next one. They stand
on their own. Patch 3 adds the API and patch 4 its first user, ath11k.

Patch 4 needs "wifi: ath11k: support AP_VLAN, and encapsulation offload
beyond it" [1], which is for ath-next. If patches 1 to 3 are taken first,
patch 4 can follow through ath-next.

[1] https://lore.kernel.org/r/cover.1797994692.git.julius@bairaktaris.de

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (4):
  wifi: mac80211: use the encap offload on AP_VLANs opened before the AP
  wifi: mac80211: offer a group key to the driver after one used in
    software
  wifi: mac80211: let drivers encrypt the group frames of AP_VLANs
  wifi: ath11k: encrypt the group frames of AP_VLANs in hardware

 drivers/net/wireless/ath/ath11k/core.h  |  8 +++
 drivers/net/wireless/ath/ath11k/dp.h    |  6 +-
 drivers/net/wireless/ath/ath11k/dp_tx.c | 45 +++++++++++---
 drivers/net/wireless/ath/ath11k/mac.c   | 79 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/wmi.c   |  7 +++
 drivers/net/wireless/ath/ath11k/wmi.h   |  4 ++
 include/net/mac80211.h                  | 12 ++++
 net/mac80211/cfg.c                      |  4 +-
 net/mac80211/debugfs.c                  |  1 +
 net/mac80211/ieee80211_i.h              |  1 +
 net/mac80211/iface.c                    |  2 +-
 net/mac80211/key.c                      | 18 +++++-
 net/mac80211/tx.c                       | 29 +++++++--
 13 files changed, 196 insertions(+), 20 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
prerequisite-message-id: <cover.1797994692.git.julius@bairaktaris.de>
-- 
2.53.0

