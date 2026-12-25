Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798190485;
	b=SNOkDPaZZZPBJKmzRMJv//mhDfaCUg/iy2yG/magK689KRNUPuU1L8SdnnoYg3mLTIbe
	 id5b7oCBbyEI+gYfS7KSdt+wRvXuDXgDfHYIzVSMVxdDmx/fF5RGUCcb8eJEcs0xIqFE+
	 gMxMkIPbixCNAhX7V1Wdk0wM5TbDNYPI/8JgkU5OLQtKwG5/zDkd6N3MBDtxIhmtQImIN
	 uW2W/RQOkbWBV8NowTUHBRRGM+CGDS29EqA1OV3H5w1Z7TqGU6jrM9UCziZXhYvEDPzSv
	 A9ozOT7iKW1unM3vUWEKTHmncpuXtf6N7+LbwHlXBGlHlJiaL81h/PlnVNgTLqseN1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
	b=2DDfKLOyJOqLs0brS9S4YUnTo0OfdRoaGq2FhP0h6ljLY9jiQDlDyJrsON3rJYixks0/
	 433q4Ywg9iZfC+V3a1bAB84djT2jupqOISAZiW++SyJiZ4HB80/fMFwCAtjG6ofQS44eP
	 BrAV7ZqdVTuM/pKeTh8hceiaRYQsbGofn552JQjmfGtvBiSMU6KkJ0Dd0jmCqj6/LicNm
	 GHJBRJfzTTQFebxFg3/1AtvQhFs7glilU8YuevWmIybdK/Z6zaOHhT307/ITdXp4+WK0z
	 Wi0AD1htrPZoEk36EDbRDX5FHHvHy2c30xyV9fir8me6+D4EIvyKPHpFOmO68+5fKAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htJ9hSeL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0120606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 09:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0120606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htJ9hSeL
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681e3bfaee2so3190931d50.0
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 01:21:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798190484; cv=none;
        d=google.com; s=arc-20260327;
        b=TrQEOO1sDPAkAcepjZW89xQAEuL88s1o0+qFbOWtGwtj89Nmx6WbnqOwjB9iTvwt6z
         AQcG0rIMKwU0EDenCRGWtrN/5i9yHGSFZ1oICl2pxrkEanTfz/FC/Osp3BRH53gguG1Q
         +1nTrvLqWKR37eRedsF4jCJJt98LqZTMkbq8/Ve7VUooRH1MaMmAYdMzwytWIHC7xvbE
         CokJfIJcJbeVzaMUtooFqTKweMcZbUNHDpgahcVChSXKVRl8lfzIhKSOevAxRo98kxre
         SfwEOBWGNiEmCCI/7To8mitt8JCmFDE6HIp+hbAFmxIAgHK21+wN8ynTRXECrszpA7O2
         RE9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
        fh=8+69DiREZfANOFgRwtASBwvbR9jr4yJ6txCTeD/tJmY=;
        b=VWvYb6tso1v5rafnnXM4CD5fJkcRw9IjOlXQmZ60Np5lo0RT60HT9nLqgjPejNP5rz
         UEvSjmP2jwIYEBDk9cmLQYtAp+Wn0BF86xzh3LWe3ccabhXTUq/495JzokTMY0m2SAva
         A6mw6K9/JQrMBnKLpf4OpOlv9wuoHeDHj6iMmqUd4DubfRcZuCl0f2vKzbWecu1jCmPM
         paPUk7NVWqe9fQuoslJhoDHKtpeq1AKNazMfZTx45/XWUi+DCWGbcQ3ItkHKkd2hbAPj
         e786lDPmrmKBFSZIUujSonhTkzCwQhba1ioxfOY8oXeveOR2yzlTfIP19coFghiTu+lV
         Macw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190484; x=1798795284; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
        b=htJ9hSeLCgYZrV40fmbjFLibhLw13M6C4Rob69i1mzvujfdFFgzjfG/Uh4XefN1AS1
         zhauxho+9NiNQhva7bQJCn+R2gC3KaZSBzFkZc/Zjm6YmktvytYeM0ZK6R12Ml0r5rw+
         28o00u5j/rUePZaDTr6AemkJ0QXNqoN1zvHhWpDH4CmPa+oxjTQa02JkDz1zyXiW6xLg
         8QMyTeVPR9oj/Tjf9MQZZ6nu47FAZASqqj2zvSMbAlY5e+VjmxBi8afabKF6SYGs9GXH
         bWGxxCm9iGCBmQ3tM+OhBLEpozPYtFhhZkOnEQMSZTX3ZhtcyatnWc3NRuGQxyPipyQh
         UozQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190484; x=1798795284;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
        b=hdXJyE4uGJYEHizey4geThWgut4pBq2bSUFcBk2jlf1fA6A5vakQKgT6mLm1vZpdZ8
         2qu8Qi6Sud9mMDV9vrfN7iP0r0jqpr2Ok7ew5OFQ6OnPQCM8FrQKT61v7KnTsvAzGEwl
         xnh6XZve3wofrUyDacTBnvgP97Q/tSDmfUZDK+xQUOVspQop86E2FON1FsGATCrSs6ow
         LXgJ+xa+gZIzQXW3+NCe5NChfTcBqLC1OV2jUcao+NmHww2X/asykPzLWx1cWtBc0+Nt
         uK5MfGVEbejRKKWo24heZH5lYtgDeT9XU95dxAnvJ9Yj70TQMPkLGW+zqVjwvEHfdQ7I
         rIWQ==
