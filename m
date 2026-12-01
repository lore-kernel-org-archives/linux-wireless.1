Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124831;
	b=tDuwwfTm75SmMz7Ywz4Uq/wvakmN7DnAX0Xga4SS6yL2t0luKYu7b9/AkGK73cg9iZ9t
	 Kaj03SGlvudLaeuvU681nmTM9qz6dEPxta4sCd7Xb5P4we0nv1dFibn2XxiIt0KWI9li6
	 mDADQGd/C9a69r0Y54OtSzFDAB97LP54iCmP/MTeoMRif3J13utw2at8Xd4fjoqYMNS1b
	 U65VNMZXTe8mGn+GsLz62x7AYwDyQbQDikEUuOodZlsalB4yeTZp/PjjoQzl8as7jHarc
	 CLYQQ/kAarEBXydLFErntvGXKj+wxxta9VS6nVBvcfLF849Xnopn6fc5Fg4PmBKLO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=MeN1DbGvUzF+q1iFfemF3Zs+9BPf6GALVEMJURkWcng=;
	b=4kvpNEqD+CozIZRxJ1sJ4av7vkkpaul7oNWwLwuMUW/Qigx/wG1zJ5himArmbytdLp0Y
	 Y3dT/+BZxw88mFGXZv5NAAVJ+8eh376JjkwOBMwrrpgKLFZ1N2qCN6RZIwaoaseiZiGZl
	 pmjL4XBsxIMJLNVfRvHSOpn2ffFN6V2qRXI7JImpl4NtqkWvRCL81o0I1C8IoZKMaW2wO
	 83E8uYZt7l27QRxdjobI2MQcxTExQbPOwB0GXt9kC6afm2eRvsBTORgNabNOuXfn7Qb1M
	 nMVCaKusWdA5DVpMHwzS90Gnd2Ll28oRyxn56CpMYJS50/1ztOOmhGd0DOW4aTqERHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKhwiy2V;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E933606A683
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 11:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E933606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKhwiy2V
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso83355315e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 03:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124830; x=1796729630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MeN1DbGvUzF+q1iFfemF3Zs+9BPf6GALVEMJURkWcng=;
        b=YKhwiy2V5bfWscKtTglhTfVbVAPbU1Hh0nk+5HvwhKBuovQ+PgB4CZmvvfYNqVxvxY
         m0luYepAAfugzDowiO98tPCo0tHTVW87tg2j8/frk5zaQ8SgHULB68lCIdV3GvKwvbpo
         bjr9IB/35vVaV6IqDOAAZ9qhIJ6N+F0q6TGmyBYN2FlqADLobVzmrJWKE1trpnHokMJ3
         GGxNCikrIUwkvpLvMKMIsyqF5Q1y2wwOa4ynAwVALufB25e7uYh2yjuOl4hoxFpni4CD
         qLFgxcugvER9WWlNFQxE1/mt8bOKNB9jboAVmqyKNcSPZcBpMMUp/08InJETHHQMDs2M
         z88Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124830; x=1796729630;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MeN1DbGvUzF+q1iFfemF3Zs+9BPf6GALVEMJURkWcng=;
        b=Mj6Oj9tfqVOlbT+s0xtGQwsQEHt+VKsOHj8E/nYDGLocHrL92wGGXFXKufS1ZBjtOE
         UqhNuimPqZRQ8zse7cMzOtRZteramnfl1tZ80YiJMkijgJcqbe3yEtCp1UhOTw/UIr9q
         WdxUVTYswozGfzJ6b8R2ji7qrFbTUaRNI0CkELsnWSAQmDPPfLz+cP9y6zcRltsmSxm1
         w6Kh9ypdoJcg+XQG22JqAtrvVm9KjffsBX/GxPXGE6IUxZRjwAgz8q5MjJ9E+XmjGEVi
         wmoe+cTIxQTgqcdsKnTcwEsELTg77iIPpNDQ9ZkZH0n5axMcMrsxn8kiWrOkx5XLKPED
         QENA==
