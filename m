Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983888;
	b=QDWC+4R5eoc1eZL/CfR2MMA1HG0ZPxVhWjj9zLAmtht/spCYcVFJGjVj2n+oqp+BwL4V
	 iMQ3s3BmBitFfN0nfBb2eX+hqKTYp5gS4zxYA/AxfWLiZYw6psKEK0ZAFwiAliImCNxuG
	 PrO/BPmLiZnCy767yAQHWu1iUVziVr8w8lzaoMO/lv4rVkdc3tP6voZsUteU9zs982Z3E
	 dFAnw91av8R+D81eYPYYFfBxUrgMAJBdkrk0c1u09cZO9gjCHNgwgW3GUhHU24mRzBjke
	 B6yZ1Sg3Urlr7K00BAdecQWL+KCY7cAm8Vc/z5ITwshu8UKQ4Y8BB6UzIj+uG9f821Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983888;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mbC3z1yitG5VgjT6dRmBvanQWRV844ukJRRuTzWXs60=;
	b=Ij/MCc+YC4ZW3WfMBlZ/TRUiodOhUvSDgCjhXSGNHxJs4bZh8RV0Fp9c6TW3/W34lg92
	 wErgKvmCeo7YviYkVy1ljBmrjRsSDseN4tcpR758139oWM2mc2JPfAsT00n5qDD4YR+f1
	 GQCmeoeBbUlZWAf+3GuFFV0GhddZ9hYFsxaofAna70KzDsYZHEQtTS+gw5T4H4K4MXQMm
	 YI+mgxTExInrlbG7WSgOOY6AkRHKNCxLBB8WJ1B5PPrkajgY9Z5k5h2fDCwrPnPj29pau
	 dUf12KxaVhoeht7CpWQ/eyYUgmC5xjwcJ3aRoODYpuQD+unCIwJ6RNQ3YVmNeK/MU5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="l/43BPYB";
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D887A606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 20:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D887A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=l/43BPYB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1795983883; x=1796243083;
	bh=mbC3z1yitG5VgjT6dRmBvanQWRV844ukJRRuTzWXs60=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=l/43BPYBJqbXonLUungtPyukGE6rfRDqsr6iB26F7Rkvta3hEzhK9hVbESeXUaSy8
	 v30D8F1vNYSruDwSUCNGfs2n0w3GJLbbrKqdLnJZjUkndFDiASQ6WRA6SGJbytPSTH
	 MxPFxo+Npm0sfqJgPj2tr4zTuJbyB598M2twpqAMF7Pia5N0evd2OmqETTlGOjcJx3
	 KgI+CiZnQw4OBaO4vldmcIEsZIUOnXgLPSetDd1LiyqkCmFZGrjhcFxvFdxGbEJ1EZ
	 rt9iGmX1jnEQktkOvOTuAcdBMHEH4mapCNdlCuvJht+JeyBGZEXeTqaDyhX4XHSMot
	 tKcO6VN91vz8g==
Date: Sun, 29 Nov 2026 20:24:40 +0000
To: martin@rfdeck.de
From: noliox <noliox@proton.me>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com, rtl8821cerfe2@gmail.com
Subject: Re: [REGRESSION?] rtw88_8822bu: severe throughput drops and USB errors in USB 3.0, stable in USB 2.0
Message-ID: <1J4uQHHGXi8zjv-mn9jBZFYiVJky4d970LNEx75_aITOOSQGu9-zvk3h56PWb2CguI_7MtbKNxQdcGv6L2UBBsuCg_YxNCjsorDFU7NDCuI=@proton.me>
In-Reply-To: <20261129124912.Horde.kkahyRH_F9yszmmTQ4ZVd2O@mail.your-server.de>
References: <20261128231309.Horde.6X__O6-Q_6BbxNQxiTllp6g@mail.your-server.de> <4Wl7Boxxf4oErMUGzqTlx6UJpccqSaz_rGkKWUc57ZU_zO7oElwPYSY21KgG9qR0Kh3M8YQKOyjkSPSftlrJd_doAnMvQpmqejuySUv18go=@proton.me> <20261129124912.Horde.kkahyRH_F9yszmmTQ4ZVd2O@mail.your-server.de>
Feedback-ID: 215756000:user:proton
X-Pm-Message-ID: 62c82b8fa4301d39ba138a5e0cb93b3f57524a1a
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Martin,

Thanks for the pointers. I followed them.

1) The wpa_supplicant/NetworkManager log around 22:59:06 (UTC):

22:58:58.8  CTRL-EVENT-BEACON-LOSS
22:59:01.8  CTRL-EVENT-BEACON-LOSS (3 s later)
22:59:02.16 CTRL-EVENT-DISCONNECTED reason=3D4 locally_generated=3D1
22:59:06.1  supplicant retries the same BSSID (it had put it on its
            ignore list for a few seconds)
22:59:06.775 associated; pings resume ~0.2 s later

The kernel log shows nothing in that window. So the reassociation was
a consequence of beacon loss, and the open question is why no beacons
were received for several seconds. This capture was on 5 GHz (5260 MHz,
channel 52, with another AP on the same channel). My earlier "stable
with N" test was on 2.4 GHz, so Y vs N has not been compared on the same
band and load yet. I will redo that on 5 GHz.

2) Code. rtw88's usb.c does differ between 7.2.11 and 7.3.6 (I compared
the stable tarballs), but the only change is TX queue selection for
broadcast/multicast frames. rtw_usb_reg_sec() and the mode switch are
unchanged, so I agree this is not from rtw88. In xhci-ring.c, 7.3.6
contains the new EP_DROP_PENDING logic ("don't restart endpoints after
port disconnect/link error", from Mathias Nyman's series). My unverified
guess is that this is why the control write to the departing
High-Speed device now ends with -110 after the 500 ms timeout instead of
-71. That would fit the 501-510 ms I measured, and 7.3.5 is the first
7.3.x I ran.

Either way both lines look like a side effect of the re-enumeration,
as you said. I'll report back after repeating the stall test on 5 GHz
with iw event, station dump and usbmon.
