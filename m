Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798326199;
	b=RWtwzFh+eEMql+dp7QW1G3DVi/98wdXrFpkDo/rVi0F65DDwTg/208IBtI6VqwgxT/hH
	 GyGEJ6lI7fr3JLIHLIhSdmrLHb7/YXnTa06LNHiO8akbwVMgYlTOK+NhPTmRsr3wFad4i
	 Gd0N6W6wpu1lrcsuviyPVPyHPM2qlbh0O2O0F44NzHcfUgaRi10aepxGhVZCXeuHUHn4N
	 3dRuNODqU8G3vtHQInXPWEBWwATzd8htXz36oHmJD9PYuRNs7MdYxCdXoh73i3lMvf9+S
	 HFw81YsVrpNSIQ7zZb9TtG0hPs44esZ+R19E94oQgMVcZE9kQdH/AY4TT/yC8xB30Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=OO2DAGDEH01+rU2OPglytVsm0urVhkz8m0l/lR80le8=;
	b=iUEvr5xi1BOAWb78YIxhLJpHVYW335vaKMcmYWnySNUuNqzMTD5Hi4jSE5sy6R5jrTzo
	 lki8F7Ucj9USarwjWnP+zHvaq/ObCsNmJfiveLAoXUXe9u+U/0fSkH5YIyDu5xAcLI7Y0
	 YEvqllZXLg03K8IsOqgw+tM2+FzrItJPLegNqg+dSDJhBN4q7w62PFO9+D6s1ecBj2POy
	 h3oi9Be0V2hV9y3aTvFKTKsrdScSaGkbYP/J1tY/ADPvpd8re6ZWupmamtVK/Ba4+x5w6
	 W/XJh/eO0kaNj0UaU2J/72KtFO7UndhOLkEboRE2BqAOhMpg8AbfNPdar1fhZzWySyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=umass.edu;
	spf=pass smtp.mailfrom=umass.edu;
	dkim=pass header.d=umass.edu header.i=@umass.edu header.a=rsa-sha256 header.s=google header.b=aLTAeIUU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBA4606A31F
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 23:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=umass.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=umass.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=umass.edu header.i=@umass.edu header.a=rsa-sha256 header.s=google header.b=aLTAeIUU
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfd7870927so2486427b3a.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 15:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798326197; cv=none;
        d=google.com; s=arc-20260327;
        b=d9A+geQyaAkQJiCoiN62BeldvNq6qRldOiput1H3+TaTRakhzlgjCa/s29MPKLpRAN
         a/aZsgZpMOZCIihFJAqswEXiGqLxiSlYsR+ZK2KlaE6yLJ0XtoN7V4N3+wbeOwLU8ZdC
         wnq/5ae57liNJy0zw6rXHZCAm1Xq5fqF1becO+A7LqwywHYvIrDFzTnwsDz7gQDpof+q
         WYMmacRb6m0Os/oDuJx8ehmv52aZmciRdihkElbRPYAYgInoK+pZLWi+Htu0C6+V9GjL
         LxtuiODM22Fx4hGGbXSEMaLplmImGvHI/hP/nKT5SujoRxqi6wN1D4Lo5JTBF50Xdgnw
         FIBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OO2DAGDEH01+rU2OPglytVsm0urVhkz8m0l/lR80le8=;
        fh=wMYyU5/Gh3vIB3poOeJ/PIA37iTDaDmfzJNpR42sYFA=;
        b=s7u5uLAI8ZXQDnFFsxMqQEkGexBgzrDG/ZM0C67Ti0mPg1XxnvM2WEo6ug3XOU8SJE
         vttQ6y9GOaWhpRsARnbr0lc8o1FKsAFen9fyW8U5ZTv1H7vT25JgUeQ7hnYxFRsjF0wW
         5nVNTmX6F2nV7yHcCPvH/rtJuc4G63tZ3mTBNR/iJbiDp5OUW5UgIMkElATWKP7sJnDd
         IblgI9FgCKld/6oq0YEpOB0Qu8LI72n+DC/zaGH+gENVmhNcB+sOwye2nBBe+Z1XrPMy
         TR6CE9xGe2oK/eT4ZoDEvGuJ5Q1mfFhImT0DvdIvjLk/we9ZVhMnPLB32jBTJJinBDwe
         7J7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=umass.edu; s=google; t=1798326197; x=1798930997; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OO2DAGDEH01+rU2OPglytVsm0urVhkz8m0l/lR80le8=;
        b=aLTAeIUU3DQ+aSEritXEVDqo9ilZQB7fzPYxpeMGOYGlOq75LL9Ip2wsN7wm0SD3+J
         pUqAoJv121Ct4YUlh3l6yGSFxzj+d4EibRK2pu8CdoBmoR1Mc4YHCaGV6utrzp0vWbsW
         AZIEkMpA91ZwFRrX+MKopNfxMTJ/ZKgwb8b3s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326197; x=1798930997;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OO2DAGDEH01+rU2OPglytVsm0urVhkz8m0l/lR80le8=;
        b=WjvRxJZlyyBVFtM4PGzshhxTRfJI07WJrIQ7y8YJAeHfU7GtpvuvrC7NnsSG1ya5hO
         Bm37x/viub0d5+cObfl5IR9qIEYeCRO1GiYm2EEtgbM9JPI/5NCwEm76HGSyqdCPi61o
         +dPj3bERX7Ec3vkZl8hOfrfOXsKRaqIDOYREFp9PDxy501pX7fCkT9LGDbaafifnHMTD
         phgN/ypQsoQ1ZHiJgDx1VImVINFTXUmivzLJj+TzAkM4LCektxRpbUxR2824ZfXg9XR/
         m2Ly/7jdG5AoT97dcQNqgQy5a55qn/LKg38n4ZFXnKqeorVJTP2ztUwW7DGJ3G3w2C/e
         yeOQ==
