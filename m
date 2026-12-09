Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806856;
	b=UZusQvEGpNnDzji4hO+mNP34QpxQ0fOpliC03HhC1erSkRyaHv32sd56SW59125NRXxV
	 p3STn5QTupkUO1dtnkcStd92AtwlGCRplWCn0p+DFPyTNPLz12PPOVgy9G2y/O6wPrV3+
	 FafOTGENZNGOooHKgFdFBdpzN9FZVRpK87ckeUrN3vi1bvsh2oP0NVyP3Hww5hc/jh196
	 P893dHBYxCG3vhB0qOk22JU3DuTPHITpqfq8G0D5H6mX6hqBdJDca0j0klc6mxuQr/dr3
	 OKut0vUn8ybViZTUVVIfOgMYqIduLgh9dYwURmvx+Wwkn7oY6FiLjiAhvaQqJoS27Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Y/pMxj4j5X7aWPgOt5X2s1SuElI0lL7ZOKpKiuQxKyk=;
	b=Agrj+OsfCV/X40kTx9OJr7u4i2KN2NF4B4UhThtmdu8Vw/fWnrEUQj/4V/4uB8vMpvJI
	 9kaWgqUSiVRaDkOrKWlQW0SaG7NdwZVw2D3Z/pkCEmLtft3N2B6NJ0qz/g7iTtLxtAn6z
	 +MjaziLLXpg/+BSm0BhK4u+4fqOuEtR1CDRcMm5QyEHySsH3f6VQXqcEN4spENnp41mZj
	 9fOq4nf7HULz47VXW231J8nsl5YaDWWNIysKwk8M+ydUg7UuLyOD32swk4n4IdiT834zD
	 DCwDdRfkSzRgzlfta+oNvlrP241vR+owkV6qJFIa1jp43xCPGO2lxmqAYo+s3/Rk2qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V/Cx7cWX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14BB606A336
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 09:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14BB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/Cx7cWX
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso571881e87.2
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 01:00:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796806854; cv=none;
        d=google.com; s=arc-20260327;
        b=IKyWFk6nh1Y0u3MD85H5DpwcsyFxoefIBl9Jti3YllczcTWSsAaIn2MIwv/dEtJ0ji
         tRP9ToxyZApYGw7Wuqf4T18GFhKY8G5N3eF0edmnBXgTZBveIFBBahrkGA9uaGiKo1oc
         U6BtJL7y2Q+FPmii7I+Pv5Le7bvsUcFjp2LGw9EofpGOgAe8fHkftrJ4moPzkwIhm7jr
         jabzTScVkw0pWErZrLCdwKM1JssDxB7F9176g5r1dj6qUzZvFznWHHlMfrCuw5wcCiKa
         HYJ6qLhMmBnboW2c4tSLLjqQZUVlmCIsS2nB+JBNFM2jqRmAsRqIpB73cMEJHKJCCjzp
         gxkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Y/pMxj4j5X7aWPgOt5X2s1SuElI0lL7ZOKpKiuQxKyk=;
        fh=PAKTvKqRsTOR6Az5HURC4SQqQOxIhv11dhbLQKUA5fA=;
        b=IaceIwBd6viNVIt7bioDxSkXPMWYUaKG2GHxRBcK+8e1mMNz2+W0SlZaMPk7dNoy5S
         sYsJCp9L8KZ/2HJePWtMGlHUj6WA8Deh2YlJ2xVDNzCRFHjNqprlS5sLlnfisD6WaAjU
         oNeXnO3tjomyF3f+9nFJsj+M33orOvGtHZM/bcJWMnylI2nT7UgxW5ZQEyWoxasFTRvl
         6IHDqYeQ2ly0kSun6bJJXZolZvaVHMikRMay3M6u1/4YgZOySg4jxpSOPSS9e7DbaBij
         kFMeWNtufSsCOYjz3IOJvi1EhX6XFGMr7jEdFEH4mLYI1FZbIVkFvws1ZkYG3Vc/iy4z
         HRXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806854; x=1797411654; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y/pMxj4j5X7aWPgOt5X2s1SuElI0lL7ZOKpKiuQxKyk=;
        b=V/Cx7cWXNvrfsuOB3R/VrBjurlzLKPeObAVO5+KHIa1DAHMJgGowS0d8DU+2NyV4p+
         hu0FQ61lJE7PvIjM/K9TVP6fRHvjcFuosF4bo7qCk1RRZ4MnxZ3tvWQ3otCpa1rl5365
         XCVJ6ybmxvgzcaIen6QBSdbVm6BU9zbelmmps6PR2M03mtMRg3MCKz6/uWB0s68zFJ4D
         ScMgDVnDo1jiiJPAmrl1zcOO1+686zAsz0bsWVGvUBS7ejVuM2x9oX5MQf6/HMefqxXU
         MYE6e8WKh4fOGCl38NpLS6Af7xTJgX4njKDJAsAhCbOrAl53U3pVvrU/oC4uyfVlqc+O
         wp1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806854; x=1797411654;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y/pMxj4j5X7aWPgOt5X2s1SuElI0lL7ZOKpKiuQxKyk=;
        b=B62JnVrLV5ookCdnWIR2eBKCcjUv2I5RUKl6obCdlCZUssNj0v9ZwzwtPXa0wPUBV7
         8xZiJ4UCrzb5TqgKGTI28PzDqr4OqaTMWaE9Co2exFopAmXRX4UpbDLFpPT4bN/sHmAJ
         D5jB+/+z6ZmsNpPyXVWmIdMibhtdKr4lytHkveZLbGebWVReMNTIFrqCLWmQezmj8G0S
         mVCv7+IP9RIBosww7yFjRU5jnGdQH61bJZOFnY7hJXTJ8ZkxumYEH4/l1VojuuOnf7K8
         cTDfBfGVzT990+G5qtocjcEQvXAA1nOaXJl77AJ7hBO5YGY4+ysM1XFEKNh1vwq0sYlv
         V8Bg==
