Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997917;
	b=K28zIxbpKTFpCT43lkgMthGG2evs2HlP1shrfbQaCgu3AIdF0WJ+ByqgQ/S5E6yOEyj9
	 9HRWyjVkeztFCzvqt8ZtIRlXhYVTg5U3cMgSqAFqy5TEyBmB8DEHGvo0GRApWpyyCLq+l
	 cWldsoP/TJYUcLKXPAHEjzx57pBjHnKmj2MdFkZBM44wpvEtFWX+pb7W3gLd3IiLyAGYI
	 HLsJ5JylkzHH57K4chxF+ku1LJzuCLGETRhCBchGoZn8l/aTlJmHedZqrK9tvJOlT9b4l
	 LEOPbZvqTGL1B12ODQ7dhkm3zCssy8CcaHU57v6JHFWSJvI3QxRmeZYboqIe3YUZ2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6lr7Jyky2QnXmqOHVeGoxuOJajSV5mRgywuM2qLEMxc=;
	b=c3Clg+OTWLc/RqtQ/bBmACzbizFr5BfXMX/GemG10t9RCxmv5ESQhDq88yR4p6weFJBI
	 4l2wasS6R3i3CXFbFGPuhrp4LgvYLo8EemzhuBfmQGvn+/b0OBMuXoykbgjydEUsUzrqv
	 liTx+9aE2cVQ083GFVNrkWUtnK/QQrVY+mHL4S6XubirG6L8E3t/CbV4Fyyc1wPCHlGXO
	 t4uomfRBisWL/Z1UYakah3+49AmsTnZQ9CZKiJ86WoW/qV9hkExuc9IecIo7hJbD1i6jS
	 8bRBf6eBbXdMCxcHSzwvPXlrAPG+koSXCZ7vuQCPZU66fMtYmJqjiJrp2g2vVarZJ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBCDUKhg;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA6E606A333
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA6E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBCDUKhg
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so430533eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997916; x=1798602716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6lr7Jyky2QnXmqOHVeGoxuOJajSV5mRgywuM2qLEMxc=;
        b=fBCDUKhgIKDWafOJEiO/fKe3ZATrBIVMihu0aE8HkIcUcmx8Nv7SjPxaYbex0upYFi
         qILhG6+X5CV416xNdFF1yg3xO13gbGIpIxn2EZlzhXVnaTb8UGwM6sJCi/Jsv1YPa11Q
         L0wlRKnYOcCBKwtTAPiHb3BmC958BxW0Zq89fWBOopd7gfOONBmPhMEUkGZt3uzOZTWB
         6lTjHU5VWQtJZDPsq/XBxcNIcQIDyLt+Vt2pE8GL2gLc5Bl7huDou7paZhItDzEG0jN4
         Xmho2AujATgFXogQJMY+NZJfDvkOKNn8y2gQnTwXjsP3TM8Rr4qmc69TiNxfE/2RPR48
         RbiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997916; x=1798602716;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6lr7Jyky2QnXmqOHVeGoxuOJajSV5mRgywuM2qLEMxc=;
        b=ZT/i/CydNmk5tRprDrBDjA3qMVa5GbdqB4rgJuut553gsaNjcBc6AzjHgXZIpcuj89
         e9K/KFvb18r+5HurnvA7ce4aYmidiF6iw4VQjC5aqLcpCzJQvkX4UWS+ChZifJMYcD2h
         iHl7rqwOQ5Mp5aojY4bUrGKc4eGc7PJ23xEwA4R8gtleI2YYTOkF7ek2NITFNnvd60vP
         abBkRoqJmm+8/AVNjy1Wtxj3TWyimhUWBUXlOTK1RQ5Wt88K0gIT7uD81INDDHG0svuR
         5Nq/KvrDSsUuHzQboXJHu+5oiQEZ68xnf2DKwvik92GEwRMPq6WGcYG2A74johW8JgU6
         buWg==
