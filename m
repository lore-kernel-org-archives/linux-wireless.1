Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830105;
	b=injKHdcvKzmoci58rGGS02mPp0Xtgy/xecXlkw4S1+AZ8XS1zw1G2cJYk9w6z4nNV3Hx
	 pdmHcNZikRyNtB++nsG7+Zrwz75GpO6hiuQu33Uo00pNeHCfgKshscFc2n5wDZpPPYuoc
	 y4WXxEFZbCAdPC8F4BSuuBGxWAFmNZxZybo/5JRxPbUKk1hdnwggQ8+5C9IVBhdvQFIAv
	 2zdP+xQuK098vEpYzhKu9EgK/AzAYUcYtwGCYBemQFTeDGOAz5e8OBqFfZ+MDJ3HFnubV
	 t93jd3Qonqos8n7zXbCRD700p/Kl2L1EySjBgz56l/oGhvE4EGwsISiRgGFvB3mgicg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bcnk2sfzZZG7g8p8fnYVq8c1q+mcWmYBQzuU/6eW39I=;
	b=A053jev0cPZjvaJqYR4za7BOYE0v814DavT7PIoYcqpLRLujpXD0QXWVhNCUUlGZiHbt
	 ldk5vCoVopCT5kuAicPCj5yGi6rjIfIM/JQf9zzrYAMLqc+/w+TJwVn4cyeEMKLqzODHe
	 v04D7bKDAJczdHBW3khuq+lqKdHAKfoFypfuZw+Q40yH6Wr8VZoygKP+Xqq5AaNqUzIeG
	 Y4Ta1GkihUWS3KGpyMnpMSYlhpbWv7xgEswT6BuOxYnAswymRwf70GDT82eq8dsih6peM
	 m9nxDXx1inTvAuplqrfLpuEYsaEZw/0QwaSBxWKj/qkCUIPjW7YYY4iCCYIYFmQAxSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzfyevIq;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420A4606A33C
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 15:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 420A4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzfyevIq
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so651107f8f.2
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 07:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830097; x=1797434897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bcnk2sfzZZG7g8p8fnYVq8c1q+mcWmYBQzuU/6eW39I=;
        b=ZzfyevIqplNtoU7JqMOlxkp/vg6By4a62Uhc6qIddg8X4oY9TUzEPhb+lq28IIc9Me
         lZShxDmJir4ebk7qKyfc+XOh892P8H+cnkaK4/JP+NW46XDkTHIqYcpKr2ZGgWCg76Al
         wsO2Ue9syZKSXqF7axjccF3/tc1ZVEc+e6oY7sR89rSELVBtcWkQ8W9qFNy5zvJaMdsP
         eeg8KZzpT7VLbY3/NrUcIVcXADZWehA31dmXMXYr6N8usqNXPoM2tGpd56xF7k/APbEm
         sL9BMtUTKawTxqK3YLFcRFRolECswORx04IrhTFGx70K0DVdlMrT8ZrjblR4mb1K458E
         KEUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830097; x=1797434897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bcnk2sfzZZG7g8p8fnYVq8c1q+mcWmYBQzuU/6eW39I=;
        b=2ZAO2uCk10TDZc7rktg74C8LM8ZHSoB9civ8yJYqH6kVHOXjzonHproh/JrsEhDIq0
         71Cb4fclGCSuOH7o9Rd+Ex2hGR1TA2kaqqlcXWFFLw0bGZxs0JPjziAvpxuK+19ozAv3
         c/JR33UMmiWsyRS9c+oQLHT0HgRL030aD8+ClG4+hRjIQZLE2np5M53szu/3RbAujjey
         Lm0/xGVk2j00MC9iBQmBonlVs0W2gXxhTTS39Zq2BqTs/554MYpMvWf7eH+y7lsdXRNp
         En2jG6fw7z4mORFLMvpQFnTZl526safEcQupgrBYKqgQpCeBLY2KUvzsntCFrZHenELn
         wpig==
X-Forwarded-Encrypted: i=1; AL+hErH/XL27csHq5I7Uft3eZWc187EUlwO9BtVe0bkViA3sNz5M1bto1V6212+VUFz6FPQr/jBGpsfib916YmHnBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0L8SZ+Jdmqs2rKag30MsUf0LNX4/hAZ+PiAJ3QpiDlBQDokqy
	rb5EvEbyoc+yx+Hkx3QQponicN/hBhjrj3Y9UIIPuTsu/9EmJ1NA1I3jrHvo7mU4XzU=
