Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461170;
	b=elxAT7l0cRwukW7zqFHqYq3fpArCIjVxcUKczHd+bYqFpyhIOvsca0wIbsgTqPUT/8/v
	 SfgK+qHYgbuyugoZO2FwcxI4V3milynPhP596ZIci4ZpLJfmQ4HmoBYbo8uJKVY7rwHPf
	 Oiib0MBRU47xNZVWbeuJ6V8DgXM8qgIbh1ZWO8Xw5f/TX5pT/knR/K3wv6ZzC92x1vgh8
	 HoGvMiG8V2Uprit8JqsVAKPzGM5KizfoqG/wLsaQ/hbSaYfBk5NmHoN8Q3U7WQlonGlil
	 NM1JjMoDLmOpR+WBP2yiT9h/0yq3fAXbkUDQv1N1HMH1otx5FL3rHlG/BqLg976M8XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1qHXcuiWbTzHJawBkYAzRMd/7TjdDl866XbCbClvNDs=;
	b=EgvG8lT31eT+7PStX28BfNfeGyCUoP91yiZBx0evVa8OTIVpMK2RkSnL+cT3kv4g0nWl
	 P7N8g+a3gLXAhcW8DA+uxHJsgR+/NyF9ev02HnWlaHEuIb6j5AhlTIR6CZBX1nPzJwDMV
	 4gAe5ZZv0Cqq6Emv4mE+FjVRMrQlEfkez8GPaMNg5kdhkXbxZgJP5JIaGaeJoX2ItEtE1
	 UwXF2NtABA7jALumWDkvI2Q4y67fPtnM58IgUyma8D6aYtxGn15dEVJlYQ+DKhRAmAh8D
	 pk195D9Y7Io9tvWoswvvOgjJNoyd9jRHQ1X5EkDkW/vLuBqzoXpSnrRhCY849RRFUTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/6h64eO";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9875F606A32A
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 22:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9875F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/6h64eO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so1599505e9.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 14:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797461165; x=1798065965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1qHXcuiWbTzHJawBkYAzRMd/7TjdDl866XbCbClvNDs=;
        b=e/6h64eO/UHEYZMJ4S2FpLchO+pYoP+DpaYiGIeD6PE7rvVmwDs+V7agUW8sRlQI/l
         bMHCyC6Mvr68kxYErnuzCL1Suq/+yJCi37Hns/xrMQTUNA85j8yDGNJaZVOm+xQfXgcS
         ob+Irqc5+ADxuC0zsnHd1gDbSgj7cBqZl1x+uVTLSUIQRyM7NOUEo94nZlCAQLGiiChl
         Ib9S3eGIH7WCpB1/3iI466xE75QP0OXRqQGgb6NAyjX3oyQ0+DTr3rtA6+3nJMRkyLHK
         QocOrYkZnVQd9AXHFpqFVPEE0BLEsvI5NvEiuNXB7JvtsotE5imFLKamCPiARMLV0cV1
         /DqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461165; x=1798065965;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1qHXcuiWbTzHJawBkYAzRMd/7TjdDl866XbCbClvNDs=;
        b=GgoBnS0H4DHS132tA8PKyapCaoBVZmcVMrtXGk/11q08q4JDSp7Mv1FZ4n3WfLoOET
         1RUjuBOhrsQsrdhBmcFWBusaFEACEnc/P5TCLK6Gz7cBCaNQ9n0B6EphFB6Zhou3ulhV
         XHLSZaEw0wYPd3HLlvGTn0n5cdm0tmrxMoUCdOgqeVUm0aqC32/Y1whXZCeZCgTSPoah
         NZaweienMOzbLrVUymA6OmbvRsu582R8MPxvSSxup8UccpPVEuZf2Pq121uN3/HqSDDi
         3/uDv3MKEax98gDU3iZWyM/EdDh0WmkuVc6LYYvi0dDfJPdwlu1C1zIonlqFaGuVa2tV
         qiyw==
X-Gm-Message-State: AB4q+uEZlqj8tkAOMEqqeCoYibxUSIWulaJ/zQidupa4pD7K1jQtqNWQ
	g7/mDQBRB7OhsMuBlgHHyKK5iAzN82YvumJxqAdgyOCSHPtIfdddJl0+zp20
