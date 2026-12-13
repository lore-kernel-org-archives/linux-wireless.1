Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200918;
	b=gyRBCfTg026e6hFlKWRrMbCvMjCbqHYPOoGrQffCWgjvMddy+e7xMQEMtuG7vcsACHZQ
	 ItxhP1QQdj+5oodEF/8QtRSsO+5AqNQNkl06ZBqMjJgbyjD9qexxOziwFWkZIE+y4HUok
	 zTVbE9kG5aRIQGKdOwtTZDPwAoRPnfeZNBwTrNY4xRlnAzoYmtASCDDNVskISx5WUpOjh
	 FjJscC5JJ5IjGaluoOK2ske0rIQalK8uvjbgy0NonVPdm1gpHlv2BkQT2TPxKEqExsOHH
	 fA7XCNs8AfbivUFJMxFvGE9gRELE9/LnKw+9t9lUCKcwuSm6aMIssQ/Jctfim1iYwIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=jw7vd1MGstapXjp84SdewMBYOPWmXck9HsxSAcCCfAc=;
	b=AyeMG37rNyY6K3nnaRj4f2X5N6fazbtvCZibB+Ad6bqj2CCAoBdEFuVZqagb9HT4Xq4c
	 p1yMNDuWJ9PfW4Gt2mcvUe/f0x2AM9Gh+DQwFl5Pb6AoBNjFTJLn88zTRnb0lhLJBm8Zw
	 499HtokBTw2tsY2gLwFaBo3g/kKEp4aPFMqOiVWGkLp9Cl4FeuiePq/8I8GIydmQyjeSp
	 wS8t/vo0zsnVemI2vcvvGuhu/BVRl3Qq+/KAvI5wemp7qbQc+iP/JzZzBMMx28BDrsOFG
	 qt4wGceQEUpWh9QlmrLeb9CHJI1HmV+rOOodGeZs03NPLD46riNiyQ3XmwOplmfUGmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBrL88HK;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9974606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 22:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9974606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBrL88HK
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1427472f8f.3
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 14:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797200916; x=1797805716; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jw7vd1MGstapXjp84SdewMBYOPWmXck9HsxSAcCCfAc=;
        b=pBrL88HKh3sFhpxrcHEeXrg+lvHMk+gX/y3Ed76WMtqMK+wWNBSkE2+UR0k5nrPC+/
         XpQp6kC37SNviq40wURM6j2cz5Cufa7xqXfBE1Wfr+tTDvbvEQzIrSHD2tugMWbA43Qm
         MyDxhYmNpsT7+hxjSx8pLP0bblhecemVlcZPWo4RL5Neflp+wr3M4naVp+ukI9RbEzds
         gr4+BCjuG763TMcjZb+oOtYq30TlCaGt6Bvy2FZFAS4Q6iNJIrSLlO/DVCwe3h096VPT
         k/qCjmHW8dTOMpJvrJDwHe0bH0PlMaIiLRRVIC7aM/8n7GNxDYAl7A1LhD172zeIzjnz
         yBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200916; x=1797805716;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jw7vd1MGstapXjp84SdewMBYOPWmXck9HsxSAcCCfAc=;
        b=SrwU3fERTtrQArKLz1A4QMx7zn4tgQBwqOzagvgDiDS1d+YQbgfiYx+v10MJzQpyrU
         0j1WggP62SaHsc4xyyPn6v4qFkaORPgWcjVNtoCauPdIPYyRloB/hHLspfI2ruVfGQD3
         RoB30bn8McMWQ50TRTbEzMkVpMvtd4cDeoN1jiUxncMS/B/QRt5IZHn3aOSQEL+OEXdn
         sFo5YNss0j0hu5KIvflLCFtMbEDRUevNbBa3pueAoodOPUWJgq6mtsmDeUaxiXu9rC5Z
         zQ59VzMkxPMbnAtHlBF/QD7uPvUjOgkupFcpARq5GFAlQy3dFPFeJ8NikdEATMn7C1tF
         A5YQ==
X-Forwarded-Encrypted: i=1; AL+hErED65p97ULyJQlcZEHvZPfsOavK5wEUFJhzNPqfNy9bnyLahPJ0g6Y3r6IOfVUhqnT6QKbZoTGAhtKFuhmLQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZPHlK+/1SaPOcLmV1I2e4UytFxHAAoDYkoitKenNpo8xIsm75
	BycNYzeUPa0CMh2CnxzdrLo3B1Hea4lqn6zTaru1BDXz6xRjjIKUm1TR
