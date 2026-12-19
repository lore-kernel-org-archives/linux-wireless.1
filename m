Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698403;
	b=ka+ybbDHReCLvvznktM8hKPl2mPG9D4uCBOcjdzqP0GJIMSIDUuEwSAyLW2Rtt+WqRaA
	 w9i8KNOJH01BTTS0hplrqTcNNnlIp8WLmrkYRrUI+ealXSaFj4WUOlx6gjxOt9Q4fzR8e
	 LZVO3TnOnckf3B7eRVsXanO/KUHCQaGwe1q28cGFCptkQoJA6hwbjDy3ZgneexAM2mbFs
	 6ZrRblN8nsCROeh2Ff5m0IFp9rGSERFOioD7rz2I7mC7HE/1WLHwSS3l/oWk5JQ3CsmKb
	 2KBMlofThdtAox/0FwQB41NuqQMdQ4Ri3iVb+oo0N44Sl0BL9Q63ksy3J1Xr9+VfHRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Tlh4BOgZVmGi6FXgb/y+kcjPPc/Q+/5uZtZJrcoXafk=;
	b=odxXhLHMWWDHg5ShPQgKKaHaYxfDBI3oZi/YWa0GtVEWKnFtuiA57BYs5XowyXqSQ5J3
	 YIKa+hMYyg5WSS/n8j23VSspt4oNuEHKoiuxFIRveWLKOJVHv0PQCOKEvnthrCAlO1ZM8
	 nRTOkrXt8O09C97EpQiAshlhPcfbSbsgQxQ/bbMTCh4iu6vcD0/iW81spJIihFXSqsa2G
	 m3+zHTXTG4ddKN+MBtIiy/eGtJcHGEHswccmKi9sp0DY/Zj67nrwUC5dGLpM5UUATtUhL
	 iti73HJsvjdOJrWiXYYV1LCYd02bJhhSeYc7ujUoHpyxOop2ghcYVmUvTuMlQ+ekJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASYERKzN;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B12606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 16:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASYERKzN
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f47a86637fso16203735ad.1
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 08:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698403; x=1798303203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tlh4BOgZVmGi6FXgb/y+kcjPPc/Q+/5uZtZJrcoXafk=;
        b=ASYERKzN7VC/yHZYoy43lrMuTskuJBoXiWP5TK7SbeylQu7xUo3tbRUmJDX05H7Sm9
         VyKpkTHZCIWtm2ASm43afw+Fym9N4XkhaG7HznZYBYZUcakXw1ejBregZUk1vWeKE9EX
         EP7OOm0gU/CeB0i2i33qUHKKPc8OnkbZQppkTueyyz6WnhgbG0K+CflWFGCKQP6xbQPS
         nCdiM9u0R9xn9d4LdePAUoKecNus9tubHtlfG3yJniBD1M3wDo9JyJ5pfZY37SpLYGqV
         spWIBy169tpE/bfPt4/hfZ0CwnEeUTkoyMW6QQhWG6HlQyPjAt/e23kGXzlVTe9QeNJq
         Azdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698403; x=1798303203;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tlh4BOgZVmGi6FXgb/y+kcjPPc/Q+/5uZtZJrcoXafk=;
        b=pMYf2tMRHRVnWVqz0w+x0qyzpGEdzQ7CT5Dz2hABDOUFk/PjBenaGZJXM3m0R0FvQl
         hs2W9pSXeAvvWHLrfTCEJHYqRd/GsSMP2pn6XP7WLKUaKHCyjqxKEZhcIKGSV1kMa8Yb
         hRFQS7zfiDvcFjUYdpSiA6JpOxhF7vA9o6QD7XQ6WD4AkmPwvOnxDYpEUtUaWPx5ByoD
         zz55OnOlIG1d7tJz4zc/qN18UR83EberSnGLK8bxrQARwwkvJo3odAzMCtvpP0Wixp6R
         cbVz1kuma2q28rDLroL32e4umv3PnydQLQ21joCGntkbqXfa1wUAuVgxrEEyUgrJ5mDr
         DtzA==
