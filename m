Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819911;
	b=42l1Ww9NNyy3Xdw0LaPBu6thYn7emereosM4ikMLWbxeym3uZEOFjvWJZ4KdGTbER0EU
	 ldwDZJVOqAKGNXm6WFR0CVrEFqI2EM94e7qqrUmTRZqThA2LC0c2GTXliP1rAl1TVl30W
	 7KkV/UnXfAFMLk0oG9i4HiNup+CmHaLlNvfgDObloLw5TZ0mbx3Zj8O5ro4PrUIWZGU8J
	 pT0kil16ETtgkr2GFpHHCd7vRgSxDs+uVq+gGSPy2tcOtr4NUYzVVzoIdbGKa/H7TjhIZ
	 KVLIiW2ISjUV1uXa/FzKvMXFVnrhyZtC3NhGdiO1GnXgVWmh1EbP4EXp57z0dKhyC+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=oM6i02rgA/UKSwbRRBjsFguq7cpNW5L2gtI/gpceDtI=;
	b=LG48d6G2P1LQutiQNzSFOd9Opmsmq6NCNunSyFPo/4r/yWiANcHXGzc61IOWn3v7s4tq
	 dzHtMMnXg2n+GIiWDIjak23rqgCBtavyhKh61yQkArXTVDR4W8orF8HFdL6Aj9quI/UXE
	 1lPbJi1XB8dqJ1RR6KE03ABQ2ywyV3D8vp6bH8Ria1SsSBqpyQCx7gtlMXUPBU/mwBps6
	 +ozh8DwvrWNajA0Q3sTQkWaugtI4mBx3OHRgehpmmMTXF0VZPfRGbvLGv2WUaSi50Oh7U
	 Qvyab3tQjthmkANAM88HIDDKhkyEwkM6oJnbCcewnYdJDaJxRDdMgphwF60Fiw+D/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KpGQL2jh;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2381B606A32D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2381B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KpGQL2jh
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso6641865e9.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 04:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796819909; x=1797424709; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oM6i02rgA/UKSwbRRBjsFguq7cpNW5L2gtI/gpceDtI=;
        b=KpGQL2jhh9Q6LlRsCxnprHVGN1mN/zfbi4gb/qt7TiTZD1J+tceslKLWpciqtUcge+
         CXjGR40ontwjuVlSA9FvGeV05Fe0u61nGm2tAC0OUSRWFEadryvk+2wcwmBSNK2aZo1r
         i6do1FuALQTJgMO6bQtrFv/w2JSHArCaQUkVQNt7ZVrVhF6swvvzRqhwhZwuSTH6kQ0q
         T0JdwF8HWxsV0NnjbWP3NttguKRCgoo/NZ2AAU0J3sZve5YhxLS0Pex9j4Wg5uYB0Clc
         w3EbY5xSR58F0QO7wQ+OwC60hm2i+pHYtnAMXnqHOeN4kWPkTIARvAcBuChD66qABwn0
         5h3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819909; x=1797424709;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oM6i02rgA/UKSwbRRBjsFguq7cpNW5L2gtI/gpceDtI=;
        b=Rote5Txe1x5XB1WPH0wXMNcIOuivFvr6S0LlAEkfhNYVDsBv9EDatyJ4gbgIfL7NUi
         h05LhqtY6WDov1q7iiycxwzPIvdavqwIP6jin8dfEe3k1xpVVCL432ZS8g/1xmB7O9I4
         BvbUYQDreuONuhgYdTsvYI6iVwZyhlZfLiaF0WvPr2sNYGmosSB8Wf0Ao5EouTXIxeqm
         q7t/6bhXfhygFTRtU+jLHyBHfvtqLpn88+vQVoZ6SYnWDjEdgrfLFrLOjQOufv04vQI5
         NKW3q456kJmvwODBCyF7iu2qwZwkzxz8nFLHiiiI4KKznVCGG3oPzyMlgXnz+I7+ZvJj
         RTPA==
