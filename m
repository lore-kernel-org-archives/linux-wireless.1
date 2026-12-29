Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548611;
	b=tHJd/NV0tQKfsFQQw1ob+QXkIgwCJVOjZyDEvJ55QhZriWbot0MjNrOQ15lFBJVuyCLN
	 aD9iIuEZM8tUZuR6Z86o2/Ec4CeKFzeYBDcZlbeOVNH03eKHDKqp0c3UXKkpSeBy+Mb9w
	 rVnD0pTFCXHLyywiIWmog/m+iblWBYznGdXsQsU/mYEjyI+H8ln0raKfMdV8/eMZjIXZ0
	 6mlmh0E+WMN7I8ZvJGOaaG23XwTawsiCu5lNvHG5SlWk7QttnWoFYqruurLs5ulzfVE37
	 B64rqLhlVnvDibwi0A/daMkMvtKzV1GKVlzuIn3Yf3xq2bMGKrgqybUBNv8lp5SMZtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KM+677wQVmUbH5sT8bZl+KMtBbGtXpv93Vb6XUoXxk8=;
	b=O9ldb5IWuEE2k2hq9JvrjVHVApH/pyZDV2ui2Yny8913ctLz5UquK6ZraCrunj3epyeC
	 dnASNH3rWYowcogaovIsA7yBQoA7hydJdvoBHVW4u+QwPI/poT+J9cODb5QkWJJ/rXMGz
	 9H6vD56Bb6JxjOM4s12yI5sEOXT3tF5hTk0Wwqykp1VQUdkeTlWEi8Z/4bw5ubJDK9obu
	 aw1gnYZsxyzaeqJmxVwERzu/cQRAEi9IOQVOcKoMGCjN0T31R7k5ZkdZYFj6vxoyVeuY9
	 tX4YfMKF80EV5cNS5ORbHlMsjOvqlK4VWH5efkLVuS7oWAQ9fzENlvS2xG2CaGwMA0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhRt0TVn;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459D6606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 12:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhRt0TVn
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso3931323a91.2
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 04:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548610; x=1799153410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KM+677wQVmUbH5sT8bZl+KMtBbGtXpv93Vb6XUoXxk8=;
        b=MhRt0TVnlzeNMS1Wo6etglJNzlGLDBmVy6Q5bGvWtollvY9l1jIs/PO94UVF6cJrz/
         sQ5vHmYV50V3+CbUUX9cVyEUGLVlIM96iZ8f4jhcWb5DIkQyM6VMIBmhgkw18BKo1GwA
         OzvyIkCtFoVLTSvpDi8GXvlbGXy3kEYu22wPL86FSkNU1+8EY3jTBSWBvQ+WL9LTB8Ny
         1Ch/zz4p7jqgpSp1CU3T+IlZBUbwiEPm8+KR1a/NJPZoHDIAok11nbC99We+pNimWxHJ
         AKll+3EVqVSe7FfAwe7nqi8bOiHYdW45r2Tjp8GIFo2eO0IGdJC1y2pYHN6sUkhXQDhe
         RDJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548610; x=1799153410;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KM+677wQVmUbH5sT8bZl+KMtBbGtXpv93Vb6XUoXxk8=;
        b=Mg5B300M2CEVYkLlRZqdBK2OaHGkBH5yN+4IkASzp9bXvJKJ319nyE4qZsrePSjy2j
         b06D7Fgh1MuNFOX4DqtZ6v14VonrUoHRu5TgQVXSQSpDslmN2TNRjUO/wEgBsVyMGiH4
         /WcCmZrBX8hq4+FoZsm4OByC2jRKxEQxTtvwpm2uB3RfVipx+JdTKBlnfKpPeASVku3o
         gPhXARqetUePnj96pgCS0bvN3C9SwNH1TrLWnvcTKVPUwPA8p4VIBIUAp6NVIFTi28Og
         up2R+zL2ArqZIQvvEMTLMTE52gj9Ru7I4itwl1uVg0GGOVho2LfHLqKl8uvCMDWLOOAu
         vOaA==
X-Gm-Message-State: AB4q+uHL6gkphgbcXli4c1kk0mZWC+bICO0xrW+G0JXwzb+2kNqrZQnu
	g9lvMUPMEAa2ycmFtA9ts7g0BBXrfHkoXjgbxx+5T1/U0l7JbSj5n8UT
