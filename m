Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919143;
	b=NFPJqNNz9+OiX1Zl9l2EVJ9D6XESUswFUNuT9rrs+pK57RNmisGMm0t0hnKPD1hd2TJy
	 vQ75WobnP4zqmTesCWc2iH+GPcDzwovNn87NMJYOvdj/l2s++Pb3jUDCkP2sE/l/25LMJ
	 LZAH8nIF/FsPlJvOUGUeRfoAR8nFlsJPyn9Uu1qNov5cLispRgN3Qclk9axRMFgNJfoiM
	 WkzYsIlaxbIV1leqjBpRG+vYKbaYak0E3zGRKwlSmlwu49ffQfby85DxmcR+aaiGxr7g4
	 CM4VF1rtYDdUysTE7muMyN8kEBHYxAbxnuzMppmDGIleAaAUMogsr6FXaCpYhsxJ/1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mQ+o0UqNFVr2KUlEdHYwf6BmGc4q9gLVqKW4iAIi9d8=;
	b=LktmkE/81gXNrNx38Pywt04OTgrbRlorsyZFFyOpp649m4Ck9ko87XoYhyqi8cIMk+fZ
	 oqlJmrlZT4J6jC0/kR/Oi8xF5TZLRr0HL9jjFJRRbp6JJhpnyu5yRVwWXcse8PzEVOi0w
	 RCuBtEU43egiPguvaAgrx/7wrI3ELxq0q0Vhtt3AslRvMQzbkaAp9ywkKTvxVSJ7v5PZz
	 fXU3g3qfE+De0bWwXXHxTG8eQcEx5oD9kb0OpD8VhxaWwgSStVkPZNq4s3N7FReXsbWNg
	 ghAtlg7D13VtcCYrCDR4LpBc1ekDVhQMZd0m7amzu4JpuEqzfpDGcYEPFGpFqOFsxGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCV7iau+;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F5D606A32E
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F5D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCV7iau+
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso16665135e9.2
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919141; x=1797523941; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQ+o0UqNFVr2KUlEdHYwf6BmGc4q9gLVqKW4iAIi9d8=;
        b=YCV7iau+PLpRzQl5EUPdbF1/grVMUyapqbZXWS2uexWCsJBEvzJ3W34VJCo3RplZqY
         Wed0frC+fpnlfrIvFs4tOiHIYOiF1xWED9hVYH/DDg2GoHT2JOrA2Co9pIYTJqrnGoqv
         W688ERVagAfdYVhPAjlvlOCUF54fznCR9B1v1xHHjmHF+qgjlLJ7zdpdBM0akJQCBYYJ
         MuYa3tT4bhjO8rCW4+cQAA2U0jIOVuB+4ROxzP9fJ+zJJvLfF3pm0N6mt7p/YQK86GGC
         iCqYm7UxUoSdZ/t5TuGXWOIzZRtxdga3fb2UoFULKtJD1TYWVLCtzur6vWv+NnW7doM9
         1gmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919141; x=1797523941;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQ+o0UqNFVr2KUlEdHYwf6BmGc4q9gLVqKW4iAIi9d8=;
        b=z0x4dcYdf2C4sVdstAUpnaa2wFZ3j9vpaIpgkgeQZAqRzjOn9gA+BGwAoTLXwTfMu0
         1flccR40LgQHWFMTpQSofq7JpHPMXkiMi+sl/pPlWqlO0q0D44Htft6sDsfMdZypFqwv
         d/sJt0wZgj0ZW83oYug4IRCmMOo09IBy8OXaJMrZGHJWwVEH4zfK99igC4iS7hXnXYeH
         /2Kc73K8Zkgp+Tk4Qr2CV00gollNYCnDnOh6+yAqb4kYHfX6i90VVD/OgwVS1fqkV23D
         9f+rwNIvm+9yyM3nlgDbyNQy1eP/dGwjaKKPXo6ibnz3WRvzQ1XGrdc82ZvHwEhWKWaF
         sicQ==
