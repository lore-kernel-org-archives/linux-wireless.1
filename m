Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975000;
	b=YY9c7TEYVKKGjGVdqt4UFSvuoU5XGpMMXu901IWVfTThxxyBMem0uttpsEF+TERbe45V
	 H68K0zMsxbRMA+2unRRJjOTLArQXhxBwXyKLogxBPZggxhnA1n8D/7iF4pFAH3BMnxiSC
	 zHmpCP8ciu2MVgYycskEISl9CkvqMpqcNCy5rHlkovI+vjKIXHxDRBBf60nKNUpYP27IB
	 EAyU/kjwtDnD9bbC0nkieguICaZVs6fWxfj6HyFkITnTSjYe10lOjJ5zNEm0QEBe/DaKS
	 IV4ogO93jvSOTTzgUqBnu2PgVXYyD8FesUdPRqy+qPPQs5QT6FSzf8EToiOTCPf5dHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
	b=Pv54llFdTG4X/E70LW8d92KcVa+53bSxkqBN6Ujv/BSkOP+jNwh5fFWl+RxkNPDhjzYD
	 cL3uajiIlF8imybAiUiXIcZ9PF58YJizxmDJaVLZciG4Ub+MDjmsnjNzBMWWarbPG2HKL
	 MihnleRIw8hX4IV5Fl8g8U6wQaEdZvp41OhijJzQEkje517hOpHEAFra1SFdadw/GBTm0
	 DUuPlrFKCM8fmfOsF/BMCT1QE/DmnJ2bdhRfMlkSqKlLEI3szp+fZ7iIpyyzpZdCajj0Q
	 iw58MxPbB1jMQoE4l4kBnohAvwVVeHbG7y8FzHXLozaPkKzzTQm6tjHiPHo2Q/7FJ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oek0FPYL;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4F5606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B4F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oek0FPYL
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5678b92ac1so186583166b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974998; x=1798579798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
        b=oek0FPYLzGpi5gyX00nLM50wGZGbRE4Hcoa9KRRXZc7zHR9W0+xDdg4ap12NAknTjr
         FKc3fXy4ESlLCVuzN9XxM4q+NzWHhPWJ3Vf0HAy6kclfhvT+eeoKlTbLCr3V4kGYFb5v
         N1wcvPVJDKObzkCcXbadDX8dkXGnK9yObLtSkH6lhoe0xH0Cwx0RDD7PCubYQzTq/QfH
         MqIXGMJUlJgobG/lPUMR6WQNgROsPwkUqSYe1+X1OdxHEnVOgq/TDFcWxuVUBcNYSNfZ
         vaMP6SkrV+9ohrydydLhyx+PBHf9yAhws6zC9LO0Lu1oZ1tEGliN607hccEvF6DuMFsq
         N+TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974998; x=1798579798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
        b=LITGCbo29yWX+HNQg8hp2wPqv/beyp6NKsV4NcwEs6bhjLgEgGtZ6wSmjUZxZxJU/I
         y4NCY0bI85i9/u3N4MJpOOISkYXxH5GjjDf9IjGQRNsaqGLiRNKpSxn47w1KoEZDm7wU
         qjWFeptjI2SqSVetjQnwP8t8PtW2j7i0kbZFr86VYvwlbm54z+4Q7n5yoBt4d+wafo8Z
         eScq3RSHDay2rSdS0DQMIyNK3S3ojFOZ4l61CdvC6jtTxKHEKaHqxEIyKtCdCc7onXbS
         7ucts6fW097RPDuRsyoZAcbw05+0kkkQouiFhgNRFfaMghqvEmQN2BXXy1pJEm+ZxXaf
         iFiw==
X-Forwarded-Encrypted: i=1; AL+hErGasqKpeNsOvS2bmoZjcA9qeR67tRbaQMN/jYFpK2DKzMA9S9Iw6mi3VOt+3Or1XVqLWeoBZy45pMexkfZaOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0R5VD4wYDzeACV95tA6oYXEALnhBa2LzvmeQw3B+g6+6K0GTe
	bC++whPOSmWkNIf2fii+B5NR0ulEzMHnc1odQBEeOIM1WGwHOz4bcJxOAxJp4X49+w==
