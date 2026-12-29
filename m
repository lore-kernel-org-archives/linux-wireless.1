Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546337;
	b=FaBStSut+ju528lD4PXs00wxYasDUNxhWGS1H8QQFQDzbFNIGhlLPqaFgmv1wks/2yWn
	 K2n2+xjwMMbN0DRh1Q4m8FwTAj3cTq6+Wke0cdT0U4J60kL024UzXU361g8qtd05wvV+k
	 uG8oU1yT7frDNBdNeh79k9qSQKU+mQATqjEuRQSq76uWWWEAsZiLqRFSVHvi7uaEFdQr2
	 C5sOT0lh9L32y+Xni5Th9tSQ6qcRHeHQV2p21Pw9wyU697LCL1s9Lbn7SPuAgavDoaZnU
	 BdVua8gapFjSIGtGB65pm3mzWzKlyVoWktR6TIH6StoYBoNKL0RsVOymjr9kKhuT31g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UFJePVOCfKxuDVxaSIYF3LAdeeV3pKmEpDRi1nLfPxU=;
	b=vVjUzo878CbXAMYP0MX0hP2RQrJ3PcXa0A3TxK3YKPJZYhOthvD1b3kvnje7WtnfOIKW
	 UwTIT3BpTw3Jc7SZv9uX19XdpoJYG2AY2VSGxQowfPp9XnBpQ44SqSQ76DSburc/P85zP
	 mTvkTpB+bzuE/tWk2ZueaaGmxJP9wQJlFQlBxc3QsuQG4nPdm/Fq48sbZQs+q3KbCGHgY
	 /eBw1KZzgfQ2s3j31ZebTnOXWg5rhzJeVmMNGrQUDilZrGvyriqh7D1aNXvx2cypWXfBO
	 iNcxDporQx26ytM8ydtbhBrobRJCFpvxiEWkZlP3TcdscMYFDjpjzi/orWNWW+snFEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOJvprF1;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69D6606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 12:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOJvprF1
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1696931f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 04:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546335; x=1799151135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UFJePVOCfKxuDVxaSIYF3LAdeeV3pKmEpDRi1nLfPxU=;
        b=EOJvprF11GJ8dUjqCnHMSgl0S/5Yny5j7Nbc+ET1oVZP8DEplUIyTcJFBcnERxqMIj
         mKBT5MJnHzajc9nQs1zlELB7GuZILILuSYqAqShGvi4kdTq7CuWz7Kosklb/JIH61UXO
         979sMXjyh+a0m2KL1uSH++bl18+cGI4pY6+SDqIQBou1Nq/h8meCrNnZdJpM23K1htUv
         I9kDdB6GBenpCIE/oxdGHHmcRXG2BhzduDnf9vOcPNgO3UviqsdhL1nqm/BNn9heu+fN
         aWKdFL5WPCEgU5q0gRRDgYmnJrnfDwhEOQm8sEwyatdORefnIUenNOmggGHWsACqvzjG
         PebQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546335; x=1799151135;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UFJePVOCfKxuDVxaSIYF3LAdeeV3pKmEpDRi1nLfPxU=;
        b=NSdzrxSZ/BaI05e57BGY4PKzvw2UwHSjE5E9ye9bRcoJ1cRDkTKVSaPykGWz1aKSKl
         pgQlPKhISXBYxhhcnz9nl+N+DmrhjNdmwSULiDQVabYDDb4XDNL7PQhn6XV5ccRS4v78
         iWgFt6UsA4uIrknuvgjmf9JVGnlECS2K4SsE8FvB1ktuOV4cOPhyy14NEYGkdaHMRueC
         I7qarQBXr3mAwWn4rrvhrGx/kIx0tHpNPqSj8yUHCEPejWVWdPyzWV8Bs/d/AuR8hWoq
         5SPpn7J6aXl9YucdGsVEH76wnw4irdrtoxBNmmjsMSnt8MhHE6uhHt0uk0LpGCGYGpfN
         0z4A==
X-Gm-Message-State: AB4q+uFkoQaooZP3oGLX8wAnYWJ3oNr2HKK8aDsN2Wgbkwd0nFwKB/pm
	SioqInkT/z2kg7R0g3qAPPLeiiUXcwHV1oJbK/jqQxy7IdvcahvXcJZE
X-Gm-Gg: AZFdTZeJIgyW62gO6UbT6APLpMnC/Lb+cxy1C17WVFLYoG9XUTIxWHpoKVidT8NHaN4
	tl0zb/moSrsliz+3P7VT3SQpdFWcufp0Ekag426skZql0uF1BA5ZrWxov5tKlX2V84Z5gxuGKpt
	jbiYWnV2Q+yF2Uh8qZuADCRCnUFAz0bW8RdofipeM2x7wegy3N10rHhNLCQtXhyAdUuLDm/t2Gv
	w+68SUUfBKFl0mt2KblMQu8j8DpeWV1WbWL9IumctACc9DH/naJuNJ3F9HWIbo+ViALU1cK3Ngu
	AiyYG+VKeKmj84ZhpoUHdbZmM063rSHQ4lu+/rMy4qFxDsRdaCM5zvresvMukQOuur77hH94XiK
	Ms1EiBrv1b8w3Om98UFLLznc1Zn6aCgNMFtYHicgnqx/Vj+o4DlePBYJ8dBBbJ4uXOks4TQGCLg
	Y3G+2JAWnz8FEjMVcrRpQfcbW36KgOqcvCozRPqA5aq/69rCVhqLnOz8S/tK6MLzB2ijcW7ZzTo
	ZbGbkThzuCMSlOMJi7WVNlGIRLPsLReAfhCBw5GY4mAV6b8s1JX0jF8mM489MCZngmzL4MKtqoc
	q/9xV7vRZ2rW6N+w1fwREczodjWhzksPg9wXb7txH7nEpBkZyhc5oL0vt2YHyB9w9czmppjEWu5
	xrQ==
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr27632326f8f.32.1798546334749;
        Tue, 29 Dec 2026 04:12:14 -0800 (PST)
