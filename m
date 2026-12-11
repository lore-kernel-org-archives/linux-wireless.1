Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953887;
	b=3aXNST11cZVGBQFyBPuIchboKSs+vkYm8plwMDu4s0jKK468dfgd8uLHys21ToDc37/i
	 FLRYiY/oLUNQbOiKkfVt356O0CVfUnbGO0ORynlbxN9dPHB4UMXtU+jO4ol6dQHrEHVGr
	 OwUVB+JMSg2+BK+9VhEKFa5lIsT25rj8Ex+ggFuj3vYgrhGL2MK2tFkTIjR0IHkfuG7lz
	 YUdCv0swtrmbnTATkOvgoIroZPhDLmHcXS/1QxniPc4DUP0dt19S0C7yc1iFAlHo24SHH
	 yDsBTVOMpabh6fx0FLOP9L0ZOugl8ZkgmMKKVzyDP7d3MohN69e/3Yaw85yFXSvHUfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fc4TeUOlgbM+bzdbGB2+nYFqNdsKIvPvf9UnPU8Ybyc=;
	b=5Z3W8aqVorlOBvBf05TfJ3+pyeZA5OldFxWQ7ik9mIopc0VyDPeIlbrlHXYbj6FGkEds
	 jgatZwkiX5Nm00VLySTVfj9deNT4yvkHrfG8IA9Rx4ssiL4tahTA6rfV27sK7GFdWPBSX
	 ACNyAiubk+bV24vp2F9BppxaYx7yNg1qpe2fyCIZO3gw7n3LbnnygGLJQXXYsM95Md8wA
	 Az3Je7LwbIWyF1FUtytSLWZdfuUiI6PRSTnNBO0hIiYXwmedjWni64vVskJgCre/VBkkz
	 9fPHlpQZOSR0mAhJTswa48jvI1kUkIdQjL/1I+0yMf/1eqcGgGxT5WaVM5qxaIQnFJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thsXpwZJ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD3B606A69F
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD3B606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thsXpwZJ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf7625cso398603eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953886; x=1797558686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fc4TeUOlgbM+bzdbGB2+nYFqNdsKIvPvf9UnPU8Ybyc=;
        b=thsXpwZJh2qZwBlQqF3lM8EybmTG1MPZs72mmbwULXQGBDcJw2aMUvUcsGE680m299
         aZUV0jtUyxvXqW8UrYyNI/5cTmoFXzXO7oZzjHHUVW8izu6QaiSEtLA5gxsGdrxqHCKD
         BPpbRPr7tw0iIS9faSkU2KjPYqASNiiGv4TZpoNTCwuDEM1a/G8td53/rGpB4gQ0rRUe
         jK2PpZUhRXFt3xwv/31mHt219GuGFdoKLdKdQVvoEM9Oe8uLC0wGOkBPfpm1c6PEeQcy
         4CWpQ5PO/+rEJuk+Z9rhXy13Fw36wLPUkt71SKq+vLp0H6vG8QZgTaNFLNjTfnlQcl/h
         RWCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953886; x=1797558686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fc4TeUOlgbM+bzdbGB2+nYFqNdsKIvPvf9UnPU8Ybyc=;
        b=DE0rwuwNN2vE6SWCxLMfrFi0fkpwa58LwzbkV+vV3L8a36YQdKORAvY+gsFiDOoJtA
         iD/UkuhOeO7FcZTAkF60WhAatpo2aZphak0qzgTWquTRtJffaXY5xSrlMsYuUbLfukMP
         4MVHdweQqxUYUBs9iN69Ph/PkuFns9Cm3cgewyp5mlc1JYys5ve0cPVvVKgY3J/6ll+9
         1mxP8YCzejXdZ9kkrEituw4rzAhXlP/yZ1WB9ZJzAAkE2jJcviZEPPgvXetDupp1EBtY
         zXa2gojdJVw7lQ8HJIX3sL+7jsRR/d+v1D2uLW8PY8JxD5OewUax+2Nuvt5Mg6LIDcBr
         rRRg==
