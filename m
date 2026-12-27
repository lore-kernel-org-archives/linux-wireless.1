Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798334449;
	b=OM0XGGsj5YvnyLLp8Dzn7hZIemXYQazBTSGrfzNbBhJfK5wuocqMc/CB+5hs/IJBxvYN
	 /cVGSOqz1zbTMNGy1rc3exOwmAEfA3Q45BwoJHKBVeoV+Wx+1mdGxhN11961xQ+SBrars
	 J4D+d35ggdZnobHBLIDVz7DGMb6GvI6eYVl5BFxmKxpwx0Wwm+JgRNhsQaIWuozckI+O2
	 y1ROshlkUQcyQU4LZGfk1cJ3F31o5kCZXLqWXjxqgloxgjuzCD7MjoPdeDfcLKcrXM8QK
	 IZHS4nI0POHfCOddX89H67UUQBNdBvToubIEeQZRnwlE4rBWuSMy4JC5h0lpoBmcqrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798334449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vQ5RHmMhaYUCrjvh/U+Zn2zCRP27eeQmPc5qbuJvj+w=;
	b=lOuQ/qWkxNMdrwm+ql+HYnT9E25D9qBTu3uN5uSUtSolsEPrUNdr2khODY341vYyr638
	 oN8PbLwbkTR/2zCmPSxKOUv0uNnKEyRvJA6Q9SaGX0fef9dulj/WfVAHO8BfS/4fdbL5n
	 RL1p0OEtbxpyu/T28ylrgU+ifoN4LQFlVDf1NlHG9bX/+OuJECDCEMN7+p1z/Mh2vrnzF
	 nj4zgMOySClqBEqitfwyogNmgh7pZKUDk3Tt7DqF4HmVY7+l3EvUbKJgJ8zXJqN1wcfzH
	 I5T857RsqCJV150aMzHzdBjcgO0de1jBEkqctFp+UwBxpIB7GA2H2NFFmJdvCrV5J3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCLX+JhG;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12932606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 01:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12932606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCLX+JhG
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1740175b3a.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 17:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798334448; x=1798939248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vQ5RHmMhaYUCrjvh/U+Zn2zCRP27eeQmPc5qbuJvj+w=;
        b=MCLX+JhGlN6+cNpw3fk6lr86VH0YH1FpxKMqOy55wajhKAgBfwDZHzWZx2kxzIRQf4
         Bwu3X6s0u/ylUhdrgmdfja5dk6Z7ISBaXrGF/BwFj8Sx5IaO6U7vFGIOw7wZqnbQwdiq
         6hVkcgdcL6L9J7z+fBWSk24tdTuLWabC/quyMd/uEILvzJGAG2ZHBUYXyW99qJzdik4Q
         51JSxt7J7kUoDuqvbGdVJJ3fPMo6z7VVmNgltjDg6wBgXvfnp8m7uuRqqssJAGG34UO4
         Hdkphg/UC/P5lHovLrV6OqFzh8PcYeivEDKjfNYEiCk02EDd/Oukv+oIUqCwBys4okeR
         kEAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798334448; x=1798939248;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vQ5RHmMhaYUCrjvh/U+Zn2zCRP27eeQmPc5qbuJvj+w=;
        b=nI/Bd7vmXVJgw3jjbTOcw7cKjE5f2BKSBdw8tvax9tRr1rVVKIRhWuWRY5HWoC5ySV
         xHA8ZimHuNX/V3S8o/saMB7o2QBUQnZAS2RBpY3c/oaWKGmgqDs2jqtJYBuzCOr/okH2
         zwYO72l5L/Et+Novs1VbJf5OzphANGJPHDqnnBfnrNn/u2/aOFv9yCxij6KJitBwlSA9
         EIsWujylZkBptgGJRI5S1KVcBuNsT8dSRYYjxrmSZk+TkijBaoNeApXh7CKwnVD3v+il
         3LaVrcUj/YX2ysR8vnuBoIhVhVtC8AUm8QzwfEUoY+MKYHp1OPCPBv813YeE36s1pxg5
         MXrw==
