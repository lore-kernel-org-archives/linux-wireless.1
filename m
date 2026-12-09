Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815450;
	b=BKaMwMMdNsIBr2s//+IAhQD7wnkAXxJ0CkEUIb5goxyCL1F4B89s/0O7uRO+Ow27dTxH
	 IjKIhJCymR3geAFqxFlOfc0rRlcOLvdnF12AJ8jMkXVP5w9s4MRH0HnZvdhNkn6csAo+j
	 PPsScsM4Y7cK0TPH6Zdpp73Y6KAsrSlJyWNEfGMqEagepTa5IL6B08p2c3P1sZsHMNn8N
	 shR+rMjoQtLZfedzxqcsbGGuBnDjwAm32+tRX7cKLMuzeZitI5bLVA3PxmWGT5gOQrF7y
	 0AiAC6Q3itcdyGQU2i04csj8lZS40DffD1VdJ+oIqWNobKA2gaE3U5I0bZMTq2iwXjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
	b=jMWn3FiUis2Ce6poM/fIzdfl78gd6PqBh4vqvm/eYUuOzyBdZ/jSbw7Z/7X9E4/dqMkO
	 m18FSQv09xE2cgi6mCa/i02cLkDBHZgovWxn7Km9yAjv3VyNpS+FnTuGlNHifJW/0n10b
	 RmbvJuKpk1V6fJoo1gChUzSnEBOdh4rP9PhjGwdMJ97RF+o57+HFZAJ+BJFCCRpwEcE5z
	 +td/+2U02ryYkEsDTAFMgO+j0xfjKjinzg2i5yHyPzaZHQjRjqAbvUs9MtFCVbQwLE3im
	 O3Rmqsvr0cZifoI9yq2rhbG0uOZREQNnR9sBd9rL98oGaSzIhhisAgyiB7OVswqTdag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nagashi.ma;
	spf=pass smtp.mailfrom=nagashi.ma;
	dkim=pass header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=IzMUBfkB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C46606A33F
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 11:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C46606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=IzMUBfkB
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5198302d38so120055166b.0
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 03:24:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815448; cv=none;
        d=google.com; s=arc-20260327;
        b=PFwQh2nVj/WGrgSGB6v/8zg9DcrUX8h0Knj5AKfJKnJp39ruPZXgrnzUZ+cQWA8nwt
         t+RzhU8BzSWiv4XdAOsRldUs3qmIKpRtcFptAKpt3iKUG0ao2Q6I5HKajoZ1peGyYbJL
         dnkyKAb+A9HYJIBqkelYj5a98Hyxx3jeo/PVMxutc2WTwHterVqvs31fsPgNn6bwr8uc
         X/1+3Utrk4pi9je+2Z4aDyhnexoYeZrm3LT6hhgD49RVIKZ5PVR2MjMK/WSg1ABoCufd
         xs7kdiMx0bgnEKpvMwQSoBUEEEzP4jaQ11BJeoa2QHakMvWxijvK2gCIdxio+QdyIex3
         vM1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
        fh=7r9ECuugAP7mPJKtVXZ+ABRLFlWoeH3GeJQvFC9n4EQ=;
        b=C89iHDr/BKvvRjE6v1woc/5h6iCQE1XCk3WFV+GLQ7iLGppm8J4HKIcRggPKkJNTVq
         NO+UKq55t+kMnASiMExGAK/ZrAp6W1GRRoyun1nrvj+avCSUzl01dGMBH5LG1VBMqZ8q
         duN5+sz2naAxYdD1EUMxmUo7enGjwJ4WxmZieRzQ0z7Y+fnPvTITQ0AzRVGvQy59DnKf
         8ixuzfAqs3kBcMDYF5a2HciZN0dk5MXOelwZ0xS+189c99iRdR+zxzQ0rAqeZlT46sC/
         TYkCF+c70stSyQVRE6q5nwHbyvm1zUJmpZ8Ow956GHjRP7cvcKUEYGI+cngDtzLk9bRF
         RQdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796815448; x=1797420248; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
        b=IzMUBfkBkmIS6/7z2X7Yafz8jR5zXyGMgr2GPEYFSBGkT6/iN+TU2aHC4HbgD48Bxm
         dyGTQm0DzihiyfCv6+SaQdepY6LA2TJf4saXHEg4jWitR71ja/Z/CtsTls4t4N2tYoUp
         DgGOrsAwLA8lMQ76iYySTAEACAiIHEOQPufo4SRn4/SXBGKgEoer1PeTCHEc6xKwz0Nf
         iuSqfRcw9fkzPyDySInZdXgYJneC+J4jF56OzyNc0r5hu81ABx0mry1B815MicmRFGEE
         e9be00g2reEmQVeqV+WCg4R7sUDEiY2VMEFzeB+HjFSRKATpYB+k5MnaJ9qaQ1fHTaNj
         IpXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815448; x=1797420248;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
        b=E36P6Vgtr/N4l4DC9ZHwJjAgTzC/E5PR704cBSFWyUwqRgbKEE3IKi8lPf1tW8QqtO
         4H8lvHAmTsW6zTDxt0Jf0wtD+nsrx3uDGSw/i6MVJFZhoq5SWIRtutkn3JeXa9yXWdAc
         8Z/DyT8cTDaKxQ8GD8OwdZHiRAH4/rK+fSzkX/sohuvWbHcebvhY7I4UWg8AgnqeIIty
         C8lf7t/oO1WqYyBtupwFZEduUDTMCpuvCgM4tvJwZ425fv37pPnXJ8QMih/zuycAltsj
         cjecxug5CvBxmw838cdu5tyVLTOoZ0uZMSKH6tJ73IYjDoryuaCEOGpeWVFzxeKgogtz
         GoYQ==
