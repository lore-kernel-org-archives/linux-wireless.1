Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641825;
	b=RdmBARl/jXe1LfADQvp8z3EoHF4dilpYBvdsWcHAmOo5aPHf/A0DHMl3jGBg6R6v2SHD
	 jU3Ellal30W8SyXE0kAcg8SYzpcYXgkcNh5X8tj2fk0iL72FexxYe6QR5W54+bVr2qTXW
	 4qx3YHL3qtDVjZIscToAgn+kvbeHPJEEojuzmeowqCMbPzTPXngs1gcx1TU3cysMXZhGK
	 lVtvFbq7BmfyhyLhpL4D6B5hUQR+eD9RllPD1ntlrXDOyVTEv2Bi5+jIet6cKq5ZDHnLM
	 oaU/RQNTPYg6zS5jNtySBpw9ccf5WsYim2nv44sQtWDyTk/3YnFlk6v72YO/d5Y/a2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lEwZDw1P/1vVYWdiOzGcx0Tn8PAlv5o6XKfsTowFhyY=;
	b=fmJS87r3GP/PZBVFgjf80S6Gx7X7R7sEr8Kq5e8HrjbHhQUcHESMzhOKhvsXD9XsvFh5
	 FYeLPIw9FEoDfjdqjsJ1EJftrJhppR+4lAosTrq+GGQPqWB3DrTfH5OqlDC1doX69JQPa
	 BZbaaS+ukc9mI925Azd9q6zHoTOKYrDIE5CFQwOyL4eEG22fO9wlbyEL3vt9fB6yZzsnK
	 RwKWfpQq9B8dgvICvWsxld7L0CbfPd+fPM8dLCSRubd/oepiw61NqG8Z2rHWowE82iBVH
	 ePkqK48ke992HuJ4utsT7FuTNv4VMpKu/QD7G1mG1RjTeO4xbdRt/sD6vo10la+VYUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhxUiuLb;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236DF606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhxUiuLb
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2562940f8f.2
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 06:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641823; x=1799246623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEwZDw1P/1vVYWdiOzGcx0Tn8PAlv5o6XKfsTowFhyY=;
        b=OhxUiuLbUT5oqGcCl/IY720tmBySubhc1Y/QTuYTX653Pc58uApfHX464jPumdsVX6
         MuHDuwOazrQ7zZjkWRz5HigJK6OfY4/Hh0pIJrbLraCDUZCmDqBcLaV+stI0PE80NpiX
         So/TAyeRcmqY8CNI2+1JjchoAjbmg5MMT1+Rlxmv1itidQyH0aP8vqqgtrSIePGjbyH4
         l1vIQRrAhxn6kgTSp9K2X8bFkuxnzhn4TIIhArddmPMLj5W9Qxd9I+aNARa+VuPxwg9H
         H2Kjvl04zIAKMonUse6krAdP4h96nI/afk5SzLWujHUIrWgauJo09Wvo4IvJAWaQWCJP
         pQ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641823; x=1799246623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEwZDw1P/1vVYWdiOzGcx0Tn8PAlv5o6XKfsTowFhyY=;
        b=ugQd65+RUx0xe17GS6q+Tcp5kzuTXNbsPJyFS+rEtzKkbpRbTKhG5Oq1qIU8jPubDW
         LigxBITd1ITlHofqNSUAmZPFh9gQCbmpQr8ssDBvjjHhrg13WLo+VYvES+4SRsPIxO2S
         KaNUZidiRypw7OXNIMsbIPmw7jwUVb91BLV0B2XzMNPxYd/Rq3vcmb8Z8hKAFBEEBipT
         azhW6Hh7bzdngcQaGcRUk2PGnHCJJzU0UVWiV7dG2aalt8clNLwazuOyhW8Q9mV/t0Nw
         cFID79azl2vmG2uxfNOqoIh8un5QhOM7QBfXs63gm7KETxCs6faBYCYqX/0Vdr4cBc7k
         Y+QQ==
