Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191774;
	b=f/e/0ffnGEXuP745i4jmpFGq2E6AC5UwWOmnBqlbP8val2F8pX1DxyV3KtzrtLrqWplu
	 HpOFY4uCUGaaKG1oQ1xOFSiDZHyZ86VahAhXm6RnTnSh2P1rJz0IVFxU4xL4bdekrqdax
	 cyBQSbSpdcfeH+HuyNW+o97cc+hOTtUuzHHS2tL/Zb2NabndDJNL6hoBKJJ4WQc8P07Vh
	 g2wxNYyduBk1NqgK2jMHwUPBz9Fqpo2oI94Qu5QWLKvltiyV8Aktr34Q/XpfsYJTJYU2D
	 wB7ZkhyYM//zdrxrlVWl4hT5ygXosNWa7tj54DdTY5n/EPCrifmXirDaI5z6RNW9smw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=;
	b=Mw4btfVROQQ6QwnOq/ICmxeQZNClB5aq2l7CF01hLxlB1SM/Op23nqzdnv8/aMzsRKWQ
	 BaZRorQEuAyvfYGVqPgPQ23VGjj3lYSgujqhLCbxxYuc6+wpyg87eTTx6M52EugDplmwy
	 z9FNuzgEa6eBONyu5Dxabv9mb9hYqHdwUFUougMPLIemSNRavLTi44kpTL3OpQvRLEwLj
	 KKvSzu+IvEUk84dX9CQ1/+Lg4Gh5rUEvyVGCcmT+KFH1WIkG2mz7s9D6IdC1N04wKT/SU
	 uc0lD8c1Uh+AjRVaI7b5i8L76EOAbCXIgpSW7c0YJmHsvvlr320VP0mx4jn9OBZV5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOftoGmc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GwmCJ92B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBB8606A682
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BBB8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOftoGmc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GwmCJ92B
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uImb3302419
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=; b=eOftoGmcgVT0cBQp
	sxxNmVFG86o7KCntp3bLgFymIDwQNlkulkeDvNqR5qrk3js5CZ9uDiSnjiQKT/Lb
	4d+i6Qo/XvxYgRk2NWURTWA7z0KEII/7go/t4NM9jx49h63wzQ7+Ii/AJNgl+2lg
	wdEnJp5EmUG/DZxqoinl3GodzFr4qxc1lrAd7dgevciZfHi+B1b8FQ7nrdQZVgf3
	wulR6RxTtbgxeixPeB1vbWq1sRNSnZXMqJvNTF19B7ckH5JSgBGhHyzCCPxhdKPS
	s4FkvU6hBIKxSaNd7Nl0EzyyEPEJ2O1pkD7AAnn3LljzlJTY8zk0+U8Gnjgodv8I
	IbbsQw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hytn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:33 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so10539158eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191772; x=1796796572; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=;
        b=GwmCJ92B3rvysqCnt7a055qYFji0vylx1iBjRmGmVHTHffOZ4QdQ2inVjw8xeq4e53
         9yLN1ZEIuh1yfcxlgc3iKlhP6kd/Xj8itpATzEoqH+F3+z9yqoPCXHvp/mUwInNl/Jrz
         lTiOUkKyoFFRaQSV2/16/2G6preZktjnDL+J+gB7yytP6pAyhpjVoWa8YWwYjmr+YAxn
         ZCV5msBMGqd9NNhIyy3GdoLD0u9Vamd7hrZm18cTt7GXXxgh75IL2yfuDE46tfzQYmBF
         2Y4kxZy1KIk1RQW/1pfmWK0dEH5oXyft2qcQHtAM87tRzuCA2/0kcC+FJ3yvCh6NJx27
         SmYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191772; x=1796796572;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=;
        b=jREgvg6EmKmtqSOBoG6Tg97rLBkfw8R7ArCa1iahvhPF+l5ql1jqveCqDGpL8hc35z
         0nyz5OduPBv5mxkSgqPGHiHAAwLC7u1mPJJr+THk1mp6D+TgB/2vZ4vSIY8XNuQAIR8y
         n6sfLelnaYaFDnknyle9EGVUX8VbjDsCONnlmuOjgHw2BVosVEOCbiEPJMfixRU92kzl
         AadzuTuflpluNP3KqWuulEqcPZ/DGYMHsenRgKcmnSoC2IN10Slo5YnG5kfM+k/n1DWC
         0tJMgum3rlYMXfGn2vRqN/zNfogE5VBlty1ZLl8BBP3E5vVGB6zAN30BaMRigk/2eU8w
         63Qw==
