Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.12.148.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231668;
	b=OlcmVlJPUrkxe5y1Nk82y+pOb1QU0iBibOQXK4lCYxqZU3Tw4GzdobWYdwl/Qiw3s3Xm
	 gA4E0zFNouPvfT1n5JFqeP3em3lhBM2AGQHLGByeYzQOUJ5qSPZJKzErMtk9wZ8D/P/GA
	 zfO1N9Na0EVhau5vduLT2A1h9qLTPbLnck3zoMWCZo7zCjO0qojKvGPuNID1xf8uQoyBv
	 05niL60A6MpYyyUgvYKEIiE/DvU29YkIkmvAWRst0UKcdrmg/CwKTiwV5JdHuOh9QxxCh
	 +HzSH1gpGuGX+fL7lxzWyytlrl6AqQFOSE3hR3dzVq1ZlnYLNwplgAbVOKcf0lH/DXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231668;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=qXGtglh9dVe0SuXcTjkKDz6596XhB5kICyD4eL3QjnU=;
	b=qK+UU1LMxdQfnCR7Fe0IUDQoeBNOER6WKpTYhUkoXMdDcRmcKsvSp8aKaSv+v1w2biLM
	 HEhcSXKlaM6eknQI6AzSvgA3Iozn3KEXJrkQD64EA1qXQ+4fN1A9hoEcc1tG44Cj/RPtY
	 wGXjDt94vKVFvpJGJ9lgU09dF1DaHDGlRPVgDwb4c7k7cjzfuTeemgJH1FdfWrVaIgXCv
	 o/paacUdxZzFS0XOc+gYEWC9b66W13QeeS1DZX1RIaY0Dq/FHniayPJesK2x1fP5ypTlW
	 Dx8UVMAoY4yWDC5eomO/tC5tCvzY1oPDxyNPcfuLzeTfky/DI3TcKADHR3I+ozaWyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scm.com;
	spf=pass smtp.mailfrom=scm.com;
	dkim=pass header.d=scm.com header.i=@scm.com header.a=rsa-sha256 header.s=ext7dkim24 header.b=loD0Mx3t;
	arc=none smtp.remote-ip=49.12.148.225
Received: from ext7.scm.com (ext7.scm.com [49.12.148.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739EF606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 17:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 739EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=scm.com header.i=@scm.com header.a=rsa-sha256 header.s=ext7dkim24 header.b=loD0Mx3t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=scm.com;
	s=ext7dkim24; t=1796231658;
	bh=qXGtglh9dVe0SuXcTjkKDz6596XhB5kICyD4eL3QjnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:From;
	b=loD0Mx3tCFIgie71bu/7cPA3un5NDeMrOKF9N27GtxdYDYlADtERdkJOamgFxD7m4
	 1fJwMsF9xvjntl2JPNLEEACI6/lLw8E8YCxWqeRlIqnMSpYZl+DzG18AgLsSyX5gST
	 sieZ8YjTKz1PmoBI+Sgi/V7exVSbIpdlBl5h5fRvc+tp4ZanX4EGyR4ysKJKdmpxJ5
	 UmxrPMHuOP+22lowCO8fGh4fVSxvTHX1DyGQfNeQAXitxA63nZs67NcRpil+dcPzjO
	 u1dv8J1GVl68ESGSAW2E6k/PLtDDC7E5A1sTw2RBWnnu3b548GyL58Vqne0583Vf88
	 sBQqbNy2TLoHqqL5n2stK/LTBYlogU+vB0PD0jBLE9pP/95wtWtF36aRb8ob7itGXu
	 S8CHgcaSHtJDivj/jIWt2ufsIhaMzB5Om3b1n8WuoZ/g5tWuPyNQCJXAtsA6rxM3Ug
	 1RnzUZ+rrKRt0daUYI21+7S5XXFJMAK1WxYuVR3PjQfbfiJrg0ys11nnyMa2TPo54g
	 +p7at+DHdNdV2qNpthYddTC2g6cCF2hKCOWyIL1vZWtuojrcmct8kF/+mzfoB5fOqK
	 bdYAWQmCvJZmc3RjCnXG9nzxUbEBSV2tGKIDCEAjp1GVCIljVhAolKBylPm9xNQBAy
	 X5Clx33vI3MdUi3f1nJkaWks=
X-Virus-Scanned: Debian amavisd-new at ext7.scm.com
From: =?UTF-8?B?VG9tw6HFoQ==?= Trnka <trnka@scm.com>
To: pkshih@realtek.com
Cc: janderland@proton.me, linux-wireless@vger.kernel.org
Subject: RE: wifi: rtw89: 8852ce: firmware crash with v0.27.138.1
Date: Wed, 02 Dec 2026 18:14:16 +0100
Message-ID: <9sRkhQDVS0Wx1NZTchjkOA@scm.com>
In-Reply-To: <cdea0ca0e1f3435fae220b1a624adb98@realtek.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

> 5438c1e3225effb71f6648ea91454635  /lib/firmware/rtw89/rtw8852c_fw-2.bin

This seems to fix the issue for me on 7.3.7 (8852ce on Lenovo ThinkBook 16 G8 
IAL).

Thanks for the speedy fix!

2T


