Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839120;
	b=bj8fWllwewGVAt1R7RlCUWKi2kKeGT6aHQ3MYHkKdU99cuLVjR8whopT8FtFF6fmKxhW
	 dkSTxlVTx27GCJ5+eKU0Y3h/SJBJrOpq6x05P25P7xvX/Eu3JutbRMezL4p20GvmPd/A9
	 zUjdVbwbp9Y0uvH5jSX0yuCetYYoLElJ9ku5DmYwBEpoqCrtRqzJA+NJWtDaSxxNC2u/9
	 dv693ecH2jlFyrVw2jmjJkzQwIv/qsaGwpB/12ottNfkN62KJ2IdjRdmLNW40fFFMo98c
	 9SWh24iSHf3xS/r9B6PymiZwjweJmtEcVfilB7uwYKi8mQT60Vgnp55uhiBK3kLXlbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bv4/zullcfqvye8IKSIoy2dhIJV5tHCDz4m3tMlSZbE=;
	b=FflYqJwIGvTjMHqXzKVclOVy+iGQyhIiwhq6mGBW7KLhNuxZqD0+d5/0fZ/PEblVazFc
	 dwT5c7mkaNSZs8rUXQSU0J1OIrweggIuA3eN61G+huwP9CClqKA4xGpEusyvch+W9dqGy
	 C/p0D+7oIrFFW8ydVE+50z1oh6QjbVhuOw4acn3TYv7SvrEPVvZfZrNlc8B4pH8vx4DN5
	 uYE/JILNKkl5F4Q9qvQ+VTwhKLd4n4/QDlHaMQSAuQ2PR6kjOV3Ui14S2txHnysNpuZNV
	 F2WX7Fv1RWJqC/njn67o1rZZQ5eXsLqgSfuJMbbZzF0vWrmUR+jwyyVYdTXBy5U7PcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2iUotNk;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5892606A6BB
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 07:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5892606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2iUotNk
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8910d8f6so4444165e9.3
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 23:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839118; x=1798443918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bv4/zullcfqvye8IKSIoy2dhIJV5tHCDz4m3tMlSZbE=;
        b=i2iUotNkbpsIxBCFDr7nUFZsClZhA6nfBLBKBT2b3wO9byrzzrl2ksJN5MqnewpVVY
         0LZJXet4cR3C2dotTBAWhFVlVPu3ROP/ZiYvQGWP3Ohm8fOjTevVPjCg0E36qPsRY69e
         uVWRtksNg6oFcNf+AZ/gO0Pe4FfOdLas6Eb77YBNHF5CM4cYLpuP1tR7rNjb/ClDM6bH
         EB2GGM5+r5aUYjeq6qbSukJS4Q+/GGRCittIG2S1yraS5qIAUUtsmvQg1SFC/ILHKuGQ
         qSykw/ElF9G+mU8s8m62fiRT7JQDPSTcZWeLcjO8h7F/sK5D+h8QGJ/p9Hzv39P0zB7F
         aQpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839118; x=1798443918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bv4/zullcfqvye8IKSIoy2dhIJV5tHCDz4m3tMlSZbE=;
        b=W6Sc2Nl+TkyBMYZqum6KrdFTCd+Kn/n0iFcZ0MgGIORa6vIzrOLOXTkU1myz2w6gTv
         12dhzevVxt4e+QZjxcun4AHD9yzSx+RSJZ4teFhz61p/bge6fQR86TW8u2mKM8nHFE93
         Tk47WAWlAgSV/peavS+kYodhCI0dTfteHmAHvXxg4/VGgvXRDwvvWAk+mevhMlcxF8KV
         ZlRJlfgl95TbHZBf6htXJXH3oI6ZrxRwaVlnopFuFiYdcukNcqmwzbBufJ9+s3Dz97g6
         U5gP6YHS8Nai60vlvTzXgarseJU7+t4qKf4Zrpf+TbYjAs7BpmTDR3hRWJ1qS13LrrOT
         FIyQ==