X-Forwarded-Encrypted: i=1; AL+hErFllBrSph73aaUtUubSaPkg+UpuhnuKqEtfIQBpxPhxvhecI1zjOZSZpzXz65yDzFQQ8i7rU5v+lmMFETJYjQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+RorJy14WCOBq8th2ox8cYmBhnAXGduXVahLO7yyeOJu0p1E0x
	Vd7du4iOEY6NwH7AV+8H+YlMdzf6+GnS/CHw+fDMN7HDI1TxaEiu6o4vbYz3d5b++XoAkVy3U4q
	oG4fTB/An544y3EUKkMkV+VbJjFQAgWivIVnntlvQoQ5Sa3zQAMwnOihAoUelT5D1CY9l6ORvHY
	CWmZRw
X-Gm-Gg: AZFdTZcq7ZjGW3osL3pZDuzu02SSEBs7dkFPnEjFvR22r2wiAZszv3IY+0fKTaesBmY
	POYiXcYqElmr4L2vcdXIokxfxksfOczx4zsScK3Fn/aEsZEo9roRJL8r/71GyrLDNGThsebzq6Z
	D7huhNUonpZfk+8tl75hIYBmXeOPpx+fI9yLf/nYznKe3uSumuQnliaDdbn8iM8MuIqAZOSXOSA
	eWh4da8QNDQyMqGe1L/sMES5xeNMu+OrfILluLqV9TXk1lexYVtXjwiTKA6J02lF4ZK11xIkzOG
	TPAQ5QB7du5k1R/Jw6oYHFOeoVrIlgPSYncVe7vIsVd/pPyJoZe3Y2hqB0farHvWcT0iwERCKvr
	jBru9wSQ4buNDHYM05IN59hxYH7iZ9QtTJblt9Rll1GYyG72g1QxSKGJ8kbE4LMyZcQ09cat/Et
	S9p/nrQ+FSunANqSgathuDGUII
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr34959827eec.38.1796191772389;
        Tue, 01 Dec 2026 22:09:32 -0800 (PST)
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr34959798eec.38.1796191771797;
        Tue, 01 Dec 2026 22:09:31 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:31 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:16 -0800
Subject: [PATCH ath-next v5 07/12] wifi: ath10k: remove now-unused
 driver_recovery completion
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-7-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=3614;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=iW277X+oKdHGOWxJ/uDADp/Ua/f9kL0SpOHKT9Ryu2A=;
 b=zly35C6azX6D8IXl0ijmWs8FkcQ4yZbf+Cg9VQ2mnW1SDtLiBcPoJG49/7ScHQG8LK1/mhhqs
 DKxZNnrAz50DU8v+VVgUIxkti5+XxwqWGJXtbn9yHm0AUHyXrYh+DHZ
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: puNiHf4kMQk2Zqad_f_xWogBALqFI2Aj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX+Rt+BKvMcoc+
 piG1CniMvj+fAG1XdhG4fOGEf2KfE7QLJUvOt9Vb02fnCGL4+/jIXtNWPlX8tCiemENH/wjWdIW
 BJtlqB5Cr9A//wH7k5qv1aKffV7l2lM=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fb61d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=HZkGnB099KwaTsmUmn8A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: puNiHf4kMQk2Zqad_f_xWogBALqFI2Aj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX+pYU/eqsrvt+
 u4pc/5SSNb2nsm0SYW4duIUyCdWVF5CaA4OTVK717RJagTWf1Gma6xuFKYvqhpw6/eVafCQLCf0
 i/6x9KTpeMiDTLCR3o4lxvFu6NLgmmMxiculNj4iSXE/I1aTArhZS+zQbDHpIAZzemExMqVjPLv
 IYlUOpiK3jMG4ldIMt/QEudd9J05GpoWHGx8ZYhM7qoQUx5+n2N/Y5OzYtsEvBUzMrt12Y5lI+V
 +C0zANxgf9KRAHY+gW2XHJAzN3l4EcjdoubXu1h/ClKp+doYHBB+aBPiMgyPeUHa4kCP+u4cpKJ
 fumscT7eAZEaV+p411d09u1rXLFbjaEzUFGaXtZmG/0ydelC6TnPxAGZo9QDhID4aru270vmp12
 tiT7LvQxzoqQvbFO3Z6WD5J5SCLyYpn98vRJrmvMQ5d9qyPsTTHUbU4F0z2POpbzWB2tdVRaC8w
 8igJUdnIoNSx8a2AlZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

