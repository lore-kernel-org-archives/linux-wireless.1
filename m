Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953867;
	b=FRT+I99L3Tqp3BHD+nTMK7E85Yl7Melmatfjs+WE8LiEYTxmAt88Rz6rv1PqlBru4w4m
	 BfM0rfXHf05mB9tiAnIb24WcJl76X4l9PgKTeOfxCt7VMsVVL0JibLpZyQISv/B5mhxGh
	 bye4BBEDlYjcL6fdx0jug5zRxnj9VSu1rNHgZ6cJkqhbmtRUfkV9IQpcha6RyYO2JlDUv
	 B4XlSr2PDqJJ2X+i+mr+KsUW6GU+IBFiFhdODndyVaH5n1R8L3ODf2yTnKd0kHkYQPhGB
	 TbX9jO45J4lKxw3OjPtMHI7tOJhHnEdnVOaKEJGN3tM3DOYcta/vHaBHXDrLq4Smdrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q+cs9+v1xCQqwLPeiw+DVe+B0pRRNJinkCMgg3Tlujg=;
	b=Qo8wih0sfDqZDqU7XVty/KwAaf1+mBg0tL56Fy+11pfzUNJzvwZhlz4+wBUlinQ5kY6m
	 IT9EpYT936PgnTADm334tWBu1aiVKY9y36+0tIOIwgoNSfmgMgAMGSC+NC9uYH5eIr5Q3
	 w1eylVBbyZ+N33/s9lzFj/iADJZUtsQUNA+5uFR/Dmv5Upo4HzA8wjKDvEcPq9HU7PGUU
	 aGamjHt56plGsRDR/Pty1Itvew0B0TZg38q4nhSrdwp2usyZoXBJV18hfTUReng4cyHV0
	 wCymiK1pYfXCdElnJZ3igUPC0dIV4APnXunm1NZY23D2sL7O4znu6dBvuQ/MpHgy0Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQfsgzXY;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08757606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08757606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQfsgzXY
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf1681so631134c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953866; x=1797558666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+cs9+v1xCQqwLPeiw+DVe+B0pRRNJinkCMgg3Tlujg=;
        b=sQfsgzXY8XpzHb5WdIdAb6UxhfMNu7lnbpvqzg3PpNPw3MZmeu4oBrXvqkMRyuNT05
         zxoVRdJmBfYaCqwz9R2wxhDmQwOQYEqcjbq8bd3rGqRvWCowL30IMbImnSVK5wKfjH5w
         ec0wvWvyCeZu0zRK1LDFwtPLD+XHIaWdVTwI6xLIep151Fr5GD0sTUhLlkIRpL4LpBTK
         dwCt9DMpOureE1d1IjAxbjSbHU0hMQUtMp8rrBH5bgIVuSplQKKy4N8HuafrCdU40JrL
         b5C43KeOX5Z2ttvEu8F5IiRw9SufCh83gEhhXmI61HyXnq1YO/p1+wbXHJg4h1NmI870
         2xMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953866; x=1797558666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+cs9+v1xCQqwLPeiw+DVe+B0pRRNJinkCMgg3Tlujg=;
        b=gZ7DVcGlFGp2MmUb6BtsP4tkl5a5Cy2wB6iUEp0iS1WIdumrdc1xpDrW+aq0yaJG0t
         l8QhrOKAXQDTuctm1SL3x/PVYjLNzHaDlFljL7PpO5u92aFGbK4CgvlqTjLfqrDReDVO
         ReQom3at/eYFd9Afum/j2mfwShbwSfKwPH5Uen4qK7wCVdWwoCJF3+LvSBrMq4KzvLVX
         CB82JLwZVWllxdTcagJ1chJG2l1MFNSitrouxjA8DklbVPyAApbzF3mgg2cuGHLo/lFW
         HG9C/qYNokO1vQkq7leqzs51M6QoSgALtLpktutrTYT0f2CDp907w5AaeQu6u907INcU
         jBZg==
X-Forwarded-Encrypted: i=1; AL+hErEiM3oeRk3SUrvj4o1IEZ7/D53EzbbNgEaxwqsbyupasbriwsaW2IKWUhP8M5d7lgRM6XUN0p7yi7fB8BbWsg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9OLH8QjUMi+XOMvdVw53Y0+E+pR2sYh9khdWkE8mb6yK5sd/bi
	2RjnUEc9+xGx9SIkTfLSIjy5VLj7k6SFgu8t6ysqE0eGICf4tMrUzVxAOGntGg==
X-Gm-Gg: AZFdTZdfo/BcMfaD3Ani/5fIiT0K2R59qNJehJbPqYOCjEIIlV6MhPIvc6hnvsHtpii
	rtiBgsLQxF1ujPmfpO6RGT8zfdKio6vRW0Lrhszaq2XdVVa5ZrhfnQaJeW5lZPjkjl+Kzt4Gpzz
	PvcyKuSu19NK1/OmdRpFeZnuvJMjBcEC4pU13sp67Z01EAdh4rTCdzhSxWJsATkAxG55Gbo6iLv
	TSReIgUaBv0ENwm/RfkmnBAjzeo0s0PrpOPINBwGSRdULfHw8QBOR7ctLiDhlYRgElYkiNVZJsw
	qoxKmpNLEAnByvoW/iOvQaVWTTCSCPRlRuyH57G/yPnpokEn9akf2VyWX9KMuO+Sl2niQNwQvON
	3WhuOyPeynecsAJUVzALGs47Uh1VP109Z/fVMlVcY6dDAHBAhvmuO8H7oUCA3e+9UB5Y+s0ObEF
	gtSUFlms9wrv/s5SF7YCRCpJJxuef9Ho6i698ZPXdXydhx5wZIm3EKCROKYJwm9sQX3sywpGWmm
	qNA4wpqUeTdvMWdjcL8O4Hvxi/11f1ibr6FeVVc4ReY3lBkq6AMXplAo+jT4oYZNzSRsyICiK+N
	GDx+kLLwF57z+yvAymrH0xXanPeWkCpGxlk7Fw==
X-Received: by 2002:a05:7023:cca:10b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1b614c20d8fmr1098413c88.0.1796953866167;
        Thu, 10 Dec 2026 17:51:06 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm421005c88.13.2026.12.10.17.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:05 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 0/3] wifi: mt76: mt7996: fix per-radio RTS threshold handling
Date: Thu, 10 Dec 2026 17:50:58 -0800
Message-ID: <20261211015101.2961031-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This 3-patch series fixes per-radio RTS threshold handling in mt7996:

1. Scope mt7996_set_rts_threshold() updates by radio_idx instead of
   applying to all bands.
2. Encode disabled RTS threshold (U32_MAX) as len_thresh = 0xffffff
   and pkt_thresh = 0xff in UNI_BAND_CONFIG_RTS_THRESHOLD so hardware
   programs BNx_WF_AGG_TOP_PCR1 to its disabled state (0x3f7fffff).
3. Replay each radio's configured rts_threshold in mt7996_run()
   instead of overwriting it with 0x92b.

Yanghan Ye (3):
  wifi: mt76: mt7996: scope RTS threshold updates by radio_idx
  wifi: mt76: mt7996: encode disabled RTS threshold properly in MCU
    command
  wifi: mt76: mt7996: preserve configured RTS threshold on radio start

 drivers/net/wireless/mediatek/mt76/mt7996/main.c | 18 +++++++++++++++++-
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c  |  4 ++--
 2 files changed, 19 insertions(+), 3 deletions(-)

-- 
2.43.0

