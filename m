Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978157;
	b=me+GWq8GDmW+ixkuVw3NGdkZBgOlE89fr2sc8vAXkFsRFFxnD1AVHTe+HeoeqKB0MdIc
	 Rl9mghQdISjjhsJpXnB58NQ8MFnITvCDwF7/C60eKMHCz052c5+GsTgzZCSdeP6ddjwt/
	 dvp7NNy/jtdQal53Qgv2D0iavPEup1PoMVUaRRhQi5PsGvK8w/wwkMlrIMKtgl04mtnsT
	 sejlPYT4nxSa/d7cSnbA7svII+2FwEF0E2z2rOvzB73uUt6HkrWKzK8l1WOyCdU922g93
	 UWVhwpPglk4/tbMrDwsceBfxBYSuyFRpmz1FOfR+ZR+D4iTu9JQUNKTpc648PHgATNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978157;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OXV7WJ6aTYju6Bzv4+jT18e/LiUOiLe63Y3uYPHrS98=;
	b=Emz1/pne+lw+mw07C8AyBayoBPf718I8QjBc1c6fwlLXOdbRIZoQu/sD+GTt7ieqdVIN
	 eIdG1iv6gljNV14vL4wSaK5lWGFN6cJFV0pAJFxE1qBPNyT4ozerbJXLkGl8KGiml1IS9
	 lCycLnAJQX4eM32nerlj8pxSunwD4rIW/uirjs4WyvkiUQYV3cWFRWaPh/8per+c9k9nE
	 ZzUU5V796kbjdWQZzl/hnUae1ieH77XKBZx4ApAbTw0qgQSOgD9cD4/tMmRA0FZ1N8muV
	 d5lq+lss9x2ZRAaAMRWtwnketjCrp5KJykAE5ZkWngbxQsaf1SN2+cJDq+OKn7tcH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=hq8zn6yY;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CD1606A327
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 18:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CD1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=hq8zn6yY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1795978154; x=1796237354;
	bh=OXV7WJ6aTYju6Bzv4+jT18e/LiUOiLe63Y3uYPHrS98=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=hq8zn6yYewk1aztynRHXTL+tW5NfOPW+cZJJjLixvgjXQrs5SNVUmNkQx7KUipnH+
	 YAQwRn5DFzZ1LHj8PH7jHE/SyXCPEeYPcvwpD3GPzLCsvqlAbT70xhj0bHexFbR3wB
	 3PxPQCFHOzjNRWAa5x10Y88AGA2gx+2cEwbqBLbShU5Xt/UBKx7kyyp9P0DwkaFvkf
	 ZkORpKaKdC1JDJeiSeOIZ+Zp/8dqqaCe8mzYfcs1uSnJ0ls3UW9lR+k9uiUztptBcO
	 a1QQiomiiFNEkzPMbdJgvsVwb0IETs/vilb6h/OqsAjIOnsgJj1rIAkRtrtb69B2yv
	 De2RW3VZLzwGA==
Date: Sun, 29 Nov 2026 18:49:09 +0000
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
From: Kjell <thewizardofmagicalcolors@proton.me>
Cc: "pkshih@realtek.com" <pkshih@realtek.com>, "linux-firmware@kernel.org" <linux-firmware@kernel.org>
Subject: rtw89: RTL8852CE firmware crash loop after linux-firmware 20261124 (fw PC = 0x20150b6a)
Message-ID: <mWlUIGwzmjJrwQ283sGe75RpV_ecPn8t0wIWF4xRKnO2qQmQQQwH0sb2XVjBbcMpqGvYEhUImFvFoModvnUKRmdr4Q5Dget7lKhfZ6gS9Y4=@proton.me>
Feedback-ID: 175153768:user:proton
X-Pm-Message-ID: e90eee643e4215671858904948e5d8951561f826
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

Hardware: Lenovo Yoga Slim 6 14APU8 (82X3), Realtek RTL8852CE (10ec:c852)
Kernel: 7.3.6.arch1-1
linux-firmware: 20261124-1 (regression from 20261019-1)
Driver: rtw89_8852ce

Symptoms: with the firmware shipped in linux-firmware 20261124-1, the card =
enters a crash loop whenever it transitions out of low-power state.=20
Traffic drops in multi-second bursts. dmesg repeats:

  [ERR]fw PC =3D 0x20150b6a
  FW EPC/RA =3D 0x20148bb2
  SER catches error: 0x4000
  firmware failed to ack for leaving ps mode
  c2h reg timeout
  rtw89: failed to leave lps state

The same signature is reported by multiple users on the Arch forums:
https://bbs.archlinux.org/viewtopic.php?pid=3D2315161

Workaround: booting with rtw89_core.disable_ps_mode=3DY (or
"iw dev wlan0 set power_save off") stops the crashes entirely and
restores stable connectivity. Users who downgrade to linux-firmware
20261019 also report the card works again.

I have full dmesg logs and packet-capture timing data available on
request.
