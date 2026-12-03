Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315817;
	b=UHG9IPfln4vAPzw/YVd42tDOUdu6WxnakiWWVZGp54v3zdLXXoZ75NUZvCr7UpnM2PWb
	 tw7rUsevS+B2X284WXldbvkN1YJbCOwO0hmAYjhrDZ/sYe+lmXwDL/8iXERljVoDD921H
	 kh0b9HeIecDwW/A4ZiZMVT1Hs9yb0eK+3PzBU3OBNy6P+l5cZdYLUyfnuFmlRjxX2y5UN
	 lQxlFzDq70z/AR5a6Gi1EGF3QviOBjTaz5S6FGD7yG5gfeOCrbo5HGmv93vZlecvYY3wh
	 8WsGe7m2LOZMBhpoWBb+xm/hl14e19FTmpY2x1/qZlM90x3lqxrKDxEkmPYkUHOtHlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315817;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m8kQXLBHFtXgUrZif8EUsk2bVuYLA8C93U8DZUYwjRs=;
	b=FHbAQXc+be6BbLpkjf3hhllDhDw5hA89vwMFPfF4w3uc6Hmf+Wx1Bp7bz4lTgGI5hW2U
	 Ta2pjbtccp4XeQNstTXagTsTNrItVV62CNxkrv6LijyqR590zXVgPNxLII6XZd0N8QHuD
	 9J5XCnfAAEw7tLIHX1f7Ixmg6fXSgh/tk7Ez+hm6UfbRjeSs+leTDQkVNSKAbH2DaMXtX
	 VxIku797aLlnlXhPaGR0GH26dMGCOscR99kgjAcVI+ARCdAZVza2vOqg5iA5wOkvk1kLS
	 UZvKi9wauRxI/pusZmYKkKZjlk7Y+qZ6wSqoMQilBP+VUodLuWXwjmxu2BhwMUnAPNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="L89/9Pgt";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Fog9o6Zv;
	arc=none smtp.remote-ip=125.209.209.46
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FF3606A32F
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 16:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2FF3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=L89/9Pgt;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Fog9o6Zv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796315808;
	bh=FgA5AMcK+2LF6MLK2OsWGJz4ECOjdQ6Keds7zk7rK/g=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=L89/9Pgtc+KbkjAbxFgvqjROUTpsrpS0GgBSZNPMGzl6q5SNAh8NQaoRdriK8euLw
	 kTTLbRLrNdHKQy2OrqXA9/p8agDWyDecmun/O1XydFEindwpJlgQKNeRxXoujCw2A4
	 EUZFUNRZE4iS16OZwNDlrPhvadUb1qZseNfTagWBWnd1eSxfobb5fRP1m8fkLksNPG
	 sUrcz5w+MEoSiaEF8olv/PiWeFfiycTvd1OQKcky/hQhjpIQ+9TQI0NxfdsBWtLFH0
	 qQ7Tiigeg5XH274HXcDuKrYv09OfsLGHKHE4uYICUOf9S1bQ4EwgksJq4zV+Sog/jq
	 Xmpzt5stDVK/Q==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id TefFgdHhT22RhPxnKuG-2w
  for <linux-wireless@vger.kernel.org>;
  Thu, 03 Dec 2026 16:36:48 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796315808; bh=FgA5AMcK+2LF6MLK2OsWGJz4ECOjdQ6Keds7zk7rK/g=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Fog9o6ZvO6wnrPjVihV2AgBtaNS3xgJOtG6NT/D4I89AvyuX86KlfGAFXA3/3lWiw
	 hMk6i/BYS101GE0jEcq4d6SHP3tjaOZ6Lm1YQgacmsWbRvXBJgtyM31AgoWloTGA63
	 bnUeG8rvcwp0yW0hb4os/FcXSTz073kblYtN2ac9Xk2Lu2mNzA5ckHmv1vLUB2PljZ
	 EgFm+9iYzWl6BWXOBtix+pLdXcmFMhcHIkUoh6/Mu6eqGu+9f8FwE/QhVWmRhPG/Zz
	 DzYYmH4GF5zH7esNXk/0Jo8IG8luyuWRin4kqHA0b21cH/l8SQicEe/G5KT7mpehCw
	 PNYJf39xDp40A==
X-Session-ID: RW86nRaLRCmIhLaSMxgpOA
X-Works-Send-Opt: w/KXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAFYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IZn/KoMlFqJZ+HmXKAtq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id RW86nRaLRCmIhLaSMxgpOA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:36:47 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Jaewan Kim <jaewan@google.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211_hwsim: reject a PMSR peer result without FTM data
Date: Fri,  4 Dec 2026 01:36:47 +0900
Message-ID: <179607207063.562302.2352044282308164854@skku.edu>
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

hwsim_pmsr_report_nl() passes each peer result it gets from userspace
to cfg80211_pmsr_report(). A result without NL80211_PMSR_PEER_ATTR_RESP,
or a response without NL80211_PMSR_RESP_ATTR_DATA, keeps the type
NL80211_PMSR_TYPE_INVALID, and cfg80211_pmsr_report() warns about the
unknown type:

  WARNING: net/wireless/pmsr.c:760 at cfg80211_pmsr_report+0x8c7/0xf50
  RIP: 0010:cfg80211_pmsr_report (net/wireless/pmsr.c:760 net/wireless/pmsr.c:810)
  Call Trace:
   hwsim_pmsr_report_nl (drivers/net/wireless/virtual/mac80211_hwsim_main.c:4271)
   genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)
   genl_rcv_msg (net/netlink/genetlink.c:1194 net/netlink/genetlink.c:1209)
   netlink_rcv_skb (net/netlink/af_netlink.c:2585)
   genl_rcv (net/netlink/genetlink.c:1218)

hwsim only measures FTM, so reject a peer result that carries no FTM
data.

Fixes: 2af3b2a631b1 ("mac80211_hwsim: add PMSR report support via virtio")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype. It reproduces as any user
with mac80211_hwsim built in, in its own user and network namespace: a
radio with PMSR support, registered as its own wmediumd, gets an FTM
request through NL80211_CMD_PEER_MEASUREMENT_START and answers it with
HWSIM_CMD_REPORT_PMSR carrying a peer result without response data.
With the patch the report fails with EINVAL and nothing warns.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with KASAN);
the patch is against wireless (35c42b20ac87).

 drivers/net/wireless/virtual/mac80211_hwsim_main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index 49ec2948c68a..bfcb3e4311ea 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -4214,6 +4214,11 @@ static int mac80211_hwsim_parse_pmsr_result(struct nlattr *peer,
 			return ret;
 	}
 
+	if (result->type != NL80211_PMSR_TYPE_FTM) {
+		NL_SET_ERR_MSG_ATTR(info->extack, peer, "Missing FTM pmsr result");
+		return -EINVAL;
+	}
+
 	return 0;
 };
 
-- 
2.43.0

