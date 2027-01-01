Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806849;
	b=UYYGVYfqbKQwYJlZSpYnOxAbS9d/2rriHnEagWA+SLD7AxxJhJpGpevxkRvJotUQzFpj
	 na+dquFPdN4RP4VwZvn1TIFoCEpaEvU2rkh3uVv/XmZ+3toOtUmtkEy6j8SxVy/OBj6RK
	 nH/V1U+12Njp2ZYNIhUs2vEmumMDKJd8hdSx1d95aFHcwi7uGYv+nIyUtttxiJFhcCYuN
	 AGIbpgOksTwgHuSSiC/wQdx8hYCvq98B3Tw78FYAz/Px+ukzp9G+NhspFlOAYsjF8Yamr
	 3xPNf0wQ3au4b9DsdWJLzZotcQC3FPiv3yXs6CGd0VlYRQ2ZkXPjq4BBVGuvtGLa2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=sdHLDO1yEpi5EyaicDfGm9fH8x95cYR3Hz7STlRDcS0=;
	b=CW7C+sf2qvvasTOtG4Ru2rJM+CCrwq0rvrCplvBZ5qSsPRK0gEqhe9YbauQeuTPyaamI
	 uZhYayJgXuJtRvfCB78qmX7nazbNdypPBADUkOfAM+ikvEgv8ItfJInIqPoxoVVxcrZq3
	 PezKQDp3L0feil9wHRpDe/AZE15jvRlhrwe8GM7B6rbYJTVNEVJSQf0iNkQifpviioRpb
	 FQWQStr6QBVoXJEsiRi7IMHeZqszG0z620fDW3wo4B8hlJqC5/wUex+cVrYq9OICmu+ka
	 jRB/c5/sRBAVab4ZwYRnnKzMVQRA/wF/9UOxnfStwPa4zkLByRNS1EJfeDORTMx0/4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=L+wTMvyS;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFF4606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 12:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=L+wTMvyS
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 0D45B240101
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 13:34:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798806847;
	bh=sdHLDO1yEpi5EyaicDfGm9fH8x95cYR3Hz7STlRDcS0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=L+wTMvyS324ezvpq4xIerTsgmNi5Yx3OLdARMSbqTrL4Srk6U7XqoChp03XZAUWRu
	 jLbhpziPOxum9q+QnipzxKXBE/Bg2G7ZRdQX6shSW1ct1H041dvuWhXVEACJ/gQaDt
	 zd/9VJ4MSrJUNZqTksV03vkapWe2VDpT2QgThkDUosU+vr8Qx0ozs3NgxJf7J5L9wi
	 JyFlV7LqvomaZtsTQq/hOEXX/CfxUb08lmqJ1Xm5nbDakNFqgfhGrHEUJvWkQVXK+W
	 5XDM9FrYjINKJ4o1RBtUpBQHGeGiaZ1EYrzh/xX2FrSS3U6+MWe81T9ictPjtV0ZuT
	 jPqt9cqb6iHkA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k13CH41Zjz9rxB;
	Fri,  1 Jan 2027 13:34:03 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Alexander Wetzel <Alexander@wetzel-home.de>,
	Manikanta Pubbisetty <manikanta.pubbisetty@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jason Self <j@jxself.org>
Subject: [PATCH wireless-next 0/2] wifi: mac80211: two lost TXQ wake-ups after a queue stop
Date: Fri, 01 Jan 2027 12:34:04 +0000
Message-ID: <20270101123354.162922-1-nick.hainke@posteo.de>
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

Both patches are about IEEE80211_TXQ_DIRTY, the mark that tells
__ieee80211_wake_txqs() which TXQs to wake after a queue stop. In
patch 1 the mark of the vif TXQ is cleared by the call for another AC.
In patch 2 the mark is set after the queue lock has been dropped, and a
wake in between misses it. The patches do not depend on each other.

Tested with ath9k on two AR9280 (PCIe) boards on wireless-next with
KASAN and lockdep.

"wifi: mac80211: wake TXQs of all ACs with fewer HW queues than ACs"
(Jason Self, v2 of 12 Dec) changes _ieee80211_wake_txqs() for a
different case; the two do not touch the same lines.

An AI coding assistant (Claude) helped to find the causes and to write
the patches.

Nick Hainke (2):
  wifi: mac80211: fix lost wake-up of the vif TXQ
  wifi: mac80211: mark a stopped TXQ for waking under the queue lock

 net/mac80211/tx.c   | 8 ++++----
 net/mac80211/util.c | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)


base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.98.0

