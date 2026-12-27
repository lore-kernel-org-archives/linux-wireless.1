Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411538;
	b=rLhjLKczESFe7+1c4EM8kJ6ueja9ypikvpQzfPFo4f8mNCRiT8zBqBcUu4er03lTD1pU
	 YKX2bh9H7oq6SRNrZXtd9PAWUjJLer9zLhgwncTaZk0AFwLAoPgd+9jL97uoXkqj6JYlY
	 kY4Md5NuFlRkF6peJudSpOIijsjixF6ZBFTvTmNQZzsQCmhmehroLalzbsYwHsjsqKX4o
	 u4v/k0iORee8MQN1s1CccEog9pJ1GovjiVJdn1SdeGqNJ8WJCfiq8bX88t5fIFfIFU/Qf
	 a3/RyHhoxvWB0lpcMNTYRiznhMngz5QgwodjWWyt2I5bIkKB9o0ISoybFde+lhk0q9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FUWm5t2MiCOtvSW/WVdP+fIqNv6gMNGJZf/mlg4VUZw=;
	b=IuMKe3DstqkGRazWlOehDSg7laet3VzUujZAmam68JbaBfHNuCTkuf9XMXQpgUlELKQ6
	 jve9CBfIHGA0ByHZ3XmlcpS5eZny0vsye0Q3/1zkBlYnav5c9580JtTTiZ7761nH/TltQ
	 KIHv/GrUOrtaylr5ECgOgtNeB1nJudb/OioiB27nIOHmPthjQOoekn0d8r7u1YtrQn2O4
	 OliBPvNC0p+WDQJG/LlYB/rByG62p0rlaXYS5GAOsZSml+54did4IKQ+yJfy9EZCu2TyZ
	 GM1LmM77vQHUAOk0b74GDmXmdaxn61XjkbzXdl8DfkjAyW/B+t+0NY+kylUUPHqXtrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+ULQBPL;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA678606A32E
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 22:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA678606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+ULQBPL
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso29694925e9.2
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 14:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411536; x=1799016336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUWm5t2MiCOtvSW/WVdP+fIqNv6gMNGJZf/mlg4VUZw=;
        b=L+ULQBPLnR5QwOyz+Rhai479d3+/7xyzrGFkwHiL/0yL15MBXnJqg10dOfW+wsMp/F
         ikhSRQiKYPDO1xvRfzikeGjgX5P9p7rb2Sr+OUvjZ8bF4UqNKlLwngTn1Bf9U4bG5crc
         dYK0rqhQfiaVfGL5MrWrCSm2L53MA6tkgEIveqAZRv/rrET0eoBsJFviRmqMSovXoZ/r
         YtqV2lLCEG8eOJ991QtRcnJvaSOslaO6plaszFxARXzcXz/Y+LaNkumVxpE2G1o+NLuq
         G0nfJ30BvesmAlG1yP1XeVnIsXn9JV+vf3wgTI8dms/kjGptl03mxxOahyQmlaKeuW3X
         BW7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411536; x=1799016336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUWm5t2MiCOtvSW/WVdP+fIqNv6gMNGJZf/mlg4VUZw=;
        b=E7X2c6xhb6bNj5ZcJ5wtAHaXvNL1nTWAt6wZufonkUGl2ptFUqN9pdjXweb7IJuqQD
         X5m1qc9hR2MQ/17l0nd/BZ+YfwrzQl7rmJ1IxbB92n40EWXsvwWmRJeYu7y56URLC7ot
         Frtm0XIH6jzIuZFtLtzxjwRaP5eAON6cFRn5X61Hf7cYY8LmXjv9uALEACw0Fa98eMBf
         Kr4O7Dylv0H2ACme7PH6ICPNGcAPkoConRLQstw5Zx+A/SUbF+6UYGW7Wnsp7GBJoM/j
         1oWuHVQAV5j7bHhyK4wmCKmt8vR8Rk5Nvat2CwKtihGehy33MMMmXSvIA51ICtiDpeHu
         wkog==
