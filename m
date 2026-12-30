Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659990;
	b=mdIYcixEY4Bl65uQCP/Zg857win6c7dnn3cpg/gXFEDo1QX3KKMYi8SMyaIPD2HHleP7
	 qT6gH/Aoo3WNhTAdNdOHk1SDV5/PCixaNwoyjVVqjBT477liCiKGlZ7hVxlP8v/X7FtXg
	 LT1heMo0WjXql9KLVA2h1SIS6XYvkCRc5ft/G/biPcDDxRdaeCwH5CCYURNeLdV5yigb0
	 72WIdthzGYXK2K301qkZVFdhZ0BkUVBR8/Wqsklo7q9hw/FcWfxNTeBQleOO4xYMOm691
	 btzv3NedgY0/JHWPwnOekP/Zpt0QJvUOsI72qpfLkq2HdMUbRCtS3ivLFdR8++LcGeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dCjGC6T/O4+fNsPuwCIU6S6bAScbJ+5n3P3buVLbn6I=;
	b=pV1i87CPdnztMjwyYbs0sl0mWi8+UEfuA3iE7r2B/eTADfP6d4tKqJX2MfI7CXtnLaaM
	 F7bK5sqRh5IhWKweN+CxuqNTpVzqR7c2QGr+/D3s8ITBGXbRFsgjF3fCX9bXudL8Qis6J
	 7hqZJfosw90gyn548czTYQXq3FqKQCyRS2DXxGop5GZ0tD7+YV0kPf3yaDEAenlF2n1i7
	 zDZ0DbqG3TSrcVPF7yK+J45wWQ58iT4K/wkMV1PlbObYLgl7LT6oV4kw2Jw3pKeBles0I
	 /Wm5fGKBF5n7voa+KBr466zkR422No8I7cUmk6Vq3IK0+qmGUlkfJmttPMY6YZYndTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFfTfvm4;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A310E606A683
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 19:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A310E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFfTfvm4
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9247e3a4c23so53869196d6.0
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 11:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659988; x=1799264788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dCjGC6T/O4+fNsPuwCIU6S6bAScbJ+5n3P3buVLbn6I=;
        b=fFfTfvm4XPBNgHuokM8W1xstwUr+DXhn9fvqiY6nexlGfFn5m+VpwndrCx0MYDVQNe
         zJKjITZxSWJNyCT4m/+9OSh7iVW9BB6jaocr9L3hCjCN2adKJoCwkS57QabqzXm90eN0
         z3p5Dsk10EeVjL0ACEQGnZi5ZagwI4beSDxH3pRDA73TRnU30vZEE8fXBrNskvDgKfc/
         guVBLsAvDGyh+GUfzUQtK0TkYwFjMH95VMtnwped9PJolXEEpcCBQ7JY+c273sMvcZ26
         aB2Nk7z1yyATnIJ8PWaITjsBswSZ7eflSyWmGn1HHOqZM0CI2dNsetXqIEL1MgGm+K+o
         6XPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659988; x=1799264788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dCjGC6T/O4+fNsPuwCIU6S6bAScbJ+5n3P3buVLbn6I=;
        b=rOSOnZ1hSd6EBEWLdnKGyG8PlcIg6zpPhCs1kwshYlKRQOKUVVRBi/uSPq6fvtEQQO
         a7TN681f7LqcnNrsTdQrojdJ4mk9my0dxnkXLG09RwQYVAYKiQw35qYHz6IpRIWKrb1t
         /ESFi5fEqLJmZzEuTDy+VUCuwi8gP9HbASGn9HEktKdDcW2yKJrJXFBGJy2L1r2+JW1+
         EQe8N6P+CCK/Nezkpmhp+qflWJIIS+rDF658QOEqYNCku2tKzech1PmLkt9tIEMyrBW3
         16tk5NuxU1kq8hZ9LhULevDc4/jyvLoLT9ezle13FI5a6V6NAkUGHW3IX5NKO46RnfXO
         d9jA==
