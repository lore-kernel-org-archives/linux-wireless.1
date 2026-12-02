Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173297;
	b=vBgKxZoa1iK6ZNPtlyZDxlWbgry+WjBWrfWNyycuRBLUh369Gw3vBPe2mriluI5IGDcN
	 1dK/NtGsop6VmRz4TWtlx5bb5Sa0kOHY4tBXO/e4eXaoag43bH9Z+MGPK2s0kdrVudf8k
	 IRfFJ1OtA4nNk07lV8PRjzb12VDuoQi1s4psm1oWhl54Xov0yvLL+7xJgTqE2Gc2cwOcN
	 bZf00j+jfWSy1E6OHZvqPQGi1B4IC2eOLki/M3u+R/dpsA923sNLXOwBDbpbjfgMaWEj3
	 9gBa1MFrr2/MQIZ4Wy1momercTUPmJF3HQx89+LLqOPTbtGUdQRjkYoIX+gfXwwcrPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cegj9lxYixC07LpbfJmc9TCNOlYfDOofs64XUuqLeEk=;
	b=DX/7q2m/WGK/flMtRIijBZ/rtlA9Bikx/CiBVWkqXQdd2M7BeQ+7H8XkxMBhJjDmMqir
	 Q5YlGozU68qo4QbbsJ3rhoYCWooxg/+UmC6eYVPrGbvxpQs/zGhvD3hNR9W4gJsac+jie
	 BUFaUKOHXIl1dISiU1/zjLCzwYXPKlHb1/q00TmFzBUit/8yQnPJAVQWbupKcD/vEs1iA
	 uajFaZMKDsxaQRvmh9FRLUFZJV+KjpDPdmcM3Wha2gVPcNkL0zu672DpZ67PoSg2fR3HG
	 eBZebU2EzE0mu5otDvq0JtE64h9HGeD5dOBl2cg3d6mn9Ukty+MOl3QxudYVZQMOHow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pyy7Xm8G;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4C9606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 01:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pyy7Xm8G
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso17372933eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 17:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173296; x=1796778096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cegj9lxYixC07LpbfJmc9TCNOlYfDOofs64XUuqLeEk=;
        b=Pyy7Xm8GjU2317ZTMWFZCV8ry0+oRNVzCnU1prV7iP8sZwfyUic2n5WP8K0G1/7hkH
         rZ3+j72GjvOLu8VWnzxIvrF/d1EuID6UG+xniI9xEsJ0s6kIf/Px0R6CMUxrhmVvH1tG
         XgE8wkFxsEgOsGOKuhvi2sbecBGVZBAcmwW5Ps7wg/WMep9Wh1G54fHl/tqHXPWm/9kW
         kVRhaka3mVamPRUsivOwZcsXoGmtx8g9fat3zJWwjXa3D/KbgGpzB2t0cG9ggUjaTsAj
         xRrl2CGKAe0IUJXJVDrhhtjHnoO01zE4IKuzSgyHUxaQb4bu2VA5As4ck1VSY1ufjMBc
         4CUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173296; x=1796778096;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cegj9lxYixC07LpbfJmc9TCNOlYfDOofs64XUuqLeEk=;
        b=TgatIg/AIJrbWHwFauBnsmdkZfZAv9NJvpOKB5oj25DYe56AseqA+CHHhVxWXybas1
         B0SkHuiqlmm9fso9dAgyg/4D+jqguvuzZbbHhubyssi2bvNWlk3Q3+yMH2CVEltQlLvn
         wfi90ES+u0D5Q/MtHXxvaso8HgtnBrEzsPUCEJ6pV5kq0YJpJb7XD45xeOvlfI+Jy3XS
         oYfIzHLMPZ3VpaYZWg90h3DQAylXvIg6JAK/3+5eXNWvclmswsL3LB+4eVctn2x6+Q+y
         iKYL8hAoMe4jIKOY4pV2Guff0UdLt3dkCh1IzrInsYFr4k1D+Yy/R5zGnFqgQ63gFqOE
         mFrA==
X-Forwarded-Encrypted: i=1; AL+hErHSGJyO55siP0DGDNYSHtfvynsojZDR7EStPwunbBeqYLJlp4CvIgMseJfDPgxLa3eRNBRoQIHPHUh7OehPUg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+DlJXPtXTVAVnokuENcz6FXNqfnbbLT3beSm1+nrqU+AbsGkt9
	rRjJQ6kWsflXAE5ISe/ORNMxkbcPwww/sQ+5domP+K2LzlfhbvfCkvpv
X-Gm-Gg: AZFdTZfYQUjNogSF4xq4vy2Xs2Kbu7Taruk1ooiOYdvwLedi2lJ9joZwb/orh3iD+G+
	k27JzGLinvHuIutJKaGjVrXsnvvZpALZXqFIN9tGpOYQZrS1wlF7so/DjW+a5epj511r/gJwP/O
	2+vnSaMqwViqTSOQSu1RQrK385N0KeqmXkE+RzBWCv3oec7cdIq6OCeODb0cMoSS5mbE21bxjnq
	qAh8X9vQkaUdTRu6kI18TyndCBFPyPDsU5QatcLxztapZzJ2/8jq9vRv37i/WHfbwvbC0g9lQdq
	9lzBXHuUXla+dXYPnARNOWvCZX6cqzjn/M3v2eR56qdTPcYrT/RKe/C46Z+u1GXObakQuk8/tGc
	U8sh6tSiYSDYVLfkfOnXw7XRm+G9WFVp0sN8Ls5e/U9K7ZsgO+YHzwX33EMGZ+PQOr7O9dBXM7G
	r+vjI62YzYNfOOvgZlSXO8+GiL9WBbhyOqe3vLTBVIu6pAgQKwCCZMg9294sxQfYXF7+9y/yGZx
	gWr/t2FRmX/Lq69ZpRm1jMxWI2RW4TSMm2LpAtER2UkuhJIk4Ec9faiKUNv+LUQv4J2xx1LKRW0
	VdntweE7d8OQLaXjz3rISdlQkFYUguVYO4LVIjl8BSMjUOYptfxt+g==
X-Received: by 2002:a05:7300:da13:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-386d0f061famr20486054eec.6.1796173295874;
        Tue, 01 Dec 2026 17:01:35 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:35 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76 0/3] wifi: mt76: bound the TXS walk by the head buffer in three drivers
Date: Wed,  2 Dec 2026 09:01:27 +0800
Message-Id: <20261202010130.442099-1-maoyixie.tju@gmail.com>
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

This is the same fix as the mt7921 and mt7925 patches at [1] and [2],
for mt7603, mt7915 and mt7996.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on the mt76 tree.

I used an LLM to help write the harnesses and these patches.

[1] https://lore.kernel.org/linux-wireless/20261129193131.3367661-17-nbd@nbd.name/
[2] https://lore.kernel.org/linux-wireless/20261129193131.3367661-18-nbd@nbd.name/

Maoyi Xie (3):
  wifi: mt76: mt7603: fix out-of-bounds read in mt7603_mac_add_txs
  wifi: mt76: mt7915: fix out-of-bounds read in mt7915_mac_add_txs
  wifi: mt76: mt7996: fix out-of-bounds read in mt7996_mac_add_txs

 drivers/net/wireless/mediatek/mt76/mt7603/dma.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

-- 
2.34.1

