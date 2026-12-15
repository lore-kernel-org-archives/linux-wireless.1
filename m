Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339356;
	b=WGPdQB60nZPYf2rnhQP8oC1xuejhDUL4YqfWhbsdq4qJUtjD+y9Mc9j9bv0jwnkLcxeH
	 QvMxiCAc57dgqTMU9he1uumGFbSpnNCVfIcbJL8QzWKmI86rp7LIRkexV0UTZs3l/U8Gx
	 kUhph27rhp6zkh+oUREjrrpQeCfCMFojQTrRCY48IEpKBy1RQvqZU+yiMofeIXyx3Qc0/
	 1BIE7wfhD5S+USoTrRvuuoy3ud0T+zNb4ekuaz1dI1/a7qUxL2vwuoldb8NBIwPgYmHl3
	 GCdnAoXj4hnQgTku75qtn2fSw+iuv94a10VYcu57+JkW6ynaj7qFM4hDqtAX3GmmAxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uBXsDp5mOmM71nsFyFyH7cO50ybz5lkdlw9ROwAs4Wc=;
	b=eY4H4bYzt4FUGcD/x1Q1l04HL6fV6NBzrspUK/gfwY25LiCJDLp5yCK83sKqH0yacU9y
	 V0j2EyXz4Kfg2FUc7Ouq8rksZ56LOczdtYT91e05wiHmWqw4pLsH0Ul6mg8CCp4ADEyB7
	 WUEh9ReoAVcysk4m/kOtYki4z0ItBMH0ZUo7vYnA4aJiZChjaZu8A1lR+rYj5H2STzxOa
	 X+HWCnH/gcPAzFJy0UxyQlMFDYlFotN5OI//3JNG2ynn8DQt9Cyys+1lliVBpAHTaTFTq
	 ipJ05BPdw8fJkoPseXinYAlboJZr7vPRvfOLi5Y5oLeRK/71g6ha+E3yDCa+Mlzn41g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnZJsq5q;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43567606A324
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43567606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnZJsq5q
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd81927addso6810235e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339355; x=1797944155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uBXsDp5mOmM71nsFyFyH7cO50ybz5lkdlw9ROwAs4Wc=;
        b=VnZJsq5qRQB4hkmwdbjU5DoAxy3IOCzGYwWS5/K6txsCcM3nqXNySQn08bJAK+7HBM
         gT6SPv7MTOJzovvFORQCZ2qySarptzv4SurSBeNOdWFX6w+jKK4Znhcj6zMhV7LO4xWd
         6lPYDNoJxPhrsob3gwa6MlxpgUvmSRmszIRRzuGgoSJgyX+0DcbCW1Ejfg3oPpk2UdlQ
         rtHVkIb+Ke751cFa9s76XuXC3P2e6skMXw8PH0/4S5av8N1G+3xnFXvbZ+E5H775PVmd
         0hCNjaB0+zCQHgBEIwU75DMfpkfhhUWSmVbx0s2vFU7CmOsQJMlAqiGM/ApIYGlytAt5
         WrQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339355; x=1797944155;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uBXsDp5mOmM71nsFyFyH7cO50ybz5lkdlw9ROwAs4Wc=;
        b=BeQucTF2cnxH9Zn0Q/dp6xTQOHSjAMrDZH3IllgAYgQp97p/S3u+H9MgO8JrcT9Uk3
         KEmoweriQh1JsBuzaGI8BmrZA3zt6hea6/qku4vxTJZOImqm2/GL4VnxsZMadp7rJ7Pa
         +fIxoCcn3JGbAx0KDQu5z4LVbKPNkqnaCzUyNFDKLhfoC0WNCnkVbxfn0drevJhNiUoy
         QoFXDgUJsPbA69hxO80XAawKCaDfamQTx4GEXzQpbX5AbdFS9FJ3iq92m3Xz8GROBzq7
         IDfACW90pU7E8cLlQt7L1521+XvIOU2wj+q0QrlPCZslBn0l+vdhWW2gaBQ17rP7fO6K
         G2BQ==
X-Forwarded-Encrypted: i=1; AL+hErF36cuttiv0WEpwL09K4KM4DI9nJGwevm0EkmS4wJgWBpg18WRHhejJQ3vZbD8KHTzMJfb8EIIuwB13S6Lr/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uE14Xs9N+GaohYCSwEeH7BFgE0KgLcPzHadxXvuf59+ibp7YthX
	Pa4QGZMklolJ8WqkKRv8lLagHROiYwo0mS/ApzafAnFHJl5Qq9cXrPU0
X-Gm-Gg: AZFdTZcCk1zjIXVm5+Ix/Q/3+Zu9Lg9X71WnMaBOxrFz7M4Uu+4WBLpgIGxv23zFhaS
	OYKDRiB+h7Rn8+lyByKLNsXcuZWbXhgZyuoZJz614cV36sBERAj0LHwgircqFs5L+nOFzUiSZCC
	bKvt+i1+l10j9Txv9Q18sWod0AteUBOX+RzgVogIVC+VM6zuEOFdSgAHlGVt2EnzqVqmK7uTNEh
	VQxe/GngPQs09YBd9xMqY6uCColzKbIKPjw+wbRW4RV3rjavnWceI/3Se7eSf2H7+i5EtaabuaS
	FLrxJTF6WnQAHWu5qvUCSBg3f1z8UWMGMFIqvpsYI2GtKW3Gk2PBqGrrbjFVUCJsJfJ1xV9MPyX
	OGIiMgLznF6iosqjv0HSbnEmh1dZQJeHJmRQVDndUGrXCVok5QbSOPSVSos9fewSL1czvLC6VIc
	Gj7ZOmohEaZ7ALjGqdOXABDhg3R17UOUzrPNw85Y9PjFnfDoN9qAybiOqV+5kirdBcFeI5dobn3
	kSPFBfAT73L1Cp2S0Ydt15epPBjy543B0xeZVFe8IZF1O0B9MhgCOKeo1YPwD6SU/wlBG2tiv1x
	ZXSGbR5K7Zw1NDEwc6LOSkb87kByBQWYymsOfQUMwhbzpmVOTLWl0mfJ
X-Received: by 2002:a05:600c:540e:b0:4bc:39f8:eaee with SMTP id 5b1f17b1804b1-4bd8c100c77mr32886315e9.3.1797339354555;
        Tue, 15 Dec 2026 04:55:54 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm80008845e9.11.2026.12.15.04.55.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:55:54 -0800 (PST)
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
Subject: [PATCH rtw-next v6 5/9] wifi: rtl8xxxu: set macid in TX descriptor for 8188e
Date: Tue, 15 Dec 2026 13:55:44 +0100
Message-ID: <20261215125548.2635981-6-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215125548.2635981-1-mehmet.fide@gmail.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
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
Co-developed-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v6: Co-developed-by instead of the note in the message (Ping-Ke)
    
    v5: no ra_info fallback for the security CAM index, ra_info comes from
    the station of the frame (Ping-Ke)

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 069cd2e6e5d6..a7a64823c775 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -5575,6 +5575,8 @@ rtl8xxxu_fill_txdesc_v3(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
 
 	seq_number = IEEE80211_SEQ_TO_SN(le16_to_cpu(hdr->seq_ctrl));
 
+	tx_desc->txdw1 |= cpu_to_le32(macid << TXDESC40_MACID_SHIFT);
+
 	if (ieee80211_is_data(hdr->frame_control)) {
 		if (sta_info) {
 			rate = sta_info->ra_info.decision_rate;
-- 
2.56.0

