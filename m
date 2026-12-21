Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839115;
	b=28RZXOisQVMOPyNl/jLduXp6aCTMq3X57Ht34uK4wNlZbPfE6JDSror+alP9zo40wvTB
	 I2oNZTk1/Sed9nc3duzL1DrG7fg9NKQ5Ru5x1ZncPLUaUoTWhBKl7XKu2rofC7Fldy93h
	 YvE9rryE5KAXk2LiU4EJgWMazEwL8TUCDTEFh1iksCJlrOcoTf6asatH7eu4WDhTN27Dr
	 NouzEup6cYICXZnkVsbR5Bjmpdx2oDWrvUxq4MXmTpu7RodQG5ZHmZW3XQ5CaRQl3ptUV
	 RmZGf6c+xWohjoAYrWLJEaSaeQxgwADl0c9JlFM7zzbTWaOeCb7q/+nPZ8nyiJxg20A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f5+2SKcqcufCiG3aB7J3RSmzycdC2gcS3GbS9WT++Z4=;
	b=RYs+an1Nzc8KS/u+4xYTRvUXWN8bbAbeU6nfA9lueobi0HKVkWb3Om54It6Pwz/RYgy5
	 rxEAzGFc7jAqADXCRFu71ryTEPt78Zh3P7g6Z24XRhQR9vcDcvFxkMmA9SpyaQo5sJPjw
	 SfNjdb3Xz7G/DMuMg0iKpazDAN+NXmdkfUmfsCqxfYaL/4wI9DRFLhPwgqZPVZ+BWyJjA
	 6k5G7sHh1cf3quLJvKOlZsSLQiMmgAPviF/P4N/JCEJHZwkQLr9YYmZdu2ADbQVsmMiz/
	 yyti6BTlzE24X71bBX/YBNlQw600Sh9bmPgrf2q0dVdQwqcUHPd62YJ5Hm+7M3llhGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wub64vmt;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE4B606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 07:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wub64vmt
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec1cdf7f9cso420176f8f.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 23:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839113; x=1798443913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f5+2SKcqcufCiG3aB7J3RSmzycdC2gcS3GbS9WT++Z4=;
        b=Wub64vmt8il4jw1S2yEYYtPa5QSTY6WFWXpX5mLLY8+otBzPevzxVGrqkPHD7bJWso
         fd7cg75Gz4PAWOWQAI4zmUI0gTccMiIB30qPMcmYJKVL052rzJy8leTUL7Vhu0QXNihk
         b4i4wZBM27C54KFakGmbmUlErN6lL3P07FEMd9aa5lixr/VDUJhzhJmi6aXwwk9WNiA6
         QOXJS0prVzIByw6fxHEDYQgxW4/LFB8UEvdKuky/TvSp06uf8JEZ8Mi9DItExHTkM9XT
         wwqpqegLYTnigAyBuMGmGR0X4HwJ8TZgdt4Dwby/6xoW3Ko0ITawMVbwlRWxhIjga8Zy
         VX4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839113; x=1798443913;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5+2SKcqcufCiG3aB7J3RSmzycdC2gcS3GbS9WT++Z4=;
        b=TSBATSGfpPzjFhCsO064UT47NmgMseWyikVQi9s63XZSb0EaoufNRUbevc5PpqO2yA
         J5+Wp6fOMJrH3cTNNVYk6AS4WBw7ZOcyxwJ1+HUP7EYW0QdXSn2QW9o14lywnoeC1CUE
         4fxbBftJoPU+j/WZiMUf/iGtK0X7/U4ChdUQ0TiC2CYVW+eJDFJJSBKxPIA1OtIEMPZz
         xM8axCKCtEg084orfjReGNwfiuKtsqi230ViWcBNlI599Jap7LOCEJSk2gltIKW+LJ+S
         d3ZIOyhLgbrAf6SkbS9QNN+tJZgYX86pJWYDTugEnFrPDczwr2tIOFbO/UPfnXMLuxUU
         ptbQ==
