Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422960;
	b=m5sgDbkK7FARAaEcjuDYDnMdE+/Ur1z7J7yJK18/J89L+xExKPQKo+Iu+1AnQFGaU0YF
	 qAP3MG0nwIVCF07gUfJUP21KaSRyTyvPQ6vGySZ/CAWn9bDa8jC/0iEl2V/wANJC4Rs3d
	 VmO1g+yISsCZzBZZOyIEwZtrfqVdtQVzk1XLdHPPZI3dmYKxnFAINjpSOtVMO3GpfGUxK
	 Ck7xaDHnfZKZeoqHUHCd5XJjBf/9eAu4YbZC45bPXovquXkvNlPEWV6GOBTDERFs+9sba
	 AeeUZyoTJmtH37EIvQyiZhQbIaELwM9a5Bq9vR/ADjngIXubxGP87TapSF4sGHpaYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422960;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=27qUdJf+/7NQulyQ1GbzYWUrVhm6H99vpJH3/M3t+fw=;
	b=qN+NxqF6zvnmeOSmg6BSd5kXogAw9sTmBXUvU4ny6lOBQP+P20654z1cdmGhGFUwF73e
	 kZCSudO+N44wqLa7Z1sjzufIG3tWJwhZMJwNiWr0U0nmyzUa/q1DdEz4gyi6SvL5cRMLx
	 IZ1lJ7JsPqN05mTvvPCooAQ8vRzGwOIsGrtA5HWHAFcJrNHlXI9kWcnCvxr9S2SOHfvLD
	 350A8V8lCgeq6P29XZuUVP1qZ5F+hKtBOjTON0Eo/STcD1PGZBguC/j+EspXQVV+CI2t2
	 XYDVaEfnKP5biJNR0oyMG6rBbFqazsmX2O6rB6IxHTef06V4658Tl9cFsi5ZonlPRcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=S3lOCy7n;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678D7606A320
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=S3lOCy7n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=27qUdJf+/7NQulyQ1GbzYWUrVhm6H99vpJH3/M3t+fw=;
	t=1797422960; x=1798632560; b=S3lOCy7nM1heLPl+YH41jqS8W6JNypQvAsVZ69aPpmcG/R5
	dm3i3jzubAqYz9av1tGlgMfDbX8E6KWi7ifO4/76LruCD+UZomyphFlYzlkRZhCXhU8o5XYlmWspF
	/iCq1AB0BzP/eVkSowuvbuahj+tVPPxY1T7UjmTHp0I6oPpITUkDF/eGykCRJM65r3MGZ2CXVyYx+
	Y+4VBzlf927fcozqDsCK4eHjdQk7Eazg7pPXTHzdl4WuS/hFfDwhvO+4MpxvN9y1ke5Xb1p/SV5aq
	fBkWIzOj/HtXQRpy5smBJyJiBzTIO4vVVjQ8vJ8+dgl1N/e7yzH8+SpXIZD/SazA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnon-00000002aom-33hF;
	Wed, 16 Dec 2026 13:09:14 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 01/30] wifi: mac80211: mesh: clear PS_STA flag when peer wakes up
Date: Wed, 16 Dec 2026 13:07:02 +0100
Message-ID: <20261216130817.6112e2089e13.Iea588601fdba8b4186d0eb9be77adc09e08a3f90@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216120817.121243-32-johannes@sipsolutions.net>
References: <20261216120817.121243-32-johannes@sipsolutions.net>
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