X-Gm-Message-State: AB4q+uG32ORnoYc7YjJXqiwPeFBZpGj4OzsHovu/y2az9tzFVcLZsEwo
	YO6ploTIFrDmtNIqgt/f64cWx3KgO5tV0PwsspzUH9nF0v7X5HjWDGE4rNgJl1K46Wg8I9OI37u
	jS1Yf60BRSQlAoITjT6OZhVyLqMHUYUP20/J47x6cfw==
X-Gm-Gg: AZFdTZczwmAl6LTZ+ALjYM9c7vE5NgDc5hFwoVptgxdTwR08NmhS1jwLlAoP4EPWR78
	ZjLrEBc568hR9rfwYsunDm57WhvNn9wEDJd/idrJY3LQ6hv4LF420///ZQG4ovcjEqGR1sEOBn3
	coKyhUnarThhwl26N7HIhcoDStjQgnQERvfmIEifRdGAIHfcCGsyn4qnB49ECW50SrAWH/+7bj5
	o2ASUy3yOMDbv29BvHC7jKlDsyvX64DrNamiFUI1T21rlBg1h2iDXZ92lfzH6rtOu7PV9XvLwFd
	3ZESJISQPgpov57fC98Eo/lhEJQ+b8257Iw8yeCzVoWZZfuPR8CgsiKX2qB8+szjT1z1YNF4wWj
	zW0JiWGogEzSt96xwH8eKw9+1Eh/ljixO0/QzE8/r3QSKLPIL8G44AWoVmQN7g5xqQqBeJOgYrc
	i9MrrmYVU9JyqbMf+ccHISAbINWWVm
X-Received: by 2002:a05:6a00:9514:b0:8e3:f90a:7b86 with SMTP id
 d2e1a72fcca58-8f274dca52bmr11449724b3a.24.1798326197338; Sat, 26 Dec 2026
 15:03:17 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jared Cole <jaredcole@umass.edu>
Date: Sat, 26 Dec 2026 18:03:05 -0500
X-Gm-Features: Aa3M54rVesiCwQbRvZjsC6U-u2zJTLjvOdHrgbCVNFnVVImVbetDhb0yBG2c7P0
Message-ID: <CALMx9ERmFu_PBpt3=NGc5nGK_DixYWZZN=cG3zV4ctfeAXYY5A@mail.gmail.com>
Subject: [REGRESSION] mt7925e (14c3:0717) Wi-Fi connection failures and slow
 downloads with linux-firmware 20261224
To: jb.tsai@mediatek.com
Cc: linux-wireless@vger.kernel.org, linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi JB and maintainers,

After an Arch Linux update, my MT7925 repeatedly failed to connect to
my home Wi-Fi with automatic band selection. Forcing 2.4 GHz let me
connect, but I got about 2 Mbps down and 14 Mbps up. Downgrading only
linux-firmware-mediatek from 20261224-1 to 20261124-1 and rebooting
restored normal operation on the same kernel.

Hardware and software

  MediaTek MT7925 (RZ717), PCI ID 14c3:0717, driver mt7925e
  ASRock B850M Steel Legend WiFi, BIOS 4.43
  Arch Linux, kernel 7.3.11-arch1-2, NetworkManager
  Home network on an Xfinity gateway

The original system update also changed the kernel and wpa_supplicant.
I kept both at their updated versions for the firmware rollback.

With 20261224-1, the kernel logged these mt7925e build times:

  HW/SW Version: 0x8a108a10, Build Time: 20261126112940a
  WM Firmware Version: ____000000, Build Time: 20261126113102

These match linux-firmware commit
15110556531baf9ce28f4f187a4d29d0c3dfa081
("linux-firmware: update firmware for MT7925 WiFi device").

On 2.4 GHz, iw reported about 206 Mbps RX and 138 Mbps TX despite
the low download throughput. I saw successful association and no
obvious firmware load errors in the kernel log for that connection.

After the rollback I verified that the older firmware loaded, removed
the 2.4 GHz restriction and got close to 500 Mbps down. These are
Internet speed tests with different band settings. I did not record
the band used for the 500 Mbps result or repeat the upgrade.

I also tightened a loose antenna retaining nut during troubleshooting.
The poor performance persisted before the firmware rollback.

Is this a known issue with these builds? Would a comparison on a
specific band or additional mt7925e logs help narrow it down?

Thanks,
Jared
