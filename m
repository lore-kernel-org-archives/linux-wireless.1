Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007914;
	b=sH2v+3uvCMvkj+K8DJ06wyermRNRvCqbUnEJ5oyqEXVyTNRU1THTI2uEwmp1ubCQOsGP
	 Cf8x0Oj02lqSXUAUHTOyi4ayQRCWjZMO9Z8Iv6V4EnMZS1CGVIlN2IKXu5fhpft4NvkIf
	 IgUIQ5SaV1qLo2+T84rEpHy5x9rCkmA52d3BmkNY8kt4nHAnMAi0sxkBuURZeE0mNwXoL
	 0dEZQEc/kR+TumyFNNOsYLkLRRMIRMElghMQMlBi1BO4eXQtzh74NmZCak5PKkEnFBR5i
	 g0ZrUTfxbkKz+sHpDHj0UYOCW72G4gAPxwJoz6Mtf3pBa6z7WrE6acxBITISnlq4ZWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FynuyuEC9sdRHQ+9ZJdEBqYyPooNZIA35RodNnH7Lp8=;
	b=KXZqRueaIxbuf3hFxa26cSq0JR3lBSnmlUjU4HQZ5hO6w9Ez96+eZAM84DX8JpbZLTCW
	 0VXi/EadUi5VkETwYhGBuBi+wTrWNlgcDCOTOx2Z+DkVaT6ZC6QhWyUqjPLf48beLrzPB
	 tjCXikWuIVHFNr0GG/YmsQZ0jp+j/Lc1/9EANi+FfDw1E4BSkIrkKGGdcQT97CWGhMzhX
	 5rLPBsdJIy29vGjHVEOJ5siiMME+p55IAOnfXon7mCqDy6o0r5zaq+e9kzxaAzHFCPF1z
	 RbQejIiVXdm0BF6ydZ7pT0C4WRSSvnXpn1TRkAhzPDahqOSw2dxAnsAhZa8Y5GQ1etg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ewtjXYK2;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2AE606A336
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2AE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ewtjXYK2
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56bf0629c1so306931666b.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007912; x=1798612712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FynuyuEC9sdRHQ+9ZJdEBqYyPooNZIA35RodNnH7Lp8=;
        b=ewtjXYK2TcvYfwFm7HsWeNir751Tb6GCwHxAmUellOGkCmavAtIPK1BwiMm2Ol8O65
         p+Zlc+u+aJdj1RT+IYk4tIKTDeVqvchBwyvxCLppt0/lsEgJLNPiy2bmGfiKYW+cBU/J
         WPqc3HEXlmPu1YoATiITCFiyO47IDyaGb9h8yQnzX3HnZatNUaBD3ilyEoagTAcUqHL1
         c61REUOyDhwrEa6UEbF+KqrI6JfYG1l9kr20bWod47QzQ650/dPP7Bq4hzWnjkeKMSLR
         YzI4Moq2c8VhicQKTHdzPwteZCtPXUqzU/I7EolQZDQccTkCVD0nj7kNGkN77WduJazv
         YP5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007912; x=1798612712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FynuyuEC9sdRHQ+9ZJdEBqYyPooNZIA35RodNnH7Lp8=;
        b=PNPJ0gdnscjFrOiFUhGpM8o1Nh5p7lDPr15D2mcU0LwsYXkIbzs4bgWTb9c9B6zyS7
         may0b/z+TBFE+n0mBjnOldZzpFZrjkWFzFd04RC90HNewSYuVSfHZz9JUrM7QfRZ3ol6
         t14ObjgB+zp5e1g5oynximsBzMtZuPNl/RyxWxAo7KXoEUSwnHakiXRREJ3v3W8QCD5g
         bsHHRiJAiwgsu1nR8EhvKsvwAnFBZRq0x5dLdE1IFmqVyA1R+QLp4jta4c4qGaH0ojeU
         AeP/itadfMSBmxpy55L3jdBLVNGYdfCsZ0asxgJ91vIYBx2gAzvsOxEMUmw0iI6qVNJZ
         rQ5g==