X-Forwarded-Encrypted: i=1; AL+hErGgEddjNu1FxMvDqQhFGvXMd/scdrr8eITEldZ1FTSArWP7mTNzyfeqWalO00z6c6MwOZg3f0JFrU4+EKE+Og==@vger.kernel.org
X-Gm-Message-State: APuU4Z8+cdnTJ355g7oM8I4tXdLvq9H4kQJQAu8bWJXDevDXAfopWgDl
	3INT1g1PSsqnypOotqMrN1WausRjTFt9r/LHmFmCn2XKtCCRnCwRaUcoJYf/3ehNhAo=
X-Gm-Gg: AZFdTZchJkP8cs76rIyYv4xmolED1a8keXIHPX8SrG1z525TH6J+TbYkndsPV6CTZ9D
	G5YLfn3q3rJTaccRepXgMleJgwuFVdeRb/ALnbx3EwHgE+oonoBp1UGa4sUcG7vpINBdQqbza9W
	Mts9mXVOmPtisXeJqsQ6tZZr1KpiuB8yCz+SaXxjLNl4CiWl7ikjY22NHdWCoUWBpDGuh4gcmCP
	RSxTSuLIovKGzvC5npENVA37TL/2Ga39dYlCT0eGnq+JaQPRmizKXqPjd2JFG5wldBFROL87KL2
	0IcGdhXQwD8jtc8p+clvHMsf7mioP/Xag5VuqHv+tjAKQpQx2kPb+6WG55Gu896cOCYSdxeB4VE
	8LiaToxzdS/CSSXUlYclpy6NoACedrj4dsdUV1nd+QZzIITmjYM+yikRKnfoMiavPczrUNO0S8d
	8jUKkgc+AvuXXcu1kgxuC9TNfiBXph1YtBNAOmYPzQT/OJzIJueeFc64UztM3FreL8rvIzw1iuG
	y15RraWb7A+FJ47M1jCEBHt3EZfsPEuKB/xqmDSub6oSl0/RKCdi2iHzxAMY619c1V8gr8lyIki
	RdLekwRRGuAxT405Bwrh0AdveBJlvWKCKWjt0tHatresUl7ecME2xPgm+J7yi78/FiyvvDOe/me
	F3IMpNOK7S1XqX+vpWLHJcGK68IoFqs1N/N+0NE5c2aIuzp8HYeXBoqBPjSsQpMQ0uZTrCC/Vej
	4wdBWJK+T03KLSaskcow4Bz2PXY57NwjVAr/KryOcx2k5iOtzN50CStOOBCSQgdQ2+YEc9PQ==
X-Received: by 2002:a05:600c:4504:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bc0ed529f1mr48381135e9.22.1796819909368;
        Wed, 09 Dec 2026 04:38:29 -0800 (PST)
