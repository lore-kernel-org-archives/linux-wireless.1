Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.3.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989822;
	b=0RTgSP05RwnIo6PcbaOpbdBpNrJzUiVp2gKLee/fv2eIdBj+pBrioba5/tYNH6rHbGdo
	 Gh+ngeLEjQI907XYc0YbxDrabWxeHsfUV3GFHgHXlPKNwKrETDaDwJ/2KetlWhOQEBI24
	 e7w5yTKyuuRLV9Enf8sCSRztj2z2EZqPGfIBvWU5WI2D4w7wmC8AqFfnnMQM/+LyvMHIR
	 vAuWLlzsSUrk+ljZfyEWelAwUO8Bol0/bwiNg4e6iB8TvxOKZAyEHvz0IRXoADI9b0PxP
	 1x91UZp56awbqQ0er8s3+eNssFkq1+oIbmHPA506wJn6LYDUoJpMgdPKGe5YJ10D3oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989822;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Features:X-Gm-Message-State:X-Gmail-Original-Message-ID:
	 X-Received:From:To:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=TCk4VBIrb0CdssMvp5LnIL/2PROaz/pbOoJyPqeM3QI=;
	b=0Km47rXHESxt4s8iMZKsPcTCV0A+nQ15cGPRnc5wCrkmrUymA+d8DxfWI1EI129YSOrd
	 V3vnPRfKKecRY2XRpcYC/mIK6KHkQKOwYq6FOUETd+VDjK9QcnSnQ/GKiq/T8efuGpJxV
	 A6Juo8IQExrAQ2tVzqb40S+nls4RHdQ4HgfxTMFFya/RGeTyjjjJ7K1fDT8d5SCNed6Wg
	 7W0YDITWmVshXOO7QGOe/LYQ4ULEfCCdp1cD23K8FZhJJ0zp3PEssg89o4hFm19YUMrIP
	 k/8SQkfr6inG+s+r2eDsyaBXdHpeXuNYH+HrDqM2Y5Ps3BDPwtls+zrSJTon+APAjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=oceanman.dev;
	spf=pass smtp.mailfrom=send.oceanman.dev;
	dkim=pass header.d=oceanman.dev header.i=@oceanman.dev header.a=rsa-sha256 header.s=resend header.b=AFvqkzp1;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=fAlTrNqU;
	arc=none smtp.remote-ip=54.240.3.10
