Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796001473;
	b=lREHQoNe3TCguKGotEsndTIVY6tPpkyDE/VQXXekHmufkGOExRMIHNj4yMxz4C4GefZZ
	 wNAkgKLPR9qL7eMJ01u8n6XWaD5EX7fE6x8GjdmnKZiMGXkl1khHzrToj4hxm+xQU+bO8
	 FO6+vSkyXBmCFu0RSradhDc6De+ahgkcYHjfLM/kCsnKsz4VPW9+B9t2nVmkeFWh3rHVk
	 MTpEx4n89BbsyhlJ68yewwnndlLxcGVYgS5Fg+7VcqxkpTibmPco87wyMWibcYt3L5jh6
	 +i98Lgai6qns8lkXYeD5lHoK3aqBbnnsheXitM6pyAFe9bc3VASta7iNcRe2+FD3nCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
	b=ugH/NpY56a1C0D27A6m6cgUOZizfaWDY66axym8CCE8+u1WJBc2EiaWLi8vPxxi5JOxA
	 8oNaWm5erjVjM+06/fnoMK/uiAQtYjZRSoQgOofXLDP0pS0B02sSL2lMHXtQ/PvT/NS8F
	 p34loRX5WVnqH1O5WA5qPHfaRqkV2+7U02HDBN9qaxea1HqB+Y1j3C5SbgUbJ+at/W4el
	 cWSCMvE5vvsm33I8rer065gIDXckSbjxkN+BVS9RzSvGVWKRlV4sO6ftnSn5rShirqGEE
	 SXhcDtwuas1Sf0hHVrYFI0g9E4jkIIxqSaqYeCCYrhznSPa/AyVHtaahBR2P3w0yLJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1yADAUC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CC7606A325
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CC7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1yADAUC
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso3162189137.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 17:17:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796001472; cv=none;
        d=google.com; s=arc-20260327;
        b=baaIu9LpNQZIqXG75EV86RdxW+tVJKVzOnTWKnwD+RnsIEhhuWTXNJ23NAHeGCmcR1
         C9gy3Dx3i3m/yssUa3AlVnUMO11xD4kOuMljF3jcYRs9t1AqIj19ulj/OgarXknd2rnh
         3BxdFCT1lhdMSdY+L8IxHHpD3IFaI1EGfNfjywgZpnzyrw18vXefAlc1MwX1074J/+Ja
         wJh+U01bHpIKKGok5OTUsMdNDhP/v65SmLAm+KeTpjbSay8VJsJKolVfA7OVfh1IAs57
         MT9iALK6NzHD/zzo94RsQoHQFDpFetogRr8xN5fvjl1Io+6D5FhV8pzOP9dll5AB3Ekm
         AS4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
        fh=9YODEYXAYyUVoizwxJd+ZbJFyXiswTI40zAl9DDCiKk=;
        b=BF0oeFC3+OIO3qF+LWIsrUhJ6jNmQlRvoe7vGuyhjHHCoZoAk2zQ1LS0YzerS+ZALT
         OpdVt+tHRpvK2Rnd2OzvxP8LfzUac5YcguTYcD4IvP/I68gMCLEk8rMy9qBXhL2hD/++
         ZdZ02IW3tYfbcUueJlKz38TneSJ/WmmmSYz05SII8JpBEg/SEe1JpkgcKuIMLR3I5o+p
         MjjW3nuR5oBf9GUUlyRU/HURoUVOEQl1I8y3fwRKbaWxKPXKHzOQUXMlPXhjqAFOHsX5
         MU0Pyk362jonZeprXUdshK3TKs9fvX3p2/qw82AnQEODWJIJ3J66mTI1UrYXOzDydNQJ
         FQKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001472; x=1796606272; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
        b=P1yADAUC/fSYOikAa0ZAgCBOhqeA2inDFzSdhp2Hca3I7oVnR+ornkl54Tik+3Hvmv
         yKzUHZR4nF8PzC8R0UMNjpNP+9T9M3ZKD/I1APmReiJgI8FfSMlFrlD3BGsoTBLp+dav
         ox/rur6s7vaDIMz2wqxlP7EHyNT4SMlnlqjimmiLqlwdT3zvLCCaivM5Gnvw2dhMxjKm
         uvQxmeiMj3fpcEm+49iw9kPiso+uuOZVVWn7T8Ui3Mnf6/IMt8Vv4nzCaJYiAEiAnYaq
         6VUAdkRmAKm48Lc87oHVnXMrFcAAoZAJX0iOYpP+o6mtnoVMx7EFcNnaq3Jz6tCc1PSd
         c5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001472; x=1796606272;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
        b=0JQNhlyPSCOInAOQO4UkpsG5ImLCC8+6jfRawtiXXs/ZiZIQmgGlv2S/v1dOZ0gjvT
         43Z11hEM5GYk3ad/avhOk941h5S1VXEG/u4d2hI2bd303wXmG6ON/L0YECWSYjiGlmMS
         saGqPDsdQ+sFLn1upErZfs3HVWD3VJ0rMO+eAXvThSKTD8K03MFjgmQ1zJUo95QgvVbC
         UaQtWTsEK3XrUBYJn5Riu5dFM39RhsIUbnLXHSVY147WWJJnYTyxUCYWZSZN+VAerFbT
         /7aZEY0Oc5qOLwP2EzESlDoi0Br+GG7p+ohNJyvyB7spUwNhyEUKijYjDoSkaP2B3I9C
         g78w==
