Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142737;
	b=1Ss7Fa5+r0VcbbSj34pPGMeGXEvJCTsDL4pG87hLJnwCG5ioPdPl7P0eJ0agaaFmiOwB
	 UV6/QrR/6PZF5mGP/fHk/0lelDhwWQz7bZtXd0n1ogs3iAY6oUFKP03RpuCSqdD5C2lze
	 Bnb+W15sc8Ow1MG1V6M6QjkraSQBqMb2AvV+9BRxvGxQySG+lK5Hcp0G8Fm6IPOuvXPyY
	 /ZSZOviX56Lx20ChuWA46ZgYA1A2yST/wE+qP00EulFAFz6yumfYxjIKYdT2iLNL6HPqm
	 uQ4TGlaMgkpWmXjkxrKgc7BZiq4S9McftlPncTjm/LbsVyU2NIy7UErr0udA0EiovcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J+daTtfchiOR9YYSicEW1Ghx6Hz8RztfCt1+2IlPTg8=;
	b=nCjLy+4MgrJYYYfETiNdhMHktrZ6ZVUAAYEapGWnwMxYSEyoQNUGLnsfqamKghrOSURT
	 Kx1jeDjJmUWPmXnXNmAI+ls0zjtZkDC5leJgaDTEIBnMeIX6JzN1rmluPHyjQdHgIZbYR
	 vAS5dGx05BYXGr9WcUtYr09Gk0wM43515DQ6jZMCOLaELRsHpM0DRbTbpXCpgBlxPPsq0
	 UJ7WB+EpRKkcDOLqIaYTxtbKdQDUdpyymNkrO2wo6YRGVKeVAAjX3mgYr14x6QaFp6Wsw
	 YQMaOY/xgJXvSGYTCdWyjGsIIjpB0yIAfqrY1c5XthncEyFxhGJQM0t5/dI5YvPZs0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PwT4UHRY;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0459C606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 20:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0459C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PwT4UHRY
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa42d64daso5048667eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 12:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798142736; x=1798747536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+daTtfchiOR9YYSicEW1Ghx6Hz8RztfCt1+2IlPTg8=;
        b=PwT4UHRY5C7wXtZygVSnCOTukS5y+KE0/PRcIx8LLwd8+WTlWf7kQksapuYAVpaJM/
         IEV0XX/kBjaYjzbX3hkdf7fuMUJP6iBccmeEVygwzpV2KseVIKAA4bBGIReVygiX6nA1
         KiSHwbHKeIV0Hn5kb0ZhQvCWZqAxgAqQ7nQn0Ld9jyjrwZ8HIjFAwdJcYYM0bhMh0ER7
         07uKe1Kh7UmKtfIU2FF2wMTlUkXeXx/xqa0AKF1SrbsWfyqb+SU9bcUON2NgdMpSLV4b
         Dh1PpVt4VawjzyUfY7fkiCY7OLBmO5cl2QtdMWBh5b4NtAmX2dyaHm6Jd/VVDNIptuQ+
         QuMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142736; x=1798747536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+daTtfchiOR9YYSicEW1Ghx6Hz8RztfCt1+2IlPTg8=;
        b=1PqGgBZLOat3HoxbcwRihXzOmP1rZpuSjNnLkQDOjvtEvHMMD6Xh+SYfEN9KTrzxMV
         KdRM7eiIK5rd9OVTrKxHAz2fioFqb7iVqd4Julxc1aLTsx2OUIy4n8f7SuUfHeM91VNb
         bFu4yXDV95/of2vjZ+UFNnTrl8Lk0l1JJCwUbW6gANZhKhZB+VIOiKHbaKJU5VqG+CoS
         IVAnrVtmGjRPqPahLhrvUlp1xZMerqakdWz3tAUX4f4zfzZhXEoYjjb74OiCXyrVSXp3
         uQk8QRTshP+JFU+UaePXcMRLTBoqr5PexsFcM2BNWlNyuR+smeS/4ATLUMFXGsyMS3R9
         L0XA==
X-Forwarded-Encrypted: i=1; AL+hErHERb2SlkAcQuE/2gGqbI9pHanRzqaWlSgGMjKMWagFTLIuC0v5PNUK+sajHOfa/ydAfmArc19G8CIlTG17UQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGib5zCGlYFzaPdMziolmPUcNQie8ClGehnQwpFYlEGKhy8DZYR
	DCOZPz36y+6Asc2p9NJ5ILUFa3jde+S9+B+l3ekkOQMtL2tv6hD2K2aLYpeBCaMvjV4=