X-Forwarded-Encrypted: i=1; AL+hErGxWUbLWOCbm8a4vUyjO3uetPqPZ8Iv4EXaKwyOfj+s2n2ZngPbK8zFoxcyheNz/FCcJyUWDJTHSbLjJdCdig==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzXu1py7LJKyw/wMBG+DAnyA9FCmBqSAAy9Os1UJwSFnMoaWwF
	a+pxHOZUvslCcfQm1taioacyAkI3O2AnJlaXAcEFF0pO/5A1Xv8LsumE
X-Gm-Gg: AZFdTZez3TbjdngVmNAzQaPI0o2sJ6EK2RjVK1oC8cL2soIzc0+vadBH/L+3Gbu8h6W
	J955+eqSsKtu4gURlYP4VtGMY8wmvu00RUhJpEFQTxI5MsEMMy9aOjr5DJsD4v9XLMJ/aU1cPvN
	+urCeqFuaSKsJ9CSLZ1ZI04wEPNiNRKu31dVjExqubmQr5rJ3jznmlSX1Fu9UW56luhF61zof9Z
	JTnqVvbWlKdcso7sGGxm6enZhS11xQleUetmfK2U9graM5wePqymUsOb+bmVso0sNGsk0240Vcx
	Kg4mxQKlQIjmxgmdm4iDAJhL25cJbWQZw9+UiLSO7RK78glkSy+xeVcl7Q9xJ8+mxvEyAI9AIIR
	2gH3vcUA3S2p0ryruNnLeHRRFjpnKsMuiQ/3PD8KBe8j1J6pLxbuwScpC7yLd7saE+s/7hqDCzi
	XqSdkZN4E7Zp2pIDGllrldImHwT8JTtdNP/leBw6RT7wTtKxq90cA0lJW736abvZK7+s6Xn/ylg
	QmyIlMIxeKyE3PrnmkhTLRVZc3uMefCx2YH2+VYYT/8mj+4w04WqA3MUB4WFiF7XearLij+/9vC
	Ha8GVVOIt1wDv8xVbzj6obJXm1K/Y4e2tFAdB2eF64DTnZnYtoooKkoXoBZmEoJkXrgaJa6KcJe
	5oWNCNL7LffiPj1+CNNkKuWLzPcKA6VFb4BFtEBoXdnGUIrimBm+600YmBmMqdGzIZzcI6vJyK7
	FXVhO/l/t3NoXDRRY4yPlIFqUS0NFt5pgpQa7EsPV6pDUom3GvSmmN35DxO8Pu1q3rHayPpEhm+
	rDIYEAHcRUUur9n7YHGJbrRjZFOB6tMsVBtI7qXiA==
X-Received: by 2002:a05:600c:2e49:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bdb2535cb0mr68160305e9.1.1797839112947;
        Sun, 20 Dec 2026 23:45:12 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:12 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 0/6] wifi: mwifiex: WPA3 on 88W8897, host MLME roaming and reset fixes
Date: Mon, 21 Dec 2026 16:45:03 +0900
Message-ID: <20261221074510.27297-1-antoine.pichot@gmail.com>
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
Content-Transfer-Encoding: 8bit

This series brings two things to laptops with the Marvell 88W8897 wifi
chip, such as several Microsoft Surface models:

1. WPA3 (patches 1 and 6): the laptop can join WPA3 networks and offer a
   WPA3 hotspot. The firmware of this chip cannot do the WPA3 login
   (SAE) itself, so patch 6 enables host MLME on the 88W8897, letting
   wpa_supplicant do it. Patch 1 fixes hotspots that offer WPA3 next to
   WPA2, which devices could not join, in code that every host MLME chip
   uses.

2. More reliable host MLME (patches 2 to 5): switching to another access
   point sometimes failed or left the laptop offline for several
   seconds, with WPA2 as with WPA3 (patches 2 to 4), and the kernel
   printed a warning when the driver reset a chip that had stopped
   answering (patch 5). These fixes also apply to the IW416 and SD8997,
   which already use host MLME, and to the SD8887 with [1].

Patches 1 to 5 come first, so that enabling host MLME on the 88W8897
does not make WPA2 worse on it.

The series applies on top of Sebastian Lucas's series [1]. Patch 6 needs
patch 6 of that series, without which this chip stalled for up to a
minute when the AP disconnected it.

