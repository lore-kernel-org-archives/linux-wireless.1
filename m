Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796983010;
	b=jOLlNF3wO7Rkq2WGAfhfCzNgPlZtfII+xv9xz0sfySR3h61TuB3F8MhXJHxwZ0YFkUqZ
	 8Y/oUG34fxbNWUmWCIKpp2OoSQp0jaUDCieUrm1zVazTvOjVI03bu2kyNjHaijpxzYIl9
	 gX9ac3sGeBi5K/t4MEpSu9HJwa1qxPIwJ0Cht/bnhw2bzLcMFsKFWJ7Hhjbo0rPCC+UCR
	 2NKhGqjgc/8IgAYwftEAGi5dVLe/zMt5+lraEkPDK0LcMXAklsHUPSN0kSx4ei9NWbcpl
	 1KzX3YRvaDS6DQ5xVX6JQL9wIyq6P0JDJVjO0Mn/jbial6JBUHfYolahBYzSuzNE9FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dW6KjQFAruwGq/Z07W4hiNUCZ7/3P3cYmyA+ahibgyM=;
	b=YQ9T/ZqxAf47IurdMULfEZ9RZerSiYUxrE7B53A/PDO031C8m6H9aGIHOiLmA3pABtqW
	 vc83ywNXowpIOdzSVEaVEbwnwqNl3x51FzNV2ODMmrpRenxn7wgMKyArzffK4NOy4fOmR
	 3d0dWzJ/CmQDaY+pAfeCS72BD8wdq8jpRdSZGlvWikK2hJsJLrB+kmukwHsZrBjMKKDkc
	 yzPlGtK5M/8t8A6aFFzHEpK1MRHpXLMF/mxbvmug9bfJDu44323vY2McKYNrgbpUK97oR
	 4jPgc7EShk568r9X0XRwy3PGhAVUXM1f94qmHWb+s6bk28SSj/t38NdGp87XxpJ2Dng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ43tWQw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F9B606A681
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 09:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F9B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ43tWQw
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b0dba37a7fso5856087b3.0
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:56:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796983009; cv=none;
        d=google.com; s=arc-20260327;
        b=YBax9xYCHlYWQPLLzgz01W2sEUIElF9o0T7/Ue0V6WULTHUjx3X1i29ZBf0iVjninp
         YgIyzHCYCSCaDQKtXm0g68yzzFh0n+cVfA721zKDpbPNOvMQYJK/GFseltdeX1VLWnYc
         EXasLzbDRL5VwyggYLF/o4aWfvP7qB4mqwxzmRZZw0GO99pzl2EQI+xjaXXYkDIiUZpg
         nxnck6TcWpOwZGxM1xM4K/WjHA/I4F9cbZq24R2tYRfVi+/H8MjaLUAx8T55dLzaTnWG
         f+fE4r4kPYtQ9nhNMkYfQIZgMjpWZgr/g5/BLBG2fxVwXOqTNEyp9rd1rIF3htAb9qNL
         rDPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dW6KjQFAruwGq/Z07W4hiNUCZ7/3P3cYmyA+ahibgyM=;
        fh=6v8kLkt57UklbWUdVDuDixp2mONl5IQlIOg6gKtTyXU=;
        b=DHB0B8xPAVj/m+MrHY8IPJ0IL6r3WgpdoX+7fhFglW0e2GbnGG8Kf2SRNuq0TQQqm+
         ENwLbZ5tjKPOMz+Lsz6z5RR9I8YIjAp+TzQDjzMnhHTkGgNFcDbYeYb6oE1J+cAO5R/W
         P8Y7obWr1Uv+I+jyVZt8VR1WZ2inG0tn5HRubt/IrLxSgPya/nluzRHov5q2bWVw43xi
         hbi0dFR8EYyjleglHn+WaFZjZTVeg/NQx0z2hM+gA1uZ5Ex9gkzfUz8Dyw7+LHsXswve
         svs5ZYOvNQvGlPeZAqm5r0KJirX32cpJM/RT8oZlQX9sd6yl2CxYPEwBQhYCggRkIIVU
         VIIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796983009; x=1797587809; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dW6KjQFAruwGq/Z07W4hiNUCZ7/3P3cYmyA+ahibgyM=;
        b=SJ43tWQwIg8Zkicsc+azME1oKn1kaSfO4k9JusoK/BUo84sfgJTC+Il/N3cWS7T29z
         2i1AiA0nd813wgQiaCQnqbOkoE4m/946kpwVPa+R7R7aaDfyzuatpiLCwKZBHXryQL5L
         PH1lnyrEg5sYpktHNLqX46xX6sa+jR3/XYevS4u7q8ACRjdJ8yI8QdenBjrkpqLCUwxU
         kKVxh5Ahgah4TUMWseQBGnCryIvIJmeOkOo8rrg1dz7YZPnDfGZNFEFQ8Ncdzs6IUuJW
         CF0JOSCd6C4TtSh3Z1v6yIh8cWZ+jTXoenCZ3uI7G3tgGhUcjql6mtur6P8ShqH0bR82
         hfCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983009; x=1797587809;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dW6KjQFAruwGq/Z07W4hiNUCZ7/3P3cYmyA+ahibgyM=;
        b=yZPOnT9TiuEq5JogmWptswc5LF8FjWZX1F8zs5CAMgJ13zW3/SzRJZYYAtsQszJE0C
         lXJskSlNhBGlONeC68UwaZ9kKdIShH4oiv08gaGyJLqp8BAXaxGtv9Z8qR6stfmkvH4Y
         6P9esfvi1w4XlPPMUCeajd/sBQQKkaJ5tsee0mv2WAR0JvkVkWXaUkov9T5zJ67o2rv3
         yx1hsIbzQvMNtjNS2wIHBYf5m6h1pMujh0MywffygJDaC4H2suOAmjvINqET4XGsFhZ5
         /aUKUrWwNl75DlolLIx+cR5pcFrwd+1fSde4sPAnJkc6FAL2LFpnQGvyHQ5XfW01Xjh9
         sQAQ==
