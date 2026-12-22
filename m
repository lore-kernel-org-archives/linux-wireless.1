Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901815;
	b=Nt8138j9MYxUbtIZQmUP0iaRLIel5L2NERbOmdHB3K5aui3VHAmmc7emuKB4/UIgpVV/
	 X/kJ2ndCuIttUhlefagYeqp50ZSUCY3jmCBZzA6eQru6MlpIz2w+FmvKY/BbkeOCv8kOQ
	 hL/K3vt7d4uvTbtnozoYa1LkTwmhBcEOmnXiDx321UJ5fdjQBe53CV2ww+Gf/sgT3KyNt
	 BtJVAVYV2Kjjkkfh+DX6YCeBOjBbqnfmT3KVxwt0jpXM2QTr9IXvSYGBaBLK7Zef9GsU+
	 UwSIxCfva36U9dcdQpSUzj/rh1MXdaJB01gfQAZJZ69vXKxDNl0T6SkeHra15wUQQ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fufxlBwWahcIOtfvbRHP0TIPaDspSwZsKNUi9l26Wow=;
	b=nlCLgzENUqAhq1HD6sj33/E8iessiHLWHL7CuVA3Mxkee5689git8el9emhEcsQczEKS
	 MYLqqrn4e9J7ptKVcyJH3Q/GGcK78USxihvlSUtfmlj9Nd5NUUzwbr0/O6pQ0FDK3Clmo
	 jqHQMVGBxWhArwqWQTMxfJRrwsgKU+LabJf2MJihgUbmkYWOV4Ah7eiAtLtT/gsRonQ8h
	 iXJOy8Xk5SBCp9p+9n3Tv/V8I3RMutKgsrZGFeB1WAsLkBl5991d+QMVwVifFMi8YKrQ7
	 YItBAsgKqG+7TnyiePZsYDCvgcnvMY5fmLgcOF5V0Li0vjmspdcqFgDIfyrU0dFiSuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CacGc0Ut;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52116606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 01:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52116606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CacGc0Ut
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf160dso268248c88.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 17:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797901813; x=1798506613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fufxlBwWahcIOtfvbRHP0TIPaDspSwZsKNUi9l26Wow=;
        b=CacGc0Ut7wpsGK55niTWtx88EYTdLKcWKlxOKp7UguGYMYKSAPr2ivaK6R8wE8DXt1
         FMMnmnDBtWJbWxyCda1HWFhKEhHZY/fj/kLceHsenrIXKOpCEskIfNBOZur7xf5GTEi8
         /DT6Es0HvuMy2z+CH5OtwbV7dOnJA/KYhUUFWgATt8zonlTlRjxQLPIzeh/zPyx0JMSi
         hsK+U7dhaFbsYIw2iSdQLpW4BReypDCpL9GJjMsoQ23K6ExNrSEs3pL5Eu+QRUPQN/tO
         kXd0/YtRxm2/AVvGIhOrM46tMmxq5Wf0JN6AnoBpLL7gEuxdtV+k9Bu8LB2XDI7da5hK
         7xjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901813; x=1798506613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fufxlBwWahcIOtfvbRHP0TIPaDspSwZsKNUi9l26Wow=;
        b=bAU12XwLcSY6apbZmkO3a/9uNONlfovqcjcbEjBkbG/EwKD7cl+eqmKYyZxi7i1GjM
         SoTUsQ0/M0dxQ24k50KsjrigHM9uzknZNzh8IUtfJvRk0uAPhsieOvuYv83+9uOB3dUq
         cG3/m706xgessJrU6XPwdUVTahGoZ+rr7YwIKfM8PK0andx2ke8+mEttoSZXWzbGOn96
         jFf6Z6zN+quL8hYYfr6zcIT8hgAudksCb0o8o0LuyKkH/E8IkzEAD2GSPGNgbeMLjh/R
         lP8hIR0UuEzSZBNb+NF33LLN3B4yEY4cExj0JuOnqYmCd93Wzf3JzidJmU2c7DJKDtcT
         cpHA==
X-Gm-Message-State: AB4q+uEhULbl8jrtPTHN2BoLOlLTGRIuWUcVUExKEMR/hdj7uBJkPSlL
	dkpUEQ2plBfAg04oCZ/tVN7eQ/zzhL6KqWWjC6fPdupFhkaz0vYCwBNuhGmecm5C9g==
