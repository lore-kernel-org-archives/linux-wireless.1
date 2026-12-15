Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339352;
	b=OtQy83mi6vQZcl16P2MawjQNqPVGsLfV1no4GcaIgdnhuNoeiIm+nnkXaJjBFNZ1+3yk
	 mrZldZmur/4iKBM9TDiYQeo2EcIE6rr5KwoWqqFUzRHvg0TPO11UV1J3cq3SNX/Bmpjsj
	 s4dXEpBzkZkCUm+1BbEd66HXTpXiI6edfFG2CODPhQO9pI+jW3MMgAQsglCbe2j13UYPN
	 5Q2fr4i+FndJCbjAaUz6CuXDK2M7IO/r2P7dqwDf6+swuRxkO56nhfpsf1iE0frJKEMDx
	 tCHU3/GfnX0UfIP6Bzo6XWexIn6ExWweuf8mTRzCQlv3GTpEOEJye1a6M+xepL8Jn2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uIN9MRiHheF9Q/aOjHGxB2lXcmIRvhtZSX+EsjHI6vg=;
	b=hienYygC34KtDaUx2eena16a+hVnCpOehSAMi+MrbDpSR1/h+gDrLR/AfEECOeE1n/fK
	 2oxLqSFkFxbPZvY2ePaVN13XgKzfKOJt5Q0w1TZDofDl2EsZWADUPXHhkQ7NBFvVjjh7j
	 f/gltc15n70K7piA2RP2+udslLZAw3gHsQPSOguEgtTH5Cw5CXkmbwWUPBjQ+Hlt17eGv
	 HKrgYmCDPqpGGq46cJl17YdYGlpCSmrXxY/bvw4LwYRQN2a2M3HxcrtvOCBjenVHI+IHj
	 wMsYMz89JjR2JC45NKwek5cST2lRbA52U6za4eQX8XNHXg/F8vgE1cQo4qv4yHqnhJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcu4kENr;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32BC606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A32BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcu4kENr
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so6325675e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339350; x=1797944150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uIN9MRiHheF9Q/aOjHGxB2lXcmIRvhtZSX+EsjHI6vg=;
        b=fcu4kENrVYa+ic1jDO6IvINJyXhIUjXLMjIercmzrbow7OIdIVgioV/eMkPcpMkmBp
         /Bt/WVRFxObdyrqP8Q7P5ZHLDS40ADKEDrQ75kQEjQKlrb15DqmicL3qCuiXjhs3uX/a
         tSjbAMqbPko6ZGDX5rSec9gIhCkAkKecsC99wPP0C46+/tbGo1jJtqXp7YxUubPJTgBE
         NBajoRGooadpIRgY5KEFS8HUng7jJENvtqPiMCbG91nu7vuXDt4AEBER17m5q67PWu30
         BlPqLJhbG86r7gWvkugn7POu76ONvWyDmeyOilnlCj18w6BQm3p7mRA1ghnKcpqanwOY
         zWMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339350; x=1797944150;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uIN9MRiHheF9Q/aOjHGxB2lXcmIRvhtZSX+EsjHI6vg=;
        b=d/zKCyNBBAZaF5+4SdiFXHuRdVBpoHA3qHQF6XsUN0Xr9KeJVzaDx+Rfj9+mz6K2Pz
         WN1KtV7Bd9pfPXdib5+JTOonbAio/LNn999u7euywrnri3ojK3KveKGTsgukifXp469A
         MgcptLmmvc6cT5peheG5TIhexxzG2tJar/Csy+oGfvT4sxKHo+w/wHxTuMX5eEnmgL4A
         TQRmq7MlgASeWaP2eS2Pz1mQwEYqsJL0ut0zwnRs3NPuqrr6aHXHZ2coZPUzzgAkJkAO
         aAA7LvrmA/Vj3+2hwZ6lZr6ELzHFUvkIwxjswzMvVt2i3mSIbKiH2tdgbJJQSKrCHg0l
         pbmQ==