X-Gm-Message-State: AB4q+uFtipvKyivcngjpTx+ABq4NZRZoQZg1tcJHB7wVN7xSRBEeXONP
	SwzoR0iCDURPje04hZyI4+DENkpCWjoZIzFfaki0advuoBmKooKrmqk=
X-Gm-Gg: AZFdTZf2Pvl+2cF1sJo2yauglHxP2atvTe5jOdsWj8uYLMlAgChaP2WWGxqtmG3Es2w
	t4SifFbLgP5J+gzow1TZJJ/iTvlGqRn9vjJgbMQXqjOKTUN3341drbhuWQJMZIU/4tbuJF+Je4h
	EMCAb4ocIYp5qPZjPeYSGatIYAE9IjXKMcpIpDaBmyGd2iBhNFM3QUokfGp24YU69YASxgOkdra
	iei6Gq5Ix3G4QYIFp82kQzY8O04Osov7C4gD3h7iv9ruDStjM4Q+CvQRrsFY5HOHIjM28QdUsFv
	prAclPIYhGj9GgkTbCAzDK5SIUANg81SLcGJ1k+v1tRdxqkc87YZWnQxGXvQd9rPAqOYssU5YIq
	6pJDW6vn0IRJRMzvtk4DWjaSDPUNq0muQJKmQ2KPciF68CG3dSuR9S6zxE0AbrIgCEZb5pJEdLg
	WYQodlKydCw67sIAyZeCVmZhKam6+v/Z7G3ua+EpgbnlhvHxKZrn1Qop9LR/nqLlYwJdeKYRri0
	cP7AGqLrODbCbuTlq3BCrKLm+J7lCmWGTFHOKfqh2jFMH7kgVBJiX9yGncNCMH+P8ZnrEXUmLrm
	oAxsHUTJyenug5TQ7qBYT0lneuRpKcF9gzeK+QPUmFtxatIkkze3cC5EX+myeftETMJ2jFE9Dw8
	PeujRi7UWgxuN5c7Y7WYgYxIXvPywMseX6/76Xih4SC2L+UKynk5rapzRatn+3e+PmtrqVIf9rE
	6numt9H69yMjVHGztImUb0XesfcOStBTK1
X-Received: by 2002:ad4:5c63:0:b0:924:8af3:52d9 with SMTP id 6a1803df08f44-9249fd0587fmr518195936d6.54.1798659988448;
        Wed, 30 Dec 2026 11:46:28 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247eb077bdsm282343856d6.18.2026.12.30.11.46.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 11:46:28 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: cfg80211: update RCU pointers before freeing in reg.c
Date: Wed, 30 Dec 2026 14:46:24 -0500
Message-ID: <20261230194624.30475-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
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

reg_update_last_request() and reset_regdomains() pass the old object to
kfree_rcu() before they replace the RCU pointer to it. If the updater is
preempted in between, a reader that starts after the grace period has
begun still finds the old object, and can use it after it is freed. Any
user can be that reader with NL80211_CMD_GET_REG:

  CPU 0                             CPU 1
  -----                             -----
  reg_update_last_request()
    kfree_rcu(lr)
    // preempted, grace period
    // starts
                                    nl80211_get_reg_do()
                                      rcu_read_lock()
                                      lr = rcu_dereference(last_request)
    // grace period ends, lr is freed
                                      lr->user_reg_hint_type // UAF
    rcu_assign_pointer(last_request)

Replace the pointers first. wiphy_regulatory_deregister() has the same
order, but wiphy_unregister() has already unlinked the rdev and waited
for readers that find it through the list, so that change is mainly for
consistency.

