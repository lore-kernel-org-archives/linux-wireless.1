Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049628;
	b=fH9Mx3nxqj/gnAQwPu3ue3aRJtm/aH9IrVv8vxjAyIoozRfav9DoSlFKpnHVpLrwZfB8
	 uXFhFwm88oPOcZ4SDByBrDINrmql+Ly/YtfaKvCW+f1HFA7ODSBn4rV8Zuv+Qqq++srHO
	 nR7r9WyswaoUtVs69b8I7MjN+aY4PVAXVA6me+yeJPXgGt6uLcvW4Mh0ktQzHa4pvoMag
	 PRla0B4pVCIjb6HZxBMoAh4qjD//7MSbLFRng3vPS6pEMMpgnw0ZnT6DFt6rfXsgxXOJ/
	 WKVN6VG4lbKK25fkHwoyx3KilIG+d4ZsNOP+CCLBirniF/r+OcEmbEAF2IUyHo3CRag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049628;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=JmTm7GgTS9h5iPDzGCu/82f4B8yHyPC0ahuSDvrI9CQ=;
	b=slI6cqzsIaXDqH71tzifsJpgNDaqjBXSbIG35Y9wj0KGEmQ0nTggUW8bjVCDleZTK6IO
	 /SQTKpBGU3O3tgBuJrG2jehFoMzUXY2I1WK9SHEqVoD5rMNeUxeYkOG8zLrHO3w9QS5Aa
	 /QJW8Zv8KlbwNBmKwQ79VuWjEAMs++lYzgNpsgX+oV62xhVCUen5T4zXKvV5zA1qsMAEN
	 vBvyFy3kZmlXzDBEUsIKGnWv5ivZMcg9SSU+zQoDbEcKB/Jf+WeThk4FMkqn9p3QtwRO0
	 ntJnZjwxGamadK+Kd5k8dvWc0og3kmeRBezvhKV95Sx//jw5IuKszxNE0zq5jgT/dgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HpYquW7I;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A56C606A687
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 14:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A56C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HpYquW7I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=JmTm7GgTS9h5iPDzGCu/82f4B8yHyPC0ahuSDvrI9CQ=; b=H
	pYquW7IVMURiRTts86euLsv5Eof6FkOCyNrowkL/TeL/dM7NLFHADAbNWLE06La6
	DPfWq7EcgdjCbOaC4RMFAszghDkEZ53Cji9Tl6fI6K4p+9C58vUyW1swk+UZQkmb
	ZMiChm2T3uUgQtriIDugjeEoj/bHwQx/FHCALXosQY=
Date: Mon, 30 Nov 2026 22:39:42 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: andersson@kernel.org, kvalo@qca.qualcomm.com,
	wcn36xx@lists.infradead.org, linux-wireless@vger.kernel.org
Subject: Re:Re: [PATCH] wcn36xx: Drop SMEM state references on registration
 failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <CAFEp6-2e0pCLZfWnZX6_ZLvD9vHRkivGWRk1h9twhiW+M+NTnA@mail.gmail.com>
References: <20261130044146.2202310-1-fuwh1120@163.com>
 <CAFEp6-2e0pCLZfWnZX6_ZLvD9vHRkivGWRk1h9twhiW+M+NTnA@mail.gmail.com>
X-NTES-SC: AL_Qu2SBPyftk0j5CidYOkfmUwSj+s8WsO0vf4i245fO5B+jCDp9T8yQ1JTD3Hv8u2dMg6viz6ceRtS1dRYeIdyQ4QNO+4fjFF+Z7omziRM0al0Ow==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <4bf15c0c.a898.1a22ce5bb0f.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:aigvCgD3Xx6uig1rdv14AA--.4276W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7g7ri2sNiq4zyQAA34
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLAoKQXQgMjAyNi0xMS0zMCAxNzozNDo0NCwgIkxvaWMgUG91bGFpbiIgPGxvaWMucG91bGFp
bkBvc3MucXVhbGNvbW0uY29tPiB3cm90ZToKPgo+VGhpcyBpcyBkb25lIHRvIHVuZG8gd2hhdCB3
Y24zNnh4X3BsYXRmb3JtX2dldF9yZXNvdXJjZXMgZGlkLCBzbyB5b3UKPnNob3VsZCBwcm9iYWJs
eSBpbXBsZW1lbnQgYSB3Y24zNnh4X3BsYXRmb3JtX3JlbGVhc2VfcmVzb3VyY2VzKCkKPmluc3Rl
YWQgdG8gY292ZXIgdGhpcy4KPgoKQWdyZWVkLiBJIHdpbGwgcmUtc3VibWl0IGEgdjIgdG8gZG8g
dGhpcy4KVGhhbmtzIGZvciB0aGUgc3VnZ2VzdGlvbiE=
