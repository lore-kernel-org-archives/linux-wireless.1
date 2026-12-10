Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902634;
	b=UxJdIVZuizabBnT59bwFrKVnsOE3/kCwV+HvHHCwoaS+3ppuCMJqbpAvh6utvBsQjXuJ
	 O7GGhd8EtWeXJT7wxdrbA9npz/Pw9mZS4z9gKZc3H3hVc0lr9XjjkzbsEh+UOgtbRhQhC
	 mjhkdsiEg2tBpf7AGEA9P/qwJiU2aJIq/zOekrgn3h7GmF5i1m2Tp4XXBBOPKQZb1j2VW
	 pRsOSvxaLk8VWzPUzlavEMD4bdmw/bEVgSQPwxf8TV2FljpucKwn6hM/P5uRNEO7RiHdJ
	 2sZJ4ae2tehHyS8BWJPkgZPQmhA4vHwgKdskALnIK1NpJe7eSEDbM4UNynaBpQUAyJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902634;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XtAJ1HhCMBs+mF9mKaDN9YUGGjxDWk50+LkOnFIiCfY=;
	b=3R9cHVm0ouPmxkD3blBVF62fTNnjkjN9ogVQBJYVnr/keDof7pArfb08mn9LK+Tya8mQ
	 37v6MjC90aYTEArvT4H/HTfs1HEZglXuf4PeGd4sRiWI3GzS331+zimQRk00aslrD+lkg
	 I13hk7IHYEbpMjKWgAiYZVY1yXXQ3NSyu9FIVTZSh4VTS8B4Fg7O2SDRy8D84KBOyS/UV
	 yahK8oFeC6v1deYKFrAa+75tzo83sGyscaSQZf4SvsOf66dQeEdT3qPhS8W2la8U7TURL
	 FXY3GHwYtLRtg9OhUwkN4WizXSM8b/33/qeW8ikIeJHmn66QUpTy0uClBuKAkivCCLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=k6Nq0ApC;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88896606A325
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 11:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88896606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=k6Nq0ApC
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 243EB82F83;
	Thu, 10 Dec 2026 12:37:06 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z5pxzV3sEAM5; Thu, 10 Dec 2026 12:37:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1796902625; bh=buwwUi78+gRz6d9FqbimulwHj/FwuJZlcFyoIJ/ndi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k6Nq0ApCpycRlQvn7ZxTJLDMkPaO0aqiPOPb7ymE3rP0J9+MV1PnfvQRDkD3bpaB+
	 lHMXCSI8Tmjgt+ipMQADyoQC//YJozQYALOEcYebTaw4ft6cqvPlTvKl3mf87kykkl
	 KGj5DvbdhGL27vcGbQeCm+tqFntBo2h/1/jgWbeaVc9U2ehvnjJAEVWHqcdQ/M2/0v
	 pNgKEPmzl7B8f2zh4Dcx7b02HO8ymxKFa4n1ASyeZvrYdYkDWU6wgd4ieJxlZk4hiK
	 VEhs9fM648LPw6A3auIsrU6HNzsx6P+5rs6h/loBm3I4iFG3YfjKoRk/6oJKnBy4Kd
	 xbYDYcw61OgzA==
From: Florian Maurer <fmaurer@disroot.org>
To: Chaitanya Tata <chaitanya.mgit@gmail.com>
Cc: Florian Maurer <fmaurer@disroot.org>,
	Jeff Johnson <jjohnson@kernel.org>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>
Subject: Re: [PATCH ath-next] wifi: ath10k: disconnect stations on every firmware restart
Date: Thu, 10 Dec 2026 11:36:47 +0000
Message-ID: <20261210113649.3085487-1-fmaurer@disroot.org>
In-Reply-To: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
References: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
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

Hi Chaitanya,

On Tue, 8 Dec 2026 23:47:17 +0530, Chaitanya Tata wrote:
> Compile-tested only (x86_64, W=1); I don't have ath10k hardware.

I tested it on an Aruba AP-325 as a client of an ath11k AP, with ath10k
from backports 6.18.55 on OpenWrt. 

I restarted the firmware with simulate_fw_crash (hw-restart, assert and
hard) after 1000 warm-up pings, on open and WPA2 links. Without the
patch, the client stayed associated, but no ping got through for the
rest of the run, 40 to 60 s (17 of 17 runs). With it, only 2 or 3 pings
were lost (14 of 14 runs).

Tested-by: Florian Maurer <fmaurer@disroot.org>
Tested-on: QCA99X0 hw2.0 PCI 10.4.1.00030-1

> Other vdev types, AP included, are not affected.

On the router question: I saw no problems with an AP on the same radio,
as in a repeater. The client reconnects and the AP still accepts new
connections.

Clients already connected to that AP still stall until they reconnect,
with and without the patch. With ath10k-ct I saw the same for OWE
clients of an AP and on mesh links (open and SAE). That is a separate
issue, but it may be worth handling AP and mesh interfaces after a
restart as well.

Regards,
Florian
