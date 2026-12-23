Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007901;
	b=SxnjNI+Tf+Uh0SGGBWbcZxe3NpNsbNLqgmipifUjytDFxDfiXPvu68BGiCne0gwTZnSe
	 IOBtnCyoW3cquwb7cMlQUWOF/r79YzUlVmYZu9mpjWFbkIrUBShUBy9WWZrLLHYS0EyYj
	 bojm661cbzkGOev09lVgGrftJqfnTFQwIlQXtLVKzDekW612HbJa4hSpo8VT9GFlf2VgU
	 2wMMn6nHb6CxhBYIjcKI6PJWkOY4JhljdW4d3rWmi7pjgCP/ROGZ+HkAPnaETWgTE14L7
	 OxPeMclYKErl4VXpTypl1849eHIJMWqtQ3bTSpR5kbfaW4CmcDImCqCHYM7GIzMTYnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FjZk/NWAGovtX/tPPmeH2pixOydYEH8A9Jz4BTTgnBg=;
	b=MIgH8dgCDU06FU5CKcJt9IZ7hE+AlV6ZcGz7vLBZJZzgyz9QqrLE06fuwfZEww1tJojd
	 Oqs2Fl3gYfpWF17tdnAPvxOs/68tM3Nko9uZE7Ioew0Bh1AbHUp6A7B7+gcMjDoUKHXoJ
	 VYC2PKS6LQ7glFLZcJ+8bhWUdpWilv8ludFuqXY4tDCee38txrl/1cTc8E8RrEohi7+B5
	 RrwPjoPx2WLhZm+8S5oNszgOjUjIklO2Tl1FhWba+lAWewRyIAPqlIFIPKraMAXQoPS8+
	 l2z5X+Vd8XZJF6/RJ0c3XGIaoUNf8lcR1nfcuF2vxp8v4gCdPtsqW1goJswIzvcUI6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="XM3/Qk05";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3315F606A336
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3315F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XM3/Qk05
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1749304a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007899; x=1798612699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FjZk/NWAGovtX/tPPmeH2pixOydYEH8A9Jz4BTTgnBg=;
        b=XM3/Qk055iVn2L9SQ0D5EnV2eUtp5wcFc87I6Jqg6H7MX5iFPZva8Aj4Hp1KOA2cLc
         dHj6EVVbyH4obFJKxiL6gJWQ03SHZwsWmpX6PEEd4A3XRbYjJuUjw7W6w82xAhcB8mdC
         9K5/1w9ttDReLnuU3ZxmCyFIOk8KKfaHweEwPlLut/+FKBYrUfYjT7gyMwUgzLuyhPQL
         LkbPFRKqan0adM7SlHpdFPYMtJGdnrwqyfMzbtvb5dGgbPIrz/hj7hbiQC9gaxgw87cR
         i/jeUY8ca8coX3Z18rjXLTXGHydF4dlZu19oKcunF8SN5n4kdil00T8rzMf6sKd+Xv5m
         8rBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007899; x=1798612699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjZk/NWAGovtX/tPPmeH2pixOydYEH8A9Jz4BTTgnBg=;
        b=ny0n8pKjX+e0fhOFmu5wM0O6GmNrfdPrdjCGGY2AbPM7kpIvkebEvVocNt37R6Iq4Q
         gq0DhLgG3Me4pYXn+4KwwtzETdL1LrETiw1cdcRPA/YIxNVtfnCnYNTndeyokxT+NJ88
         Ckn5/lXE/1YdkusvNhNQfBHxZHEPs0FycfTBx50yD4DpHyVY/lCaTEIqwkw9f/c1fC1f
         80+XEiI8qP8UaTM5L8k66J7XJmFiV6S2qNldsn9/AbKsjO3+sf2RJacTUcozMRnk8Qnt
         InFY5Fuzsv33yEY+2Z0fkUP2UlrZ0wW2EXpSFGzYT5Gsea3o34XOcLGyMnhimlNOkqnO
         vdsA==
X-Forwarded-Encrypted: i=1; AL+hErG4Yh9eiU255h0NCfNDVnypYvxa1kk5wO+RymJidp7zbIxseiiFUTSgTJSpcBBiFgl1FXj1i188N33D7MzHAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGoTdVlFDywhUx6Zd4zro7tLpsz6MAsAgoT6Z2xQcyHTcO748br
	YMrbW9JL8ceGrYmeiZgbmZGUZNNwApSJOUV5sb4u38I6zzzhzl0r8X/gYkS4BQNq3Q==