Received: from satan.local (ppp-2-86-128-127.home.otenet.gr. [2.86.128.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d3ee9dsm36588925e9.2.2026.12.09.04.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:38:29 -0800 (PST)
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH RFC] VIRTIO 802.11 device
Date: Wed, 09 Dec 2026 14:38:24 +0200
Message-Id: <20261209-virtio-wifi-v1-0-fdfdfe626f6d@linaro.org>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3bLMopLMfN3yzLRM3TRDc3NDcxMLExNLMyWgjoKi1LTMCrBp0Up
 Bbs5KsRDB4tKkrNTkEpA5SrW1AJzyQel0AAAA
X-Change-ID: 20261209-virtio-wifi-f17717484496
To: virtio-comment@lists.linux.dev
Cc: =?utf-8?q?Mitsuya_Ikuya_=28=E4=B8=89=E3=83=84=E5=B1=8B_=E9=83=81=E5=93=89=29?= <mitsuya.ikuya@jp.panasonic.com>, 
 =?utf-8?q?KUZU_KAZUKI_=28=E8=91=9B=E7=94=9F_=E4=B8=80=E6=A8=B9=29?= <kuzu.kazuki@jp.panasonic.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2271;
 i=manos.pitsidianakis@linaro.org; h=from:subject:message-id;
 bh=VYqBDGJQcvt5IlKYOwUxcdDOrpGxqEsHF+zNU2pvbSI=;
 b=owEBiQJ2/ZANAwAKAXcpx3B/fgnQAcsmYgBrGUvDUNbbrb8l9cHBjJfY49EumME+KxidKkKZ7
 NAsZ9g48wqJAk8EAAEKADkWIQTMXBtORKBW84dwHRB3Kcdwf34J0AUCaxlLwxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQdynHcH9+CdDgNg/8C8d4Amvn3gTib7otJ7wRE+PF+7Hf9E6
 fh/QNiGdaW82Qz88X/H61EoC8GzAWwZXSvxecUnghT9aiMl7yUerweYLJCo5ThRQpGKfobLMKkX
 vFwk4DJIAafQejwM4cFkzRIfgvXJz0KuxQR02zfue1U2kZduTyfZcbIIPONkC0jQmF0f0BnlxIZ
 AxLQrIEEo00NOUQQ0iWadvOizu3kq5ocqn9XtSDF7FJnGPzh2ZzyDU6Xo3gK6ZwuSveLeVusv3i
 CqDBiWHD5BEgD/e/Ya3LUyCz10gHGycFFAkH/ov/lXX6fzFBQE7NWuFjl/yIcZiD+DtFZV7winf
 pDV8COenx4hl8JtGJ5PfLYepsx//7yEMWZui431hrf0Tr+IE8SK9venF25PctDWMS1m5O9Mc1ck
 gstf+58oOQwjPS34cSzRdneM09K5KCr9eycCTgvv17FzQkOErUTQgoLX4Ssqw8qLDEXzyuQhnzo
 Kxm7Yz6eiyxx80jqzb457qN5HLwWMf0oi7nZBQiL45T6iuYG2a2Clg+rKE8Zgdr2tmOPU9Ug0ER
 N8FEso+7J80WcMEuwVdNBG/mV/9QPpqUyUh2bjrTEH3Zw9quI6ojb81gPlkX9wbXPCMDooqKo0N
 tI7F8ZVMF8+noLntakQxrOVji1DoIIR78V5NpzA42fqGU6VnVzUE=
X-Developer-Key: i=manos.pitsidianakis@linaro.org; a=openpgp;
 fpr=7C721DF9DB3CC7182311C0BF68BC211D47B421E1

This is an RFC proposal for a virtio device that allows the
virtualization of 802.11 protocols such as wifi.
It reappropriates the already allocated mac80211 wlan device ID, 10.

The generic architecture of the device operation allows for device
backend implementation to take many forms:

- A completely simulated wifi device
- A userspace application that controls the wifi hardware by
  communicating with the kernel (like e.g. wpa supplicant)
- A kernelspace implementation, such as vhost in Linux or an RTOS driver

For our proof-of-concept we developed a userspace rust-vmm device
backend that controls the wifi device with the nl80211 API and in turn
exposes a HardMAC interface to the guest.

Both rustvmm device backends and guest frontend driver can be found
here:

  https://github.com/epilys/vhost-device branch `wifi` (current state tagged as wifi-rfc-2026-12-09)

  Directory:

  https://github.com/epilys/vhost-device/tree/wifi-rfc-2026-12-09/vhost-device-wifi

  Usage instructions:

  https://github.com/epilys/vhost-device/blob/wifi-rfc-2026-12-09/vhost-device-wifi/guest-driver/README.md

We plan on also posting the guest driver as an RFC to LKML/linux-wireless.

I was able to verify its operation in:

1. Station mode by being able to associate with a 2.4/5GHz station, with
   and without authentication.
2. AP mode by creating 2.4/5GHz access points, with
   and without authentication.

PS: No LLMs/Generative AIs were used for this effort; I take responsibility
for any mistakes and/or oversights.

Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
---
Manos Pitsidianakis (1):
      Add 802.11 Device

 conformance.tex                          |    4 +
 content.tex                              |    3 +-
 device-types/wifi/description.tex        | 1283 ++++++++++++++++++++++++++++++
 device-types/wifi/device-conformance.tex |   15 +
 device-types/wifi/driver-conformance.tex |   10 +
 introduction.tex                         |    5 +
 6 files changed, 1319 insertions(+), 1 deletion(-)
---
base-commit: bb1dd2e1fe89b862f38f15873d835a698b196f89
change-id: 20261209-virtio-wifi-f17717484496

Best regards,
--  
Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