X-Gm-Gg: AZFdTZe76mdDvckCFkxW/ujL04WGynwzz3wG1xRWKmnc29yEaYnIXgrF7lY/oB7/nA/
	CLptSy8UCEGTMkRIP2H5lu+0XPw0iABIx0PCPK1K3n8v6sMt1ppW3UEfTvBl7fQIRhs/LfH4dS+
	sSQMf9DB2jCaUQRbZMithFA1IR3RxVwcS5m3K6JokH013pOY8K3fzSYVylCp4Gj87SuxOsAiflk
	cpGm2JRUgZmGRynPQ4sBaJtrfgOGQo8O9/08z79E1/UImZ2ZQSU+t9CTrG8gKIE4erNhE63ZnAR
	wkvNGKC+SCf222RT0l4YPmNZqOZEo+GcIxM5zC5KPKseZOCOBW9wwHHFGJvfaOyDeOHGweKTFGx
	KK3LAXKv+J0bGt1un6w6/EtssAMoxcztQaD+3S1hKVWWbDuNW3p2po6Nu5WgPOhwHiFtbtGXbD4
	qrngbBVEwNIf6tAzPTeaApKj9yncrYzDghx2P7NlnSNp/MtTOv6UpjWz8oExJWRn9Hv0pQes+CR
	UINoJA+CrOoCIyaEHhxrQRIo/GIN3tzPMFylxpT1M9jcaVOU9pGR2LkzOYn0QlrFis2fJPh9LcE
	Yi63kiI4mUqgt7+vXfDnNo/Ff6DYRXeTSs01ANLObS70ZTjZZlt2wcpMTcJRrRg4yNXqsYLj+AG
	aNv9AD/nd0j0zAtOBPhx7jrE=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr12762888eec.7.1798142735919;
        Thu, 24 Dec 2026 12:05:35 -0800 (PST)
Received: from VM-0-6-debian.tail7a6a77.ts.net ([170.106.175.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm57386987eec.6.2026.12.24.12.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:05:35 -0800 (PST)
From: Yanjun Zhou <corawz1115@gmail.com>
To: johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org
Cc: nbd@nbd.name,
	syzbot+aff609de9ebd785bf4b2@syzkaller.appspotmail.com
Subject: [PATCH wireless] wifi: mac80211: mesh: check sta->uploaded before fast xmit
Date: Thu, 24 Dec 2026 15:05:34 -0500
Message-Id: <20261224200534.622231-1-corawz1115@gmail.com>
X-Mailer: git-send-email 2.39.5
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

ieee80211_mesh_xmit_fast() and ieee80211_rx_mesh_fast_forward() take the
next hop from the cached mesh path and pass it to
__ieee80211_xmit_fast(), which hands it to the driver as control.sta.
Neither checks that the station was uploaded to the driver, unlike the
slow path, where __ieee80211_tx() clears such a station, and the regular
fast xmit path, where ieee80211_check_fast_xmit() requires
sta->uploaded.

For drivers using the legacy sta_add callback, a station is only
uploaded when it moves to IEEE80211_STA_ASSOC. Userspace can add a mesh
peer that never gets there with NL80211_CMD_NEW_STATION and then make it
a fixed next hop with NL80211_CMD_NEW_MPATH. The driver is then given a
station it has never seen, and mac80211_hwsim warns in
hwsim_check_sta_magic() because sta_add never set up its private data.

Fall back to the slow path when the next hop is not uploaded.

The syzbot C reproducer triggers the warning in QEMU without this patch
and no longer does with it. It only covers locally generated frames; the
forwarding path was found by code inspection and is not tested.

Fixes: d5edb9ae8d56 ("wifi: mac80211: mesh fast xmit support")
Reported-by: syzbot+aff609de9ebd785bf4b2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=aff609de9ebd785bf4b2
Cc: stable@vger.kernel.org
Signed-off-by: Yanjun Zhou <corawz1115@gmail.com>
---
The analysis, the fix and this changelog were drafted with an LLM
(Claude); I reviewed them and take responsibility for the patch.

Tested on c4a6ad67fcaf with mac80211_hwsim only, no real mesh hardware.
The unpatched run used syzbot's prebuilt kernel; the patched kernel was
built from the same commit and config with a different gcc.

 net/mac80211/mesh.c | 2 +-
 net/mac80211/rx.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
index 8f8814125..853ac6e5a 100644
--- a/net/mac80211/mesh.c
+++ b/net/mac80211/mesh.c
@@ -784,7 +784,7 @@ bool ieee80211_mesh_xmit_fast(struct ieee80211_sub_if_data *sdata,
 		return false;
 
 	sta = rcu_dereference(entry->mpath->next_hop);
-	if (!sta)
+	if (!sta || !sta->uploaded)
 		return false;
 
 	tid = skb->priority & IEEE80211_QOS_CTL_TAG1D_MASK;
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index f8cfd04c0..6acfe8f7b 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -2902,7 +2902,7 @@ ieee80211_rx_mesh_fast_forward(struct ieee80211_sub_if_data *sdata,
 		return false;
 
 	sta = rcu_dereference(entry->mpath->next_hop);
-	if (!sta)
+	if (!sta || !sta->uploaded)
 		return false;
 
 	tid = skb->priority & IEEE80211_QOS_CTL_TAG1D_MASK;
-- 
2.39.5

