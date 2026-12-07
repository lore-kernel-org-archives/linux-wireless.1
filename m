Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654167;
	b=ojciF3KJVxmQxi2xb1eqLzo2rjbvLtzReY0IuvLJb7F3+mvT0LYYFfGTYyEqvofkyni+
	 JHZ7to9L6xCcJ86m0zeZ3hWeqQDAH5ja9WouA7tBkQosEBus+kghdPRJXaEkx29wtE7cP
	 VMAZkjuD1GLCK1QYUzYjXRYhV9+vVftywYnjaKYq4dDL9LCFGpXSjh9OSyFS3NaYgXw/D
	 QCz0w+xloRRx1WMp1dKIRuPxoZZksCHir5RvknuJdDDNvEm2fTmcpZB3vN2DCHnLg4qk0
	 CpPnHWZ5GHDCm+zFx/4Uo088NS+hVGabs5eb2PtBoe+vmvRY5ATpPBe8zH6axrsTMMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BK0OgBqE3Sy7rqopfvqWnYXxvkPNSc+VSLbaUdGpYuE=;
	b=vzqpL8MszUc0kKUwuZw64xTO16DF72BvIur3UKgKsBTfwwvXl/wxS/be4oCDwrG8L8Hb
	 2NLXHRP+Zeso/kcX49+ik3sE+2/snAv7YH9RoOJvN50n5U3s2Jiph2AaPWKc2rn2Maiw4
	 4xzRN0pdeNJHtkDQkVapEH+lPRwK1SmzAIv+k5WrVC+/+V2FEErx3WcEdN9M3vFaiwJzz
	 XKb5jT2n4cN0urN4gsTJWs3o3rSCnvyeizq1XIOEkgj1oopQB4vr4Gd8vZ9Zq9L+9H/Qn
	 WO9sCMvRHutI/xrtEyr5G9lyYuddIoEI6VHk0LvTw3pGMmGNudcPylM3FWfAJN/rfmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF75Kyyz;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4461606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 14:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4461606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF75Kyyz
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2efddf749e5so20246415ad.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 06:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654166; x=1797258966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BK0OgBqE3Sy7rqopfvqWnYXxvkPNSc+VSLbaUdGpYuE=;
        b=OF75Kyyzzby2yTaNHVaJlQudK3YWLtVNqjf5n1VURRBJ7M+pGcy9pIIWUQQ5AwVKWN
         2yvLjW8QIotpqo0zB9pmOO6hwsbob9bj23a0t3jjrQvzAaxrOPuD6Dn8hMoFgimGzYn4
         ZSHTtU496h/KmDU1UK1mUo+fpjdu8eHTqyrdooxYgn6ydXhNLqpkW/hkcdejn1+rlCe/
         1VYhorJiCSy7vaDA+amuCFbzmvFEqyX0F/0ldunp5UUYYatA3cso0ZtDAXlmOZM3LFyE
         LrKYvyMeGGohoWYY/FfJHH2LV1rTfGxL63u9ylYrXTU0qFNN7/dZv2F7IujigmJT/1L0
         GP+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654166; x=1797258966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BK0OgBqE3Sy7rqopfvqWnYXxvkPNSc+VSLbaUdGpYuE=;
        b=aoMIinvRbAyjaIKn6PCJmevjIxvkffZZH8fuk1PkBwhdt5PZ53C/R+mXrOTs8MbZsY
         eeVJxvyjtCOZISs54v/6VVdc99YD/eG9B9jcW5UdLOgpy4FjJWPwT8iVDj1abjENLyL5
         jwjxcZ2b1Z44d0VuOYHQIaurmUKQLO9I3jqHvL4jAtxYdhAkofK2zvU7BEPLGHraRY53
         POVUVVUuobFzax4vcQdnsVd43UCh5rW6yg6bew5VTpUx4bgH8QLzfBKGZgyTVnxsL8an
         qmbI6pZ1e5MSwwoxxpddeF9xtz3fS1JY6LDLEcOQ4Z5xP74pcLszuUwUmJREbvsV2NQ1
         rBLw==
X-Forwarded-Encrypted: i=1; AL+hErHVGvb2giAPJQzNCPMSdzcQXxcG1qo1Js+VSwHrjOlxhdfTSn04aCeAqGmUWzDPzSKf46lExwVPNOcqDJpOCw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8eeGdtDjfYwKwomAta5GqIX7i7TIDsdiAQzU44ZIT6b8jr1YiJ
	4PS0j3bosGTXwrLEfiHruU6Mb+5OeHZkGQsE7hXsFn4po0d9Bi5XW0Kr
