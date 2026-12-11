Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993538;
	b=IOWjG1YlFDkAQBcizgHAu0u6UZkJxY17Bfri4b0B4DjIKGjS5F8SR2d/UiSbXGiP9gIB
	 5ouuaOm/OXWefwHFtyOWchOel78r/fR68r1w4zTpmKLp6afaClDuO2smljQhgkkbaQdlw
	 el78lPY1bqzGzbABcLdTVH6RESKBW+D5QUSXKctlmA8c50TH3mJX75WzAw7k+zicMDkge
	 /BvF4JRMs1NnBVDqy6dWHY2MIS6vrRFaJCPpyf+3/aA/b3doXpsRinTPrwoP4nGFIVdh0
	 8ze/nekPH9V6dFttUapaVSn0mCJEufB6pMyhw0/ZbQ9KOstmWnlL0osgl+6twkaloEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aA0T9bFvkpYP8FnjBVFuhMcc0HBFjt4Uv09ysxltu/U=;
	b=PxXj9Zf2doe9QVtbaUtRFgA+EOUo9ihM3sDrGbKe1wXsuWWB+ncl8Z4pJ0NzYVLTpkrX
	 vmjdsRWbhnNsLsqIEq+oVjHWOVDjCJ92+aUAGjqUzEQCVefPLsEOPjz90SsTurS0KQYcb
	 ssSu4Fo8fSwfE45Eq42p1PUc25Uz+62i/91GqCeV6TYMY+cA0jiqgI+jPk9wpcX1K2Agf
	 Y1Gyn/mnCcO6unmyYcxglQzTMIvUkurQu95dXy15/58z2hBm8O0QmXL360Owf/J+wf5I5
	 tRyRw+Y8pAwGFq1X5Sfju8ReoRtMRTbiJujXrGns/MmELa3verVt2UzD8UqizOGs7WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKAEOJN5;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A41A606A325
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 12:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A41A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKAEOJN5
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so1194918eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 04:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993538; x=1797598338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aA0T9bFvkpYP8FnjBVFuhMcc0HBFjt4Uv09ysxltu/U=;
        b=CKAEOJN5GwHrQ9c2zcUsMDLPAJ2N8H0HtpYlv/1ciPGhX6vUvxLl7Z89K6l+Wx1pYa
         m50O5k+7wh1RNeLfVgHHYn2/tqdp+8re8X8FUlI1y+Q3bsLXivuh70P5P6X01HeD100K
         71Txkogq9qeXb1ch6lfCPWum94//koPZ79o86L37VjhLr418XjGiGWSAtN3gQF0VNjDc
         P1sZbcCfV4n/zi3QOXiUKestbqNYve0KPIetWnuP4LewPbCzbv0jnxvhUNfwO4FDEA0G
         2POYiEBguN6ErenpqBSQI0nHYt2D1F5B7ylMKda65sVEnR6UuOaLsaJmZf4e8YqgYxEn
         gAMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993538; x=1797598338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aA0T9bFvkpYP8FnjBVFuhMcc0HBFjt4Uv09ysxltu/U=;
        b=ryPARJyhUOyfuYElKEzbSSVBKbqo+QcyA9bOzy36I+xSlteHfd3ka/C1F2oO2LTTB9
         GHIErEHpEjCUW3wndoC0mZhyW9dCpUxZRai6bPZ9yh7yip0QKDUcZjOdVT4r4ojrJVuu
         ryDcLm2FK/opXaWj80GKB+YvvDtPeFLWJfVSuJdaE056MUkQbTJ4pIlPqJI9VBfjOKx+
         hJyFAK4D91cBcgHj8qKfMX/ihOlLsLvtBvaIacusVSPDGaxB6anV+imhf9TeFGNh2Ywd
         40dxWBxMXajidDaZpFXWAbkvH40lerEUy7LlNXkQoEpRfJ5aLsALUYMNLOLoGAH0OSGB
         qsGA==
X-Forwarded-Encrypted: i=1; AL+hErEuQXtsJ9jVAnP5RINj3OFVKTn2ZEic/d+Q0o/cfread1OkDifE5BAZnbu0Ef+befVV0UVepJL8HT+w5hkmoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ+at76ljn2W0ErNp079fRsyyH6CtOGoF1dzwh5YpIyQWwSuZL
	58dX27L1zouomSi9gwwho0iU/UL/YUinmShvfqj2h2XNqUAjHpMBV/4/KTdaNSpbgWs=
