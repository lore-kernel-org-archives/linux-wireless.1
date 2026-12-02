Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201493;
	b=ATD7THE0XQXawS97tWjZ1oS30vaMyNjxzEOwzBSsu87VKLhrrbKhjQWyxMhMJHIgb4uH
	 BsiHzPSUer3rhu/WYo5GUEGA4wN/7ciamTNKL5Hh+dyq7GvD6TofdM0jafsWaLCZ6XeVt
	 InPQzd0YSNvu7DYppshi7laC8J0rO6ZGXnvDcxrLtRiKMTQOX+nEO/qLKO5GfY6QkniK0
	 oA7niEc5A9pp+oGXNI3UWug1hwKuKDj2lK/IRH8f8azkqgzuodOg+/TSgsqYSIIV0oozT
	 9xNnt2+Q52Y2ULdnbow/UxSdTjbIVVfTtDOywqRHEK6KW6LfcY9QNhQGLt2QDVFNtPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JEZBk+zd/kRzMF7w7SlfRCruJnHGwtiFZu+mSc1N8k8=;
	b=fW+vBYRAklFr3PYS6hrO0dOia/wLFDx1rXQ3Q4JbAgVYhW5PniEZMPzGYEyUxox8uEYC
	 Sq4CBbkbcpCSsmOQK35gH/e7Gb0XFIIyg3Rs6UUFNMFBQPm1lrWkUT1tcHYMMrf39r1R2
	 M0zRHMfTL0rFITfH9z6RqI5CemlbQ4qqZFiFy0VV5AoYrDbUKyPiOQC1zIJAEmBE4GdvQ
	 aaIKqKORl3YWeehct8NZYxjGTXig3rFblorjmKXUCoiIwhG/YyHN6oPfb7F/Gn5Za424d
	 iz947kg1sYXbegLrRpksciQ3HPe4HAQBZVqHdFutQl1iUP2ZV9x8nveI3oLUD3AQDqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vvr/SjvZ";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678A3606A688
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678A3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vvr/SjvZ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1471279f8f.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 00:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796201492; x=1796806292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEZBk+zd/kRzMF7w7SlfRCruJnHGwtiFZu+mSc1N8k8=;
        b=Vvr/SjvZE35wOYRxCwhUA0Uxpg/Dv/BboIboQD4+Bkm6VPBMLqK83mIlpjx4abh/pS
         AtVOFhqgv2GYyOKG5F63FnHZwY6D8R2zG8i9nqMQEx8+RpzbAv3bsGWiPx5hjSZACcz0
         UKmk4oUeZZvm/4HY1QBR8CBEuJ0tdzqUQxKNLKNNXGb843FDJJqtKBLYgDlD4QLr6ncX
         g+LzqpkPhpcj3LdmKbWi5/dpAhtBXx6/D335UYQbL71zA3eGuhxgK57zYx+ZQlhi+n46
         cCmA2vl/8U5wwUghyNBtKBy+nUgi0ouxwSp+dFBtwqjh2hJdSvRv8L4R74Jfwa4KFlEI
         Gp/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201492; x=1796806292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JEZBk+zd/kRzMF7w7SlfRCruJnHGwtiFZu+mSc1N8k8=;
        b=DITX/QdfUs++2Q3kKZPw0Tf7AxqvF5kwSKhQDkwCpjKJGzEbM52osXuFSmxEmfF+S5
         6WIj0vTNx5pp7HnUpF7DYI8Jn/bnvP564z67jyVp8Y30zi5zrsN6znQrK/E/YW+yWjv7
         6Ov+uddM30bW03znfbSETmyRy2V92Co2n2Z22jB/LcLADb2CirXUQ8Try0YPapGc0t08
         +EACSs+fLd9UjBHbePQ6pipSFrV3pdAzy2Q9+vf4hIKGr9+3+/MKY+O01ICbdZlUECqf
         m0ZESiA3Liuxoik9/GzFa1CBCJZUKYTpX0dNHXQ+fC0+ipo60GBR72LvMx1uEBg5IhpA
         lCEQ==
