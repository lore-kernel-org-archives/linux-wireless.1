Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230664;
	b=IsqGVp1hlAvvyog9U2fGOt5YP1SLyTj4FgmDpBH4+m/m97KZDhKd4gVI7x+ZrQsut7A5
	 /9iB7Xq1rAYxfgGSYLzc/c4NNnHfKb4TQFQH6+de39KrzIuIn4Bv9vM2JwTqZi8vIA3aH
	 9rvrqp6p2EiWw7lGMwlizdohuHLZWR7pR5nPHNFcsadokyh2EH4hf6ev8kKZHDXJLV+Vz
	 EBCd7lbwRxcLkFH17QHrR+4Ui9g238Vb1Th/vfW3C23VlURkAXUFpv5NV0/Eg3dB0nSf1
	 7qinyxfvCNlIjf2Zn0By3ATLqDze+BIZTERciKjDE7OIPYmY8Ve034Hcf3nqMY9511g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230664;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hV9PJsVXzWFfADqx/b4H0D65HRjQnvm/yByfk1ngUIc=;
	b=hy7aII5WjdfH/Sb3NrFdFeJGWpbl1bWSP71gibmNHxOBatD5xplU3H8ycNp/3sp7bcmz
	 8QwMGv11GkE+5RMUyH0oGCpt8YGIpj3MWaFPWLcMR+TSvRrt1yMH5wRNDlJ5VmoZZXlsY
	 jyMYCUFPNl33JYEU3JOGx3ymHXb0MU1DylUUwEu902dv72ofcVImmRJmL5rNUIcBD1r6H
	 m3F5qxULYVziH4wNn6lllG6DD6NSpIlUn+O+pI+dDlzNzOO2AsC+1SXNQMo4M8r9MW83O
	 qQuHuIL+XCxGUvciflDxMVbBYXofztnAtBcdLpTF/9gTIoGZh0kSLTlsTWrsMrkI5yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zo6dB0/Q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099A8606A32D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zo6dB0/Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230663;
	b=Af42TSOZI+10QZRPKNz85Tgcz2uU728g9sIAi6tYvlKiuwBey+NlaOD+NPrlN+HKua3c
	 epCljs7bFwIkjPZUutNKxXwVbpeBiPhmVuR38FuwQNnXr935uj7qk3hzLz/5o+I9ieLRl
	 hP7Bo9gWFYqkyA1dOJlp3zpFk5LNgaOf6GUZX+Y9Bp5xdog7zeby5SCKAUFAMsFKCfRZ0
	 WVbqTLDCb6bqRwNAH5GlUcxi5md+W11YKy/Sq6NxH939XAD9jhiXJRy2iFt0T2jaD+XtH
	 ULtS6Uf6OxRYbkYgCrGts+YmS82Ye/v5wPDegjRz+5U0sn2KlBET/lZS27Ha4vhXFAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230663;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hV9PJsVXzWFfADqx/b4H0D65HRjQnvm/yByfk1ngUIc=;
	b=U63QgzDnU0+cIcHJLrpe9xc/VxO7J4f2lK185cTdWcn9OznDR0Ay47K+VGF4yxWr1dd1
	 6sFtoXrsHJOxaKH9nV6T55/hOiWIEAo1PUwDl03pzB0k5hBd/G6CIhtVPyWlUsv0CaUYm
	 0kFqX4QoG8yHsmOrDs1UxLCKD1YZf8HGq0t7MLG8vR93Orlt8Au3epVZg9rJ30JXR/fxv
	 /Fkmkq/PzuppnV91fClPOsA/XS2L11AhpyDdSMJHMzR9lvKKbiv/o/spSU/8Nl8Vs7RCH
	 zalHSmFAy6FPpITd/i02WwF+X8yXIeFMlqlG+gXzSipI7ZsFMVYJqmd0jrI0uYY6M4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 62B5F1F01564;
	Mon, 14 Dec 2026 06:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230663;
	bh=hV9PJsVXzWFfADqx/b4H0D65HRjQnvm/yByfk1ngUIc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zo6dB0/QU4XPFQpocCAoyPWr4tUWrrmRu82VvD/gCRpk5TYdsooymT50N04PKLG0B
	 ibYEYYvdlLZJ4qS/q3WazD8mEoOH68mUxYcG1VIWqSkyWH5tS6oeNnJCzZZU3pcEcd
	 pjIDNjYF89ttG0+oPaN5xxXfktT+KFPO7YIC+R7b9LaYA4o3H/Hdnp55g+UV1/XhZy
	 NHK42WOVdmqx+g8wwGeCYF9Pd3AGXVPk9ElqRZFF6Thyd/G5tPybmYO2skLkyPYCT8
	 nniDg/m3mtlARb5CHVkvAGrHfhRk1VS2qUjlYKfUNLDHciGEkvlnkChp6SRifB4Eov
	 Zglh1DmVubMRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED59153A01;
	Mon, 14 Dec 2026 06:44:22 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:23 +0800
Subject: [PATCH iwlwifi-next 2/4] wifi: iwlwifi: dvm: bound the NoA copy by
 the notification length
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
Message-Id: <20261214-iwlwifi-dvm-fw-checks-v1-2-b84e12bb9750@gmail.com>
References: <20261214-iwlwifi-dvm-fw-checks-v1-0-b84e12bb9750@gmail.com>
In-Reply-To: <20261214-iwlwifi-dvm-fw-checks-v1-0-b84e12bb9750@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230661; l=1386;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=HYsfaORiwlqKgp0uW3bUNjj6yUy4Du3ARkWkQ+aKkXs=;
 b=S0IERD3psSSPVdc4r5CCrR/JKE8cQJT7eZEbsfN3qHCnqzsl1GQAL/AcMxFFk0KuuxrDrHMeD
 0q6zqDreue7AJhFmqO6LKZGrIlKIokJrrfVOo/2UnSZDR9HZJxvKDMS
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

iwlagn_rx_noa_notification() copies noa_attribute.length + 3 bytes from
the notification into the NoA data for probe responses. The length
comes from the firmware and is not checked against the payload. A
larger value reads up to 64 KiB past the payload, beyond the receive
buffer.

Ignore such a notification.

Found with a CodeQL-based static analysis tool.
Reproduced in a userspace harness under AddressSanitizer. Not tested
on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/intel/iwlwifi/dvm/rx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/rx.c b/drivers/net/wireless/intel/iwlwifi/dvm/rx.c
index 1ba3ca606713..bc11aec2d328 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/rx.c
@@ -914,6 +914,13 @@ static void iwlagn_rx_noa_notification(struct iwl_priv *priv,
 		len += 1 + 2;
 		copylen += 1 + 2;
 
+		if (offsetof(struct iwl_wipan_noa_notification, noa_attribute) +
+		    copylen > iwl_rx_packet_payload_len(pkt)) {
+			IWL_ERR(priv, "NoA attribute of %u bytes too long\n",
+				copylen);
+			return;
+		}
+
 		new_data = kmalloc_flex(*new_data, data, len, GFP_ATOMIC);
 		if (new_data) {
 			new_data->length = len;

-- 
2.34.1


