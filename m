Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710634;
	b=zix1QwFlaRjqFRjK7pSMl8md1qZU7fG09QLcW2dIIJjZ8DUzB4m9D8h6IWgGR67AXmsC
	 dV8j0qgpAWU+Ke6KGgyAnmvedy+EjCFKWwq6Z/2Fws7tM+2Vwp+5DeGWe1705/5Hi3mHP
	 84xB3JNMuoeWuFi+E1Ic2w66uXNeWraZiMRNFdWZJhU8R3j4jAi5qfmJOidBDvjmm/yyT
	 cNgxX5xLBc/3BitisP7P4f637oRakktrhwwFW/G31P8WqrEt10NiAxF5qQ+BCKF8yYcN0
	 EpLeHDI7akkSXs45SKVMtf6/RS/VKy8mz8tjZ0r7jM/mAfLcvR2g1XepUNp/OWuA2OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=oc/YhPnTEvpxEE1BnfsSF/OjQYTu/xpimfLPH4resm0=;
	b=VIltbxE9FxwhuijEA+H+X6gpumz/SP/BoWvRNIEQKCSl61IvUevQm4HvzxiLJbawJA2l
	 j11k3lOA8gQya3c0nmibjPoHJWDs2X1yieOioWIsKYqVuTANYRKj9DC9lpkNLtM6mWFrh
	 Rr+mRfIRrmfCJKVLZuoutuD+4auPGaOCEe7m4oFzS93DaPEypv3hXMPqbE5c3lWS4//Qe
	 rKY0k9h6VRlOFAqgAoGTT8UPTaQB8uU/+E6BtAE4mSwMWawsIsLbpvs3LP2Ajg31hFShz
	 7FE0ptYiBpRVsrfrPDBCMq584VrZC/hQARbsKDmu/TosLHjMbLD9QFyhW/yMoOnMh+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=kaB184ab;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71EB606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=kaB184ab
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 8450D240101
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 10:50:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798710631;
	bh=oc/YhPnTEvpxEE1BnfsSF/OjQYTu/xpimfLPH4resm0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=kaB184ab/MiEPXGO9ANhiuPck2EzjkMuch0p+/chsyn/DrLlb6lWJLUGX/GRmi3re
	 0NyN47MkBtQwoGn8dNkMrNJ/KwYfaUFr9TSQcBsinDpCDvc66vA/IzpwOTAfBsh0r4
	 6bmMdJ6/t/k1QJgS4H8RTzKEDeWGcpoqvJcVRNz7I+gIVWWBUJjSjjMl1cTGMxkR7J
	 jaByxdHcmFJ4EREG8OITANIIzNXGFRd8LY2WWAjfyx5kbvGOfKVWiFP931o0bYobmB
	 0Py+nwXogeN8vSAJD/+DLGDxI5QUnE4bAwtTxWQk6fCBJkKe8lBZbWA80rA7kiAy9d
	 IcBPYGFC6ht1g==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k0Md02Z8fz9rxB;
	Thu, 31 Dec 2026 10:50:28 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Subject: [PATCH ath-next 0/3] wifi: ath9k: keep the receive calibrations running
Date: Thu, 31 Dec 2026 09:50:28 +0000
Message-ID: <20261231095016.592402-1-nick.hainke@posteo.de>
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

Three fixes for the timer that reads back the IQ, ADC and noise floor
calibrations (ath_ani_calibrate()):

1. After a reset the new calibration is first polled up to 30 s later.
2. Disabling ANI through debugfs also stops the calibrations.
3. A radio with only passive monitors never runs the timer.

An AR9280 has no IQ correction until the calibration has been read
back. In my lab tree a monitor on channel 6 decoded none of 1000 probes
at MCS 13 on the first attempt after a fresh boot without the
correction, and 88 to 97% with it.

Please apply "wifi: ath9k: drop the power save reference when a
calibration fails" first:

https://lore.kernel.org/r/20261227163001.18194-2-nick.hainke@posteo.de

Patches 2 and 3 let the timer run in more cases, and a calibration that
fails there hits the leak which that patch fixes.

Tested on ath-next on two AR9280 (PCIe) boards as station, access point
and monitor. An AI coding assistant (Claude) helped to find the causes
and to write the patches.

Nick Hainke (3):
  wifi: ath9k: poll the calibration again after a reset
  wifi: ath9k: keep calibrating when ANI is disabled through debugfs
  wifi: ath9k: calibrate a radio that only monitors

 drivers/net/wireless/ath/ath9k/ani.c   |  8 ++++++++
 drivers/net/wireless/ath/ath9k/debug.c | 10 ++--------
 drivers/net/wireless/ath/ath9k/hw.h    |  1 +
 drivers/net/wireless/ath/ath9k/link.c  | 27 ++++++++++++++++++++++----
 drivers/net/wireless/ath/ath9k/main.c  | 16 +++++++++++++--
 5 files changed, 48 insertions(+), 14 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

