Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007907;
	b=U7n8F97YjPWHqGltQCwbwOkzYpNG2HIxujbwUb/ZP2kkhBpIGHLMQFvImwidc/5UvheC
	 yVNMl7Q4OxMtChZYdaqJ1ntjalSamdZc+clhYTMg9xKIua6Pol6ysxTkrlEdc8ExVsXWc
	 pr+go44Ang7ye8UcvqUIhnkUQo3Ma3vCN8HiPnvluhAhk8cLU4oUpJ3sUUEuGs8qyrwBm
	 Ln7gUDx7glFvMaHJq8DngwfMK+iBkA2Du14PwU0bS2OZ9navvqR+E3vj+mHKesXwm7VtQ
	 sGHN9rHYLRcov3nAobNhGafzt2UhodzDyTig+uc5TSfy019y3omHEIR6CL37ZAENZ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s14/xjR0U8Yoaoty+w6O+Zb2MDNhSKff2oYT80oRYX8=;
	b=4H3XXPBE99kcz9XacbSfYq/NhfY514ldUM2H08yQPh7+iBF//GYMF6teT3G64mUKUbiG
	 4V3YeHP3S754cqz3NsliyiPiF/8qxK5EoCoNc7AOD9+15JadP69j1tdJ8rSCUF+mNBNr8
	 Uj97fHwWK+T2VaB9EC1xhq3kQKf/ePG2Pqb7ErcXrHZ2qM6LddnoTeTWzRG/Kix7/Ex+7
	 ch7b3Foor4s3l0CIQMtGQCYiMPV+EaYETiESbcbkw59YcIMQLVYaK9TxyNW1A+kZ9gNt9
	 9r7SRTSHvn45umhqOroUXvkoTRTnbhD8oWpZxa2U0bjo14UbJAsdP+cUgtOoLlGKf4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lXfoP4SX;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED48606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lXfoP4SX
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso2009139a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007906; x=1798612706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s14/xjR0U8Yoaoty+w6O+Zb2MDNhSKff2oYT80oRYX8=;
        b=lXfoP4SXFq5/iEfBCH8wzT9iSFgBoV3JYuvjWDNlTmZKdJjanfpPc6DDc8WjEo1lBb
         O5cBk9DfoiTbsv9zWUkOokOi6PqTO4/wZrBRUDqTWhHwGPmatI1yEefnijNbqb2YrVJo
         kdosaNpKzS3gYACD7z8jvI3/7s/QvFBLSfoG5u5lGar1eT/IZAIGoMJzX+HYkuzedxpg
         G0pd/PR1Ss9VjKlHr9R4gFaUw1AnrB3h2SanNaspUpV4NY8gjV0B8J4aQMiYv4MU8Nve
         +XLUdIgy3vltx8eRXMglyzZKlDcA1DPN++dDh7Y8PmXxh3DzY5KjcI06yDtjuVsLZJR4
         R2vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007906; x=1798612706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s14/xjR0U8Yoaoty+w6O+Zb2MDNhSKff2oYT80oRYX8=;
        b=oxoh/jLlUTGSmEk2PpWT/+yzykgekoUYqVYiUd/X0nS0aBx5eOhLDfw3FCBhrDNFAU
         ympm8zMbZHyxblIIF6rlmzz1/5mF+Re0LVR4ZcOW54a5DXIuQS5DgwxVY2F13q6q7tL8
         eHw52FYWNFboPcHjtJ8JXzn3jY9mNByYtFbMX56JL3wko8QhVu5eEjcC6ZHXXNGZ6HSh
         XO6XrTE2Flro+RICx3htDQUMABqfizyfsp6K/G5y3NFd/CzY6bgvlDwK00/A4odfeNVM
         edHD/sKTQ2X3Nc73Vxjg6XgV7YTkHCzeuF+lKIaxbq1wTLbq9AoOyuhW++uLVUbdDPmH
         E1Xg==
X-Forwarded-Encrypted: i=1; AL+hErEYiaw6wU0AIMkoOuZKYpdvvRb6PEXGwOeHbVo8GbDx4ZH2q1oM408IezICgpmiVWXk1bUo1odfAasaGZkznQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjg16kM7GFFWkPvb/2JFdEPNdDwZO+D6v2j0lHi0O+MBHxHm6Q
	FrUcaD+zPDBjS4VPZ3nkdo+qX9hmq/6GhfimKfK1ptC8R+O8iMjiiBbxUmoF5jMgvg==
X-Gm-Gg: AZFdTZcLGRl5lDbmzaZd2ffkE5OvBPmF/DqlnN3TB+LyAyPqSlYJNISWcsYlWUP8iME
	VtszrJcxB88+cCqkf3uH0Ahm+Lv1DuT9aiAv++OPCDellNrvLjJZaOAOldYL7ABgFt8vB1NkBcU
	tpUDGMm9cD+QRHcfaPmtg0KD2jm7k17QB27cRY2eQ5+GQdOsvIFJeiMtvgntsF3Coya5SsKocFB
	k3p7GeGCplOJ4CHsShokgLsLCCTxEl8Uo0hLe34pjy1u4Q/8u1Hrjrcv2Y6DhKq46zdfEiyYRIX
	rlWWC72jMicEL96NE2808n1UpH5EubvG/5ldBjObFTvIjDhF3P1D7VWk3jRL2cep1CjMQK6xdvO
	befNRMFOlBYHAtmMUuYo9SSn89XcrX7XHITnHuHXrATz02KcvUP1NeL2UN0z2EKupB8tI6v1roa
	DFsjIO7A7UqHfIEIrixeH2wW0FV6AGAlCLKa8pPp4iqq3mDsXR8YtKoH4pC8WbcHxam7pHv4fKG
	5rTnDlgG7WpnB5lFmT2ExkIkg1fzG7/vC7WbFpOJQulfObwfUfBTnyZ3Af/B0/p8J3Eb/k1EcEb
	iyNI+4HGdp25X8pGkMdzbZ6TYr8SY88Ej1KDY95cNSXJ29U3AhQV4vTNvB42W4nuxPE3SM0ePYg
	FCEvyMhw7pMHmOU67vVUI7Jx44mHL5/B0EvGIARLinU8yjaLbVOkPuwt6/WSqhnd3SLC1vy8G04
	1F3GScKJHsccwwjD2U3Ynbn66jL1pOHmOhDSv89VMEUi0k7fXV07bu/hRj9pIUsAdxgE5xqdR++
	jo6UT3/sabAL36VjtMZiqkmM8l0sKO8iikQHSbH3MNIS0UzBCdVWBKiemtytk5RcEe/7QoGz9vB
	rcK04p1sa7JWwf9tv1otxYkQ4lb+xqr88w==