The recovery monitor no longer waits on driver_recovery, leaving the
SNOC remove path as its only remaining user.

SNOC removal only needs to ensure that restart_work and
recovery_check_work have stopped before their resources are freed.
cancel_work_sync() and cancel_delayed_work_sync() already provide
that synchronization.

Use the work cancellation helpers in the SNOC remove path, then
remove the unused driver_recovery completion and its initialization
and completion calls.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 3 ---
 drivers/net/wireless/ath/ath10k/core.h | 1 -
 drivers/net/wireless/ath/ath10k/mac.c  | 1 -
 drivers/net/wireless/ath/ath10k/snoc.c | 8 ++++----
 4 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index c3d1765e852c..6a6a5ea25cb5 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2631,8 +2631,6 @@ static void ath10k_core_restart(struct work_struct *work)
 	struct ath10k *ar = container_of(work, struct ath10k, restart_work);
 	int ret;
 
-	reinit_completion(&ar->driver_recovery);
-
 	set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
 
 	/* Place a barrier to make sure the compiler doesn't reorder
@@ -3733,7 +3731,6 @@ struct ath10k *ath10k_core_create(size_t priv_size, struct device *dev,
 	init_completion(&ar->scan.completed);
 	init_completion(&ar->scan.on_channel);
 	init_completion(&ar->target_suspend);
-	init_completion(&ar->driver_recovery);
 	init_completion(&ar->wow.wakeup_completed);
 
 	init_completion(&ar->install_key_done);
diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index 3e4d19289de1..74a1a6567bbb 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1061,7 +1061,6 @@ struct ath10k {
 	} hif;
 
 	struct completion target_suspend;
-	struct completion driver_recovery;
 
 	const struct ath10k_hw_regs *regs;
 	const struct ath10k_hw_ce_regs *hw_ce_regs;
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 576262d0ab6d..b79f12103d3a 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -8183,7 +8183,6 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 		ath10k_info(ar, "device successfully recovered\n");
 		ar->state = ATH10K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
-		complete(&ar->driver_recovery);
 
 		if (ar->hw_params.hw_restart_disconnect) {
 			list_for_each_entry(arvif, &ar->arvifs, list) {
diff --git a/drivers/net/wireless/ath/ath10k/snoc.c b/drivers/net/wireless/ath/ath10k/snoc.c
index 8f171ab6f4de..1ec58ec1029b 100644
--- a/drivers/net/wireless/ath/ath10k/snoc.c
+++ b/drivers/net/wireless/ath/ath10k/snoc.c
@@ -1916,10 +1916,10 @@ static void ath10k_snoc_remove(struct platform_device *pdev)
 
 	ath10k_dbg(ar, ATH10K_DBG_SNOC, "snoc remove\n");
 
-	reinit_completion(&ar->driver_recovery);
-
-	if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags))
-		wait_for_completion_timeout(&ar->driver_recovery, 3 * HZ);
+	if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags)) {
+		cancel_work_sync(&ar->restart_work);
+		cancel_delayed_work_sync(&ar->recovery_check_work);
+	}
 
 	ath10k_snoc_free_resources(ar);
 }

-- 
2.34.1