X-Gm-Message-State: AB4q+uE62o3xkB0otuWjmSs20njngQMVUYSdE5ikJAxqhjKnj2cOchx/
	BVAWWvhSn2r8JLq8VDLtWc3jAWLWFt82Lbh2uFmhF8xX5Hvrt8J0o0LhQ6Sao6y1
X-Gm-Gg: AZFdTZeJUbEC7zErXxYbPbgYAy1EqxbT0R0EOIixqEVH+1pdj77iGSey8YrakzHJgW4
	Cl3DmLP4WSctBJBHbJPoGzd30G7MqPpBL68Z8BfaOSL/l2CLffnr1aT+hQPoKsaGUlsYvfMhTDe
	blWsuDOmJoK4ubWwkJ9AE/Wj0CkGxJ+5ayDGmaxdOBRWqaCdNtpIBZ/H9HNCQuakHYiyJ/WPoLK
	snOQ531R1kEv+b1p6Sh7FdLoY9iIiW0hhlTrLWeJ9x5/LKHDehmY1cpUkcKaIpZ/ZePNa4EE6av
	pC4M54eUv2OUyAEHIN5woFrkIToomYyin558MuEjXIs9u0xTa2acmQPen2ZP4OsagqBcyWOj+Xc
	cNI69gKV+xFaSvT9c6XrI2oJEd5sE219AuWXmiYoEGcC7yZPWqtGr6o0cxmOlkCXoKXk02F6kuy
	j+I0UrElQY28ITFCcBmOoqXwQzP0l3x9jPO81bFegZrdCtDctj8HuKJNHgjEvdaPijnO/0pzaQB
	uRvXkuyAMU2ItO7EGOOaep1hNjsv4DaIcHcjIolOn1GyTlCJrEjTyvFR55RAL3eGVWG8HKxHtlT
	X8o7drDyqOIXQ8Nneh+aojf5FX17/zfQxnO337c3RzUp7sR3VoodNn1dJCFsdAtKni4RlZxBTnl
	+4zAzRHwN++pFGZN+AZZV
X-Received: by 2002:a17:903:2cb:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f590ebbcf9mr18315815ad.24.1797698402576;
        Sat, 19 Dec 2026 08:40:02 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm1723955ad.39.2026.12.19.08.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:02 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless 0/3] wifi: mac80211: fix MLO link-mask handling on assoc and reconf
Date: Sun, 20 Dec 2026 00:39:55 +0800
Message-ID: <cover.1797697005.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

This series fixes three MLO link-mask bugs in net/mac80211/mlme.c,
based on wireless/main (7da4f133091d):

  1. Mask rejected links out of dormant_links in
     ieee80211_assoc_success() before the second
     ieee80211_vif_set_links() call, and fail the association if no
     non-dormant valid link remains.
  2. Skip links cleared from reconf.added_links in the third loop of
     ieee80211_process_ml_reconf_resp() on partial link-addition
     rejection.
  3. Pass the actually removed valid links to cfg80211_links_removed()
     in ieee80211_ml_reconf_work(), and prune locally removed links
     from sdata->u.mgd.removed_links in
     ieee80211_mgd_assoc_ml_reconf().

All three issues were reproduced with mac80211_hwsim on an unpatched
v7.4-rc5+ (d14d00a5fea1); the fixes were compile-tested on wireless/main
(7da4f133091d) with KASAN and -Werror and were not runtime-tested.

Zong Cao (3):
  wifi: mac80211: mask rejected links out of dormant_links on assoc
  wifi: mac80211: skip rejected links in ML reconf response
  wifi: mac80211: pass actual removed links to cfg80211_links_removed()

 net/mac80211/mlme.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)


base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
-- 
2.49.0

