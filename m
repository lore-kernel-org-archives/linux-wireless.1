Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479401;
	b=oVpUWx7p2jPeDflbHCPpHjulau/fCPeuq+r/7Y2z1g+HqmYIyLblPr+Trj+6CYxC0uFr
	 KkVyXi1GNhZEiM/3+SZfq/ctcKvA2ef4OOJJDNbVvWpKZ5Zlude1vN/MFsHYCGZuriMZT
	 lxQ/aHmV4xJJvzcfzB27qv9CuL6NEix3tawMuNUSoCPpIjZoOsZeRTqwgy54pBngVvtbC
	 d4sbYMBg/Qa/QRjquHmRTgLAWN+srGz9l3a3KfS+7FUUjXHxbT5WMTTxFW6Y7+5LtFEqQ
	 vP6mQELlh+rNvfwvu7N4lQJFpq87mPV82jIT6lDG53QfEp+FWU47Q5lcOZGkCROFfmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479401;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5zRP/P6RF18HImKdWD+cOXxwHytsx62ZjKrubTSmcKk=;
	b=uFSKRUfUmufrP3O8aTFRwzDXfMCjlShojpU1nQE834KfyfL6pF3SYXY70cTdgoVki1w+
	 pzgWKIPh00iInPwUyhzEcdkYXzgMgtnrgoOaxws3PVSiSk8uAgHqUKEUDR75zUgLV9pd+
	 MDEkYd/TzmKKfy2lXmoUXkx+xZVZELjaIwQN5I4/un7mwIveE4kIQUpqiFCom5YVXia1+
	 jTaRb77cfDmC8t0qRYkA7YTXAp1v7xr8jDLwkWHjomFwg1VUtOQGfuGVEzBhnCSyCd3TS
	 ezTHcyxEl1wEQL6v2VSfYLo0AuJCgVlI/rX+lfIu+4xkdF1D6RSPRQOvP+IsqzOJ89g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=o0VhfoML;
	arc=none smtp.remote-ip=95.215.58.248
Received: from out-248.mta1.migadu.com (out-248.mta1.migadu.com [95.215.58.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BD6606A335
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BD6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=o0VhfoML
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tBbZeOiTwr33rzqJEKcyunmCRE6fBPzTSlot/+PjwD8=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798479398; v=1; x=1799084198;
 b=o0VhfoMLd6OYX/hhNCvPfiTORLgjwEYqDxe9x7RBHw4cjnft3M0CAKUOQk0SpRhFIqke0Mjp
 m2WZ+gy/rsGyPpEcOy6jbde5mOuY8/5alzyPHqYWnr4Kwqsqzx/jP2khi/EYn3FRBRsgGsbFlT3
 uyEvwhoyBmiFDZu6vJPL6WH7P2YnAmcpoVC1ne9POVGiHIj4955kMevjeSDZj+fIyjcq0qwo+is
 Id0tI6m9KQ3MBotvvrW496SNCxZLaN++Drw5eL8iR1YhrG7oDK02uCGWuB1eYeXHh/XtEYC3Bsx
 dibggV5ZhYaHeb0LIUEsqz6LMXfCklTCzXf8s0W2rnsOA==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bd91137c4b3b9f72;
	Mon, 28 Dec 2026 17:36:38 +0000
X-Mizu-Trace-ID: bd91137c4b3b9f72
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Jared Cole <jaredcole@umass.edu>
Cc: jb.tsai@mediatek.com,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-firmware@kernel.org
Subject: Re: [REGRESSION] mt7925e (14c3:0717) Wi-Fi connection failures and slow downloads with linux-firmware 20261224
Date: Mon, 28 Dec 2026 10:36:31 -0700
Message-ID: <20261228173631.9158-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228053625.95448-1-lucid_duck@justthetip.ca>
References: <20261228053625.95448-1-lucid_duck@justthetip.ca>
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

Hi Jared,

If you haven't tried the patch yet, please don't go back to 20261224-1
for it like I said last night. It has new Bluetooth firmware in it too,
and two people have lost Bluetooth with that [1]. Sorry, I should have
caught that before I wrote to you.

Stay on 20261124-1 and add just the two new Wi-Fi files:

  sudo mkdir -p /lib/firmware/updates/mediatek/mt7925
  cd /lib/firmware/updates/mediatek/mt7925
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
  cd ~

Then reboot. Linux looks in that folder first, and your Bluetooth
firmware stays as it is. To go back, run this and reboot:

  sudo rm -r /lib/firmware/updates/mediatek/mt7925

If you've already lost Bluetooth, put 20261124-1 back and power the
computer right off before turning it on again. That got theirs back.

Devin

[1] https://lore.kernel.org/linux-firmware/CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com/
