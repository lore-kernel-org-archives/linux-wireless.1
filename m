Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612550;
	b=Ue026fhqgyS8b0UgjtdQrVnpmvjL6Fb4rafj9bMV/PxHf8P9jyUw9hGtmbHXFXb9456L
	 IlCTrGsul0rn3cTyYGSxRIUFmo5+s2R6FHlI1wb159NYAaJzCcjnAq48ahYecUOzP+T5K
	 guE8NO7bi3HnoP+xHwfzR3TJ6zr+8skpL+lETaHGGCE01xfkBVIpRn0pZ9CIS7jhukVVm
	 lLn3xtlnkRL/s/Ht62NzxvaZ+aLvEsgKncxOGjhO4UDCU8BZvlkoy8W58WGzfwwf+7Rjq
	 J58DOO3rqKzXrhK04IcbrkMBHpuASGPV8+e9U3SBv8GvMNYqH2A547jrC5crhOJo3yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a3Qi0Qyk6+LJ12doM4snBnb/QA5ChPiaWX5/KO7h5BM=;
	b=MigdK4JMBFruO9AsJv7Bq4qhdkfziNRDvtYHHvGi14txujYxwwggWmjhpVaSAgyeBWNg
	 KiBDsIFOtbbTo0oTPmG4oyZHrm3z+GT3phF1M41ruaIHpyC1l0yFR4BB6TAIBFWTU/G1r
	 Dly1+VxzsnF24HkqgQmGjUqpujNXenjXnK2DT8DPV7OmzQDCx1pclgko82jMgxLZTuHjM
	 037Lwp3+Y3Ycmv27HOZnPV+Sw9JWchfxjEEu8JPYHY2eKao0SA8l00TscuaWAwuCXlYi6
	 asqG16CeuuVtc+YtVX4FhNbgKrLySxO6v4qeskmMGe5YKawxtzdOkBj3a8mYBTGwLXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E9pgbEQu;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A99606A6A5
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 03:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A99606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E9pgbEQu
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c526cd606f0so286042066b.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 19:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612548; x=1797217348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3Qi0Qyk6+LJ12doM4snBnb/QA5ChPiaWX5/KO7h5BM=;
        b=E9pgbEQuFJSq1ZsZYRyGSqD+FcYgbCsfEvTuiiO+t10cyMXZ6LtZAnBYrXeMYYrduB
         O+oR58Z2g3ficCxJj2lp8bWy2kBnIfHmhu0sHCB0W2m02hUwyev7DeciZBG7gi3Ocz+q
         qymps5MmD3HkmOkZKjiwPZTRIUf1qkATYPammP1YBgAy4boiroWAQXbNiQsUDJq4repU
         prciJhSpF1UWBKNQLYzWffRPvqwlhfQgRkY22NwDI/sodY97RzQ+0ZwyKDwOZwSKvExD
         vCMr1zQOt2kYjRXXEETm8P7ZvPFRTOE1hpgPLDSdIWXOjigHmR91OXf2p/mCbm/BvQuM
         9MUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612548; x=1797217348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3Qi0Qyk6+LJ12doM4snBnb/QA5ChPiaWX5/KO7h5BM=;
        b=YEL2dUUOt5aPB0QtmfGbRLLdyQIUh8JC1jqPPVHCdcjYWsFRwxoL1yzo7cL27lcdlK
         OTKkzxm96zsI8/glmEujSZ447QFdWBVWoKeGEfaOPRSPuJcWtBqtFoFFYAHTeu+aaN5H
         +rn8B5bPfTj/IQjvZ5C5MeIwUpVvbrHbNcvdknfQR1xXcedOpzqbBH5HlIjV1cP9ueuK
         ThpMtdvwSNhvx5BML93jNtaeg8vMeaCPvssGrq+sIlzUN82jDaxREFhlfrnAe2buTYVr
         cZNDMTPiuMswddMS9wRj07fdVgaLgfkDR0cDYcr/vXwr92LdhGuBUEpk6/tEO1RT8fjt
         +7Eg==
X-Gm-Message-State: APuU4Z90XY8hJ6Io0lJTzSdVCBEZ6YDytqumjU8+je6Wo+oFkmWb/JjO
	5SRXIhOARuQyjvVMCli+sujEL5lzf8uv/DBCEhweSWrXWRx5WZUKi524N2bK3GJ3qA==
