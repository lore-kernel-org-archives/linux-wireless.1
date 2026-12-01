Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091259;
	b=cyt4O3NI0vMqMsSzfMgtLdpqP4aCFjQUd6IAT+/8ILDjAriHxxm1NFzBJcVLHICf2MkN
	 wQrgmZJQon4cc8hdz+3J/xbJJ+y3oCQOeQri9vBy5oDScI79CRfqgZOhOQlferGcl0kpP
	 Ed0Kpt4FrJ+aUuaIdO1aQ0+Sr2xEjDL3p0Aa7TSO8GN+xEd229LPYx0Vf0SAtTIeGVgu1
	 uXscDvyL632CRhLwLhsgwQ10FBsFJHowUP3kw/y8wiFfN8+ytLCe6nCE8PR2ue2lq0os6
	 I5nwQ8CqR8Db/RTAh5KvffesQf3q+SIhfyxDNWILfseMJwgmUG0CvCRoHe12WjTZcyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091259;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=ga2njIz6ZZULMBuK1NMMNMMLTqwy/P784wVbmR3HqBE=;
	b=N0LCK6q8y35092mgr0/C1Npbiev8jGWH4Wsord4mRLJGRedhTHl5IYC35JFbNSd4oKlU
	 PYrec6khO4VfpS7Ple7gxalDhYrU5UUDrbpuWXxOS4DUZGjHsWSTfqGnr/X0w6yHjnIlL
	 sIR/cDFBO8NXrSdvlNR2dFExPftwBfYmaQ2HRBUgAE1z1I/bWUuzyKMwnhuyfblteGdfk
	 gCcfsGGfA6FFPrx69Sdngnb0pS6hUrLd4IT9H4CILdBb69Y4RkYGYomuKhPNCDqu3k9yk
	 2AOoIcxOCd+ZIAsQvqLXz16yinlVJdsemmYPgDPy+nROkElE0aZpjM4O4pIfC5cTkAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=QE+mpPn3;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003A0606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 02:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=QE+mpPn3
X-UUID: e2b02972ed2c11f1a7aecdb2598be72c-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=ga2njIz6ZZULMBuK1NMMNMMLTqwy/P784wVbmR3HqBE=;
	b=QE+mpPn3AhDi9WjxN1wulVA6ZiYXfAe6EBqTz3Kfv+iS1aFeATuNVxQfLVYp/iV6n/KrbYwemrBxUfK5BuR8kXRcoT+8qC/WbzAy9uis+CMi0pcwlH8vCvRZRPmkeTFr5vWm+5ItWHI+w697LVzD6qyzElqcFl5AVrBuv+XaJBw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:d1bd1557-1939-47f7-946e-5e763bdb9c25,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:b0318ac,CLOUDID:91167c2f-44fa-4344-a743-f4a5c29cb786,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e2b02972ed2c11f1a7aecdb2598be72c-20261201
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1531968250; Tue, 01 Dec 2026 10:14:06 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:14:06 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 10:14:06 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <jared.huang@mediatek.com>, <jb.tsai@mediatek.com>
Subject: [PATCH] wifi: mt76: mt792x: use sysfs_emit() in thermal temp show callbacks
Date: Tue, 1 Dec 2026 10:14:04 +0800
Message-ID: <20261201021405.396872-1-jb.tsai@mediatek.com>
X-Mailer: git-send-email 2.45.2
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
Content-Type: text/plain
X-MTK: N

From: Jared Huang <jared.huang@mediatek.com>

mt7921_thermal_temp_show() and mt7925_thermal_temp_show() write the
temperature into the sysfs buffer with sprintf(), which does not know
the size of the buffer. sysfs_emit() is the helper meant for sysfs
show() callbacks and bounds the output to PAGE_SIZE.

Replace sprintf() with sysfs_emit(). The output is at most 11 bytes,
so the behaviour does not change.

Signed-off-by: Jared Huang <jared.huang@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7921/init.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7925/init.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/init.c b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
index a87ebcff547b..63fdc45e21cb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
@@ -28,7 +28,7 @@ static ssize_t mt7921_thermal_temp_show(struct device *dev,
 		if (temperature < 0)
 			return temperature;
 		/* display in millidegree Celsius */
-		return sprintf(buf, "%u\n", temperature * 1000);
+		return sysfs_emit(buf, "%u\n", temperature * 1000);
 	}
 	default:
 		return -EINVAL;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index ad51f71babd7..710fb39b5100 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -28,7 +28,7 @@ static ssize_t mt7925_thermal_temp_show(struct device *dev,
 		if (temperature < 0)
 			return temperature;
 		/* display in millidegree Celsius */
-		return sprintf(buf, "%u\n", temperature * 1000);
+		return sysfs_emit(buf, "%u\n", temperature * 1000);
 	}
 	default:
 		return -EINVAL;
-- 
2.45.2

