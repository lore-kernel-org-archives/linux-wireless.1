Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637825;
	b=Pq0+LBw/DaH3KBu95x4bVX7i6eCwkyTHRAiUBhv1XTQ0VRlGMQuHEYNaUM6M36RQ/Uwf
	 y9UnsJ+b2zVJQOj0TOQ/VpTXFJ7Ar/QuzKci0qtLPW5P24jUsVmkaJ3f/g7JroJb+iH0J
	 ebQp2ooRhodjYgyG9+mOKBmYl55fshK3Lai8qPa47ZUUX/OI9ZEKU31P/Evfs18MhAxdE
	 +u2DJEcc+iK4Ce2s3YE7Wk6e4e1j6YOeEsm4dSPV+LqHo+hvQJuUh6FcGB1hxLIZx1WSE
	 q1BQHVzI7t7j+c2wOs9ySM2PaPuffXqUR8IoR8NiwuDArnvbApru1B41pDSuhrsN8Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Iokc2MyTOjJHhQaLrJIsmjMa984YWXfAz94ExxTv4jw=;
	b=u0ZN+lS5+/utJtwGFRiGfKSgz6msx6aJ2xOnd687ZFjZhr4HIs579gDbvPjnOEyfZOvw
	 NTcGEhemhILSVrbtHkNS435dX8EeEbBQ26myhzVj6OCarYbYixdLC1zaps5oP2lNDTLCf
	 JW0W8e/JdTHDX2AIH4aq5Ih28eci0QLOvbZqg04E+66f2kQ8zA0uHiSp60Ur1qmvPMILc
	 p1qfEETmS2Csbn+W2PW38nkYVwwNZ0bwEkPM+sIo96u36LVGB5ZBk9a2JJ5W8Gnjm6HBY
	 pBUO82ab+lIzhGdzpfaBAVDQL7Uke0B5rV3h1T2KwdZJqy8MzFNrXXxsCXNfwau/TWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKsfg8cX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198C0606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 10:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 198C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKsfg8cX
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b503e2a87bso28106467b3.3
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 02:03:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796637824; cv=none;
        d=google.com; s=arc-20260327;
        b=a/uTPXczzQmEKLTESZnYf993K1JLo6QQuqNP7DcC35SXcsmWONOWL5wH1RsDuZYdWJ
         m2hrLPGiGG/nuWjdUIzMsIQsv8NWO2dEHNkjBh9+F5dg+pSVTrmTu1b6rEcpx9+iR/ED
         xdfJHt7614J5BvExMlCevpih0uk88iJiUNVo53lgl4lHN6ifh/k9zS+iUw3+2YvA7lSY
         4vLQ0jn54Rig7cBKKqnVI82IvdynEoRLrmIt3yR1xD/qMMtzOGqZ81UeY0vjgPvaz47J
         EOHjJx9BPRpQfWI1mMLplSIm0pIT0o4sVh5bExVj/h39Aqy3B8v6aw7NN8io/Nqj9pR9
         pXJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Iokc2MyTOjJHhQaLrJIsmjMa984YWXfAz94ExxTv4jw=;
        fh=z+zWo/LM8Lg9Un+us1cHN+RK+uJfALQGfk2Ksg+XbUY=;
        b=bZGdNd8vALPewCkNi3Z0k9zeFd36Z7O3sWiQEtk8A1wtQIURgjEfFsNt5oluLjPwBE
         e+ZPkjl7SBW50EOVu1v0zxmF51hJ2WXXB7OFCbvS3l71VH0mNWRyaSDLzD5KCObdaPQR
         H9WjI64CZbCKAYG+YBEQV3VLzCjlm4CdwwxjEM/x/niR856+gQiqQsThkjoKtv9A6hHN
         l35pyWqGBRsuussu8rI04r6M/s+yith6Wwv7deOmew0aIHu+2JX2/s9aYyXiKb2iaQVh
         NlGG/3V5LgqLNC2E9nE0XD21UtN3X53jedtIp8ua1c1T/CqdCd6jN/KPc73FvZ7/QuiO
         vTcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637824; x=1797242624; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iokc2MyTOjJHhQaLrJIsmjMa984YWXfAz94ExxTv4jw=;
        b=jKsfg8cXqxwISg4WIZaHmP4V3sRkx11Pcv5h+DDfo43b7Msa+AmXLg3Ji2dtfj+aRr
         DdaKZpz1FNe+hO5ak4n0wQAbGUWCH3e+vnMpvZWzuDm2IqTMBDbIsyr6RoIiE+KqYEAg
         eEYlK+Gyk6OstEeiSXzxxmAOaBUGYaqZgruLYRxACRPQ2IYhV25PbOvSC6iZLvUaLSX9
         LM9ZKiKXUtCrZWY/mN9gR3gK5Tmz+OZkuS6D8g6aONyfVuP6ye9dXMOkFIkFVis7kNqv
         CWjnQWc4SLlAX7ePw185j2/MlkP8SA5iOTNhZcjRNDPYN9Wc91Wc+bh/UvkTUPW74C/Q
         oxHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637824; x=1797242624;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Iokc2MyTOjJHhQaLrJIsmjMa984YWXfAz94ExxTv4jw=;
        b=d478l5et19wXv65Ow7TIkqhI8S1pSNmITQRMyt2xEFpGy4G4OPI7jyykp7C0UJJr4Y
         WPSjvIkS6h1lOEx/1ctN+lHXjSOrvR0nn+qAriTD0rHRSs8abvIgL3QDwRjYJXCvkipF
         luWiwRy8JoYPK6xn0JZ9P3bGFxP1dFZSYaPVFEuQU26XVm7ti1m5c2fv+R/MNesqKqej
         UsmAfsRhqmNS7fCs7g6NUAdIzXP6eYAKObxZX75ww2wMBoStD9q1kXTmpmNAITQJEiTh
         SXenDRwbJmxww4bI7TzurCHRUdCchjZsH2eRiafD/2lxxLP2W0kZb3/MNW2ZQitszxei
         ExOg==
