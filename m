Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530361;
	b=4txQH5wAUy54ksTiV6jWNWOooohFH7Gj8Nps44FboLqCQ5aMc1ri54RutosLaNQiID9P
	 AO89Lu4W+XbPSebmpbvQN4tV5Bnx7vAB1t7J3oPClfRV51AvdPWpmnJ9HGsAUeYY7Kc4y
	 hLuEioWX2elxGH/DwujHxi/OF3cmpPqRM4vWNnx5B/4kU3+y7+037GlBVf1wIgKqgOsQh
	 nNJIWXay8kpZ7yeikaa2ObxZ1F5OJXwH41/AvOiTneM6bTHGwzz2sTXH3cPUC0oZvW5tw
	 sthq4RWXonYU3zMD3E++rTLO1u/S0GL+a57uaSWdR2DsM5WsS30RjGFkYesMHRRFj1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=ZBaE+4fjgsc/WnGXSU2csZq9Yt+qr6lLs39CvBcGGn0=;
	b=Bgy7tJX2PAkyHVHENFo2kCcJgkzcStW2ISqgI9E5Vr+5wLyFjQj10wbsS6eFZ9DdTD60
	 gNqv6Bgf5h8jgPMM0pm5dHU6THf4dKxRMKy36WrZ53Vhuy2DYApnwbPyqE58vwb9BHPoW
	 7rp0EUzyt2v3Xb32+hm5jh9Er6gi52BV++/lVxoPnmzlozvOplhL0CSauzDyTcdQNTDf2
	 XWynGuFhQqXqZqBTl9ZIVD3vxVh+faaueEUJ3PoUVQmGuO8wUJmruz+yoicIUPSRM1Lcp
	 ky7hguCBo+Aizp5wBL7Fhr4vzzhEdJP02xk/G4MQ9V383NlmsJ5/pfK4wDxPESrghfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUE7sh0F;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAAA606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 17:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDAAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUE7sh0F
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso698332f8f.2
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 09:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530359; x=1798135159; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :in-reply-to:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZBaE+4fjgsc/WnGXSU2csZq9Yt+qr6lLs39CvBcGGn0=;
        b=LUE7sh0F7cIxrlZNrIz88Jtx5o33tJabSUO/r/yca2GqB4COPg8lZHkXW1U5Uhi6yL
         bxPBoOKI9ZjVmv/9jx7Kb/rma6HAcmxMt2R/gD2KWQH5sgNZYu8zZRUPSNLFUPkJrZwe
         238/Zg9IU80Z4zNlWb6heD84EoZL4eSVIaQUUL46jvn46O1EU6Qm3AqO28t3Zs843xsk
         +FOEi4tpDFZkX24Z5MMrUjfct6dun0jbOCRmRG/OmloEU9w1H08pKTk4uKS2b3zI+J+B
         ijITNhx3B56brg8k92c5je1c5BgMIsuxOOoL02fmyGHw8ag3DafstL3oIXKZ6xjF219V
         7Xrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530359; x=1798135159;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZBaE+4fjgsc/WnGXSU2csZq9Yt+qr6lLs39CvBcGGn0=;
        b=PW2bv+4r5sVmYyxtHjTFyim/76/3dkoeqDzt4jENMFkVRp1+d8OwuuScpAgd69JliO
         Ymxvw5AuyUprxbrQh+uQDGXfSWbykl1qHcpvBoh9EmCaUmNPskbtYm1M8a9W3T9eru6n
         07QzH+Fh39c9yJCCgYVm2Qd0XNk3Lym03CN+IKbRb1vU2bV8zDVr895IcOC6kuba7mOa
         nmY6NmnDkvuYCd2ER42dpiNFAD1JZZGNmB7URhJ6Lok120GXiTugqKs8VIbSl10fSWN7
         hW8ruuFs5mjhGhytnW+Fn6OGaiH8qmiTCS48Mjf0dtwK1RTPnpIgaofsH+RkX+FIgWsx
         rIkA==
X-Gm-Message-State: AB4q+uH/Dmx0oHomP/QgeOiA1sm0wXlt7t1lSKL9DEOts1LPp4C9rLZ1
	k5g+ZJuKyXqjExu9DRk/s96MJWihTRqJYXFR1iC+8PG3Yt6iTNm8xh2z
