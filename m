Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515727;
	b=5Jc/OsOA+hHFAjMPy4tnaD8kT+c7lzuQqxXZDSkTQo5NMdLLknW6zXFToJsr2xqOLluJ
	 6sEohkFmukcwmtGV99gfXA/ecsrHHyuez0XNggRR6kA9iBInrHSPS0Kw5BevLKa+XLQKw
	 YlSvrzD5WY39jhvBy1eEemIGoNRhCRLiJRqCaTLC82M3j4vr0HpbZIK0YPte+IF6FhwuP
	 7zBvG58CADK8xst1Qp2hmkVTiawZ0Bzm3IU4gBuHMXZV0zseYYpvci3SERQnxIDZSGkfk
	 6VDcYuxfJ6w+OYT2ktxfNVLHAuD6XTPiOGqmWiIo0qI+k4gLp+OCxQj0YiEq3prJx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515727;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=a1Cer30yewI/Fp736zcIf9Jt7iMc7qa2DRCPRZ1OUa4=;
	b=GuA1OjXDZRT4H6W3HbtkLAWEIA/uJrIqdk57s9/K8m9u8Z5EkCQmmMyZ/CNtdc8MN4zo
	 sBJtxKp/S5C+8pw6X3NKyAAos+16HCsPzKgXoM7SOwBMyGMzggUDtxz28HaK0Tn5LD8fe
	 kTm3LYno7Kv7ZIxxERc1HETMCUQkB9yjkrDY5cejhUj+78ZcCd0VFO6BfEISFDg2JBh4S
	 f0tLzoHBRg2/cGUrrFbCMuCmM3NXJH0C4heFPNl2sEm3j4xbQJ7HDxMP1SZpL84begPzF
	 3QHfJQNqypo8O1TohDFIjF1Cp8PoQyttAqOGjx9sae/1LGazhA5o6qFBQZjAB2+j8dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=georgmueller@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=lKjLXdvB;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4D1606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 13:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.net header.i=georgmueller@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=lKjLXdvB
DKIM2-Signature:  i=1; m=1; t=1797515723;
 mf=PGdlb3JnbXVlbGxlckBnbXgubmV0Pg==;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:qQGNva/4zEqA0GaiPvYPYOvSbLXy
   /34rgm3xsleeleV0TcrG4uytTqrcujuHKnJiBQIlL6lZhBGCpWDF4/A3XUNKVLJrQytdOzXZnJv
   SufxM0b/aTXIEc0b8T5luTaQufOzQb4D78ClQqBLVtT2DmBiHoaO+vHFKJ3kf1rA+jX8hGRqhPy
   OzTfqCkk2cYoah8atk/Cg21MeIepATxFxvMR6y9YDYRi7IUWguufLD8awTG+XruhRpO9d5dlaFk
   CuYS8f2QE8jUey+De8ukhiTQwe17aKtcEW4LVSK/Mq7Hqp+BggvDsRUzH/JgBBaNqpUZwoxybgH
   D1ErEgMu7ztH3g==;
Message-Instance:  m=1;
 h=sha256:
   +jFQghTvUdtpkzuKzmTO65SYF06Cp6SL/mifgJ8+Y8Q=:
   yKLfLtd+/MKaZpb+PddYiU4cC8cJM6P+TQiv9sVQDCI=,
  sha512:
   a4bRGQBAazAt8YgOtq1eRWEje+KPGpp/lKck8ABkWI5SSwJ3jpVOnrcBLhhd/SkRcnHHn7jnaLYezaPC9kH5EQ==:
   RUfU6Zsuc0sYsonekxzt6lrrSxy13N51jw5kzaYLBiu3gQ2FXleK/PcLiV5qaAsV2cLSYoU/6fbI8LTFIxYhAw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797515711; x=1798120511; i=georgmueller@gmx.net;
	bh=a1Cer30yewI/Fp736zcIf9Jt7iMc7qa2DRCPRZ1OUa4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=lKjLXdvBnTqNSBueYz4TzP8Lslxr3uKA0wq9gNhwVr9gv94vQwZhbYVPxV2LuhAz
	 5j2Xz/7ajJ7qZFrZMpcWtyxasuO22VuJTOdUn2XQPWv22YH0J04pj48M+P1KohV4L
	 l0lqD2gtl2EliIkPOUBZMVoDo/n07tck0DJg+RaMTOqG37KLI2GHjj8TP8Cgy/5rg
	 7LObrB/ZlOoOLU9oR9fHciEM6IBxsePkwqDJ+n3A9sjyLdrZ1lXdR++xmiNsrCXRV
	 265R1YZTQjLkf7FpPQvVACOfFfOmJfpNd4ZQF6qzqdIgjR7MGU9yCehohIrGyyzbP
	 u3giXP+1QVwsstQNEA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mq2nK-1y8HpE2zz8-00qFpZ; Thu, 17
 Dec 2026 14:55:10 +0100