X-Gm-Message-State: AB4q+uEiK6QqvaHaLMpeIe0kEM9UkkFH7IHPVxjWzURpQzO6hn+tmACM
	oc0hEYZYYpS4+8kEdoAVY9E7W4eoaMYi1U6GUqjy6gVQ9NAuLPruEiXZR7Ibvw==
X-Gm-Gg: AZFdTZeO0qDWqMX7+One7n775f6j8B7qXnmN4ADX5yTtZUbiCd7M/6HROQipGQ28vD/
	X2M6fjmYZkH8pkPfagSE7t2CGSvpEUQrot2tct5peqO3cSGPl9/Cx5L2YzjFY+v25BqLpqSDBKc
	jnCjxslaWOfke6cq2eefjO768EvjL3ev1BVum01qR8a9jqe5m5qeQKMcWyiNnbNBz68VixkzKHY
	lkhnJB4iWHvZgRKW295E/Qmxvp76Y9DVFZ50FrIcoSrcDqYKbypJ2SoR0UGagQhGCrmVtL/WHg0
	6tYEEZ36qsXQrroYxKdXbRVt3vHgeEzke1sKapSkRaqir4qYZFyURQMB9Sx1HmLtaGqZ6SWQHkb
	LW1MaVPO4NuU+lxCno2Mra5NMnn9UtoOAs2xinGjhtKDr3E3m0oA354VlgzagsACayRSevqoken
	l+OQH8uSZXhN8QzOETvP/vbHhTTT7Yl9TfM896inL2e1E2kBMgosAVxvRElMu58tJ699+69wwxl
	Ou/kAfrVSuALkNC9bpWcqJkP+xxt8y67uEFx1f5+91F3PVoqA4iikSKRZnqnnYZh4QIOlA2zp73
	8mnYN8JcjlqxWdmIQvCvhNa7k30e9mW3zmBnTEBbKJjuJlL9nsnkXFJDgOoVcmfTFYbllGZFo6R
	J+onOUZV0HhruSDi3BoyReJvgEyoXOMEvZx40KuVZUzxJjhm/w2AVTv1iLuahargk2vZwgFN6Lq
	9EgSYt37oM8CUGZmbzDjMpTxP3MB1/rrJn0ZnoI7eTcgGAPYZ27/0mtGro69g=
X-Received: by 2002:a05:6a00:420c:b0:898:9b2:605b with SMTP id d2e1a72fcca58-8f274dfd3abmr12821113b3a.56.1798334448273;
        Sat, 26 Dec 2026 17:20:48 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm17558088b3a.42.2026.12.26.17.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:20:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org (open list:KERNEL HARDENING (not covered by other areas):Keyword:\b__counted_by(_le|_be|_ptr)?\b)
Subject: [PATCH ath-next] wifi: ath: dfs_pattern_detector: count the detectors of a channel
Date: Sat, 26 Dec 2026 17:20:46 -0800
Message-ID: <20261227012046.1241497-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The number of entries in channel_detector.detectors[] is only kept in the
dfs_pattern_detector, so the array cannot be annotated with
__counted_by().

Store the count in struct channel_detector, where it fits in existing
padding, and annotate the array with it. This allows bounds checking with
CONFIG_UBSAN_BOUNDS and CONFIG_FORTIFY_SOURCE.

Use the new count wherever the array is walked. channel_detector_exit()
no longer needs the dfs_pattern_detector then, so drop the argument.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/ath/dfs_pattern_detector.c   | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/dfs_pattern_detector.c b/drivers/net/wireless/ath/dfs_pattern_detector.c
index ce5a6a39c0ad..cc8fe435c03b 100644
--- a/drivers/net/wireless/ath/dfs_pattern_detector.c
+++ b/drivers/net/wireless/ath/dfs_pattern_detector.c
@@ -152,6 +152,7 @@ get_dfs_domain_radar_types(enum nl80211_dfs_regions region)
  * struct channel_detector - detector elements for a DFS channel
  * @head: list_head
  * @freq: frequency for this channel detector in MHz