X-Forwarded-Encrypted: i=1; AL+hErGtJ5efhKoDizP7fzAdqc7hGWqsj3/W6+c5/5V4z3dSGOSIm1Xw3mc6LMbdBPVtn4Rbhla385paTp4ctFMCPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMkyYPu4cA+Dg9qTOH0Apnm9lIYrV0Np14bJvChSlEmeUalx8k
	yVnouy2q3PC5a1nsRT1lrGpTBT2Rs8FK0XxTxeifgYc6yaaDgvIgiCzolm6wkuJHEAJ6c8O3PXk
	wMRCjATGjYjAol44IJ/C1wUFW6ncr9ytfpw==
X-Gm-Gg: AZFdTZc5CS4wiMuVRcyMaJrUwF4BOqlU+zMao9iD1t5u63xwMltf9QuJeAlZvfz28ma
	6X9sEm1IoHkS9hbg1NqfHe3NDuDWkE6Xp3aDIYbCf2vpr6MkGJFEyqWfiesX3Pbh8kWeFw0/TfL
	rBSLj95O+/UVxFKyqvIU5libjOy6LLS+yZnnBY3zUUSDzb24vlizfdvgj13pUGw1jpiAuit/Zvu
	9VDU5HIK+YrNuFOeHpipz0Egxfg9YCQ5imWO5nkQZYwcs3p2We+vneNU2h3NrbYAyM5yXiNtI9T
	rtf4qRsTmgjKueN9eezIsEBbHgBRtCrVJHCGcC+4JHRT77IU08aAIWpwMG9lsIzDum7QP5u4fFN
	4xFo1pCpYSc5CTPLuJZz80eJ+AWIcNEP+KQ==
X-Received: by 2002:a05:690e:4848:b0:67d:ae91:a650 with SMTP id
 956f58d0204a3-67f7242d352mr3393356d50.35.1796637824119; Mon, 07 Dec 2026
 02:03:44 -0800 (PST)
Received: from 16659893159 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 02:03:43 -0800
From: Steve Meek <stevemeek82@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 7 Dec 2026 02:03:43 -0800
X-Gm-Features: Aa3M54qTB-lF9jEZsShivujLfWb6zvqGKThcwb_6K2k6bFOPrr47pc84tQ9Vjsw
Message-ID: <CAPzME4bFjaZeyHS1hdF5meDOQp8=mEwF=2HGxiFo6D-MpZTx1w@mail.gmail.com>
Subject: ath11k: firmware regdb missing UK 5725-5850 MHz for GB
To: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org
Cc: Jeff Johnson <jjohnson@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

With country GB, ath11k does not offer 5 GHz channels 144-165. The
firmware's built-in regulatory database maps GB to the EU ETSI domain,
which ends at 5710 MHz. Ofcom has allowed indoor RLANs in 5725-5850 MHz
at 200 mW EIRP since 2017 (IR 2030), and wireless-regdb has carried that
rule for GB since 2021. As ath11k is self-managed, wireless-regdb
doesn't help and hostapd refuses channel 149 ("Frequency 5745 (primary)
not allowed for AP mode").

I see this on an IPQ5018 router (Xunison D50) with both radios:

- IPQ5018 / QCN6122: WLAN.HK.2.7.0.1-01744 (2022-08-04)
- QCN9074: fw_version 0x290b8862 (2024-09-23)

The only way round it at the moment is to set the country to US, which
isn't right for a UK device.

For testing I applied a small driver-side change, based on one already
used in an OpenWrt fork. It adds a GB 5725-5850 MHz, 80 MHz, NO-OUTDOOR
rule on top of the rules the firmware sends, only for GB and only where
the firmware doesn't already cover the band. The 5 GHz radio is now
running on channel 149 @ 80MHz under GB.

Is Qualcomm planning to update the firmware regdb for GB? If not, would
a driver-side table like this be acceptable upstream? I'm happy to send
it as a proper patch if so.

Thanks,
Steve Meek
