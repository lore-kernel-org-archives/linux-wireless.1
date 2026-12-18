Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600267;
	b=tPS9z7wD38JzAP4/QYgc+4Kb2QWkdSXSqBGivpa8G+YI163dVhlnEBYZOvu4ZnOeb2MM
	 TATLBEshTkDK+8cWq6/W4hBGEftx3dU2eAqPLM6T89UHPveBjNHZaPuQnNVvXIdYXhW0L
	 K9AcQVeKURY1is547Eo4vL63BDBFS5eMlXsQYNTfdpQOx42CD7I4PRx0w5eT3vgPdL4IQ
	 lDh7FHzbKzZHD6LMCcylEDoR2BMJwyoUxu2Jh/ppnGXXS/scf+fbbuBOJMuACg+Pyx4/6
	 GkW69dguFeVL4xHCifUMGdeTBBCIyaDMBhJq/m92tqfGhL5z9tlvCC9d3H8X6LvwvEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600267;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WLDzdtorlLyoO2QfOZMBnhncHuZYKzhSNTT6ZHaXqQ0=;
	b=Sr2dyjacLXpsM6zuU8sQJPjp+QOZgy/W9gz2O0FkK5aT8KJ0TY15ESgG2ry7VdkGkw2Z
	 Ea6wX+lYHuFj3BosiqIRSVIUHOHwqOT3pNGB1eW8om4LSTzcfvU5flXmOoUi+pIQnSIlL
	 STmtIJOrPBFOAYglTnGOm6UZKXdC7wVPJXA/RhLCFD2xlef9Wmx7tW7AtM4LoTbp3zZ9D
	 Sa7ofG3OfpBilLVvEf7OPuQQVtgkGkMwh9U20L0Dm0Og3LxUfJp7RxsQ1YR4kucaHGh55
	 FxH/pDxO1Gadhgtz2RdYRkP/7PBY92Vuk3cQjX047IL0+dhXAKzPiGaddoAdPQaDY7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dlr7vDEU;
	arc=none smtp.remote-ip=95.215.58.126
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858DA606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 13:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858DA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dlr7vDEU
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aXDLugAoc/DRNLXDKJhqcZ3FBEjn8E+KUwI29PHIkQY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797600264; v=1; x=1798205064;
 b=dlr7vDEUiv/IIk13BP75PMIdzGLZG1xWBHLrp3FEg3QvI7Z8dmY8OxsJvxCuGeKPt3Ltv+y6
 fMmgfwAHkeGzm/cTdCkapy8V7I2ucRgIgFKpU+3nymKAs239cMlrqFbc5eGyBjlQeNo+f1Xl34C
 c7IA9C0Su9UieiB8Npkqji5s=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id db11caaba6c50288;
	Fri, 18 Dec 2026 13:24:24 +0000
X-Mizu-Trace-ID: db11caaba6c50288
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Philip <dieselnutjob@tuxtab.com>
Cc: linux-wireless@vger.kernel.org
Subject: Re: [BUG] rtw88: 8723bs: Bluetooth cannot receive if rtw88_8723bs probes before the BT firmware is loaded
Date: Fri, 18 Dec 2026 14:24:19 +0100
Message-ID: <20261218132419.354158-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <26883929-ca98-43c7-9370-a26aa7305917@tuxtab.com>
References: <26883929-ca98-43c7-9370-a26aa7305917@tuxtab.com>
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

Hi Philip,

(Resending to the list)

Thanks for going through all these tests.

On December 18, 2026 10:20:55 AM GMT+00:00, Philip
<dieselnutjob@tuxtab.com> wrote:

> The two failing boots last week had practically the same timing as C
> and D (probe 5.3-5.4 s, BT firmware 6.6-6.9 s, wpa_supplicant opening
> wlan0 at 7.0-7.2 s), and the same rtw88 code; only an unrelated panel
> driver change is in today's kernel.

The registers you listed in the original report now have the same values
with WiFi up, and bit 6 is set in the BT info reports. If you still have
the kernel logs from either failing boot in the journal, those would be
interesting to see.

[ ... ]

>    F: as E, with the USB 3.0 Ethernet adapter re-plugged so it runs at
>       SuperSpeed (in both failing boots it was on USB 3, in all working
>       boots on USB 2, so I suspected 2.4 GHz noise): BT still works,
>       phone reconnects and A2DP plays.

In the reconnect capture from F the BT link is established and encrypted.
BlueZ then logs "Authentication attempt without agent" and refuses A2DP.
If you see that again, an agent should let you authorize the phone.

If the original reception failure comes back, could you capture the
state first, then unplug the USB Ethernet adapter and repeat the scan
without restarting WiFi or BT? It would help to see whether reception
recovers straight away.

For btmon a scan trace is enough for the reception problem. The pairing
and reconnect captures include link keys, so I'd keep those private.

I'd leave the tablet running normally for now.

Best regards,
Luka Gejak
