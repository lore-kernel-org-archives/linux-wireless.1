Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008373;
	b=GtSU5SZjQW1KTiJFh5Vr7C9jB7av9zukPeAYWs72uGKQucsK8OzXZcw+/p8ZPsOiZ+Om
	 j6MJtAkeg40n5cIAphE2MjBrRO9LQGv9aYyFP1+ZqMgE3+EuA3Y0LSi9Fo7pt25gGVZYD
	 p4McKPB4ekB2uMfr3yszd6eGc+fSo15+aWMzt08qCKLacAif13wUKqU/SFFl1XfnYandF
	 2MDh6Dx3nqlGNncV8m7PPc23YFXlYNVfug8G0BEnpfIUsFcMhDjQQH3il1oE0PlBdEQR3
	 BSMVYEm7Esec0EEjfGW7a8pL27u++fwUFRSJAFtiwPvFwiqfk/J/xrFtU+WDA6qmwfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jgqYPGGt2ceXyzF55nKpxbirrHcJA3SD4l7Xt2voUuU=;
	b=Q0YK7qjfPOg/2dC82dOuVC8P6uDQ2r+rsMt7CAR3dXzSaJX5uI/ooHen36mDav+G7u3y
	 04/V8uOSemumeLLCyFmiC1xfMjJIkN44D9TjJGFTgm2SxIqgcgoYwl2AWfXMo2+UNGRHz
	 GhWjd4b/p/QUjlGg4HIckLHoHrdCMAEaIR0166XBqM2bRuGbsaOm7spo3LCkHL08/K4d6
	 7iiwy5YNEy/ec7241sZUQX2NwEY9NYRzveUKOh6PVuQWTMF5L1kEvDq5kFsVHCm9lnBCi
	 McSiqU3KQUeL/RAWogQlZDikPS+O7W056vE0Pm+pahXAPc6BdGaY4UxWGh7GYWIcjiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YUuLUQXe;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFBC606A680
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDFBC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YUuLUQXe
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56b64846dbso290864166b.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008371; x=1798613171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jgqYPGGt2ceXyzF55nKpxbirrHcJA3SD4l7Xt2voUuU=;
        b=YUuLUQXe31tJqj/86yq3P7IFwAKNGKhBQx/UQfVKijJY0ZSDeYzz7XDsqC/Bogvi9e
         Zbm++TATJsskHM0um+FyQ20ctNdhnYPb7pr9Jz+h2Gc4rK9opiNybbTR9nBKOXkK0IGk
         WQjLSv0H+YI2EVz5MO3480zVc3udVj77pokXCDojjZmJeOCinza9Jlritf8973IDZstJ
         zyER4Cqg4cox6BJ8RiSeqMS8Mldjr1wVz48g93ij+uAKt5jqw2120fgkSohgbx5a8W/7
         sNHnSjal72vDpIg/UmRbIgt6c38iKmtD0qEFz2bOvYJrLS5V9WkM5BYojcvgGtyWbJNS
         fHfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008371; x=1798613171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jgqYPGGt2ceXyzF55nKpxbirrHcJA3SD4l7Xt2voUuU=;
        b=lserRiWXyTJH0KyOcszOxPw/9UmAfWgPi22NS+oK7aofsMtEDh9ermL34VVlDKL728
         J9IaOel6rYOl+A055NHHEdhtgBzukUvSSeuOUIprbc30aq20CYQW2HnQfn9w06UeJ0DF
         IIdYZ4cZ+MaKvQOplLZ36TSy//G/urTo1Ll67w9c1KbIqTl4gmXaXtMCnTUxnHZVx7Lc
         ZOwmFhb3TUp4rR6JSH9w7C+t/9qijYYJqufvFUvoymczpzB/ybBJShFbYE73BmByRSLu
         XwimSR6KVNjqPFYiwc0CEKrVp94opU0Gg724Q3IgnRDduihtFksWEUyaUSUiUmkO6b1z
         hjnw==
X-Gm-Message-State: AB4q+uFMDzxuAGvD55fi1K3JWW2e88YOuSOgHU7GdcxvkugXqQhaBsbn
	zfBAAi3vzVGHotEIeIkAiOdNAWnwOXb62WVZMKa4agrAss/eL1Vx1AMOGLyiVWp67A==