Received: from a3-10.smtp-out.eu-west-1.amazonses.com (a3-10.smtp-out.eu-west-1.amazonses.com [54.240.3.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021BE606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 01:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=oceanman.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.oceanman.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=oceanman.dev header.i=@oceanman.dev header.a=rsa-sha256 header.s=resend header.b=AFvqkzp1;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=fAlTrNqU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=oceanman.dev; t=1797989820;
	h=From:To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=xNh9+4dg1Lpr1S8SqSvV+Ct5v1foBlYQ72Z7pT1zqiE=;
	b=AFvqkzp1l6Q4DvB/ZjrhMw32sfhVVGTO+rVHbtKu21TUhjr6EL2VxWLz52o0qyTN
	k1XENu/GHdmdgi8Zar7WVuOvBIsCYGdEP0KYdSW1RaTmv8iOA2DwHKwJuj/v1aBLgyj
	eb5dOTR2XdG2/YB/RstZ0+rRVZzopkih25Sbt2Yo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1797989820;
	h=From:To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=xNh9+4dg1Lpr1S8SqSvV+Ct5v1foBlYQ72Z7pT1zqiE=;
	b=fAlTrNqU5kMlyAdcHN8eAl3bP1WmrccBeQTSXKduRayAtkORMM6uNuVrrbHrxth7
	hxmQWzqQOyNO+kL6mmcUeONT5J9yNEhby+PnRQ4PvLVDDaj2Sgrn9xmMDmVgvFUmh+J
	5qFSKNnavuJg9xYysajfu72XsPu7WS1I7oYjLvlM=
X-Forwarded-Encrypted: i=1;
 AL+hErH/J7x8uhcjghP2np/1lul0Yxo7E+fnHaGTl1c82j8ojL7E7tu2lzrd8Xw7nabZkKpLXzGnXxpl1lzkIIC82Q==@vger.kernel.org
X-Gm-Features:
 Aa3M54rmWkqSiXiw8ie2S21thwe3JCqJNt8tOMQ8RXtsGG89KcmWJYOgxe0MD-Y
X-Gm-Message-State:
 AB4q+uHISAHvHPTwhbdjL1/jXXlh8sy2jLaF0xg7cMkQDbP4Bvnk5TqM
 mHzQtNt9CJAKAjiUDNCW0C8wBLAqXCr7W6DeeIPVOXQlT+YJOex5j5t21Y023scv8PYJk7CDyN1
 Hs08L1k5dsLqigCO5sRwLc/LllnyHAds=
X-Gmail-Original-Message-ID:
 <CAL5BsQN+5GdLX4fMmVscQJVGrCm_XtMqGcPCSM5XOSpFX+TtDw@mail.gmail.com>
X-Received: by 2002:a17:902:fc85:b0:2ef:cf8a:622f with SMTP id
 d9443c01a7336-2f7722ff482mr31465085ad.17.1797989819355; Tue, 22 Dec 2026
 17:36:59 -0800 (PST)
From: Florian Tyroller <florian@oceanman.dev>
To: linux-wireless@vger.kernel.org
Subject: wifi: rtl8xxxu: RTL8188CUS scan failures on ARMv6 and 6.18.y
 backport
Message-ID: <010201a2a08b67e7-4a732f55-fa42-4db3-8d2c-ef1c4cf793f0-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 23 Dec 2026 01:37:00 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.eu-west-1.p/EwDjEH4W7BKT+GOEm9onVolS0tFQQYPHiLTYHm5OCYFGTsKiFhkw5ccabeIk/ylEZOPlc4LobqKKqB4dbn4KtDqxJEZg9YUWDSkoHlhhWBieNFamopE12zQh9bLkJ+DigbI/ThJXC+xQDJKLQwrZTfjZtmiOHihTtn4ibmEJg=:1.eu-west-1.mn4CV6NdxyxonKM+/Hjvd874GJxbRQyaS3Zo0NapPlc=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.3.10

Hi Kim and all,

I'm following up on the rtl8xxxu USB buffer fix [1]. I saw=
 a
similar failure on an RTL8188CUS (USB 7392:7811) on a Raspberry
Pi 1 Model B. A background scan could leave WiFi unable
to reconnect for over an hour. Is a 6.18.y backport of f7c98e720cad
already in progress?

The Pi runs Linux 6.18.50+rpt-rpi-v6 with rtl8xxxu =
and firmware
rtl8192cufw_TMSC.bin 88.2. On this ARMv6 system the mutex at =
priv+392
and usb_buf at priv+404 shared a 32-byte cache line.

I tested a local change using ____cacheline_aligned on usb_buf. This
moved the buffer to priv+416 and shifted later fields. I haven't run
the upstream separate-allocation fix on this Pi yet.

I requested repeated NetworkManager scans at a target interval of
five seconds and compared register reads during channel changes with
the last written values. Here are the four test windows in run order
on the same adapter and host.

- Unmodified, 30 min 57 s: 5 bad reads, 1 =
persistent outage
- Local alignment, 180 min 03 s: 0 bad reads, 0 outages
- Unmodified, 60 min 17 s: 3 bad reads, 1 persistent outage
- Local alignment, 45 min 07 s: 0 bad reads, 0 outages

The captures have gaps and the windows include disconnected time.
I excluded the initial RF readback after reload and ambiguous partial
sequences.

In a separate incident on the unmodified driver, usbmon showed =
the
following sequence during a background scan. Times are in microseconds
relative to the 0x0884 read completion. Bytes are in USB order.

  -109  IN  01cc complete  status 0  len 1  00
     0  IN  0884 complete  =
status 0  len 4  00 40 bf 83
   +78  OUT 0884 submit             len 4  00 =
44 bf 83
  +284  OUT 0884 complete  status 0  len 4
  +399  OUT 01d8 submit             len 4  05 00 00 3e

The previous value of 0x0884 was 0x000004d5. The driver read
0x83bf4000, set bit 10 and wrote 0x83bf4400. Only nine frames arrived
from the adapter over USB in the next 71 minutes. Restoring 0x000004d5
brought association back in three seconds without a reload.

Writing 0x83bf4400 again reproduced the failure once in the same
session, with 0x0e08 at 0x00bf2800 and 0x0900 at 0x83040000. The
usbmon completions show host-visible data after DMA unmapping, so
they can't establish exactly when the stale bytes appeared.

Thanks,
Florian

[1] https://lore.kernel.org/linux-wireless/20261010-rtl8xxxu-usb-d=
ma-v1-1-e670d9c08fdf@khu.ac.kr/