X-Forwarded-Encrypted: i=1; AL+hErFxOKUO3+CE5AR4LZyNDGRxsW/ub4/jfLihesjQWjS/m4FM+Z6iRDM9CloO33ap4Mi5o2yAkesYy5F5S7JobQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjhFGq8XvYklYWdcsPsDKC9Bh5cYT0XApZHtLG9YlNcAzKbr0z
	HpHnqtiaFNoiyMIh0YQn/UgQM9q1n6QCJDwto+C7/pvJSik5OMfMS3Pl
X-Gm-Gg: AZFdTZdVdZOcfFjZSF/41onEkqsozR5WR7409bTn6uIiSYy9iOF/B7y0zqqrPzSlUB1
	DiArfLGWSgcH9N90Iuw77lUzqzMFjpLdUrIUspGr6EQiB0Ab0fSzR+cm/dbCbWcv4Vs2ylOc6TM
	0G9O8ySBgmTirNkyoRkCAGbaVv6TWxrqzHkmvMvKrK8aoZzwr1g3jvQb6cCbAgRJj866YOgD7dk
	7AEQIurNkYNLhSvC9iwMzImoof5EKtLhzQBaAlE5WkGuyC6NIAroPauML7QgAJjRe1LzsNgeVs3
	BuUUPrFktAmY7FDP5vuCuSAU0OE3YH/g2cFUo3bmWLHEUdKqREBum2ZqNdpqkqibVa0/YtOLxQ5
	Dr/DUThTdHM+eDQ47P7SfCjG0yELOrvd/WHm68zDEUOsuCujw3RmDJ8uguqgwbtnT34hT9FWxwZ
	RMjhZxDhcZQzwC5BsiN0HgqqVi7RrmbyKkBvwKUGJ0RURyzulT4EtnhaZh87QJNO2a1MYTJVU6M
	zPpXd1+U0pOig36f2Cp5oWXr11KkOl9uyOcmxdtOTyq1ZZeWbmTwjUSsnBJylnm7TIw3YhtVcMb
	JTLXYEaoTO9NpmaRuhLyi+neN4J99hWB68hRBMFkZ+KQx0xCYcEN0cU=
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr6095424eec.16.1797997915669;
        Tue, 22 Dec 2026 19:51:55 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm38436031eec.10.2026.12.22.19.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:51:55 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Felix Fietkau <nbd@nbd.name>,
	linux-wireless@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless RESEND] wifi: mac80211: restrict AP_VLAN forward-path lookup to owned stations
Date: Tue, 22 Dec 2026 19:51:50 -0800
Message-ID: <20261223035150.375808-1-yyh94306@gmail.com>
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

In ieee80211_netdev_fill_forward_path(), the NL80211_IFTYPE_AP case
already uses sta_info_get() to require exact sdata ownership, whereas
the non-4addr NL80211_IFTYPE_AP_VLAN fallback calls sta_info_get_bss().
That allows an AP_VLAN netdev to resolve a station that belongs to the
parent AP or to another AP_VLAN in the same BSS and install an offloaded
forward path through the wrong virtual interface.

Use sta_info_get() in the NL80211_IFTYPE_AP_VLAN fallback while
preserving the explicit four-address sdata->u.vlan.sta path, matching
the data-TX isolation fix in commit 7f93ca31f7fd ("wifi: mac80211:
prevent AP VLAN tx from other interfaces").

Fixes: d787a3e38f01 ("mac80211: add support for .ndo_fill_forward_path")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
RESEND: Add Felix Fietkau (author of commit d787a3e38f01) to Cc.

 net/mac80211/iface.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 63a371c79..1e0ba8f63 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -1045,7 +1045,7 @@ static int ieee80211_netdev_fill_forward_path(struct net_device_path_ctx *ctx,
 			goto out;
 		if (is_multicast_ether_addr(ctx->daddr))
 			goto out;
-		sta = sta_info_get_bss(sdata, ctx->daddr);
+		sta = sta_info_get(sdata, ctx->daddr);
 		break;
 	case NL80211_IFTYPE_AP:
 		if (is_multicast_ether_addr(ctx->daddr))
-- 
2.43.0

