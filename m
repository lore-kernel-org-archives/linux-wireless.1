Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967370;
	b=IGOnuo+I/6z6C2+Fa7oh3rw0oQlTPO2eXPwbKO6A8ZR/pd4qQsXRnMWJtvE3Lwq82mxM
	 /1nS1nk/AVc89Ubl0+EapXMBh4/+R5Xs4SmX+xjdHlcmw+2L2GErbLVvQpNi6dTZlknVp
	 1IodDsDORpXrPUxhr4U1VLs3bB3ZQKhdxcjaWKot5o3ZSlHCedlLu9fyHf2n5ZQdd695r
	 BYAjfu6EnaXdpxkE4a4aFVdFayI/8N8lhcuPt69n/qt6HzdnTOZZ4bu97LK4TGcvTP9I+
	 pncf94Znj2hDwgreiKj1te5IEQnznWsRJpqcPBJyJxGVt6Iz6ic+y+y/cAh4+OnMlWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=;
	b=iDcrSd5wGXOFs+llutp6FCfDswcqvvQk2cilG6bjDvN/cc42FJHAhz3TWmoYYLf6/+pN
	 5x2ASawyqFPLZiMv/BIJsH0xxHhvNPwjvmcvfxz1Fd7S8w69SVAwZvZkC/TKGze0Dfnqv
	 ZK5PQWvlDO1xjv5RqmcfEkqITcjY32N7wJMUVhmrAnWNsyBb4DwRgpqnVr0Io12akoSXm
	 Lmhd4cl70mYftAa+h4qXcpl1j/NqaRplsiSVL6uwz+rSWgPFw99jmAezSsVKL11+MDVCc
	 pj7Vo6RmXI4NCusrnrbCgGWqhws3ybpkXTArWv9viytbjoYqaBTwn4JkswVCxS0zTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aTeS7UqR;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB58606A336
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB58606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aTeS7UqR
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5678b92ac1so172508866b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967369; x=1798572169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=;
        b=aTeS7UqRNhQjatcHjzZWqeGdMlezm/o5uGH2duoXPJZswEK8+PcfY40Tl3f0vNZDur
         72+zhmZURxjLcinEtY8krvBgbGfBPoqFVUzAHbZCuWc2GcTpoemJlJUFvaMx00GhcsUO
         ehgFCOu96iC0KmKCJ5tjdIq++QGFZMjtSm9M/MGttt25EKqpU79H385bo+8vKKsLF+E5
         QY/FiVa5SXDuuZGKjdtHSuM5Y5XnVdLmAnwbGKT0g+MHBM1EbCzZfn/RFzwp3OL0L1iJ
         SbRHS4sJQ2TZIuaMmLkGtCGHDYDhl1Lh7kaTHEo4SPByhTsNCSYD3sS6/k0WsI+X5C8U
         AZSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967369; x=1798572169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=;
        b=Vk0f5D4wg+NllyXYtDa/hTojBojMi0Ofkn43f6Rj5cLJe/MLWTxvus8SvhcrzrXOgt
         vjyJV1TQCh6DFTt878FV/UxkollWdgRbudIOvHEM/MhlfJ4DMBEMAhdUUkNpV0bRlvk1
         lURC42WccPavjli5pdoy58LsD2Ss9VGofnSSfQTvzv4I/dtzCMD1V0Y216M3ZuDMbaFV
         fyqo7QZiKc1Mple5N3QYdsjUyS2tRibIgu7i5vYt9FCxuNzPst2BtPA2yQQvQgHwSLze
         GdjxmvxTYCtwJPH9l85Q2xlZNA8S4RLLzUVRKe/XhWUrdua7aTdlNAMeby6lLS6tCjav
         P61Q==
X-Gm-Message-State: AB4q+uGes281IkMShPHRMk7US1rzQVu+qyaSLmqExn/WsmwThkE6sySr
	noSH1jhqgyl+sskM5ykFbrBD/ZX9gl+fC/syBBkgs/1rq4lP7dnyGUIoIDPXa2T7Cg==