X-Forwarded-Encrypted: i=1; AL+hErHG1mb14a7s5vVAPoXjc4aDbPrUW+OBseuYXcnph6uxF8xdbQa78m5sl/TkLtqm6aUxG8T0iQTTUsQr/ZF+qw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnXupQJTsvnU/0U1MswIXmPLjCiM9e+dCqO5jB7ou2ifD+1fuv
	xPEKZNvof+MvozggtvRS6q6pDaBjPuOSxu3MIIBxhVPvzGmJNiiI9rjv
X-Gm-Gg: AZFdTZdVbHhzd6Bt8Zyouss7AbBem9Uu5cDdt0cmKtxjGVxcAJYZOkUN8oUmdu7kvXN
	mbfj4dhTchSgZ3hxoX9PfGxA+HBpCROfLIfj3+vVFirlHNpjOescmlho3iQHwbuHVlmRk0yc41s
	CZiShmlzVXyZ3djVpu1UgPt5I44Ow1p4Qzi7+TRlhV/q55Pc+NQji1IWn4BxLmFAk3WYV2du4Mi
	9QRoCIhCzADuF1woFw2RX75Xf6BGlNxg9dWI2hy0hnwk1gQ3+HABolPXeXKA67LtKnTWp74+90m
	xLxx4xjESEpEoezGVuPsjJbGCkrk2m4WJCXIH1SoJ9V5qKfQZdJ9Etl8H+twhMdiV6a5T6cWXrn
	+26anN9n1tKRexJiesuQ3DisCjTRPiyun4iT9SgD1lO/Jf8MsRfrkvZsFwRLvj4a558RjHq35XS
	DacB6wbvxIC3Gm4y356mKVh4kyzm7dCsztGmETCh0/YGma3TBfO2+GNFu2OxGLBOc3Lg4+dXGFu
	v1TmbDDgFRsjeqDLRDXc82SWUv6zCahjBkGTnpOzNUfwOwgks+z48p7nqQ0Rbe/2keGhF8I4gFM
	96z1HPQDz4VR10RI1lAhxCH5FdD+IFxfgSo=
X-Received: by 2002:a05:600c:4e90:b0:4bc:1ec2:10a5 with SMTP id 5b1f17b1804b1-4bc368c536cmr162572855e9.27.1797339349804;
        Tue, 15 Dec 2026 04:55:49 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm80008845e9.11.2026.12.15.04.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:55:49 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v6 0/9] wifi: rtl8xxxu: implement AP mode for 8188EU
Date: Tue, 15 Dec 2026 13:55:39 +0100
Message-ID: <20261215125548.2635981-1-mehmet.fide@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

This series makes the RTL8188EU usable as an access point. It carries
Georg's RFC v4 [1], which he handed over [2], with Shreyansh's patch
that enables AP mode [3] last, as Ping-Ke asked [4].

Tested on rtw-next with lockdep and kmemleak: ten stations stayed on an
RTL8188EU AP for 30 minutes under TCP load. Two RTL8192EU and an
RTL8723BU behave as without the series. Known limits are in patch 9.

Changes in v6:
- 2: sta second in update_rate_mask and fill_txdesc (Ping-Ke [8])
- 3: struct for the TX report item, length check, local sta_info (Ping-Ke [9])
- 3, 4, 5: Co-developed-by instead of notes in the commit message
- 6: dev_dbg() instead of a station mode check (Ping-Ke [10])
- 7: KEEP_BCNQ_PORT0/1 (Ping-Ke [11])
- 8: if/else with the existing TBTT hold code (Ping-Ke [12])
- 9: the known limits say what they cost (Ping-Ke [13])