X-Gm-Message-State: AB4q+uHmQyb7gpghQs9/L3CyOjB4iOTwlPK1zfhKpC6zqbh9ZtYOp9eL
	qjndKAuQa+IRiawXSPsPncxTJrFtRtibAcoWqPBsEv2ZZPlFufrkB9pgihKvnUbVXGy8h+CPCl7
	aaPZZ32jW47Bs4xzrLNyAiTYItAEpdPwIi48FFegGQA==
X-Gm-Gg: AZFdTZeYACpcSv6aPNnfDlI8bK4F+M4pmX3JE4xZMQhYMiW8ePLH9uuZNi80eQXVVab
	7Alh94VbLqrU5Ssqu5jEE+uBpfJ3i/rJ87Tt+QCicJoDeAv7ZajPlt52HL82zQd++bHXiu//Tzo
	bXUGW3cUJst0bTdowVB/AzUa5I8HOKEmmGGgIZJT4J4dLNHckAvadI2JI9QoCYATL/UTK4NRCsK
	kV7M4+8t81zX6g6bWAOlOcHfsqLX21cCgdfvz82R0mFDkuKHVwQIc1mwVtHPAVJySJvgWc/dXBy
	2D19jsAiLplEArcqNFwvK97vdjCMs8YsN9ZlNQ7WdHJgEGOoLRYhJF29WosDnwVh+9qiCijT3RA
	uNqi/WXP3OmLtyxM0TjuSpwuDcuKf1lIifLfeOSYykKsw3TLDyGl78hmiw2/bx898JyG5w5Mm6T
	4T
X-Received: by 2002:a05:690e:4197:b0:681:f9ec:9af with SMTP id
 956f58d0204a3-68208c0b13bmr3421988d50.29.1798190483790; Fri, 25 Dec 2026
 01:21:23 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: amr 313 <amr313ma@gmail.com>
Date: Fri, 25 Dec 2026 12:51:13 +0330
X-Gm-Features: Aa3M54oe33CntElQIk_qRh1r-yGpUKPFexE-OqntnoqJDstYn1gnwayJzl_viys
Message-ID: <CAAtUZAAg3Ypexpifwi7LBg85WgjvcRz3UCz+LBBhuZCsWR3VNA@mail.gmail.com>
Subject: [BUG] mt7921e/MT7902: Wi-Fi stalls for up to 141 s during Bluetooth
 audio on 2.4 GHz
To: linux-wireless@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, sean.wang@mediatek.com, 
	linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

On my MT7902, Wi-Fi on 2.4 GHz becomes unusable while audio is playing
over Bluetooth.

System
- Laptop: ASUS Vivobook K6604JI
- Wi-Fi: MediaTek MT7902 [14c3:7902], AzureWave subsystem [1a3b:5520]
- Driver: mt7921e (in-tree)
- OS: Ubuntu 26.10, kernel 7.3.0-23-generic
- WM firmware build time: 20251212032127
- WLAN patch build time: 20251212032046a
- BT firmware build time: 20250826211444
- Bluetooth headset: Soundcore Life U2i
- Link: 2447 MHz (channel 8), 20 MHz width

Behaviour
- The problem does not occur on 5 GHz.
- It does not occur under Windows on the same laptop.
- While audio is playing, replies from the gateway are delayed by many seconds.
- Latency recovers when the audio stream appears to go idle, and
degrades again when audio resumes.

Measurements (ping -c 50 to the gateway)

Bluetooth off:
  50/50 received, run time 49 s
  rtt min/avg/max/mdev = 1.703/14.565/459.419/63.853 ms
  Most replies were around 3 ms.

Bluetooth headset in use:
  50/50 received, run time 205 s
  rtt min/avg/max/mdev = 2.176/16391.126/141253.722/41546.437 ms
  icmp_seq 1-5: 137-141 s
  icmp_seq 41-45: 21-26 s
  Low-latency replies in between coincide with pauses in audio.

A similar report for MT7902 with A2DP on 2.4 GHz was posted in June 2026:
https://ratatoskr.run/linux-wireless/2026/06/17183065

I can provide more logs or test patches.

Thanks,
AMR313
