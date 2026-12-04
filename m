Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370590;
	b=MOSxBas6Kdj94OcXDAg1WvnBJZJqLHSTeNBYTUVijvogSpMXjHykmI9ksw+dzFK7gUw/
	 mmF8xvlEeBhZ2tR21x6fZxKEVMPwt6vnyz+PMIlUjkNbWD3Mso0H77iMV3UDne8Dt0npE
	 DMaeHuEvas2GAQw2L5tM9k0i2WBAOphGnGfWimAjvovLeCZNVh7TOBq1YuNElWK149SFT
	 KCioDhuQXpLu9TBaV9lpeh0jI+yuTVxDentdBUbDIKSMYlBayjMdibDTc5XDl4DQcB1c+
	 GxqvRBZOZnxN5gAkxeAm+TuX+h5ksyaE3j0CmPnTLwJvmsh6KFyEwKA4ZILDwG/uQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pzIqGyJmHaE2ZYHEuNoXvmkorkhhHORbK+3D2KWjhUE=;
	b=IHmuGyVsBMwiA98Ffh27XAYgjtddN2N6UqRa3l1pOcjsSUJW+3yC3c8QJWzjkdGsoXLd
	 U+NDt4fpeA22p3oRO0p8/j1+wJW3rEgc0OpcVYF3gkIZFFf85XhVVQaTb8CHNRRclJhyi
	 6PnuGjlD1GtRaQh8nfGPgwl9aCLjWXUVXEEeWxQaOD1FH9XA5E+XH4LP8SiweJky7vfEy
	 4d4sqqgLzper3rzg44oEeF6tMK3/KGQHZkENzrl4oNSgGaacjHPuyh46BdftzXt1BtDq/
	 vMrJW178jlTeN2qNI2E9RsDSV0BtDbTkHOCxsMcRKdD1s0EGL3JoagazpXE7QKCQbAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQJqiK6x;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B907606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 07:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B907606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQJqiK6x
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0481b35c9so5022415ad.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 23:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370589; x=1796975389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pzIqGyJmHaE2ZYHEuNoXvmkorkhhHORbK+3D2KWjhUE=;
        b=GQJqiK6x+6WoRlLklzKcHeCflYxdHp9qoyxVzWZpS9YtBK5g7xRu0bv/51ueAa+xdz
         wfbJ8Ndgyoa2O9RO3REj5lNKIds0dGXLxeCG1EkoPBbCc8OsmNmbd7hdjnii6ID0GDBw
         0iGu/0oIHEIo5byPIPhLVCyUZL3OcEADEbq8lJkl63kboA2HLPmVl5e8JtahNN85q408
         9xajgjrEMstIMh/IszZ5I/WsK+CrQKQUSpqwhxTIuGHb+i9g5l1iIHNe9JeUsAGFwSyn
         Tv4qGkFAfL+Ob7qy6AQ/QSKURFceyppUSLIc1/JV3IgajgS9RyTDGRhy/I86YBGmjFvC
         QfwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370589; x=1796975389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzIqGyJmHaE2ZYHEuNoXvmkorkhhHORbK+3D2KWjhUE=;
        b=v34L/1XviGxfXx2F2Ua1gMMH9VZNhOf1KMKZ7pi5GCgb7ivbELBVRuIM/TfPpfFi0B
         BG1DTdwbIX6fROYGR0p982HohPy9f9K2Zkpnv31mxYyKetWYXL+BXa0Jg8b+1bw/3i9G
         Bs0+ik/PjsOQubUiGlklhihzzpioGXTIxB51Og7ex7ohqB6fVDBENPQKDlQhUPITSGHr
         jB+wC1af/z1sbilIgqb/MzFC3R8cqSsbiAOCP97VBS14wyLabXOJQVzn6E3ue9jGf6nl
         EEQxB/wpwtXMj5QLaCSx9N+dFFtvCEqXLr6U4N83oByvGZUdqq5GjmyMY50aO9QgExvM
         WYHQ==