X-Forwarded-Encrypted: i=1; AL+hErFOGUk+TOFRuFebIN8tdQZ1+/39oRCPZdCM3UWBjS49gvYv0qvNHeUtZr3ct8Wu1t6VA5jIYpfIibdWbC9lOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHp7CBmsoxbg3qczRFe5yGjb0Y3O1A94mYuTAiKkLQRPvGh6oZN
	l++KHPwrj51fL+5zHbIh07ogWmshg6J9g5oANEGKPedm5Jq4XH5wW4vM
X-Gm-Gg: AZFdTZfTJmInCbbpbeWWF5xYFpOVSGp0pX26PLe/9ealzz4Z2mol+pbdOp+IHYxX4vr
	FS4NezJqqh0MZEBNcZiRAXTVI3GbYb/HkNzsziAxKMGZ8fObCqjuXZ2abme6DDuXXRYE61qTCO5
	KGXjWjU/JGfTFUvF5osL22F/qOMGA+waGbDptN+lCF+HiuL7c4tV8ToWv3YXH2eMeXJjRQdZej1
	PkZIr8Dhty4d/rOSDVnSFdCi+Cu9JonmJ9ehu1Xus7gInX3h0Qo/EWDrC7ArKXx7J+u/FrmnfTo
	gtij6bFX6AQLFiRqmaNx13fdwAuNcBeQU6Bqh3qKn+aI4EdFnEYbpQxwu4Xeq5XBZeMcJDLPyQo
	wJmS83PqbfSlklKIp+PKVAf8VcN/zVVevXSrsGYHLgqOTXk9Ee2SAxRvY4Xly8Vu1PhzdcXo1aA
	7RurMk02cuqE7vL+Uv9tlwRUFSo4aSbnNv0ffQZIjBC1jxSK01jUrLL5ITgDuNrR7uAGejnGZTq
	xBV2T5BS90j3KhtviT4X9JwLxLiMbiys6rJorKq5aAvljcEr/6GOKszASEoWJK5M74JZTQ3b6Fi
	EzDm6Ag1xO3Ku947wtcRZb4G3xeC8zg2WrqBnZbTG89X/IpJ1ta6igD0ziP5Bupa4cowdDMtOPh
	ycDvMkbjpyADAw3YLcRe5N+EpP0wz+20HIZVCjZWwnl1z8Bfpjh6OQtngQWTLbEMLCMTRaR/pMU
	tGQCQVIsqmKQgqHuOI9menDSHbfY143JRCZYIetOq83gAq9C3BUDW0cctXBQwq+F5ijtXQxnq2Y
	23Rxpzj8TztKeL1ZxjE
X-Received: by 2002:a05:600c:4e92:b0:4bd:9efd:c3a4 with SMTP id 5b1f17b1804b1-4bdb247b66dmr99105185e9.0.1797839118048;
        Sun, 20 Dec 2026 23:45:18 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:17 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 4/6] wifi: mwifiex: do not take a firmware error for an association
Date: Mon, 21 Dec 2026 16:45:07 +0900
Message-ID: <20261221074510.27297-5-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221074510.27297-1-antoine.pichot@gmail.com>
References: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

When a laptop switches access point during a download, the driver
sometimes reports a connection that the wifi chip failed to make, and
the laptop waits for nothing before it tries again.

When the firmware cannot associate because of an internal error, it
answers with status_code 0 and a_id 0xffff. The driver only checks
status_code, so it takes this for a success. This patch also checks
a_id, and returns an error to cfg80211 whenever an association fails
without a response frame to report, so wpa_supplicant tries again at
once instead of waiting for its timeout. It also reads a frame header
only from a response long enough to hold one. The comment above
mwifiex_ret_802_11_associate() says status_code is 1 after an internal
failure; this firmware sends 0.

