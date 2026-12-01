Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119846;
	b=fZUbhTlKq9hiL1gJS7NxKjg9VyQK5m7YCB94UVry0YFhjRC1DzIGwP33npAHzppgq/9f
	 dZ2FoFkbgLLVBF5Nm3NzE+QIIzFw256wo03VQp0GmT9/KM3gHnZkI0jjgyB4vc7e4uBqr
	 SAlg7ZmN+PKjXJDkSDSHOfqkp9QoelzBDG/34ferso7q4MNqonZbn1hZ6QP13rHm0Fs59
	 Ik3M/LLRHcoInROAJ3LSH93uKjh3dwq2GW4DdjWYQhhTTAOcfJtt6g+iJFeP+dLqSeNKp
	 xUFPFLjzMP97/MxFZeoIfK/nmW0e5LZA5advLfTlMhyjaIRZQC1sXntaIGaWblihelw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=35kDKhovsM7XqEpxWAWmibtX3Tr6gM4GFSsn8QXZX14=;
	b=Kfsfrq7V6UpKiAdSWptigPwKpFeheEn5eY4uTkDMHzoaYzoe17u4d2bILQ2CCHtPKnfX
	 GoGY5pIAGGThY9wNgHqV8nVX8nhyJfMuXC+UTalQ4Kr2d1NtnP097vUjEDbnbuEFTxIAh
	 DQ7J7NDqcWB5NMqNPGbZmLWYviHELusAGQ3OQx9WV5/vgc+T4CvvRq8k0UcehCjS7LH/y
	 L7KXbt/ABOtH7FWAu94Z7BZ3aBoOSUxfj4NMQ3CZ2LbvevArpsunM3+4NE9Mmspfab6GH
	 Yk0mghQF+6ciSeHhqjtQ9b8OFJUaWdW3q1eE8Zz0nLzYknDIKaKklak7X13MdOb8WiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCfW152C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EE6606A327
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 10:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EE6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCfW152C
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5188e4980fso991248266b.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 02:10:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796119844; cv=none;
        d=google.com; s=arc-20260327;
        b=A/ujrdIOtc1BWgJrDle3tqMqZFPLDOWLUU1L69bIeoV2g0c4DiCtFazBWnzPT6EZ4X
         6xjF2r5XfPvfXq6c02M+9y0yRt80/9LVueVGV1wCSIj7GclUolKugEytLOdEb12Sgg/U
         jHvPy8PVaT6tqsD57jmVQdQN7+Z203bO9b5GkcJLbAPXZdJjLB2/GompWRD1VTUnkMkB
         GIN+41Nj02o3OcrgWexlKVlX6NzR1lZ3TzbpWb5AKDjidG71EKW1wFDbAGZyl9UMh6H3
         cGMEM5un6mDIy2jrk9D2tOQCWZyuS8zxri0tP0ZTkP74OsbUmIu4oRi+g5y7wuqBP95r
         W6lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=35kDKhovsM7XqEpxWAWmibtX3Tr6gM4GFSsn8QXZX14=;
        fh=JvBUTC6dhmnlG4r9+FRMKOKbGgDUNXPC8BdvYZHpmTg=;
        b=RVHTMejR86kZlOSGfdl3zH7pqrym9x5RHwFXRj/lN+UNx+3h2v9E5HIeH2ZKcYB/I1
         y2h3weU+YAWrGltpAI9s4qFRSb8DFp1P2Bc3nj3u973kvfJLnatWhzwzHRNBu3cWWj9O
         JCDSNhlGBE8puvQB924viM9Z/sCTKyZ3+Ow1YE41gXUSloq509amubqbfff2BtJsWPDF
         JOjqc5R0fIOwZTLk/wysRR0/yfxyWIv6I+yryAIMLCGUBNDPO8WZUKvYRiSfvrB9yAdE
         nKQZLnXNCWIHSuWdnmAwT5kcDCUAVUtxcuxAOm4n92i4cyleC+vtvu/NZ3hHTa6bPugl
         gBjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796119844; x=1796724644; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35kDKhovsM7XqEpxWAWmibtX3Tr6gM4GFSsn8QXZX14=;
        b=XCfW152CL7ye2sarVlQQkJ52aARtHkqGtr2m4Oz1VtgEVaDkEewRPe5Atab+eP5GJn
         YqyfhnETwSibQEBDE8aN5HI5UlXaO2aQuXNgNiDY5FWN9G62BcWLAb4+QqY+RuUhmtxa
         Yv21m9LnobXKp5lgunpsEmT+uQhYMZSq+f3Fc/NYeUj4kmyY/dZF5L0lYCX0JDHRh852
         Ku6jhAaAXk6bT7Zc77zeCE9Q0Q16wHcqG+H549gz0HoFGtaitnrJXQRX1IHyH4wQoItg
         LHWz71xhS2mvjxBojdNWfDF7O1fAsfnmzJwbNUMMkoikYQ52/FU/FyjvpNqs2ogovAsd
         G1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119844; x=1796724644;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=35kDKhovsM7XqEpxWAWmibtX3Tr6gM4GFSsn8QXZX14=;
        b=amFn1p+MBzinyvePrM6xF9fx3N5gj9aUO6yk+dfVCem9kq9hkXX+pRrBefsKrgODdC
         mDQd9Q4mQGoWURlFvcuUcRsEKCBrSGxOJovYaanXmEgy4dOrbqel+EHDP3S4H8TGDwB7
         +oCsWSfbHrKO37caGplSDnfl0RwnEVA5Pk4kljTh+1ft70+k/QLCvfm+dV/zznAc5Dol
         1LJzKqobfwFlklGgafg5aUtPGBHktZ5mnQJHzGg8cZMtkBM9CvpomXSZVu653vK36w4/
         TK/YbNbGmv7TsxIuyhqnMh2/oHuuV/9U7Qv7/fXIZLCtP7nuU3mid0fUHSyFAEWjaouh
         A/jQ==