X-Gm-Gg: AZFdTZf6FrTAFkVxB1fuaNsrTkgCqLFhOwMuqWRvNbV7IU4CAs5/CmcFeLFZubqa0K1
	y+gLdFTdgxwR2cjYzMMDk6ClFcdONPdZModnkkz7cwfzmlIiJ6+yAF4CY5euZbd+KBSyCGnG6vd
	SSnP+p0AikIFzhg/QfWZN7sOmGBP4+/+dnDfDs63rX4H1lwrydqo0ILEXe0qg61CDOzDrl83O/H
	8Tazgg44FdmwD9KDqAMH7y9BJk3yXk+D67UYvB8trzy+/HrALxp19T66hUcilaAOm8+u+J8rwQs
	wEvSr7ZpWcChJGK6BkuW0PXVN74Gq/jRsdsKv8L9OeCZXM5DPtCrzJnOGHuZpvHfOe+mXnJVjTx
	gHjh3HWRBlVHTZVXsBFf34kHJWvTW5Z1D4YtxG9/6cnsqyT9eTa9RmYEmpF52Qbxx9IPaa9qVbr
	XBFo4gRXvXLzZnvo21SAljxaLPwFPAzZOcNkR5hjqO9WaKRh2Gb8dAKM9IYCVTmAT/lZViSQYKQ
	a1jOB0GoIstfFV2FCESikdYaoVy4Bu46vjgKn6Uzdpf1zLqVrJOtwRAoanzdHoSZNvp+9hs7bog
	gUBm3gWhfN0JHpWFgDzoWa5kkBtY+F/bHlNXNZS98E/P27BEv9bP6/3C3LE26168HmtFlcywInj
	ipgX+PirypvDA1UB6pOEj0smVznE1vRIaFuoURR7CkLR8ftcPNdCDEdnqbxWnSJedEUCb6HhbUK
	N9ybU5nUIBtqlsgSLYx2FqfAjyGXfDQtJ4+WW/ak4qnaKa/ZCK7AF7NiW030lt+ViW+koIoKqyZ
	cphOZ17MJaIjVxCn5c6ybSbGP00d6MPhBeWsZ44btIJuYYrlCWsTEBD/o3kerUZ6m2MGwAefVjN
	04S/1RBBBMuxtxTSrq+acdHscY6vrXA=
X-Received: by 2002:a17:907:1c8d:b0:c56:cc8e:ea4d with SMTP id a640c23a62f3a-c59ea82a1b9mr248986166b.36.1797967368475;
        Tue, 22 Dec 2026 11:22:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm272828966b.50.2026.12.22.11.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:47 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 0/3] wifi: mac80211: accept merged TCP segments from drivers
Date: Tue, 22 Dec 2026 20:22:42 +0100
Message-ID: <20261222192245.297995-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ath11k can merge the TCP segments of a station while it empties the RX
ring. On an IPQ8074 access point this lowers the CPU load of a TCP upload
at 890 Mbit/s from 19-23 % to 14-16 %. These are the mac80211 changes it
needs. The ath11k patch [1] goes to ath-next once they are in.

Measured on OpenWrt's 7.3 kernel together with other datapath changes of
mine, one HE160 station, 4 TCP streams, means of 3 runs each, with the
merge off and on:

                        Mbit/s      % of four cores   busiest core %
                       off   on       off    on        off    on
  routed up, IPv4      891   888      19.0   13.7      51.0   31.4
  routed up, IPv6      891   891      21.9   14.8      29.4   21.3
  bridged up, IPv4     889   900      22.5   15.3      50.8   37.9
  bridged up, IPv6     883   881      23.1   16.3      36.7   24.2

Changes in v3:
- sent without the ath11k patch, based on wireless-next
- the change for frames between two stations is a patch of its own
- shorter messages and comments, no functional change

v2: https://lore.kernel.org/linux-wireless/20261207092404.3302929-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/linux-wireless/20261207092404.3302929-4-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  wifi: mac80211: count the segments of a received GSO frame
  wifi: mac80211: keep the headers of a GSO frame between stations
  wifi: mac80211: let drivers look up the RX netdev of a station

 include/net/mac80211.h | 13 ++++++++++
 net/mac80211/rx.c      | 59 +++++++++++++++++++++++++++++++++++++-----
 2 files changed, 65 insertions(+), 7 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0

