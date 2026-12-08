Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721119;
	b=xSi6RwvSGpW1vnXTfnjlAkyOah+wgfkw7GSxBx7YHTEHWkArCijqRmamwqIO0WL7KQTa
	 vfbkCDMfv61PmqmaprYBKCYYZsoQSyN2BjeB0mIHzUSb/vhRQX8NoGcDso4Fget9DwD8h
	 ZfT/p4HRUBEQD8UmJp2jIjlYtP4zezO7mNS+9jfb8F3FK7H05fPz3v15BrHwZTREoN/XU
	 t+/2u/9dRJFj+OK4GfUmoXf2LCLuFtsgjsyF17+fGx/nNFU/V86AcrgPSh4eOODZO6jRJ
	 JDK5o1k9fr7O1MYFRtQBRmN/C62SxrCdPS376ZdOo0IN3zB97Nu25PQtd6G8XVyItZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721119;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pPUloJxm6n2uNi6DVhtVbzOLtnnZ4BS0sBr6tzBcFXk=;
	b=aQQfKAYHgQUOQGTlx31R9Er6AVndTWOmJFoOJ89x02Eo4JzKh/LAnszUIaAin2V/tgBV
	 u0N57p2rFwckJUkDkWq1U8V6NkUYET/Pi4w4vxCy8URRaBdOQ1WmGjKYYVizjpfjg4Cj4
	 rtnNFunGuSuNU+cjTUL8Q0Jecv1n9/ya8JXDMGsCWLbdxn/0iaibfm9ad+SReQ3H8Vh3B
	 jk9id9O4zDh8tBBkcR+DospxLW4xVWgcaXE6cVv1vP/OyBKKjlB3Ma63PXIEz5L9U7YrE
	 +sC/9YDCk3X2r5KDSeRwDFc5qEy3MMOiaC908nBGtECsZxY6Yy1EQJYBmOUJCc5PctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=honcharov.dev;
	spf=pass smtp.mailfrom=honcharov.dev;
	dkim=pass header.d=honcharov.dev header.i=@honcharov.dev header.a=rsa-sha256 header.s=protonmail header.b=Dugdyjrf;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6D4606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 09:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=honcharov.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=honcharov.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=honcharov.dev header.i=@honcharov.dev header.a=rsa-sha256 header.s=protonmail header.b=Dugdyjrf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=honcharov.dev;
	s=protonmail; t=1796721114; x=1796980314;
	bh=pPUloJxm6n2uNi6DVhtVbzOLtnnZ4BS0sBr6tzBcFXk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DugdyjrfRkyMeXfiCnrpwFK5uQlCjn0Lle15GxG6RG/nrkZPVOKFQPB7PBV/Qqe1I
	 IAwCRForkZWQmCUNiMAKYpAbZTb0ndtf47CdQnrcZj0ux3+8LZRe0yzRBMeVZ/GUGn
	 neIY6Pv/xXb7HobOxBYXSVzSeCCqy/RoDjq84FJS2rdA93XAHDenmtxeT/ipOfi+LY
	 c7GTaTAYAgBZxKdoP5ePRdFOkRoT1GwzZ72rqSciyZc1B4kC7NZmwgZw3dSenLwvac
	 T8Cm8Uy5XV6J9pTsSTt53rrR1pXkBaekapES4z/JeARZR4/wW/H3ttev9GPlw2rQNO
	 kmD5oCTrHJ3MA==
Date: Tue, 08 Dec 2026 09:11:50 +0000
To: "uriah@uriah.dev" <uriah@uriah.dev>
From: Max Honcharov <max@honcharov.dev>
Cc: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "jjohnson@kernel.org" <jjohnson@kernel.org>, "baochen.qiang@oss.qualcomm.com" <baochen.qiang@oss.qualcomm.com>
Subject: Re: [PATCH v2] wifi: ath12k: restore country code during resume
Message-ID: <lkyW9pbFNIaU1F2vm1NipCoffJCNe6-3XWPsVdAIMpZIOinBpbK4W4kYU31_feNHZyrpPOU7jad1kSy31QXLr8BNkh9pZl9RlAfpFQDRksI=@honcharov.dev>
Feedback-ID: 225888959:user:proton
X-Pm-Message-ID: 6aa0128d73407176094d9e091bb9c625ab5e1f69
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

Hi Uriah,

This is a reply to your mail with the scan_priority patch:
https://lore.kernel.org/ath12k/CANZnm+4zJA7WHgkOXF=3Dxgde4PXPvVE5LaEHnt6qNs=
vbiQM6-=3Dg@mail.gmail.com/

I am not the Max from the earlier mail in this thread. I have the same
problem on a different laptop. Thank you for the scan_priority patch.
I tested it on an x86 laptop and it fixes the delay here too.

Hardware: Lenovo ThinkPad T14s Gen 6 (AMD Ryzen AI 7 PRO 360),
WCN7850 hw2.0 PCI (17cb:1107), wpa_supplicant 2.12.1,
NetworkManager 1.58.1.
Kernel: Fedora 7.3.7-300.fc45 and 7.3.8-300.fc45. I rebuilt ath12k from
the v7.3.7 and v7.3.8 sources with only your one-line change.

To separate the driver delay from the full scan of wpa_supplicant, a
small helper aborts the first full scan after resume and requests a scan
of one frequency (5180 MHz) through the wpa_supplicant D-Bus interface.

Duration of that one-frequency scan after s2idle resume:

  stock ath12k:    7.4 s
  patched ath12k:  0.26 s

Time from "PM: suspend exit" to NetworkManager CONNECTED_GLOBAL:

  stock ath12k, full scan:             16.2 s
  stock ath12k, one-frequency scan:     8.1 s
  patched ath12k, one-frequency scan:   1.06 s

With the patch, resume from hibernation takes 0.99 s and a cold boot
takes 1.16 s from "interface available" to CONNECTED_GLOBAL. Each number
is one measurement.

Tested-by: Max Honcharov <max@honcharov.dev>
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SIL=
ICONZ_UPSTREAM-3

The patch is an attachment in a reply to a different thread, so
patchwork and the maintainers probably do not see it. Could you send it
as a separate [PATCH] mail with git send-email to the ath12k list, with
Jeff Johnson in Cc? If you do not have time for that, I can resend it
with your authorship and Signed-off-by, and add mine below.

Best regards,
Max