X-Forwarded-Encrypted: i=1; AL+hErEBgSygW76pSvzY4oXii8fdW4w3/dGjqvmBI+1oHxYzABm7lDF9he4tbY/7z0G0hpWxYO1ab0DHMWzj8OukkA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZoQ20LOlwlN0gSMdhHchuJoidTBJk7G51eB46tFbEZ2rkZTHa
	XVyRV/X/NPCUX4QBI8r/1EUvrMh38jnzCBDTDXLYbuN3gOxBqhY3wieB
X-Gm-Gg: AZFdTZcoU4d4FO1wH3Z1Z8m54BKo8EyPHYGT3ruzg1ceza4+ks4JddAArAAMMWzz7eS
	0WpPpBCJpk89wdNYrlKb8Ygo2/mvzy+Vomy6ziq8S34sZ+HYr5ECMgoWETWaG5yENlbkgYGaf90
	ygm+cO0zz38fcpnBswf9FDckojxTDIU9yIXs9IiQ/KNpUCPAtsXPr+nUeI1ygv9Y9RoW94yATXu
	Jhng6L4zcji+mY/NcqRI4bd8iCbzFqgzIVHTmXMuzKqTf/YxKFH7lpnojhKB3oumoemVeDGrspz
	T5goVMS9+ZJkux3tu8SqQSornS7OdIFvomKWTgbTdN897Cv4ZlPRjlZbrPG2iLxSiH7GO1/ImJq
	5Glppa4cCV2dghF8sQUP3H1VqyUBanDBmOHUaMILjW4GkX5b14JuWZrPv6LkRjfadj3cOMiVyEe
	TUoW7ucCLwvadK/J6VhjOt89EzkEsu92D/UsMAUi6qrnntXcZFm3PLoQdwHeD85wONH/2iUmoQJ
	j6RbWcPZY+62FiUFf6zy8dKF0SuHIQmfkZJgYVl80HT7M1haaI8qcirpZ6HAzvvQbPUN0GAzcwR
	Yj4mlYwFk7G/ykVboCTmFJGBRD9QkcMv9RZEBIsuLU+GDimTWegCrO3A
X-Received: by 2002:a05:6000:461a:b0:491:1e3f:a427 with SMTP id ffacd0b85a97d-4abb4b84d2cmr70974297f8f.42.1796201491654;
        Wed, 02 Dec 2026 00:51:31 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm63125595f8f.35.2026.12.02.00.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:51:30 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>,
	Ping-Ke Shih <pkshih@realtek.com>
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v16 2/3] wifi: rtw88: support channel switch in AP mode
Date: Wed,  2 Dec 2026 09:51:30 +0100
Message-ID: <20261202085130.2525598-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <74ecd13d80ab471c9ed3089560a7b7a2@realtek.com>
References: 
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

Hi Ping-Ke,

> I think you can just call chip_ops::phy_calibration(), no need new
> chip_ops::switch_calibration().
[...]
> Or an alternative way is to not declare WIPHY_FLAG_HAS_CHANNEL_SWITCH
> for RTL8812AU. Both ways are fine to me.

Here is my plan for v17 then: call phy_calibration() after a switch,
and keep WIPHY_FLAG_HAS_CHANNEL_SWITCH set for all chips.

The result:

- RTL8822B and RTL8821C: no change, phy_calibration() runs only the
  IQK, about 25 ms.
- RTL8822C: phy_calibration() also runs the GAPK and the DPK. A switch
  takes about 0.2 s on an RTL8822CE and up to 1.7 s on an RTL8822CU.
  The station gets no ping reply for up to 1.9 s. But it stayed
  connected, at least in my test.
- RTL8703B, RTL8723B, RTL8723D, RTL8812AU, RTL8814A and RTL8821A: I
  cannot test them.

Do you think this sounds reasonable?

Mehmet
