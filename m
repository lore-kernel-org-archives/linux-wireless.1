Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682916;
	b=mm/+o1RK+fDE7aXVDMv5dgDddFuq42TuT7ZLfUo9VvD8AibyinMIusL6jmtdjPPymZwG
	 RDoM68GGU0T5WliFcM2d3DNvnDrJDHUmsCwHQCT3IL4QwDaur3enxPqY0YXregFMjdJkX
	 KrGUNOat1rycgujRZdeukQ1JGOGUKAJmyun9wUgA31NgB2mFXyN1ZWhGb/NAaKpQ2dPQT
	 Nc2g2LLwtFsx39leUJcesgWPPruBk5B+1vfu3jDpUDpGJGDMdVpTDvgyFPZ+Fquceidh0
	 iRmlTYdEbY03qgGvmM/I/Lnk0E1/qOi/FJ6zoJSR9/eJyTRUcqOhCaR/by5LqIv2bKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rORllWoOT9uuBMLenQqhXtz7K5TlYV1mpQMcOnkayEs=;
	b=W/d6rQouYsV7tjlv6nozRcGLTK+FE2eMRqUJq7GfqjgSkKoltONdDGU+q1qNIOaTiTe6
	 mEbKWIbqnm2D0mpSwDpYd8bqJbEXi/lqfIetvdhs3YMe/sw0Zjaq1fPGgjg8PpHtergaF
	 GYhwZQcZvop7iC/RAMuf/QfC1bbMzrcR7UjncZTcXt5hvnmnXNk+HeV804LplTg7Z53T/
	 H6GcyrrsLHWRvo+E81m6on7ZjTVqTIf+Lp46RZpHUbKSlpuyWBCO7Bv5rrY8WqvEyF5PD
	 eIqv/sHBFhQqmMyYaD8TfeHBF++VZ8ZuN4B7cHmwcwjta3WQZWS+a93/qV2KMoDf9+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNsEdp8y;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15462606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 12:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15462606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNsEdp8y
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so17015305e9.1
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 04:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682914; x=1798287714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rORllWoOT9uuBMLenQqhXtz7K5TlYV1mpQMcOnkayEs=;
        b=SNsEdp8yX8Zr1qcef2aWXWYK7h/WU4Da99mip77stn/Qz3uuC3NEsb1PgsAam3KHFL
         vaRU0us2iRJchEUOGhiM6DL12r8pKkxBHMLVig5RvLxXbxkMhrkxQK+11mXJXDZBbTuq
         Q8WFtALBoBu2qAvUdyLIDT8ZKObh53iHQGfxXzmBw9Td/exwDrks0J7hUO1rzglhCLQV
         3l7ySDCujX8P0wZLaAT0yv5kNUbJD5k6id7zS82snNOxmJWevdfEGW3OJNtGwmAbisM+
         v2RGShmTnL/cs28B8DnKNfh90cvEnRtK7Q3dysyJDKrg6GUva5z1qnY2kxSaOD9LhUTB
         oZ2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682914; x=1798287714;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rORllWoOT9uuBMLenQqhXtz7K5TlYV1mpQMcOnkayEs=;
        b=WEIfYLeri0gbV1bG6atbA51mH/GFVascKG5Tz5GTqlR+EgivAOEaint5JfHW81GNpW
         dOyv7bYlRTZwXvnzcVYMZhn4Zw9+raW5240XeLK9yFvzpJkEqnAMoxyrjfFCC05VaEbl
         y/4CtinbshUbdsvN6twLKK2JKMGqagj0QLJR+sU5jrmF1nuAt3UJc/b7mnocK2YFEyK0
         M8dAtWVrirshCVnpwBuxUmjGA+EAsNEBwMgC8/QFIVP48i40uJP9GV2MQVeeFVWmgiGC
         bxZyZxBA/HjrGV3PzpPAfQtVRXs3NLNbo7xhfxdsjO+nv5rlK3dQ9qMFojF740ocu8kP
         0l/w==
X-Gm-Message-State: AB4q+uFaryMkIphK6N1BEpJIDCn8kyhvmIB9XYiIVdBpfrWzRZysLKic
	qyRU5/W0jQkKfVB6obaB3+VZHDECb2/PN1NKfreemc0O6gvnmu10vpFSHuVwW8M=
