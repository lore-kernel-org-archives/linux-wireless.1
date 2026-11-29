Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959262;
	b=K4EdYf3TQ63N+VxC9xn1HDTqP4BP5wgC39tSFhacHUEKGB30juLV8lKEbMTTg/MoyMQW
	 DQcl3n9cjaVTXle6a7j94kJueD3rcbVWehJ88gVHf2dQ4qMe3GtdBRQhmXe1NpJoPRlAv
	 yRS06hAGiArMbw62dQsODIvKbLqgF7iwCkcQomK0cnrBGhcAH3soK2QMTdrEc/hzKDWmw
	 b5Wzu6VzFdpXC9/qCiSvLDLNr9R8brW7AKYoFTyLkdw94x+zTTvB3PgyS8m/uHL5NRsHm
	 6VxGRpDWWn6i/lNcZOWlrNOEYrDWGmFNXKh/Q6OkZNx/GNgnTPptvINXu2KoorfU5Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BZRqrLu2new/OuQKTr8w7nEtFBKBItWOzUC+h0OCH44=;
	b=LEPYZNMFksgP17yEmu0mNEhDqEYXICGWewr7GQuMoetYXDk+lE5D87CbGireNsG6VubP
	 U6AzcGzcOb7DcO6KNnUcyOpnyD+HEq0xhiKZKPpgIsDUufEITDB1UOfUvLScRnZ0ScEOP
	 ScYBxxmOQrXL5L+Hd+JkjnDsF0b7syLI6dJSjBC7bzWhgJK0j9l4aVmiVFlZvyNp1HuzS
	 S1hKq9Tb/5+VUaYw9pcSbPgf2abeeHvfk8uxFbZ/B046c0nzHOBGqFxaIPWEBdd9LsL6h
	 QOfNGEt97z17fe2M+MDupsTGRgzCO5A9QxmtEp7dPPKLh1fy1APYMxO9uXq1iDO9VCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mC6Jfesa;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0DB606A323
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 13:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0DB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mC6Jfesa
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so97428845e9.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 05:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959260; x=1796564060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BZRqrLu2new/OuQKTr8w7nEtFBKBItWOzUC+h0OCH44=;
        b=mC6JfesanZ1xiohHvkgcYbcLCJX4P9ZJ53Tvcb2nV8QCu1/s+tvUEfk/iMhSLxXyoY
         o11n3/WgWrCdYH6Kzx2gLk/CJeJzWjK3oddaQkpL9pSLM9WQFK1HQ0TuC5SESkL+7Z1M
         0V/5dmAw/0lQhnvIS2Kjr9VpJ6uHyPSxylMCBRAJceZodaExX4953ZFsx2/Umps9s4EF
         qSGbA6mqBPZ3BkLjfyqmg6nGNCMfVM9GHmmNC8e9KJMkCnQpiELaDXO5AfSWJII+1QFZ
         I0Nw7pwLWi50ZX6LeOwFDRiWAHH8NBs/moK8qSIFXT2VWkIgK2ibpNSvkPLl4/NKpvX6
         xgpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959260; x=1796564060;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BZRqrLu2new/OuQKTr8w7nEtFBKBItWOzUC+h0OCH44=;
        b=HeyHoLaLBhNlsuyA4eBXuLpQA/CpdUBAuze9UPVe9e/gczeA8QulCWmMjkXqdqPuyD
         8gEPv4HKW3zTA6V8IMOQqoHIsA4kESgS4OLegDjgI+F/7wboNikm2q0X0fjrmsnh2cuS
         kUtuSGF0wk5w6PLCTkx+tEUi/0qB8MpcKbPKuCuI9Ly8d1sALftOPn5+N1A79kQlM/s3
         ivhufqXBbkDK6XjanqRN9Oy+CKmChtf2bNqxXU+xdkvJe4Lt2sT6CLmd+lqPVDu9+E6Q
         wIg9P2BSjpoGuUEOssuc0oQbghVvELFJI09ZiRGUvufjfPoDEd71favw4jAcGPVrLiIX
         cyYQ==