X-Gm-Gg: AZFdTZdXgCQ6Cq2hJUd+2I0/UOOqv0cGRJ144htKP5zaMwGO1QfRA12vQEpupDHlWPF
	VkKDEVd1XnUsLZBxl86jdyAm2JCBS+mAcz6aSayNXB9ziFFyrKMjBIQNE5VR8vRj77Cf59NcIdt
	e/tmCKBZ+c2F6kKv95ydp+Q56SfTHq22WzxGtGxXfoPOcLpABylH2tVuQ2pFkKIh3kofzXewpLA
	/X2Y9xgcRmfDtqS4ECHlyTBkKeWIAUraJEVN8R2D4KzyEY6vUniQsnR0Ob8RSC4wVoGSCfAmyY7
	jyfsNVl6TGMlbsM7/R1X0bg2C9xsp9yyRpNxofey7rYIsyBeEgm2721dbVXCDr67IJkD4h9/7sO
	OOo9XmgLQPtsIaLZ9ieJNhd/cU/P0ZbXiUqQEZQO/s2C4btOyu/pGiNtZIpI3Mp8Guo2dNvPFw7
	V5VGf8rnwr/wNTjnhEhTEo0lwhgywY32wpOIjiqQSb7vxlqUsKLsLAFzGryvZZIPMjSW1hUsBgX
	c2U7nplSCkL1kehN/o+gokAuZKLLqo5Ku0LGIOLalcil9t4/7g6qWx2KphQHZYPgQw2yIw66rjH
	KaRSV5JlRymDOmD6LTZQOXMnKjwhwzLH+Cfv3NENG0+HGS5yEpvUc7IvaBUhiYUKhmull4/eA8I
	QKHAYM+X5DB5str6A/SLePNrHXr8XvCajujMObIezX4J8eDGQbOVk2uvo4J/yn/VOX1w=
X-Received: by 2002:adf:e710:0:b0:4df:3da8:ab4f with SMTP id ffacd0b85a97d-4e04b2b6dfcmr4244515f8f.50.1796830096376;
        Wed, 09 Dec 2026 07:28:16 -0800 (PST)
Received: from localhost.localdomain ([196.150.128.42])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm7143686f8f.17.2026.12.09.07.28.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 07:28:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v4 0/3] wifi: rtw89: allow AP mode on 6 GHz
Date: Wed,  9 Dec 2026 17:28:09 +0200
Message-ID: <20261209152812.61713-1-pepe.schlehofer@gmail.com>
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
hostapd requires by default. Patch 2 gives P2P interfaces the HE and
EHT capabilities of station and AP. Patch 3 reads the AP's 6 GHz power
type from the beacon's HE Operation element, since mac80211 does not
set a power type for AP interfaces. It accepts LPI and VLP at AP start,
and other power types make the start fail.

Changes in v4:
- Patch 3 stores the result of the recalc at BSS_CHANGED_BEACON in ret,
  as Zong-Zhe asked.
- Rebased on the current rtw-next. Patches 1 and 2 are unchanged.

v3: https://lore.kernel.org/linux-wireless/20261204153121.55841-1-pepe.schlehofer@gmail.com/
v2: https://lore.kernel.org/linux-wireless/20261203111123.62650-1-pepe.schlehofer@gmail.com/
v1: https://lore.kernel.org/linux-wireless/20261129120744.88178-1-pepe.schlehofer@gmail.com/

Testing: RTL8922AU with firmware 0.35.80.3, using OpenWrt main's rtw89
driver (backports from 7.2, plus commit a8cddb62c573 ("wifi: rtw89:
check return values in rtw89_ops_start_ap()"), commit 154d3668b645
("wifi: rtw89: set RA init rate level when the station RSSI is known")
and my two 6 GHz fixes from rtw-next). The series also builds on
rtw-next (arm64, W=1).

With v3 I reran the AP tests of v2: start with LPI and VLP, a refused
standard power beacon and a new start after it, power type changes and
a channel switch on a running 6 GHz AP, and the failed-start unwind and
the blocked-VLP fallback with a temporary patch. The P2P GO check with
a phone was done on v2, and patch 2 did not change. The P2P client side
and the reset when an AP leaves 6 GHz are still not tested.

The two questions from the v1 cover letter are still open: the
fallback when policy blocks VLP, and whether the Rx bit could stay set
with Tx path diversity.

Josef Schlehofer (3):
  wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
  wifi: rtw89: share HE and EHT capabilities with P2P interfaces
  wifi: rtw89: allow AP mode on 6 GHz

 drivers/net/wireless/realtek/rtw89/core.c     | 12 +++-
 drivers/net/wireless/realtek/rtw89/mac80211.c | 27 ++++++--
 drivers/net/wireless/realtek/rtw89/regd.c     | 68 ++++++++++++++++++-
 3 files changed, 98 insertions(+), 9 deletions(-)

-- 
2.54.0 (Apple Git-157)

