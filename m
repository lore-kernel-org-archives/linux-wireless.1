Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976523;
	b=ScHCks68nYgueMTxE87B+H4kMGyd4WjePp1R9W2FvzT5ChxyDkYluKj5cs/XOmXB3HLw
	 NWlBOnckQkmC6bo/N7j4z4zpmf6Ub/hw8mTurSKgmQtcqxZp/Ojc2A07Nb0GtXu2xuRej
	 UTWGnB65VSeHfDZq6fyebYH4Dc4gdi3E0zl7lFH6BeCaJbjpxiJL7WYtUoeL5ts3s0K/A
	 hYYOJ/fvBzWlJ2NtW9+ViG4CdpSLeVIdEDEA78J3V68UXcgfufsP/BoJt9ZsiO5rjVB6H
	 fIIknXx6ogbo0u+obYhufqO3W+FQwjAtev0m3f6vYmKxoLT6vckP+Mf6bVyuguQb4Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o0X9ITJghm9AXM9W/b/EjimmwApGDLR+sovlDoxNN4Q=;
	b=BM07RHBr9OpB0jV+njLvkAn8LaKmCFell115ehuJdCTj+m/0cV9Nv2Dnh5U8s7Q28Yqt
	 I68kjTKSfz1v+qsA/Bh2UquilK5j2w/VhW7xr2Fx+FUrX0ObW1NVswCnzPYAQcbDZnuz6
	 z3snrO1bm/DsxDL7KRE5lS63amELxmDaCbkTEEvpfulEEYRcZjI70GiHHC70Vvp7ttmJX
	 MfzuAEP/fHrRoTUPtMABtXDX2HLShy1aVc7lVWLFg7N0tf47IKZRMDMFHI4nzLv07pfVo
	 2vvD0vLRXG9f/E3/Q8BJZCwK6Z951QBzYr2MRgzt7KWuZeKRTsPVDqfvypVwN8OVxzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ufKpzAk5;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD9B606A689
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD9B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ufKpzAk5
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2581605a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976520; x=1798581320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0X9ITJghm9AXM9W/b/EjimmwApGDLR+sovlDoxNN4Q=;
        b=ufKpzAk5Dwiclc68Zh75JILkTg4iVWQHkjk7zdM67JTQzqSSkjbk4jurlZh8XpOcMA
         2VkeoOUEfDcHI5ruhWNTg92eUkU6sVQpmRnl0sS6IknPc3p7if54DO7SaQtw8IMj7Wp1
         64slW1lPklB2IUGZ9O0IhXjZT2QkDpZLLiZ3zgSLSfi421lm35erlpLczMOvyeufs2HS
         1I2f7dwX2ozoR8COUFVMUcJof0N1iucd5nujU/DtnD0fr5OkUFHPVGbc6Qyta7DcgCC1
         9b2y56YbPgwQZukwah5PJKPGgUqF674o3mBl/sL+TBUcVuU19/raKotcZD8Gn+Uj/Ons
         3UKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976520; x=1798581320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o0X9ITJghm9AXM9W/b/EjimmwApGDLR+sovlDoxNN4Q=;
        b=W5gHnA1VEPEXs4G036idx4kDf/aSZycUBUECyI94E0XMyY8S3ba2nhJemiztnp2C6I
         pzFyzwa9w8oeFW7JSNwxC3Oyn5RGWXQZCK5v/k34JqE2HNdw5UkEmN0nBe0FiIvNWvvW
         IbGWqnHKrSE/0v9oFSV4mtJf1ph37645Ht/vH3U1VkUzct0YFhi0hDqx2KsY04++ByGV
         jIwCRM1ijrAvwuVT1GvEkTr8VV1WA8zRxZ/ePl9oKIpI9c5RzigvTEKogbF627SNUIyR
         XU2NHENGt4Nrg9HUvWp9MTV/BBswbrR9vv+VSTb/doLu6VsZlFN9FkcB7aiEkNZxggnC
         C/Rw==
X-Forwarded-Encrypted: i=1; AL+hErHpZ14YOQFKSKD/GQDE0B9kRBEZbQMDZNPZuo+CZa0Cd6cvP3KeGJ+sacQBCCOvE7lkubzfJH5RzlWL5/sRkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG500r1z8CpxfX/ag02i9nU9NFl11mGFVDRp1iLdJsXyWeWy/5g
	YR0CyCtgaxj3p0EmemBUJyMNbwiS9F9ZYfCJmt4iURWQmUxUcv8e5FaDVaTytuDXPA==
