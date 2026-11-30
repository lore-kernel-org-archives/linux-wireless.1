Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796050789;
	b=5UmUn7YhhY535n+iTwKIgFlQZ5l9CLliXmnajDEv///8ICSkHO/mqm0kI0suQpo1LKIs
	 kfVTXjgXQhjIQph3A5oUkixhpaEWrqNkrt9jhRyZmqCdYClTorIpm362x0sIfFU0sGRZN
	 YqbVXjNBw/XV3Bu5gJh2YtFd0lCEZLpVTiS7tbC96m0F2/jzN3yMfTttkagjXyg4RQwgV
	 RUXysXz+YaMiDamuqDu1aCQUDEhSPgaD+hFFggxywfEvEV7Q95ap4kXwvRvyJM0pzfYtc
	 0s19fucd/xugIcAGzzLikmTSvkXPdy4tqcRY6ozRhkQohN5Odq8EsRE86IjX+Uv8y4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=A9Sbeo1U33sUytJx91Fi4/ZMASfozsAjnfhgf/3/riI=;
	b=Vr2h7Xgtd6N8rEvFXoQkXj9ujAHcKx9+QNduNXa1zeGSKAkGRWI0y1KOzTV0DR2G7iob
	 xCuIV6RH2P3Cmcnhc0JR314dCSfswnMatMRhhXMokPY8K1zyjM145lqp/0i19tUcrYc47
	 9oWPwyxMqMQZ0abLCHz/S3UjYGiLJK4/uFOtKKYMzwKwAIMFVX/ZH+BjOKKOEa/aOgeLG
	 v0kJU9hRc93LnJQp7tEPRTRM6WUffDlhRqaE+BbyhYY109I14Th/GiDdoBgfHQH01/Upp
	 xggEt/7u2Nzp5cZPS6pZEFVVfbgQCPNZmQCFol1FMt/v0N6ri5lGKk6vsMydAHwxPxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgV4riuN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83C2606A320
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 14:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83C2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgV4riuN
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5188e4980fso836094866b.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 06:59:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050787; cv=none;
        d=google.com; s=arc-20260327;
        b=Yv4/M1yK9Dna3m9CaxD71SLV9B/YWHNfijcoiuLylQ7ittm4XTf6EjJuD040yCbS8l
         j9sWp3F2W9vBb0Dw9dNcvg0eTe3TSBUkQYv9TyE+NkkdL3H2prj7w2Jub4oR2Fp01dX3
         +z8zxnNjOBYf11ch6xz8l09hgTnT/aOmxgEG5LOrOzMKWbcW7Crbr7gcRtpNKRvCkzN+
         hL1+I+VPLDC8pZiRak8rv0gw1IvXmEXsj7GKjh0XdYaSfOlmTHmV7UnjurwhdWZhZxyJ
         uIlz9fI+E7AzMwkvnMaET/sKmq4p8YY/GztDapt7XHU0rvso2GGT23n3gC7qKww3bQGD
         uqig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=A9Sbeo1U33sUytJx91Fi4/ZMASfozsAjnfhgf/3/riI=;
        fh=9WldBRlRtbXZDyFR8AAB0r3m1QxMTnrA0PJPmHd+ThE=;
        b=pUjswmtAsOTkPKZxxKuoSf/C3QAJWUCPLQaCzFOlrkhz09/gtHR3XRC6uGtnoRBc2l
         CGlMzsLbTUdOmRc91pl1yVFl24hsDHmg7FCIaSZ1Rdfdb2OoSD6S+w/MT4QtRqfkG2q9
         VgkYxzU6q4xi6BvxCiPugk/xQOlt1EgR652Ykbe/qhkr1hI9zFqlTLh0kG9HbMOPJsDe
         S0N8AlmKTsPY85V2FQtwyFW3wAi12p4+VSWKhZyLJ4S1lsKBLXc0M2lx1GLcY6DfNTtA
         5z1ajf8HmkV0cCsw1ytMBkl8eAMpDInGYQTD8oC87JzkFN15xMxWAVULTOPt5vvEtzu7
         WCUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050787; x=1796655587; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A9Sbeo1U33sUytJx91Fi4/ZMASfozsAjnfhgf/3/riI=;
        b=hgV4riuNEtAGHsMuLnHGmGG/4irz4oa9aCoS4s/JSvoJCH1DpxY23aT8eOnJvODTxb
         wWeQ4eZiLdaylti9ZFGGt2/dPnWWQRFDMArj03v9/LZfyrVg48DP4mY9Jtbl4lFcHAVx
         ZFZmTjB62OUXYMJPBI+LXlF1HYmfzvuc7IWaKeTcAd1tVMxOYjY+A74YudZBuNOheBv+
         fJzSxlGMpvmYEkZoh0ye9rbXXd0ntca4kYxt63AD2dH7zw1X2QROeMFgiFXNn3m4jfOr
         /ycPdmFHwrYS3EIRzAsyWxXroNjeQfUWLTbMdeOmZMfykMQWF7oxOn7d1N5j8xNs8yZV
         G6eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050787; x=1796655587;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A9Sbeo1U33sUytJx91Fi4/ZMASfozsAjnfhgf/3/riI=;
        b=escvLMQmT6p4iVK25pBOmr1000PHoK8zp9kSmbdE3XBoVe7QeB9TPoBoOw/LTA+vRu
         V6L37S0X1agQ8qpKQGvHTfFCdDjXvWUKvlFn+KqFm9DFhIJrCddFI24RxCvDmyNY02K5
         5UhvURl04ztjY4WRor5FNtd6MIXTzIvkSdKOgMa34l9wQHXBFfvW9wnP7m7AeEAimVx6
         7P0wfzW3VqmwpkH9OhaIRlCfvI/Eo/1mdqOlpko9be7Ipq4rRexzynNRaDtW1cd8+uiT
         QkIFUjElZRf9EfiPowSUW+bFT+Gco6LmESXxj6mmxp+Sgagw36d4RWsCq4fnlUT783NF
         KhFA==
