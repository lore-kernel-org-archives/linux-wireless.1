Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681253;
	b=xdvXnsOVeDxyiijFkcaGelsUP8VLHn185UOIpQUSI1LbGJInLs3GxnlM/quFDvSsstlM
	 8wqaF/zc1Vh7t579doMOV0EPEMrKJPIx9ngotQbGLfg5hoI/GFM28nVO9E6WFVta0jcRY
	 d2fOtpvlu8RVRsRm9Sss4pxOmXu32CZM7oJENCTT/WPi7GU+/aYHYM3yoBJ6GoSZajZ3G
	 6taYJrgvcNtY9q/8lTx8f4FEW1g4s6Fb4GdESbq76FJ91GYeiLIKoccFrRJN0zeEuwmaM
	 Cf6pLUF/1ypr28nzKM/BXgxn1YTijiOTx1HQGnAgEqNr6KiC4rBeTxokCUPJSIIAfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681253;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=b6yzsP/XATROjHS4xA85gzK1QQf8IA9yReFfaUqGs5k=;
	b=0SBGpcRQQpPmDdh1zxqYVcYmxzzu/BFJbDI2oTWzFTsiemD9i0t83hWfBtAMjuLa0nKa
	 eMceHKRQV5DHBzPbhAtjj1nFvShSN4sc47r3PBN6tt3O85RNM3If4NXcb8OHp+Qn2fAmy
	 A6iJqTpqLY7qRSSIgyfwpNw71hLDdgU6Qw/Ex7PVDe/bwodfOaqcqZ6H/Db+7fQQEWKdU
	 g8Ep8vFJN6Dv7CitPqnk/KyyhnZyDUiWHm2JcNhwXKaRcI19NM6UytpQH3PLGXreV+n5s
	 /lWm3rPoQTb+ORo0fQuwcW5zWgKgVxfIfLtZV9ziBdvoqbZ8S/SUQLUOntVoaSjAg4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=mayo.roettger@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=nOm7mSko;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1421606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 22:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1421606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=mayo.roettger@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=nOm7mSko
DKIM2-Signature:  i=1; m=1; t=1796681249;
 mf=PG1heW8ucm9ldHRnZXJAZ214LmRlPg==;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:NCIP65F/UpwZQmj1PIRZ4nb8+HG1
   Fei86O1kVaH9OXIvdECieZnYMH4SakhNWkqR9MztSElqyGwfynViPujrbhz7/CTMYhOq89gKNq8
   ziHe6GydSKWgtNiZUwR6l6RYRs9WhyFKk9KItQC226t1ynnZqNk7QnxiOftuv6KxE8fpxhoRrWf
   Q55IlJ6myLvDoKf5Q3Li1uxByW5p63R5AaDk1yDp3S5Db4nI+fMPN0tKjpo7cVQ3lJI2zTZBfc9
   WZp1FAdUTl+TiYVMwc73HKUSgiyLIbWNV2dp/ozLSWu5mPqMuv6CdnDD5K6zo0QXfrzVLcmn8e+
   PLyJE4SMJikZXw==;
Message-Instance:  m=1;
 h=sha256:
   yo976hiJxF2otT1EqX/q2vA3fwdtKJK3i835omaqDVk=:
   b6yzsP/XATROjHS4xA85gzK1QQf8IA9yReFfaUqGs5k=,
  sha512:
   OXthMprO15XmrCjVZuiKMSSa1f0TrULGXjnmEaXDnH6ekCHdS4rzsR555u71zvEhFWHCiFG54aHqD8EL3PIRyA==:
   KSW+VCxoZrD/4vudU3UiHejtz59LlqqcTfWpX1eSpbTUigqKNd3OGhXopEjlGNl35YCO/XednYpozCYdUdfo7g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796681249; x=1797286049; i=mayo.roettger@gmx.de;
	bh=b6yzsP/XATROjHS4xA85gzK1QQf8IA9yReFfaUqGs5k=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=nOm7mSko9JIqp/5NtFzcX7tfA3Tym+rhWsaq0psMpH0M2qdwiYoLgZM9mkLIsHal
	 FgSOnorKd4xXVRHaxvjhW7FXyaCjtSotQSTjSUJmczJK84frOmMP7AkIBV+o1P8Lf
	 9XpASNAvwAXmUtA+rVeDA8uVoovZa21507N1adXp1RQv9tz5t1mZOl6mhOVn90GI+
	 vFcpf8m50DWja9jOnmhXYX1U96Kdq7VLVULxVpwpvdg3DdrEo3TWZVq3WeQiIeIFy
	 XZjXCb0QX4LgmPn2UBAAkzehqN1ajPrBWgeQ/xLZDUWXhezLfpjJ7QJBJacY/XYL9
	 Kup5KMhWRa5DbgWXnw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mnpns-1yG31n3I2E-00fO6y for
 <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 23:07:29 +0100
Message-ID: <bc905c5f-b7e3-470a-b89d-e983619acd1c@gmx.de>
Date: Mon, 7 Dec 2026 23:07:29 +0100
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
Content-Language: en-US, de-DE
To: linux-wireless@vger.kernel.org
From: =?UTF-8?Q?Mayo_R=C3=B6ttger?= <mayo.roettger@gmx.de>
Subject: [Regression] brcmfmac: BCM43602 (MacBookPro11,4) fails with DMAR "PTE
 Read access is not set" in 7.0.0-48
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:VkzmGOrY/6Rp3jxRm+/6j+HTF8SC5Uy8b3TmZ1jHUJhkWKMu6hY
 Is7lCzZlNpZJjgYTjxUB8X9bf1Qi1VKzGSg0UUo2kdAPNl+adKzve9NB4Ilj8//Hr/H+FkQ
 gyD2Cai1LBczSinNEj7km4uJh8S+8STSB7SoPGXX/x+oGMoYAX23H/Sy1ohCT0ZHrGf6hmb
 9Q8FgktApB7hfjRqrIJjA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:sGW+BAd5Rjc=;7pI9XoB9GhfhQv+aiTQPnMlfw7S
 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

Hi,

(Please keep me in CC on replies, as I am not subscribed for the list.)

After upgrading the kernel from 7.0.0-44-generic to 7.0.0-48-generic on=20
a MacBook Pro Mid 2015 (MacBookPro11,4, Broadcom BCM43602 [14e4:43ba],=20
subsystem [106b:0152]), internal Wi-Fi stops working immediately after boo=
t.

In 7.0.0-48-generic, dmesg shows Intel IOMMU (DMAR) read faults followed=
=20
by firmware command timeouts:

DMAR: [DMA Read NO_PASID] Request device [03:00.0] fault addr 0xfff83000=
=20
[fault reason 0x06] PTE Read access is not set
DMAR: [DMA Read NO_PASID] Request device [03:00.0] fault addr 0xfff80000=
=20
[fault reason 0x06] PTE Read access is not set
ieee80211 phy0: brcmf_msgbuf_query_dcmd: Timeout on response for query=20
command

Looking at the changelog between 7.0.0-44.44 and 7.0.0-48.48, this is=20
likely caused by the commit:
"wifi: brcmfmac: Set DMA direction for msgbuf packet IDs"

Workarounds confirmed:
1. Booting into 7.0.0-44-generic works without issues.
2. Booting 7.0.0-48-generic with kernel parameter "iommu=3Dpt" resolves=20
the issue completely.

Let me know if you need any further logs or testing.

Best regards, Mayo R=C3=B6ttger