X-Gm-Gg: AZFdTZcmSiCuwrBuWFhSGx67W6S5BZ+/l/rOAwkqkkNIgn4VwzL4zloGSo0o4W3eNJ1
	xQnTmsyxKN4AdRJwcPf0KYXtwskEh7FEkEZqK0cA/aGIB/+DzSREsxiWo4RZHpfLEHJQtAVNFmx
	mUM65UFqUgDRyvmGC8I+WrCAbnpqUDhXPRB505Tw9hdZs2vH80l6jhRk2uTQcJsKNEuZyY6bah2
	UPZ9ujvAFx5DCRkmEcYpdD+4nGnb5Z4q0J6l0dgHu/GVWkaOxgWPul5/Kg/g1oT+/WFBg7A0YS5
	jZecSYfPayRQDyCmK5TZ+eW5O/oK30sPwRYiz2rGDYX+cP3qea3kJsKksWQbDY3sC21/DbviDYs
	ORkVA8THmoXXkkrI2ND+uyAmbjoR4luZ+k8LPoGnXGNs1Gh+tyQADFIteFFOjIoRFY3T5oKInWn
	f6yo7yzO1/l05n608+wn/xNuw+9K6MjkKRC748Kt/OJc3YKS8GZwnhf2yvBhxptxLhIzQ4uuKf+
	T3hm2aRou/EFauQ3uwYc0kYzUelj8jcUlhNz9lDU42TMuNqU02Gji2zJY4M/9bHD+6NWdE7R1sh
	TML1Kz/LGddcUgUFVk7CTmJnccSOZ1JP/rBHT08GEqxS5ra3IpX901TIzqTSz9qADA9ruo1ht+I
	vEY57lN9ELbEyEpc7Kjdj3LxFinufYcQe3K2FWdAAJPckWrQw0eQ2c9CrnI5XF4SmRQBsbebS08
	9BsF3e0EZYcSOd6pSfcx/f0KY3Ho+seEh4squ7T79SaUBmnHwxbMIxVgaqmRldnhQP7URKre2lP
	Ryu88wIkEnUOT2rxUTP+DrCYS2pw4mOTzWxHeVi99cQlJQN//HBqF/QwihNcLFJMPcHHcb9ALsZ
	JMzAEjkiT35+03qbHFjf7oHqV2HPZ5k2Wg==
X-Received: by 2002:a17:907:b41a:b0:c59:f610:994 with SMTP id a640c23a62f3a-c59f61010aamr181531466b.0.1798008371204;
        Tue, 22 Dec 2026 22:46:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm303738766b.83.2026.12.22.22.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Alexander Wetzel <alexander@wetzel-home.de>
Subject: [PATCH wireless-next 2/4] wifi: mac80211: offer a group key to the driver after one used in software
Date: Wed, 23 Dec 2026 07:46:06 +0100
Message-ID: <54cc73243c4f66bc093e9bc0cdaa76135ff2dcba.1798007919.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007919.git.julius@bairaktaris.de>
References: <cover.1798007919.git.julius@bairaktaris.de>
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

The driver may leave a key to software, for example when it has no free
slot. From then on it gets no other key with the same key index either:
ieee80211_key_replace() offers the new key only if the old one was in
hardware. The group frames of the interface stay encrypted in software
until the key is removed, however often it is changed.

Before commit 62872a9b9a10 ("mac80211: Fix PTK rekey freezes and clear
text leak") every new key was offered. Do that again for group keys. A
pairwise key would need the aggregation sessions stopped for the change,
so leave these alone.

Fixes: 62872a9b9a10 ("mac80211: Fix PTK rekey freezes and clear text leak")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/key.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mac80211/key.c b/net/mac80211/key.c
index 0c94dbe298b78..56ebaa9d1b2e9 100644
--- a/net/mac80211/key.c
+++ b/net/mac80211/key.c
@@ -605,6 +605,9 @@ static int ieee80211_key_replace(struct ieee80211_sub_if_data *sdata,
 
 			if (new)
 				ret = ieee80211_key_enable_hw_accel(new);
+		} else if (new && !pairwise && !local->wowlan) {
+			/* the driver may take this one */
+			ret = ieee80211_key_enable_hw_accel(new);
 		}
 	} else {
 		if (!local->wowlan) {
-- 
2.53.0