X-Gm-Message-State: AB4q+uGCEVd0ncEi+qWhUY/9Bjq+GRSRT0bFgT+9KHlMHjy3cgMDBP9Z
	rYx4zFMtu2KkhJM+WZDH9J6/wIGo6zuc2rSo0jfxogr2wHXOOnbxO81mBEHKXEKnCQ4=
X-Gm-Gg: AZFdTZcbbvPyiXFo6nQ6CI5de5BDZIwpbk25erUeXNO7TIk/vL9kbhW2SmbjPGyKeTO
	ObwkwCzwN1YvIakenhne2hj/IJ9F0SGMRWtYPDNgXi4edAD0h2UnpE4CztWwMPuy9c7SSLVOB6z
	Z2VZt8i5X1or8SsW/mV3HMiX8Jl5GswHCD1s4TVPvzx/t5jncajHNctlp4JTRJyfyaQaKyUvlPZ
	MAu4Fo+MQWOQ7WEDXkjcSXDP6jcy5s34xkRDn97zFfBqsCajDsP3RIrGiQoQhIX87ZwjruHyh8e
	1ISSzvfmU3JxbxCvSvbo7fzOR76jflIsb4ppBXPLuzk22C7k4wV/xC20Yr6twktvaP4K/H/ecCA
	MbHfvkpEAQslRt9bLa4mHUuRW7XNo4/BuAA/iAyc0hc1dbLRroTlF0Wlf0O/qKFShUNN/RrDGVG
	BPu40Q0y27pA9PjgnuDWg6APrPcXH/M3TdcKaB9K4tUb7ruSvXX9eFXJrcF/Q3qdqsCD1z8raa6
	iflyfrg6YTWKm4Et6QDXZW/QE/C9moeTcFkas0dZhwiLzm8QkyQ4PE+YPK12EMWxl2v2GGG7i1x
	F9RsYiFYlCnrUe6F6y9LsTrUW2+qVw4LMBZs2h/4L96FVUvVwMzalrzgY/8xEWz+ToPh5lmxZOh
	BG1YZjdMM3keNq5hcDzMXqPnRqVdzhyp+jRw/FjzejDP91rDrCkRifHnUf5l35GYwxjY4LgXtA6
	kvd8aVXlsUfRg7qPYnAuisB4gCem4X746EOe0u4hfbH4+31kKRcVZZGdZv7go7hcNJpj9XrlVGf
	VerjXJ/ZJ8=
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id 5b1f17b1804b1-4bdd53ca3b2mr215137995e9.27.1798411536164;
        Sun, 27 Dec 2026 14:45:36 -0800 (PST)
Received: from localhost (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm456576365e9.2.2026.12.27.14.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:45:35 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: miriam.rachel.korenblit@intel.com,
	johannes@sipsolutions.net
Subject: [PATCH 6/6] wifi: iwlwifi: mvm: reject split RX headlen larger than the MPDU
Date: Sun, 27 Dec 2026 23:45:23 +0100
Message-ID: <20261227224523.63753-7-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224523.63753-1-divittorioluis@gmail.com>
References: <20261227224523.63753-1-divittorioluis@gmail.com>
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

iwl_mvm_create_skb() computes fraglen as len - headlen after only
checking headlen >= hdrlen. For split RX buffers headlen can be larger
than the MPDU length, making fraglen underflow and adding a huge
fragment.

Reject headlen > len after the hdrlen check; this applies to the
split-RX path and to the tailroom-limited fallback.

The issue was found and this fix was developed with AI coding assistant
assistance.

Fixes: f2275822cbb9 ("wifi: iwlwifi: mvm/mld: build fragmented SKBs for split RX packets")
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c b/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
index 7bdbca3..925f424 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
@@ -142,6 +142,9 @@ static int iwl_mvm_create_skb(struct iwl_mvm *mvm, struct sk_buff *skb,
 	if (unlikely(headlen < hdrlen))
 		return -EINVAL;
 
+	if (unlikely(headlen > len))
+		return -EINVAL;
+
 	/* Since data doesn't move data while putting data on skb and that is
 	 * the only way we use, data + len is the next place that hdr would be put
 	 */
-- 
2.56.1

