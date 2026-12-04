Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404871;
	b=RAD+nzXzQTYt6hWtG//EzqOvEoduHXcLADw7XLifPxEkpzPwRRpi41Q6UyfpRUGvFapN
	 S2anrpGi1I4C9aBQXl+QENDl3T5+7vilJBZfPuWPSOEWkarQDu8innk3bA/97suPtKjDD
	 N9EXr8zk6Q9NL8eaLHnA9mzUG9NlFqNCMGAyz6QetQu+gkEVZL96jv6q3LDkZpppYZSxT
	 xaa/HNUh/n3L0rjJoHEXQKTf0efT85S8sPi0jX+dhXYb49LOz9KQsvIwEddkLysb/JFww
	 c9YnYrSG6AAWaoaGaVSpgxDbncJhqi23VoA41XDjvweqdn43oZxHymStyL1QR65U6kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RMdA46D7mnhaxrswBFsjMvasTgHXG65uDffuR0s5L2E=;
	b=qU4uITWn49I3aVhVKvcGia5a9oXMaiMBm8t24ZNnv7bWZaF855Z04PhZ8mxGkAP6Lz4u
	 yhzmZafqwy8bL9lPWT1aQB6vrQ6B59E0QhFnjS9xuUlTRfMOdHe2ReV/z/UcMWa32d89u
	 nTA3iAcmvFpeDGpZByfbIgk9ENqWcI5TO93p0+52n6zhIFmmFRVFRmlaKWEGNEDQmiTJ3
	 3z66VTW9mqjkee3WHx0NUHxZjnodCHu3eFnSy5HkL8FDApvo2HnoWYvVTNYp0lAG8JMaD
	 vibjIfxDG9Xuk6nExuRZtHgr6+rvxd4L+3gLR9mFPzyZiOwh0whK4gvo7a4BggOBjIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2AmSvI0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B5E606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 17:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2AmSvI0
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4d198f1a591so1354543b6e.2
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 09:21:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404870; cv=none;
        d=google.com; s=arc-20260327;
        b=qz340bHjSuha6JLYerJOct2QeIovPwXiEppMTn+cLKSLJn2gvuBU/fyZJRiWbnr7mK
         iWxD3hrZehG3o1gBnnZcAuZfNwnrg28AkOnrutG0pJpZYDswQsD0oOz6RAo9ftnO9Gsi
         9XbgapKfsk1TYC28xc2MTMp+MD938FKpF8u999vSZ86VRyOZk51EuS9S0C3WK6v/2dXM
         FwU2ZTqHi97n8DpDj8gdP/CIVlBsUrhA+uWM8LaDO4F1I1ZFmlsM+HiMCX3XvJiCZFKR
         OgYfsUhgddkrdNy72GHkepo49SzGudcRd2BH/im1Moah9d3ih7hlXcOAl+DTZtQt2LtR
         y7RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=RMdA46D7mnhaxrswBFsjMvasTgHXG65uDffuR0s5L2E=;
        fh=oVvPzS+sby3zqyahCKBBtolMemv+otb9KYwjRVLR2KQ=;
        b=IXOTdJAgk19ZEGKzGOqiU5tDhcVGT2izJaxocRmMCHmQQHfTI2utf2S6keWG3VIWoD
         soiDCVYObH0vsSD6gpfAipVsj0VmttEqnOPvIQwpebvjpUn09k34XrTvKypt+8LAOHCy
         8OtoWplGItbQcj6dbFZXEu4oigGDpkfVMuumT/5z7VfcQlkgB/R8CWtdzoQfoTI5SVmp
         1OiyyR8/K73HtWSLS3n6siN3tW/jLnEUfZDkH9x2J/v2gRWHN6z5Oo2p9EBkCht58Is/
         zse4Y4Yy4QU2L5L1bTTTtLm8TDIyzJjfg3lR/VMAhSKmECPWsGMCSFJuKix7THQLD9RB
         j4hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404870; x=1797009670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMdA46D7mnhaxrswBFsjMvasTgHXG65uDffuR0s5L2E=;
        b=p2AmSvI03ONXTl+Xm3XvuILiO4c4+UIExAC5uWL9N1IHji0Gv6RIcx1fBf9jXFItCX
         1iPvMIEgcaJ1BjV92T9G5Qg2n4/s0DHP8xfQ9xh8ktSg0wrRR2TlEwVgUfsWz8e8wnxX
         dJ8fkmTmA7fNbDEF6LE69wC11DXmFeK1JVjYCYATKUJ8oQ+Ze1L6hwv/5Nf6OP1V0HFW
         u9Ol3zTxl1G+SMJb1l50kEN/vQ0fbC/YUjaIZoUmJZr5Bv3ftmp6i/6s/YMmDK2SieKH
         CISnQjkDl89Wy7OU4Ec34umvRjoCJ8HkNr+cQE4sRH5PDkhGZ1cOVc80MNhPzozfNhqO
         C/qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404870; x=1797009670;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RMdA46D7mnhaxrswBFsjMvasTgHXG65uDffuR0s5L2E=;
        b=Cn0OWEsJAQmGVo6Xa/bZwlI32A28HhgseWVWWsFa6NoOd4SoZRi7IudyzxEIY5qmTv
         Cpr7+yz8/EtXa7ZoQHhpOAsnnsli4TpVpDSoFFx3hPJy+ShWRZpxi+2lbsDpg9FwXcSg
         y5/JWUuwAtK11tLwn4p/agZ9+I9HBLwNxwnlTZMC2PKR/w8eDIx4cI8iO3EXgr7OkYuJ
         J21ozlzyjVoge/QQXzIecl0mJMFfIsHJsMgHGkAGxhYV2yPcwCDFn8jU1w/YNT9XKKap
         PjBySnbEPC1XpIc43Pwtmxumz89CzQyKdvuZn12ccH6Ki2i6+fckC8gX0oOvZk9OxXAI
         22pQ==
