Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810592;
	b=IcCPFYY+bYCWTDbriXH/KRC/31trK/UIlPQNZ+GPWwoeFtNGunDzJv7AWiTJPg9M9kV2
	 RJogXy7TsZYONh0kpwmh7Tz3ZFW59iC0n9CkU0uOPMV2tzz5kiJG3tVLpMHDOAfhRtB+P
	 jnWoPZxupyQzrPu32GUWGGCyFgk2+/Mxm7i5mhrl6xNAG67SFLprPVR5YyYW1zL+5dTRR
	 Hu3j1N+X76Cpbxzugon2W0uvZU5p+1UgSqvjHYAEAtv+EMwkC34Oi7UwGLrBD/L70mf9V
	 QeoA3vjb5SCd0qeonvBelU4FGKikru4UFbf7Ux8O/t90QZqdHZxSwd42bAayj6U22pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=7J5bqT+MFUzYYQLJpsNFmb4URj163K5PHsVGCtYCQFE=;
	b=bn4TR8kAnNBgsLkIhm/O/RSIF1vpnVSC80+3HC+Lo41aC0uvPyutZ2Bv9QQLufGgvJy8
	 Q3orKne8ByJlqOpB+8HXopI81kZlo11N/bNjbWtuG7J8B5Hb6cL3yHEhC61J+//S3+mOr
	 Xu4mQcD1x4Puy5tELAKw9pk2neKO+JQVU4h9uk9NiMba6xjSGUgUYa2C14zUeBYF2OHJP
	 F+dGQropFsmKtXMGGMi/Xv6T1uM7+PJVUmyGvz3AbKkZqYhzqEJkVJ6gCm1/6S+c07RYb
	 8KeoKU/MWUC6dUmvONg8pVEWrTik5v9xjFFMcp//tJKX64flU0EwmsWc5CnROMxrv+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b="mmzZvW9/";
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE6E606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 13:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=mmzZvW9/
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id BA0DF240027
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 14:36:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798810583;
	bh=7J5bqT+MFUzYYQLJpsNFmb4URj163K5PHsVGCtYCQFE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=mmzZvW9/FXwy9eyCIN4CJloNQ0Bai/eOWnicWhQ1lvTk9Q2pAS73IneXnrLvN5jZP
	 ALqrMdPsMiRk5B1jZWAZhVPmvIysherj5VeXXVrDkRguiy6rKqQxh8zEyihG25Qr6J
	 MeMCYBCFjpA8nfebKdiS4kG4y6Y4fH45KeeYxYsv6zM/FigjE3TdLZPUHdjmQfg0Rm
	 EG9DJmhHpTAI00EKozKysXQ2gSpX5aoLZ34jkDmMfi+ciH791/N8UA8w9wpvdjTsbr
	 EwHypL/Fobvp34MOHfDTdulsTlB+dEDBlGwr6PQr8hY0OyzhpGEM0fKXUCINTSecMl
	 AYTuLFkuNj+Yw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k14b84Jpxz6v4t;
	Fri,  1 Jan 2027 14:36:20 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next 0/2] wifi: ath9k: two fixes for overlapping resets
Date: Fri, 01 Jan 2027 13:36:20 +0000
Message-ID: <20270101133615.242289-1-nick.hainke@posteo.de>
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

Patch 1 is the important one: a reset that follows another one runs
with ATH_OP_HW_RESET clear, and frames can reach a hardware queue while
the chip is reset. On an AR9280 access point that was followed by "DMA
failed to stop" and stuck beacons, and in the run I watched the
downlink stayed dead until hostapd was restarted.

Patch 2 keeps a reset that is queued while ath9k_stop() runs from
resetting the chip once more. I have only seen that with a test hook
that queues the reset at that moment: ath9k_hw_reset() and
ath_startrecv() were then called once more than the stop itself calls
them.

Both change the same place in ath_reset_internal(), hence one series.
Patch 3 of "wifi: ath9k: three fixes around chip resets" (27 Dec)
adds a mutex right above; the two series apply in either order with
git am -3.

Tested on ath-next on two AR9280 (PCIe) boards, and on wireless-next
with KASAN and lockdep.

An AI coding assistant (Claude) helped to find the causes and to write
the patches.

Nick Hainke (2):
  wifi: ath9k: set the reset flag again when the reset starts
  wifi: ath9k: do not let a reset outlive ath9k_stop()

 drivers/net/wireless/ath/ath9k/main.c | 11 +++++++++++
 1 file changed, 11 insertions(+)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