X-Received: by 2002:a05:6402:1cc5:b0:6c3:5923:1e7a with SMTP id 4fb4d7f45d1cf-6d2fff907f6mr2538771a12.29.1798007905565;
        Tue, 22 Dec 2026 22:38:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 3/6] wifi: ath11k: give an Ethernet mode vdev Ethernet frames
Date: Wed, 23 Dec 2026 07:38:13 +0100
Message-ID: <2ea782ef935ac7bf1050affb7433b9e07aed6515.1797994692.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994692.git.julius@bairaktaris.de>
References: <cover.1797994692.git.julius@bairaktaris.de>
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

mac80211 hands over some data frames with an 802.11 header although the
vdev is set to Ethernet encapsulation: all frames of a TKIP station, and
all frames of an interface that does not use the encapsulation offload.
In this mode the firmware sets the A-MSDU present bit in the ARP frames
it queues itself, and in the EAPOL frames that follow them, but the frame
holds a single MSDU. The receiver takes the LLC header for the address of
an A-MSDU subframe and drops the frame.

An ARP request to a station, seen on air and decrypted, and the same
request handed over with an Ethernet header:

  QoS control 0x0080  aa aa 03 00 00 00 08 06 00 01 08 00 06 04 ...
  QoS control 0x0000  aa aa 03 00 00 00 08 06 00 01 08 00 06 04 ...

With frame_mode=2 a TKIP station gets no ARP reply and has no
connection.

Turn the 802.11 header into the Ethernet one the vdev is set up for.
EAPOL without a key and software encrypted frames stay as they are.

Fixes: e7f33e0c52c0 ("ath11k: add tx hw 802.11 encapsulation offloading support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 45 +++++++++++++++++++++++++--
 1 file changed, 43 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 4d564cf72365b..7cd595920c198 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6514,6 +6514,45 @@ static int ath11k_mac_mgmt_tx(struct ath11k *ar, struct sk_buff *skb,
 	return 0;
 }
 
+/* On a vdev with Ethernet encapsulation the firmware marks an 802.11 frame it
+ * queues itself, such as ARP, as an A-MSDU, and the receiver drops the frame.
+ */
+static void ath11k_mac_tx_to_ethernet(struct sk_buff *skb)
+{
+	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
+	unsigned int hdrlen;
+	struct ethhdr eth;
+
+	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP ||
+	    !(info->control.vif->offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED) ||
+	    !ieee80211_is_data_present(hdr->frame_control))
+		return;
+
+	/* Software encrypted, or EAPOL before there is a key */
+	if (!info->control.hw_key &&
+	    (ieee80211_has_protected(hdr->frame_control) ||
+	     info->control.flags & IEEE80211_TX_CTRL_PORT_CTRL_PROTO))
+		return;
+
+	if (ieee80211_has_a4(hdr->frame_control))
+		return;
+
+	hdrlen = ieee80211_hdrlen(hdr->frame_control);
+	if (skb_headlen(skb) < hdrlen + sizeof(rfc1042_header) + sizeof(eth.h_proto) ||
+	    !ether_addr_equal_unaligned(skb->data + hdrlen, rfc1042_header))
+		return;
+
+	ether_addr_copy(eth.h_dest, ieee80211_get_DA(hdr));
+	ether_addr_copy(eth.h_source, ieee80211_get_SA(hdr));
+
+	/* The type is where it has to be */
+	skb_pull(skb, hdrlen + sizeof(rfc1042_header) - 2 * ETH_ALEN);
+	memcpy(skb->data, &eth, 2 * ETH_ALEN);
+
+	info->flags |= IEEE80211_TX_CTL_HW_80211_ENCAP;
+}
+
 static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 			     struct ieee80211_tx_control *control,
 			     struct sk_buff *skb)
@@ -6526,10 +6565,12 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 	struct ieee80211_key_conf *key = info->control.hw_key;
 	struct ath11k_sta *arsta = NULL;
-	u32 info_flags = info->flags;
 	bool is_prb_rsp;
 	int ret;
 
+	/* needs info->control, which skb_cb overlays */
+	ath11k_mac_tx_to_ethernet(skb);
+
 	memset(skb_cb, 0, sizeof(*skb_cb));
 	skb_cb->vif = vif;
 
@@ -6538,7 +6579,7 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 		skb_cb->flags |= ATH11K_SKB_CIPHER_SET;
 	}
 
-	if (info_flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
+	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
 		skb_cb->flags |= ATH11K_SKB_HW_80211_ENCAP;
 	} else if (ieee80211_is_mgmt(hdr->frame_control)) {
 		is_prb_rsp = ieee80211_is_probe_resp(hdr->frame_control);
-- 
2.53.0