Tested on a Surface Book 2 (firmware 15.68.19.p21) with wpa_supplicant
2.12.1 and NetworkManager:

- Without patch 5, on v7.3.6 with the linux-surface patches and patch 6
  of [1]: WPA2, WPA2/WPA3 and WPA3 networks and hotspots, roaming,
  suspend and resume, and about 11 hours of normal use. Each patch gives
  its own results.
- On wireless-next with [1], built with lockdep, KASAN and gcov: about
  290 switches between access points (60 with a test-only module
  parameter that fakes the firmware error of patch 4), suspend and
  resume, hotspot starts, a driver reload, and 6 chip resets after
  forced firmware dumps. No lockdep or KASAN report, no kernel warning,
  and every line the series adds or changes was executed.

The series builds on wireless-next without new warnings (W=1 on x86_64,
i386, arm64 and big-endian ppc64, and sparse on x86_64). I have none of
the other host MLME chips to test.

Problems that remain. The first two come from the firmware or the access
point: the stock driver, where the firmware does the login, shows them
as well.

- During a download, the firmware sometimes refuses every association
  for about 2 seconds (1 to 2.5 switches in 100). Patch 4 reports each
  refusal at once.
- Some switches take several seconds because an answer or a key message
  from the access point does not arrive, or the access point refuses for
  a while.
- Three times on early builds, one with patch 6 alone, the wifi stopped
  passing data until a reboot; not seen in the 20 hours since. It may be
  the firmware hang that [1] avoids on the SD8887.

I made this series with an AI coding assistant, Claude Code with
Anthropic's Claude Opus 5.5 and Claude Fable 5.2 models. Over several
sessions I asked it to find why the laptop could not join WPA3 networks
and why roaming and the hotspot then failed, check whether fixes already
existed upstream, then write and test them. It wrote the patches, the
test scripts and these messages, and ran the tests on the laptop; the
devices that joined the hotspot were operated by hand. I reviewed the
patches and the test results.

[1] https://lore.kernel.org/linux-wireless/20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com/

Antoine Pichot (6):
  wifi: mwifiex: configure RSN in the firmware for WPA3 in AP mode
  wifi: mwifiex: leave the current AP before authenticating with a new
    one
  wifi: mwifiex: retry and time out an unanswered authentication
  wifi: mwifiex: do not take a firmware error for an association
  wifi: mwifiex: finish the disconnect when the firmware does not answer
  wifi: mwifiex: pcie: enable host MLME on 88W8897

 .../net/wireless/marvell/mwifiex/cfg80211.c   | 75 +++++++++++++++++++
 drivers/net/wireless/marvell/mwifiex/decl.h   |  7 ++
 drivers/net/wireless/marvell/mwifiex/join.c   | 21 ++++--
 drivers/net/wireless/marvell/mwifiex/main.h   |  5 ++
 drivers/net/wireless/marvell/mwifiex/pcie.c   |  3 +
 drivers/net/wireless/marvell/mwifiex/pcie.h   |  1 +
 .../net/wireless/marvell/mwifiex/sta_event.c  |  5 ++
 .../net/wireless/marvell/mwifiex/uap_cmd.c    |  9 ++-
 drivers/net/wireless/marvell/mwifiex/util.c   |  2 +
 9 files changed, 120 insertions(+), 8 deletions(-)


base-commit: f5a117028015ec3f135673e3c2584df4a1c9a238
prerequisite-patch-id: fa67109480a3b51b5a73c2de7436d5d890ce628a
prerequisite-patch-id: e3ca0c0fdcf466b0d81aabf1ce5d52054f17cd0a
prerequisite-patch-id: a3d671934f1aa0268e8ab2c610818e87e86a639e
prerequisite-patch-id: 6041140b07c11939cb1a90846d379ad597b468b4
prerequisite-patch-id: 477fb737443a7fff72190990209202789ddbf8a9
prerequisite-patch-id: 554cbcffab93edbd538a186398bb5fc6bde8b7c1
prerequisite-patch-id: e789ccda079cbceb28009f3f260e5e2ea73798d0
-- 
2.56.1

