Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954071;
	b=fDT7p9B0YGdJRvwTUFTP9abOxQabv5Fw6/h4OO4owwFZtHpacLVVYejvThvclqjtFNPE
	 xJNb3Lr3Dx+KfCphd8hYcp74JpHwD9o8ypmMPK1JFAL7UeEQ+EWrzS2/Y30Ys9dmVUV5L
	 880EanHmjh8AaOVDEoTpsvX4kXTjvKpzITswSRXgcZvpqMUQCRTotRl7U6x9NKAiAR2Gv
	 eaiTGWaw8AtcCirtZV6MWUKAfA/L2uMQmCgEuo90hJPEuTDj0caUX27NJjbzMhAcJ/wW2
	 TlOzhKA8hBFs9omyjlAJcGFHvfmvAFH5NqpAY/3RR+ld2n8kIV2EgEcAHXfHbvqrPaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D7QC5ygXDU6GvBgSjRPX9YGGSV8t5a7AdZzbqJFu/1I=;
	b=mUW3V/QdtnIn5swknxIW6vD6DN9wecG4yHoxkJRSO2N4j6F/ghIG5+HnLkLFXlLhAtmr
	 AwGEavFihdKn6XSkdHleyljWFVMlkPZ9cYsFIpuUJA2riI+yWqZEhygokT9EqY6si6xpU
	 VdkC5MxtWnEenDOyx6+29BgBDMv+H3fC+/B0XuvDiuPAFtl+ThRJ/Fg1MZYccIr+IhrCb
	 1DF9r46Et9Nn0QV3CytXlkinVbXW9NFJNrfxE2oUgm0XU74r7Yrev+eqyFK0aBAkoHZqE
	 7uxHL1MeaLkxHSUBl/FCW0IC3yoCjJwDE4nGU3sxGmMRrsZjogeOYCUGEwuHOk8mC5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMd+DfC6;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B81F606A329
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 12:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B81F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMd+DfC6
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so92158175e9.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 04:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795954066; x=1796558866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7QC5ygXDU6GvBgSjRPX9YGGSV8t5a7AdZzbqJFu/1I=;
        b=AMd+DfC6J474+P068IksmmqQannw3dNQJQp3e2/q5SlY/dx8auWcjcJcv1Jv1z5Fzb
         LbhmeH/CJwo3H1DNfv8wnajpP5qTRmn3EbYnO0zKTDGpVj0iyu6Nh+JKBctYgMClW4Sj
         9Tm3dMoPh4dUQOu8w2eLUL1IMPVcjaGj+gzNEClUi7VpCVNheVlGz4WsKs+c0b1jOmC7
         t+OVYXhWJpBNCeBH6zLmRhzEXYgKeJIchiR3KAdslsKztXESI/3Z/f/bgtDP1bcdZen9
         hlN7rLi8Kzpsmqew0RNsPRzRdqM1VjRJvlMLFrFHmnLPMwoVQD/V7iZezJI4Pbh3lsSf
         dqvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954066; x=1796558866;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7QC5ygXDU6GvBgSjRPX9YGGSV8t5a7AdZzbqJFu/1I=;
        b=uqxK4GwWSzLxrERR2Ns2Vt53GKrt8z5ONqu5FqrvX/m5nvGC2+oXf47UIswRtNNlBG
         PckIUM3aLQqpEH/bhZFNedd8juxc5a0jipcaibshwcV4PcW3KnsxGGGp7wEeWw5lBQ3Q
         /X8/bY1/8OUF79GNAnzB6/uUB6MUiT7ROLKOOjTJGm2ymndl5yCVfpykLeovwv21Oq+C
         TeLqory8P8fzeFCMLXvB+D1MId09gY3HbB1XGxUVKUC/GQEj+bPvRqUN5HgA7M7KI3j2
         Dyi4PDDUq2WU0i+ycvVSP94EMdMAq/t1JRrIzHo2KnDfzu14R0K34Ytw+fUzFLM2iDLL
         cwFw==
X-Forwarded-Encrypted: i=1; AL+hErESB++Bs4eUE8hPHV9oHSKQTA2LnkJYuTgMs8B309f7oxjVPRFBDHNRKFQ59qcOXwIWCsm/2tiQDMyAdbwZsw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ENddkgHxxkPgJZOVR9b4W++99tqVMBzkDl+qYA0TPsRLbP88R
	CWtkF1g7el6loSL9Pl9WVtm7xp0aSgGBpu58PDp6IJ3MXW22gETujVdcUMazkQ==
