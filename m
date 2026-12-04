Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351401;
	b=BKFwNnpPhXjKS1qrSMEjKdxg4RNNNQCqzB3GkeD6CeeDMiPQbtckYNB2DsfZAMlCzoLl
	 q51NuLhYV7Cj4liYD3mpcu06ZSUI0FoT/8NuDC7e5Xs1zxnCrJc1CZUhBNpFeXL/YhbLM
	 ZNFils0oYDidi60gwUoXIxZbl7GyO+VkM6qGOo0uNFbMX9frfUQLPVauiIl8MkHWEUN7/
	 2vOhhg+xYtGY+DrKank8XTj3878bTgVwmSaxpoq95Uo0rAD3+v2PH+eoH1PfDzUyTJ2O2
	 NVmg8aU8Iaa6y5xLe8qD1+tdac0jS8VlG0VtkCdrcYlPWn7oV9q6rp7sbmWKT0uKGLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351401;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8Xz9fkTAFqz/7/e5YVV1NEhuYoU7zNPOwiU7K0eXrT8=;
	b=QlUf6HL+uOrHBs4iMMwZCKfJ1YaRgybJKewv5HDPQVmB+dIgJWlTEj84Mbu+LhdkYtwz
	 eP0QpKZJp2GOEO+eRA8F8bc5oTLbGYc5+79fR9YBaNoNCvMMtbsJkCP1xdvMsWsMvOOMb
	 8j+hP3n3IoWWDgnFabcw5rdoaj7foVIACPIcEyHBZbYBninYQSnoArPBoXD+NZyqxcpCX
	 kaay1epw2nn1+IF6kr6+9XxxWXNqDxVDdKTN4ky29FRm6HdimRHS2aBUXpFDblmREmyDe
	 OFRH2TMIt3pQMWuLg5qU5tIEH+FPRZ2G6ZkQeOZDoBawROb3bdh/H9Bj/0vg+e605EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ewGjdstn;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB69606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 02:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB69606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ewGjdstn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8X
	z9fkTAFqz/7/e5YVV1NEhuYoU7zNPOwiU7K0eXrT8=; b=ewGjdstnBz0U9UCJ1q
	geaeURdF4tkd+7Eo8Y1rBWhMLpC5NbFx1jGIhWfCBCWrghzRdP/aoueQ9JyY2J7B
	TITqgu3KjksOeiyewAX+oeU9+eslPetmm6Jt4kdHVmoKAtLS+uCkol1hqoRkhOku
	TBmmSvtYZ2a8jypdtowZZAsaY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnr4ebJRJrl_C5MQ--.19672S2;
	Fri, 04 Dec 2026 10:29:47 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] wifi: wext: use IS_ENABLED(CONFIG_CFG80211) in wireless_dev_seq_show()
Date: Fri,  4 Dec 2026 10:29:44 +0800
Message-ID: <179635138474.74470.4467800234628338426@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wDnr4ebJRJrl_C5MQ--.19672S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFyrXF1kZw4rtr1kAw4xJFb_yoW8GFWDpF
	WFgayqkr1UW3Z8A3yxJFZ7J3s3Ga9xJrya9FZ3Ka48GF1kXr1rtr9IgayUJF9rCFW8A3Wr
	XF4vq343tFWvv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUhTm-UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RvOl2sSJZu9sQAA3k

The wireless proc iterator can identify a cfg80211 device through
ieee80211_ptr when cfg80211 is modular. Its built-in-only guard
nevertheless omits interfaces without ordinary wireless statistics.

Use IS_ENABLED so such an interface can still be listed with zero
statistics. No call to the cfg80211 module is needed here.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 3d23e349d807 ("wext: refactor")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built wext-proc.o on x86-64 with GCC 11.4 and W=1 (CONFIG_CFG80211=m,
CONFIG_WIRELESS_EXT=y). No runtime or hardware test was performed.

 net/wireless/wext-proc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/wireless/wext-proc.c b/net/wireless/wext-proc.c
index be6b2b695bf9e723f0070178b4fd46c041bc5d1e..33aff575ed6b1251512a513bf4f4735005b00ac6 100644
--- a/net/wireless/wext-proc.c
+++ b/net/wireless/wext-proc.c
@@ -38,7 +38,7 @@ static void wireless_seq_printf_stats(struct seq_file *seq,
 		if (dev->wireless_handlers)
 			stats = &nullstats;
 #endif
-#ifdef CONFIG_CFG80211
+#if IS_ENABLED(CONFIG_CFG80211)
 		if (dev->ieee80211_ptr)
 			stats = &nullstats;
 #endif

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

