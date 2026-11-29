Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964746;
	b=U7d8RksGfKGRMxFyjjYoBSl/4JA1GQie4YJgZZPdBRpqJ5sR2t5u2cV7xeuHQQs3Pg3R
	 CMtoXFPP2P5nbo5Q5NebtTBVrO4eVdGN/3V4qYzabl/6tuhEZijR6olk9o1EeGNAgcBFf
	 sQtq84dtfs7r8Tt/w4qXAJCN0BTKoXu5xST/uofW6b4kNefg4VmkvK0v0fUB9ERWBVUYC
	 sNhP5XVcdeF2miREKMEAgJaP8d7FVo4vfLXv9gXZyacvc7+yyEyPMHEgnNZ6RZLVc4iPI
	 Q6PFsJkpCb0nUIfHUsSITfushMGo2TR9VLjfHjBLYsGxPdY6Apa2uEI77AA9eY9yFTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mITzyN6/V3Vh94S4VaUfYZL/doPVkGbxisFZqQoRgSU=;
	b=sBJUWAWUwVetBjk4G9iGdpuymTDGKZi5ySLa93eKEi09y/k2qkYAbOdGHGsyE6/Oz2f7
	 SxARMomFxkqxNxq7yNyrQUU46HIrhUwfzmthUnQSyBx+Js4gGME3avWCGBsWYxXtn+mgM
	 OJXG0YYDwvLGeiBqXmOt+/kFap5OhDr4zlBRx8qaJvJSyuoOhwlEv5DbQhL9FWmcyENMu
	 Q+lXU7XTk6Kn0SbiO+tmBlQTK/gzx/IZ6ck9S638+0zT8+2SuDcoUaixAxVmpadHwfroF
	 KJ3Kf4MP7JvoZOV9r6oycKOmIQY5HK1iHRRbl0J48zVmA2hxtfFPzKH9ylbnnxKDRbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZAKDB6F;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E02606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 15:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14E02606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZAKDB6F
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso91577111fa.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 07:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795964744; x=1796569544; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mITzyN6/V3Vh94S4VaUfYZL/doPVkGbxisFZqQoRgSU=;
        b=XZAKDB6FpqFImsR3Y6Arp0Z4Zh4JH8J/nQ0HHN91KF8FxMlpvDStbaeiGhBi2n5rDE
         UR3EldsBTEIKuRlqbF+9BDmHAD7GylH1/rkGjah/VpA+Ya6CsI4A9HH3Z6Yr19L2weEa
         R/JNb6mDcYOjXBfd0j/7fQd/RzYhecFzM9aMYWcg3zX7PxhLq/5G8fuUwnANLSimNvHC
         /8VSnv+U9uHJvOX6Dv6T7C1RnYYyHh5KH6b2ybMGqvLMyJkCLHy5gSRXVR2PVnSruHU2
         R3etqfv1z7pCXJmSbcYdHSR2IxsPeaOEZNBaQnKGIKYkDXuvVhRwkdIyNYBeSS03Z0KQ
         Qktw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795964744; x=1796569544;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mITzyN6/V3Vh94S4VaUfYZL/doPVkGbxisFZqQoRgSU=;
        b=EUC7t0RjqG1fmbQ+7ya8OvJuc+UMhoZQe0wessMBJQ2jRuZsBQQ9AZnAMSugVgJ6np
         nLbY2Ps1RjHDDrdSoLvVPzLWUQWal5Vks9kRm6PV+ZIBz8reRyFYIf8rJ7PaAV89L/lc
         uMKDHBV4kKbB0Ay444rEt4S7HBmIP08vcREfiX1ipnv0hHP7s2ImZiBFplWLpF+QWiUR
         ojagHjWbgk5IhSsIs+eDT5ZaOJfmJVWsf3lJUwgGx6UXeB1I3K5GBMouQLOKjjytMyYf
         XK9m8e1uOgKE3o9zu1uWP5pzhKP+QkpQZyO+RcNBWxfM6fLiDUbHNXUIBMmDo2uvx0Af
         T/Gg==
X-Gm-Message-State: APuU4Z82acmMU59ltJbTHTCq7CwSU0bCHHAR8A6KVwgmOC9O65ziO90j
	I7jl5M7k/y+0SN4UninDihcLd7ZLDZP0PL05cezsNuxLl3uDpxAS7FBkCShxpx/I2E0=
X-Gm-Gg: AZFdTZeqKjIiSBcECfhO+xcQzaJW7kr6Cna1xPKVbTa8fS+/stNv5HLvD9onW1JxCOd
	9ovk1WvpvAdqiyckMx/5qnjCqXHRmH+7ifAIHkQeyFnTbTIt1m7kqSUd+vdGz58u0hn3GyD2gIo
	ABnyEz1glrRbg/5utODWrj6VgPDitwh1j6FFEEYb5ktLon1kP6GfTNexgTkmC17FdCvgw/H/I1d
	SBUZKQoIak6L9cQv7bikG7BrGLjes2EApDSSsYVpRNLW8Q4oqAhkKKssRYRcFs0Rt6TqxljGkkj
	RMLmDjwn3meJ9amFZjipmDi+Tk80K8mm7yilufUhZ+GkpxdBwOuejzJekdf06DrFQQEJoPMbRMs
	PhR5zvs4YOwJhLZmmzguzXE0CsDj5tGgp+t49/vfRKXRWxK2qC9N04ZS/QRJbMhppX1fXgUm8QR
	7pkvAZQL7vsPePNDe9ZAv6to3gXi69zZgLk3ubj2wC2gldRJuR1HDwdmR270hrfGJrCEfLAcd/h
	58ew4I696JRGg36+TyzfrHz31bZkxboCcLajVLlPdFbfWTzjeIkpEfLxOV9DDPm5dVRGWFWw+vW
	REUgC/pthz2v3xr57VfCWCtTKyq10stxJHgaZeUmRx1F0r0gAHKTDQQ=
X-Received: by 2002:a05:6512:3c94:b0:5bf:dc0f:4d72 with SMTP id 2adb3069b0e04-5c1c2b954e6mr8529215e87.16.1795964744060;
        Sun, 29 Nov 2026 07:05:44 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8052992esm75884071fa.24.2026.11.29.07.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:05:43 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-wireless@vger.kernel.org
Subject:
 Re: [PATCH] wifi: ath: clear the keymap bits of default key slots on delete
Date: Sun, 29 Nov 2026 18:05:33 +0300
Message-ID: <179596473313.5.2080399169623866890@gmail.com>
In-Reply-To: <20261125023554.2342281-1-rosenp@gmail.com>
References: <20261125023554.2342281-1-rosenp@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Rosen,

I reproduced this on a Securifi Almond+ with an AR9580 (ath9k), running
OpenWrt with Linux 6.18.64 and wireless backports 7.2.

After the 2.4 GHz radio associated as a WPA2-PSK station using CCMP
and then switched to an SAE-protected 802.11s mesh, peering reached
ESTAB, but batman-adv could no longer see the peer on that interface.
With 2.4 GHz as the only mesh path, none of 10 pings reached the peer.

With your patch applied, I repeated the same STA-to-mesh transition
with hardware crypto enabled (nohwcrypt=0). The batman-adv neighbor
reappeared. With the wired uplink and the 5 GHz radio disabled, all
40 pings from the Almond+ to the Almond 3S and all 12 in the reverse
direction succeeded over 2.4 GHz.

Tested-by: Fil Dunsky <filipp.dunsky@gmail.com>

Thanks,
Fil
