Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028510;
	b=lkqNGnbVKNxmZgL36ltjRv4Bj2wf7N7FpOCiItgj+y+lEi2UWmyt259lpEQRPiyNr8pq
	 Xget1xfEtuGCROaSxLHTanrpUkm4C8hh4ho6PmA5Voz8XEECgnJAoHVWp2g+fIeITYDiU
	 pRlAFmZ4JCJiDm6sPXnOWEagu+SyGX/OLhyaeEG7u1Y1gQbjHuYct/M4GjQq5TrPBlKhq
	 zWtXLOMArKmhOIJGLQQuUfJBeRKMN+fSJK8sVcIT2F9ulkfgY32HJEUMe9Pm8Ue5YOraw
	 CnNWzMTG9E2f4L8QSJQr6d8diY4dVFMjFr+GjvDzmJGLBjxcaUX/F2XS6x4K3wOsEMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=;
	b=mo2XBNERZQtc0HOwpNApoaRIr96X8dZY9+vyUF19N7d2TWHsASI31zR7bjGtuhv6c1Cz
	 NIhKBGXTU+oxsgOjwf5/qqrsRi3JIGAN1UmxHXNh1k3ITCtgUraYRB0YuNQFL1Bv6LB2F
	 KrYhszxsRtKd1IQc4jpPQmhZJU6uwJuBgT2eSoChTJn6tqFx989AB/d07l/OrJnQaMPrw
	 aClJwc/13RgrygW2QneGEpQ/xxtU58uzpskwlL0mlrtDjGzgpLSflCZcV/dakM3Wv2JZo
	 7BIP0yHYkTCtVaXz+Jn4u6GsRYfKkUC3+038TIyIAIlNgov82k8/4ItFIugzp3j8JRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VGNdrDty;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF744606A33A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF744606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VGNdrDty
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so2454025a12.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028508; x=1798633308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=;
        b=VGNdrDtyJSBmqHMRdfiHaNGC0wFCTEx0QQ4ryY/WW5T/G0SliMr76SVTE6K+fIc7G0
         ZeUc9PvJAA9dMpcAoOc+S02MOPEVHlJ1vb360SFsW+YsypCSGQTa+EsrLPb7lhiGkNC2
         MCtVe72WmoisAqKCTQBVqW80GpDjBTvFhJfhEwwp3vERGen5HunT42U7YIv2lWSiowG6
         qreo39yRVcGqfQ1oaFs+N5rv4K2Ipkgxt1FG4J/657PvlgR8e1EPFb3MNa6qjha3A4IG
         +faunVHYPC40zGYHeCsONRu9Hx16LQoeKCfGDhl2Z/I9AAAL4wgfuSlfq/Ewfg6dKYc/
         OFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028508; x=1798633308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=;
        b=Ae3R4l1sgKQKJa/Eu/BB3uc1DIkfvjoF4s+PZIXMItSRaz3wcCUEmAIgp4eeW2oJrc
         prk/gf5p0Qptg4URc5RALtng8fJT69vQVYrM5XcgV4oNO70DQ0QiXirQTiJ+Em8nJhXF
         gs3zC3j+3F0hSUHobdHTZZBYaP747jZHZge/62qKNI/M/hn9EnkSFc2hlfzMCpHwy7LB
         mHYYPFW2zmrvKZ6hUWLrO7AQi0CvaOc4+oUm8WQc6iCdtoqX24bp4rPA/+2HUVXbfOtZ
         YOwD2VALV4ZPGxPxdAh277ci+S+vdZW6Gqfm7VR64Qj8kd3xBJa6ZVHg43fNEdGrITkh
         Lc+Q==
X-Gm-Message-State: AB4q+uFetMKAXXxEg+GuW7r6riVsn2KGoZU+Qub7UoKxcegu8IsMEYeB
	NfCTVvA+TMwZlFCtQ07WqQpu6p3U233n1urN/ULJ8DvvIuo5fIL93iQgmy3ZRFLfFw==