Message-ID: <238c7421-8760-4cb5-8545-8fe2240e565f@gmx.net>
Date: Thu, 17 Dec 2026 14:55:09 +0100
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rtw-next v6 0/9] wifi: rtl8xxxu: implement AP mode for
 8188EU
To: Mehmet Fide <mehmet.fide@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
 Martin Kaistra <martin.kaistra@linutronix.de>, Kalle Valo
 <kvalo@kernel.org>, Taehee Yoo <ap420073@gmail.com>,
 Andrea Merello <andrea.merello@gmail.com>,
 Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 Shreyansh Khajanchi <hi@shreyan.sh>, linux-wireless@vger.kernel.org,
 mehmet.fide@screeningeagle.com
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?Q?Georg_M=C3=BCller?= <georgmueller@gmx.net>
In-Reply-To: <20261215125548.2635981-1-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:+RiX8TBj8nqJZg/8neb4fTmMeqOZ2towt45qWe/QyU7f6MvkWQw
 mZUvS7y40pWjMqV3AwMIQEUBiAbf8ES+kmi0NMon7Mz1sWjds695zBm4W6960uzyMq+a+W7
 OUmpspMqCoeofJcbS2zf/UjDJroQn30Sxb4hAL9I2jka5+WZSe2KwutGmp6EEgGOaLmjJtx
 /c2POLoVq+LR2cqeZP3VA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:4tLp1wtds+g=;o9260FtIVgGK3wRiUiJRYOBsa0H
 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

I tested the series (ported back to 7.3.9 and including the other already
merged rtl8xxxu patches since v7.3) with a TP-Link TL-WN725N running RTL81=
88EUS
chip running in AP mode and successfully connected with two devices (Lapto=
p,
Android phone) and a stable connection on both devices.

Am 15.12.26 um 13:55 schrieb Mehmet Fide:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>=20
> This series makes the RTL8188EU usable as an access point. It carries
> Georg's RFC v4 [1], which he handed over [2], with Shreyansh's patch
> that enables AP mode [3] last, as Ping-Ke asked [4].
>=20
> Tested on rtw-next with lockdep and kmemleak: ten stations stayed on an
> RTL8188EU AP for 30 minutes under TCP load. Two RTL8192EU and an
> RTL8723BU behave as without the series. Known limits are in patch 9.
>=20
> Changes in v6:
> - 2: sta second in update_rate_mask and fill_txdesc (Ping-Ke [8])
> - 3: struct for the TX report item, length check, local sta_info (Ping-K=
e [9])
> - 3, 4, 5: Co-developed-by instead of notes in the commit message
> - 6: dev_dbg() instead of a station mode check (Ping-Ke [10])
> - 7: KEEP_BCNQ_PORT0/1 (Ping-Ke [11])
> - 8: if/else with the existing TBTT hold code (Ping-Ke [12])
> - 9: the known limits say what they cost (Ping-Ke [13])
>=20
> Changes in v5:
> - PATCH instead of RFC; Mehmet took the series over from Georg
> - new 2: pass the station to update_rate_mask, report_rssi and fill_txde=
sc
> - 3: ra_info per station, own TX report item per station (Ping-Ke [5])
> - 3: group addressed data at 1 Mbit/s instead of the rate of mac id 0
> - 4: one rtl8xxxu_update_max_ra_report(), no mac id range check (Ping-Ke=
 [6])