X-Forwarded-Encrypted: i=1; AL+hErErSbkc5xl/s+dVJTB/9hi/5QOq6QiJcZzpy2oXcWAqA6MvvV6VjCmRy94I1FoIOvQIzm7SVGeZa7WogkOu0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/WFPlPRjktvvszKYkWqqNLZ8pIoQGb9szvZ9OP5jcA3BoxMPHr
	tGZlTlp1V8X8me7VbICw+2xBwrRZJrfuEsFYaDGUWiOdogTN4bdEw3zef0AgGVGQ
X-Gm-Gg: AZFdTZcn+vnmxCUCwlbT2CtaZYC+GyUGzLPNMiaXpGnaOqWX8rhUagVcAR6O08ss+YW
	UOBTyEBiKXJvuM+c7D801JGOGZrN2FVhb0CHN6+kcHY6gTIvyK1Hh0amHFMocvaGt8RRsrySa6+
	sf5oqHKo/0pwiI+v3M8Mm1M5+h12BmXklo1e4/oEPofsxmlOGAirJ8BE1Af7I9VOv5OwORAMy2x
	7FnfJDu526ZhKSC4bNyPkqICwcLP6oUhqdweVu6qNkqdjzw3HblUtFkc2CxiKz3d7LgsET6GRNr
	yTngpvuwmaKvzwQC+Gf/HSFQEXCJ2HdGVKY3r6EvdXcTl6K7uRls5h0W7YL2gQJbRXuKkEJVSXw
	ClcO+AVNMv+6xQQI5t+Eo3sRywQ71HhqOdBJjr5hb4AkVm6+fV/wAAmTYM3253zHGNUVa+0qTUP
	5bMsWcfWFxYHVdrNspe0Sme+0tbWyiX1Br2yiV2ky5ZnnFadf6/g1k+/sQKc88gOoQjiCUDPCje
	RnAiJN5Ra7Yy2xo8/ypnijlm1zk/7eDe1eHhRMW4RIFkQjIHjPkceXwEUYawvUmyZzPOH/X78G5
	+cjwf6JyfBUT2GxufHATnjZgM0Zu0KDRyPtEoq5FstTyVhVGkslVVUpHGhLxZTw7HXD7avRrknX
	df73/Sx1rBhq7wRn9ZAfSqcaeYVjt4eKAaqTHVK8B/tGtbqXwHGoh9Uu6dCh9Fi5PsJ5D9SH+Ga
	nAWRqfPplRrMLh7fbuzkigY9fL6E9FUABHE6TeiWklYsq/X7UcX2z7wg==
X-Received: by 2002:a05:600c:3113:b0:4a2:267:25b3 with SMTP id 5b1f17b1804b1-4bb8882a4b9mr645696735e9.35.1795959260482;
        Sun, 29 Nov 2026 05:34:20 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm480283495e9.1.2026.11.29.05.34.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:34:20 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	lucid_duck@justthetip.ca,
	linux-wireless@vger.kernel.org
Subject: mt7925: does the firmware support TX beamforming as an AP?
Date: Sun, 29 Nov 2026 14:34:18 +0100
Message-ID: <20261129133418.39170-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Sean,

mt7925 advertises EHT SU and MU beamformer capabilities for the AP
interface, but the driver currently sends no beamforming commands.

I tried implementing parts of what mt7996 does, using a test patch on
an MT7925 USB adapter (Netgear A9000) running as an AP on OpenWrt. I
tested with mt76 as of 2026-10-28 and firmware build timestamp
20260813113118.

The AP ran on 5 GHz with HE80 and an HE client, so EHT was not
exercised.

Both UNI_CMD(BF) with BF_SOUNDING_ON (tag 1) and BF_HW_EN_UPDATE
(tag 17) return the event 33 00 00 00 bb 00 00 c0. I interpret this as
CID 0x33 and status 0xc00000bb. Interestingly, an invalid tag (126)
returns the same event. I have not tried BF_MOD_EN_CTRL (tag 20).

I also sent a STA_REC_BF TLV for the client with STA_REC_UPDATE. A
sniffer on the same channel saw no NDPA frames from the AP, although it
did see NDPA frames from other devices.

Does the MT7925 firmware support TX beamforming in AP mode? If so,
which commands and sequence does it expect? If not, should mt7925 stop
advertising the EHT beamformer capabilities for the AP interface?

I am happy to send the test patch and the logs.

Thanks,
Josef
