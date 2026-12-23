Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028479;
	b=avaG42UYzIu3JdQqGa/5enSQhP0p7TDvtf7/g4GI/rE86Gz0b/Vqykefa9RLig0+FrwT
	 bERxcs2OD1GDnQp65IpZtBEgdSfPTHVtSoTuKTQnLfpDQhvwLKsClR/8uDF31cMGopQiA
	 l7T+/EtpitoUjY/nD0lz7CxlLkl3Z3WV3wWVoKcf35ZH01ZDvgqYeWzRVAT8p3hK/BgQ9
	 olvDeQoE7FjKLYB6pxi5Pi0exXVHsw5KutG5ZVUcZur7SE7nMVvtTNJdwHn/HYtz6KGK3
	 LlA7tseOcoGvl/WKelA0pEYkVhaeFHmzKowiJrsol8+g4JxZeOWJNjye0M+sTcTNh+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
	b=3zZO6USs2xhX0b3lJ3VTWUz/ErXJP7JljcBCeejy/pRVxF++nF/10WxEHA6MDzxvMnGW
	 p5qOQ2i4bj5DeUCPcvzU7IgJH54cNswZjqSO+Ed20y/yaLjmXGBNqe0AruG1ircttSK56
	 XdJnw7qcZs6TplcybgcGmm1R/jX1k5nrgB/ClcL3Gu5QSb/4ht1q0VgADMd24jjCR9Kki
	 /KFT327Psv5vxvY6IC2KATXvFvNM6bMT4mQeRBEeONKH/cARAdRYp64OzmN9nvBo8kszV
	 6iW+Hslnp/KoZyR6t7FAhikGNs+MCuKMPmxZjIvxA1LzXNJXD2cIYqcoBm0Cyzwey6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ww6qKmSJ;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FD4606A333
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FD4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ww6qKmSJ
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c599178442fso275475666b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028477; x=1798633277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
        b=ww6qKmSJ/ol8cNmTYOxafHQ3FTlBgxE13tNy6Uh7oj9G93h1JJ2WHq3I31wJckW9cW
         dPn1W+kx/blzKq+VUvFuQOYQJMO6aJTMpirc8xdfUgiA3LageczdZOClxZyEsGHNAMf7
         QnKYsHZRZSriksS0pHVHMQNui8vg4FhgaPip6s9VhCkMmTJHeN70YW8tY4l+SLwunHEk
         Ej9baU0yT41WJD2IDimLnV7mkb7utrFbZ97U3xT4vAgyKWEXdUmDaGUmrof/M46Jtpo6
         8A7ynqfG3DTjWfA8eJGc/UAQ3r7RmFnxff/Px0vavk3Gk4+ammYQ7nwlO8NiXGUjLben
         5YAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028477; x=1798633277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
        b=M+U2UGzmZo+BG5qrDbwmtUkfKsXTMKIrCdNI/rwhPxAfeeEuXsnSsVPy2DzRQ4wcvD
         J848IOV7qq9KjwoU9mJFmc4jiYASh8dfWuuuOQ8Vvw7V/a+cp5nMiChuAmWR01v6c0mL
         iC4GNFl/hawTPh+auGeuoEefpGSx9ozgVo/lPTuTRi+TquUCpHuUvSVlcE1Whb0IHxmq
         rHqp+MWooaNQw4/qsX/l2RTy+1+pWbmKP0JwVz/ezlnPHdFO2kfu+hQHpw5AxUTnlnll
         Z5xgT6G5CyTbAWcgjokr9z1ctKzAIMHguZB0myz79cj8ZAsMDQhEbphjNPxNP0wKq7jW
         TbqQ==
X-Gm-Message-State: AB4q+uHtygAFDGQW6Zl/kfU8HmVZ3XWAbEO2/mT5U4aXkELB7ejonUYU
	mbu13xAbID1XxVf6eIIuprEXTVBCZ3WJgbKDv2Jm9e1AaGEYLWMAeey9q7dGUIQO/QsqURCnsJ7
	OUlAwZziL
