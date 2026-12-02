Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191780;
	b=zuVbV3mqU0f5M0ETuTYLg5V5CEytGhrAeiQfBYhN0cDudE7nYSGWsz5bx9CxRx+febgK
	 KPfKOooYOTOnmFUADZUx/sKr11lcM8zYVY7Z0hI5UN8dcB3NNQXJqK/yTqE2KT0Kt78aU
	 4BSZabhXD943Ab6Yo/3lhaKqMIYzrIzTaE9b2JFmW8G8Q6Y7/99m8VoerTwcv51KCNuZM
	 jMxuaojjJmMP3ZDGnyXwGAyA1zFFHvJbBQVcsN51JvtfUgLJuT+y/KSqZV0JUPD3OiP6O
	 zjvmQQMKi9AXAmTEAQRW1xyimEsKJADj2nIDoulbQ0taZjPPgT8ySRGuVsm4zadrtjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lP/2/BbklGhV5k7PusUfPKfoaHvPlEeF+4C/tZ+E3Co=;
	b=CmcpQ967ZUBJftyrVOMZcLeEOb9XwCeexTj4RBZUVwn63BSrM9oaICyypN+1/x5V1T62
	 o4lcNd6LQmdeuJtFSK1OOMTIf1vPqElU6kDraW86ojev+fQWfSeqKhNARp/JyUo1xNDyC
	 LeJzuPYvbtINJpeuN3UOFdjdK7d4pOvOy/sMEzpfWh9EVwO0FOMf4z71ZmarbxIomX+Qh
	 Mou+uyFFfu5EndGb6ENEqoy/6eAX0m4/7XFm+2usG7vPWCbWgl6ep3A0Xw75mMDi/g3Fm
	 qh7/Y1PjppfoIjF72DVtsBVR3AIjmeG5z7G0rYwaOVBoF9hRnXEGGxcjcQLisuGaG3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mj6BlxSs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0klWczc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC8160A3814
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC8160A3814
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mj6BlxSs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0klWczc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22ujeI3687532
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lP/2/BbklGhV5k7PusUfPKfoaHvPlEeF+4C/tZ+E3Co=; b=mj6BlxSsdXTB9J4u
	Jmxk+VDOSOGNu7mw6YbjjIRTePujyA215dXvFWlJw0buUv6SnUqTKR8Jr3C44pvv
	kPQLBL75ydpn6JV8tQF6hkNoIB8IcA1uNjBk16etj27zkiPCjKJmzn/Za8XKm+u0
	tGS52ykBq88iJ3WSEUgDBD7QNMHnVgBWPhSc+PuvP1zgzqRtsHfUSQAKETPqoh2l
	uqNEwfodYP4olP86nTFlLDMgttGLO6orI45TmfqNuS/6paWbEzsO4lQqNzR7IxMV
	7JvUh8syzw0clg3ACfCMWsZSMl9lWJHePIBXbM9ZMod//cOD27oXS1i/gHmv2ZkS
	GSE7Ng==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k09yyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:39 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so14201563eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191778; x=1796796578; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lP/2/BbklGhV5k7PusUfPKfoaHvPlEeF+4C/tZ+E3Co=;
        b=M0klWczcrh+6az0yISogXEaqK3Cvf8EUy8nrdUUrMrC3ph2ZbQmUQZYX1kTv2EjCfs
         Fd1o9o4B4oQ7iDYT8hb6hSkQq9k0tLPpe52V8lziIk/h/Tp/wOY0sq8qAMmDUEhfsWlZ
         /3rlj+HBT4gU+2dgXwSA2sTN3M9RgdUoxPOJ8fVzYxh7/w5dXbtqmVW33oFiUK05Qhiu
         EC1sBBQ7gHa8JqZtwn8PW0VYQ64N8EaPwlsKecnYVZ4PhCkNlq8mktGpnUCWuAHMdmGU
         Yi2mKMW6r9rNlz7N9hwql8u+Id8gadodkZW5E50udg9PsGsiT7c2u/age8aflo+yEEL5
         U+5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191778; x=1796796578;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lP/2/BbklGhV5k7PusUfPKfoaHvPlEeF+4C/tZ+E3Co=;
        b=oO+GwLEZPa3GCbGuP99Vc6dMiv5pPS0i/de6/Ws9jPjjYJzLOrPwA0mNW+wDZtLBvS
         DjChyoeMApQ8zBqyxHP6ZpUWEv/nZk7MH0Wv/YVp0C/09gUn7iMz/pmQZd6MZvTT37Ir
         GX88yXrrPvmvMhVM1aPPez+7iGd5HzbP3HUJCI3MVRwc9ux4OvmyAbUZs2l9eTvQe06p
         em784HmTiasWYBrJjb6dhT3y8OYrlmdRc1wXAJMzdPwLJy1CBZTqhwqnJz7gmfWeZAq6
         3+pdyAQKHZhOiCCY7FuDzyfbDgKb5cVaTXlA1RTBCjpGURmGW9T0q92skzMqSTVbggxs
         oktw==