X-Forwarded-Encrypted: i=1; AL+hErFfvQktVOn2+GfPABw/VzJW9gNWSgdkfJKeAYN8IgznyiTMBjP0h/koNZQ1JhbPGbwsbVHupn8vidyZvhUIEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgO20Wmn7Gf/9QSRd5NCo13yU8oQslphCJQl+j+/SE/gKJZVvR
	rUV8ljZ5XQXuoY1f8DVaHSZ6JAE0GCLlofToJ0WX7vESbWfnYVt/1/y92YILfmG29qob0DuOmtp
	XNOh03gkdR1zXgSMUtF5BuT+hXzzfzRSGnxuCYIzM5D0vITKv37Ekn5q2
X-Gm-Gg: AZFdTZdGlGAaXjaYg5BtPsyyCKXBgTKh+H9l4FIRzeoXno2//gDb/GR717YA8ToLgE6
	wV5ZnqVgSFUZCb40k1jl8tVz3WoHBhMH9xTEAtOP4qvUpzgGtWgAQA8rh/i6YQTGku8nw+v491B
	tgTSzeMw76CZuKbDFZ3FeuAKWltBHv9AbxuTwnSRjDs3U6DvbxQbeO5VjqKZGOWq4Snd1J+wjeS
	FjPcMB8+MmLjht6YaGfXAF1xiragNR02dK6uFBzmUu0i0lLmAgL5fhZBg2RZ33kzOddva/wnSAT
	yHhqhas9/lb0pkO8x/M4mzsflnGmZx8cv1MtuzzxlfgpRL++EqSrpkAq+qiAvcpSTTvtEuKu5t9
	mzJ2+Jk8qNePmbLvxP9tVOlBSmoIWT5IBRJV6Ks2Ff5qOBEj3rfUZaW7Vx7WGYHbs4jg5kHg6Dd
	2d3k4OyGHZoLE2oLLK/SasUk3AXDfEwWT310wi/lOvJ9SoXJoaUZ/5zg==
