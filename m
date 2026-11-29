Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962118;
	b=FNuVLrkByYcbxAMLrGjIgHj3DL215y1f1z++fCt2ikSEmSK+GjcW3n8i5H8OxzXRUtOy
	 MM29h2NW8lknNRIqSEjB54VW1bxoOt7UFSNh4SZK23OTkpd8cpwG2yIKTZobo4MG79pcV
	 EqSD7tyc5sDHhRDEAHxHPKyIHeQpfpUlIK9ZKvOqn09XSWe8Xc9OXDGlg3fWH/abatOck
	 zyXhPdnOBO+3298A6BhTXUlCdWcWlmIUeFKPTumVxMoF14g4KHjIPthE80HeEGVlYo8xZ
	 3Cf1liONgd3qClKJ6aYZiN/ocftWwzFpx9u2orjKSPBjWpkrxIFhDPEVpvwb7wshtEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OfzlV68FKtOqrVn1zR0sZtf/C/2Isg940q/jVdlHW9s=;
	b=3j/3YMO+lA6mj7xvV5y1tiPWzIS85nl7nODJVPxXlOJ18FNoAQfgLFCAJKI7ZtsTSxWG
	 DqzhxuTz8IAodoFnarSt3IuOWC+dJxyW+L4y0P/LMemRM2w4esRY490rJcoph6SGdwI4z
	 Aw9mxfEkT+8eSettSHylSB8o2wNvff3PFoxtBA8tHfog9kmOtJwV8+A3eylrpa3KyF2+w
	 fn+K6efcACsMnCjeULYRIahM4tpI0+in7V652lazxulTVcHlk+UwBt3GB4vu21bcXHBtI
	 fO4kxZCEI81k9g7VzqytXzoDoxDR/MGtjSeBM/li6TEOJ6QFj/MYI/IK93fIvwsj+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHYHLawo;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6367606A32E
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 14:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6367606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHYHLawo
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso86399625e9.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 06:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795962116; x=1796566916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OfzlV68FKtOqrVn1zR0sZtf/C/2Isg940q/jVdlHW9s=;
        b=HHYHLawopZOHV1cqq3pckgRE59LSkFVYnVxuRqnGBXfvYL6PjS1tYuU0BQnjOOgDFe
         HlhEbBMrF5Dfmgsx9/r6Z7fd89qfW81hIcfIE6f+keaefMZFa66DKMmIaAj7ickkSrK7
         i0viX2VIty+0UWbflZYIakZt1dren4U808avMes44EJw5RwZCW3GOdmDM40bkNUBXDzR
         PSO7OYdZnVZnFYDGf6iv3R2rkFKZFsno4ntalxwXtV7a4x6smNpwNkBednmgZnCSMqDD
         Tfdj8DBg920NUkvChineaYMbhfIqwpU87s3rQZXWJ4T2RIhw8iQ3X/TXxOsS5uVV1Csr
         z8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962116; x=1796566916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OfzlV68FKtOqrVn1zR0sZtf/C/2Isg940q/jVdlHW9s=;
        b=w1M7ydsyTL5MfEi8GzKeO4XCvAbg5dZOXO+6ZhT8xieWXLVnsW3VclfdBsP1G31aIT
         B/P8F8gmLMF3/C6/AG9aHFFALmhdaqNcMTGwH7cc2cOgSH+H4COwPtaK8pY92surIKdl
         STErK9pukUekaLV777zQW6fsg7iXYqHrgfyCH2h4Gf7mbPNGv5loscbJvU3Gqcq9WnE5
         IpIiodziDiaCmgM41CUBjBixDOtRuS34pxwKTAf6Yi7jqETA6qWVgj528pygDHBmF6Ax
         skomxqyBQ91b86tgP4BgZcFzeZ0ylJ1lpBVwLmX/GfOfpL09KCDnRWbVqSIWTrASRnnp
         HmgA==