X-Forwarded-Encrypted: i=1; AL+hErH0HMljy9CZCvQD57uFBRaJ/vfdgjWZk4vuryAbbF2z/JtA+ArhUT158SvXIvCQBbWN+Qc0K34B1/mytYtD7A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+SL7zF00rdDVQJgJ8UH0svCaZbtYO79IRx2Duu1hkiSksTlDy4
	Twxwb494zJfKWgKczhuPpzAd8vwhI5vEjtP5Yl2wxgdTxbGT0kphuwN+E93r0JGQvpg1LiJchXk
	SbTh4UMCFqa5g9afl+kiYxZklMIBLzJQRLCU2/iZ7fkmkAhA2QHFzzXNduuiLpA4AHyFQtd6O3S
	sWmn9I
X-Gm-Gg: AZFdTZc17gVJnCCRbR80ONPi6qoaQcdYivZvw8WknJ6v31Uwb0kmOwjCDBF4QqCT2UT
	UbDfxp4F17EogS8tvdeSS4VPbtRfpr9w4GV7CJsxNfldx394oB5XZgn0CVB+ywILs/v/dARzR/B
	A3R73X+K3sf+kQKCc5NxBPR4q19koSPpQ+N90KYBJRGAJyrpyFqk8hiooGGyP+WmST4L9T+JfyH
	ks7OvOOBQ+bLiDVRK6rk1AoPYkDJjANz5uG7U2h8k4BwiVjz+2kfACSyIZ1eXxUUOppGAQxGErM
	7xhWR4vX2MXnND1raDy7AFAQy+4LngDQF4h+zR/SJe5qlmKCwG2U3q0TzIhqB8SmwTLiUhLZ0qO
	D74l79GKcUYw8CemSfLQPpajVYD0C/hWFdzj3trmxQXAcYQMypzUJDeiAdontMoX7J9rcOanLNU
	Ew9HID+mKqf3DBGrOdAUgHet4J
X-Received: by 2002:a05:7301:4281:b0:386:a193:9afa with SMTP id 5a478bee46e88-386a1939c38mr35797417eec.11.1796191777936;
        Tue, 01 Dec 2026 22:09:37 -0800 (PST)
X-Received: by 2002:a05:7301:4281:b0:386:a193:9afa with SMTP id 5a478bee46e88-386a1939c38mr35797389eec.11.1796191777353;
        Tue, 01 Dec 2026 22:09:37 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:36 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:21 -0800
Subject: [PATCH ath-next v5 12/12] wifi: ath10k: drop async writes and
 sleep timer across power cycles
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
Message-Id: <20261201-recovery-v4-v5-12-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=6391;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=NLXfSxoR/lycG+D9rsZAD1G3wiC4dHa53PP7DoYDZFQ=;
 b=VKfTmKWEhbWyImQbGC0NKzAhjZqTkSDAjlIPoOKtU9pRlDLow49jIO125cdjvsgiOX0BcM5Qs
 n9Vl7+7ZOCRCPZLIuPexFXQgwVFlk+n6HknHOSBpV1GIx4t82doEQjS
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX/Mj/1zK2IlLn
 NprwggC9vs7Mp2x8UzYbXIGCQ9hkBgQayc1nKtZmmf4V1m1/0vF8szu8qWVtheD7G8twYycZt/4
 ZSUEQNMTz8I1znnDKMwRyCmX5cyWL0JTzVjYjytHxNtfUXuzlAvncLUq2RwGlwgOvJ/Bjp256nz
 XlVny7dTeA+GiwL4ZdADgR6o+8z0pbX+msu7MjRV5THcNYwo6pEQvmeOD4P4XlmqbvRq6i8yhNW
 o6QykDqpRDOsEaMTH2L965WwFdxYzc6n9+AEcmcaUV5cDhcQEHrcgxeSkoipK/X6Og2Eq98UYhc
 jhx6RpyM/PgVNipbSDZGkl7U/RXuc/9OxTurGyk4OAFSOySy8WVGMhcvftYUzd2Z8p6a6EaI9Em
 zrz2f5U54Ayn9jcChPayWOaKjT+BVou65F+VAcBMtgyinwBfv+gP6dMP+19teoLFqDV9wXsfo9X
 9DTgqZNy9ApH9WZhfFw==