X-Gm-Gg: AZFdTZdRkhNDfTarBRzaB3h9cAV8/MxKvHcrYaY6ZBm7c62iHBrxx3nmxOltQe043Sm
	jNQC6eQAoW21bjhcK3Ugqvl4IRVfrha4Lz8nkq/Gh1O/5ebFTFKWs6VT2smsC8nrvEBfjm28mJB
	76HpLXBMrwj3fuzQWs+Y7hWuhGpOEny/HSljKCH2Gs/JgP5nvADjCGqEFRTEwd6ubBzRtzx/xa8
	MrGuufYtE+gJZzW3O7gxZRsHgjhRWiJUEBEHU7tRboIda6K+cX634vpUSAWmtW9a8Xmas3RiDgH
	AyB7X3LGIqeqKPgPouJfkqugUo9B99oVdvXDoBQPLHlGoiNk/ERU5pY1rmgwSIY5tBKFr2Njpr6
	O9uVJblgnQ4fJD9JyEb+vIuo3RczIoFVH+xyat3xiH5M4ghUU4U5Q0BZLiF25s2WVhMQdff3USp
	QFL0/ej4ApYOp0w6ddX3o2BKPiM46nmAVTVGMv0fvhYBW0XEHGnqeCnBVE1+ClNP+W6ZERXIm1J
	rEkYrOsxMpLRo8WsuGU3hpOPwovjviyLFdkdNXfneRt/3GUBHu6TttNKee0jj6W6aGhxYIm8P9p
	ncaYUY2JgSsdg1kf8OP1H9N4RLApSYpv6C+RTIkxzfhNQHbfIvZ2RtuGETYeYlRCjgl/1Kvtz4x
	hVb2ZNkL5ISb6/GJRCGXJYGHfXMqGHF+aFjGAzfn6HVLuZrwN53Y4LLmKz/MCqSy/pXuDO/WdyQ
	J9/QUkyXD/StLAgcE4dB6UwTyIVML41g8gT8zHq/CmcCjiHfa6tneABKIupKXiQewGdk/3pAmKT
	gDmPbEXPCGBQb8O+7dyy98zpT/Y0aibSzUQ/nY9w7IxMK4ltXjWvcgtcacjKSWFhuDroxWbSpQa
	sApMu74HTlCx2eEGyIgbll+4srbFbwc01uQ6F/Oteva3lNZNQWDk7a8=
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id 4fb4d7f45d1cf-6d30083c55amr3158988a12.40.1798028508398;
        Wed, 23 Dec 2026 04:21:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 5/6] wifi: ath11k: check the length of the extended service bitmap
Date: Wed, 23 Dec 2026 13:21:37 +0100
Message-ID: <eddc0bf9bb4602fe83643ca33eb1a3faaf058da1.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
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

ath11k_wmi_tlv_services_parser() reads four words from the array TLV of
the service available event. ath11k_wmi_tlv_iter() only ensures that the
TLV lies within the event, and there is no minimum length for this tag.
If the firmware sends fewer words, the driver reads past the TLV and
takes services from whatever follows in the buffer.

Read only the words that the TLV holds.

Fixes: e2e23a791745 ("ath11k: add support for extended wmi service bit")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..7c39f712083e8 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8159,7 +8159,7 @@ static int  ath11k_wmi_tlv_services_parser(struct ath11k_base *ab,
 {
 	const struct wmi_service_available_event *ev;
 	u32 *wmi_ext2_service_bitmap;
-	int i, j;
+	int i, j, words;
 
 	switch (tag) {
 	case WMI_TAG_SERVICE_AVAILABLE_EVENT:
@@ -8183,20 +8183,19 @@ static int  ath11k_wmi_tlv_services_parser(struct ath11k_base *ab,
 		break;
 	case WMI_TAG_ARRAY_UINT32:
 		wmi_ext2_service_bitmap = (u32 *)ptr;
+		words = len / sizeof(u32);
 		for (i = 0, j = WMI_MAX_EXT_SERVICE;
-			i < WMI_SERVICE_SEGMENT_BM_SIZE32 && j < WMI_MAX_EXT2_SERVICE;
-			i++) {
+		     i < words && j < WMI_MAX_EXT2_SERVICE; i++) {
 			do {
 				if (wmi_ext2_service_bitmap[i] &
 				    BIT(j % WMI_AVAIL_SERVICE_BITS_IN_SIZE32))
 					set_bit(j, ab->wmi_ab.svc_map);
 			} while (++j % WMI_AVAIL_SERVICE_BITS_IN_SIZE32);
-		}
 
-		ath11k_dbg(ab, ATH11K_DBG_WMI,
-			   "wmi_ext2_service__bitmap  0:0x%04x, 1:0x%04x, 2:0x%04x, 3:0x%04x",
-			   wmi_ext2_service_bitmap[0], wmi_ext2_service_bitmap[1],
-			   wmi_ext2_service_bitmap[2], wmi_ext2_service_bitmap[3]);
+			ath11k_dbg(ab, ATH11K_DBG_WMI,
+				   "wmi_ext2_service_bitmap %d: 0x%08x\n",
+				   i, wmi_ext2_service_bitmap[i]);
+		}
 		break;
 	}
 	return 0;
-- 
2.53.0