> - 5: no ra_info fallback for the security CAM index (Ping-Ke [7])
> - new 6: warn about an invalid TX report item 0 only in station mode
> - new 7 and 8: beacon queue and TBTT hold time of the 8188e
> - 9 is Shreyansh's patch instead of Georg's 4/5
> - lines wrapped at 80 columns
>=20
> Changes in v4 (Georg):
> - add commit messages and missing Signed-off-by
> - allocate ra_info with devm_kcalloc() on the USB interface in probe
> - limit the TX report items to RTL8188E_MAX_MAC_ID_NUM
> - refuse stations whose mac id has no ra_info entry
> - add patch to set the macid in the TX descriptor; fall back to
>    ra_info[0] when macid is a security CAM index
>=20
> Changes in v3 (Georg):
> - fix compile errors caused by testing on machine with older kernel
>=20
> Changes in v2 (Georg):
> - add patch to move dynamic_tx_rpt_timing_counter from ra_info to priv
> - convert ra_info to a dynamic array
> - update max report mac id after station add/remove
>=20
> [1] https://lore.kernel.org/linux-wireless/20261126105742.1086282-1-geor=
gmueller@gmx.net/
> [2] https://lore.kernel.org/linux-wireless/03be9df5-43e3-48f6-98bb-27d7d=
7ba2074@gmx.net/
> [3] https://lore.kernel.org/linux-wireless/1381CC32-E73C-483E-8F64-27EDE=
6AE8E6E@shreyan.sh/
> [4] https://lore.kernel.org/linux-wireless/f8385f6638854ee58f9c7204208be=
49b@realtek.com/
> [5] https://lore.kernel.org/linux-wireless/f5fd26714d214ba2a5f32dd4b8178=
c8a@realtek.com/
> [6] https://lore.kernel.org/linux-wireless/1a3d251f7532436d852271707583e=
155@realtek.com/
> [7] https://lore.kernel.org/linux-wireless/c4de3be293ce44df8ef51a3af2291=
597@realtek.com/
> [8] https://lore.kernel.org/linux-wireless/19045560fc2a4f39a17140fab15ab=
bfa@realtek.com/
> [9] https://lore.kernel.org/linux-wireless/61bf9ec9f38f4b8180cc98ca5d77b=
3dd@realtek.com/
> [10] https://lore.kernel.org/linux-wireless/3ee0e78ba92e488a9a523f9bde7d=
2ab7@realtek.com/
> [11] https://lore.kernel.org/linux-wireless/ffbcca56c18647129b364f0b6675=
f946@realtek.com/
> [12] https://lore.kernel.org/linux-wireless/b522301766f541d89c375f66b023=
dab9@realtek.com/
> [13] https://lore.kernel.org/linux-wireless/a6847e13fdaa45e9a174cf9b61dd=
d11e@realtek.com/
>=20
> Georg M=C3=BCller (4):
>    wifi: rtl8xxxu: move dynamic_tx_rpt_timing_counter from ra_info to
>      priv
>    wifi: rtl8xxxu: handle rate control per station for 8188e
>    wifi: rtl8xxxu: update max report mac id on station add / remove for
>      8188e chips
>    wifi: rtl8xxxu: set macid in TX descriptor for 8188e
>=20
> Mehmet Fide (4):
>    wifi: rtl8xxxu: pass the station to the rate and TX descriptor hooks
>    wifi: rtl8xxxu: log an invalid 8188e TX report item at debug level
>    wifi: rtl8xxxu: keep the 8188e beacon in the queue
>    wifi: rtl8xxxu: use the vendor TBTT hold time on the 8188e
>=20
> Shreyansh Khajanchi (1):
>    wifi: rtl8xxxu: Enable AP mode for RTL8188EU
>=20
>   drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 183 +++++++++++-------
>   drivers/net/wireless/realtek/rtl8xxxu/core.c  | 105 ++++++----
>   drivers/net/wireless/realtek/rtl8xxxu/regs.h  |   2 +
>   .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |  45 +++--
>   4 files changed, 214 insertions(+), 121 deletions(-)
>=20
>=20
> base-commit: b866fd20c9077c979a6269594f9cf7f77df09119

Tested-by: Georg M=C3=BCller <georgmueller@gmx.net>

