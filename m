Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014360;
	b=kOBFBQpxmw3EviucmA/HdoBGon9iu86BxorBLpR4uW76NpV7GQIeA45EHNoBhr8ruCWB
	 yKV2U3Q/TCtJO6ZcbBjlXf+W0L9+P804bDPXN8GgmwDGzwohDj2qtKQDOsqHKfzut89N7
	 IX+LC9ebAVTq+8Hb9vPJiv+Vce5OoaFMNNU75sMWOh1RMQ0VbOaCBGq+4CmMsngTWE0pM
	 iKeaKFPTnvAOClQanQwDYqh8kLMNQRMZbL4ihPzhf+muZAOtKbZQlsTRntimKs0QT5e0g
	 ny7nyd/5wHuqNADitW6Hdgf+2yxaWsfZpmGbHbl9b9Y4hcat+D6gmlZjysd7MPSJqlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2S/926ocfp5JTNL2X4+cUToB34xdlcVNBl6GWq5dmx8=;
	b=iRgkBsV1dGUaE4DR+6hTPT894Ll2HWHpN3uCpDkiLNZfmCuyNRyBJtRcS64xhdODOlD3
	 igMzwk8Ls5ZrGfpJ7LelaKgWR+62iUJ4xZd9amr2ka/Ewjf+To1/K9iviudl5LthbBDHo
	 /s4v3WWrrKzqKVcx5B1vMijcXEVYfcWoswfD4tk7AhpOlEdCvLkuvyqpnISWTxyOaCWB3
	 X9C1lBx8EAebou/k+Hceo2spvWMDGsuOKzZoF4YgQyKYksUQiX99TtHblcJjJjMLmSX3u
	 jbP58nQPmzIRdBvV/qXzxrnKLjWxcBCs/JrsAwHmoTvX10t/CK8uGXqTmNp6Fd+Yj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6b2ZIRx;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EFE606A333
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EFE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6b2ZIRx
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso13460825e9.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 00:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014358; x=1798619158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2S/926ocfp5JTNL2X4+cUToB34xdlcVNBl6GWq5dmx8=;
        b=j6b2ZIRxGN/oJoBNru1LEhVeszTTALIhKMdPVVZhtfqC/mlvsrHheJXxIv7zuZlB0U
         wRUzAqdirz859Be3JCV+YMUh1x9WelHEKxQOUXIHMOq5CXWAPSSBm3EUs/fQUBD0OUht
         DfiCg0ncKxARxCZr6kQFCRZztorSCMyfNOwZayZ3DXbtN0fPYGWM79p1yRrvn8hhHWXJ
         0AgEVzcljEyDgQmhBsboQLZRBDt53N6OUnRf4tAxcgskIxhJN8ZDnovm/pihyb74tzBq
         P7UbQrz2xD5vV7k/0yUk8IA75xkzfdgu6HceDplolMoK5VbVp8uhmTt7HERdNPANVfss
         66EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014358; x=1798619158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2S/926ocfp5JTNL2X4+cUToB34xdlcVNBl6GWq5dmx8=;
        b=pmrAtD+Zc5ALJSyIiAVCJSg24WW57UcV71U7+RlfLq3hRVw5P/ss4yKbP6Lky8Nn6r
         xbPA+hHWGsUpP0cCvzxyMDtm4nu9kHEtJo+Hjx0Bo3uH7Lo9ar7UrbIDOHYmGDACKmy3
         1W9+cUgIBUNB1zajVrAfgw8RH/NPjmFLiIgO+cQxfFoPVMjYo5TdDhyYRZ9tLcliS145
         lg4zqCex/aCBh0rbvLFjxDVfXfkLnXa7oG6yMq/F/ml0ffSQ/VZ9/oCwvE78TRFmj90L
         6RMyvjyXHdHOe0avWqrRfqx1v5PgFJD3kM3Q0xTx0DpN9EaB2wPhplZZJaFf8W/wW8MD
         Np7A==
X-Gm-Message-State: AB4q+uEF+EqExXIrwCgUloqLKp0CMaBYLZD6/XShpGlgyMs7lnEbAzZ6
	oagPogdRAjdc7BgJIxhF75rRHigTJ9maNBOtSq76svhjlDNcTw28/fma
X-Gm-Gg: AZFdTZfrFgr58Pw7CgrfrkzFBKlgkWJDVmUBbSs1xplyJyJBnNyycmLEss4VOC9VkBP
	pzCSueODHEAs+/w0u0BUfQYpe//kEvoDiukg13De4EU55EuJXb8XMs2OPyfXzqu197N4uEGdzL9
	epkzZm9KVfYhJ1IWIxzAe/f8LEfEVFaexiJpc3JyyCOJxT9BNhmIBG5Ui7T4RmKwQ/EXyv8jBWE
	Cs9ly1nR1taF/CSS+QuuiM/tgwTFwVESzsbGm19yLvhAyr7jyxNK8+Bc1H+Qyil1/bXiyFigt9A
	9GO+4wXuzMBlupzNAIv+cLC6+C2by5net5UEHifWsNAP3XMonZ9fY8gA/d7VKLysiKpz1LDAP+N
	WGzFt7VCFU2eXYVi31OXeNiiUIJA2EojLGPZkNIB0A2O3xe2igNHMW+u6Tv2jFijtXRsNfDJu/4
	+9BZUa7/zjwlqYb10Gqw6bNcyfokpjJU1SJ4NcJV7LaU4v3iSFXFqACL/UMUFxelqnNKh6XjgZY
	POygSYtN2n6VqMKxUoKr1/aBvM1UyuKw9CV1KuU46m9vDHLXsqW2S2kISGiXCx1+jB/zJLZ0qAL
	K23vdCtJPvW5qEounJQ7Aw07ISC1BfBflsAjj02luXo=
X-Received: by 2002:a05:600c:e554:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bdcf85c832mr69144725e9.4.1798014358315;
        Wed, 23 Dec 2026 00:25:58 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm7804998f8f.55.2026.12.23.00.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:25:57 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: dev@deq.rocks,
	arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	k@chaosmail.tech,
	sven@kernel.org,
	j@jannau.net,
	aditya.garg@linux.dev,
	me@dawidwrobel.com
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on Apple T2 Macs
Date: Wed, 23 Dec 2026 09:25:34 +0100
Message-ID: <20261223082534.17271-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BA311C63-11D0-4209-B8E9-CC47742D6E82@deq.rocks>
References: <20261208122902.176043-1-dev@deq.rocks> <20261221171725.165203-1-igallaecus@gmail.com> <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com> <20261222132556.118349-1-igallaecus@gmail.com> <BA311C63-11D0-4209-B8E9-CC47742D6E82@deq.rocks>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 22/12/2026 15:02, DeQ wrote:
> So I would be grateful if you could hold back until this settles as
> long you don't see any severe bugs that break your WiFi/BT
> functionality. Also please remember we don't disassemble Apple's
> kexts for copyright reasons.
> I will refuse upstreaming bits and pieces of which I can't prove
> clean origin.

Hi André,

Understood, I'll hold back until the series settles. I haven't seen any
problem that breaks Wi-Fi or Bluetooth.

About the origin: I'm aware of the problem with disassembling, and I
agree. The rejections and the error code come from my own tests. For the
awdl_advertisers part I did look at how the macOS driver does it, only
to see which calls it makes, what it sends with them and how it picks
the peer to follow. The proof of concept I mentioned was written from
scratch. In any case, I'll keep this in mind from now on.

Thanks for all the work on this. AirDrop from my iPhone works here with
v4.

Regards,
Ignacio
