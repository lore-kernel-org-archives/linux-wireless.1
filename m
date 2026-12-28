Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475039;
	b=Mgb5Zdkm9+gFKtkW4pdX7WDmT347tL3x/I1N1vrezBb3lzRFfQ80Ispdz6nrl481siZ0
	 DBGrUfC1TOahfvWdBu0k2ZCc7tDcM1A/WIv4jEZPK70Y+WLHIgrXwNcnP6RBdltU0kd1c
	 djhnaIKn8MALYF4+hESsarWneHh1/OxfLgAROHaWGWBs8xWEVOT6AKG8jQS22jydu8oq5
	 L7AsW1h9Og3C9VQyQ7NeDXtZnjFV8srwx/ph3H/7lUCKpeIViC6ZV4acSB3GQodHFhZMl
	 uW2x2YDDky7LvMVBkbKg72TM/Ea1H9O8xyi2ceX079PTS7xP8QI2TVuIJmNpknLEP4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1zKKO6FyRB3M7t+SQlA+e6z0neApZKYbSnHILT9f8MQ=;
	b=hZGGionjqD48gGpHCi16hqUUxVpOdWB17IjKUMRL2ai2vBZxIhMoLx2rnZZGjNiRIlER
	 M2gLFAV66eqIzhXjbNShSmJId4G8ado4jGwtDsWYxZj/vJ+AEEQL9OXColPEAfzVeu608
	 97oBzrHQuCLAi6rDEEiAGNghb5R8PkelurFfCQL4eIMQqZwIsf7fXqHBUFabr/yg8KqcT
	 FmQplWLhsnrGujkWt0Ua+jL2IQcCbYIw0tCe8htjCLWmKWtOznN40WnKSVsXYtQhTlhry
	 hJSc+lJNGH79IegtuW8RHC7aFYG7UQtEEYmUNYxLTSIpE+nek9JV7pkeCD/0tRxxx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfZpXiIZ;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBFC606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 16:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfZpXiIZ
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59fa9b695aso739070166b.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 08:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798475037; x=1799079837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1zKKO6FyRB3M7t+SQlA+e6z0neApZKYbSnHILT9f8MQ=;
        b=BfZpXiIZ+YubPvZGsLjVv0KyPEGf4f4tfDGc7+ziaDb+30JdvTGAq1pbSushSDD0ND
         22HF7okIrIgplBCb/aCQdUKFgbGSbyFCElg70OzQ3FooUanOYRFSl//lBzpnHYCJ3Lhu
         LHHuL48AtIasvWeAIkJoTzLlJ2uOZqfYiu8Q2bI4RMKn6+HQh5BkcrgN6mFSBSx2wB6f
         nViJSgvuoyVgZXApd+3Fzd8QCSAfJDDG4rjwRHIHnUnGxWWG+ta/KwdqKoIC1FQBT+eR
         CxkMHiRqaLSIHQcJgcIR7TIZKGGmtXHeCFKiF3Ozyj7vPOjGZ4YZ6vMy0s0pct+HJSPp
         ZHRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798475037; x=1799079837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1zKKO6FyRB3M7t+SQlA+e6z0neApZKYbSnHILT9f8MQ=;
        b=Mqn/QqHIhwlWq0tg8jw0i5EXhvGYi1EWwI1geUxvxVndQb2vbOikWDXPZpxW2BRdEj
         qRow0+o1tancb5zvsCbTnOP0f3Er6d2eehBsuJWHQr5ESIGlHF4OD3O87aafjrVdnYS4
         oACzn6C0QT0iaI7WOECRn4LebZoK0FrqsALFgHD0zpXcilNch6ArEES2C0CRUo/oAqtE
         nxjj1EXig8Pl7bO+088+t111HCTeUHSpQHSxDVU545xasByz3d4bCZU0aK3G/Jf53s2X
         7LDMyr6pmsxfurET4YTXSQOtzA+6Ds/XJHPscSFNQK876kkBPLcUfJajTk0dN10WMK9H
         0a3Q==
X-Gm-Message-State: AB4q+uGR/A2tQEwj1TF2PqQcDen2MV77qBrLdDsmPFvT1p1fIvRGmmTD
	8HQ5+J6lU8kjeMSqYyu/sJci7/+NCY0mfT6q41irNt2wbmyB90lPqODcAkH2CGnt