X-Gm-Gg: AZFdTZfyR/krdzeEv25m+A3P5hQgWJmZvw7CTuxaA4B9YU30RfTQzI5N7SZVt5sJoP5
	QkowDj9nsNsBzSqrUeRRKsr4B/TRByL4clkeyZEwZOo86vrzEuaRd7SvJYVJ0dIClmacicNkAZP
	+NFZ7tpmIpUvhh2OHDKExeM8HAHBcidUtU6pXyNNCIljdZ21KjJNMsWIUP1JR6AN72hmYeYFElN
	+TioiugobFHNvlWhlcJgmUReNnNuYg5a2GYHXQbycYxg8nuMK2EemJacqML5PMi2BB/L9yW5+iS
	G/ct4ehu1vjOqbDCNsFzpGVG1Xk0r90YIyCklDuCji5+09dzz+OKk07wY95KRtzabDoE4abCHad
	aYZFSUvNvV+0e+yVj3cs5yTNbuMs+y3wWO2H8aD/AcLODKFEIMzm9JcBmg1C0ixs4980y41glp4
	BJArUiRFdqgPJZovxU1R5wqwPTDslT4gQG9KLFhVSS40GUit/ICzBF7/6R5U+iGSVOA96gpsASU
	ri5Rg0UF3jrEK60Ry3u8mekSqljVY1tx9MSFogqw6tU/DPgE/14KHBHxVAPg8Qtcw9EsqschLv0
	JsnvbBr7LU05wFqrWamZBFlJyQnaQgfdhjldMMOj4tllYbTg651zU9KjnKVxuYctEIQuFpZEXxQ
	+N9pRUwpVQgM=
X-Received: by 2002:a05:701a:cc9a:10b0:1b7:7b8d:ad4e with SMTP id a92af1059eb24-1c9b6d54ae4mr400810c88.15.1797901813186;
        Mon, 21 Dec 2026 17:10:13 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm30424364c88.10.2026.12.21.17.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:10:12 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	co+8d67dfe36ed9d0bf@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: cfg80211: don't reuse the A-MSDU skb past the 16-bit header offsets
Date: Mon, 21 Dec 2026 18:10:11 -0700
Message-ID: <20261222011011.2175724-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

ieee80211_amsdu_to_8023s() hands the last A-MSDU subframe back as the
receive skb itself, pulling skb->data past every preceding subframe
instead of copying.  Those subframes stay in the headroom and nothing
bounds the cumulative offset, so the skb_reset_network_header() that
follows stores skb->data - skb->head into a __u16 that can no longer
hold it.  Two leading subframes of 14 + 32706 bytes accumulate 65440
bytes of headroom, which with the receive skb's own headroom puts
skb->data 65540 bytes past skb->head and leaves network_header and
mac_header at 4.

__netif_receive_skb_core() rejects such an skb, but AP bridging in
ieee80211_deliver_skb() forwards it with dev_queue_xmit() after
re-running both skb_reset_*_header(), and that leg has no equivalent
check.  An AF_PACKET SOCK_RAW tap on the AP netdev then pushes
skb->data - skb_mac_header(skb), 65536 instead of 0, and reads 65536
bytes of skb headroom the packet path never wrote - stale heap
contents, including kernel pointers:

  protocol 0001 is buggy, dev wlan0
    [big]     len=114   proto=0001
    [big/RAW] len=65650 proto=0001
      0000: 80 88 ff ff 0f 00 00 00 c8 00 bc 02 00 00 00 00
      0020: 00 00 00 00 40 c0 24 22 80 88 ff ff 00 00 00 00
      KERNEL POINTER at window offset 36: 0xffff88802224c040

Only reuse the skb while the pull keeps skb->data within
SKB_MAX_RX_HEADROOM of skb->head, and fall back to the existing copy
path otherwise.  Bounding it here also covers the open-coded forward in
ieee80211_rx_8023(), and restores local delivery of these subframes,
which __netif_receive_skb_core() drops today.

Cc: stable@vger.kernel.org
Fixes: 230fd28a9154 ("cfg80211: add support for non-linear skbs in ieee80211_amsdu_to_8023s")
Reported-by: co+8d67dfe36ed9d0bf@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/wireless/util.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/wireless/util.c b/net/wireless/util.c
index 0a0823d1d517..13a5c110362f 100644
--- a/net/wireless/util.c
+++ b/net/wireless/util.c
@@ -1016,7 +1016,8 @@ void ieee80211_amsdu_to_8023s(struct sk_buff *skb, struct sk_buff_head *list,
 		}
 
 		/* reuse skb for the last subframe */
-		if (!skb_is_nonlinear(skb) && !reuse_frag && last) {
+		if (!skb_is_nonlinear(skb) && !reuse_frag && last &&
+		    skb_headroom(skb) + offset <= SKB_MAX_RX_HEADROOM) {
 			skb_pull(skb, offset);
 			frame = skb;
 			reuse_skb = true;
-- 
2.43.0

