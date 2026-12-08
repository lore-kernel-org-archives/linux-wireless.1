Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796768510;
	b=tK29eNNTZ2fR7gMrWSUVXAz+Sx5XPcKl6SvFilSvIbSRuzIfP4/lfBOq+Z8Lae+mDfS3
	 i48NEVVlMhYXfjOF2+v8/iqUhcbHp4UNzPIPhxGEtKx55n8sTWvr9wdfX1o7lbLoFmAbC
	 NObit2TyxMtnV7w2py4AdUfpZ+IXHzLNNVhOEQ+V+rD9rB+xlhMimD8gwBLwRrTcTR/bF
	 i75srkhs2gPiFjlPTRdWDADGVGaRbGMFl8T2OdI73IA5mkhDnQUYmHOYvXwsApVs/WvVl
	 2aXAFGQeEFhUTW9EWlGzvI0w+b+GMkT3+34jrmcL2VPjGOg2BmPZlyIW6uQZ3oF0Zsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=mpXwR6lKmdddtN0vgZxkV/4V+qvFnKfwaGGIzaK8XLQ=;
	b=ArsXrMJWmoyNVPRcRrRVY/62Vq4oXpn3jJff4wPFA3995G1Jd58eAkjL2S0GSB9WXmrK
	 +65hJHh4P7z45mlSOPX4kVSmsz3rfHcbClyWvN2S62Q0H9t7ppRPGBWrF5GEAenD3qLgO
	 K8pXoEZOmoJ3+2CWgFG1D4zStWgJkPXMPlW6QDGI8mveWA+z9LB4Mu0cZz4Cu2431JDbl
	 4gkap9NHjSAZMPBQFQUBaBXC4BppQ2nqW9c4kQSxo1t+VJwLt/WMzl1n49ZuEr/jtYuHc
	 LKMo7KwQQzCw/hV1j94nFhjvhZCpetCneGlhdNkcj3XMEhBZ/GANZWdF7mKf/F890zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2b+5jW8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A84C606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 22:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A84C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2b+5jW8
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-677d35fd1d2so378256d50.1
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 14:21:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796768509; cv=none;
        d=google.com; s=arc-20260327;
        b=Am1gq1TO9Vc5hE00VSZgDzxF45R1A8IihH/G6r0zoI2Pb0GzUEGSba9WU/ViaOYEdw
         jKtowVYZH+gEz1okudAwGuCnk0E0OSjtCCmWemTCd9MfvtdZRw6ap0RWKAlQMeQicU9T
         +g2BZMT/ZaJAPhtnrasKLh+F3liY1oCeEelHDmFZ9a0t8q6rpQphzh3JF96X8g43XXzf
         ty4LKsOAf6Ql+jtkbNIh9pm4CA6eDEgwlqwZ6UqBBNb/Oi+Zh2BT4nl+PCykfbE4fCN0
         4UmVj0K7CSwd9ms4iMzPcChYTfDaB7Fez6e5xov536s4bl8ibnY4WHYEBC8B8je5pf8M
         GAFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mpXwR6lKmdddtN0vgZxkV/4V+qvFnKfwaGGIzaK8XLQ=;
        fh=9WldBRlRtbXZDyFR8AAB0r3m1QxMTnrA0PJPmHd+ThE=;
        b=VU9pTsHnrY4l6Cigyn9EW8B2BH0cN9Mr4NZ1Gy3wBMQK72CSjYvCJ/WzUU7DCgZTfy
         arldulLlGij0+DTJ00NbPRO6fI+37eszy4x6wZW43m32ImejeXXxcOkdZWyzvhLZCJKx
         udp+ZltHt53QysZkYpYX+aUmbvfQbwtwovtgJw/EWuJZPZ6KKbgOBi1skweBRHZgPCz9
         i5uR3jM4Xec5+uOAcJeTVqMLzR0ee7APwF6DD/MIyML9u9SrWklF8VABtm9lremgi7Z/
         uFFh32hBX4031K3tOQEUR9XEMl3LfjcfDZ6/d0VsSBTyDPMQJp0NzTDARH9ZXyjkRP0H
         Iepw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796768509; x=1797373309; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpXwR6lKmdddtN0vgZxkV/4V+qvFnKfwaGGIzaK8XLQ=;
        b=a2b+5jW8pF4rHC0eXHKfyWNreAhSuwu/Wt+Fkj8hDCI460Em1buhmBJGIRHK2OqK7/
         1hTfj7obPgzLIQ6MlyzJS1EaIFouLF17/t+6Dq/+CPkV09OyVvgHqD8HB67gHfzWfb72
         qz71PPY23WlWoHeg3IEx2QXNDCW+FgftzNANuNokonDlcdWaazVM1j8wQZgn/htDMDDN
         ESISZ90hF/qzUQJt9JmeajMK2s1PIrZBri/dR1DSte07cEKhyq9dUK9hnZH2jASzGvwM
         m6yy4Oc3N+n5808ivw64Pyl0tx2jrxSzSQKlGLzIro7oJQOpb2nuUyge90aZ7nILnc0K
         NrMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768509; x=1797373309;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mpXwR6lKmdddtN0vgZxkV/4V+qvFnKfwaGGIzaK8XLQ=;
        b=flQAx9tiMhg8jZtJqhctmrXU0xVMWqyZQwkpfY8D7z99GGgtqwANijqFdeGmvfGaGG
         rlVq0rOVr/T6uaXU9CA3/EHAPhcdTqfvl2CBgWHs7Ja0ehA5qNMA9rrJ+YBvonzAlXIE
         PANEJCq86ugRLhZObg+ReZb2IyYhSakG5HAfBYK/4Q8m6jgFLQ6sCznyWYI8E/QC0pNN
         BqH0ClcmsEK/pyhrxXQhA0MvbVSFi2peqos1tKv50SXEE6Vjuez6Ewga25j9eLg/RaGy
         c4KXXWUHnIIJRamswADKWwDazxxHELTEPQ/Jt7tEoPPGYlj4heow6aeSZWQeV3Uei2uR
         j9GQ==