X-Gm-Gg: AZFdTZe6kFFCprXb1FFQfY1hPVBQYU2v4OqztdwdeF9OpncsNn5xupkkRr6m/BrnI28
	uU41waufnmdznfZGwyU/2vsLmlX9dvwU6ym9S0j2FgBJbnC6ovPhhdIKPf2gC3ByrmB4xroK6qZ
	TcG83TiWWJkK/wPM14Yv+nCm6QxKfQrb2TmDyserspik3i6yh2b0SJvDR15oBw63/i2mhX5HIrT
	FPpSScN9De9+iNvW2XKqoI3dQ+aaprh7Q2T1V2KxMn0yrqZxBS7Jshlpnwm/YgTJOLmxsTWZUId
	eKsrstSLDTQS4K0CqUx6FZc4wsG1U5ap5RvlJOeHYfuVLKPFwJwHtpn/pw22axjJflZbSg0H13T
	6lCh1JMfCc+apYyBOPfxC1qV9+xWpe1ahOfRXxOYPi4KDkOThJYvpXrZMAKuuI9iHq5KzI0S8Pq
	T6RDRR78AVMYWPBZ2jO9/1ZmK21Ubvw8fRaL/aUA4C2I5KFkk+Dvd0ZCuoP8+yW2JvuI/MTzD38
	xb08yS+hC2HWcpqaC66PJxyh0VwpCH2SCRgsyHJvRa7Y3NhZKxCqwl8J3SCC4Kxu/t8lykuKQgR
	nOPY9nukRzCPj3Pni1WLFoU7eJb+NXweRv84bMajg/0gtSY4ScivKJ8OqmsVvwYcihymDg1smnm
	y9+5VK8SnbHSbg0+/U06bv5qDmehuZOt4w4JCCxk73bQoQtWqA2+GHmtbkBCJZ1HdjYbhgcGvut
	uP8yl5vaCkrYEw+0rKL6McwPqET7MASgkSCo4KcPGv06ORHEIhRQPo
X-Received: by 2002:a05:600c:4e87:b0:4a7:6bc7:f778 with SMTP id 5b1f17b1804b1-4bb88938d38mr622973415e9.30.1795954066262;
        Sun, 29 Nov 2026 04:07:46 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm501661185e9.3.2026.11.29.04.07.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 04:07:45 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next 0/2] wifi: rtw89: allow AP mode on 6 GHz
Date: Sun, 29 Nov 2026 13:07:42 +0100
Message-ID: <20261129120744.88178-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

rtw89 currently refuses to start an AP on 6 GHz. This series adds
support for it. I tested it with a Cudy BE6500 (RTL8922AU) as the
6 GHz AP on a Turris Omnia running OpenWrt.

Patch 1 advertises the HE 6 GHz antenna pattern consistency bits that
hostapd requires by default. Patch 2 reads the AP's 6 GHz power type
from the beacon's HE Operation element, since mac80211 does not set a
power type for AP interfaces. It accepts LPI and VLP at AP start, and
other power types make the start fail. If a later beacon advertises an
unsupported power type, the driver falls back to the default power
type.

There are two points I'd particularly like feedback on:

- If policy blocks VLP and a running AP changes its beacon to VLP,
  patch 2 falls back to the default power type, which also selects
  the VLP table. Should this case be handled differently?
- Patch 1 omits both antenna pattern consistency bits when Tx path
  diversity is enabled. Does Tx path diversity actually affect the Rx
  antenna pattern? If not, could the Rx consistency bit still be set?

Two related issues are outside this series:

- From reading the code, stopping the AP while a 6 GHz station is
  also active leaves the station on the default power type until the
  next recalculation. Two stations behave the same today. I plan to
  address it separately.
- I found no check that stops a P2P GO from moving to 6 GHz with a
  channel switch.

Testing: RTL8922AU with firmware 0.35.80.3, using OpenWrt main's
rtw89 driver (backports from 7.2, plus commit a8cddb62c573 ("wifi:
rtw89: check return values in rtw89_ops_start_ap()") and my two fixes:
"regd: avoid freeing devm-allocated 6 GHz band" and "fix 6 GHz peer
rate lookup"). Both patches also build on plain rtw-next, without my
two fixes (arm64, W=1). A phone was used as the client. A second
adapter in monitor mode saw the beacons 9 dB weaker with VLP than with
LPI, as the ETSI limits in the firmware tables predict.

The failed-start unwind and blocked-VLP fallback paths were tested
with a temporary patch that forced the corresponding failures. The
reset when an AP leaves 6 GHz was compile-tested only: hostapd refused
the 6-to-5 GHz channel switch, so I could not test that path at runtime.

Josef Schlehofer (2):
  wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
  wifi: rtw89: allow AP mode on 6 GHz

 drivers/net/wireless/realtek/rtw89/core.c     |   3 +
 drivers/net/wireless/realtek/rtw89/core.h     |   1 +
 drivers/net/wireless/realtek/rtw89/mac80211.c | 119 ++++++++++++++++--
 drivers/net/wireless/realtek/rtw89/regd.c     |  10 +-
 4 files changed, 123 insertions(+), 10 deletions(-)

-- 
2.54.0 (Apple Git-157)