X-Gm-Gg: AZFdTZcUAgVbU0VJpvtUGqym6NnZBLbR9b/62x/TKcGEnfGfYG+78alwQew3eYpA//1
	8pMhrADyb0Z34/OcJ/qwRQXMJxefFT7NeNrXNgtl4XgoG1F/WfsC0QesOILHnSVgvdf+fSwvnUd
	tNiHuNhw2MvTkfPPdlccNa8Z4bv53+waauoT7zjs6lteQ340usNxm3sRUVgRL9Zbcni5q0AK/1m
	ndecaWvkI2WLUCbmunKdiD9i/MK5J5IaDeM3oCJ52LRzJws9XebUSQwTDRn0bqdMN35cqRHh0E8
	dUi3ZeAKFEo/P256lq4879KjTLtxsIWxjQs5g+uruweD/6FxjMxp8N00dUjn+AUnJWFj3ntIGjL
	mmApBb0irr0aHaRyP/ythi713xP4iINMOBqoG+PXFsZ5qlJPCH8Ppi6UZm56djRkaRTqLAcxY4T
	U9sb7s/JeNn68FRvzJYavd9I1lvvZa/zTeVgjiLi2TvgWhXJ3X5l3AVi92Wa16/8cUgWKDAp2Bn
	/qzU4eQoyH9ywgsaduWr6wb8y2BMzBWl5H6VaANnPewkJgP+FFwXmuooVSNKX+2b0rnYikRbs8Y
	1PyzfGiJm9NfIylDSIQ8wbUDEwyKGmhR2nOwZggTnC8k+NjYnERKDiweBqJjrFTEvnZ4Ru0SkK0
	oAY2BgioZ0685oHYjH21P+/ZzcFjHy6ibcHt7sW2wp+PFi2V6ihWgjan1p4GEeZshhg==
X-Received: by 2002:a05:600c:c173:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bdb257a0e0mr21992515e9.33.1797682914292;
        Sat, 19 Dec 2026 04:21:54 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:53 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 0/7] wifi: ath9k_htc: fix a timer use-after-free and cut WMI round trips
Date: Sat, 19 Dec 2026 14:21:38 +0200
Message-ID: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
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

One fix, two debugfs counters and four patches that remove register
round trips from a channel change on the USB devices. This is the
follow-up named in the cover of the previous series. The three groups
do not depend on each other.

Patch 1 is a fix and stands alone. A fatal work that waits for
priv->mutex while ath9k_htc_stop() runs arms the tx cleanup timer again
after stop has deleted it, and the device is later freed with the timer
pending. It is a second way to the report fixed by commit 176a947f3d98
("wifi: ath9k_htc: fix use-after-free of tx cleanup timer after failed
start") and is still there with that commit applied. The fatal work can
also be queued after stop has returned, so the timer is shut down at
teardown instead of reordering stop.

Patches 2 and 3 add counters: WMI commands issued and timed out, and
frames dropped for their length.

Patches 4 to 7 cut WMI round trips on a channel change. 5 needs 4. 7 is
limited to AR9271, where the skipped reading cannot change the reported
noise; on the AR7010 devices it can, so they keep it.

Testing, all on AR9271; ath9k (PCI) is build-tested only. The
measurements ran on the series backported to 7.3, the debug objects
test on this base.

  1: with the fatal work queued inside stop by a test-only debugfs
     flag, the timer keeps firing on the stopped interface. On a
     kernel with CONFIG_DEBUG_OBJECTS_TIMERS, unbinding the device
     then gives the report quoted in the patch; with the patch, or
     without the flag, there is no report.
  2: the numbers below are read from this counter.
  3: with wrong-length frames injected by a test-only flag the counter
     rose by the injected count (same patch on an earlier base).
  4-7, patches 1-3 against all seven, two alternated runs each:
     110 monitor retunes: 187 -> 182 WMI commands per retune, time
     unchanged. 10 passive scans: 1473 -> 1119 WMI commands per scan
     (-24 %), 2.16 -> 2.05 s per scan.
     171,243 WMI commands across the four runs, none timed out.
  All seven: 20 interface up/down cycles per run and 10 minutes of
     continuous spectral scanning, 199,680 samples, no kernel message.

The patches were written with the help of an LLM coding assistant
(Claude).

Nerijus Bendžiūnas (7):
  wifi: ath9k_htc: shut the tx cleanup timer down before the device is
    freed
  wifi: ath9k_htc: count WMI commands and timeouts in debugfs
  wifi: ath9k_htc: count length-discarded frames in the RX stats
  wifi: ath9k: name the register multi-read limit
  wifi: ath9k: check all tx queues with two multi-reads
  wifi: ath9k: batch the read-modify-writes of a channel change
  wifi: ath9k: skip the old channel's noise floor on AR9271 fast changes

 drivers/net/wireless/ath/ath9k/ar5008_phy.c   |  2 +
 drivers/net/wireless/ath/ath9k/calib.c        |  2 +
 drivers/net/wireless/ath/ath9k/eeprom.c       |  6 +--
 drivers/net/wireless/ath/ath9k/htc.h          |  2 +
 .../net/wireless/ath/ath9k/htc_drv_debug.c    | 25 +++++++++++
 drivers/net/wireless/ath/ath9k/htc_drv_init.c |  7 +++-
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c |  5 ++-
 drivers/net/wireless/ath/ath9k/hw.c           | 41 +++++++++++++++----
 drivers/net/wireless/ath/ath9k/hw.h           |  2 +
 drivers/net/wireless/ath/ath9k/wmi.c          |  2 +
 drivers/net/wireless/ath/ath9k/wmi.h          |  2 +
 11 files changed, 82 insertions(+), 14 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