X-Gm-Gg: AZFdTZczyGMm31BaWpmFEzh3U9deunolH+NSyHGYkda8TdY88dRHzVl1v2fDWDyc5xY
	fAMpV7O196J8GzUfUqk3BLC0CuEhHZ051ghmI9yFRFe9Jrz71Z9pq08E7Hzy5iqkk6oezKYMyJY
	MIt0Xl7agekcVs2p/UEyganYIF10+ZUicHfswrvsAvw9SUq0FAQ9cdFlg2pb1vxVLpBDdVaNmtv
	wQFXHsk6gJjSmeDmBHaH8FWq6yE6RpX/kxN7hLtMFXLwf2g//dW6+St6mQdz9qkXFDKXm/zta9B
	a/GYmN1LWIm/9Bq2lzaEnrr7VP2Bj51qNwm7Wp6BZoBK16vWdc7SBjmk9mcS0lgVzwIrHUiFPtp
	tHIpBcxBzKJdyHQj0YHT4Cw4nZvP5lRVeabVry1Feo/RntEToDdQMSWYIK2asmE6q3CgvSDkbhz
	N3AHqCEQoBwd5Z7POBUWIg8Vdw004RyylRIBR7KVJajuOixyamXLjWNXPzQGVLWhYYIc059+PSh
	EnHulAbnl0W1kReQ82tT7/Zz5TkAzppHBUr2d3OgdUQI387BYo635qdNA45gCqFFcz2HW+BkBsr
	fj+kfAFAv9LGjrE4arFGrdgvKEUkYluaohWbt+mGaezIG/2Ag9Ty9O+d8+AxhNHVNi01OAXh3XQ
	D6cxrmHkLElLJh1R37QYlXkv0zCDkDRVH2PU=
X-Received: by 2002:a17:907:659f:b0:c55:6b54:5ed8 with SMTP id a640c23a62f3a-c59ea7be6bbmr1158880166b.12.1798475036980;
        Mon, 28 Dec 2026 08:23:56 -0800 (PST)
Received: from VivoBook-ASUS-X712UA-M712UA.lan (user-31-175-174-93.play-internet.pl. [31.175.174.93])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm800142266b.17.2026.12.28.08.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:23:56 -0800 (PST)
From: Stanislaw Pal <kuncy7@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Louis Komiwes <louis.komiwes@viarezo.fr>
Subject: [PATCH wireless-next v2] wifi: cfg80211: keep DFS state when a self-managed regdomain is set again
Date: Mon, 28 Dec 2026 17:23:54 +0100
Message-ID: <20261228162354.961992-1-kuncy7@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When a self-managed wiphy sets its regulatory domain again,
handle_channel_custom() resets every channel to NL80211_DFS_USABLE.
A completed CAC is lost, so reg_check_chans_work() stops an AP or mesh
on a DFS channel a minute later, and a non-occupancy period ends early.

ath11k and ath12k set the domain again after every firmware restart and
on a regulatory hint from user space.

Keep the DFS state of the channels that require radar detection before
and after the update, unless the DFS region changes.

I used an LLM (Claude) to help find the cause and write this patch.

Tested-by: Louis Komiwes <louis.komiwes@viarezo.fr>
Signed-off-by: Stanislaw Pal <kuncy7@gmail.com>
---
v2: commit message rewritten, no code change.
v1: https://lore.kernel.org/linux-wireless/20261201160729.44058-1-kuncy7@gmail.com/

Tested as a backport to cfg80211 in OpenWrt (6.18): IPQ5018 + QCN6122
(ath11k), AP and mesh on channel 36/160 MHz stay up over three firmware
restarts; by Louis on QCN9224 (ath12k), where a restart of the 6 GHz
radio no longer stops the 5 GHz AP on channel 100. Build-tested on this
tree.

 net/wireless/reg.c | 96 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 090d21739d7d..0a2af9c3d55a 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -3230,11 +3230,100 @@ static void reg_process_pending_beacon_hints(void)
 	}
 }
 
