Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423522;
	b=j94ef9BHtxN6BiU5ZTd8i16NCsiDuQOyBFyVmOejiXOoE+FabANxMLKHMlUtxOHFeK4N
	 bov1FcKGNxq7Hr1H6qv3MtO3u5zjRpXRj2v8OlSB1agEzfMkzYHJOi/2rcqzKWGXq8f4+
	 KgrU9rmu+VWVgJDwX1Elp2vOKjF25sB3yShdUVD4agGQtE2NuYBiDueL4zswpdF8xQhjv
	 Wceg/Oq0QHb14RormTCSN1dBHOoRezhw4NenXf4MsP42DIj2POHJgSWekYuxiAcTp+YlK
	 /PHiREdhghQo6eVUoadCy7L5XUzpL9x7w8RQPc1qEGX4UIWvViujsJCAtrji/DIHt3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423522;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=27qUdJf+/7NQulyQ1GbzYWUrVhm6H99vpJH3/M3t+fw=;
	b=2PsUcRluzvamCKxxpaqkkiw6Lx5yGBW0koWL/i9FIzRVQUBPb/N9GvZrIK5St4/zDk+8
	 XHcYXky8YaSoIjMRd8VeX144hEm+kAbK9K9puoNCEnHGPLPTFwGTBHb533DYqAbw3Z+mz
	 xLQvQmdDWsKgtpv+0Cyt7NCEE5hql30AlvcDJ6Z2qMIoQPkjzlFHl9VqtDwGndajTCAaP
	 9pGLt/Sf86cqrGIMvSlPiKwxxsCnhvNFvMRGnFbobE8oBZRjJgFoEd1E18Lli06eVPxrM
	 H9IltHTvAo/6bCatfaehQ6WrmSedZ8vFIutxCN405DI3h6GbLYwyFBwCQVNSthUsU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=j1PG23ZP;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43657606A320
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=j1PG23ZP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=27qUdJf+/7NQulyQ1GbzYWUrVhm6H99vpJH3/M3t+fw=;
	t=1797423522; x=1798633122; b=j1PG23ZPGwzfR5hNGjcASubpIRgfaYkDs+Ifv/dPdJ8Ciup
	GKnJMsRs2IHa0tLWLK5OmEJ3CAumzSKybRntBPpOW3VLL6qYDOAQA122OhBrG2zfk6ecql7Tuscnx
	gNHRtr30oZARahNoPDydNHyeWNEVYhYWJlvKfKPZxy+c7/Z2hDc/dhfGQPZABi7H/zrrKtahy3cVZ
	UuJslwfnPYlJwAWEkdA08SH5PD6HlMCyA9OE0ODgyAZS584ntGL8dp0sNokfTh25Ro0gPr18PFLSO
	FPjsuE1+X5ZcqDVMt76cSjsFH/zZNmvM40xk/JFMhch78BWgIYLNb5W8YSGLk2Jw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnxq-00000002gob-0FPc;
	Wed, 16 Dec 2026 13:18:34 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 01/30] wifi: mac80211: mesh: clear PS_STA flag when peer wakes up
Date: Wed, 16 Dec 2026 13:13:23 +0100
Message-ID: <20261216131828.6112e2089e13.Iea588601fdba8b4186d0eb9be77adc09e08a3f90@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216121828.123460-32-johannes@sipsolutions.net>
References: <20261216121828.123460-32-johannes@sipsolutions.net>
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

Since my old race fix, ieee80211_sta_ps_deliver_wakeup() doesn't
reset the WLAN_STA_PS_STA flag any more. Evidently, I forgot to
update the mesh code, so mesh peers that go to sleep are never
considered having woken up ever again.

Set WLAN_STA_PS_DELIVER and clear WLAN_STA_PS_STA before calling
ieee80211_sta_ps_deliver_wakeup().

This commit is ancient, so it's tempting to just remove the mesh
powersave implementation entirely, but this was easier.

Fixes: e3685e03b40f ("mac80211: fix station wakeup powersave race")
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/mesh_ps.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/mesh_ps.c b/net/mac80211/mesh_ps.c
index ebab1f0a0138..0ec207ee845b 100644
--- a/net/mac80211/mesh_ps.c
+++ b/net/mac80211/mesh_ps.c
@@ -272,6 +272,8 @@ void ieee80211_mps_sta_status_update(struct sta_info *sta)
 		mps_dbg(sta->sdata, "start PS buffering frames towards %pM\n",
 			sta->sta.addr);
 	} else {
+		set_sta_flag(sta, WLAN_STA_PS_DELIVER);
+		clear_sta_flag(sta, WLAN_STA_PS_STA);
 		ieee80211_sta_ps_deliver_wakeup(sta);
 	}
 }
-- 
2.56.1

