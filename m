Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422808;
	b=hcQkuGHorKVWD3qKS1SLNY5agTWgz848K+UVpFyjfTBzs+/u29dy7BPrKoIxw1Yt9p8c
	 ZUx5/8QicRvXK6dd7uvhNZj7nnMpNu/vLvoqYONLJMbocQJ2unRqDRMgRYQJwTzRTIZXG
	 yxBdOYI49mA4gwmNIr74rf/eF4F/+8buuXGWOiZnJ0ac5cuW4SPcfW3njqHuM9W2yEGWq
	 /FdLt5bUQ1AZH8+HgdQgW3OY0DhNPwJSHHbVI/cTCyugWPQmnq2XpvG4CAa6EtSjRZtsz
	 mrMREOY0qAQWH4YDfiKv0+ntDWHV4tQokl7kgr8uIMMFYum9F5T+FtubGGi0xS2pfPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422808;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+7E/5f94yExfc60HJDd2UOcW1CusYCs1cKiC9ePUoI=;
	b=w0OsgAIAdoWECj4PjBtmydy2wl1m3TK2wCU5IfzBgyDBCUMLTDmwLgP6ht2mPbNOk1Un
	 gufviQ1zMpkWn7u1jpKGHJwurcgbuYc6NYTQTK7XMFFZ8wMJd8RuceHPWjDC7bdDpoqPA
	 1DcxuW7EVSx8BTxhLWfGSKlNVfp3GDRZ6Kr9+ZdUoxrb3Oqk2/ULmCW4efQhRg9AclV4i
	 uEJG3OfBaA12KsprIm+o2TMi/eMnOIYKwbLI/QlSHRSZzjxW5Pkj2uFmdgpOdXMf+u/tr
	 mk+1c0n0PH2tO+4z0l130Er95yoMNkWNYkgP2Fh0OCmGPTm+wHAyN0Uydx4sXnuu3tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=geYOv+Z9;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BAE606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=geYOv+Z9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=m+7E/5f94yExfc60HJDd2UOcW1CusYCs1cKiC9ePUoI=; t=1797422807; x=1798632407; 
	b=geYOv+Z9Sw/J+ivqDkXW3nC2nlX88Jke0sao6jOIDcdqnoq92WnzEl9DbTeeA4O3l5Xavw6e919
	Hm3L3ub+t9khX97L8n8UhCwjkUq2JHBbujbToulo2KReGiCHYL+0aJAIIOq7zg/jk+ClKcJ8Sd+Ap
	PMYIslqtNZA4hKcN9fB4oPwrYGiW1tL/o+kk8jODsmmkd45JD+IwUSbtsVbBS0fuvLodkEF98ziw/
	RUeVBH7Vr3KmBU4kWxX+gOuwLn+/cvS5luXUcABykd22h4eMeKKKYCR9jaGq8BzznmjEeY7huhQDW
	kPuCKs9OxAb8uovPq0UT5Zt/ERc1t/8a050g==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnmO-00000002Zck-0WCf;
	Wed, 16 Dec 2026 13:06:44 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH] MAINTAINERS: remove quantenna qtnfmac entry again
Date: Wed, 16 Dec 2026 13:06:41 +0100
Message-ID: <20261216130641.209bd9f9fddb.I460e81d3a3337b46f43faa868eae42b746fab8b2@changeid>
X-Mailer: git-send-email 2.56.1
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

From: Johannes Berg <johannes.berg@intel.com>

This entry reappeared in the merge, remove it.

Fixes: cf8d283d5db6 ("Merge tag 'wireless-next-2026-12-03' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next")
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 MAINTAINERS | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 8f6a5f822f4d..c9e129ea2a6f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23334,13 +23334,6 @@ S:	Supported
 W:	https://wireless.docs.kernel.org/en/latest/en/users/drivers/wcn36xx.html
 F:	drivers/net/wireless/ath/wcn36xx/
 
-QUANTENNA QTNFMAC WIRELESS DRIVER
-M:	Igor Mitsyanko <imitsyanko@quantenna.com>
-R:	Sergey Matyukevich <geomatsi@gmail.com>
-L:	linux-wireless@vger.kernel.org
-S:	Maintained
-F:	drivers/net/wireless/quantenna/
-
 QUIC PROTOCOL
 M:	Xin Long <lucien.xin@gmail.com>
 L:	quic@lists.linux.dev
-- 
2.56.1

