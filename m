Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310998;
	b=r+caKY62Nn7r7YeDPhH9Fpa8NXxNZHcTCDUziBH0oldtsFxPQJa2vZQ0IHWsOjLWznUY
	 xY2KHLA61RB3+pfoedFQls16Artp52p3/JKFDBlUa9+u8hxHxslAdtVcDF6yjr+C7dc5A
	 uWMUpwtmejUjKE/yQbHuePnrVze1eyiEmEfOATfophCSpxLYiNRuggvMi9K0MVN+6lPwJ
	 zLtx4MFesuJUHA7zCDGdRXR8gwxwNxMQZWSquzBPR5W3lk4+RR2F+JUSbj3MYfZFoA30M
	 qaXhu0eL6whoqnernUM+ex6ZHQSUxRiorOgNn7O85cvRbMaMbOV8nA4SWCXwdNS9UrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6hLBHkS/6CPb9zhpSRytybUFLQHJRXHkuDAM+7/x4HA=;
	b=phz2v4fmcF5e4aGkijzQDUlC4Lb3HO8+aHW5TfFGl7FLcohvcB9rx4fs1dAdUkdM/OVk
	 r2sLmE9UW2WNsLK4xJJVOsfl6BbW8xwr9LgzTOPq8ymXozQtmox2w3vy1u5qw/J/62mEU
	 +MnuKEA5u/inI3qzHOoCkrp5Bp5zgenJyY04yJdfEDctqsTb4dC7n2kcMx/nCxBRLPXgI
	 czdLTEjYEl5fcAVgIblY4NYuecErU7b9n+AP2Ms1ShPOlrrRIH46HQXTYxK/J/Xn9WR0W
	 07yNeHb8rl7O0EZHb9QQZAZTbAi1DaLI6upf8qkhDf8yJdcEgNErf9ZpfPt8Pdw4TdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=getfabric.com;
	spf=pass smtp.mailfrom=getfabric.com;
	dkim=pass header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=JnRWRNBi;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2A7606A32D
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 15:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2A7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=getfabric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=getfabric.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=JnRWRNBi
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so13307632f8f.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 07:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=getfabric.com; s=google; t=1796310996; x=1796915796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hLBHkS/6CPb9zhpSRytybUFLQHJRXHkuDAM+7/x4HA=;
        b=JnRWRNBiQTgSJPypqSQfb+byinV9a36iKC+JxqbXLb65PSbHvx5Ih5/o6JFH4Fi3m6
         nuMH3WOO2+U+8U2XgBASTZj88xFQvrjIHh8SOEN1dUXuo3ddMu2TVTRQdpSLQsK3A0LR
         wIs3Ul0liFJh9axu6agydfBIM/9gUp9JJQtXNb5iU4MrCmACHbObFCQZLSIHTf/WzENd
         Cjkq0SEPpusD6CV04ELCH9h7NUT5wLqy1DvAfWBzTe0GFSab1BiLjQjHsaAeCi2kF2UD
         bu6QO1r8R0Ae2lRHXz/88XVqe6f7dk8XqTugjrYrxGUuVJGx2mGzVku2oGTl5z8ihHFp
         di4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310996; x=1796915796;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hLBHkS/6CPb9zhpSRytybUFLQHJRXHkuDAM+7/x4HA=;
        b=bAsGIhjLWntYHrlAX9QunrAVujGJfGRAKuVx3oFX9dCCZmgsABeG9yjQa1J11dDGCQ
         sUGxBJGnGQrtcdkOzcXCppmtEjwhyePMmeWX1PnH9iDYUtomrsRsVUSb8VV9KmD/c6+Z
         DbT/vzAPayPOsK26AWyAhC7RsAsWQilHnSja3p787Ql8B8ZAyVL8NYdrBOQmBdLOCP/F
         xn/iAed2CaiwDbxIgsU6KyhZL67YEEv8xsoecK7yOMfvwJNTZHnEv2NKmyvFJsxH0WmV
         gbOjWQar2EgDVijLbypPEH/ExU8S52eWjv+i/noct/qlh9DKIzxwrP4klP4GPN71+My/
         YvcQ==
X-Gm-Message-State: APuU4Z9TliyHlD+upJ8pUSeuAe56vbEshQ7L3IUhMxasRhww6KTDf1MJ
	TbjgU+PEZ0ZyygHOwbi/JAbdvoN385iMTdoJeUsn2bCW+QF6yFx5UzNANjbN8Sc+QXqAdyInDdJ
	wmRyZAR8=