X-Gm-Message-State: APuU4Z/uSZa9yEJombN5zovv/u0y7L4rVFk/AMidas3VtIpAl1FTfP5e
	CZB6E5+XH2DDUHZ3vQEPARtTkkLCBPmzQj9kGpfHrZ3MuOnCSsWxqoUOKObtzA==
X-Gm-Gg: AZFdTZeTyi/kTMXgv4XO9p8Y2pwMR327xrrNscg3Zf6blxJyrtB2i+uyE9mUVc6dO6H
	h1tssSqIn70WaXKZ59OIUEQUccvyF97T0wARBulvkUvu0Kb6BNhqZnMgaCgPKYCfIzwV57PCCPe
	9T+ten3o7KmaWwaw35Nw3qEy9CYE8+fcFg30Ym7+lbPOJorHJOqd1Wi7vjw7YIQyl3wWqnBV7UK
	x1jmFWK12iMFhl6arkHA8VZkWl/xxAY1i1sMvsKzoLz7C0Ruc+zbbbCgaW+ibFhipQo6CKemsKg
	tVXQdyLdRpJ8/OnCimmSPGsBuajTR3kOE2zeiIEMjpjHnxx8kQvbn6u290lP//klrwf+5bgV+ww
	ZjlqlEO1wctv6Bk7aw6NaLBClnpMS6ouJmxii1agJkmnCzJYLyadyPBI3dkWuDk3cbZ/Pp3X4/m
	d+cTzTSBT4EJmwPWl5Zna9E2xNmzbAu8PjDbEQk4pU0IkSzIGq0dO4hPQAlgvTltZaZLk2TJCJA
	rUCSGjFg6FV2i1sBdpcfhaWZABFjmC6Frxpc7ZruttW3fxmv7OyQbp8asuXiRTkw1zHtF7iHNvN
	YQN2RbcXqFH+HnAGJAhc7LUtpZtzpikUX01kfaaKiRMbCezKpM/WFg==
X-Received: by 2002:a17:902:d2cc:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f1ba12c05dmr10770345ad.35.1796370589521;
        Thu, 03 Dec 2026 23:49:49 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79412ccsm6994345ad.49.2026.12.03.23.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:49:49 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v3 0/4] wifi: rtw89: check lengths and indices reported by the chip
Date: Fri,  4 Dec 2026 15:49:40 +0800
Message-Id: <20261204074944.2942452-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

These patches add checks for two lengths and two indices that the chip
reports. The patches are independent.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on rtw-next.

I used an LLM to help write the harnesses and these patches.

Changes in v3:
- 1/4: bound the pkt_size fallback instead of the end of the copy.
- 3/4: check len in the LPS report handler, as Ping-Ke Shih suggested.

Changes in v2:
- 1/4, 3/4: check the lengths earlier, as Ping-Ke Shih suggested.
  3/4 has a new subject.
- 2/4, 4/4: add Acked-by.

v2: https://lore.kernel.org/linux-wireless/20261202090507.1613331-1-maoyixie.tju@gmail.com/
v1: https://lore.kernel.org/linux-wireless/20261201090138.3652600-1-maoyixie.tju@gmail.com/

Maoyi Xie (4):
  wifi: rtw89: pci: reject oversized RX packets
  wifi: rtw89: pci: validate hardware index of BD ring
  wifi: rtw89: fw: check C2H event length
  wifi: rtw89: phy: check cur_idx of TAS power report

 drivers/net/wireless/realtek/rtw89/fw.c  |  3 +++
 drivers/net/wireless/realtek/rtw89/pci.c | 20 ++++++++++++++++++--
 drivers/net/wireless/realtek/rtw89/phy.c |  6 ++++++
 3 files changed, 27 insertions(+), 2 deletions(-)

-- 
2.34.1