X-Forwarded-Encrypted: i=1; AL+hErH15xZwO+wrEiTXzrHgPT6t87gzEbgWmbuRNfqcEIdtljH6kOAjiSg0ZuE4Ok9j5XToKaq+taz1P0ZSvQ0H+A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Az2TLDpQHuL1LmYGshhUH5Z4sWWMH/YvmoPD1ZnKmqfWc5ytY
	MleyXqOD0gjntnzf89MvHKYfpkmHLuOF2uEtPO+NDFfFkVfhUCK+PLxOeyIZqUHQKcnoy2ikOSV
	8CW2F0aoaSiXCfXhxG7dm8aHMpIE8suLHfA==
X-Gm-Gg: AZFdTZfO3Y4BMorLzA3xvi0xQHyv5eVretdjPPLpj1vFQi4JNZxLdQEfXqUNusgC83w
	8BYi7kzZfKr1R1pl8sh+phMOLK+Y4aNrIbJ8HlSdTbrdHLE/sDdEZL0ntuP/1hDkovU8OV1ewk4
	1ka1b+YYEaJyil8u3QBNupwavC/Y4ID8ajlPZ0zkRXfYx3J1dH22C5zy0FS6MfD4Yu6Kw3loAOM
	3dpG3v45IQNtVrk+i6u0POSs+rIVciEczp+OrudqF/wG6IGRHn3a9F5khqlZzZM5Htu7b5OoRz+
	V/5Emrj25VEjDHxAcMe8BmPxjT9LZqTADLuK4yF/zk7aU49+7t/lFdMNocWA+cf7Mvl4gk9Dn1E
	yCUaD64JjpDIb09e6FTQHLn6qpzw5yWM+fa7FTdZ1cNjCeYhrzBrVThKSfdNfEmPxYTu1LeTkpz
	wzlPntaezD7HJB3lr9IQ==
X-Received: by 2002:a05:6102:3712:b0:7cc:32ce:4c51 with SMTP id
 ada2fe7eead31-7d739696e39mr16361732137.8.1796001471841; Sun, 29 Nov 2026
 17:17:51 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Sun, 29 Nov 2026 19:17:40 -0600
X-Gm-Features: Aa3M54pHBX-qmPVoHMrb4OvXOa9LeidpQiYQFXmaN_T11KKDMWeOGaPaW4_q2Oc
Message-ID: <CAKobHXBorjJH5n9T+Jh+5tF-fDbB-QUJ-yKRbW1AnN2znrdNOQ@mail.gmail.com>
Subject: Re: [PATCH ath-next 4/5] wifi: ath11k: set the 6 GHz transmit power
 limits of an AP
To: me@andrei-z.com
Cc: Jeff Johnson <jjohnson@kernel.org>, s.gottschall@dd-wrt.com, 
	ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In reply to <2ad58e6455d8e1416a6d32b088297d606deade47.1791111135.git.me@andrei-z.com>
https://patchwork.kernel.org/project/linux-wireless/patch/2ad58e6455d8e1416a6d32b088297d606deade47.1791111135.git.me@andrei-z.com/
(not threaded: the original is not in my mailbox)

I tested this patch alone, on top of ath11k from backports 7.2 (Linux
6.18, OpenWrt), on an Arista W-318. Its 6 GHz radio is a QCN9072 that
ath11k drives as a QCN9074, running as an AP on channel 197 at 160 MHz.

Without the patch the firmware's TX power for the AP was 0 from the
first start. With it the firmware reported a channel TX power of 40
(20 dBm), and iw 20.00 dBm, at a clean start, after "wifi up" of the
radio and after "wifi down" and "wifi up". A QCN9074 radio a few metres
away heard the BSS at -51, -51 and -52 dBm in those three states,
against -65 dBm at power 0.

Not tested: a restart after heavy traffic, and station vdevs.

Sebastian Gottschall's "wifi: ath11k: fix txpower in ap mode for 6 Ghz"
(v3, 2026-05-14) is aimed at the same fault. A related ath12k fault, 0 dBm
after a channel switch, is on the list as "[PATCH ath-next v2] wifi:
ath12k: don't zero the 6 GHz TX power on a vdev restart".

The test and this reply were written with Claude, an AI coding
assistant.

Tested-on: QCN9074 hw1.0 PCI WLAN.HK.2.9.0.1-02175-QCAHKSWPL_SILICONZ-2

Tested-by: Christopher Griffin <christophergriffin05@gmail.com>