X-Gm-Message-State: AB4q+uEt2RZFHFVv3jspx4nlIIxY/FuKuuT7ROqrHSDvUSN+NMs/AqgD
	g++9loX4aoiPovLIzqcPVDtBEo9afTs9el5wsoi8iHpiNFDg6/jdKPS+gpRL1/U7iZwqiFh2kWB
	n5bLc1k8bBYhpUpdWc2Z5O8gal+BMRa4GNWKW0+k=
X-Gm-Gg: AZFdTZfxzW83HEaMv9G26u0XArsHuun8kbPP3lKXD43BWPXVm7eFGrzbWGpAKEDNw00
	6DKUqnE+J16c+QNaeA7dncnqbSauw4cr7fGLVVMvDavOyzQo/gHemIV4cUV7eYPuRWg2dfhMnLe
	pmy7nKX27Iq7UrFsCAJBQj96/Xv+Jg4tWZYaXCKKwaujtqp5+u4BDp3vl7HFB5dMKXP0MlnxyQv
	2VOozStlaMAZZQllCk0lR0fJxzAj0XA8ERYa/nWucj4qW3YQAvfUsc6mPoWFsjJtelb2HsHGHNF
	sUam4YFdxELj5XpeP3gP5nNARGcqO28pvqbCjuClEqaJ/JWazNgWYibX7aYSEpiwPpo1iH4lCs/
	rtKEAnDM+c4xJ6wOfClSgGvcdJY8BXkTpFOUXXW3yzVOJ8/dZ0Px+DlFfssEqUCzcWaZgQLKxui
	nrZA0zzDVIzXlNvKDekBuf1U4=
X-Received: by 2002:a05:690e:1202:b0:679:aa23:4158 with SMTP id
 956f58d0204a3-6802dae3e0dmr213733d50.78.1796768508965; Tue, 08 Dec 2026
 14:21:48 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Michael Mithis <m.mithis@gmail.com>
Date: Wed, 9 Dec 2026 00:21:32 +0200
X-Gm-Features: Aa3M54roZYcBlvTO-9hX_EaSfn4OCMFqfc4FxOoEaiQhC9hHU3tZaiAFh3ZYglY
Message-ID: <CA+=ojJCNTo_VFmdy-O9KMRGKR_k=0wq1e2OcZOgWhcZ_krVcKg@mail.gmail.com>
Subject: rtw88_8822bs (RTL8822BS SDIO): beacon loss and "failed to get tx
 report from firmware" on 6.18 and 7.3, stable on 6.12
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"

Hardware: Tanix TX6 (Allwinner H6), RTL8822BS SDIO Wi-Fi, firmware 30.20.0
Distro: Armbian (Debian 13), kernels from Armbian packages

Problem:
On 6.18.64 and 7.3.8, the link drops every few seconds. wlan0 associates,
then about 2-5 s later:
  CQM event: beacon loss
  disconnected (local request) reason 4
and dmesg shows repeatedly:
  rtw88_8822bs mmc1:0001:1: failed to get tx report from firmware

On 6.12.121 the same hardware, router and configuration are stable
with no beacon loss. The module file differs in size
(rtw88_8822bs.ko: 50896 B on 6.12.121, 51608 B on 6.18.64), and the
driver name printed in dmesg is rtw_8822bs on 6.12 and rtw88_8822bs
on 6.18/7.3.

Ruled out:
- Signal -41 dBm, 2.4 GHz channel 6, 20 MHz, WPA2-PSK/AES
- Regulatory domain set (GR), power save off, disable_lps_deep=y
- PMF/SAE disabled with a minimal wpa_supplicant config
- Same router, same settings working on 6.12

Reproduces with netplan/systemd-networkd + wpa_supplicant.
Happy to test patches or bisect between 6.12 and 6.18 if pointed to
likely commits.