X-Forwarded-Encrypted: i=1; AL+hErE12M9Jy5YI29NwADom7571nyMhU4tvoAjEhPh7Dl9CyL8Ix01LP4fVn5RwbxqXhGVFl9uXwTWmBDaVKsRqtw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDumRNPLcwtHUeD3jzzTcLnh2DPezjjS+lk996HGr8oOSVLsHi
	qhUIFBkCL83Si/Yr33e39vQ1hjiqGanNg9lpvLyaFEI0oVD1gjtfVQey
X-Gm-Gg: AZFdTZdM1yvW11NtgX84oFJLHIPxB0oS/CdvIhWs9vfN6rcFbZ5WM5nGuDatk6jKOzz
	7rByr29aIvFd9nlpQBUQa7BxHiX3bx2w7B2lJXF/ncbcKZNoVNClxY//SiU76ihj7w0qBeqw8EO
	RWaz5zbBB7dnKRsXaKwbdvHXNSUNxd+eAAfKvWdv0JQuHCN5l+ikyZYwBjzywEhDUZEjq0ju0uf
	DpjsydYuZc8/oNnpgvM8kTZ6t58WYsi+UjQTdviaujZCcqZxwEikIITOvpNxhozqHkL1f/wvy1q
	zZv7+pou1/U4uGJvsIt7K80f+uavMvqJmjz12oXL+rDpzlKBPH0+Cb966JNPErFyhCHm8Y3MVrH
	sJ9T+3+Ht+ShqC1Y9LCp78zv7nqpdwZMg4r0p1ANg79s/wlWzN2HmwdIZGgzKzne2RMQMpfPKSb
	SvgqXrJHB+NGH4Yuboey1WziAyWurvlShnk0kFX51XjiTi0s5eP3DyqitVrxPhi8tiSueyBw57T
	HDL3qb2RfOLOaa2cnIKIqynVABiEGkOQal+GJVU0Fnx6xkHbPKIv19JAI6C8/zGzaJ8W5kaKrZy
	spw9q+wfNPuStGsPonTEb5+1YHhjai78nMJb
X-Received: by 2002:a05:7300:6ca8:b0:386:b823:d6c0 with SMTP id 5a478bee46e88-389e34cab3emr874216eec.4.1796953886448;
        Thu, 10 Dec 2026 17:51:26 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b8d7bsm400648eec.23.2026.12.10.17.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:26 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 0/2] wifi: mt76: widen TX MIB counters and track PLE A-MSDU per device
Date: Thu, 10 Dec 2026 17:51:18 -0800
Message-ID: <20261211015120.2961638-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This 2-patch series fixes TX MIB counter overflow and per-band
misattribution in mt76/mt7996 debugfs and ethtool statistics:

1. Widen cumulative TX MPDU/A-MSDU MIB counters to 64-bit across
   mt7915/mt792x/mt7996 (fixing mt7915 signed-to-u64 PLE accumulation),
   round mt7996 Tx PER with 64-bit math, and print N/A when attempts == 0.
2. Accumulate chip-wide clear-on-read PLE A-MSDU counters per device
   under dev->mt76.mutex instead of splitting them across bands.

Yanghan Ye (2):
  wifi: mt76: widen TX MPDU and A-MSDU MIB counters to 64-bit and fix
    PER
  wifi: mt76: mt7996: track clear-on-read PLE A-MSDU counters per device

 drivers/net/wireless/mediatek/mt76/mt76.h           |  8 ++++----
 drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c |  8 +++++---
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c     |  6 +++---
 drivers/net/wireless/mediatek/mt76/mt792x_debugfs.c |  8 +++++---
 drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c | 47 +++++++++++++++++++++++++++++------------------
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c     | 17 +++++++++++------
 drivers/net/wireless/mediatek/mt76/mt7996/main.c    |  5 +++--
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h  |  4 ++++
 8 files changed, 64 insertions(+), 39 deletions(-)

-- 
2.43.0

