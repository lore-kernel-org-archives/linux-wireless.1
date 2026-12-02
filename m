Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180649;
	b=WSH3WJpuFPU2AqaFRGdGIGgp4fUrXFaemJLyHMlZUP9QWxg4iQTiP1IqxoiVto8Clv2G
	 6+b9a/LRcED9aL/ZmiKNZpcE6JTn/APtW8TJxcaBs4HJ6iKPKdlREpLB7VGscyzCqoS3q
	 FgRjKe6/Ej3F6YaZCd+efL5xUMNAdm+qFkgB+QNKUfAOTqQcPvg+BaLTF7/diArZcisUh
	 6TugH7C5ewM1AaJ0MhvvTppnzbcVXNKIWLuGlfyCm2VA6ErUZSFXMYvzdaG7v879qhaDX
	 TPTbFg1rb869EN7cJYISYIk/NcPT8j8KJIFFHUIgChFGgZ70eewqdaEWJS02SVSE+Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180649;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Zl+qHv1QBiykmhdIGicc36wnf3a+cRTF0Or8U8n8ix4=;
	b=dSFMVx/JT51K3e/o/BdX3khUvyPT9fq//2cjTxo2vECXCUHPwuyzVWLti8/A5+VKho28
	 fuTc7qyXtPVx6ShCQnPcUHGZMjyvsPTLbFnJzQ4REX4Bx0qF9BnZXw5zjWz3acloUuUW6
	 1S/38BhMc0EjGz8ClqzKq5PCXPFS84hG+9rtH+6tzekLm+xDnhKvlF0VNFKDghtPttzDL
	 Nl85UfgYnmXGjz0GpeSJJWNNFzh97mH/sSW/1NDoNoIo8k7OEYmGoxPDtLGKtlEc4TN2o
	 lHa34FzuR8K5LkPJsYJjvWPz2xYmdObHbAOEviFOmXvplcX/nIwEqEPLYJZEG+5mFzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=EfqidBTO;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C408A606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 03:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C408A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=EfqidBTO
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B2344X40648133, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796180644; bh=Zl+qHv1QBiykmhdIGicc36wnf3a+cRTF0Or8U8n8ix4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=EfqidBTOWnNJNecK5EiNquCkSBBtWoBFt2+nez7RDdJbEnr//d/p8BZpLsZbYtnIW
	 ZUNhq+ZafV4mNUJEVE+NjsdL83mpr4WYQggdBX599Thmd8sOSv2M6BUVbfGGVMlteh
	 1ww0xDNXfiKm2Ki8Xjb7OPAB8sRs8TmMmW64/CODr5iadF9PXwSmLb/DCHJBSdg6aJ
	 XA1Jx9+6MzaNmXT0aUYWDhwTMHZquscySncCQiAvsXOtT8PnhG4RZIY4g01gJDJvAX
	 qcO/WWLTM3exRCiy45w1k+nCHyFMSJFTMCNcqtK0uTcuiO/X9waJ5Nq4+RHEnOYBfs
	 VVn7RCt3eEs1g==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B2344X40648133
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 11:04:04 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 11:04:04 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 11:04:04 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next 4/4] wifi: rtw89: phy: check cur_idx of TAS power
 report
Thread-Topic: [PATCH rtw-next 4/4] wifi: rtw89: phy: check cur_idx of TAS
 power report
Thread-Index: AQHdgXKfkOVLsRKjcUK9/9d7tImCPLdJEI4g
Date: Wed, 2 Dec 2026 03:04:04 +0000
Message-ID: <818320b267f74ee0a934445a591616ce@realtek.com>
References: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
 <20261201090138.3652600-5-maoyixie.tju@gmail.com>
In-Reply-To: <20261201090138.3652600-5-maoyixie.tju@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Maoyi Xie <maoyixie.tju@gmail.com> wrote:
> rtw89_phy_c2h_rfk_tas_pwr() averages txpwr_history[i] for i below
> cur_idx. cur_idx comes from the firmware report, and nothing checks it
> against the 20 entries of txpwr_history[]. A larger value makes the
> loop read past the report.
>=20
> Ignore the report when cur_idx exceeds the size of txpwr_history[].
>=20
> Found with a CodeQL-based static analysis tool. Reproduced in a
> userspace harness under AddressSanitizer. Not tested on hardware.
>=20
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

