Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798240687;
	b=xQvw4vhNV17zjLIyDYKn22IExlMbfmIq2VelFlw3UIPT77Cfur6oqQCiH/nYIrHj0xXr
	 GH8x2IeDZVmKmYiZlz1gWIkO0E/ifzSdm+A2sPa+pHh4R3by4uqhWZqZ31MsAJ20oh/OM
	 w6EBvIcMD6GTwYYgYMSJPDaKNxcEQFbtVXRdg2RrFYSsvBnk0DiSErd7Ff8+dbkk/S7qw
	 sDWhv0DB8B52JVDwaW++02+9cb4wp+qGwYrBWWnX+f0r4b3fnSWr/b4dRbYSxKfBbgyxf
	 koa6Hh/jl3vCjf3AzrLNPR4nNYMOPG8B04KqKHQ+N8s+mUcUmOpyNkQ8d821cUeLPyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798240687;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2LhLJRKSSi17Dyb6LLx50SWx+K8EKEXE41F/5ZAptco=;
	b=AIFvGyWRWasRFRIIIOLEpyP5vP6+fPhHUnc4ERWgV6q5WRq/zoZWP+SUi58bfWXn1oHK
	 p1XbTy9dPNzbrNc0GeN0evO3RMvLUBxjBcEKbNxg5YLU3Ls8ZnyNPvEV+ZZv3W4YJfo65
	 1nkKCpikKjoQZWNIsedXWU70we5jHcTKnzwX0P3+4xv6oHAGBeDMpxrCg9KWcfeczVMm7
	 2SnB8zTwo3ACzQWdEqHr5xZJu2IGOKjm2Z9CMt8YgLdg0/9quaVT1EgatUwKrM7FX+yqb
	 IaC+0nNq6xbKRqGBapLSFfO8XT+aKmACvzFnXtxpK6iHmB/3Q0K+7TevRKv0UpURhMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="M/rv4WVV";
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1AF606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 23:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=M/rv4WVV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798240683; x=1798499883;
	bh=2LhLJRKSSi17Dyb6LLx50SWx+K8EKEXE41F/5ZAptco=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=M/rv4WVV1ecP6t8TnG8XzSvSBr/+1sYGXMRk8of+0S13af3bJdvYVuzFKut7HmvgK
	 T4zwI7xDRNvnqz/iiwexeddbzmC/hUQN33jDoPaIKsFp4SwMpY7wXOFtFuADoNYQGo
	 VIEEoQD/OBszAQo77MFODdzQ0RYyD4A2cyGlTWWQHJP74NkeKvG7/oOJdOnRygd4q1
	 FyoW6hV/a3q3exD2/PoPei8JZp9M1ljiuAX+d21kMuk/EfHELF2AzN78+CcFIEEvFR
	 O8g2NxHPOULev4JSNQaYNrR74YnCZfzdreYl4ykBu58ylFDDakgts8hd1HOLAOvAUq
	 xOe/Ejl8rE1Sg==
Date: Fri, 25 Dec 2026 23:17:59 +0000
To: "ath11k@lists.infradead.org" <ath11k@lists.infradead.org>
From: Ariel Palatnik <8847444@proton.me>
Cc: "jjohnson@kernel.org" <jjohnson@kernel.org>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: [REGRESSION] ath11k: WCN6855 hw2.1 fails to start (-110) with linux-firmware 20261224
Message-ID: <5dB86jzHVaQqwIvjc09ZUpVcHfGi-VhnA3-BG9aVipSRjds4HXSgKpXZmQFj2cgkay70XfH8QHRcna6HSrtUjPfMCdjYQjlp-m46RGIP5VA=@proton.me>
Feedback-ID: 64863683:user:proton
X-Pm-Message-ID: 001acf03ef493b310c6c59592c0da4be041c3529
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

Wi-Fi on my ThinkPad T16 Gen 2 (AMD) stopped working after I updated
linux-firmware from 20261124 to 20261224. There's no wlan0 at all, and
I get this at boot:

mhi mhi0: Requested to power ON
mhi mhi0: Power on setup success
mhi mhi0: Wait for device to enter SBL or Mission mode
ath11k_pci 0000:02:00.0: failed to power up mhi: -110
ath11k_pci 0000:02:00.0: failed to start mhi: -110
ath11k_pci 0000:02:00.0: probe with driver ath11k_pci failed with error -11=
0

Powering off completely with the charger unplugged didn't help. I went
back to the 20261124 Atheros firmware, powered off again, and it works.
Same kernel both times (7.3.11-arch1-2, Arch).

The card is a QCNFA765, 17cb:1103 rev 01, subsystem 17aa:9309, and the
driver calls it wcn6855 hw2.1. This is the firmware that works:

fw_version 0x11088c35 fw_build_timestamp 2024-04-17 08:34 fw_build_id
WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

I compared the two packages and amss.bin is the only thing that changed
under ath11k/WCN6855, in hw2.0 and hw2.1, and in the nfa765 folder of
each.

Happy to test something if it helps.

Ariel
