Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092050;
	b=wmmYWpY1ewgHAz8/BsdZI0lzTof9RKn/EHMX24viFPOo6eK2jRf+nVQMmREYd7DCt+S8
	 9o2R9pER/4hl7ZTpflFMcyz/+o3oZu65EyNkcJE9bn81EjYzA9uoKvSD2dM8jOxGp5s3u
	 NQjfcgvu46pn7DXZUTPfsuThsOAwyIuhE49QNuXtKWiG8oR2omlNwTzs+EdNQxDEyaZXI
	 y1VWo6udkEDSDoDziDWYjHyeP27AKlpLOADAtLGvglVD5d9ma0MtohPTFIABXYqTws8uh
	 FVhyQy8rZszl5y/JxAUDwTDL3Vri8opDxRCAaBJZaYcC2nUll0Q3qSJlDf19EEs+4qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oY84P7SR0hLCBA4foDTwk9DyOKDxwU3gPAa++A4UUjw=;
	b=QWmQEhufKb5rWVRpEswjacGdqQRqb+ofUNg8HzwjsGvmV+kjplfrRXvwnlkDlMyIfC4J
	 Vjq0iqRpKMmRw9fVsusQBuZcazOAiKmQoFnODdyr1ikbCkPcrUqp2AQntyNl5OaequY/C
	 fQvsvNNY5GMS5b5O2KoGcbKwQdmS076atBtItjwGm5O/FtYEwlCCxcT+HTEKHFb/CNV11
	 dekgv9rjbFVXqrcAiQ+Ybb4cSfNxerFD74Abzmfny6ofE4W0G/wKcKIXu8fSTlwTdB8J4
	 2EOTT5J4diAExPP+QgAKHjhwrYdALPHWkbUrxNXRZNicblmAYaBFnw4yurUx4HoZzHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9+5rbZz;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54DD606A331
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 02:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54DD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9+5rbZz
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-170135e43c7so3863157c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 18:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092049; x=1796696849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oY84P7SR0hLCBA4foDTwk9DyOKDxwU3gPAa++A4UUjw=;
        b=g9+5rbZzRRgYDtTP1UZ14i/MOd8n0v2R52q6JyX6RHaFup7z2qxrpxcJAHNrwEod+X
         1jkd2UbG5tW8Dea9ntUsCH7uiO+phEdTfpPZk8fKet898MdD4AIyxaAAGyyOVtYxoncc
         bvPHc0Du15yrHcfOUQOmbUN164n1LovnHaKuKlcK2kG6S87rzTPfpgNAzxsX/SbnzNP2
         Gw2U7FA+SxvSe01bo2IzhurwMFi71EXRAfiPMYPzSEmWdmmZYa4PK+fsX5LJmL+mRHVl
         MTE6QIucAD5gNrarZGvcisZrLr2ydpYm03SGTcUrsUBjU7NOuB4/Kl3iHc5ovdtlJvJQ
         zXmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092049; x=1796696849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oY84P7SR0hLCBA4foDTwk9DyOKDxwU3gPAa++A4UUjw=;
        b=PgmP9IzUFvB1xWIsD2NBJtF8GM56kImK3od2QV6QMQ0jMCpzmGE6RMrKLhme3NDDYu
         Hen45IIpjgyWe6cyRjIZ8VA3rucWa8tu9nXskH0iafxACHTp6g9BSShCYpgwgvrBgfG1
         IC7U4HksDqPMxqNIbjXkMd8Saoni4inBnz9ErOP18GoIqYmhU6aMtIOMN3frPbOJD1ge
         MirscVGfdlYpfEfNQVJZmUQFZ64dS2MEccYvJpFK4LUUp3nFAwNBTup22g+v1/Uib2cH
         aF7N8fceIxOxa1vr9odfOCXLBh3/PJfv+L97WB8wTZTEkEE6ccsBc60qRdKK3rh7hepw
         7lWg==