X-Gm-Gg: AZFdTZdDN0AL+n/A0vYFm9oU6dBaJLveFHv3YudkEaAXORQXJbvVmsuY4Cy7eHi4gt7
	eFpirtWAArxd473gaDWp21OwjE8GssXAxabm5Fjq/GZ9Wjem9upGMoQchyERsuAiHfQS8dzFfU2
	9G9aYcGiOXBzK7QnnjO23rafiWX2BqjH498vEP0qI4VKTXdElcSHbBIj7FyZyoGkx3DU2CXYqYH
	Ua7GcI6N0ZtIwTHQgZ7x1+GzXhjilOVyn429p5/ZaqAO84wtqxI4KrsRHG1l/2hPJTdYWMqSSQ3
	tD2BzRbuBbsT00y52JiavE5QK6XX/Rijxwc9Ls2UHgX6bhgLVuGieq0iV/JVO1p7m9DTXp7iuak
	Bzgo71yBrAvfhxHtiK7qYkQu4AzwL4fzH2c+0rpcehcHECe7kSQnKO7YjsVyv/K5NxutqD3M1+z
	RwZzau/VOAb3kD7Ujb7n8muDNkhlcMRJoWrcYDnu6hCOVDqUwwY3JmPMQlzCxaDvU+CCqcJ3SHn
	nDUOMb1rlVoiAAcPgkxEBiSHzpfsKrdN6IdHk91PTgX8XJQ5K7ZFvjva3+NaaS7SppQGdv1SWqg
	KGOmVQkZdzyUU9zeRws4dKj3+YyT7iHTU4TjpSTdxhVBYfedrg==
X-Received: by 2002:a17:902:db06:b0:2f0:d98e:b8cd with SMTP id d9443c01a7336-2f1ba24e707mr79236835ad.7.1796654165983;
        Mon, 07 Dec 2026 06:36:05 -0800 (PST)
Received: from G7XWH7K1F3 ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3ec89f21fsm6450155ad.71.2026.12.07.06.36.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 06:36:05 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: stable@vger.kernel.org
Cc: Greg KH <gregkh@linuxfoundation.org>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.1.y v2] wifi: mac80211: fix use-after-free when MLO link setup is rolled back
Date: Mon,  7 Dec 2026 22:35:44 +0800
Message-ID: <20261207143544.51890-1-enderaoelyther@gmail.com>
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

commit a155ef2ef79531c139244289c5b8f15c05d16a0e upstream.

Rolling back an MLO link addition can free link containers while RCU
readers still hold pointers to them. ieee80211_vif_update_links()
publishes new links before checking for duplicate addresses and calling
drv_change_vif_links(). If either fails, it restores the old pointers
and frees the new containers without waiting for readers.

During a non-MLO to MLO transition, the published link 0 replaces the
deflink, so existing link 0 users can acquire the new container. Readers
such as ieee80211_csa_finish() and
ieee80211_obss_color_collision_notify() can also queue work embedded in
the link. If they queue after ieee80211_link_stop() cancels that work,
it remains queued when the container is freed.

Wait for RCU readers after restoring the old pointers and before
stopping the new links, so their work is queued before it is cancelled.

Fixes: d3e2439b0f33 ("wifi: mac80211: fix link manipulation")
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261026152654.80697-1-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[Zhao: Backport to 6.1.y, which lacks the later per-link rollback
cleanup added by commit 952c02b33f56 ("wifi: mac80211: tear down new
links on vif update error path"). Wait after restoring the old pointers
and before freeing the new links. On this branch, the CSA and OBSS
completion paths queue work on deflink.]
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Changes in v2:
- Restore the upstream commit message and complete sign-off chain.
- Record the 6.1.y adaptation in a bracketed backport note.

V1: https://lore.kernel.org/r/20261207053141.53959-1-enderaoelyther@gmail.com
Review: https://lore.kernel.org/r/2026120713-half-relax-e473@gregkh

Validated with W=1, sparse, smatch and instrumented hwsim/KASAN; both
runtime arms used the same test-only beacon-reader hold.

AI assistance was used.

 net/mac80211/link.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/link.c b/net/mac80211/link.c
index abca9d627cfc..1bac539608c6 100644
--- a/net/mac80211/link.c
+++ b/net/mac80211/link.c
@@ -257,6 +257,8 @@ static int ieee80211_vif_update_links(struct ieee80211_sub_if_data *sdata,
 		memcpy(sdata->link, old_data, sizeof(old_data));
 		memcpy(sdata->vif.link_conf, old, sizeof(old));
 		ieee80211_set_vif_links_bitmaps(sdata, old_links);
+		/* drain readers before freeing the newly published links */
+		synchronize_rcu();
 		/* and free (only) the newly allocated links */
 		memset(to_free, 0, sizeof(links));
 		goto free;

base-commit: 1ca1436ccc68275d0b43b6a730b3940fcc46b7c2
-- 
2.56.1