X-Forwarded-Encrypted: i=1; AL+hErFCMVYzHJM0A7i5XTFt9ZMEBK++etCuk1QwYlUX9CGJlQ2Y+R1XYKIRTAiZ/IU0XcO+syCGEFfIjd1vmxuyww==@vger.kernel.org
X-Gm-Message-State: APuU4Z+o+n1ue7+HmvgvQKArUv2xlei4454lLw8JfjkQCzpr/zAwl6mW
	MpW7e149ALorhQNpX6W4FKofKjeGssT87WyhUBIwuxJOPHs1AgHrgRpaDA9tp4St8RG3ldH+HFR
	aofnVCQELsQKjqahL0CFWDuieP5NrQ9M=
X-Gm-Gg: AZFdTZdTi23skstBktilhEhtAwHJsCmjFohmCD+faCYYVByEU5sVWgwe5CcA9lRvXpa
	ah2gA6Oxi2m5Rhvs/9WKFI4zri7diUwFV+hAQiJb7TtzqSvHr075K7Cvhtvu4Iez+M3rNj9hi8c
	MAchRwl6wmnjxla5OE8Oy/oIe0LjrrSQ8agXDq8B+9mvicMi4Lx9aih0VS7DVUyh6EkL8Gyx8rY
	v/odErikOIxayJy7kMANXlCWjF/7582MLuUr+my9puuE5pfZXhknkhm+Nt6m8BH4mAazCx9IJOo
	PqH8Y5xSJ/EfY0LO+1K5CqlH8h2eIVVI4rRZRS23FtVulXc1HzY381I0GxKO1BCYs4/CGa9mDhu
	I7uWA3HLBBseII4+MvsObD6fp61E5HubjdLo=
X-Received: by 2002:a17:906:d553:b0:c4d:906:e979 with SMTP id
 a640c23a62f3a-c513a420146mr2820689666b.3.1796119844162; Tue, 01 Dec 2026
 02:10:44 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127004822.8536-1-shindeswapnil028@gmail.com>
 <20261127083729.7030-1-shindeswapnil028@gmail.com> <785613e4-0412-4292-83d9-87f8ecd12579@RTKEXHMBS06.realtek.com.tw>