X-Gm-Gg: AZFdTZe6DhfZtNzWepNFWab0R69KBnGOmQTNp3Aw6cws0i5z3dKbL7P50q2O679tfII
	suo6pF0i/twdXSg3ZQQy8GrN7Tru/nMBKxvie1Ns0Dh+dPmyQmWdif47+tA4sL6N743WMGsS02F
	sPt8o3LvW064RClLDBNlbB0jDAORDOBlFvY7rSE50VODDUnThLfFfv/vs4wPZbZHqcTIppUfupe
	qp8dLk1ZXVIQD1iaY7YQdzuLNh1eCKoNGVVpxmreWzLzYp0CBr7+X3hFeg/FcUrq7gtC35rKS2t
	lFAszB1cAKWL51vTcq5lLto6wbw/mDSzK+U/to4WtK3xTztho9PjJEE/EVNPBzvEjEekr6NyFHa
	ZzfPN47Cf0SBtjKSxxh8yH74cP73M9BUJHkP9/t4joKVbjMEfZ1/FV16W+5niqpBOy+nnbcpSTY
	ymYZ+syVn08nz6JqtIeapaoT4wzRR13XmNXTohWsrU6SJmHgQIklOFE7vkve/LYdr7E9QjRl7fC
	pFstG5wDTrvvir0nMe4jvt9fDOFs7Y6B7DHsiDtygJFNNmR9CBKdAfmX2N+efBfIg2Sb8/h6ecq
	SFPPgkCZZ9Iicgt+KJzCr4yFcUQqUnL+VzLmddOqOE3ru/Tqcn5BzTKJSE4KKT0UZmgCuSLy2EU
	mvW886D3JGd6Lcoxkc7fVI3pX4XCxUvM/n+3YwkIfgvhlf1ga8olbk5X8ERNYfmlk1iwGzqvLt2
	mMkMa37mphscBa/NTBw6qfzHOWp1h7gz88TOiyyvZo5HHQbCAChQROeXfazZPRQeIweacTwYz8J
	f1xrZIib8xqPzNWIE3a8RlY/BOffsWYas1e0TW51i8Fek/Dq5RsyboG2dZUORzsLa3aRXOWqDn7
	0SL1tXPBqeSMV/VgMMFTK9840hvPUOU=
X-Received: by 2002:a05:6402:158e:b0:6cb:7a4a:b955 with SMTP id 4fb4d7f45d1cf-6d2ffda31b4mr2086558a12.15.1797976520508;
        Tue, 22 Dec 2026 13:55:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 11/15] wifi: ath11k: free the queued QMI events when the QMI service is torn down
Date: Tue, 22 Dec 2026 22:54:53 +0100
Message-ID: <20261222215457.2646267-12-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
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

ath11k_qmi_deinit_service() releases the QMI handle, cancels the event
work and destroys its workqueue, but frees no event still on
qmi->event_list. Releasing the handle reports the exit of every server
it knew, so ath11k_qmi_ops_del_server() queues a SERVER_EXIT event there
on every removal with a known server, and the event work stops early
once ATH11K_FLAG_UNREGISTERING is set and leaves the rest of the list.
These events are leaked.

Free the events left on the list once the handle is released and the
work is cancelled, when nothing can add or take one any more.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 3ce7c4e5c51c2..4a3837958e010 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3361,9 +3361,18 @@ int ath11k_qmi_init_service(struct ath11k_base *ab)
 
 void ath11k_qmi_deinit_service(struct ath11k_base *ab)
 {
+	struct ath11k_qmi_driver_event *event, *tmp;
+
 	qmi_handle_release(&ab->qmi.handle);
 	cancel_work_sync(&ab->qmi.event_work);
 	destroy_workqueue(ab->qmi.event_wq);
+
+	/* The handle is released and the work gone: free what is left */
+	list_for_each_entry_safe(event, tmp, &ab->qmi.event_list, list) {
+		list_del(&event->list);
+		kfree(event);
+	}
+
 	ath11k_qmi_m3_free(ab);
 	ath11k_qmi_free_target_mem_chunk(ab);
 }
-- 
2.53.0

