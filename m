Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453160;
	b=D8w54mZt82ej2RmAVek9dmTlstlViPQSnC3iVUsEQFCY8RjY3UQMg/6XWjW8HkL3w3b/
	 Ch8KmRZEm/HNiy5n1t55XKuOcRy1y+U0wfd3j2cDkh7r6P1eSK0jahBFfHw4T0T6kEBkj
	 H8ayY+rYAsbEvBTKN/YvflYejaSQioOIy3enQGXzw5igNI+WCcXMEzsncLBftWbQi/c0j
	 EmRiHSSd/RGpWxMgLHBcKE3ZZ8iZPQNiKv5exiKZDdlH1j9d6Si6x8cgNUGtBsmSrnBIA
	 2WPPYsU0Gbo8TqW6X/j8OLBFRuS9N8PKq3+rc83ECvR2cgtNkrAHMMmRFq4u68f2DjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453160;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tw0CPDQM5WhS1U9dKF/F1vqUXhazUQMFKsUVapvFnr0=;
	b=LAAQ2CaUDnuom4ktgxii6YClPYZWegXq0klqsm+zlRw2LUHXAULZiO6sn+jCFkQLqXZX
	 wd5NQAJ7RPzgHE3lvOKN+Pxj34JJS3r4c/77wJzKCa/BYElMrTwQNIk0zNm0D8nmtIxls
	 4vQIG56zE1yp/b10Iixr/gkypS/GyHlii4TAyyBvIcF200lY4I8GIaoc6fXGJUKefwCuu
	 9XA85/BtqW0bMbKTN8HLrrswCzeksseRiDWF9k7Bd+KaW6hsf6WO6R4trRvq7N59g5Snu
	 8Phy8b7l/csBkoG+xMhpzHhJSKd9ddmEaCOsd+0kgigoxYphh420JF26rlxE9WwgeJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FC3Jb3XK;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3B9606A322
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 06:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FC3Jb3XK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796453156; x=1796712356;
	bh=tw0CPDQM5WhS1U9dKF/F1vqUXhazUQMFKsUVapvFnr0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=FC3Jb3XKVMdvHPajqAWvsQjAextbY297m5hjxupHm7V2jdNoEs9JXUZ1NA88kXHCN
	 XUPVy9cpxlESZN3d7DmdJIh4tja9CZqysisSFsO5Z7KdKG5AAYHjxgnoZWAr++YWKy
	 Chqjoitkh+UNaNzv6tVID1xrvocpDn0YgFhbr3QKsPoBiRG3HfT2TVgfg2I07AhTWK
	 iQree9ll3Qh5q/Si5CaaMdBb2XwSh+YBsy+v53loX9vDmv9gK0b6RPrC3XWHbSxqOL
	 nDpTT/we12XyfLOHjQ8DxNxj8zjeG8wYbn1xcJ85jQ1gARxI3Hfrxt15/uFFyvXPHo
	 zpt4cuiV9dOnA==
Date: Sat, 05 Dec 2026 06:45:53 +0000
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
From: Piyush <neonblade018@proton.me>
Cc: "pkshih@realtek.com" <pkshih@realtek.com>
Subject: Subject: rtw89_8852bte (RTL8852BE-VT): ~5-10x throughput loss with power save on [bugzilla 222387]
Message-ID: <o3EcNWdSelfxNAqQa-5seWK4XJORFkO9rLjKd_T0TWSS-a4Wb4zZsVEjE6cQ7z73qb5kCm4AYyKXidiWGvuQjoX4Y38fzHt3vKYqFUh66NM=@proton.me>
Feedback-ID: 221119365:user:proton
X-Pm-Message-ID: 4fd290bbd3622d95d4a62c26db5704cd7e9139ba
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
   =20
    I filed https://bugzilla.kernel.org/show_bug.cgi?id=3D222387
   =20
    On an RTL8852BE-VT (10ec:b520) with kernel 7.3.6 and firmware
    0.29.122.3, enabling mac80211 power save drops sustained download
    throughput from ~25-29 Mbit/s to 1-8 Mbit/s, and ping to the AP goes
    from 1.2 ms avg to 25 ms avg (111 ms max). Link rate and signal stay
    the same. Turning power save off fixes it immediately.
   =20
    rtw89_core disable_ps_mode=3DY does not work around it. With it set and
    "iw set power_save on", throughput stays low.
   =20
    Details, measurements and a cleaned log are in the bug. Happy to test
    patches or collect more data (debug_mask, etc.).
   =20
    Thanks,
    Piyush
