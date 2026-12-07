Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672383;
	b=G+QpEg6emSp6ZnoILwV1r9CrVVIKEjOs/ylB7gKUNnX/YYsHe/+VwuUtyFEyGuj02EST
	 /b2c5tcAHkhmeD9AYGoBQ286qA9/OaIt6DWrMIKSB9KrLWl9gV89gEIexEK+aNE/2Pohj
	 456M38+Z9WuGjpjoAmVEuhcyuj5TWUw2/IGeBR5uiVwTk+yAs8qtPCyuvY+zpyHT95Mh6
	 c6w3ucuZdtoIN8GktdNcyLK/nBwhtlGQ+t2dbaxFtcnrhB9KNgziQ2Fb0OXTIkS5E2nau
	 9H1rml6+qyxqKokTTpHkiDtx1mPYQh8EEtx29HjAe58pcS6DTvMeDCmhX0sH/tFaxGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672383;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:
	 X-Clacks-Overhead:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dS6TFju3er8n94sqELrMpAjqrq+rvmaCHDazJdnOP8M=;
	b=p04IqAbt5AKTWX7qFVFHQGd2Zj7bdt1OTuTYatFdZzj98kK4RT8FR901PKF+h8/t8eLZ
	 hExJ1x46x9W9L9dn8rau9VomUglAjImhwBtQrgBe6zblsufRdrmr+ghAeuABHlJ2Ssntr
	 k0tuej0yQ7x3a5/yGV12KWj7/1jbEIB07QNpu4eb2nxYJ0IEZBL0Q92DcpOKYsk09rwRO
	 ICsexBz//W8RGYO0QR4q5twjGanhSLFJd+ihpeJyhHlTJGVVUWN70RqWdP8ikBjYI5leQ
	 AFDai7qMcyqe6x22NVxoTtyVV0MP+KxFbvcVn5c3mpwo0x1djQeY60z07ivlud+4cfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=aH3ZvfuW;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CEF606A31C
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CEF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=aH3ZvfuW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796672380; bh=gFdQadpj4tDNGwlmtZ6Dw6LttjqARyrBb1jc5lk+YJc=;
	h=From:To:Cc:Subject:Date:From;
	b=aH3ZvfuWk1acCdovu85SkeFFgacTJoJceFN6qVmKWL78d1+3fvAJ6LMLFboay9T53
	 0rYRY0RjDzYMYSW0FH1Qz5RJYv8oDb1wic3vg+ampwQo1fPJpetGsyiqQq/bIAf3R2
	 ywACwz3jpzkypHcl5bYgb8m24fIgaFK4GQHgry3q+ZSL7b5irFqtaZhjnpxtySOA5a
	 S3HO2rXUmnVcIcjgwBV1BkfHJTNEkN+PUQePxWw9VnH9c4LWfaxVqe0x+Q/ZwTI6cS
	 963DN/d0+7P01IQJrSzxkfHesVaV0n3w9+GmM56Cpgq/X+L1c2Yb/zWZBG+RjCD5em
	 h21LNCqyEg9yA==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Subject: pull-request: ath9k fixes
Date: Mon, 07 Dec 2026 20:39:39 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87ld60ubgk.fsf@toke.dk>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Johannes

Please pull these ath9k fixes for the wireless tree.

Thanks!

-Toke


The following changes since commit 763b13f622e2758726e8e3ecaef819db8fa0430a:

  wifi: ath9k: uninline ar9003_paprd_create_curve() helpers (2026-11-16 13:=
33:08 +0100)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/toke/ath9k-pending.git ta=
gs/ath9k-pending/2026-12-07

for you to fetch changes up to 2a37d6b7cd539aac9ffc25a201a1031d1e17e003:

  wifi: ath9k: don't check CSA completion on station interfaces (2026-12-02=
 14:52:50 +0100)

----------------------------------------------------------------
Pending ath9k changes for the wireless tree, 2026-12-07

A bunch of smallish fixes for various corner cases in both ath9k and ath9k_=
htc.
They all seem to be fixing bugs that appear in unusual configurations: mixed
sta/AP configurations, clients that don't support HT, reloading of the driv=
er,
congestion at the USB link, initialisation failure.

Signed-off-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

----------------------------------------------------------------
Dominik Engelhardt (1):
      wifi: ath9k: let mac80211 handle filtered non-aggregated frames

Gaston Guevara (1):
      wifi: ath9k: don't check CSA completion on station interfaces

Mehmet Fide (4):
      wifi: ath9k_htc: clear csa_vif when a switch is aborted
      wifi: ath9k_htc: count a frame as queued before it is sent
      wifi: ath9k_htc: do not fetch the beacon of a finished countdown
      wifi: ath9k_htc: free an unsent frame with ieee80211_free_txskb()

Miko=C5=82aj Pisula (1):
      wifi: ath9k_htc: fix use-after-free of tx cleanup timer after failed =
start

Rosen Penev (1):
      wifi: ath9k: don't re-request the LED GPIO in ath9k_stop()

 drivers/net/wireless/ath/ath9k/beacon.c         |  4 ++++
 drivers/net/wireless/ath/ath9k/gpio.c           |  2 --
 drivers/net/wireless/ath/ath9k/htc.h            |  3 +--
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c | 36 ++++++++++++++++++---=
---------------
 drivers/net/wireless/ath/ath9k/htc_drv_main.c   | 26 +++++----------------=
-----
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c   |  9 ++++++++-
 drivers/net/wireless/ath/ath9k/init.c           |  5 +++++
 drivers/net/wireless/ath/ath9k/main.c           |  4 +---
 drivers/net/wireless/ath/ath9k/xmit.c           |  6 ++++--
 9 files changed, 46 insertions(+), 49 deletions(-)=20