X-Forwarded-Encrypted: i=1; AL+hErHH3Gq9Am+vh3WuXebsy4qNjwdVjRoiqz+QepF6UIVOeA8Njtv26vqB001tO8u2Gn7WbX2aWzVvFVyGGn8U2g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9L28il+zxTwu8+z8lpjkoFHz1TQXByOzrI4EG86APxuH3UkUL6
	qkGkGKlAC3Ng76ScIEFtIP38uUlS/roiWPdJucH37HuvSREnNcKYFm9dpL9l6e3+bjjb+AkqvhD
	9QxAjzwrkbVPyF1m+yQqwnHLBIQD4+b4=
X-Gm-Gg: AZFdTZf4CzPuLxrx5hQtSpiT7QWE4G8tY7ExXTq9NHZLKMtSHx8dx4eEtiHPtOnZpvL
	ERcLhMyXEg4ogu76fs8iZmF82z1m2bjIKEemRrVS02iv21rYk0txdX+aCUzSAT5gg5VWpc9amva
	mqiq59Vd7emv9ZJ+fjylhV4waLabnkokE5Yw4SNcICRIU9fCDcUezdSMStPrskHiPyRbBNLT3r9
	Xz4+AfjNCK0PnhOeN7I//FxTlvb0ZoxFEeqFpm8i9S+vpByntf6DlbyqBlKlavgtV75rPBSTxHJ
	APhp2DolaSnJGTMIwLD96EABf2cdnoeAgKNoKVr0H52LKLyUTU/vRQ8RcVB7MQ7BvOWSeXfceUz
	WuwJcu0BYt4JKtHg9B9Kg3vKl18bIY/DkNdVoUsUAbNNKQTG2fTdaw6NJQ2HnXeTEzJU=
X-Received: by 2002:a05:690e:b8a:b0:67e:5eb:5ce1 with SMTP id
 956f58d0204a3-680501af4afmr934301d50.145.1796983009178; Fri, 11 Dec 2026
 01:56:49 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Davide Antonica <davide.antonica@gmail.com>
Date: Fri, 11 Dec 2026 10:56:37 +0100
X-Gm-Features: Aa3M54oAZzpFKZOVaR3_rEa1ZkwClBQHCj26k225uzDxiU8iB2VYkwvt3-i3yUo
Message-ID: <CAHhTD-K3_DABnPULRH4dM_EvGRDdgTCpG1BHQeStkpHr3UQOFA@mail.gmail.com>
Subject: Intel BE200 not enumerated behind AMD 400 series chipset when
 Extended Tags are enabled
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>, Emmanuel Grumbach <emmanuel.grumbach@intel.com>, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On an ASUS PRIME B450-PLUS, Linux never enumerates the Intel BE200 Wi-Fi
function [8086:272b]. Its USB Bluetooth function works, and Wi-Fi works
under Windows on the same machine.

Keeping Extended Tags disabled on the chipset path fixes it.

Hardware:
  ASUS PRIME B450-PLUS, BIOS 4645 (01/05/2026), Ryzen 7 5700X3D

Topology:
  00:01.3 [1022:1483] Root Port
   02:00.2 [1022:43c6] 400 Series switch upstream port
    03:01.0 [1022:43c7] switch downstream port, link up at 5GT/s x1
     05:00.0 BE200 [8086:272b], missing

Firmware leaves Extended Tags disabled on these three bridges. Linux logs
"enabling Extended Tags" for each of them before scanning bus 05. The
config read of 05:00.0 then returns 0xffffffff, although 03:01.0 reports
DLActive+.

I tested 7.2.7 plus a local header fixup on 1022:43c6/43c7. It clears the
selected DevCtl bits on the switch ports and their Root Port before the
child buses are scanned. Same kernel binary, one boot per setting, powered
off in between:

  cleared bits                 DevCtl            05:00.0
  none                         0x2910            not found (0xffffffff)
  Relaxed Ordering, No Snoop   0x2910 -> 0x2100  not found (0xffffffff)
  Extended Tags                0x2910 -> 0x2810  found, Wi-Fi works
  all three                    0x2910 -> 0x2000  found, Wi-Fi works

So this looks different from the NoSnoop/Relaxed Ordering issue addressed
in "PCI: Disable NoSnoop and Relaxed ordering for Intel wireless BE200":
https://lore.kernel.org/all/20260621065451.21650-1-emmanuel.grumbach@intel.com

A quirk keyed on 8086:272b cannot help here, because the device ID is never
read. quirk_no_ext_tags() on the chipset switch (1022:43c6) might be an
option, but it would disable Extended Tags for the whole host bridge,
including the GPU, and I have not tested it. I also don't know whether the
switch or the BE200 is at fault, or whether clearing the bit on the Root
Port alone would be enough.

What would be the preferred way to handle this? I can test patches and
provide full dmesg and lspci -vv output.

Disclosure: this was done with the help of Claude (Anthropic's AI assistant).
It did the log analysis and wrote the local test fixup and this report. I ran
the test boots on my own machine.

Thanks,
Davide Antonica