In-Reply-To: <785613e4-0412-4292-83d9-87f8ecd12579@RTKEXHMBS06.realtek.com.tw>
From: =?UTF-8?B?6qeBU3dhcG5pbCBTaGluZGXqp4I=?= <shindeswapnil028@gmail.com>
Date: Tue, 1 Dec 2026 15:40:33 +0530
X-Gm-Features: Aa3M54p-XTvfgnF1GtMILfSWA0SsGjsxzNKDLiI0JTKWaW3yj3bRlLAMtPoYOQU
Message-ID: <CAJEWX79QX5VPS5pwg7dc52F03fr+u_R-AuE5M8p3S=eW1G2fBQ@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: rtw88: pci: Enter IPS before PCI_D3hot on shutdown
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: kvalo@kernel.org, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ping-Ke,

Thank you very much for reviewing and applying this patch to rtw-next.

Update: Extended testing showed that no rtw88 changes are needed, fixing
drivers/bluetooth/btusb.c alone resolves all issues cleanly (rtw88
changes are not needed in v3).

After sending v2, I ran extended stress tests across cold boots, warm
reboots, and runtime radio toggles on my RTL8723DE (10ec:d723 / 0bda:b009)
combo card. Since rtw-next has not been pulled upstream yet, I wanted to
transparently share the full picture so you can decide whether to keep
or drop 28f426f4ef94:

1. Root cause isolated strictly to drivers/bluetooth/btusb.c (no rtw88
   changes needed):
   With stock rtw88 (leaving rtw_pci_shutdown() and ps.c completely
   untouched), modifying only drivers/bluetooth/btusb.c (.shutdown handler
   + usb_disable_autosuspend() + HCI_QUIRK_NON_PERSISTENT_SETUP) fixes all
   warm-reboot hangs and runtime toggle issues 100% of tested scenarios
   passed without touching any rtw88 files.

2. Edge cases observed during extended testing with v2:
   1- Dual-radio OFF drop (when rtw_enter_ips() is in rtw_pci_shutdown()):
     When 28f426f4ef94 is active alongside the btusb changes, normal
     boots, consecutive warm reboots, and single-radio toggles all work
     fine. However, if a user performs:
       Cold boot -> Warm reboot -> Turn BOTH Wi-Fi and BT OFF
     both interfaces drop out immediately upon turning both OFF
     (Bluetooth disconnects from USB and Wi-Fi ON/OFF switch becomes
     unresponsive until the next reboot):
       rtw88_8723de 0000:02:00.0: failed to poll offset=0x5 mask=0x3 value=0x0
       rtw88_8723de 0000:02:00.0: mac power on failed
       usb 1-6: device not accepting address 7, error -71

     With stock rtw88 (no rtw88 modifications), turning both Wi-Fi and
     Bluetooth OFF after a warm reboot passes repeatedly without dropping
     either interface.

   2- Bluetooth UI toggle freeze (BT OFF -> wait >2s -> BT ON):
     Without HCI_QUIRK_NON_PERSISTENT_SETUP on the btusb side, toggling
     Bluetooth OFF mid-session and back ON left the Bluetooth adapter
     frozen (Opcode 0x202f failed: -38) until reloading btusb. Adding
     HCI_QUIRK_NON_PERSISTENT_SETUP in btusb_probe() resolved that cleanly.

3. Full logs, test matrix, and current btusb-only patch details:
   I documented the full investigation, dmesg logs, and test matrix here:
   https://github.com/sudo-WearTherinG/linux-rtl8723de-driver-patch



I leave it completely up to your judgment whether 28f426f4ef94 is still
worth keeping in rtw-next for general rtw88 PCI shutdown cleanliness or
better dropped so rtw88 stays untouched on RTL8723DE.

V3 doesn't require any rtw88 changes and works completely fine with only
btusb.c modified.

Thanks again for your time and guidance!

Best regards,
Swapnil
