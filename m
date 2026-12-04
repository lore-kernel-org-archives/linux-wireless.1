Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389642;
	b=vaK3h5/0QsoLxA9FHnWaWd6ju0R7+tuzsCNGjDV+Wyc7YubjilpTJB7sjT3n2f4MfQrM
	 M2r8d3RxvJKjS694htlJEDLzD67wg7PU/IoZYZNVhnydCpSrCwblkIx8t8lEWz8baeEAu
	 4V0yLyS/gbXPZjdn3G3+qTEoCBtxMrMCxooS5RMkPCPiWZifmKVqjhpvCHM4SuSZ2aRab
	 vT3Xgn5Iw3qpAtI9yFnrVlmLoeu5xYBAh07KlbuTA5NqhJyXDGmMZGge37xQeZiNp7N8I
	 IGy9yu41fCsELy1dcGctC1jnNp3JKdKnSzrFU8DMaZjf5ayGYGcp4EsQ+EKZVlWsUVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389642;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=22ZnphVuo1okVRcAUe9zq/bBaNsc0sI8Qrc3EvFB7Y0=;
	b=ZUqwLYlDbHqVd754F+Y4JUB9tyWFCo0MoOdLuWKATLYZGsHfDbn8h8E8XQJytK0I0rae
	 MRDhZ9wXL0zYlipkOj6ITABnKoyS069nLFpzgNxSdd1fAewjyKyyx8k1h83hUq9Mz7ebT
	 C5ZsgbrWPSnUsGZVtZtd8ocef3eLqiSLllfyaW85PBdvrHiMbN4R2fexAt+MppwCS6Cnp
	 JThgDjS3QSp0nJkTvdl7E18S19/xGLBRBZbZpiuMzGbMFNPfX57ISI1EhD7tXWIkbnr2t
	 dEYQWJ331CCoW3QsiBPl4E27vDQkoeXu3izVDZeT5nmLz96XtY10hHGssuNghniw5Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="W7Qpj/ir";
	arc=none smtp.remote-ip=91.218.175.45
Received: from mta0.migadu.com (out-45.mta0.migadu.com [91.218.175.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9920D606A32C
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 13:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9920D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W7Qpj/ir
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=22ZnphVuo1okVRcAUe9zq/bBaNsc0sI8Qrc3EvFB7Y0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796389638; v=1; x=1796994438;
 b=W7Qpj/irJzqNAbeOxNoNGlQbntFIfIyDObqbNLmvRT9rLSkBUldzzE/mESi4jo5rxMsCLRb3
 t2i8eMSwMSacXpLfAfR1wE2enh0rV0v9+vEMUhzUmqutSf4Z4CgVqupUnPs0ZiTXMqWpYFTLgmr
 n6zj5LsrU+dvHITxUdNNa2AQ=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0e368a294fbba4ce;
	Fri, 04 Dec 2026 13:07:18 +0000
X-Mizu-Trace-ID: 0e368a294fbba4ce
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 13:06:47 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <23fe80fd15f3fb0fc37e0acca9d9bc8287001b4f@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next v18 2/3] wifi: rtw88: support channel switch in
 AP mode
To: "Mehmet Fide" <mehmet.fide@gmail.com>, "Ping-Ke Shih"
 <pkshih@realtek.com>
Cc: "Bitterblue Smith" <rtl8821cerfe2@gmail.com>,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 mehmet.fide@screeningeagle.com
In-Reply-To: <20261204092347.2233531-3-mehmet.fide@gmail.com>
References: <20261204092347.2233531-1-mehmet.fide@gmail.com>
 <20261204092347.2233531-3-mehmet.fide@gmail.com>

December 4, 2026 at 10:23 AM, "Mehmet Fide" <mehmet.fide@gmail.com> wrote=
:
>=20
>=20From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>=20
>=20The firmware repeats the beacon of the first reserved page, so the
> driver has to count a channel switch down itself. Do it in a delayed
> work that downloads the page once per beacon interval, set
> WIPHY_FLAG_HAS_CHANNEL_SWITCH, and calibrate after the channel change.
> An AP refuses a switch while a second interface is up.
>=20
>=20Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---
>=20

Looks=20good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