X-Received: by 2002:a17:906:9949:b0:c55:53cc:a873 with SMTP id
 a640c23a62f3a-c55965f799emr138285366b.38.1796815447707; Wed, 09 Dec 2026
 03:24:07 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-1-c847697b3558@nagashi.ma>
 <CAFEp6-2xY_gM=FRUp3R30TZ-NgT=-eYnyz_BPE0vxEenv+202w@mail.gmail.com>
 <CACB3TCKq--tdL6j+uGR_dxGdy-gHxQhY8p0h6xxqi_4Fd3VEOQ@mail.gmail.com>
 <c45bdcae-63da-4552-9e35-59ec6a71621a@gmail.com> <CAFEp6-36Fc15uDWSR=v+xCMhERbkhggZOBoEFTF7pAcRLz_vFw@mail.gmail.com>
 <CACB3TC+NVYPbNKeOu9aAnRaCUTTon4PAO+kp_QbLqL6qd37aeA@mail.gmail.com>
 <CAFEp6-0AJ3uGn0pR7y7+PLhjf6AMYb2aBvPpq9J3QFRk9XJv1Q@mail.gmail.com>
 <CACB3TCKw=BCtRpJQ6N=moO+qpVu-Zd+J8LfV6S8pX1JiKS5+7w@mail.gmail.com> <07b8af3b-53f5-4ad1-a9c8-f87ae90ac188@ixit.cz>
In-Reply-To: <07b8af3b-53f5-4ad1-a9c8-f87ae90ac188@ixit.cz>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Wed, 9 Dec 2026 20:23:39 +0900
X-Gm-Features: Aa3M54qBhFDtUF56hTUDCkbIL5-IBZpZ7-L9JJVNj4cZTIyaUQkhIqkGDM-PuG0
Message-ID: <CACB3TCJJUMYsy=npEtv6ZHb43YpwRtSWVUVesDHN91ZK3GJXtQ@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
To: David Heidelberg <david@ixit.cz>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath10k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Fabricio Akio <fabricioakio@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Tue, Dec 8, 2026 at 6:13 PM David Heidelberg wrote:
> Your patchset is applied on sdm845-next [1], in meantime I tested
> Pixel 3, SHIFT 6MQ, OnePlus 6 / 6T. I guess we can assume it's safe
> to enable across the sdm845 grade HW.
>
> [1] https://codeberg.org/sdm845/linux

Thank you for testing on all four phones.

As in [2], I withdrew this patch (1/3): as Loic suggested, the PMF fix
goes into firmware-5.bin as the mfp-support bit instead, and the
qcm2290 file is on the ath10k list [3]. v2 of 2/3 and 3/3 will not
include 1/3, so once sdm845-next moves to v2, PMF needs the bit.

For the shared hw1.0 firmware-5.bin, Loic asked for a test with
WLAN.HL.2.0-01387, the wlanmdsp linux-firmware ships with it [4].
So, a few questions:

- Which WLAN.HL firmware does each phone run? dmesg shows it in the
  "qmi fw_version ... fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HL..."
  line.
- sdm845-next carries 1/3, so I guess PMF was on through the driver
  flag. Or did the phones also load a firmware-5.bin with the bit
  ("mfp" in the dmesg features line)?
- WHENCE links the SHIFT axolotl wlanmdsp to 01387. If your SHIFT 6MQ
  runs it, could you test the shared file with the bit, on a kernel
  without 1/3? Steps 1, 3 and 4 of my test procedure [5] apply, with
  ath10k/WCN3990/hw1.0/firmware-5.bin in place of the qcm2290 file.
  The file is your 4 November change with the stock timestamp kept:

    ath10k-fwencoder --modify --timestamp=1539237028 \
        --features=wowlan,mgmt-tx-by-ref,non-bmi,mfp-support \
        firmware-5.bin

  md5sum 7218bcced78fedb354472ea6c6510539. With the stock file, dmesg
  shows (crc32 b3d4b790):

    features wowlan,mgmt-tx-by-reference,non-bmi

  and with this file (crc32 eda01cc5):

    features wowlan,mfp,mgmt-tx-by-reference,non-bmi

[2] https://lists.infradead.org/pipermail/ath10k/2026-November/017439.html
[3] https://lists.infradead.org/pipermail/ath10k/2026-November/017492.html
[4] https://lists.infradead.org/pipermail/ath10k/2026-November/017445.html
[5] https://lists.infradead.org/pipermail/ath10k/2026-November/017446.html

I worked this out with Claude (AI), and AI helped me write the English.

Thanks,
Shunsuke Nagashima