X-Gm-Message-State: AB4q+uG9Gp0B+pfXwzz7NtaiB0z0pQy01XiT+swUzGbATgW6vMNjhBk7
	RoumGcTstE/DKKf34IWi6CbElanppYSqh3VRQ0bPvHGq2ZSQiO3sazUCBa0ZzpGC5Yjr29BnE94
	r6zUIjJhZjF4ItXqss+wVpTQhSsD6Cz+rFFhWpFCcWgLt
X-Gm-Gg: AZFdTZf4NHT3qjrerEoZGzlfJ0Y8rXccy5ftAb3tZmto74hRHGw2YP/JMW5NED2zzfv
	asxgsOEGgk2g0eWXG+LQgOodG3mWYRd4ianLXCAA7IPhqDknN8hYW8cMp7tGSr3+HidcScRf3rM
	UKRZNH4n67987eRGx9X3ZimbrbV0rr1CIPWPBaI7sAPrA4tbJhV8mtKwQeW7jaHgOXz+dlsC6aB
	x3cDl3XIzs2JSWejXm/9/2knJuNj1L2aHinY6lOAWe7et7K9xYDpvNm8/Lg5mv77DGHWl04opMC
	zjRsF9BfrKOnQJxPklAA7s8eFflcEEcbPfweTp7UuH/FmZfJz4xdglmp0DEGWjifTZoGVCvb0OA
	8pxN/dY5qbSNcnuEgu318CMGoQBDPxWEQ6dU=
X-Received: by 2002:a05:6512:61a1:b0:5bf:b74b:3fb8 with SMTP id
 2adb3069b0e04-5c3b4bea611mr509582e87.22.1796806853500; Wed, 09 Dec 2026
 01:00:53 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Kestrel True <gperrintrue@gmail.com>
Date: Wed, 9 Dec 2026 01:00:41 -0800
X-Gm-Features: Aa3M54qVJ6MiL6Ns8I_jfYFd28wOexZNPi9YeqU2J4fnmh6p8Z--SiVuTpjnzr4
Message-ID: <CA+EOWWcZSZt-qFcV2XX+Q4UoKADwEToSRu=in+06Gx+vdH7iRg@mail.gmail.com>
Subject: mt7925e: TX rate collapse and auth timeouts on 7.3.6, clean on 7.2.15
To: linux-wireless@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, lorenzo@kernel.org, 
	"sean.wang@mediatek.com" <sean.wang@mediatek.com>, 
	"shayne.chen@mediatek.com" <shayne.chen@mediatek.com>, "nbd@nbd.name" <nbd@nbd.name>
Content-Type: text/plain; charset="UTF-8"

Hi,

I have an MT7925 (PCI 14c3:0717) that fails on a 7.3.6 kernel and works on
7.2.15 with the same userspace and the same AP. RX is fine in both cases. The
failure is in the client transmit path.

Bugzilla report: https://bugzilla.kernel.org/show_bug.cgi?id=222403

Symptoms on 7.3.6, 2.4 GHz ch6 at -52 dBm:

  tx bitrate: 8.6 Mbit/s HE-MCS0 HE-NSS1 (drops from MCS4 51.6)
  rx bitrate: 137.6 Mbit/s
  tx retries / tx packets: 53681 / 33633 cumulative (160%)
  during a 25 MB download: 14835 retries on 5757 packets (258%)
  gateway ping: 5% loss, min 7 ms, avg 968 ms, max 2747 ms
  kernel log: "authentication ... timed out" then "deauthenticating ...
  Reason: 3=DEAUTH_LEAVING" every 10-15 s

Combinations I tested:

  7.3.6 + fw 20261016 (patch 20261016232915, WM 20261016233029)
      the failure above
  7.3.6 + fw 20260813 (patch 20260813113015, WM 20260813113118)
      worse: TX MCS0 8.6, RX 17.2, retry delta 60%, 25 MB download times
      out, ping 357 ms avg / 1382 ms max with 10% loss, 5 auth timeouts
  7.2.15 + fw 20260813
      clean: 5 GHz ch40 at -67 dBm, TX HE-MCS2-4 103-137 Mbit/s, RX 206-310,
      retry delta 6%, 50/50 pings 0% loss with 5 ms avg, no timeouts

Other things I ruled out: the 2.4 GHz band fails the same way at -55 dBm; a
phone on the same SSID is fine; power save is off in iw and NetworkManager; no
Bluetooth device was connected during the runs; disable_aspm=1 makes no
difference (still MCS0, 46% retries); the AP is HE, not EHT, so no MLO.

mt7925e srcversion is 63F2C6F5FB89F760599D50C on 7.3.6 and
219EFAC86DF52E6004E3B01 on 7.2.15. Both kernels are built from vanilla
tarballs with mt76 unpatched, so this is not a distro patch.

Is this a known regression in 7.3? If you can point at likely commits I can
bisect between 7.2.15 and 7.3.6 and test specific patches or firmware
revisions. I can also rerun with tracing for a specific counter.

I have full kernel logs from both boots, the config, and hardware details.
Happy to attach them or file them in bugzilla if you prefer.

Warmly,
Kestrel True (Kes)