Seen on a PCIe 88W8897 in 8 of 195 associations during a download, on a
WPA2 network. Without host MLME the firmware returns the same error (3
times in 500 switches during a download), and the driver took it for an
association too: wpa_supplicant waited 10 s and the laptop was offline
about 14 s each time. With this patch, without host MLME, the one real
case was over in 6.4 s, and 23 of 23 simulated ones were reported to
wpa_supplicant within 22 ms.

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Fixes: 36995892c271 ("wifi: mwifiex: add host mlme for client mode")
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 .../net/wireless/marvell/mwifiex/cfg80211.c   |  4 ++++
 drivers/net/wireless/marvell/mwifiex/join.c   | 20 +++++++++++++++----
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index de09876961fd..5cf7e96dacfb 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -4624,6 +4624,10 @@ mwifiex_cfg80211_associate(struct wiphy *wiphy, struct net_device *dev,
 
 	cfg80211_put_bss(priv->adapter->wiphy, req->bss);
 
+	/* Without a response frame nothing will be reported later */
+	if (ret && !priv->assoc_rsp_size)
+		return -EIO;
+
 	return 0;
 
 ssid_err:
diff --git a/drivers/net/wireless/marvell/mwifiex/join.c b/drivers/net/wireless/marvell/mwifiex/join.c
index 259140395d35..fb844e24f45e 100644
--- a/drivers/net/wireless/marvell/mwifiex/join.c
+++ b/drivers/net/wireless/marvell/mwifiex/join.c
@@ -661,6 +661,7 @@ int mwifiex_ret_802_11_associate(struct mwifiex_private *priv,
 	struct ieee_types_assoc_rsp *assoc_rsp;
 	struct mwifiex_bssdescriptor *bss_desc;
 	bool enable_data = true;
+	bool fw_error;
 	u16 cap_info, status_code, aid;
 	const u8 *ie_ptr;
 
@@ -674,7 +675,10 @@ int mwifiex_ret_802_11_associate(struct mwifiex_private *priv,
 		struct ieee80211_mgmt *hdr;
 
 		hdr = (struct ieee80211_mgmt *)&resp->params;
-		if (!memcmp(hdr->bssid,
+		/* A short response is no frame, the rest of the buffer is old */
+		if (le16_to_cpu(resp->size) >= S_DS_GEN +
+		    offsetofend(struct ieee80211_mgmt, u.assoc_resp.aid) &&
+		    !memcmp(hdr->bssid,
 			    priv->attempted_bss_desc->mac_address,
 			    ETH_ALEN))
 			assoc_rsp = (struct ieee_types_assoc_rsp *)
@@ -690,6 +694,13 @@ int mwifiex_ret_802_11_associate(struct mwifiex_private *priv,
 	status_code = le16_to_cpu(assoc_rsp->status_code);
 	aid = le16_to_cpu(assoc_rsp->a_id);
 
+	/* On an internal error the firmware returns no frame, but a_id 0xffff
+	 * and the reason in cap_info. status_code can be 0 then.
+	 */
+	fw_error = aid == 0xffff;
+	if (fw_error && !status_code)
+		status_code = WLAN_STATUS_UNSPECIFIED_FAILURE;
+
 	if ((aid & (BIT(15) | BIT(14))) != (BIT(15) | BIT(14)))
 		dev_err(priv->adapter->dev,
 			"invalid AID value 0x%x; bits 15:14 not set\n",
@@ -723,13 +734,14 @@ int mwifiex_ret_802_11_associate(struct mwifiex_private *priv,
 				mwifiex_dbg(priv->adapter, ERROR,
 					    "ASSOC_RESP: UNSPECIFIED failure\n");
 			}
-
-			if (priv->adapter->host_mlme_enabled)
-				priv->assoc_rsp_size = 0;
 		} else {
 			ret = status_code;
 		}
 
+		/* There is no frame to pass on */
+		if (priv->adapter->host_mlme_enabled && fw_error)
+			priv->assoc_rsp_size = 0;
+
 		goto done;
 	}
 
-- 
2.56.1

