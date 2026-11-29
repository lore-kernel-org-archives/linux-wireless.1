Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795941886;
	b=5VYg8gWS+mlgsdzZ1vHMxUBsv/kN05tzODinbriUs2zs7NA4gXCZeqgeaz8N8BRTYTVe
	 dZweNu2KoKYJT+/J7aGN+XOnkfYHtTFC41QsHGImOtlwVXlleK6KB5cxdqrNJ5KqTguDR
	 Bt23E55IS3llz/cpmWvjC25AKUCfrwMFeIwexU+s9Zu2oLFX+6duujj7oaPHt89EEkQWl
	 emEPBcHJRAnMZmTl0wLkRZMyKKweUhO6ZhwyRtUHy6esxiB9vOoo5QjFgleZvPyBB+qsO
	 bsa5UJxGk1OSNsPru8pNNRJqz5p1sZHWtuLurg3tjSgarXVTcshQSRCfHC19e9oO/Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795941886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d9wWcCpYqnymCv1S2BWOE3BY2LuahlR02plryspH4MA=;
	b=zpAkOprdCGb1d1SFwU3DGhSl5kWQ9TcHshfpMoTT+qUEKK28+9mdr42VDJJ7Dp2M4t+f
	 II2aKpmhKPXnsUxIwOjYrJcbjI5CzB5GcqqrPkuMynZ3gcFI7Kwma/5VG3gikA6YHbY0W
	 07J+6+PJtE9Ghf+e1zXUlNbSMnSkK2YzUOSSjBiYePSs4WI/7Gh8GskkIs91jw3DraRvx
	 ac0RFjA89Okf7Zexbz3s7SD7J/vTMeQjo3rLVFwfX8D6Eo6dd1p1Egty4O1is1kw6oaNl
	 RYyN5atHp0EZG4LCLsvu+D4HcVfegZXT1Y9BLmprObWSG32ALhDmkGcF35tHLdT9t/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQe8rYil;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEAF5606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 08:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEAF5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQe8rYil
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e47347279so5720960f8f.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 00:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795941884; x=1796546684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9wWcCpYqnymCv1S2BWOE3BY2LuahlR02plryspH4MA=;
        b=SQe8rYil2JAgxJhBs3vMMsKRCbQqGurSdDqQc4cMnMRJVSUDj3215QQEZ8UfwoOj+N
         34QcGI07wXnM9Tr0w8OJ78KU87AQqrjp0fRSsxv3vMntytH8oFrKxr1th0YLyr+hHkjV
         3WUQxoAm92e9UjSWiglG8MNxojYf1WxyOhw6APg0xYi8+Xv0O0LjYTq48ehxIhvdbxpV
         MJZoxSgfuN7Kf/pugfdtyxAtW0IBcOcdhZu32OyYPl3r65B6l5wDiG0ybN+E8JpI/opX
         /+Vy9yb49mvofURnsNwFZaXc+Ol7IT5ngRvK03uR3+6MIkjg0o6XDYecbCL0SlFo3qHB
         5H0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795941884; x=1796546684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9wWcCpYqnymCv1S2BWOE3BY2LuahlR02plryspH4MA=;
        b=wbkWJSf6To7evJx2EeX1Gvvx5ZBBdQ3Lg/jTrZLGiRP573e8jm8HeeEiP+XDmqf6Ld
         cwPCzVy9bjKuR2xM9tbaOylBV8H2voLem0kAm17ugQ90HoEqvlDBCCFsORt2GY1dVT/6
         fQLZx5hHYjyAct1eZpjqzjaspI6T8clx1ETur/Z2AslnHcWm4GtlARvr6a9yYETSGzn4
         LZHBKjzqxJZHFwTLuqo23vqoTzTt3nS93MvKqv3ThCT+ac0rPxRcqoIbWZ67nfzqxYfY
         X4Fl/ZXBJ1YrnCWfOg7SQthcLiIzSN0xqraF8JT5Iod7IXkPzNWSFtoPSCBbfITfxg/W
         2aAQ==
X-Gm-Message-State: APuU4Z+B056bHImBuCJOlrYJW+Xkg0RzMXQNq/bYCBR3r2acYObf1x83
	eWqdaAfV4zG9/iHkUzhbUK7F9Jkd4FPJROvfkCLgzJKSxAnmUpoDiys+rIzi4n5A
