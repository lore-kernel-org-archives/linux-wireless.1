Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632663;
	b=jmkZQBKeF0/j0CyczIWMrp4dqOVDJjfencHEv1RQPKT2fvfDK59my+SyZRCmjA0uj4LO
	 tlaQl5PK/6CYkIZvYBlZ4of7cOa/K+3CzxXY1r6lK10g9ye7HVENO7HhV/u7+x+o6LR6k
	 mj7saj65O26ELcHZ7T7Avlzbz15yc/4NqQEwOmhs4QUrydslOw7pzDAGFP7jmu2Eqgqsh
	 cS3HQEd26iFXcrMMxjKo/PPFohsmsUpktQ+u6A8Hk7qtd/poXDSzJIuGAGIT1RQJ4DrPD
	 Mb5gyCDW8/DgqtIJOMwczvwvCJzVOQL3WdFItkv0kO52AHw5njBq9NzMhIfau9nz8TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Qd2hymAoe6PXYNZ1id9w7SCEQbLE/9L3P8eeIKLiM8c=;
	b=CN2Z9FvLcF7WMuKUciD1R7jTreXuWhptPsyWiAkuGyFXRPJ0+jYkxIJT43wetcm8tDl1
	 u51nLfkw5rSYogfUGJ56gvpVV15YBoitKOq/qp7sUllWZIEhXiNVswfGhwJUsd4Ep2And
	 gtl+SbnYvhLlgehSGhcYv6u6NwE3heeJQzKrMJ0VoHWIlmPi6XEjvWuFCENAxUifs+k/A
	 XL4tFYrK61ZDw0lpPHT3Nt1wtWrstnkt+LPZvQRfe3DeKdAn5hIA4IGH0Ov3Mg7qEMtIX
	 TPniXy4WlFSyDKHrI1UIJ9nDLSUaUCvO6/6lGtt49XjBhLb82QvFSBirjcwiHQ0sW0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsKr73MO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60731606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 08:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60731606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsKr73MO
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so3948072eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 00:37:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796632662; cv=none;
        d=google.com; s=arc-20260327;
        b=gTlDV3BXZGWkB5UskcBvaaomdTBeNhRlEfVkU0Cyh1qM4JE/OP67ILY/665elxin/l
         QYO+ASlRjbTi4aqCrT2phkRu++ic1AHD8Ty5Iqxw9KpzFJqigJehnShH2/Y0bd7LQ3U9
         OV9mRke3CFvW/sjNKybFKI8j+dZN09YI7lNqW/ucO8avwlLlWQ9u7iM3dxUD90p7XTrM
         1YSWwZ+s5WupqZT+NbfOyb9CT7Ru5X/hrO0Hu33FCJHB8adExMoVx2qwrmIhbU8Wj7kh
         W8VdN/+F0/rwA5XuPCsQgUzF8vXaZdHMhkossuuAbL6b3lHFKNJojT4oH9k6taQq2tIa
         7Btg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Qd2hymAoe6PXYNZ1id9w7SCEQbLE/9L3P8eeIKLiM8c=;
        fh=9WldBRlRtbXZDyFR8AAB0r3m1QxMTnrA0PJPmHd+ThE=;
        b=jvJm5trHuin5pvTdFOxECZFgjbwBSmB5QMPYIZU3Do8nj358vDGGnJSTcFhqYCmnT2
         xfSZEOLARWWGpjQb/iaFqPFXWewQCZBwah3gZRiU97bo7oXjd0CHjaGRsfgPu2oJeben
         N66eQJmUNNmvdl6W3ZyjWiRCFWd8dIvM5Km00a7lsIy055XKcg1uwz4cCmGhsjrBH1u5
         23fI394PVyjRBrtLwwbYwQM6pFOCrDvQSDF6Tf/ha4k+D5EvjBT1hWyTZTx7e8hlJCv2
         0lEBhEpjnK7N+51fswLDIbrysH+2XHdK3aUA+pk7jakND36cNkHhZo5D0beQHw3I2LkE
         +aSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632662; x=1797237462; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qd2hymAoe6PXYNZ1id9w7SCEQbLE/9L3P8eeIKLiM8c=;
        b=jsKr73MOSp6gy+1rl6zXK5vkWNuZv+SqLAkVVoM6HnvRg6dUNu4qsIkGi2gBpDt5Iy
         rxUagiQto2feYCb5sko5brFAPtF2fog67OD/vO30Q56se62G57SLEeTUFyy+Z7n22fJC
         eTeaseqUl7sAj6NkEPx/wQnd1+58YuyTSOWviBPfBTEuZRhEQelMh0KFtAf5NXL2bz+n
         xkF1TECYS08dNB3lzSWhNPAZXD7sVJW9aLUGJo96uGebwvxBayi5Fdru8Jqm6Fgpwx5f
         4bcNCEMbzLLEM6fkZCH/ZWMbsTsl+P9NH7REtvYzmp63EAhCsdR5J6BHFWw0Y93jqU/W
         PNmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632662; x=1797237462;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qd2hymAoe6PXYNZ1id9w7SCEQbLE/9L3P8eeIKLiM8c=;
        b=eju9ZvlKgloCbNnLXJcf0oqBia3auOoFjgDARRxDkCM0Qrcc4ZwKQpw0Rz5WXS8WKz
         /5brPdlNBlEoXBTsapBgb6yRwXq3j65AYbdAGmAGj/Dpi+ubAwE5dP2+KImbw4XSRtxG
         N+SOqmuMCHDGj781Ie0lPd6O3wHtSl6En++1WbitavAV/yqomq6KEG5rIjAvwSAokGYh
         dWqYqi/3yh30LfHnz3IyAcCDXfvxct9vzt+nSdYB1OsRsO+T8RbaInXR+5rs0pZM9WtQ
         ZZg7mzxMMTMBZ9vFHN5nmbXN2BjHAVhlY1UaNgiVzA9+DTBICXK7Ua441nzlZjhcSNoe
         8NKg==
