Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589599;
	b=0pIfnSjdQRMf1Z58NijGutRINWzhlMXvZ5tnQ5NSPx3K7U+r8RTJ8kcRh0/wdFOomhG1
	 rHUGrNW0MWsbvC2t9yT0SC5mj37PZGr/hAd/pZQoJvh1FmHcWJ07rB0p4YtoI/EegiUEt
	 9O49fn3dSCSnWhap2u+vF/G0YAiKGm7omdyaHkiY+02nUkLNcCKnBSVYQZUWy8QrWz31K
	 V6dzZnbsbBIhBtXv98UP04oHToEzUpPnBorU5Y8BKZRjl++OszhFujh6R7Cjlprzzo080
	 n6hjuD1llHffPMfIFHgP2enljVCCCaRc+fzoHGT0+LmG5De++/vU+sYyH+wV74O+3vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589599;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zITPrg95npbH77MUzR12GUIqJmoTw3vW2CEIqQT2NC8=;
	b=w+FmJqUqMqpcVE1gtsFKeGTnwflIlyW0qi4mm9h03EeGq0wJu8vG19ZktgF3bJo+J0au
	 M6HOqSgm1zWNXk9usOScwUWbYg70EQPlWMvhHc2Hqy1CxmMpC8UKLkHJqFb6nCGM/60Ib
	 qoLqqR5lHb1w1oTeQZwRH5hd3gOSc39pmathMPwnn4VOXjLN1lG5njCh4L2APfwv89XWE
	 mGvtZYRMrCueipi/Yx2xt0rQQz5lI8BWJDCWo743CO9Wj4RwAu9aalEHgtq8AmrWI6OSK
	 iVaIdTKzbdSMvHUwzpfiHrvwR6CLG0tNSjQTCqXJPcB48lH4+NtGCkYY30xR/RuaYwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TD0up6pT;
	arc=none smtp.remote-ip=95.215.58.142
Received: from mta1.migadu.com (out-142.mta1.migadu.com [95.215.58.142])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F8D606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F8D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TD0up6pT
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zITPrg95npbH77MUzR12GUIqJmoTw3vW2CEIqQT2NC8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797589596; v=1; x=1798194396;
 b=TD0up6pTuBahblZgGTj8njyQzs3tiSbFyfWDEy5tuWd4k7fZTBMaggmfcPsHn0CdfWzyQucv
 sVTcaVNdJfNdZzP6KEFpzS2DJ8mySE0JDPBD613KgX6NJ/sTSa5I3h14gz9HzC5Qv5cj5gfAfgA
 saDPbLEriDXxo6jIL3urVY8Q=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 85ab2265085db9bb;
	Fri, 18 Dec 2026 10:26:36 +0000
X-Mizu-Trace-ID: 85ab2265085db9bb
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: rtw88: listen to every beacon in LPS without firmware beacon filter
Date: Fri, 18 Dec 2026 11:26:33 +0100
Message-ID: <20261218102633.285169-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAEsGsF=4KTRR8pk54g5b0c7ygBRn54TuP+tDuff3ZLvcgBtaqA@mail.gmail.com>
References: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com> <20261217135648.27546-1-luka.gejak@linux.dev> <CAEsGsFnBV6eKN_LkGkaxA6M4+2LUVgwYaOrNc=X5pmgjeSw6Ug@mail.gmail.com> <7cb3200b375c4cc79f342d7a9a7822ae@realtek.com> <CAEsGsFneGHawebr4m_GWK9MKNJJrNb1UKJs95gzv4dK9LbLWQg@mail.gmail.com> <0bf9e0f987e04234a21c628c3b108bb3@realtek.com> <CAEsGsF=4KTRR8pk54g5b0c7ygBRn54TuP+tDuff3ZLvcgBtaqA@mail.gmail.com>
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

Hi Mayank,

Two things that might help with the next test.

On December 18, 2026 3:43:49 PM GMT+05:30, Mayank Raut
<msingh2127@gmail.com> wrote:

[ ... ]

> Yes, I toggled power save with iw on the same association. I didn't
> disconnect and reconnect between measurements.

Were these tests with rlbm 0 or 1, and did you see the warning
"firmware failed to leave lps state" when turning power save off?
rtw88 clears its LPS flag even if that check times out, so iw will
still report power save as off.

[ ... ]

> If I can reproduce the shortfall, I'll try triggering RF calibration
> locally without reconnecting and compare the counts before and after.

Before trying RF calibration, could you count the beacons at the
RX_FLAG_NO_SIGNAL_VAL check in ieee80211_rx_mgmt_beacon(), with and
without that flag set?

The beacon rx counter comes from count_beacon_signal, which only
counts beacons with signal information. rtw88 sets that flag when
the RX descriptor has no PHY status, and those beacons still reset
the beacon monitor.

Best regards,
Luka Gejak