X-Gm-Gg: AZFdTZdk8SbMUXU845trfv2e1rysk9dBMIJEHX72P6fw2pFmiQG6b8y2Ownrt9HsYN1
	udYIzop5Ta/TgM80BCBTycFg0nmywSGy5gRszvf00CkccQMLA91Jf+ifDBnVfUfCe8zdxSVO0se
	D8AcSrGUAsB0NKoH9uWydUhNhLrXgbNNZ1ihE7zrkfNKjLY5nEVHXCjxiwGWZ1VHuNwW/XkA+Dv
	1a5+T/28aW2Vxk7DUpABE0eK7eo/ua02ASQBrJKwoUc3/FRAgaH1IcyrpdK6djp5T3LhrnoJctI
	QuAKBNOfZju8u6StiAtyc1j0zzcmKdegQXWBHbkJEakFujN2AtDg1u4xKgAnLrUmLYCduXS8k1w
	SKdK7cQCUB3ZctqtjEL+LymnuLgT88cESDgxeG6cFF4249nCsy9ZXiv/PMPHWpFYRVyrvSexF0b
	ICLS3qq906sCafIsIOuGXmb4hY+e+KnLZflKdpxSgKKRjFvJAH75Gm/sJPJYsDKYlljiT8xyZLk
	DTGJsIMmeVkKfxi5XUUpkSTJmt3dvrwTimahz0TA2MIUNPd+mIQRZFxqg2eGcMb1suaQBjJJap5
	IQ98z6rKtCCzSUTUNxYXIvCFUjny3MT5hY5TekjlZX4yDzRK0mKQsfg3z5wmdLZ70u7b9hpu6lV
	kUUlpJRyFsCNiE7oi/EZRSkSim98AEyaUPksUJDXRvAkrArupZ38MwwWdnIHogm1Ka+s444ErtM
	eiB6cFf4XJEZ1dfiNL1dQEjqx1zJyOh3s8TFo0ZJ2Q1FrTd9kMPMSD
X-Received: by 2002:a05:600c:4f4e:b0:4bb:6c71:b268 with SMTP id 5b1f17b1804b1-4bb8882672fmr620327265e9.6.1795941884137;
        Sun, 29 Nov 2026 00:44:44 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm58873195f8f.52.2026.11.29.00.44.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:44:43 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtw89: fix 6 GHz peer rate lookup
Date: Sun, 29 Nov 2026 09:44:40 +0100
Message-ID: <20261129084440.57834-1-pepe.schlehofer@gmail.com>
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
Content-Transfer-Encoding: 8bit

supp_rates[] is indexed by enum nl80211_band, not enum rtw89_band.
On 6 GHz, RTW89_BAND_6G is 2 (60 GHz in nl80211), so the lookup in
rtw89_core_get_data_rate() reads the 60 GHz entry instead of the 6 GHz
one.

Convert the band before indexing supp_rates[].

Fixes: e5307c9cd7ee ("wifi: rtw89: set data lowest rate according to AP supported rate")
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested on an RTL8922AU as a 6 GHz AP with a phone as the client. The
phone supports 6 Mbps, so the chosen rate does not change with it.

 drivers/net/wireless/realtek/rtw89/core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index 3a80ac8dbbd..38f5ec19257 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -1144,6 +1144,7 @@ static u16 rtw89_core_get_data_rate(struct rtw89_dev *rtwdev,
 	enum rtw89_chanctx_idx idx = rtwvif_link->chanctx_idx;
 	const struct rtw89_chan *chan = rtw89_chan_get(rtwdev, idx);
 	struct ieee80211_link_sta *link_sta;
+	enum nl80211_band band;
 	u16 lowest_rate;
 	u16 rate;
 
@@ -1163,12 +1164,13 @@ static u16 rtw89_core_get_data_rate(struct rtw89_dev *rtwdev,
 	rcu_read_lock();
 
 	link_sta = rtw89_sta_rcu_dereference_link(rtwsta_link, false);
-	if (!link_sta->supp_rates[chan->band_type]) {
+	band = rtw89_hw_to_nl80211_band(chan->band_type);
+	if (!link_sta->supp_rates[band]) {
 		rate = lowest_rate;
 		goto out;
 	}
 
-	rate = __ffs(link_sta->supp_rates[chan->band_type]) + lowest_rate;
+	rate = __ffs(link_sta->supp_rates[band]) + lowest_rate;
 
 out:
 	rcu_read_unlock();
-- 
2.54.0 (Apple Git-157)