X-Gm-Message-State: APuU4Z98rApPRuQECPoWX34d5vOT+wYfnzugAovQmnRZ/Oyc8gyXdhjI
	rlQp91ZfZcTA9bHefF/+4tgvdctYCalB5hJIfLBbQnwlE8CN4KuYs1OocwaZacGv0v3CNDDOyWW
	xCxWORlW5FZy9vnCCbFkLopTw+E5eQ5MpJDzK
X-Gm-Gg: AZFdTZcoUdwHSyvAJvDndHWfG9JBO3R15AjOgE4fpAXIqAdHQBcIdv2okMzUv+tvbQU
	2W/ZFvqksPngRKTNMuuQsSXIecRRlRqC6K7RKJzmKnU5u64C+NbtZ6Mo0oWyStmNjo9NwGsItnl
	KZaVwGCm67UdMDe97bcY/B3/L7B5rX8fMg9a3WokXtp6jY5SjTVKz2puOVtQciEsMiNwXqEfRyX
	kqK0DWQdZxSFPfMhAXJ6cVTrXTIrwETqEerzUFMiCu29UcgggwBXOroHQOWa/yIQ9qSdeK34vzX
	Wbp+V7Ses5FlwtelysoKutag7PhYr9DyLNrfD7/xr/sH0mswU7ht38HIsDrTokiQseFzeNXbmnH
	Ds9zJn4Qj1OeADq21sjyUkBUI+VvlFrZaQAK++w2hLZOOG9yQ3D0Syu2wUqBQxHgMdYsACQ==
X-Received: by 2002:a05:7301:424c:b0:386:b801:cd06 with SMTP id
 5a478bee46e88-3875223ac41mr8750142eec.40.1796632662117; Mon, 07 Dec 2026
 00:37:42 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Serj Grey <sergio.greiner@gmail.com>
Date: Mon, 7 Dec 2026 03:37:06 -0500
X-Gm-Features: Aa3M54qzRVJNVP5IEbqteeIcf4lSv6g8RUlbII0Sb04gmayF2Fh8Hnkbo47hJO0
Message-ID: <CAOTjg4xvfqc1HUwdapXO0X=h18ch6TWckfkg7Gge48ssy5+vcA@mail.gmail.com>
Subject: BUG wifi: rtw88: 8821ce: hard freeze on HP All-in-One 24-f0xx, needs
 ASPM/LPS-deep quirk
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"

Hi Ping-Ke,

The RTL8821CE in my HP All-in-One 24-f0xx hard-freezes the whole
system shortly after Wi-Fi associates, usually within seconds of
boot. Sometimes it ends in an MCE broadcast timeout panic
("CPUs not responding to MCE broadcast").

Right before the freeze, the log shows:

  rtw88_8821ce 0000:02:00.0: failed to dequeue 4024 skb TX queue 1,
    BD=0xffffffff, rp 69 -> 4095
  pcieport 0000:00:1d.1: AER: Correctable Error message received
    from 0000:00:1d.1
  pcieport 0000:00:1d.1: PCIe Bus Error: severity=Uncorrectable
    (Non-Fatal)
  pcieport 0000:00:1d.1:   device [8086:9d19] error
    status/mask=00004000/00000000
  pcieport 0000:00:1d.1:    [14] CmpltTO

Booting with

  rtw88_pci.disable_aspm=1 rtw88_core.disable_lps_deep=1 pcie_aspm=off

fixes it completely: several clean reboots, and no rtw88 or AER
errors since. Could this model be added to the rtw_pci_quirks DMI
table with QUIRK_DIS_CAP_PCI_ASPM and QUIRK_DIS_CAP_LPS_DEEP, like
the other HP models already there?

System details:
  sys_vendor:     HP
  product_name:   HP All-in-One 24-f0xx
  product_sku:    3LA85AA#ABA
  product_family: 103C_53311M HP OPP
  board_name:     84DE
  BIOS:           F.53 (04/16/2025)
  Wi-Fi:          RTL8821CE [10ec:c821], subsystem [103c:831a]
  Root port:      Intel Sunrise Point-LP #10 [8086:9d19]
  Firmware:       24.11.0, H2C version 12
  Kernel:         7.3.8-300.fc45.x86_64 (Fedora 45)

I'm happy to test a patch.

Thanks,
Serj Greiner