Received: from oldium-gen2 ([2a0c:b181:2:2001:78b6:1589:52d0:bbfa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm13587438f8f.0.2026.12.29.04.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:12:14 -0800 (PST)
From: =?UTF-8?q?Old=C5=99ich=20Jedli=C4=8Dka?= <oldium.pro@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Old=C5=99ich=20Jedli=C4=8Dka?= <oldium.pro@gmail.com>
Subject: [PATCH wireless-next v2] wifi: cfg80211: fix the DFS region used for CAC results
Date: Tue, 29 Dec 2026 13:12:00 +0100
Message-ID: <20261229121200.40-1-oldium.pro@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

The pre-CAC DFS region checks do not take user hints into account. When
the driver hints US and the user sets CZ, the CAC result is handled
according to the FCC rules instead of the ETSI ones, so it expires after
2 seconds. Use the DFS region that applies to the channels.

Fixes: b35a51c7dd25 ("cfg80211: Make pre-CAC results valid only for ETSI domain")
Fixes: 8976672736d6 ("cfg80211: Share Channel DFS state across wiphys of same DFS domain")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Oldřich Jedlička <oldium.pro@gmail.com>
---
v2: manually written commit description, removed unnecessary comment
    saying the same as the code
v1: https://lore.kernel.org/linux-wireless/20261226201711.584-1-oldium.pro@gmail.com/

Tested on OpenWrt Git main with ath10k (TP-Link Archer C7 v4/v5) and region CZ.

 net/wireless/reg.c | 46 ++++++++++++++++------------------------------
 1 file changed, 16 insertions(+), 30 deletions(-)

diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 090d21739..c0fea32d8 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -1155,6 +1155,16 @@ static const struct ieee80211_regdomain *reg_get_regdomain(struct wiphy *wiphy)
 	return get_cfg80211_regdom();
 }
 
+static enum nl80211_dfs_regions reg_get_cac_dfs_region(struct wiphy *wiphy)
+{
+	if (wiphy->regd &&
+	    wiphy->regulatory_flags & (REGULATORY_STRICT_REG |
+				       REGULATORY_CUSTOM_REG))
+		return get_wiphy_regdom(wiphy)->dfs_region;
+
+	return reg_get_regdomain(wiphy)->dfs_region;
+}
+
 static unsigned int
 reg_get_max_bandwidth_from_range(const struct ieee80211_regdomain *rd,
 				 const struct ieee80211_reg_rule *rule)
@@ -3010,23 +3020,12 @@ reg_process_hint_country_ie(struct wiphy *wiphy,
 
 bool reg_dfs_domain_same(struct wiphy *wiphy1, struct wiphy *wiphy2)
 {
-	const struct ieee80211_regdomain *wiphy1_regd = NULL;
-	const struct ieee80211_regdomain *wiphy2_regd = NULL;
-	const struct ieee80211_regdomain *cfg80211_regd = NULL;
 	bool dfs_domain_same;
 
 	rcu_read_lock();
 
-	cfg80211_regd = rcu_dereference(cfg80211_regdomain);
-	wiphy1_regd = rcu_dereference(wiphy1->regd);
-	if (!wiphy1_regd)
-		wiphy1_regd = cfg80211_regd;
-
-	wiphy2_regd = rcu_dereference(wiphy2->regd);
-	if (!wiphy2_regd)
-		wiphy2_regd = cfg80211_regd;
-
-	dfs_domain_same = wiphy1_regd->dfs_region == wiphy2_regd->dfs_region;
+	dfs_domain_same = reg_get_cac_dfs_region(wiphy1) ==
+			  reg_get_cac_dfs_region(wiphy2);
 
 	rcu_read_unlock();
 
@@ -4283,26 +4282,13 @@ bool regulatory_indoor_allowed(void)
 
 bool regulatory_pre_cac_allowed(struct wiphy *wiphy)
 {
-	const struct ieee80211_regdomain *regd = NULL;
-	const struct ieee80211_regdomain *wiphy_regd = NULL;
-	bool pre_cac_allowed = false;
+	bool pre_cac_allowed;
 
 	rcu_read_lock();
 
-	regd = rcu_dereference(cfg80211_regdomain);
-	wiphy_regd = rcu_dereference(wiphy->regd);
-	if (!wiphy_regd) {
-		if (regd->dfs_region == NL80211_DFS_ETSI)
-			pre_cac_allowed = true;
-
-		rcu_read_unlock();
-
-		return pre_cac_allowed;
-	}
-
-	if (regd->dfs_region == wiphy_regd->dfs_region &&
-	    wiphy_regd->dfs_region == NL80211_DFS_ETSI)
-		pre_cac_allowed = true;
+	pre_cac_allowed =
+		get_cfg80211_regdom()->dfs_region == NL80211_DFS_ETSI &&
+		reg_get_cac_dfs_region(wiphy) == NL80211_DFS_ETSI;
 
 	rcu_read_unlock();
 

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.55.0.windows.5