X-Gm-Gg: AZFdTZcvUPxZPEA8HStI3DgJD4hJlmJBVPZxjYXA8UgrTQ3vgryTk3/hdXPRFZvt8zj
	3Gu5aj5JeXwx8GaiIWEfYcIiauvG671HKBPCGGP4+XVvRZZLXhzGoc2K1543HjrM0TsxAL7MAfn
	8w/cwGlsY6pMSshG5Zu0GLDojNt8mDvTp9hmt9I0bhev4Qkmue+KFt54Pg9ysF6BgNzuH5wZgXH
	BmW5/cj9tjRYd6tQdtuKYVTxbqLFOwV55zpppc/uvVBx84anOeyWNs8PwjoRKnxc+LuH6VG1giQ
	MvLowowsTMwTysJAZYO8Y6aL7+QGq1PdVWVQ5Fg3rn+W/4Z164lwMbCbmYwntXWfvfVZggVJ651
	E52SUc/k/NUDEJS59lJa9PPotbyVid7cS+sMqgNlSi/2b+NUBh400QP+bUo0+5TgDWGN8nFIGyX
	VGSSNuiMELY83cfeH9Ht38KwH7baSpJEUOWIvNtOzFaqKMDD6bmlKjgR4UZO2LoKVtx0Cnmehlv
	kYDKAzcQ6vsY64pz0TK+CYFkn5aOheJHR20pOlGhyFxyZ9yvp7ECbZ9U1bu8s30sbyLQJXdojWB
	f5Shj7SEeaQzxXeX37+coPUvw0rcFHsmUgkLOWXbkoGFYnBWv9x6fIXcWRc2kU66qSAj+0eH2fN
	Bw3RvHpxLrOSAPLArI0NW1mQeH27Ks3UM/s6B/nAFO6mALElzoZB4YIn2nlI0G1fb6E+GBSWxlm
	Nhu6dlzOnlqcNSPxvyLkm9/Qq++VnpaaWJ6l0QUmlBY29bS9rUK1pqpHahQTmT17OImni3ERTe2
	ZMikcJ105kbNrozDQBCBs0w2pq84r5Cr3+h8Q/TAdDB843aSJuwh7fCmO13WoAft0+wpZBqLcyY
	gW2bHyLVe2tioMUCLVLyVJIojUlI5qE=
X-Received: by 2002:a17:907:3e0b:b0:c59:8939:43e4 with SMTP id a640c23a62f3a-c59ea811697mr229449466b.19.1797974997350;
        Tue, 22 Dec 2026 13:29:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:29:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 0/2] wifi: ath11k: read the calibration data from NVMEM
Date: Tue, 22 Dec 2026 22:29:52 +0100
Message-ID: <20261222212954.1594349-1-julius@bairaktaris.de>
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

Many boards keep the calibration data of their radios in a flash
partition. ath11k reads it only from a firmware file, so userspace has to
copy it there before the driver probes. ath10k already reads the same data
from a "calibration" nvmem cell. Do the same in ath11k.

1/2 describes the cell and the "mac-address" cell that ath11k already
reads.

Robert Marko wrote 2/2 for OpenWrt and agreed to this posting. I changed it
to release the cell after each read, because a firmware restart reads it
again.

Tested on a Xiaomi AX3600 with kernel 7.3.10 and no calibration file in
the firmware directory: both radios come up, and they do so again after
each of three simulated firmware crashes.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (1):
  dt-bindings: net: wireless: ath11k: describe the nvmem cells

Robert Marko (1):
  wifi: ath11k: support calibration data from NVMEM

 .../bindings/net/wireless/qcom,ath11k.yaml    | 14 ++++++
 drivers/net/wireless/ath/ath11k/qmi.c         | 48 +++++++++++++++++--
 2 files changed, 59 insertions(+), 3 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