X-Forwarded-Encrypted: i=1; AL+hErHwr8TLvpNblnpjf6jGJI40FAKQ1vq1OJXsHcw4QpxtOcnBt++xnBVtMhYXn/qyhqyfdmSEXiSeWhdHEvd56g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HmOXcVrlpJGlbF6ZIDkrouq+lz0++5flVqOfOgOzzv/gGO1bK
	c1jsEuWi06kHN++rz7FSUFfe+Im9xC1HxffyjqzbP2BfJspuCzFvNOaxfJ3wzgUi
X-Gm-Gg: AZFdTZeaSQEh6LjkhuLJcRIPGwY1d/rry9fW4tBVKLkF+dd22JCZ/7jCpeIgCUSU5h0
	h78yXGBfiRgHCVU4P1uOOokaKqVu7Go0TdoFvo6BiLdwAsmIiVffG0lZOhfgb973DwXYfgOlEUK
	GrcTwWLqb3a5B4H2CRcnTxa/RarYPHXcnCgZN8inx03DS5U+boiZpqBjZMm9E5b9ZldHVeAppYS
	9LxdRX4BSxOxrp2GOb/lxovGBCBRsUgKi/p4u9SxdO7gCChEPQaidN5NK5awmMg1wlSh2V4RVxk
	itVPIk18KjYY1fEi28g3ZR73bELobEPEK6lSK+AK98XL6DW+a5VRP0m02wYG0B+qkIlPbo0zOms
	199BGphkQyLffkZld4qK5fIOr/FYHktQV5UxU9L7XyWSONIvq7WVS93X++yQP+oLC3NtxKVF/cM
	xyQKLtKFkPzLaQ58564v5a3uLNqgJHcgDXuwsrc1S6SNo+eAKcIgL4B22ZLmHh7UeQB+FqUTIhc
	MmTUMO6v1CTTkMMAEuf4hFXnYRcd4DSElaN8z3OwbW/zcysr5RooU3Pzpph9De0Yljycn6R/hL7
	Hgf5kVfy/41M8KUP3ZnUrFvuoIMPWihZ2Vg=
X-Received: by 2002:a05:600c:1d8e:b0:4bb:e402:33b9 with SMTP id 5b1f17b1804b1-4bc0ed41079mr128790585e9.12.1796919141274;
        Thu, 10 Dec 2026 08:12:21 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b7508sm59461645e9.8.2026.12.10.08.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:20 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v5 5/9] wifi: rtl8xxxu: set macid in TX descriptor for 8188e
Date: Thu, 10 Dec 2026 17:12:10 +0100
Message-ID: <20261210161214.3325378-6-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210161214.3325378-1-mehmet.fide@gmail.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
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

From: Georg Müller <georgmueller@gmx.net>

rtl8xxxu_fill_txdesc_v3() does not set the mac id in the TX descriptor,
so the hardware treats all frames as sent to mac id 0. The vendor driver
sets it in txdw1.

Set it, so that the TX report attributes the frames to the right
station and the per mac id rate control works in AP mode.

Signed-off-by: Georg Müller <georgmueller@gmx.net>
[mehmet: no ra_info fallback, ra_info comes from the station of the
 frame now (Ping-Ke)]
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v5: no ra_info fallback for the security CAM index, ra_info comes from
    the station of the frame (Ping-Ke)

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 74b8a81598fd..06848dfbcbce 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -5575,6 +5575,8 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_hdr *hdr,
 
 	seq_number = IEEE80211_SEQ_TO_SN(le16_to_cpu(hdr->seq_ctrl));
 
+	tx_desc->txdw1 |= cpu_to_le32(macid << TXDESC40_MACID_SHIFT);
+
 	if (ieee80211_is_data(hdr->frame_control)) {
 		if (ra) {
 			rate = ra->decision_rate;
-- 
2.56.0

