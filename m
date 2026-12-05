Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484964;
	b=O30UHWpZF+f/xhXl9v9fuC6epBnw354eUmIv1NZxwBsXkNl/EFwA0lT4CH0Spz2i6aR+
	 4y6/W8I9kwfZmrvfNLbaQz/v/TvFdvx0fa8ZBCsCZGZMAvTFnSNZpRi//s20Z6dn3q1N3
	 ibPoDRqKT3PbaMx8pZd3sJaR+UPJ3nzWczUqsd0conk5CyLuomXCPqVasSz6FSG+jvTxQ
	 lzQJOhnb3lHgAkMay/qC8DROm11MWEp1vmAbR+r6V3C4yUOlLGqO2dkd0t/ker9155AOn
	 ycLyX3nTL57I4xRbphKU4oF6tOhne/pC99oDF4STAWQOpeCEe/7UlQjmr/C9FtsO+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484964;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=EB/s9T+4r9im9ti7z5Cyt5HHy8FW+rKZKo+3n4dhWp8=;
	b=Cunr+jBtFixv6VprzJWkk9FpXf+SXnPqWSHauAVdvozf+TzxPVoYcRNQnAyHpGUCvoAr
	 b50HTMAD4bJj9bIqwLHSMvNrS6SFFym4Ig54LKk2jaNkm5O8KgV4wPHOx7Rjs68aiTx6J
	 aQzBgB7FASnE5UVpAMQreJsdxp28Zz+bLOLQnZfPj7I62nh2ir3WNbH/sodRLyUlTA5/d
	 4tibHKAkoUgdTX99eqmVWtaf0UFWvkknuLyIFftZb7mmT9RhX9Yi7YZ4UECpRbaQZf6OZ
	 0NuAz/qbxahGSAQluLJFRKE4una2FsICCciDW5gKav6+K63kjTGD58tZk9TVuSX4EfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="l5/7/0SJ";
	arc=none smtp.remote-ip=91.218.175.49
Received: from mta0.migadu.com (out-49.mta0.migadu.com [91.218.175.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2E6606A322
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 15:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l5/7/0SJ
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EB/s9T+4r9im9ti7z5Cyt5HHy8FW+rKZKo+3n4dhWp8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796484961; v=1; x=1797089761;
 b=l5/7/0SJIHpd+WqafLhGmDZOgfhv6tgwnhcHDyQOBM+Si5VppGfTV5ppm50Ae2R5mLAYD31c
 REyiWx0+VqEcUfQzRHmJIObac7jUTYSHU+RRnVOF0yuy2od2Zmz4TSWU8i+CSPKCBDQWApBZq1l
 Y8RtnWDRHtWYRaXG4569mH+c=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8061893056f9eda0;
	Sat, 05 Dec 2026 15:36:01 +0000
X-Mizu-Trace-ID: 8061893056f9eda0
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
Date: Sat, 05 Dec 2026 15:36:01 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <d0ee3f6a497972905012a2deae76a129e109777c@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next] wifi: rtw88: usb: Avoid crash with dynamically
 added device ID
To: "Bitterblue Smith" <rtl8821cerfe2@gmail.com>,
 linux-wireless@vger.kernel.org
Cc: "Ping-Ke Shih" <pkshih@realtek.com>
In-Reply-To: <a68a9a20-6d9b-4f0a-affe-f00cb04de00f@gmail.com>
References: <a68a9a20-6d9b-4f0a-affe-f00cb04de00f@gmail.com>

December 4, 2026 at 10:56 PM, "Bitterblue Smith" <rtl8821cerfe2@gmail.com=
> wrote:
>=20
>=20Adding a device ID via sysfs causes a crash when the device is plugge=
d
> in, because the driver_info pointer is null.
>=20
>=20Pass the appropriate rtw_chip_info pointer to rtw_usb_probe() using
> a wrapper in each driver instead of storing it in driver_info.
>=20
>=20Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
> ---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