X-Forwarded-Encrypted: i=1; AL+hErFql9CeIrs3S21+cz7q9iYklGhRXiq0DU0fwdAcLJa2X0FbtKm8JYIUCvK0lqWXQ923vauPlKCyRd9esB5kTQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2/zgNLPXSMWvCmg8dEpR4PrnCz+XiZhnqvv6DYcgkMYaoa1mA
	+EcPdAeNyYir8dF9RA9Ur11QTimj6al1SEnLtPYDWNJNd8hfHnQA34hwjZPerLOUFA==
X-Gm-Gg: AZFdTZcuQA3KRlj7nSXZiw5ZOilba2aoBO5RyBDJZyTQMy/mxGOWTwACcGG7fKJM3BS
	3Y1h3V0Bu80/fJQsFK1Et53XvfPk88DCkACQvKzlOSz4n8rqsPzEpfNB+juZ8y0014nnqmwS1yU
	t+i3KptPUIVdFHACc11Tr3q8r1ua8Xg8zVTbQDviUEeBJNmCZzIqiSrYrGTnFkYag9teq4oK5KD
	lGloQrxooogXbrvE+HDaXjKfK/gfyG595Gx7BSx8weNYaZqDrK5MeEkFxrb3Q62k9Wps68LFtnG
	P1AL6izAzRxMSxy5jJtaackk4KiUQwFT0NzlbWAZeX3ePMOPVR0Kh9KK8dWjYOX4oLV5zgFziH8
	H/ipvhlUJDjbICrcuGQlvoPp+VTV5suCEw0t+VP2EiXfCctecHCMqm/4yhWm80Otml5VxZWVVEk
	WfY2cCS/7GmuCeOrJSNKmz3v7LWMHGyQo+f5ISNPidWSIP3SixRAVlpKO/andcXMmAVBmWfUaUV
	82wuPDqxBPhbdY6gLfohL5jhr+EH5gcs5MyOv5rzM2a9zsiRPqOQN6KzvxioFiOWuRoNlLMk17Q
	ZpOAQB3VDzuNysBnHG53USf1ZAc5pFjCXw2bO1NTqHq34LNukIzs+MTpc2QWW4qNklk8SGIZfXv
	BbXreyY2ZOqG3m7PUYoOmwfSkbKMxvjr8iTo4oTnt8uUPs6aP8igp+M8cmo+gARLRmbaKM52e00
	0tI62N9pzFIys+0uuWEtW0q59H6P6CA+SObI3kdNZYx2owF4Ea3frITNL8PNk/Xa2kP/bKH6p1a
	g3BhoSxboZremJrC7fY4LEIuSnaSnKDRLcwWgLJ2n6fehLb+fk1jC0LujrRIqVtD5mC2vcYYJf5
	e/rdn08Fr81rR1uWg3xoDN5sZng79xBfZ/nMRnUVJvvfnhUckNSDdrs=
X-Received: by 2002:a17:907:9d11:b0:c59:ec12:fd8f with SMTP id a640c23a62f3a-c59ec12fef0mr285877866b.26.1798007912298;
        Tue, 22 Dec 2026 22:38:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 6/6] wifi: ath11k: offload the encapsulation of multicast frames
Date: Wed, 23 Dec 2026 07:38:16 +0100
Message-ID: <231ee7757c0104ab54ac7e86a41ffaafe949655f.1797994692.git.julius@bairaktaris.de>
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

With frame_mode=2 the multicast and broadcast frames of an access point
still get their 802.11 header in software, as ath11k does not set
IEEE80211_OFFLOAD_ENCAP_MCAST. The firmware takes them as Ethernet frames
too, and sends them with the group key of the vdev.

The group frames of a dynamic VLAN are not affected: their key is not in
the hardware, and mac80211 keeps them out of this offload.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 7627df5ae5e08..5d3f97fc8420b 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6987,9 +6987,11 @@ static void ath11k_mac_op_update_vif_offload(struct ieee80211_hw *hw,
 		vif->offload_flags &= ~IEEE80211_OFFLOAD_ENCAP_ENABLED;
 	}
 
-	if (vif->offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED &&
-	    ab->hw_params.htt_peer_map_v2)
-		vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_4ADDR;
+	if (vif->offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED) {
+		vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_MCAST;
+		if (ab->hw_params.htt_peer_map_v2)
+			vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_4ADDR;
+	}
 
 	param_id = WMI_VDEV_PARAM_RX_DECAP_TYPE;
 	if (vif->offload_flags & IEEE80211_OFFLOAD_DECAP_ENABLED)
-- 
2.53.0

