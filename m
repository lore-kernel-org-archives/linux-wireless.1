Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389040;
	b=sEyphUzfEbTSUb6v1Z67nNPb3uTgAaKORY/SKPUyToh0N+VlBJ7HuQWGrzZlej4BYTZu
	 IG5qE+NJGxQ67+NfFihZ2/fWDF6SbwJqK7rWy/aAp4OLFfByhh70Hoo9TYMVi+AhrXSPe
	 NtUI8cgfXPBJSN1EaS2lmNbvp/qWjBX5LkfNWArThZDDVPgCBhMPC5TAcBuYS3oFL09F1
	 AAdpvKSXYJiZ6ftWIOdCwJBOuu5WAq7IgFYKY8bdjyeViFXdEIfEZXHKc/Ut+taAUqA1E
	 N/Z5gA1Yl9a9olw9a+537f7AR3y5yTO+w2kZOmqKJcOwv6Xb4vLrpET/VX3viSr9+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=PLEfboRo7CcQ1a/utIyjt+F445k0xkRRkLHhRWCHNqs=;
	b=THSiK7GjHC6EYLIEsuo87+NQ1tAy9tfeQ1VAtdLXY5EW6JikI5EOg3UXigg/dhxog0LW
	 Hjuez4UTyYyUQIBz7NXbQoUozt2yFJaQ119VLYcbjBnLWemyXJaNHo7Vc2GRK0feQeNZU
	 gsS//WrFfEriPMe7gADWe5/ndBBugqRhjaZVjN1iwt3wDEio+BjpHFKxHvGcRguBL3m8+
	 +lsvSLQM+nipa4Kt3aU8fj7ksPEak0xS1j9l2Ch+P7xwu33bMoxTZYvrDDaj4h9l7HTxa
	 n/k6hjc1tcXlN1VrmQdP2K6yhep1rL5lyXsFvi6XBlZKu9E3YPCY3Ka8o37igzMaPkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=c2SNSmXF;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88886606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 16:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88886606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=c2SNSmXF
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id AE3D1240103
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 17:30:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798389030;
	bh=PLEfboRo7CcQ1a/utIyjt+F445k0xkRRkLHhRWCHNqs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=c2SNSmXFK7SHiAP44a4F90ZU/A/09esprsPs5jhS6RuoQcC86kWwoRQnAesOmoRlV
	 49IQc0WYc2DdOeN00xqQ3escyVn2xBirIAFes12lR1h1D1t1KVFBvL0aHA9E48VHYN
	 MufxEHpJxOzvDidqFvp51YEA2rlrFRT3GcHYxGDeLAs9LWa5yHNnFKUK4Iwvx6oVdo
	 PSO+nSY93kPbczdZABeXk1xno5vthS5tLjAPY1vaQAoKl+ofcEG86B8Af/fkKnADCo
	 3UM8xdHZyxxwINLD9cRXqkCsbClsii4poaNA6Aw+2DFF9Cy/thur0wruZTyUdvM2ra
	 5UJ+YU5xb2+aQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jy4hH6j0Fz9rxG;
	Sun, 27 Dec 2026 17:30:23 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	Sven Eckelmann <se@simonwunderlich.de>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Felix Fietkau <nbd@nbd.name>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	=?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
Subject: [PATCH ath-next 0/3] wifi: ath9k: three fixes around chip resets
Date: Sun, 27 Dec 2026 16:30:24 +0000
Message-ID: <20261227163001.18194-1-nick.hainke@posteo.de>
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

Three independent fixes for ath9k.

Patch 1 restores the power save reference that ath_ani_calibrate()
keeps when a calibration fails. Every failure leaves one reference
behind, and from then on the chip no longer sleeps. It is marked for
stable. It was found by reading the code. A calibration failure did not
occur on its own; with one forced by a kretprobe the leak shows as the
changelog describes.

Patch 2 keeps the RX inactivity check from resetting a chip that is busy
transmitting. An AR9280 access point with a saturated downlink (89 to
90% transmit time) was reset 10 times in 300 s, while every echo request
of its station was answered. The check now counts only the time the
radio could listen. That makes it more lenient towards a deaf chip that
keeps transmitting, as the changelog explains. If you would rather use
acknowledged transmissions as a sign of a working receiver, or keep the
old rule and only lengthen the window under load, I can rework it. Sven,
Simon and Felix are on Cc because they suggested the check.

Patch 3 brings a background spectral scan back after a chip reset. A
full reset clears the scan in the chip, and ath_startrecv() computes the
receive filter again after it, without the PHY error bits unless radar
detection is enabled, while spectral_scan_ctl goes on reporting
"background" and no sample arrives. Setting the mode to disabled on a
reset would make the reported state right as well; the changelog says
why the patch triggers the scan again instead. If you prefer the former,
I can change it. Because a reset now writes the spectral scan state, the
patch adds a mutex that the control file, the reset and the automatic
trigger of a channel scan take; it is in common-spectral.c, so ath9k_htc
takes it for its commands as well. Nerijus is on Cc because the patch
builds on his changes to the spectral receive filter.

Testing: the series ran on ath-next on two AR9280 (PCIe) boards as
access point, station and monitor, with only the wireless modules
replaced, and under lockdep. Each changelog has its numbers; the further
tests of patch 3 are below its changelog. The ath9k_htc side of patch 3
is compile-tested only. On ath-next each step of the series was built
for x86_64 with W=1. The tree with all the patches I am sending for
ath9k and mac80211 was also built for arm64 and i386 with W=1, and
sparse and smatch reported nothing on the files the patches change.

AI assistance: the causes were analysed, and the patches and these texts
written, with an AI coding assistant (Claude by Anthropic, used through
Claude Code) from the driver source and from logs and measurements of my
test bed. Each changelog says so. I have read and checked the patches
before sending them.

Nick Hainke (3):
  wifi: ath9k: drop the power save reference when a calibration fails
  wifi: ath9k: judge RX inactivity by the time the radio could listen
  wifi: ath9k: restore background spectral scan after reset

 drivers/net/wireless/ath/ath9k/ath9k.h        |  5 +
 drivers/net/wireless/ath/ath9k/channel.c      |  6 +-
 .../net/wireless/ath/ath9k/common-spectral.c  |  5 +
 .../net/wireless/ath/ath9k/common-spectral.h  |  4 +
 drivers/net/wireless/ath/ath9k/htc_drv_init.c |  1 +
 drivers/net/wireless/ath/ath9k/init.c         |  1 +
 drivers/net/wireless/ath/ath9k/link.c         | 94 +++++++++++++++++--
 drivers/net/wireless/ath/ath9k/main.c         | 22 ++++-
 drivers/net/wireless/ath/ath9k/recv.c         |  5 +
 9 files changed, 133 insertions(+), 10 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

