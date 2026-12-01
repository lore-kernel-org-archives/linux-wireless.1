Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153193;
	b=EKcK/rdZtCpQxBD9/6+cU7r/jMQaim9AGy+ful2KJoAAwU+gaCUQE8xJz/g00qT9XTh2
	 G23K0caHm+Xnc6yE1HBJtaEfpToYhHpwAhFrwOVuQJ6oAbRrx9OCvo+WND40pu1gzaogb
	 MJwtuDbx25GBRXqzjc2JNrmj663l9rQT/EeQ6fgWfnwX2iObv+DL+q3GRA0Jbc433lxAi
	 2h5FCRonbLBXqmTtQb7wbbrjuvwjRerV0E0+CEuw/nEO174CuP2lIBNcvRJEr7dK7j8hG
	 dfWyy3rwtGQrVEGqK1TmcwgXqHEoQzA5TMyZWvJNvSZwWwkd485mwN4fIU9mNaSTzQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153193;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UUaHhtl9l1lcYiVEzYoD0yE08vKSJb9iHf0HvkN+I5g=;
	b=CTs6VjdDFE/265Cq+KvuxKkdlxjvoTaVOx9al0t7bhNgag0tP+aC8V7DexF6y+7WZsio
	 1uZfrHAliDWW6A0qyMRfi0rBASVyFeiqkdZMMFCe5uH1Om1AKUxSvUpaSnwHMXww2b5VM
	 1OoertHuwgy4uPf9rZ9A+e+HpZB0/9rDG8FhGQL+KFLLiQMzNS+ckrL3VVF5eRaIbP++2
	 vrAlX5nROQaqk5cJGkxZmHv6a2eLbOeJ9U9LPsYp8nNfJkqK6XdzNUUacPCm95CYi8m0V
	 NFN4f+1ycE7UGViBVdz/dw3ZbtvVLcaFuLNo84yI4ITN1krg13I7M/p9KBM5IKS6UUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDey5gga;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851D9606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 19:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDey5gga
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153193;
	b=1yA19QJ94cUhzKMlaIqa6Ha/TnBmP+Eyp6w2CiSGx4RzbALGoVcv4Gxz8EuTl7J2mZwN
	 jATyfSF7G15dpgNMgg/cY18f5fKhoh6YbZuaQ3UIqNIAlxfgSrcIO210zSe5dQOUSbZ0C
	 48hK8FXiq0Ok1Opv46vhnSuwf7gPW/FTHFWF9dKiK386KMp/QtR/l35J59TpZlT8BHllv
	 Gx9GhXt205b4VU3F8Mmkphd5K8vNsHVbpbDmoUliykCsEUtG/EYbP4O1a1OS7Tum/AfuA
	 55wbwAQiEVpdLHtzgUXCGzi4ixQJXe77sXWOBAeHB2UsRhl7JFlREGRaWpIjU8PqYHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153193;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UUaHhtl9l1lcYiVEzYoD0yE08vKSJb9iHf0HvkN+I5g=;
	b=Y9IOGiKM4SQ6JKU8EmI5ndDZKIC8a0uKdnvUEMB7YWRl8Yh3pQs2JfI4FVfGa3e68fgg
	 ErpLzg/fyc/RW5RMBdlqqgmkXdFRTHhPyyupQcSHbdZRh+0qhpLjPIpoTDgAGe9bxanz9
	 lSCrOf2IxzopFdWQKARMct7V4tKl7lYyfRi12SVUzeQK7Xl8nLiyLlEkA16VSJgcetM1D
	 pjooMJ0eM/xEufAbxbmmsL9mTvhrjCLXsH2xfcwDKs5l53e/PLX9aqN8PF4lgPk+VfCa1
	 q717bdJYpnxGbp5kLIQbsafYZ2pFuvyrvSfzHf3u97QIN+61ko4BStzs55M0QdYCV8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6485F1F00897;
	Tue,  1 Dec 2026 19:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153193;
	bh=UUaHhtl9l1lcYiVEzYoD0yE08vKSJb9iHf0HvkN+I5g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YDey5ggaeZ9RSVCMxbOrznF9UunOl3ZfqlWv1BUIuXTbc1L2Znb2CXjNdOOnsm0VQ
	 93JLf93XFiPdUdlJ1o6xwyexzjyUvCYTdZOPidiRPwr39WNBvWrrqdt1unseM9bGpS
	 RtnIvvGa3EyXA34cRd7aIdk5xqXAiY/Zu/cHvGTeq2xasObnNxjnLOvHT3ADuZlE2Z
	 QD6boBOVv4NTVizExvuy6PRBgPonKOCL0a5seJmO1FnPJZt5zs4/7TUuJ1/xfdcIvK
	 jyqmBjcS+CDbFi/2/3KeNJ3fIyX+tBh3uAb2gS1EPWgBuFb5F4sdZERwV/nz9UtjYz
	 CxAUQlAKL5dCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E96884EF3F;
	Tue,  1 Dec 2026 19:26:20 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:26:17 +0400
Subject: [PATCH ath-next] wifi: ath11k: map the device BAR only once
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-lpr-ath-v1-1-f74354048f9a@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywqDMBBFf0Xu2oEk9P0r4iKN0zoiacikRRD/v
 bFdHu49Z4VyFlbcmhWZP6LyihVs2yCMPj6ZZKgMZ9zJOmNJXaI5ZfJlJHMO4Xo4XjwPBtVImR+
 y/God9kPkpaD/L/q+TxzKHsO2fQHu5kkXeQAAAA==
X-Change-ID: 20261201-s2p-lpr-ath-07cc9458aed0
To: Kalle Valo <kvalo@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153179; l=2040;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=ty2eYjGrL7qCG680rPkoW/7G/nWgvGpi9XdFzmGxFb0=;
 b=pupKb7miscUI2Le1l5IPLRqEY//VB1JqcImnvIprQgYntrwH82NnuKcdglZU5IuIC91iw0HJv
 eouEJzZ49DCDg8Ha+zbjMzx3IXp9hUEOnfpCjuVi0HNeiKx+D4bA5Z0
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

On hybrid bus devices ath11k_qmi_request_device_info() maps the BAR
reported by the firmware with devm_ioremap() and stores it in ab->mem.
This runs every time the firmware QMI service arrives, so again after
each firmware crash and after ath11k_core_reset(). Every recovery adds
a 2 MiB mapping and the previous one stays until the driver is
unbound.

Keep the first mapping and skip devm_ioremap() when ab->mem is already
set. The request is still sent and the response is still checked.

Fixes: 676f8905fff9 ("ath11k: Fetch device information via QMI for WCN6750")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Each firmware recovery on WCN6750 maps the device BAR again with
devm_ioremap(), and the old 2 MiB mapping stays until unbind.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.
---
 drivers/net/wireless/ath/ath11k/qmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b957..d82730b08e78 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -2174,6 +2174,10 @@ static int ath11k_qmi_request_device_info(struct ath11k_base *ab)
 		goto out;
 	}
 
+	/* the mapping is kept across firmware restarts */
+	if (ab->mem)
+		return 0;
+
 	bar_addr_va = devm_ioremap(ab->dev, resp.bar_addr, resp.bar_size);
 
 	if (!bar_addr_va) {

---
base-commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029
change-id: 20261201-s2p-lpr-ath-07cc9458aed0

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


