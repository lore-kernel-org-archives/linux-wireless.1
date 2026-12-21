Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873469;
	b=XTAFNgqlPBum3cqyG5JQUu/m1x1/VfCtrT0PsUKWEzxKR9yaUJ1N7NdNBaV7e8ByqKk5
	 UzyWrQgWapPLY8QUEBjQ+zcUXU5oQ81x9Tb3Ap0JL3RL8v5SPsIkSmlO9Zms9eeN8WWJK
	 9HsT1sD+k2y+0Oln/0i6/pV5KYi6pu8QRe5e9RjDUVHwVec0S7gaaT//qGDgSuTsUEDCD
	 JpsNJ4NeAf5qrLMSxELzi9+8VDY3FxAPoJQgpijGNe1Iczp+SrdYKr6r+cfAps450B5PB
	 CN11sgnSlS9J2ZuprE5qLBugMCHpQDvDPQdR0ntcpXlTi0TVZdZT5spzcmmbpmnRIlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VX6GkL+32YHae/oycUE/0kpSiGYMOeL5TY71gtlNGpE=;
	b=rODSGDb0Ean2yupZh4iop5zkO8AhmD+kJqzwymeMRBg6V/0/D43K5vbFixgFj2sK+M6C
	 ErRVFF0cK2A9AEfC4P5K2JadYmxXsqqeQK1gG1ap/mU6ii7avLB6xogc6+yQiGpyynbNB
	 pJLoMz9AfxN4eQgnBQAwE4o/Ax8UAeg9aGfqr3o3mp8GGDavQn2lLUkWojyaBS1B8XC/t
	 TgTzxGeL5iWxx6I5/qxVaStqa7g7b8wFCJ82O1sgPAD1ozioCWr5DeaTx2cTD9hw4MMpK
	 b9c5xkqabFQnfJKIcSOmK/B0UZ/bDSNTQ93LLJQYde8ADvSCiimE2REh35wJah0PgYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruIvRIou;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12636072072
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 17:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12636072072
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruIvRIou
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1305790f8f.3
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 09:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873467; x=1798478267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VX6GkL+32YHae/oycUE/0kpSiGYMOeL5TY71gtlNGpE=;
        b=ruIvRIouuWTYLDy95zSMDJBXv3ipPlfR3v7xLJPH5fv0OaptPPz1lCOreDRGPbE172
         hc68V5PZJvrMHth3ewmhxKWnvq/FgY8YIIdtXhI+YVCIaI41cg0rOGQlUwRp/MnK7kH5
         ZIL+lZeOsdSA7qzo1qbcQQVEjiTvbByoUuYO37m5e57plhvvGu1XuPSQQirrO3U1AshM
         x1g5483/H+00tKvaB9arcT2lSUs5C8dFfh+y5vu8xBCN9Wh1NZhNFzhQH0f1JkswC1b2
         c4shGWvvhYI37tU1Avl6QuPPJLCOG58vAKJC7x4azRk+B31IqdyE5XWSP9LPtyWgmdCw
         SsTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873467; x=1798478267;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VX6GkL+32YHae/oycUE/0kpSiGYMOeL5TY71gtlNGpE=;
        b=aijLCWgecB59QwSF0a1zN1klARBDqW5LaoruQjVAB/byrrtd1DWKjOevw0s4ZXoQ7A
         gaqgyag80lZ4r5Zh++koZ0gMYlTq5mxLc1luWY60kaf+d2NuDuJP5q36iYj8Ujybmch8
         OZedLI0ZWuD4qzrDMkSWW+8ful1TKAC6iICGZab5mcdDDwATGvUd13iqx8LarhFCBUvx
         okUXtvdBB/k+RJEbtZJazp5HGHglYqYNIiPxBqnwOnItBXYt/SCpkKzU5M59S0rwSUwx
         hbrA8WcpUAK0L4rit3Y4ha8GNtA7VD8i8ubCSphwLGxPzP3olm/I90vlUHE4jLIvocJx
         bwOw==
X-Forwarded-Encrypted: i=1; AL+hErEr8N8SF6bz+AQuBHfMAWsTp1a2/9cbLjTiSb3IdQ6GfWELGzyDNAae2txVnmY4BczlCNMs3CvyzTRUYmzJkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgNMXl8tdod0pzj04dRtzBzyqV1Yls1lPZoW/G0Urym6cpFoOz
	y9tI4mSLqBVLH52B5rSar8uM193XBM1cFmmmCJ0ChAe33TJrc633syVP