+/*
+ * The DFS state of a channel before a regulatory domain is applied to the
+ * wiphy, see reg_dfs_state_save().
+ */
+struct reg_dfs_chan_state {
+	u32 flags;
+	enum nl80211_dfs_state dfs_state;
+	unsigned long dfs_state_entered;
+};
+
+/*
+ * handle_channel_custom() starts every channel at NL80211_DFS_USABLE, so a
+ * self-managed wiphy that applies a regulatory domain again loses the CAC
+ * results and the non-occupancy periods it had. Nothing acts on that right
+ * away, but reg_check_chans_work() does REG_ENFORCE_GRACE_MS later: an AP or
+ * a mesh on a channel that needs DFS is then stopped.
+ *
+ * Save the states before the domain is applied and put them back on the
+ * channels whose place in the DFS scheme did not change: radar before and
+ * after, not disabled, and the DFS region of the domain the same. These are
+ * the conditions under which reg_copy_dfs_chan_state() carries a state from
+ * one wiphy to another.
+ */
+static struct reg_dfs_chan_state *reg_dfs_state_save(struct wiphy *wiphy)
+{
+	struct reg_dfs_chan_state *saved, *s;
+	struct ieee80211_supported_band *sband;
+	enum nl80211_band band;
+	unsigned int n = 0, i;
+
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		sband = wiphy->bands[band];
+		if (sband)
+			n += sband->n_channels;
+	}
+
+	saved = kzalloc_objs(*saved, n);
+	if (!saved)
+		return NULL;
+
+	s = saved;
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		sband = wiphy->bands[band];
+		if (!sband)
+			continue;
+		for (i = 0; i < sband->n_channels; i++, s++) {
+			const struct ieee80211_channel *chan = &sband->channels[i];
+
+			s->flags = chan->flags;
+			s->dfs_state = chan->dfs_state;
+			s->dfs_state_entered = chan->dfs_state_entered;
+		}
+	}
+
+	return saved;
+}
+
+static void reg_dfs_state_restore(struct wiphy *wiphy,
+				  const struct reg_dfs_chan_state *saved)
+{
+	struct ieee80211_supported_band *sband;
+	const struct reg_dfs_chan_state *s = saved;
+	enum nl80211_band band;
+	unsigned int i;
+
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		sband = wiphy->bands[band];
+		if (!sband)
+			continue;
+		for (i = 0; i < sband->n_channels; i++, s++) {
+			struct ieee80211_channel *chan = &sband->channels[i];
+
+			if (!(s->flags & IEEE80211_CHAN_RADAR) ||
+			    s->flags & IEEE80211_CHAN_DISABLED)
+				continue;
+			if (!(chan->flags & IEEE80211_CHAN_RADAR) ||
+			    chan->flags & IEEE80211_CHAN_DISABLED)
+				continue;
+			if (chan->dfs_state != NL80211_DFS_USABLE ||
+			    s->dfs_state == NL80211_DFS_USABLE)
+				continue;
+
+			chan->dfs_state = s->dfs_state;
+			chan->dfs_state_entered = s->dfs_state_entered;
+		}
+	}
+}
+
 static void reg_process_self_managed_hint(struct wiphy *wiphy)
 {
 	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wiphy);
 	const struct ieee80211_regdomain *tmp;
 	const struct ieee80211_regdomain *regd;
+	struct reg_dfs_chan_state *dfs_saved = NULL;
 	enum nl80211_band band;
 	struct regulatory_request request = {};
 
@@ -3253,12 +3342,19 @@ static void reg_process_self_managed_hint(struct wiphy *wiphy)
 		return;
 
 	tmp = get_wiphy_regdom(wiphy);
+	if (tmp && tmp->dfs_region == regd->dfs_region)
+		dfs_saved = reg_dfs_state_save(wiphy);
 	rcu_assign_pointer(wiphy->regd, regd);
 	rcu_free_regdom(tmp);
 
 	for (band = 0; band < NUM_NL80211_BANDS; band++)
 		handle_band_custom(wiphy, wiphy->bands[band], regd);
 
+	if (dfs_saved) {
+		reg_dfs_state_restore(wiphy, dfs_saved);
+		kfree(dfs_saved);
+	}
+
 	reg_process_ht_flags(wiphy);
 
 	request.wiphy_idx = get_wiphy_idx(wiphy);
-- 
2.43.0