+ * @num_detectors: number of elements in @detectors
  * @detectors: array of dynamically created detector elements for this freq
  *
  * Channel detectors are required to provide multi-channel DFS detection, e.g.
@@ -161,7 +162,8 @@ get_dfs_domain_radar_types(enum nl80211_dfs_regions region)
 struct channel_detector {
 	struct list_head head;
 	u16 freq;
-	struct pri_detector *detectors[];
+	u8 num_detectors;
+	struct pri_detector *detectors[] __counted_by(num_detectors);
 };
 
 /* channel_detector_reset() - reset detector lines for a given channel */
@@ -171,20 +173,19 @@ static void channel_detector_reset(struct dfs_pattern_detector *dpd,
 	u32 i;
 	if (cd == NULL)
 		return;
-	for (i = 0; i < dpd->num_radar_types; i++)
+	for (i = 0; i < cd->num_detectors; i++)
 		cd->detectors[i]->reset(cd->detectors[i], dpd->last_pulse_ts);
 }
 
 /* channel_detector_exit() - destructor */
-static void channel_detector_exit(struct dfs_pattern_detector *dpd,
-				  struct channel_detector *cd)
+static void channel_detector_exit(struct channel_detector *cd)
 {
 	u32 i;
 	if (cd == NULL)
 		return;
 	list_del(&cd->head);
 
-	for (i = 0; i < dpd->num_radar_types; i++) {
+	for (i = 0; i < cd->num_detectors; i++) {
 		struct pri_detector *de = cd->detectors[i];
 		if (de != NULL)
 			de->exit(de);
@@ -203,10 +204,11 @@ channel_detector_create(struct dfs_pattern_detector *dpd, u16 freq)
 	if (cd == NULL)
 		goto fail;
 
+	cd->num_detectors = dpd->num_radar_types;
 	INIT_LIST_HEAD(&cd->head);
 	cd->freq = freq;
 
-	for (i = 0; i < dpd->num_radar_types; i++) {
+	for (i = 0; i < cd->num_detectors; i++) {
 		const struct radar_detector_specs *rs = &dpd->radar_spec[i];
 		struct pri_detector *de = pri_detector_init(rs);
 		if (de == NULL)
@@ -219,7 +221,7 @@ channel_detector_create(struct dfs_pattern_detector *dpd, u16 freq)
 fail:
 	ath_dbg(dpd->common, DFS,
 		"failed to allocate channel_detector for freq=%d\n", freq);
-	channel_detector_exit(dpd, cd);
+	channel_detector_exit(cd);
 	return NULL;
 }
 
@@ -260,7 +262,7 @@ static void dpd_exit(struct dfs_pattern_detector *dpd)
 {
 	struct channel_detector *cd, *cd0;
 	list_for_each_entry_safe(cd, cd0, &dpd->channel_detectors, head)
-		channel_detector_exit(dpd, cd);
+		channel_detector_exit(cd);
 	kfree(dpd);
 }
 
@@ -288,7 +290,7 @@ dpd_add_pulse(struct dfs_pattern_detector *dpd, struct pulse_event *event,
 	dpd->last_pulse_ts = event->ts;
 
 	/* do type individual pattern matching */
-	for (i = 0; i < dpd->num_radar_types; i++) {
+	for (i = 0; i < cd->num_detectors; i++) {
 		struct pri_detector *pd = cd->detectors[i];
 		struct pri_sequence *ps = pd->add_pulse(pd, event);
 		if (ps != NULL) {
@@ -329,7 +331,7 @@ static bool dpd_set_domain(struct dfs_pattern_detector *dpd,
 
 	/* delete all channel detectors for previous DFS domain */
 	list_for_each_entry_safe(cd, cd0, &dpd->channel_detectors, head)
-		channel_detector_exit(dpd, cd);
+		channel_detector_exit(cd);
 	dpd->radar_spec = rt->radar_types;
 	dpd->num_radar_types = rt->num_radar_types;
 
-- 
2.98.0