X-Proofpoint-GUID: K5Lf48pJOibn6eUdDhwV1Nd3Efshj6Ad
X-Proofpoint-ORIG-GUID: K5Lf48pJOibn6eUdDhwV1Nd3Efshj6Ad
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fb623 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=EIyJAcm3C6sHiRGhpT4A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX54dSzqTNq9yX
 y7miAvRNaj/gxv2daDYQjWf16BLFqRVhrjWA4JrP7LJdNrTIDMtgaDseQnDlaFD9002/LmizdpE
 nCiFC7PY6/f3/2706yQcgabcRa3eQvg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

ath10k_sdio_hif_tx_sg() queues writes on ar_sdio->wr_asyncq and
schedules wr_async_work. The SDIO sleep timer also schedules this
work, and the work may re-arm the timer.

The current shutdown sequence does not prevent this activity from
surviving an SDIO power cycle:

  - ath10k_sdio_hif_stop() drains wr_asyncq once, but new writes may
    still be queued before the card is marked disabled.

  - ath10k_sdio_hif_power_down() deletes the sleep timer but does not
    cancel wr_async_work.

  - ath10k_sdio_hif_power_up() does not clear work or requests left
    from the previous power cycle.

As a result, stale work may access the SDIO bus while the device is
being reinitialized in BMI mode, causing errors such as:

      failed to read from address 0x868: -110
      failed to read fifo/chip control register: -110
      bmi communication timeout
      could not write board data (-110)

Mark the card disabled before power-down begins so new asynchronous
transfers are rejected. Make wr_async_work drop requests that raced
with the state change instead of accessing the bus.

Synchronize the sleep timer and wr_async_work, then drain wr_asyncq
during both power-down and power-up so no request from an earlier
power cycle can run during BMI initialization. Factor the queue
cleanup into a helper shared with ath10k_sdio_hif_stop().

A dropped request is completed the same way as a written one, only
without the bus access. HTC messages go through
ath10k_htc_notify_tx_completion(), which lets the endpoint release the
skb. The IRQ disable request signals its completion and leaves the skb
to the waiter, which frees it. Every bus request is returned to the
free pool, so nothing is leaked.

As a result, ath10k_sdio_hif_stop() no longer frees the skb of a
non-HTC request itself. The IRQ disable request is the only such
request, and its skb is owned by its waiter.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/sdio.c | 68 +++++++++++++++++++++++-----------
 1 file changed, 46 insertions(+), 22 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/sdio.c b/drivers/net/wireless/ath/ath10k/sdio.c
index 2503af73ad67..f574333c1be3 100644
--- a/drivers/net/wireless/ath/ath10k/sdio.c
+++ b/drivers/net/wireless/ath/ath10k/sdio.c
@@ -1459,6 +1459,31 @@ static void ath10k_sdio_sleep_timer_handler(struct timer_list *t)
 	queue_work(ar_sdio->workqueue, &ar_sdio->wr_async_work);
 }
 