X-Gm-Gg: AZFdTZfbZKIlDjG15PRHG5fucyB3mEmtq/4oRwAI/r1QZzvHp/jdkCv/pZblrtygifm
	Nx9GecwzGOdem9zewCqlvXeiyhvhlrzahSXcMa169rfpEnnDmaviPgjdK0Phq/MHf8/50gI8YBr
	5BOXF2jI7N1mlKKXOX8cJVP47ICbWFvAuD9PhUlBY2Kel4AyCeVemt7mk5MAhXwlB0IoSs9iC1G
	9rQc0hDB4Knh+BOYrZXPgaWYlcB+jZLyjCDyw2frnreYVy2BCcdFMQxaGQVolUed2CgfSIlfKuC
	dnny7eSBXd1cvQ+jTVNgXgigGyOSUA/jsA1tN9LDodgq9X5dXNJBtXIoICR3uUQ9JijAWrbXmX+
	Zpcnj4c2V9gOHBK5ylof3CsI51lAMiLIm8vN2+5zTUzQLoitep4muF4vJcjmvPl/HfYI42KX2Fc
	HA5pJrnpm11VgMDEolYXcdBXyqbKtiRZCQBCshnsD+SyBCi9sRcQFCvsU1KJIXuGY3CnuoSGH4z
	R6hHygR7nCaU4fz7HY3rRHeePFeN4DfEUP9Z1AOHaLR/JpnW5ZqZQ+srn0U4zkyHVkDJmAoSfkU
	L8EPbnMsnFqZM1cDcwfgPPLP/v0ONGBDabF70NWphlxV5xWsyiRwMX/E7IlS2LgUnhtQqixHsfN
	WWV+1WL8b/k/8x3jImMuxp30TAZgRFqhtilCk0Gr0AfhCXuEdBdb3u3ajGCqWDYgZAw==
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr7783248a91.65.1798548610463;
        Tue, 29 Dec 2026 04:50:10 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm54476201a91.0.2026.12.29.04.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:50:10 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next 0/4] wifi: rtw88: Report short GI, LDPC and STBC of received frames
Date: Tue, 29 Dec 2026 20:49:14 +0800
Message-ID: <20261229124921.699650-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The chips supported by rtw88 can report the guard interval, the coding
and STBC of the frames. Report them to mac80211.

The rx_enc_flags flag is necessary since RTL8814A does not seem to have
that feature.

It is assumed for all chips, the timestamp of all the packets of the
AMPDU is the same. This is used for matching the status, since only
the first frame reports the status.

Tested with RTL8812AU and RTL8723BS. The other chips are compile tested
only.

Ho Jie Feng (4):
  wifi: rtw88: Report short GI, LDPC and STBC of the received frames
  wifi: rtw88: 88xxa: Report short GI, LDPC and STBC
  wifi: rtw88: 8723x: Report short GI, LDPC and STBC
  wifi: rtw88: 8821c/8822b/8822c: Report LDPC and STBC

 drivers/net/wireless/realtek/rtw88/main.c     |  6 +++
 drivers/net/wireless/realtek/rtw88/main.h     | 11 ++++++
 drivers/net/wireless/realtek/rtw88/rtw8703b.c |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8723b.c |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8723d.c |  3 ++
 drivers/net/wireless/realtek/rtw88/rtw8723d.h |  4 ++
 drivers/net/wireless/realtek/rtw88/rtw8812a.c |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8821a.c |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8821c.c |  3 ++
 drivers/net/wireless/realtek/rtw88/rtw8821c.h |  4 ++
 drivers/net/wireless/realtek/rtw88/rtw8822b.c |  3 ++
 drivers/net/wireless/realtek/rtw88/rtw8822b.h |  4 ++
 drivers/net/wireless/realtek/rtw88/rtw8822c.c |  3 ++
 drivers/net/wireless/realtek/rtw88/rtw8822c.h |  4 ++
 drivers/net/wireless/realtek/rtw88/rx.c       | 39 +++++++++++++++++++
 drivers/net/wireless/realtek/rtw88/rx.h       |  4 ++
 16 files changed, 92 insertions(+)


base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.98.0