X-Gm-Message-State: APuU4Z9JPUOWjXPd924Um8DCTk0hkL99SBE9k7PJgzVNVk6nyndAlsym
	KLEfxLOxTGsAArDB1+RuD6J2GeLDt4YEzkfFuDVj/2nqp4CVP/NjMnm/
X-Gm-Gg: AZFdTZeWv4tbXkXye+3wci3SEgQo8h4q2U4SEHDpFHm175FEQeINz8JQLf4d/QlNlPh
	c16kK2Fvus79B2RXIV3KNluU/U708irkqUboscg5NET9OsafS4nKaA3vPI3lJOCgx/FxQME0Apt
	zxfOMtNOUP8P/cVXUfItAYJYxGkoxYLAyP6ZSTQq05JVdhG/UVtRTHxBC/E76h9V35pvWO+GQnS
	M2CZEFm+Cw2WXds/0/JcRQH8wUFhYLbw9u3HrHIE8AQjvLbLefsue8qcW44Q+viMvIlym/VGbEt
	jeJRtvSUlmkXr5WHkfg9sRLTIzUWkJcWrkixD78mFvccnmz7lGesJHTzNMk8ggcEqYQQ4VU4Py3
	AIy63OSHVfrtOXwn31KKfsrP/TP5urqumeyS8EEp8EDuxmfWXO9RQaj+ZCx/NnNm2I0nzXUAv0v
	Spn7iT12CWdEuo8q0TQXnPupN7H+GEgbOnwhBuEEQ/UakwPpcJC/c3f9xYJmpvjIIfMMiwZbYP7
	NCk8nK2mW5T2FvZPxjDrLZ2Fgox1KNWvcqHFLNP/xLYji2luUBSWH8oMsdDBjHNcSvD35JwXs+Z
	hed9AMsa0EU1YXHu0pPDdSzrLFs5fziKiTxunhieVUgRYAkTssy84TJxoNPlfjFD0pimW8L0Xz2
	ATry9rIYYT7KXDo+5yp1XVJBrvh1SiK05fQipQEJAhS2HpT6ITgwz4iTqLXd8H1/F/ImKAlmpyr
	sD228fDrbad+UMJIAurVBDDSStpAqmyIPK/BDFwGf5B3n5oYrEFCSHlEq1Z5hLaPNeRaZlAzvbs
	w==
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bb88829115mr641328585e9.35.1795962115905;
        Sun, 29 Nov 2026 06:21:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm408705325e9.7.2026.11.29.06.21.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 06:21:55 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Jouni Malinen <jouni.malinen@oss.qualcomm.com>
Subject: ath6kl: AR6006 hw1.1 firmware for linux-firmware?
Date: Sun, 29 Nov 2026 15:21:54 +0100
Message-ID: <20261129142154.53536-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hi Jeff,

I am working on adding support for the QCA6006 (AR6006 hw1.1, USB ID
0cf3:9372) to the mainline ath6kl driver. The chip is used as the third
radio in the Xiaomi AIoT AC2350 router (QCA9563). OpenWrt already
supports the router, but this radio remains unused because ath6kl does
not yet support the chip and linux-firmware has no firmware for it.

With a few local patches, mainline ath6kl can now load the firmware
extracted from the stock Xiaomi image (firmware 5.1.0.9999, API 1),
register the PHY and scan. I will send the driver patches shortly,
starting with three fixes I found while testing on a big-endian host.

The remaining piece is the firmware. linux-firmware already includes
firmware for AR6002, AR6003 and AR6004 under LICENCE.atheros_firmware,
but nothing for AR6006.

Could Qualcomm make the AR6006 hw1.1 firmware and a reference board
data file available under the same licence? My patches load them as

  ath6k/AR6006/hw1.1/fw.ram.bin
  ath6k/AR6006/hw1.1/bdata.bin

but any form mainline ath6kl can load would work.

If this is handled by someone else at Qualcomm, I would appreciate a
pointer to the right contact.

I have added Vasanthakumar and Jouni to Cc, as they have worked on
ath6kl.

Thanks,
Josef
