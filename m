Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967359;
	b=GLDllDwZ0ZAEpnu1OAX6nUcaus+Y4fzTLTvvSuTGbWB/zQQSWW9PaOh/SlneVpnZ1me7
	 YYbZJawtnXWuf4xGgr3Ju23WR2uNNadwr3j7vmZ/1BzWCIMvwOJsik0Bf034p8OPeYOiH
	 kWPKztkC2MKKN6T+zs6bTy5S4gO0kVIX4sp2gMutmlDvWcxwzWvxN5PAOtCEYk+9H/mWU
	 9qPG7+YYoUSiC01gWyzzgLDpHBxPG6/hrD56uv+fxY71czw5+DI84G0J6k7bSn40KfsOY
	 UJHVreAGlaPSDJvgtzcxZW9kjwo+dLoiDKTwkYfHRa8UOL5yjSqe4+jhyMRBALYvR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=;
	b=IS4G9HvBGr/efCn09wOsOXPRDFnuPp8G2hfL0jKlY4sZqZU7ydcl3CHjMJfJZpybL3Qy
	 2l3RC1neVX9xnzA3+Z5AeIUeZHQ+3RJPtGpGI1vR9x6sWZxDODhyXqvwhEnDwWb+qtvFT
	 mwAVV0aPxAZToYYZAHJoHvM2L2kl826t6rz/Bth8vyeNgYJE3uPBgB/j/hsl8ebFCFIe8
	 p43vaDQnzc29PgLwg+vIDQ4v4uhdrW9GWREZ4py/WWoUJ4127EBiBkTsLdj1GhIS79ZpE
	 8VdOGj79zFgueaz8f3Ssp93b3RSGfo3DDOqJFJRGFxH0ZimtDi/zFRPsXriPBNnOaLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MBeHlV9e;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4458606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4458606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MBeHlV9e
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso652146a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967357; x=1798572157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=;
        b=MBeHlV9ekGSH5nZMasWov8tBgOrAPsp9dikN/3S2KSaPLwcO6CnZTdndpWhCcVAS15
         mQqvJB8c5IPIfwhuxCNALctc9Jdy42uTx2oSdYyPwLRqVSjBnz77es5ZwyVDFzoW37rm
         gQP9dvhptx8XpYx/olVpbWYwQ/db7KVdMrDuWFb7fIWGeT35nV9QxRgELPWL2tYUKjfJ
         ZT2hJSnEoVa+5OLdB0f9txjUwZxPkJLZOOtI2CkpqYwWnBpu+5gghNv3Eo21zp49u8bL
         K7bHjcmY6R5dpXCuN6cnncKN7i4i2jK+uB2yW0rIJ4yA7Dwq7rD+w9OA4ek9xZTZuBIY
         x2bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967357; x=1798572157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=;
        b=zDq+iK7sKpLDQEx+Tg3tf5p4Ch3dFgyNgUi1cJnxYzylH34bXicjke0npqJGGXrmNj
         SV79D7ASQWdpzF4BUQZT4w5lSP4aKunOrNvw4jzdmpGXMHphuMQYVmSXIrUcKIyC86Iu
         oKcA6gbTPrTyRm2/HJV/x0JWGM5l4zwAiztnVyqata5TTImEJEKhKT+b7otIcpCeqDii
         /E+hF1SDcmGz9f16HDt1KE4yRTY6Ta9UB5gnv9Nn5gAL8K2bo8M8NTxTyDJ0f1pRmkO0
         T0ID3OR3MKljpBkYJIYTFSX9rtiMLs1nLmS8QIPgHWG4B87L4ORd92oHXYqZ4GjIIuJf
         WN9g==
X-Gm-Message-State: AB4q+uF05t0V0QgdWEjgdEFNrZoNUQ+a/pb6xp/duVlB3K8kkGzGsXeP
	+NECjv5e1U0PaQ9EXw/mR5rLPOr+nG/LTkIJQ/g0AvnouFmesoKAxaQ7ezdzCm94UHPuVl35wtD
	orinL8Q==
X-Gm-Gg: AZFdTZdzehD9oxpAhfpKo7aXSTgyCE6AQtdLv8up3W3VHfF7n2GGH7CnOKrQyGbhMIu
	kinZPWfOBfQaO3eyU5KxlFii8pBCh07LJvWEGuk1bg79HyVsWO9/vb0XWM0W639EEAcUluEWR3C
	3vGBvTPn+pKM3avHJZer2kpLCpkbumye37JFUhDJ/FCj8ClKjPVKYlKRaqniNHKys6nEzPLb5Jz
	dd5oCqu3tYgNQ7jNIGF8WO6AXVW5AuEiCQ77+ZlmGwMaYuT0YAAplVH+V4Ewess/86cH8OGoJ/y
	QKtyYl39lUrxZRLzZ4AaF739FBEeumzefFU5g252jZ0c0KGIevgT97s8pXxj5JrTntH3vDPhHhX
	nQ6C8fKiBhLLrbQ4LEP/LyTn453wdHyAEA0h3d112RhhgdOOLbqLwuqdw2KdN2/Q5s067d7tAZP
	xGw+3QAXF+28K7UVn08uWvGaZpvBdBL7ixVHP64fDbUrzrzsU3eC5DFkY5dKiMeF/+g/aiK5BsN
	rfkc8x39+JKV4064JGX6PJa5Bws8dbjgPYDK+PUfOLJQddEahmA2CgD6qaVOKOesYulHyqT3ZZV
	BTbnUizBxV2C7OGE2hH+3vM5qS2h4iChy7/3ZpK40/d1hOkcmEUt7ksW7pu/GAeqie2DcZ3KQEw
	NCFtS5GhuQw82cdznoXxJT9watr+6/+cM2rlScvanmQDxnCT2/7Ki91ijIbqDtNHkKBkKPic6aQ
	KbkGl9T1GkN2G7NXMQNp/BBySTClgyTOgphJJJmEj08GfBFUZ/4whgslRTnArHsCCLGAstAvwCD
	l3081F64sUT6dLjcyrjv7xAvMtQfGlwPZzQGtLtFcSZkl55na5YW2Oe2oH/qB8D1PW/jihSwEgY
	y4LsNI0qJM9Ym4NlQULwXnyPhAeEY+uy
X-Received: by 2002:a05:6402:2809:b0:6ce:eb7c:8bc with SMTP id 4fb4d7f45d1cf-6d2fef25f68mr1882027a12.13.1797967357175;
        Tue, 22 Dec 2026 11:22:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb3195fsm2894341a12.2.2026.12.22.11.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:36 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 0/3] wifi: mac80211: accept merged TCP segments from drivers
Date: Tue, 22 Dec 2026 20:22:32 +0100
Message-ID: <20261222192235.294999-1-julius@bairaktaris.de>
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