X-Forwarded-Encrypted: i=1; AL+hErHsEBMqlcQLcBB4F3dgGn4We/ZKp4G5714EFDIN/iH0Y9VqtNznu8Yvkyy25h5W60C7ZyvOssnFEXm62Wq8OA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tWyBAn/6nLLm5kzqJh3teGlQ3YbdnKKcKmCPQyBLU3M6bl9Mr
	UBp9k4l7VkuA99VHbQvxc/Yx+PkwtGvMwHRl1LaIvitdz3pVT1J2L1yV
X-Gm-Gg: AZFdTZcDaOfDhQ3xPTmh35zydJkFqBRY8saY0IYtuVL2DpiYFjBloljmvgtAC9J2eHj
	Lpo81lTT8u8eOyzSy7AaHDPuw+jW8F/vovbo/pD7gz3iIzva27s5SBWJge4FrUXfzkLeOSsuDEC
	iJV/vh/hMV5TyKa19ugv65jgJetCq1lNOtSg/1bLQZznnhZOgTK9ykI1Oei0IE5wV9SVJdcyTPN
	fJy/jqGZaBps5/LR4Gjbr2Q5S6kYV79d5SiwfxZ9zDxhXj9Hbk455BrraGrupTCXDg2fxf6lR9j
	6XtZdsrOgFiOkyVlO6Y3YmVWIO4CU4XgUEDhmVQbzFkGvE1646cWtuQu4mPb+w3+UiBPQHdRBXk
	LSnyUAFKUBdU3c7R5eZg4CsqQo88/6c9/0OEhFi2XOUYsIMbtP2wLRJ7HNLe5AetZKwgOAdhanq
	bvDCNbR7+TIygO/zM4R/XgEIeD+xqKppeo6iMqpuoJBnDgfoZd6QjlvJvGUuRwujkIG3WSDwnXu
	77flAFpXOEvq8B3Hq/94Ieisv+t0FYiGdpb6S8p+sBZU7N6lB4+FfAkx5KWCSSkX4CF3emO1enJ
	sHlgFCrOJl6VdzpUxK+94fk+KR7dREiAvp/0u9k/bGWnA/SSwt77zYZktbsq8MDweS45s4BEHXo
	jtQic7zo+BirzmTGUcYvGYJuGQZASD21Nwqhcgh66xe/V3k/X/yecVo9Etz/fNJKK2vmibnfaHN
	gBVDCQb1b65ypRvtpH90UAZQXSpNNnjkzeofsMoS9gRTu3geaUYiHD
X-Received: by 2002:a05:600c:3113:b0:4a2:267:25b3 with SMTP id 5b1f17b1804b1-4bb8882a4b9mr774850755e9.35.1796124829846;
        Tue, 01 Dec 2026 03:33:49 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-2ccc-be5f-84ca-049e.ipv6.o2.cz. [2a00:1028:8388:a84e:2ccc:be5f:84ca:49e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm59296309f8f.46.2026.12.01.03.33.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 03:33:49 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next 0/2] wifi: rtw89: allow AP mode on 6 GHz
Date: Tue,  1 Dec 2026 12:33:48 +0100
Message-ID: <20261201113348.4128-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129120744.88178-1-pepe.schlehofer@gmail.com>
References: <20261129120744.88178-1-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Ping-Ke,

two things I saw while testing AP mode on 6 GHz with this series.

In 2 of 121 AP starts on 6 GHz channel 5 with 160 MHz bandwidth
the adapter dropped off the USB bus. It did not happen in 181 AP
starts on 5 GHz, or in 40 station connections on 6 GHz without
the series. AP mode on 6 GHz only runs with the series, so I
cannot compare that. Both times it was after power on, after DACK
and RX DCK, at the same step:

  usb read32 0x20748 fail ret=-71 value=0x0 attempt=0
  usb write32 0x20744 fail ret=-71 value=0xeaeaeaea attempt=0

The adapter came back by itself. It is a Cudy BE6500 (0bda:8912)
in a USB 3 port with firmware 0.35.80.3.

The second thing is discovery. The 6 GHz AP runs alone here, and
my phone often did not list it for minutes. It joins fine once it
sees it. I see no FILS discovery or unsolicited broadcast probe
response in rtw89. Can the firmware send one of them?

Josef
