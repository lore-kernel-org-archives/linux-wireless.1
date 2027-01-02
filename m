Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798917182;
	b=u7hp49qswTH1bSlSPc7XTEZzt0GZR1ImZZDx90Jkx9UwmQBCi2eyv6U7koLr53ZRnhK9
	 3Phy7HUUirtANWJYtICFhYv0z/Tk10d/PAz11ikpPfSBtO7JkjYGFHIPX4DQAwiPAlPKg
	 nDzG+DIKVH7qcIhgcxeguCzbnqO2IgSinw7JY5JV9YZnVWoxGRfkSCxIi3dS01cMipjfm
	 zZzUXKX4hQUJiYVDZL16TDAFZ+ONMCc6A6OonppTQgKsxGHgd8lZcheCa8j11ihaK2aFi
	 rWVltdroqK8/ernbiXgyZxQqI7C4hCGuXhzxorn7lVNAbByg/kkerbEHMjtG6OxTq7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917182;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zmPKlgO4yAMGJHbK0URRwz0TODrZxIQMPSxbbRRvEGs=;
	b=4ECzCmjpMHWG7HNkErB6emf2Ou8+DMTxfSA26tCroP+gqmakOBGrNfeDUd44Bs6MIj/r
	 nY1yIAYRh4nhjEylWf8Bqbx5m7TDJc5vAgXOxmGYfA6YdHuCDqk3qT/w3LDqb63712pRK
	 Cpp6yEhpxLT/4uYy5ObWVO5glZuO0fnjkfUajEXz09Kz+/zalwezRZ+uJqULDnTszp9Z5
	 X6INvuZxZzfZhi0EyEPfzpKp6NPR7nSLWf7E89u4gaFP6Gku8yXT8437OYAZdpa7Yecuc
	 xxFk0JC2VlfzyPtQbsOeTZKd7UkZYPjrNf/RfvN35MC5O3ucfFHYQzoYcZkPzPf/YJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDXJOd+f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F32606A690;
	Sat,  2 Jan 2027 19:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDXJOd+f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798917182;
	b=YF9SNQPb9XU6vUs0Fjj7UuMAmplc9Kgms5E7DFsFWmZ8h6RzhIhSmw7ZD713gxQk4HuG
	 9NBgBtIY5Zt18mQEzeSihKKmp1HUV/Xfu2Pd30ZvSlQ3vsRkcKvYxExnYEnxiJiIs3FNb
	 2Vw9t/u1iGSp/oG64RCgxcRVSVDvn2xPUVAL97CQ8VoT3+XhdV+XNTQU/JaeUfypY9pk6
	 vayMHpa/ogOz6nCmFgHG5oS/PGXziBv67Ri+1Bm00VM5kLQ4cYLbkxihGcgfNoVR8anq8
	 u9L7ta7iDP+kGRJ6KBL5/AwKB1swwuIKo2yO+zBSOiPHOhEtp38CiiWQJU7hN3eoofg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798917182;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zmPKlgO4yAMGJHbK0URRwz0TODrZxIQMPSxbbRRvEGs=;
	b=VjvaZSzC48NUQQruf1psU+No6z3B/a8iEO7O9yQCZLYV9MIpHzvZFWpuPPGohAOdcatq
	 EzUTItzpcADGkTiCowVGq3Idu7hB400pZ0HSclYzFxEpd04eIorqQFo/PHmuhq3lk66rb
	 +AqnLpVgXgSeS4InAt6o99jJwYRwhjCIbE3KH/JCFleRHXkez4u7IDGS7h7HWvkQ+fyUo
	 sn8gZMZiZuKcMI2KhbxH0ffxvDwqSB3JPhMWiaI/giXhGPGRCEc6B5yp7anrPavrIG/lx
	 1+bK6ttrOu3bpSpAoyc3cSyYy2uGWWhO7c7RARsqGhDMlrubQH760wH4NWzY1+JQwqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A75C1F000C4;
	Sat,  2 Jan 2027 19:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798917182;
	bh=zmPKlgO4yAMGJHbK0URRwz0TODrZxIQMPSxbbRRvEGs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RDXJOd+fZt7FXphtxQikTkgNIwUAvwf+86mDy1k8qbdgvVAJKAQVNZdzyi7koddWf
	 lyeVd1Sx9pDPVC8owXjommDVpO9nEybDTc1FxS/XGF0C42rdPrSc+yyxjvxXl7nfDW
	 tFe6lBUuIMdelpuaORtKfDIdIIkeAKSrt941FaxHjNv/9V0HdEPUbi5opqwwf1cki9
	 a416IV3oWVcAeIaNdcf86tBAEP63+Mqtfsxsdek+3s6c2R5bwXWclR9C85XqUUSmdV
	 XtqA8DTCnkmOSNvELse/3nrFOVeRVM+emFBh6gFMGEIn++EQBnOgzOQTLHv/M6E6jS
	 whVAC1bqmqyww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29122596D1;
	Sat,  2 Jan 2027 19:13:01 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:12:59 -0500
Subject: [PATCH wireless-next 2/4] wifi: brcmfmac: Return
 BRCMF_FLOWRING_INVALID_ID on flowring create failure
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
Message-Id: <20270102-brcmfmac-error-paths-v1-2-6456e86017d3@gmail.com>
References: <20270102-brcmfmac-error-paths-v1-0-6456e86017d3@gmail.com>
In-Reply-To: <20270102-brcmfmac-error-paths-v1-0-6456e86017d3@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, Matt Cabrices <mattcabrices@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798917179; l=1772;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=Q5qvaQsd4VeT/j/jaTSGGDhYr/jp9DM4HvrL1lcAbqU=;
 b=+OPG4obhYpsWHjvXZoMTC3y9SnXbZzTH/6OHBFFtBiVSo9Qn6V7gVYKS3p4sBGbcvYHxxr3L7
 vqEgxcJTUCWA/ZY5vpNHssxjxpMOkKjJEovvoDka7YG096QaakNde7r
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
Reply-To: mattcabrices@gmail.com
Content-Transfer-Encoding: 7bit

From: Matt Cabrices <mattcabrices@gmail.com>

brcmf_flowring_create() returns a u32 flow ID and uses
BRCMF_FLOWRING_INVALID_ID to report failure. That is the only error
value its caller checks for.

When all flowrings are in use or the allocation fails, it returns
-ENOMEM instead. The caller takes this for a valid flow ID, and
brcmf_flowring_enqueue() uses its lower 16 bits as an index far outside
flow->rings[].

Return BRCMF_FLOWRING_INVALID_ID in both cases.

Found by code review with AI tools. Tested with KUnit under QEMU: with
all flowrings in use, sending a packet crashes the kernel without this
change and returns -ENOMEM with it. Also tested on a BCM4390, with the
out-of-tree support for that chip: with both failures injected once, the
driver carries on and the next packets go through.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index 35cbcea0a..b75b18f29 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -143,11 +143,11 @@ u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 				break;
 		}
 		if (i == flow->nrofrings)
-			return -ENOMEM;
+			return BRCMF_FLOWRING_INVALID_ID;
 
 		ring = kzalloc_obj(*ring, GFP_ATOMIC);
 		if (!ring)
-			return -ENOMEM;
+			return BRCMF_FLOWRING_INVALID_ID;
 
 		memcpy(hash[hash_idx].mac, mac, ETH_ALEN);
 		hash[hash_idx].fifo = fifo;

-- 
2.98.0