X-Gm-Gg: AZFdTZdt89IXnrtUXZyS2MGhY2yIRLVDkseuA8A2Zob1SuDB1nhHWaCzNtuz+Tdcz+W
	L1QcRqj+39+S3KjNdcZ+CstTFh02+W0R72UR/bEOkwxTstIfMuqHOKjcDpAz1cC10D+mG53EvUh
	SsaHnE34vleJIUtQ84ZigjJ9Yf04pTDiRcmJj1EkIUS1E0ecrpCADioCPq0IvVUAcbaHiHgiE64
	orrvv1ofNvHs/ZSjeRTyyr8oTfi+5txI7XNwYqts2REgyiXR+MEzIH1yquESnQx0jAGgFb0Ugzc
	u9C8Dc3hWpS/mHHniv1T4lRWckDp+Xdis2cXYZZD0dEyzHYL9AAFzndaaZCkryzC2Nr7Uadggmi
	0UyDJG7FCfn5RpuT2GrBe+MGjJK0GooSl4S7Ax25/2PBhxnLXGimFZutizUjPHvBeoORYMVIR/+
	cx5rK1+7+7ThTW+r3vL2PMcul2x/joKmRlhHYR4auLL7ULZQcLJZnFdfhXp3HgMOZ+49njabecD
	SL48bq8xTI4+V6hJa1mV8Qv67P5j9jwKXqSVBrdO+6E7QgUaqGJpSX1ySKRp/RZTXwfbBIwooQ8
	ucn25oGNVa9DmB0aGEgIIAS4n5XvokvReYAVprJLle8yW0tcYpde7qf5DrHj4iY8El+LGCdZN0d
	zNHXAhphY5apUl50aO8XYKYdE1Af/a11hRJpM7PllM6c0
X-Received: by 2002:a05:693c:41c1:10b0:389:eacf:dc26 with SMTP id 5a478bee46e88-389eacfdd57mr769981eec.36.1796993537336;
        Fri, 11 Dec 2026 04:52:17 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77bd117sm7794739eec.26.2026.12.11.04.52.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 04:52:17 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: chunkeey@googlemail.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: p54: bound Longbow calibration copies in p54_scan()
Date: Fri, 11 Dec 2026 09:52:13 -0300
Message-Id: <20261211125213.14026-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

On Longbow front ends p54_scan() copies one power-limit entry and one
calibration curve entry into the scan command body with

	memcpy(&body->longbow.power_limits, ..., output_limit->entry_size);
	memcpy(&body->longbow.curve_data, ..., curve_data->entry_size);

Both sizes come from the device EEPROM. A PDR_PRISM_PA_CAL_CURVE_DATA
record sets curve_data->entry_size from points_per_channel (up to
2 + 255 * 8 bytes), and the _CUSTOM variants of both records take
entry_size directly from the record through p54_convert_db(). Neither
size is checked against the scan body, which is only 260 bytes for
Longbow (224 bytes from curve_data onward plus 12 trailing). The skb is
allocated for that body, so a crafted EEPROM read back from a malicious
or broken p54 device makes the copy run past the end of the skb data and
corrupt the slab, as soon as the interface is brought up and the first
channel is set.

Reject entries that do not fit in the Longbow scan body, the same way a
missing calibration entry for the channel is handled. The check keeps
the existing copy length, so valid EEPROMs (226-byte curve entries,
small power-limit entries) are not affected.

Fixes: 6917f506a03b ("p54: longbow frontend support")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---
 drivers/net/wireless/intersil/p54/fwio.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/intersil/p54/fwio.c b/drivers/net/wireless/intersil/p54/fwio.c
index f028a7bfa7345..43b3f7e0be3bb 100644
--- a/drivers/net/wireless/intersil/p54/fwio.c
+++ b/drivers/net/wireless/intersil/p54/fwio.c
@@ -475,6 +475,10 @@ int p54_scan(struct p54_common *priv, u16 mode, u16 dwell)
 			continue;
 
 		if (priv->rxhw == PDR_SYNTH_FRONTEND_LONGBOW) {
+			if (priv->output_limit->entry_size >
+			    sizeof(body->longbow))
+				goto err;
+
 			memcpy(&body->longbow.power_limits,
 			       (void *) entry_freq + sizeof(__le16),
 			       priv->output_limit->entry_size);
@@ -505,6 +509,11 @@ int p54_scan(struct p54_common *priv, u16 mode, u16 dwell)
 		}
 
 		if (priv->rxhw == PDR_SYNTH_FRONTEND_LONGBOW) {
+			if (priv->curve_data->entry_size >
+			    sizeof(body->longbow) -
+			    offsetof(struct p54_scan_body_longbow, curve_data))
+				goto err;
+
 			memcpy(&body->longbow.curve_data,
 				entry + sizeof(__le16),
 				priv->curve_data->entry_size);
-- 
2.39.5 (Apple Git-154)

