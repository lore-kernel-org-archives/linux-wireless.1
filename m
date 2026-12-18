Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572549;
	b=kNtXXVZsFrunQbVYmezRMgldwPu36FoUjTd4Z1bpLSNiHeY8Uf9oDHEc3p6dTjNUcJVK
	 jCRCVcECxwVCeqJ60mGdS8zpqq6gmXEg6/OO9TNSTMhooZ0WZ2xrVM+BFbElWo8lxAL40
	 zeX3C+VXNkXJgZm5GqaKSSFhqnIazS0Vy38ZT9nChxvHoVfqGwo8HHKZYEFoTkWuwNo9h
	 DaboqxDdUDR07KQjJGdB7dAEdnXBGkk/BPTC7nBTHJi/C0XrNaKSeSatpUnsY3tCLkZsM
	 irfImoh3G3v9vNaM0nfWqBjLzHbK0mP7KjpoRniEtXM1uX/091HcI88XvfL4Ef8cXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572549;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ab/zVqga7cwInRBl7SBxDob0GVCOGlzU/FUTa2KeWqI=;
	b=NMEPNeU9gvzsnSNOIOdu4GjagWKXFs6SsXQY32HR+mxNfIpX1RgxJwt2PjKZbKUJ8eQ3
	 0IQScpZPNHTjqzC1ngudWVSFEvLj0G7Yv5feQQFa9qJ0P1OddtwtUKLMzGCXjLNzlYxIj
	 z1fzjgJCBWfrbnd9CqvLnemxcCHnfCyUT3Qaq/IgBKtocaHsT0/nyUysXovijI5lf7243
	 gg0q28q1LsEF/PWFS9dQEGDVHVTlSTpXDv657I0qR9Pdl75EGuOh5Vh5n2F18ex9dZvJj
	 ww7bAlXToDqCah28czrskdXVL/MUGrx10C/auQKdGVY45xwsQXBezcJ5fTwUH7SNKug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HtJ7GcNu;
	arc=none smtp.remote-ip=91.218.175.246
Received: from mta0.migadu.com (out-246.mta0.migadu.com [91.218.175.246])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D88606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 05:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HtJ7GcNu
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ab/zVqga7cwInRBl7SBxDob0GVCOGlzU/FUTa2KeWqI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797572544; v=1; x=1798177344;
 b=HtJ7GcNuwaTjaY4GfLMvwwc0CXspK9SPbVeWQAMgq13D7eOdHSiu9PN5+yMrYEIzq3pHi20d
 h7JaYoNfJO1ZahMhRslb/MzFSUPkeqkjH9LThYW1oShO37jeG+rkiyKeEZvmSVa3th0Mdp3b30D
 x2aQUWn7E5GRMKFwdoNJscL0=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c972125e5cc8679d;
	Fri, 18 Dec 2026 05:42:24 +0000
X-Mizu-Trace-ID: c972125e5cc8679d
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Philip <dieselnutjob@tuxtab.com>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	straube.linux@gmail.com
Subject: Re: [BUG] rtw88: 8723bs: Bluetooth cannot receive if rtw88_8723bs probes before the BT firmware is loaded
Date: Fri, 18 Dec 2026 06:42:19 +0100
Message-ID: <20261218054219.238027-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fac9f565-5549-40a4-94e9-b8df05a995f6@tuxtab.com>
References: <fac9f565-5549-40a4-94e9-b8df05a995f6@tuxtab.com>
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

Thanks for testing both orders. Two things I'd like to check.

On December 17, 2026 9:37:32 PM GMT+00:00, Philip
<dieselnutjob@tuxtab.com> wrote:

> On an RTL8723BS (SDIO Wi-Fi + UART Bluetooth combo) the Bluetooth half
> becomes effectively deaf when rtw88_8723bs initialises the chip before
> btrtl has downloaded the Bluetooth firmware.

Could you try loading rtw88_8723bs as usual at boot but keep the WiFi
interface down until you have tested Bluetooth? Probe powers the MAC on
and off to read the efuse, while PHY and coex setup happens when the
interface is opened. Could you also share the SDIO, power sequence and
Bluetooth nodes from your DTS?

[ ... ]

> For comparison, the staging r8723bs driver on v7.3 had a mirror-image
> problem on the same board: if it probed before the BT firmware load,
> Wi-Fi could not associate (ASSOC-REJECT status 1) while Bluetooth
> worked. Loading the Wi-Fi driver after hci0 is up fixed that too.

The staging driver tries to restore BT RF register 0x3c to 0x15 if bit 6
of the third BT info byte is clear. rtw88 does not do this. I wonder if
the bit is clear in the failing case, as it is set in your good dump.

Could you send full coex_info dumps and dmesg for both orders with
rtw88_core.debug_mask=0x400c0 set from boot? Could you also dump the
registers you listed in both cases, including 0x6b and 0x49d? A btmon
scan capture for both cases would help too.

Best regards,
Luka Gejak
