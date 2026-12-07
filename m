Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649729;
	b=H6/dDI7KkSIJ+EP5zrNFhHzNAETXuUfWw6FM9c2LFoJU1aYqBFbJA7hxl7lyNQ1umxT0
	 R+Hpja/qhF6wwl5DbXrFwVFBbnLVruPXsCi8VVCaIcwnxMIpiEBgLFdbqkzbMdftpnZO5
	 a6XYaGsS4U32+Q3V/IizpWFHWLK7ZJ6XXU4MdfVkROcqUfhPMOj+1P8KrMRPmO14WRnUc
	 kKCdMFZgjCAA4SYEJwf+Ksvgz/FCTFLg18RrB0yQCakdeqADkhLSEOCWWjNmt1M8Yk6zn
	 kgtSqVkZbSdn88qPNqovGnbh8PzursR4wpGZhMr+J3BSmwoS/SGm2gFsDewKqMVvxgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649729;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o3S4+Qn/Nc9ZAWtVdgWfLouz1zPiISLCS1xks/O3l1U=;
	b=tRdaul2vDbacGsqP6UNbISLZ3KjG2ZkwCBUFqZINEtDVhha0WcI26kR7NILq4Sx70/GO
	 88YHLPDsUbhVTE1REonMHqDBkxlfhj4qh+b3Abl5bNVrqAr+ozkxSnckfTyZE51enscSh
	 +vfWCT30V0AYv/yEn7G/A6xyaxu5vwWQUcv6YvGlIeSBxA+09VZ7Ax825HSWMh046jQyu
	 +ABwkR8BDlXE5e+7RGBPXtmqL+k5pEKNI337re5X+l1gcq8EJmX12Rw1hEsYipZydQslp
	 yDFent6LxW4Q9dnBWlCloOd/xfovQFAmH7kxhHGcpfEUpdVrfhimxsVu0I3LK1nqzAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=h9oiBDsU;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DE4606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 13:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=h9oiBDsU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796649725; x=1796908925;
	bh=o3S4+Qn/Nc9ZAWtVdgWfLouz1zPiISLCS1xks/O3l1U=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=h9oiBDsUi1DfXDBcl4+Cu0UjdbAD2PcuCJRNqZzU1WkwMB9+iksiHmBDEzOuT0RpC
	 Sal0UJvyf5DMx0t3YqtUZvh4rAlniq+2ri5n8x2+AuFZIozlmT0rfYUBi1FQbv8PiR
	 xrzj58GUvoTK5jv0Aa1wiqhm0ZRsK6VOnN4DP9Ds9ZOeiWVoTKbR7nEuIXKYrxg9hG
	 zSa7R1KXbzTs3+n+6+Hq6hx1jRsscXU8ag5xIdnWgq9EUcYlhJvPDRGJPXUmKAGboo
	 58kEiQGxCvEUzmyqafgMLPNCowH5JkD0if0+mV2GQfzluWrwfUowEDAT1ceXb6h59+
	 7l9uTju/4OCVA==
Date: Mon, 07 Dec 2026 13:22:00 +0000
To: Brian Norris <briannorris@chromium.org>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Francesco Dolcini <francesco@dolcini.it>, linux-wireless@vger.kernel.org
Subject: [PATCH 0/2] wifi: mwifiex: fix host command buffer lifetime
Message-ID: <179664971614.59020.5220160240705717905@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 528c4ac57a619aee8c0077787bd52578dc188fc1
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

Fix two ways a caller-owned host command buffer can be released while a
command node still points to it.

The first patch closes the gap where a command has left cmd_pending_q but
has not yet been published through curr_cmd.  The second makes rgpower
host commands synchronous so their shared response buffer is not reused
or freed while firmware still owns it.

Both failures were reproduced with KASAN before these changes.  The
changed objects compile with allmodconfig on v7.4-rc6.

Jaeyeong Lee (2):
  wifi: mwifiex: close command queue handoff race
  wifi: mwifiex: wait for rgpower host command responses

 drivers/net/wireless/marvell/mwifiex/cmdevt.c  | 15 +++++++++------
 drivers/net/wireless/marvell/mwifiex/sta_cmd.c |  2 +-
 2 files changed, 10 insertions(+), 7 deletions(-)

--=20
2.43.0