X-Gm-Gg: AZFdTZc2vL7bzogx+bhZDOqFVaFJOAgfr/hyuC6cnfB1lvze7dOughvFOiDlhOfnEfk
	vr9K7AB8IsHx3XNtwPFyNeFT8t7cxNKAzAM7ssPF2/sIKun6GtjMxdAMd1jBYKab5vVb0oR0cU5
	OxnTvb5eAaWs0H0qSgQJwyiG3XtrWGazghK7USPZObkLSa+RjXTq3Nql/SoyGPAYXfY4IXmGsdA
	i8mE0Q8+tclxtziaro06CCCBg3X0vSyW0muLkzB8O5agkPPpgWWaPRRBjwL25rfrOzuFi7Fxw//
	V2Km9GcoHPQx2DC5BQPYcWchDGqr4AVWNk82eonp0iA0JwW9zm0fYgiyCM4FuIkUGKSAzoZ1cz+
	cH0xKlbuFgZ/IOpWKIKwwebJVcl38iglngLmF5Zqk2zABPS6ctwrX8O+MAUC87FAc1qVzvfMOMl
	Wg7yg1ajTnhqr9TLpMpP0zSASy3EHtxGx7K5fAaa6LVIdi0szNUsPE6yEfWSV9YPisApt9O3r26
	npBVto+NOoRFE58dIYyFpLPG2vgUOJxlD+KxujggjigugS6QemSJoeZkbEaVzzi0ocZw9xd6JGq
	CdXfphdkKQ3VnSyLiKc3y6+n3AvEOdNPkVPf3R1gmNR5KMNFp1w2XddfKAJQ6NZyTf9JQVmuHyj
	OcwgLJSEbwXE1isPxttD1G4x9/28Af1Umx+CHqLHB6cWTPU/sOujE1lDcaG/sZG9C0F9BcIeUAR
	ILFvDluKFOna0mbaZCBLpIPRBc1pLvWCa04iJ0Z9YUbmWcvF5FPLYpzJ6QbAhaWBo9KeYNjfLe
X-Received: by 2002:a05:6000:1788:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4ec1cfe4f9emr5061882f8f.30.1797530358971;
        Thu, 17 Dec 2026 09:59:18 -0800 (PST)
Received: from 20014C4E1283F900572F929D553B819C.dsl.pool.telekom.hu (20014C4E1283F900572F929D553B819C.dsl.pool.telekom.hu. [2001:4c4e:1283:f900:572f:929d:553b:819c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm14419050f8f.9.2026.12.17.09.59.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:59:18 -0800 (PST)
Message-ID: <7c498c5859cce24130245be1d661661de58cf66b.camel@gmail.com>
Subject: Re: [BUG] rtw89: 8852ce: firmware 0.27.138.1 crashes (SER 0x4000,
 failed to leave lps state), 0.27.129.4
From: =?UTF-8?Q?S=C3=BCt=C5=91_G=C3=A1bor?= <sgabi.com@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, sxm.garbage@gmail.com
Date: Thu, 17 Dec 2026 18:59:17 +0100
In-Reply-To: <3d030a22c7c14c158e45daf6f30bd0f0@realtek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ping-Ke,

I see the same crash on a Lenovo ThinkPad E14 Gen 6 (21M3003PHV,
BIOS R2KET36W 1.19).

  Card:     RTL8852CE [10ec:c852], subsystem Lenovo [17aa:5852]
  Distro:   CachyOS
  Kernels:  7.3.8-1-cachyos and 7.3.9-1-cachyos (both affected)
  Firmware: 0.27.138.1 (3e6fe838), rtw8852c_fw-2.bin,
            linux-firmware-realtek 20261124

The problem started the day linux-firmware was upgraded from 20261019
to 20261124. Symptoms were packet loss and very high latency.

  FW EPC/RA =3D 0x20148bb2
  R_AX_HALT_C2H =3D 0x30000036
  [ERR]fw PC =3D 0x20150b6a
  SER catches error: 0x4000
  firmware failed to ack for leaving ps mode
  c2h reg timeout
  rtw89: failed to leave lps state

Disabling power save (NetworkManager wifi.powersave =3D 2) worked
around it: no errors and no packet loss while it was off.

Update: I installed rtw8852c_fw-2.bin 0.27.138.3 (890306a3) from
linux-firmware commit ac919d500772 and re-enabled power save. On
7.3.9-1-cachyos, after 8h45m of uptime (including about 2h15m in
s2idle), the original crash has not come back: no SER 0x4000, no
"failed to ack for leaving ps mode", no "failed to leave lps state".

There was one different SER episode (0x1000, 0x1001, 0x1002, all
within one second, R_AX_DMAC_ERR_ISR=3D0x00004000,
R_AX_HAXIDMA_ERR_ISR=3D0x00000002). The link stayed up and it did not
repeat. I don't know whether it is related to the new firmware. I can
send the full log if it helps.

Thanks,
S=C3=BCt=C5=91 G=C3=A1bor