X-Gm-Gg: AZFdTZc0NObLGLSwG6PFw1WKjdy+l2frlpNDM+ywH6L2cvuY0gQ3Ak9PxmzS6SFELnt
	EburnlvcCH4tyDJnvQESiJFAG6Il39L9uVnEKpDnXyIzxiBzmA4Jss9jLaZuXd3pn9oZJMzSWO+
	6kh51wWyXUuZQ1A17VgsqfTppe4mj6jAuJi5EaYXdo/fpW3FGxVRuQM9vi5Y48/QvvCF5bQmmjL
	O1vcy/r6FfCwHjgxUA8jDsVW/5BtwDiBtBk9BreMbEdpshJTt9pcSJLTBnsUbWXhhX35QUBmQza
	hs4UjgjVzP41YXaHtlAz0eARtfDLG0jy4cZKnv6vMwmhd8vnu/bcNC1RBp9CClAWmPgnNiPenGF
	CZ7Zz07l+3o3OUhQaqN7+zFQOVbze1wuyu1x45lM0AttHNfYqj4bM9JM938/Cco6BU/AC9649Mp
	m1zAUxWnvUy4Jgjj6wXhKmQegLLlngDCvgSt53J2HlTXqXL0wBmJQAbIB8ZiYcBddqKXQL/m9HP
	nyHqUX04tw5yYkQY5va2tkRgylIy/pGG3qWdhw2P1PLKt5SE4bwaVus9WtRDVkajybSHJUC+Z6n
	NmDcMMhtCsi3u5dHkZKG0HxjfJ6SYmK99tUCHshmnKoj+GbQmtYK2WrxlJF54dP0FhWSVAoI9d7
	aq4E9rcfMAJW7Fl8ybY8UDiwctyGXQYa94+hT3AS7x6hYgT/IfRalcP9Fqy0wSGTdCGrih3fd/B
	qjjC9V526fwNse51IULAaeEOhDuOFXbP8MFyM2XOxmRkPxVkr5mFzr3xcychMsIyKZd9dKTOXLx
	KzZX8XVdh0cGp6Zw8x0oIcq/XmHkYMVGyStb28DdF9DOysfOJMSFj5JjHowbdlX/T2SEmYTnRjS
	8T96K716vm6gLb+T0MzUU9swg6kb6Qgm3w==
X-Received: by 2002:a05:6402:c51d:20b0:6d2:7730:4b94 with SMTP id 4fb4d7f45d1cf-6d2fef25e79mr1721395a12.12.1798007899501;
        Tue, 22 Dec 2026 22:38:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:18 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 0/6] wifi: ath11k: support AP_VLAN, and encapsulation offload beyond it
Date: Wed, 23 Dec 2026 07:38:10 +0100
Message-ID: <cover.1797994692.git.julius@bairaktaris.de>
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

With this series hostapd can put the stations of an ath11k access point
into VLANs (vlan_file, RADIUS, or a VLAN ID per passphrase). With
frame_mode=2 the hardware also builds the 802.11 header of 4-address and
multicast frames. That makes 4-address links work in this mode, and
multicast takes 7 % fewer CPU cycles per frame:

  2500 multicast frames/s of 1316 bytes   software   hardware
  cycles per frame                        110.5k     102.5k
  CPU busy, all cores                     3.6 %      3.4 %
  CPU busy, busiest core                  6.2 %      7.4 %

Patches 1 and 2 fix the 4-address mode of a station: a firmware recovery
lost it, and the first frames could go out without it. Patch 3 fixes the
frames that take the 802.11 path although the vdev is in Ethernet mode.
Patch 4 adds AP_VLAN, 5 and 6 the offloads.

Without patch 5 an ath10k station in 4-address mode got no ARP reply
through to the host behind it with frame_mode=2, and its firmware crashed
when it was sent 1400 byte frames. With it both are gone.

The numbers are from an IPQ8074 hw2.0 with WLAN.HK.2.12-01460, mean of
three runs of 10 s.

The group frames of the VLANs are encrypted in software here. A mac80211
series that lets a driver take their keys, with ath11k as its user,
follows on wireless-next.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (6):
  wifi: ath11k: keep 4-address mode over a recovery
  wifi: ath11k: set the 4-address mode of a station at once
  wifi: ath11k: give an Ethernet mode vdev Ethernet frames
  wifi: ath11k: support AP_VLAN interfaces
  wifi: ath11k: offload the encapsulation of 4-address frames
  wifi: ath11k: offload the encapsulation of multicast frames

 drivers/net/wireless/ath/ath11k/core.c  |   4 +
 drivers/net/wireless/ath/ath11k/core.h  |   4 +-
 drivers/net/wireless/ath/ath11k/dp.h    |  14 +++
 drivers/net/wireless/ath/ath11k/dp_tx.c |  94 ++++++++++++--
 drivers/net/wireless/ath/ath11k/mac.c   | 161 ++++++++++++++++++------
 drivers/net/wireless/ath/ath11k/peer.c  |   3 +
 6 files changed, 231 insertions(+), 49 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