X-Gm-Gg: AZFdTZdMCQI4MbLrFz+3hA5MhuzE/6QSw4vxBtvKqp/VXEL86MQtdGDKGpqWIAwUWaf
	Wu0EkHS4a8clVrSE3EIsLjBymK5CMQCjD8D5J6Gf/XAe/xtjDm3psCg+UAfaEVQVMGG5LtSysYu
	MQQeDhjuFXjaCtvPxaLbfJzQ0g/qNuyaW3OCkPwyPIIEdcoIjY2oVHDW5i/mDIrBJxdZjBGXUG/
	0BE1uasKvHA+wz/3NMY5pz7iSQwo4E5HQHIxQsppzZRnhRFIrrRZrhRK7xAb1/bOi5pnziOrP4O
	qCe2DMj/kz2xQKI2Pievtkr3zUBoluE875jTnNkUKBB0SNkEuwGd0f4MXG5C81m7gL5a5HHcL09
	w0wq5wARz0YtoIp1v/7HMN4MwENEBetbOvtGY4kzmngNHfwhgmvfj2HsFNFAMnAXWlodjlMGJgV
	jxt6GJm2wyjBBDhGNsIxbgKK0ZEMkC1k+DC3Ay38szLhcaKsCTdS1lti8VsuqdBg1s22cPI8nEs
	wa/gjzoTzCKNxbJcckKn4MyKfkjazC79/pTXBiQ+YxvXwJ+XxBRih1dV50yJMcaTfPF8iLPEnKM
	ecMBMukLabnmv1IVYvc/AnWkUxi47ti1DePA610t0HZPApc+8RmTYcOhcr2JEldhjah3VBg3F4s
	CBUBcA+Yr86++Lji6Sz5gIWZbeeiwRM4lQ5ONz3+JjYjF8slQeU2CTMG6FfQqQoGjv+fZ4VfCce
	WmDXMSnYBT
X-Received: by 2002:a05:600c:c4a7:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bd93488a84mr70567325e9.1.1797461164826;
        Wed, 16 Dec 2026 14:46:04 -0800 (PST)
Received: from nn ([88.118.65.37])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm171099965e9.14.2026.12.16.14.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:46:04 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH wireless-next v4] wifi: mac80211: change the monitor channel in place under chanctx emulation
Date: Thu, 17 Dec 2026 00:45:59 +0200
Message-ID: <20261216224559.1079327-1-nerijus.bendziunas@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under channel context emulation a monitor retune releases the old
context, which configures the driver to the default channel, and then
adds a new one, which configures it again. On a device where every
channel change is a full chip reset, such as the AR9271 over USB, each
retune costs two resets.

When the monitor link is the sole user of its emulated context, replace
the context with one for the new channel and configure the driver once.
Removing the last context is unchanged, so the device still returns to
the default channel when the monitor goes away, and drivers with real
channel contexts keep their current sequence.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
Changes since v3: rebased on the monitor fixes ("keep the monitor
chanreq empty without a channel", "reject a monitor channel without a
running interface"); a failed retune now leaves through the same exit
as a failed add, so the monitor chanreq is cleared there too.

Changes since v2: the last-context removal is left untouched; the
retune replaces the monitor's own context with one for the new channel
and configures the driver once. The in-code comment is gone.

Tested on an AR9271 pair (ath9k_htc) with a 13-channel hop loop, 500
hops per arm, the same driver in both arms:

                   drv_config per hop   median hop   frame delivery
  stock mac80211         2.00            119.5 ms        96.6 %
  patched                1.00             89.1 ms        97.8 %

A regulatory domain change while the monitor sits on a channel the new
domain forbids (idle, right after a retune, and in the middle of a hop
loop) produces the same driver calls and the same final interface state
with and without the patch. 300 channel changes under a 500 frame/s
injection load on the retuned interface: no failures, no kernel
warnings.

On an Intel iwlwifi card, which has real channel contexts, a monitor hop
produces the same driver calls with and without the patch (200 hops
traced, identical sequence).

The patch was written with the help of an LLM coding assistant (Claude);
the author reviewed the code and ran the tests above.

 net/mac80211/cfg.c         |  9 +++++--
 net/mac80211/chan.c        | 54 ++++++++++++++++++++++++++++++++++++++
 net/mac80211/ieee80211_i.h |  3 +++
 3 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index ae01f87c3f7b..90f40a9286a2 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -1114,9 +1114,14 @@ static int ieee80211_set_monitor_channel(struct wiphy *wiphy,
 				       &chanreq.oper))
 		return 0;
 