X-Gm-Gg: AZFdTZeBNP3sUaOGek23vg3SVHaYv6/hbhmyKze986A5Z5HfRewC6Ef/sLB6MH9pfDW
	sWANofMh5/YJrMv9+HqtNwLvOEM66ZUm1FBrs8J8MZ+shi80uuMkiFZVVhoaONTV1d9pkdW+M94
	QZh6+FVN/TGvOnhrnreDrG4VMJKWCde4IDXzJmSQDQxOTwqyVFTPLCq7Z42SR3altLFimhBzcjE
	CZKpvcqNQ/OvM2YuMvQ70msBrrFU5yzPa7S9JUVH5P0VWyN2oeLEvtbk+3ndQkuuTYEy7TwAlgg
	cAMlYLCnmgFsOrBYOz14Dy9cEIrWGxMT/0SKa8mqq5KHvOW+vgTIG3KuTvbFRwEi3lU5L4nbfSu
	bUK1UgBrVWRGfuePK5xVorG4DACheIh5e38jQHOnL5+RkUGGGO+R+VfajZw/H4t4X16jMl6ko1u
	ZKkAGja8s7beP70yQmOwB0ksUC7U2shiIV5BlrxVsxk56RVXoVhlHp68Qm3zuTEjhWjhu5JhJ+r
	nXTWv9/u3YqpSGW2HDS0+UwwB8mZDZlcOC223wjdZn2QCGx2I4RzTzwtlV+VthyCMVzELJQF2W2
	Lg4k4xqE5/1ooVoqkxW5N+jeKroC6uVFYYUzfbKXbUEujbw2vruqiXL060UmNlGqW9qj5Yp8Vgu
	9ml4T/vZKRZR2/iAVrQNC/ZvbWcleIFVL5cN7c8P7G4c6RVtX
X-Received: by 2002:a05:600c:4e87:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbe561de52mr33823785e9.23.1796310996126;
        Thu, 03 Dec 2026 07:16:36 -0800 (PST)
Received: from LeavOa-P3591.cs-robotics.com (bzq-219-36-178.isdn.bezeqint.net. [62.219.36.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0070470sm85145125e9.14.2026.12.03.07.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:16:35 -0800 (PST)
From: Leav Oz-Ari <leav.oz-ari@getfabric.com>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Leav Oz-Ari <leav.oz-ari@getfabric.com>
Subject: [PATCH wireless-next v2 0/2] wifi: wlcore: fix junk station signal on wl18xx after association
Date: Thu,  3 Dec 2026 17:16:02 +0200
Message-ID: <20261203151604.52088-1-leav.oz-ari@getfabric.com>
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

On wl18xx, the station signal after association comes from a FW beacon
RSSI average. Before the first beacon it reads 0 dBm or about -128 dBm.
It then restarts at about +125 dBm and takes 20-30 beacons to converge
on the real signal.

Best guess explanation: these are zero and the two limits of the
signed 8-bit field (-128 and +127), so they look like initial values
and not measurements. The FW is closed, so this is not confirmed.

wpa_supplicant's bgscan picks its scan interval from one signal_poll
right after connecting, so a wrong first reading selects the wrong
interval.

A reading that is too high on a link below the bgscan threshold selects
the long interval. The FW RSSI trigger corrects this after ~8-35
beacons (121 of 121 reconnects). A reading that is too low on a link
above the threshold selects the short interval, and nothing corrects it
until bgscan's own back-off (seen in 4 of 80 reconnects that scan
before connecting). For example, with bgscan="simple:5:-60:500" on a
-50 dBm link, a first reading of -128 dBm gives a 5 s interval instead
of 500 s.

Patch 2 ignores the FW average for 30 beacon intervals after
association, so mac80211 falls back to the last RX signal. Patch 1 is
a prerequisite: some frames carry no RSSI level and are reported as
-128 dBm, which the fallback would expose.

Tested on WL1807MOD, FW 8.9.1.0.2 (two units, two APs, 100 and 300 TU),
polling the signal every ~120 ms after association. "Junk" means more
than 5 dB off the settled value:

  stock:         junk in 35 of 35 reconnects
  both patches:  junk in  0 of 20 (10 at 100 TU, 10 at 300 TU)

Testing was on 5.15 with the patches backported; on wireless-next they
are build-tested only. Raw data and scripts are available on request.
We are rolling this out to a few hundred devices with the same module
and firmware, and I'll report back if anything turns up.

Patch 1 sets RX_FLAG_NO_SIGNAL_VAL without checking the frame type,
while its kerneldoc says the flag is valid only for data frames. In
testing, only QoS data frames arrived without an RSSI level, so in
practice it is only set on data frames. I can add an explicit data
frame check if you prefer.

I used an AI assistant (Claude) extensively: to read the driver and
mac80211 code, write the test scripts, and draft the patches and
messages. I have reviewed every line and can answer for it.

Changes since v1:
 - Corrected the bgscan motivation in this letter and in the commit
   message of patch 2. v1 said a wrong first reading lasts for the
   whole connection; further testing showed the FW RSSI trigger
   corrects the too-high case. No code change.

v1: https://lore.kernel.org/linux-wireless/20261129120231.255314-1-leav.oz-ari@getfabric.com/

Leav Oz-Ari (2):
  wifi: wlcore: don't report -128 dBm for frames without RSSI
  wifi: wlcore: don't report the FW RSSI average right after association

 drivers/net/wireless/ti/wlcore/main.c     | 14 ++++++++++++++
 drivers/net/wireless/ti/wlcore/rx.c       |  4 ++++
 drivers/net/wireless/ti/wlcore/wlcore_i.h |  3 +++
 3 files changed, 21 insertions(+)

-- 
2.53.0