X-Gm-Gg: AZFdTZctwJX5R+3T4YBEpqVn1afnlRcTvEqQTR1kKv6vMdbm0h7RXJEAaswfB9YEYHk
	PxOBTGXIeXpVqdmxN6KFSeG8vHooML0YWniiE67irbLA3AZu/rSGyIDQVZ524+Xbs+tm68b3zgJ
	geB2bIEs3iyCOK/TEyYtf1H7MSSeYlfhljCkCifwncfr0XzEc1uwytzvcK1R3rxAIrCq9m+I0Bu
	TEsBsRDCgK2no6iLWcmpCLxA6MZV0JfoF8BNFD2sEe59xmZtKJkfwDxb7G8OKvTHDjsMUInI4Lk
	YFeFpipFE2eQ9SRV2FiqVs3blB8WlP/mEOd1ieUPtym4pFO0duQUDhk6mDnMl2ppoEFbDUhSIuS
	Wu6YKj1jWePcN29d5hmMKs2bQheSzg7qneAW5iQ4LjbQ1LFYF4Z2ZN/dJGRoq3XWJ5yiC97IoM2
	jj59lq9aX/JKrCKiiWFYZCZDYB6aWR5C9U4WBdgTp5ueLv+t6qFjV+0hBXCShZw+83YGYq0dN2x
	vq1786PFmPf7xgaUdWl9zctPKnTGEJ2XKvSIe+rLRRcdyhfmzxsBMDAex/THTfwlWLOLlLFO/ZQ
	vc3PYzyEAxKNEJw/pz6p4S0KQQK34Bal3XgnCrXXSQ==
X-Received: by 2002:a05:6000:310d:b0:4ee:be89:3419 with SMTP id ffacd0b85a97d-4eef68e2520mr11039814f8f.24.1797873467001;
        Mon, 21 Dec 2026 09:17:47 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm18570821f8f.16.2026.12.21.09.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:17:46 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Dawid Wrobel <me@dawidwrobel.com>
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on Apple T2 Macs
Date: Mon, 21 Dec 2026 18:17:23 +0100
Message-ID: <20261221171725.165203-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208122902.176043-1-dev@deq.rocks>
References: <20261208122902.176043-1-dev@deq.rocks>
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

Hi Andre,

I tested v4 on a MacBookPro16,1 (BCM4364 B3, firmware 9.30.514.0.32.5.94).
It is the same out-of-tree build as in my replies to the S3 and deep
sleep series: brcm80211 from wireless-next built for 7.3.6, with that v3
series applied (host ready moved as in my reply to 2/5) and this one on
top. All six patches applied cleanly and built without changes.

AirDrop works here in both directions with t2-drop and an iPhone, while
the station interface stays associated on 5 GHz (channel 149):

- Receiving: a 5.8 MB Live Photo, three times, in 26 to 31 s each.
- Sending: a 2.2 MB file, once, in 6 s.

Receiving needed a change in t2-drop, which I'll report in your
repository as it is not a driver problem. This iPhone delivers the whole
upload and then waits for the HTTP reply before it sends the terminating
chunk, while t2-drop waits for that chunk before it replies.

On the restart problem Dawid reported on the BCM4378: I don't see it on
the BCM4364. AWDL_STOP followed by AWDL_START within the same module
load worked 3 out of 3 times.

With the deep sleep patch (5/5 of the other series) and power save on,
one complete receive and the send went through. Over that 400 s run,
with AWDL up for about 100 s of it, there were 17 deep sleep requests
and 17 exits, none during the transfers, and no "no deep sleep exit". An
earlier run with AWDL up for most of the time had 107 requests and 107
exits.

Two things I noticed:

1. "AWDL awdl_opmode failed: -52" shows up in the kernel log a lot.
   Per 400 s run I counted 207, 120, 106, 0, 7, 9 and 39. t2-drop logs
   the same as "AWDL sync: Invalid exchange" and tries again until it
   is accepted. The transfers completed regardless, with a third Apple
   device nearby as the AWDL master as well. Is the rejection expected?
   If it is, could the message be a debug print, or rate limited?

2. About 10 to 13 % of the incoming TCP segments of an upload were
   retransmissions (413, 471 and 570 out of about 4280), and ping over
   awdl0 to the iPhone had round trip times from 3 ms to 1 s. I have
   nothing to compare that with, so I can't tell whether it is normal
   for AWDL sharing the radio with the station interface.

One receive stopped at 2.9 MB of 5.8 MB and I did not find out why. That
was before the t2-drop change, with power save off, and it did not
happen again in the four receives after it.

Not tested: 2.4 GHz, suspend with AWDL up, long runs, other chips.

For the series, if it is useful:

Tested-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com> # BCM4364 B3

Thanks,
Ignacio