+	ret = ieee80211_link_retune_chanctx(&sdata->deflink, &chanreq);
+	if (!ret)
+		goto done;
+
 	ieee80211_link_release_channel(&sdata->deflink);
-	ret = ieee80211_link_use_channel(&sdata->deflink, &chanreq,
-					 IEEE80211_CHANCTX_SHARED);
+	if (ret > 0)
+		ret = ieee80211_link_use_channel(&sdata->deflink, &chanreq,
+						 IEEE80211_CHANCTX_SHARED);
 	if (ret) {
 		memset(&sdata->vif.bss_conf.chanreq, 0,
 		       sizeof(sdata->vif.bss_conf.chanreq));
diff --git a/net/mac80211/chan.c b/net/mac80211/chan.c
index 9cba79507767..12cd850814bf 100644
--- a/net/mac80211/chan.c
+++ b/net/mac80211/chan.c
@@ -2513,6 +2513,60 @@ int ieee80211_link_change_chanreq(struct ieee80211_link_data *link,
 	return 0;
 }
 
+int ieee80211_link_retune_chanctx(struct ieee80211_link_data *link,
+				  const struct ieee80211_chan_req *chanreq)
+{
+	struct ieee80211_local *local = link->sdata->local;
+	struct ieee80211_chanctx_user_iter iter;
+	struct ieee80211_chanctx *old_ctx, *new_ctx;
+	int ret;
+
+	lockdep_assert_wiphy(local->hw.wiphy);
+
+	if (!local->emulate_chanctx)
+		return 1;
+
+	old_ctx = ieee80211_link_get_chanctx(link);
+	if (!old_ctx)
+		return 1;
+
+	if (old_ctx->replace_state != IEEE80211_CHANCTX_REPLACE_NONE ||
+	    old_ctx->will_be_used)
+		return 1;
+
+	for_each_chanctx_user_all(local, old_ctx, &iter) {
+		if (iter.link != link || iter.reserved)
+			return 1;
+	}
+
+	new_ctx = ieee80211_alloc_chanctx(local, chanreq, old_ctx->mode,
+					  old_ctx->conf.radio_idx);
+	if (!new_ctx)
+		return -ENOMEM;
+
+	new_ctx->conf.rx_chains_static = old_ctx->conf.rx_chains_static;
+	new_ctx->conf.rx_chains_dynamic = old_ctx->conf.rx_chains_dynamic;
+
+	ret = drv_add_chanctx(local, new_ctx);
+	if (ret) {
+		kfree(new_ctx);
+		return ret;
+	}
+
+	list_replace_rcu(&old_ctx->list, &new_ctx->list);
+	rcu_assign_pointer(link->conf->chanctx_conf, &new_ctx->conf);
+	ieee80211_link_update_chanreq(link, chanreq);
+	old_ctx->driver_present = false;
+
+	ieee80211_remove_wbrf(local, &old_ctx->conf.def);
+	ieee80211_add_wbrf(local, &new_ctx->conf.def);
+	ieee80211_recalc_chanctx_min_def(local, new_ctx);
+	ieee80211_recalc_txpower(link, false);
+	kfree_rcu(old_ctx, rcu_head);
+
+	return 0;
+}
+
 void ieee80211_link_release_channel(struct ieee80211_link_data *link)
 {
 	struct ieee80211_sub_if_data *sdata = link->sdata;
diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index a74b1e711733..5df799f1fb16 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -2948,6 +2948,9 @@ int __must_check
 ieee80211_link_change_chanreq(struct ieee80211_link_data *link,
 			      const struct ieee80211_chan_req *req,
 			      u64 *changed);
+int __must_check
+ieee80211_link_retune_chanctx(struct ieee80211_link_data *link,
+			      const struct ieee80211_chan_req *chanreq);
 void __ieee80211_link_release_channel(struct ieee80211_link_data *link,
 				      bool skip_idle_recalc);
 void ieee80211_link_release_channel(struct ieee80211_link_data *link);
-- 
2.56.1