Changes in v5:
- PATCH instead of RFC; Mehmet took the series over from Georg
- new 2: pass the station to update_rate_mask, report_rssi and fill_txdesc
- 3: ra_info per station, own TX report item per station (Ping-Ke [5])
- 3: group addressed data at 1 Mbit/s instead of the rate of mac id 0
- 4: one rtl8xxxu_update_max_ra_report(), no mac id range check (Ping-Ke [6])
- 5: no ra_info fallback for the security CAM index (Ping-Ke [7])
- new 6: warn about an invalid TX report item 0 only in station mode
- new 7 and 8: beacon queue and TBTT hold time of the 8188e
- 9 is Shreyansh's patch instead of Georg's 4/5
- lines wrapped at 80 columns

Changes in v4 (Georg):
- add commit messages and missing Signed-off-by
- allocate ra_info with devm_kcalloc() on the USB interface in probe
- limit the TX report items to RTL8188E_MAX_MAC_ID_NUM
- refuse stations whose mac id has no ra_info entry
- add patch to set the macid in the TX descriptor; fall back to
  ra_info[0] when macid is a security CAM index

Changes in v3 (Georg):
- fix compile errors caused by testing on machine with older kernel

Changes in v2 (Georg):
- add patch to move dynamic_tx_rpt_timing_counter from ra_info to priv
- convert ra_info to a dynamic array
- update max report mac id after station add/remove

[1] https://lore.kernel.org/linux-wireless/20261126105742.1086282-1-georgmueller@gmx.net/
[2] https://lore.kernel.org/linux-wireless/03be9df5-43e3-48f6-98bb-27d7d7ba2074@gmx.net/
[3] https://lore.kernel.org/linux-wireless/1381CC32-E73C-483E-8F64-27EDE6AE8E6E@shreyan.sh/
[4] https://lore.kernel.org/linux-wireless/f8385f6638854ee58f9c7204208be49b@realtek.com/
[5] https://lore.kernel.org/linux-wireless/f5fd26714d214ba2a5f32dd4b8178c8a@realtek.com/
[6] https://lore.kernel.org/linux-wireless/1a3d251f7532436d852271707583e155@realtek.com/
[7] https://lore.kernel.org/linux-wireless/c4de3be293ce44df8ef51a3af2291597@realtek.com/
[8] https://lore.kernel.org/linux-wireless/19045560fc2a4f39a17140fab15abbfa@realtek.com/
[9] https://lore.kernel.org/linux-wireless/61bf9ec9f38f4b8180cc98ca5d77b3dd@realtek.com/
[10] https://lore.kernel.org/linux-wireless/3ee0e78ba92e488a9a523f9bde7d2ab7@realtek.com/
[11] https://lore.kernel.org/linux-wireless/ffbcca56c18647129b364f0b6675f946@realtek.com/
[12] https://lore.kernel.org/linux-wireless/b522301766f541d89c375f66b023dab9@realtek.com/
[13] https://lore.kernel.org/linux-wireless/a6847e13fdaa45e9a174cf9b61ddd11e@realtek.com/

Georg Müller (4):
  wifi: rtl8xxxu: move dynamic_tx_rpt_timing_counter from ra_info to
    priv
  wifi: rtl8xxxu: handle rate control per station for 8188e
  wifi: rtl8xxxu: update max report mac id on station add / remove for
    8188e chips
  wifi: rtl8xxxu: set macid in TX descriptor for 8188e

Mehmet Fide (4):
  wifi: rtl8xxxu: pass the station to the rate and TX descriptor hooks
  wifi: rtl8xxxu: log an invalid 8188e TX report item at debug level
  wifi: rtl8xxxu: keep the 8188e beacon in the queue
  wifi: rtl8xxxu: use the vendor TBTT hold time on the 8188e

Shreyansh Khajanchi (1):
  wifi: rtl8xxxu: Enable AP mode for RTL8188EU

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 183 +++++++++++-------
 drivers/net/wireless/realtek/rtl8xxxu/core.c  | 105 ++++++----
 drivers/net/wireless/realtek/rtl8xxxu/regs.h  |   2 +
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |  45 +++--
 4 files changed, 214 insertions(+), 121 deletions(-)


base-commit: b866fd20c9077c979a6269594f9cf7f77df09119
-- 
2.56.0

