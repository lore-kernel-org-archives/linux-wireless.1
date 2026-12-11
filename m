Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011586;
	b=lBILwdq8QNSBc0U3DwV2wNXtOzkwqew9D/P97LMBAwkE+9zXpmt2XZpEa0ZBy0Z/knat
	 yfFuMpfM7rpaVoUn38CkmP6ov/J6NIQ11pnIsrrQrfkX7L5/hZcW4wW7/N9Jm/MhUWgKf
	 llMWLECweHQqoLRrJXaN0qZqSemBDbtMWZkgbKene0x52335A4NGCUTs2a8om+0PlDoZf
	 wWnTD0PD1N19iyfvLuGLtPfiuqkcbk1GhS3+LyN6MJXXR2r72zQYRk/Eeg3F/nBVJwJgq
	 34WaLur4ne2xQ0dHOf6vtIECHDnJoCWOYMfExWic6P48rNijisudkqO25nv+4la5LbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011586;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dr31f+ESU78r4L+KSWBHKJEU0krc/9u/Z37o4ZHFkzg=;
	b=wqN8fmdlQbU3Iej7IfgP3qIgi1W5RML9NRspMelvl84qs5Au0oCIt3LSmcXwxMZ4CCE8
	 ad8AZuEcxs9XLxMsjhix85v4tW09qFcf8KDTsD3kZkvz4y84I66xP4a2DiRH9jlVRoaEY
	 DziTHuiN0LbYR9lWJxe+MkSqTgE6abGHtAwkycCWsxFRQainjo46allNlvVHlCs1iaBNz
	 v5hzYiFsfqc4KCvHcmG8BAzCkhQVbnf3tuGDfxgkOv03rrAUYAHS303GztJXJMooB3mxz
	 ggOtHj5Xp68VNYLwo67zDoALa5+VCIVNrPiNmuIWqF3lsfGKSY0a5d4PAFT2jeyukog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=l8Y+HPEn;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18269606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 17:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18269606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=l8Y+HPEn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797011573; x=1797270773;
	bh=Dr31f+ESU78r4L+KSWBHKJEU0krc/9u/Z37o4ZHFkzg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=l8Y+HPEnA8XP4xK3UVX6NcW3G44qnZn+LdIeWQwCLL5k5iYRuSjFENqG48rB3W6Ue
	 MgSDC3HGsTpGK9J0wg0ABHBNxyyfosGy2D4uj/NFAfhyOUbRf4pQ55EKb+qz0fTnJu
	 qPNpCsLMLOr1PfnI4946K5l1xF53POh4rwSJDOUXMZY47VfMJQa53a19bdSZid8zz1
	 y3t/tTOzGVkcqxH5QDTUzDwxdCWFsubmLOePRz4MdURT9fq6blewtDHTYiBl18+6Sf
	 mb0x+6XE5AZ0r34+915bZ4d4BNZxhmyXDSV34wFoIVA94NzjAR+Wg/bxHsJpWKME4x
	 lj2Ob8vHsiULA==
Date: Fri, 11 Dec 2026 17:52:49 +0000
To: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>
From: =?utf-8?Q?Fran=C3=A7ois_Bouchet?= <fbouchet@pm.me>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: ath12k: WCN785x stalls ("time out while waiting for fw stats done") after AP channel switch, blocking rtnl_lock users
Message-ID: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me>
Feedback-ID: 68165238:user:proton
X-Pm-Message-ID: 1beb9583fdc878bd983239d77188caf8c9d79a2f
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

Hi,

I'd like to report a reproducible stall with ath12k, triggered when the AP =
performs a channel switch (CSA). It reproduces with current firmware from l=
inux-firmware.git.

Setup:
- Card: Qualcomm WCN785x Wi-Fi 7 320MHz 2x2 [FastConnect 7800] [17cb:1107] =
(rev 01)
  chip_id 0x2 chip_family 0x4 board_id 0xff soc_id 0x40170200
- Kernel: 7.0.0-44-generic (Ubuntu / Linux Mint distribution kernel)
- Firmware: first seen with WLAN.HMT.1.0.c5-00481 (2023-12-06, Ubuntu linux=
-firmware 20240318); still reproduces with WLAN.HMT.1.1.c7-00108 (fw_versio=
n 0x1103006c, 2026-03-06) from linux-firmware.git
- AP: Freebox Ultra (Wi-Fi 7), two 5 GHz radios at 160 MHz with DFS enabled=
 (36-64 and 100-128 blocks), MLO disabled

What happens:
Whenever the AP moves the client to 5660 MHz / 40 MHz (channel 132, presuma=
bly after a radar detection), from either 5 GHz radio, the driver starts lo=
gging "time out while waiting for fw stats done" every 3 seconds and never =
recovers. NetworkManager ends up in D state and the desktop shell blocks in=
 rtnl_lock, so the whole GUI becomes nearly unusable. Disconnecting and rec=
onnecting does not help; only reloading ath12k_wifi7 restores normal operat=
ion.

Four occurrences, each with the first timeout 4-5 s after the CSA:

Old firmware (WLAN.HMT.1.0.c5-00481), AP on 5320 MHz / 160 MHz:
  Nov 15 17:45:54 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH=
 freq=3D5660 ht_enabled=3D1 ch_offset=3D1 ch_width=3D40 MHz cf1=3D5670 cf2=
=3D0
  Nov 15 17:45:58 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while wai=
ting for fw stats done
  Dec 10 23:06:52 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH=
 freq=3D5660 (same parameters)
  Dec 10 23:06:57 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while wai=
ting for fw stats done
  Dec 11 11:30:17 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH=
 freq=3D5660 (same parameters)
  Dec 11 11:30:22 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while wai=
ting for fw stats done

New firmware (WLAN.HMT.1.1.c7-00108), AP on 5640 MHz:
  Dec 11 17:45:11 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH=
 freq=3D5660 ht_enabled=3D1 ch_offset=3D1 ch_width=3D40 MHz cf1=3D5670 cf2=
=3D0
  Dec 11 17:45:15 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while wai=
ting for fw stats done

Tasks in D state while stalled (ps -eLo stat,pid,tid,wchan:32,comm):

  Dsl   1409   1409  -          NetworkManager
  Dl    2622   2622  rtnl_lock  cinnamon
  D    44413  44413  -          kworker/u64:5+events_unbound

This may be related to the series "wifi: ath12k: harden stats/rate handling=
 for WCN785x stability" (Feb 2026), which shortens the VDEV_STAT wait. In m=
y case, though, the firmware seems to stop answering stats requests entirel=
y after the CSA, so a shorter timeout would reduce the impact rather than a=
ddress the cause.

Workaround currently in use: staying on 6 GHz (no DFS).

I'm happy to test patches or collect more logs (e.g. with an ath12k debug_m=
ask).

Thanks,
Fran=C3=A7ois Bouchet