X-Gm-Message-State: APuU4Z+NdJUQXfjXSG1sJRlr2iPAFnZS+wOuNmnFXlzztI7ISFtVQ6Sx
	Y+MbMawsBKI65B7T/MfEcj6DRrAqHImc4lZZeL/To7WeLWjVnOy0KqAr9Jwno0eGKXNv0fIl+km
	XqU3RnUXj2Db0qav6De3rGq/7xjJjwMfDKpDp
X-Gm-Gg: AZFdTZeSqCyILyEpKfht/Wm86IsaJwGTGunN2h6SPQbFB9eyTWh9qCQV/gRdj7fTgGD
	xycOtyWC8iV5B/cBDRDeIY65+rP5jRL7EreJqBr56VT4+xuwirhD99GDUE48u/zHTjK8CLSZOHm
	dho33kYOpNk9hbxUYlv51SIBgd8Qz9zWv+TR507bHPUSnTIQTS2IxVnJS8OL8VtVAkzVBq316tC
	xdZlfwnryfbP3qO0gb+aNve8xBwV6ylLc7rIFrU+rfs6mXDx+6BprsEip6k9gbhSqtsftbQR6Aa
	tRMnUFoq4t9t5DaNS87pAYHf5sqdGXGSSUc+RIFL19Z6+UjC1LMPAkFzlKA0pFUQR77wCAEXGZg
	f4JmODZ7J4gXlAVoafZ555C1lO+0cz8ZqtrTfhNBes5JZEdJT0hQJXKUfkh0wxGkh0g==
X-Received: by 2002:a17:907:7b92:b0:c51:df9b:8836 with SMTP id
 a640c23a62f3a-c51df9b8986mr818343866b.8.1796050786937; Mon, 30 Nov 2026
 06:59:46 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Bord=C3=A1s_Attila?= <bordasattila94@gmail.com>
Date: Mon, 30 Nov 2026 15:59:36 +0100
X-Gm-Features: Aa3M54qLA4V1XsxIOZLhRHqXnmYc8aRBekwTaJpNNxPwGyqqzbM5DEOATL0RVV8
Message-ID: <CAGb6uF8GzU1o+UGfRTTy4n2HBZhqtjtV2nWNx8GmViE1SKc6ng@mail.gmail.com>
Subject: rtw89: 8922ae: DISASSOC_LOW_ACK under load on EHT/MLD connections, HE
 is stable
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"

Hi,

On a Lenovo IdeaPad Pro 5 16AKP10 (RTL8922AE, subsystem 17aa:4922) the
connection drops repeatedly under load when associated as EHT/MLD.
The AP deauthenticates the client with reason 34 (DISASSOC_LOW_ACK)
every 15-20 seconds during a speedtest, then it reassociates.
No rtw89 error is logged when it happens.

The same laptop is stable with the same AP under Windows (Realtek
driver 6102.24.108.341): connected as 802.11be on 6 GHz (ch 69,
2882/1441 Mbps), 494 pings to the AP during repeated speedtests with
0% loss and no disconnect events.

Environment:
- Kernel: 7.3.6-300.fc45.x86_64 (Fedora Kinoite 45)
- linux-firmware: 20261124
- Firmware: rtw8922a_fw-4.bin, version 0.35.80.3 (8ef4f0cf)
- AP: TP-Link Archer BE550 v2.0, firmware 1.3.3 Build 20260623
rel.27273(4555), MLO disabled in the AP settings (the client still
associates as MLD with a single link)
- Regdomain: HU (set via cfg80211.ieee80211_regdom=HU)

What I tested:
- 6 GHz EHT (single link MLD): drops
- 5 GHz EHT (single link MLD, ch36/80 MHz): drops
- 5 GHz with AP set to 802.11ax only (HE, no MLD): stable, ~430
Mbit/s, no deauth in several speedtests
- disable_aspm_l1/l1ss, disable_clkreq, disable_ps_mode=Y: no change
- iw power_save off: no change
- Bluetooth blocked via rfkill: no change

On 6 GHz the kernel also logs on every association:
  wlp193s0: [link 2] regulatory prevented using AP config, downgraded

Example log (5 GHz, EHT):
wlp193s0: deauthenticated from 5e:04:4f:d6:37:01 (Reason: 34=DISASSOC_LOW_ACK)
wlp193s0: deauthenticated from 5e:04:4f:d6:37:01 (Reason: 34=DISASSOC_LOW_ACK)

iw link while connected (EHT):
  signal: -54 dBm
  rx bitrate: 432.3 MBit/s 80MHz EHT-MCS 4 EHT-NSS 2 EHT-GI 0
  tx bitrate: 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2 EHT-GI 0

I'm happy to test patches or collect debug logs if you tell me which
debug mask to enable.

Thanks,
Attila