X-Gm-Gg: AZFdTZcEiBDiOzSTtAzhjQKEAT5Cmt3MXpQTf8zU+mBDKErtWXIvNVPl3j8kvlivtlX
	7mhBbw0bWovHzMw/9rHhDTflTPZyexWHc9bMU8AW2HWbXH48uaKJvpPmH3RoHeIxSgprE3As6s7
	7hj9OADdwlOxc7wx1QceD7vahNRBoBDlKPVw9ulyVj3pfxtmnBhRLiL6gQo8/RGF966pamP3e4w
	bk7rQPjzBZU3t76GD5xjW2ReWWHKncaP5MhjMNgotbjfDHrING2YKVvN5VLAH4HNo4plv+VlUGy
	1bZ1A19ruapTHKPRQ6roosubniQ7WGa6YxF4g2yIx6bQjxUSzm3pSHNjZYjxRJmoPBfMrWpJsVp
	7O3uONF5qv/6OYzj2tY+yf8uwXQj36QSkB7/aQw/oX0Pv2igHaSBjzhJwdXcBiIOMV5D2k/Ox67
	tT8tmECwQp/MNUyydtJTRNK+PA8H/1A9AUfAiF5TGanHiDVJ2henYfHVj1K+Tgf3+OkGYD5V9dL
	u6z7v3wFJCRrhA3+VSHPrSNzICdnAzjemduFZIwSY0ZY8tUMl7aVrKnVWlYu7Z9CfJ4v3H6fNOC
	EYbBTvy0utZIq5Hi356Ngbdi1n80QRRFGI+O4iVQKO51KT/YQ+zD8jzQysWLHMexMGS8TF2V+f0
	egURzBhpFxtrLfljuKDunAO//ivlti2acI2NbfaEqFrWHw0bZaPkTauv5enPNpqklTg65ci/ln0
	7G5pcCpiYhQ4Kk2MQT/fR0G7W8RYJQf+rl1kJfCirBg8+yGkAF1CAzIhbs2HpNo4RzomK+Hptxx
	Cnqa9F6uV79KLRGwyDa1abor9ZFMN2ipQML1WU64jNjtwr/QWdhYuRRYj9MI1QTINSe84yA1XdZ
	WeiX3ve3hJC/hpgFZl8tWI9hRQeFeW7WrQ==
X-Received: by 2002:a17:907:dab:b0:c55:e789:18a8 with SMTP id a640c23a62f3a-c59ea819a46mr369996166b.26.1798028476677;
        Wed, 23 Dec 2026 04:21:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 0/7] wifi: ath11k, ath12k: channel switch, radar and cooling device fixes
Date: Wed, 23 Dec 2026 13:21:08 +0100
Message-ID: <cover.1798010044.git.julius@bairaktaris.de>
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

1/7 and 2/7: a radar hit that the firmware reports during a channel switch
is lost, and the AP can stay on a channel with radar.

3/7 and 4/7: without hwmon only the first radio gets a cooling device in
ath11k, and none in ath12k.

5/7: after a channel switch ath11k sends the beacon of the countdown on the
new channel. 6/7 and 7/7 fix two cases in which ath12k, which already waits
for the new beacon, leaves a vdev down.

I found these bugs in a code review with an LLM (Claude).

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, an access point that goes from
channel 36 to 44 sends five beacons with the countdown on 36, and none of
the beacons on 44 has it.

Two posted series touch the same code. Hangtian Zhu's 4/7 [1] gives the
radar event to one channel context, 1/7 does so by its frequency and after
the switch. Christopher Griffin's patch [2] sets the group keys after the
vdev is up, which 5/7 moves to ath11k_mac_vdev_up_after_switch().

[1] https://lore.kernel.org/r/20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261129-b4-ath11k-csa-group-keys-v1-1-63fbdb792656@gmail.com

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (7):
  wifi: ath11k: report radar hits during a channel switch
  wifi: ath12k: report radar hits during a channel switch
  wifi: ath11k: register the cooling device of every radio without hwmon
  wifi: ath12k: register the cooling devices without hwmon
  wifi: ath11k: do not send the old beacon on the new channel after a
    CSA
  wifi: ath12k: bring up the non-transmitting vdevs after a CSA
  wifi: ath12k: keep the vdev up when the width changes during a CSA

 drivers/net/wireless/ath/ath11k/core.h    |  15 ++
 drivers/net/wireless/ath/ath11k/mac.c     | 161 ++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/mac.h     |   1 +
 drivers/net/wireless/ath/ath11k/thermal.c |   2 +-
 drivers/net/wireless/ath/ath11k/wmi.c     |   2 +-
 drivers/net/wireless/ath/ath12k/core.h    |  13 ++
 drivers/net/wireless/ath/ath12k/mac.c     | 121 ++++++++++++++--
 drivers/net/wireless/ath/ath12k/mac.h     |   1 +
 drivers/net/wireless/ath/ath12k/thermal.c |  15 +-
 drivers/net/wireless/ath/ath12k/wmi.c     |  12 +-
 10 files changed, 302 insertions(+), 41 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