X-Gm-Gg: AZFdTZcb547hO1crGHVTbqejU6CnsThWr4It1uoaFnis/fn6seMhNYFa1FUZy1TzRcX
	BJXpctV5xffKNL/lwyDIc/FlnUf+5gnMQM7UyzvFHdPsDB46Bx+j3zlCuvee4nhy5JHX6xm47rA
	JZXQ5d2ocDDbSYt4N1fc1rRUVf8UiW0zgB5Ba8P3LGeVNi4ObzNntE9wvCXGh4a3dqucORezKkh
	I34i1eT0Rx8lqd0zP4KSRIDlMB0SlHVNK5ltLNKe5alkGvNP+eI5jVQ8syZqXOyuQznxLRYwF3Z
	y06/w7/30kcR91UDhASkVuwb3cvB4yomfckmKmDyEflRTp58vfpSKZ2O3VhxzXg5ILK+9Rxf+8I
	AMlMPH/yAKUnLCTB23et6Eg8OyzRcCwMq4vZMi4E7hmIPh23FmECdMi8FQUSbwP9sDbN00fYqjS
	bPEqIFpY26tLvNW1NW84jg4surVDnf9xkDOZLFywJ8Afi9x4+QHLia8ViCQ2RVb3eU7zaJzZCae
	+mhBXl4+vv2ID6oQsUFQMUh4hRm/snEr0q9cOUau4c6l6Bu/hWtmbtiQekFXGuHQFuA9Ba+121r
	jmf1udewV51qiRShbVRkWWVJpInusAoAuSWbMeBEFkDf8SDKrupDOGBkqHcJf+jS306XHb2ZeLF
	XI6T125v1rRicZd8XNH1KoFFUzvY35WJnXwiIYhCyth2ekYt16ZYQEI0g4E/QsbdQTcX2lkdKxH
	lgZYc/nBFO8TchvRA6xTtzFEAA4T0TTo4+eCVXrbA31hBtPuiHwfN0KkLIPoRTlE/3yy6vRBa8f
	dyJ4P7ElzgVfPVvjVfLBiNzyz6EzO6OtKLRmU+L+CIiaFFe6XuyizZ9Q/g6OGal9IbjQsRzGz/7
	W+T7TTZTKa9auXbxPIw/MvhOJTJfmSQZ
X-Received: by 2002:a17:907:9618:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c52621da5admr515899366b.9.1796612548298;
        Sun, 06 Dec 2026 19:02:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:27 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v3 7/9] wifi: ath11k: take TCP batches as long as GRO builds them
Date: Mon,  7 Dec 2026 04:02:11 +0100
Message-ID: <20261207030213.849855-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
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

The netdevs offer ATH11K_DP_TX_TSO_MAX_SEGS (16) as their gso_max_segs,
but a bridge or router hands them what GRO built on the ingress port: up
to 64 KB (the default gro_max_size), and for a frame list up to 64
segments, where tcp_gro_receive() ends it. At an MSS of 1448 that is 45
segments. gso_features_check() clears the GSO features of every frame
with more segments than gso_max_segs, so validate_xmit_skb() cut each
such batch into one frame per segment before mac80211, and forwarded TCP
downlink reached the TCL one segment at a time under load, when GRO
batches are longest.

The 16 is no limit of the TCL: each segment of a batch is a ring entry and
an MSDU extension descriptor of its own, and a ring has 2048 descriptors.
Raise the bound to 64. The transmit loop then takes a frame while 64 of
the 512 TCL ring entries are free, and a batch keeps 256 bytes of ids and
descriptor slots on the stack. A batch whose airtime does not fit the
estimate is still cut by mac80211 before it is queued.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change.

v2: no change.

 drivers/net/wireless/ath/ath11k/dp.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index a923ba792e4b3..1bdf2f564dac8 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -81,10 +81,13 @@ struct dp_rxdma_ring {
 #define ATH11K_TX_COMPL_NEXT(x)	(((x) + 1) % DP_TX_COMP_RING_SIZE)
 
 /*
- * The most segments of a TCP batch the TCL takes whole, and the payload
- * pieces of one segment past the headers
+ * The most segments of a TCP batch the TCL takes whole: each segment is a
+ * ring entry and an extension descriptor of its own, so the bound is what the
+ * stack builds, the 64 segments at which TCP GRO ends a frame list aggregate
+ * and more than the 64 KB of any other GRO aggregate hold at an MSS of 1024
+ * or more.
  */
-#define ATH11K_DP_TX_TSO_MAX_SEGS	16
+#define ATH11K_DP_TX_TSO_MAX_SEGS	64
 #define ATH11K_DP_TX_NO_EXT		0xffff
 
 struct ath11k_dp_tx_ext_map {
-- 
2.53.0