X-Forwarded-Encrypted: i=1; AL+hErGNVtPcCC9349gg3rFJ3FqbV/t63xQfsC49HVWVpBb8d1tx7C4l4nH5iPtgFy9FuAVBgv4nMi9/DoWR+VQWqw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ElrqyyasJN3tea7CX5ZoH77IoVBBUkLiQVtOtnqQDcxEmoXCl
	g0bqgGbiaXBT435YYOPdklZgNtMxP959l0Gwq9mPM4Ssg0IQ4eiP/bld
X-Gm-Gg: AZFdTZfl/rqmV4AUEXgOPTrbburkkDpwd47oAhMcYYPfdDwBq5VYSpii9cbLwLyb7df
	iRN85wOP1yAQsjXJuaHsckDOCnLVemectglqKgC2NNcvl4ZuQu8BYJYf5oZyHBeV3KqqF9soxix
	UiTMoM7gjzzziQGgykg46JOgvDOqchLIBQEuky6h8nIjVQoAnIBMln2QXQjpiZ8Tq7oA28Mjs/y
	qh/zX8PY/YtacmQrflXCTOySKoQdAFdx1JdSt3U/1Ef94UfA+ohRtq2vUBP5WX/pU3YKadbt/ZY
	93LUuPXF3aHLTcFM9kC1PfSjy+BXL8z4XwCA8TJi2g4v2hB1gcCeAwrV7blnDD+ZWcvJ+tTqYuy
	d3WuphX6plwQp/p+chzYlMHRldK9zlZ0YQ9qWNhSYCNuVWyt8Hdmg06VyQUsULkTTB4EQYaREnR
	H3JU64+6Kc2RV/l4xFklViEZ4fi/tgwSLKw0bh3OIDurcQU+DJ2sfzT/X9j8PuFcUbx5Fth47Lh
	h8CML3GiPlF3ZpWi0cuA4+vCMtyZsJJWMmao4E+hkCJqutWxjIcwOJ4wXp0oqzsj5uoUa/Jcahv
	3dxWG+wiM4uTjVjM98uH7JI3eAN66/ZXvLJfP+2iodjtu40=
X-Received: by 2002:a05:7301:2e32:b0:387:11c7:1ff0 with SMTP id 5a478bee46e88-38711c72693mr3637479eec.15.1796092048944;
        Mon, 30 Nov 2026 18:27:28 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116475958eec.24.2026.11.30.18.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:27:28 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Lingbo Kong <quic_lingbok@quicinc.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: [PATCH 6.6.y 2/2] wifi: ath11k: modify the calculation of the average signal strength in station mode
Date: Mon, 30 Nov 2026 18:27:21 -0800
Message-Id: <14565cf0fb7f881262795e86f35580050ba2cd69.1795996800.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795996800.git.henryzhang62@gmail.com>
References: <2026112814-habitable-falsify-b2ab@gregkh> <cover.1795996800.git.henryzhang62@gmail.com>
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

From: Lingbo Kong <quic_lingbok@quicinc.com>

commit aadeee47e9d7ae98f7116f63fa63fcceffffc65c upstream.

Currently, the calculation of the average signal strength in station mode
is incorrect.

This is because before calculating the average signal strength, ath11k need
to determine whether the hardware and firmware support db2dbm, if the
hardware and firmware support db2dbm, do not need to add noise floor,
otherwise, need to add noise floor.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.23

Signed-off-by: Lingbo Kong <quic_lingbok@quicinc.com>
Acked-by: Jeff Johnson <quic_jjohnson@quicinc.com>
Signed-off-by: Kalle Valo <quic_kvalo@quicinc.com>
Link: https://patch.msgid.link/20240309121129.5379-1-quic_lingbok@quicinc.com
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 2661d2bc8..267daf287 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8544,8 +8544,11 @@ static void ath11k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 		sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL);
 	}
 
-	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi) +
-		ATH11K_DEFAULT_NOISE_FLOOR;
+	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi);
+
+	if (!db2dbm)
+		sinfo->signal_avg += ATH11K_DEFAULT_NOISE_FLOOR;
+
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL_AVG);
 }
 
-- 
2.34.1

