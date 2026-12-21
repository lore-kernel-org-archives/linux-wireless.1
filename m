Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818164;
	b=If03W/sn3oJ8a7nY+oLqyFlrjAiqM32OsuQ9QK9GyKBVWy5aDPYlQy5zRPZf3cuyA/DA
	 qNGjw5CUmKHktsNP9DiWYIcQJORoms+0kEy7XVXNIDweJk3GLX/wn5m3Sn0gSuaHemVTE
	 Vx4ZOvr1i8rWSmmkaGyo2g5zohNIhXRT7gYEasxCVe/mfqRgb7pMWU4Tuwxc5uOizNbeB
	 uxJeKIs6i8Dv353X9h7+tid56kREY5Rks/02XQkLbykBGHvY9bHnHRrPKNGDvsuJwu2Dz
	 ono6UDOWyDK1RcWpqQT+q384EzODE3ps5LpU/EJFnzKuJEbt2kfI4e+dabG3dA5oNtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818164;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hQhsk4YgyYXdWS8z1bSMR6vtZjNZQMBg0og551xft8s=;
	b=eU5gFm8y+wMpHiyHUrY2815UpOep2K3jVXeBtLVtGdaJv93oqtgT/+/TrEtQsiPhqryB
	 beU9390wzbJP6s71J5TaMQPl9kA7xwJqcVkorecuyrqLjU+th4N9scK26fho1AQMvKWew
	 T9CwOhJcHTslsq/MPHce8Eo/AjDbqL7AjOhEMXVOn1gj/VhcghJjehk/rudzSFYAgqsNn
	 klkL1VdSREQdzVc+ojHs8tKcA9Xe/RRSdAczN9VyfEQB4rVhPq07itv73W70vibXkzak4
	 vdpJAVgZcW+oQaHAzG79j/RxUoG8NAXQMy+OT/EsMKS7+xm/C7afd4W/nzzFZzYIDSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=eqhESrl3;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A380E606A332
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 01:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A380E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=eqhESrl3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797818160; x=1798077360;
	bh=hQhsk4YgyYXdWS8z1bSMR6vtZjNZQMBg0og551xft8s=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=eqhESrl32vIcdbx9N9CrhvX/RB8u4khxpBqA1w2uo5OFVtXmFXBcy2rcdAMXC48QB
	 coE3z4c+B0X1wdFtfBMUCHtjWeGYAFnXzpjdcOh3DEawaJ1mYCrAGodizSHH5CUhJg
	 Q1dAJHc5i3Pi5y2LWL9oJ9RGneC8MtZCTnSYfsaYYTCklZ+4Uy5W2MocsdBGn6FTk7
	 yQtk45XNowIYo+bsUO3fqW4W96NdemvlYLg2HY5HJ6w40RuvZUIXH4+OeqUJZ312YW
	 y523BhSMUTdOMgfS46f+vSWOHEqdBMmk7enI5b4zg1Zcn27yVn+eoU2WSbGztxHWi7
	 fi9M0StJzLDJA==
Date: Mon, 21 Dec 2026 01:55:56 +0000
To: "birk.skyum@pm.me" <birk.skyum@pm.me>
From: =?utf-8?Q?Fran=C3=A7ois_Bouchet?= <fbouchet@pm.me>
Cc: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>, "baochen.qiang@oss.qualcomm.com" <baochen.qiang@oss.qualcomm.com>, "bjorn.andersson@oss.qualcomm.com" <bjorn.andersson@oss.qualcomm.com>, "jjohnson@kernel.org" <jjohnson@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started vdev
Message-ID: <X42MeivrI0-rOi6BlGdPry-1f2jbamkvo5hlnwdycoQFJDkr3pCvY-SrK66ZvQmC3HQ383NMcS9ME3ZoEFtLL_0tvVPGgRAfxLXfXW5XGXQ=@pm.me>
Feedback-ID: 68165238:user:proton
X-Pm-Message-ID: f1b9dec867eda3b22bdda59005f10218e15c0cf6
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

This fixes the stall I reported in https://bugzilla.kernel.org/show_bug.cgi=
?id=3D222450

On WCN7850 with firmware WLAN.HMT.1.1.c7-00108, every DFS-triggered channel=
 switch from 160 MHz to 40 MHz (AP: Freebox Ultra) left the driver logging =
"time out while waiting for fw stats done" every 3 seconds, blocking Networ=
kManager and other rtnl_lock users until ath12k was reloaded (4 out of 4 sw=
itches).
With this patch applied to Ubuntu's 7.0.0-44 kernel, the same kind of switc=
h went through without a single timeout.

Tested-by: Fran=C3=A7ois Bouchet <fbouchet@pm.me>