X-Gm-Gg: AZFdTZc+syxPKLfOtExlw2luyHjwbD498BveTSkM98X/7dMFsDJh4AYVfVlczaiuWm/
	YHwSZYYChegq11l7bd3KmrmOI2M8JAnSmpcarD0fg/myAw0+78A19dfh1/uBlVeSwjj8pWTx0Ic
	tlDmhmefb6Jpm8mzB7WCo692CMvwT2XnWeqJF8DYya9Gdc7NTEJhaqgGf7Ri0WylPdgNdRxAQtd
	3a4xTI56bPM47KYATofCLRrElbtbDRIhTfChCyGK7dcFjPkjW7g4CGVqKmj12PjaOq330d6RItO
	x2MQeluBP4NgUJDPnVSN2hdoBGRTb5hdciKAZacKlLRM7j+KsubtZHH+gH+yC8L2FAn+H6l7DBz
	KkRDelEFDorCyRaA9fiEhCFsCv+m7qvEwjroUToP7woeqccyk1I0UUgIQHHEw+Apb/tCWY/XoN2
	LBWCXVyXSbhCCZIqs5J1Xl9h4J13bzh6aMLOaPGDW88KMWkii8Vn8FGsskYdW6AxrDCM/E5oB7c
	89KgH1JCD1rkZFCqxqbqseWV2VliWkU4j73hgkAPOKziHROOZ6Vxzt9jpbnU+lxuliGvn67Vc8L
	QK631IatX9CKquftEHC7GPboWHhAY1JC8LMZFkddsgFX7iY8Yc4J8KidNHl/G2TD4ZCQNlf1trR
	sb9DyMCEToWBhtp5m
X-Received: by 2002:a5d:5849:0:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4e4e35ef97amr9000996f8f.1.1797200916071;
        Sun, 13 Dec 2026 14:28:36 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:de41:3df6:1bb3:e360? ([2001:8a0:c4c6:f00:de41:3df6:1bb3:e360])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2612easm6211602f8f.49.2026.12.13.14.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:28:34 -0800 (PST)
Message-ID: <873ae2c63f046c46162ac24d91535c88587e0933.camel@gmail.com>
Subject: Re: [PATCH ath-current v2] wifi: ath12k: report TX status for
 broadcast and multicast frames
From: Vitor Soares <ivitro@gmail.com>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>, Jeff Johnson
	 <jjohnson@kernel.org>
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-wireless@vger.kernel.org,
 	ath12k@lists.infradead.org, Nithyanantham Paramasivam	
 <nithyanantham.paramasivam@oss.qualcomm.com>, Vasanthakumar Thiagarajan	
 <vasanthakumar.thiagarajan@oss.qualcomm.com>, Rameshkumar Sundaram	
 <rameshkumar.sundaram@oss.qualcomm.com>, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 22:28:31 +0000
In-Reply-To: <2ee1c53e-2c67-4010-8c0f-d0cd675001d6@oss.qualcomm.com>
References: <20261126175323.2390231-2-ivitro@gmail.com>
	 <2ee1c53e-2c67-4010-8c0f-d0cd675001d6@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jeff,

On Fri, 2026-12-11 at 17:29 -0800, Jeff Johnson wrote:
> On 11/26/2026 9:53 AM, Vitor Soares wrote:
> > From: Vitor Soares <vitor.soares@toradex.com>
> >=20
> > In AP mode, once a station is associated, broadcast and multicast frame=
s
> > sent by the AP log:
> >=20
> >   ath12k_wifi7_pci 0003:01:00.0: dp_tx: failed to find the peer with pe=
er_id 2
> >=20
> > These frames complete against the AP's own peer. That peer has no
> > station, and since commit 981050b918fc ("wifi: ath12k: Fix TX status
> > reporting to mac80211 when offload is enabled") a missing station is
> > treated as a missing peer: the frame is dropped and an error is logged.
> > Before that commit, the TX status of these frames was reported without =
a
> > station.
> >=20
> > Report the TX status without a station when the peer has none, and add
> > rate information only when a station is present. Only drop the frame
> > when the peer is not found.
> >=20
> > Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0=
_SILICONZ_UPSTREAM-3
> >=20
> > Fixes: 981050b918fc ("wifi: ath12k: Fix TX status reporting to mac80211=
 when offload is enabled")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
> > ---
> > Changes in v2:
> > - Keep ath12k_err() for the peer-not-found case (Rameshkumar)
> > - Link to v1: https://lore.kernel.org/all/20261116230250.369383-2-ivitr=
o@gmail.com/
> >=20
> > This conflicts with c752394249f8 ("wifi: ath12k: store station pointer
> > only in dp_peer") in ath-next; the resolution uses
> > ath12k_dp_link_peer_get_sta(peer) in place of peer->sta.
>=20
> Since we are late in the 7.4 release cycle (-rc7 coming this weekend) I'm
> taking this through ath-next so it should land in the 7.5 merge window.
>=20
> Please check my conflict resolution:
> https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=3Dp=
ending&id=3D7bad7f258eaae4a5b27f30bff3932941dacf38be
>=20
> The stable team should be able to leverage the original patch when
> backporting.
>=20
>=20

Looks good to me, thanks. It matches the resolution I had in mind.


Best regards,
Vitor Soares