X-Forwarded-Encrypted: i=1; AL+hErHiTeIff9VTEXkgjzxE9aAyOT9HD5AQNajZJfKjJCXvdoimeKdLQIHjtInpwhK0fBmtS9eW42sbTYBpptGQyg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8PWWZdReMqgKlmHoFU+H9iUJJ2Icp9SM5v6lqLQOtik7oGJDTZ
	Chn4+XppNLOs54Ep6DY9AdLSUupZA8bg8/eqAkohnl3SDvCsndILlpFYzegEwGWC48J2Ctm1ClE
	bY3ztHsDkYn01E3eeZtVcmwDLmG68frTjyIAJ
X-Gm-Gg: AZFdTZf6QzCwo93dMYgCnb84hXbEZDtRA1p+tzpLQoLYyGIoaEsc/o/tEE0e+MwhyBB
	GTwbxihZeZt7AwwOvFKVtV3kDHU3ItAHub6hoL5oR669AzVvwczFS8ZkHxL+g5K7QaVENX7cARc
	fgftQ8Iibouuh7BCmYpY1FObquBzUB9ZSjL27VQQKVxYK3ZoiIIRduJQ+f7Kv+hoL/8YaRS84Zt
	GC3MtnPiPJn6wwapKcEhPXbQD4UOzLimYnj68kru1pWUIH1VxCrf2IscGh/fdeVu2ysBDY5naEF
	0eg5ZI5/9Jn0ONOriaVLnAFEVdsGd5PfXYwMxk72ci47kIOZOX/eR7dOxru+iurjBlXGBoWRYVx
	JjHSgdANioJn9ViuGhAjTikILv2TP/ykIuPXEH0FCQSVPsdQVuZwn7jb7nZXec0XhjPJfARD3LO
	HHllFy1LeVChxg0HLu6g==
X-Received: by 2002:a05:6808:1991:b0:55b:fcf7:61f8 with SMTP id
 5614622812f47-57f2082f021mr3217089b6e.40.1796404869942; Fri, 04 Dec 2026
 09:21:09 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 09:21:09 -0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Max Farrell <maxffarrell@gmail.com>
Date: Fri, 4 Dec 2026 09:21:09 -0800
X-Gm-Features: Aa3M54q4KMHQkguMn9tEjy-ddgxZytHe66Phs1MJEsJopHaE_DpUX3wKoFHgUuw
Message-ID: <CACdVu_xUzCD_X9HVL4e01CvRddrDyMFgKmzJjAuNAR1FHwCcCA@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: ath12k: restore country code during resume
To: stian@pokerfj.es
Cc: jjohnson@kernel.org, baochen.qiang@oss.qualcomm.com, 
	ath12k@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stian,

I'm seeing the same reconnect delay on a Snapdragon Dell XPS 13 9345
with a WCN7850 hw2.0 (17cb:1107) and firmware 0x1103006c.
NetworkManager took 16.6=E2=80=9316.9 seconds to reconnect on nine recent
deep-suspend wakes across several Omarchy 7.3.6 builds.

On 7.3.6-28-omarchy, the card reported WORLD immediately after wake,
switched to US about 7.3 seconds later, and connected at 16.9 seconds
on 5 GHz.

Is there a newer revision or branch you'd like me to test on this
machine? I can compare reconnect times across several suspend cycles
and report back.

Patch v2: https://lore.kernel.org/r/20260720120913.100604-1-stian@pokerfj.e=
s