X-Forwarded-Encrypted: i=1; AL+hErHTOUS+dVSFxtjdFbmgIsW4OlxdKnC9R2ahPIUycsj8oGW0H7BcpyP/yw0EZnegY1sv3lksyaGreg/Nj0RaDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4MwxUrFzKG6NdR+v+wpEtaC1i/aRJP+XOBZfyTucpZLnLBahU
	UseoC5h9qH2iHhs0YCfAMDNGHCFtC++x5RDK86LcaoMx6aFQ0oEXOAaVzvJ+3A==
X-Gm-Gg: AZFdTZcKx20mKDT1/2EXk+BON8qVbU9yTf3TGcPhRZukVSlkWOBivz2ldbtlZE3yoOX
	0lvgGWGe0XQKIyHCdBelK+knl3JiKEgcoi2UrjFDluawbEbx4zJEiiAlCe2dEQ6cUOIIHgXh34W
	nIBurSnV4+ncXUh7UuJiRq2VruE0mKwDuTgvTozfLrSX0+GiEnGvi26BFI1iCizv79W49g25aeo
	70N6NE1mgHApgdX2AYzLydNh++fjTlgorbRyV0Wo0aTuTNbs4o6X3r4M4ahUYGdkZWlFwm5rQBq
	sfcxgeTx0IBISQCGuE9HVD7qf+mdovZs6TcoqVVchz3Ws8ElMmlOpL1uJk76xAE+PdLdGaAjcDh
	XPAxWzcvnUNnv8zBhwOa2vYaP57Wu9FQmRQys388SOnQy9vQMnux+xDUAxEy1vQhmJcktjI4xH0
	en6oKxLw/iiQVaVv1eO1Qna5/WlpZeeP5H5aiQDNlhwrjORH6aVWdjiGqUJVd7WCcmB/8ScyOEU
	M/fQ87iQQ4O4sXkOb5+xEMkThlg4W2IBCWClwYNyxSf5dueklJENS9jEn3e7v7KKNV6CuTY52m4
	aZxJfMmBMc4t4la5ty+D6zx/HfBnkLMNro5qUz7pIWquUsWY2+BzHp7EFg==
X-Received: by 2002:a05:6000:2407:b0:4f1:4ee7:431c with SMTP id ffacd0b85a97d-4f14ee7438dmr30493438f8f.43.1798641823382;
        Wed, 30 Dec 2026 06:43:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm65321046f8f.27.2026.12.30.06.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:43:42 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v3 0/2] wifi: rtw88: beacons lost next to a neighbour and to TIM updates
Date: Wed, 30 Dec 2026 15:43:39 +0100
Message-ID: <20261230144342.3746453-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

v2 was one patch [1]. Luka's review [2] asked for the beacon airtime in
the CSA guard, now in 1/2, and pointed at the TIM update, which costs
beacons on rtw-next already; 2/2 holds it back.

Changes in v3:
- 1: CSA guard from the airtime of the downloaded beacon (Luka)
- new 2: the TIM download waits for the guard of the CSA downloads
  (Luka)

Changes in v2:
- hold capped at a quarter of the interval, 0x064 during a scan
- CSA guard is the hold plus 1.8 ms instead of 5 ms

[1] https://lore.kernel.org/linux-wireless/20261207090431.3520796-1-mehmet.fide@gmail.com/
[2] https://lore.kernel.org/linux-wireless/179691495059.971568.5205298597462487538.rtw-tbtt-review@linux.dev/

Mehmet Fide (2):
  wifi: rtw88: raise the TBTT hold time while beaconing
  wifi: rtw88: keep the TIM download clear of the TBTT

 drivers/net/wireless/realtek/rtw88/fw.c       | 61 ++++++++++++++-----
 drivers/net/wireless/realtek/rtw88/mac80211.c |  8 ++-
 drivers/net/wireless/realtek/rtw88/main.c     | 32 +++++++++-
 drivers/net/wireless/realtek/rtw88/main.h     |  5 +-
 drivers/net/wireless/realtek/rtw88/reg.h      |  4 ++
 5 files changed, 90 insertions(+), 20 deletions(-)


base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.56.0