The case of last_request was found by fuzzing, the others by code
inspection. The first two were reproduced with a test module that holds
the updater between the two statements, and not without it. With the
patch, the same test is clean. The KASAN report for last_request:

  BUG: KASAN: slab-use-after-free in reg_last_request_cell_base+0x76/0x80
  Read of size 4 at addr ffff88800bf5f814 by task python3/194
  Call Trace:
   reg_last_request_cell_base+0x76/0x80
   nl80211_get_reg_do+0x393/0x560
   genl_family_rcv_msg_doit+0x1e5/0x2c0
   genl_rcv_msg+0x41e/0x6d0
   netlink_rcv_skb+0x124/0x350
  Allocated by task 178:
   regulatory_hint_user+0x185/0x3b0
  Freed by task 0:
   rcu_free_sheaf_nobarn+0x1d/0x50
   rcu_core+0x55f/0x1830

Loading and unloading mac80211_hwsim 44 times under concurrent regdomain
updates and NL80211_CMD_GET_REG reads gives no report with or without
the patch.

The analysis, the fix, the reproducer and this changelog were made with
AI assistance.

Fixes: 458f4f9e960b ("regulatory: use RCU to protect global and wiphy regdomains")
Fixes: c492db370c17 ("regulatory: use RCU to protect last_request")
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 net/wireless/reg.c | 33 +++++++++++++++------------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 62c1a90dc80d..29505987bc74 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -283,14 +283,6 @@ static void reg_free_request(struct regulatory_request *request)
 		kfree(request);
 }
 
-static void reg_free_last_request(void)
-{
-	struct regulatory_request *lr = get_last_request();
-
-	if (lr != &core_request_world && lr)
-		kfree_rcu(lr, rcu_head);
-}
-
 static void reg_update_last_request(struct regulatory_request *request)
 {
 	struct regulatory_request *lr;
@@ -299,32 +291,35 @@ static void reg_update_last_request(struct regulatory_request *request)
 	if (lr == request)
 		return;
 
-	reg_free_last_request();
 	rcu_assign_pointer(last_request, request);
+
+	if (lr != &core_request_world && lr)
+		kfree_rcu(lr, rcu_head);
 }
 
 static void reset_regdomains(bool full_reset,
 			     const struct ieee80211_regdomain *new_regdom)
 {
-	const struct ieee80211_regdomain *r;
+	const struct ieee80211_regdomain *r, *old_world;
 
 	lockdep_assert_held(&cfg80211_mutex);
 
 	r = get_cfg80211_regdom();
+	old_world = cfg80211_world_regdom;
+
+	cfg80211_world_regdom = &world_regdom;
+	rcu_assign_pointer(cfg80211_regdomain, new_regdom);
 
 	/* avoid freeing static information or freeing something twice */
-	if (r == cfg80211_world_regdom)
+	if (r == old_world)
 		r = NULL;
-	if (cfg80211_world_regdom == &world_regdom)
-		cfg80211_world_regdom = NULL;
+	if (old_world == &world_regdom)
+		old_world = NULL;
 	if (r == &world_regdom)
 		r = NULL;
 
 	rcu_free_regdom(r);
-	rcu_free_regdom(cfg80211_world_regdom);
-
-	cfg80211_world_regdom = &world_regdom;
-	rcu_assign_pointer(cfg80211_regdomain, new_regdom);
+	rcu_free_regdom(old_world);
 
 	if (!full_reset)
 		return;
@@ -4212,6 +4207,7 @@ void wiphy_regulatory_register(struct wiphy *wiphy)
 
 void wiphy_regulatory_deregister(struct wiphy *wiphy)
 {
+	const struct ieee80211_regdomain *regd;
 	struct wiphy *request_wiphy = NULL;
 	struct regulatory_request *lr;
 
@@ -4221,8 +4217,9 @@ void wiphy_regulatory_deregister(struct wiphy *wiphy)
 
 	reg_update_cell_hint_num(wiphy, -1);
 
-	rcu_free_regdom(get_wiphy_regdom(wiphy));
+	regd = get_wiphy_regdom(wiphy);
 	RCU_INIT_POINTER(wiphy->regd, NULL);
+	rcu_free_regdom(regd);
 
 	if (lr)
 		request_wiphy = wiphy_idx_to_wiphy(lr->wiphy_idx);

base-commit: 8a4df7805a923c5064cfbd342a3a37816f262368
-- 
2.47.1