+/* Drop queued wr_asyncq requests; caller must ensure wr_async_work is idle. */
+static void ath10k_sdio_drop_wr_async_reqs(struct ath10k *ar)
+{
+	struct ath10k_sdio *ar_sdio = ath10k_sdio_priv(ar);
+	struct ath10k_sdio_bus_request *req, *tmp_req;
+
+	spin_lock_bh(&ar_sdio->wr_async_lock);
+
+	list_for_each_entry_safe(req, tmp_req, &ar_sdio->wr_asyncq, list) {
+		struct ath10k_htc_ep *ep;
+
+		list_del(&req->list);
+
+		if (req->htc_msg) {
+			ep = &ar->htc.endpoint[req->eid];
+			ath10k_htc_notify_tx_completion(ep, req->skb);
+		} else if (req->comp) {
+			complete(req->comp);
+		}
+		ath10k_sdio_free_bus_req(ar, req);
+	}
+
+	spin_unlock_bh(&ar_sdio->wr_async_lock);
+}
+
 static void ath10k_sdio_write_async_work(struct work_struct *work)
 {
 	struct ath10k_sdio *ar_sdio = container_of(work, struct ath10k_sdio,
@@ -1467,6 +1492,12 @@ static void ath10k_sdio_write_async_work(struct work_struct *work)
 	struct ath10k_sdio_bus_request *req, *tmp_req;
 	struct ath10k_mbox_info *mbox_info = &ar_sdio->mbox_info;
 
+	/* Card is powered down; drop requests instead of touching the bus. */
+	if (ar_sdio->is_disabled) {
+		ath10k_sdio_drop_wr_async_reqs(ar);
+		return;
+	}
+
 	spin_lock_bh(&ar_sdio->wr_async_lock);
 
 	list_for_each_entry_safe(req, tmp_req, &ar_sdio->wr_asyncq, list) {
@@ -1584,6 +1615,11 @@ static int ath10k_sdio_hif_power_up(struct ath10k *ar,
 	if (!ar_sdio->is_disabled)
 		return 0;
 
+	/* Flush leftover sleep timer and async work from the last cycle. */
+	timer_delete_sync(&ar_sdio->sleep_timer);
+	cancel_work_sync(&ar_sdio->wr_async_work);
+	ath10k_sdio_drop_wr_async_reqs(ar);
+
 	ath10k_dbg(ar, ATH10K_DBG_BOOT, "sdio power on\n");
 
 	ret = ath10k_sdio_config(ar);
@@ -1627,7 +1663,13 @@ static void ath10k_sdio_hif_power_down(struct ath10k *ar)
 
 	ath10k_dbg(ar, ATH10K_DBG_BOOT, "sdio power off\n");
 
+	/* Reject new async writes and drop already-queued ones. */
+	ar_sdio->is_disabled = true;
+
 	timer_delete_sync(&ar_sdio->sleep_timer);
+	cancel_work_sync(&ar_sdio->wr_async_work);
+	ath10k_sdio_drop_wr_async_reqs(ar);
+
 	ath10k_sdio_set_mbox_sleep(ar, true);
 
 	/* Disable the card */
@@ -1645,8 +1687,6 @@ static void ath10k_sdio_hif_power_down(struct ath10k *ar)
 		ath10k_warn(ar, "unable to reset sdio: %d\n", ret);
 
 	sdio_release_host(ar_sdio->func);
-
-	ar_sdio->is_disabled = true;
 }
 
 static int ath10k_sdio_hif_tx_sg(struct ath10k *ar, u8 pipe_id,
@@ -1657,6 +1697,9 @@ static int ath10k_sdio_hif_tx_sg(struct ath10k *ar, u8 pipe_id,
 	struct sk_buff *skb;
 	int ret, i;
 
+	if (ar_sdio->is_disabled)
+		return -ESHUTDOWN;
+
 	eid = pipe_id_to_eid(pipe_id);
 
 	for (i = 0; i < n_items; i++) {
@@ -1971,7 +2014,6 @@ static void ath10k_sdio_irq_disable(struct ath10k *ar)
 
 static void ath10k_sdio_hif_stop(struct ath10k *ar)
 {
-	struct ath10k_sdio_bus_request *req, *tmp_req;
 	struct ath10k_sdio *ar_sdio = ath10k_sdio_priv(ar);
 	struct sk_buff *skb;
 
@@ -1983,25 +2025,7 @@ static void ath10k_sdio_hif_stop(struct ath10k *ar)
 		dev_kfree_skb_any(skb);
 
 	cancel_work_sync(&ar_sdio->wr_async_work);
-
-	spin_lock_bh(&ar_sdio->wr_async_lock);
-
-	/* Free all bus requests that have not been handled */
-	list_for_each_entry_safe(req, tmp_req, &ar_sdio->wr_asyncq, list) {
-		struct ath10k_htc_ep *ep;
-
-		list_del(&req->list);
-
-		if (req->htc_msg) {
-			ep = &ar->htc.endpoint[req->eid];
-			ath10k_htc_notify_tx_completion(ep, req->skb);
-		} else if (req->skb) {
-			kfree_skb(req->skb);
-		}
-		ath10k_sdio_free_bus_req(ar, req);
-	}
-
-	spin_unlock_bh(&ar_sdio->wr_async_lock);
+	ath10k_sdio_drop_wr_async_reqs(ar);
 
 	ath10k_core_napi_sync_disable(ar);
 }

-- 
2.34.1

