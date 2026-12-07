Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631044;
	b=ncpQFNHzRF9fqorYvMejEUmx3bvmp+8yfpYO43GdtFSPyii5pi9/hRbDkm5xltqIYNA7
	 B28Vfpv9y7ZQ6bLsoienen/9158xp+Ic7QlmqCHyuYUpm7bGchEaQYe2b0zpgZFoGhuM2
	 iIIF09O7fAPso5MXwhpg7ZcUcm4XPhhzkywjrn6U6rm3rV+BaRkNWb2fB+mTB7ORVLG8S
	 fnlHe82Hgdl78TrdXclbHgLU277mof3Xb4yYXcc9XB4NPleET8TN4W2MgPT2xrobvR60/
	 cbbCohjfpeVujIEjYtaD37pXR9frwV3hmeXyFj4nUxZsHpG9w+GajWQWZxLXHQdj52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=;
	b=mE6ACzCEPNXuedWSx+vH+JSdMfIVH8CKJy/328M0rRj8EAgZOI6EvJ7/wS6ZsyyXUurv
	 WravMj3lXIj12E9dh9RXGjPeMABFyJ1pBmIYaQwIjzsiipNxUXYSR4xCaQuVDpJtbplBo
	 3eSQFaBOl/WmVc8YBt+JQkdBzTVyA25zXNRjjb5S1jSKx8zH+nCfKRJsEQRE+TnBkiufP
	 /dii2Zxkmz7EaUXnNnwpNoqZZDXEUYqGEhfrOTwplPYwzO57mIV6kWGE6nKorErzPVtDB
	 pORw4Mxr5JH8P0yqdpNHzCwT6RyiL7ncQGvFWdZCA5WnEVommmaAyW9XtokuuiIH97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GyxyhwaN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8WFR6gF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F74606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 08:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GyxyhwaN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8WFR6gF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsU43274700
	for <linux-wireless@vger.kernel.org>; Mon, 7 Dec 2026 08:10:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=; b=GyxyhwaN0ymCZwsf
	OmfWfdctG/rHrYqaE1jWic29DiNR5vjvIHDhIMhMOEU+0rjOl8UIeKUN9M1x5uOr
	WAV014Jh2v8mgix+3KqJy01WyvelLmjCcwDazo1bOi8jdPaq0+WERmXaQfPA9aFk
	dWfgytIFkLV2pxWVbHjpaVpoHNwWEr+ZWUzDF1Gl4mwlN1B8rZBUFMhb5vyTr3eO
	ksIU0Ahj2boydptgTzVEzNGGuoj39CqLCqguGdqLFpBghFuQIuC723pAgs3hVvBF
	LTkc63sYCaAgUoZdl+588H1s9STFNkj0fwkb5sX8MvLxRxLOLCQovFy7YkAmfk/j
	/2x8jA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xjkc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 08:10:42 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso3034350a12.3
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 00:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796631042; x=1797235842; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=;
        b=Y8WFR6gFMU6hN+F6rja/W8KWCHNBb8kB3gkhLY2Sp2PxX4BxSpKfbc0ZR3thoajXW0
         ozvK9ujDmCuk9Hi4dGa20xaM39IlUBQwYEZQkhtlHXtmnUtv2J1nRMm8pJ0uPPTnu5bP
         JnjMhgFo070qZr55vATCjsjT671mFjWQW0yYcTcqxlBJd0zJwoJIMCqs1n8Vb2BG0Czc
         Zudzn+iHQQC26aNupWUiE8PaFTNAMEphAFWloO5q3dn/dZFB9DWhAB6LBMugcUuepnBa
         6MnCpSnefaX94bmNld1pDjJrmlIKr65f6OY8+KBxgEYWZOkTLPX9qtS0R6NeX1QzPZCb
         Pv2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631042; x=1797235842;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=;
        b=oO+PTtMNOdTcB3tCpC+9W9g+cFJlYZXNkU6mPE2+fi8Uy25gG4pH82xNBirYHCgrL6
         8MSSow8kS7LQic2n/xLoMZIA0Y9KZ9qVp4bzD2P4dbv9q3NL3FcvigWAyBCsZbc0XS0J
         GMmtVxnVtQtVlJggK7pgrIouqZPxScSRv0VOJ0FwBSMOe+ACrpWekpteqHJoJO6wYTTF
         G69w25sEFoPp8Hivx2ZBkqE3L30vtkpNo+JIrTDQxJQ7IYdhfRyVAwXFMsX8teGKYuua
         I9g4uITH2BjMAbH1yfGO6+vwf8uP5hconTCesQ/6A+kx1OiFx/TIxRIQbMigJwFdyUJn
         Bw+w==
X-Forwarded-Encrypted: i=1; AL+hErFgxCs+gDfN5yqiY0pikZsMOweazY/Q9gnNsV/BK3hT28y4ed41cPilCqBCNdNivCM5HgjV7Ca7dc7iLeWHQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGP2NCjJlXXCrkz68DBfjvWz/yeZeTpLhJzhquyliS4AhZYRkvP
	lFvg1bXOknPzptvilul7YXUl3egDNoDKZGa8GhHcdoZHvK1oDhL4f7EYGjUCpXQQ2hFT4dazLGG
	+//vb3uO8+FiPOvorm0MBSg8bRX34haKNMm0NZZ3Cexzsd8GYPFehs+kCYsdMdH2XSy86MA==
X-Gm-Gg: AZFdTZdShQyIgVhBPDIjtOv1u2y/5VO2fZ1mSDcb6rY78WA+/xEikgk4BkR2TOPCcmv
	cXTheYuGxwKV8DIwAA3m7H1RXwpLIb4FodZYwyaB7ZSyCIY6vWYyb0PHPbmwjVhX1frrfsVqrNr
	5u4zuimE1BiQZXnSiaCSmRe5vCV0a4Ouh3DJPiAwYJnPL+yFKdORr/YoucCI0qrpQHcE+yMirqC
	olhXuJXaXkOcQNpirzT3+yzwrRLKT9HamTtz2v1RAxYpgmCMUZrrr3BF/ndpM8z1nqED7b34j84
	8jf1kj0IxkUPsM0TKi9YBr4xryWbaNCx9mdcdL+tUv7VHgeiodpPl+0RNkyJOrpB4rbjTOtHZuT
	URMpCBQCi7ierkOwCmmZSYD5x/w6chqRmRgTHUFc2MqEgrICP4ZFreYEffjUIBNbGpZ4KUNkiEK
	qPPgynfvPHz52l96wdGKpFEZ3TYzfrvIQLJfu+Hi51KeM=
X-Received: by 2002:a17:90b:4a48:b0:3ac:4291:f569 with SMTP id 98e67ed59e1d1-3b5e053b0bcmr9083547a91.8.1796631041848;
        Mon, 07 Dec 2026 00:10:41 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3ac:4291:f569 with SMTP id 98e67ed59e1d1-3b5e053b0bcmr9083524a91.8.1796631041247;
        Mon, 07 Dec 2026 00:10:41 -0800 (PST)
Received: from [10.133.33.7] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm15568061a91.11.2026.12.07.00.10.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:10:40 -0800 (PST)
Message-ID: <dbbdb945-0e64-45ae-9327-9d19d2a80076@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:10:36 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v5 00/12] wifi: ath10k: fix recovery and WEDGED
 failure handling
To: Kang Yang <kang.yang@oss.qualcomm.com>,
        Jeff Johnson
 <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: O1razwk0892vCIsdoQN5DSbqb9Jfj7iM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX6fPVpiE7TyVG
 D5l5nnoMeayvIOtP8iOug6eazGlkV54D2ktMs91vmw4kBCAE7kDsSKtQauvpZZwoDwCqsCHBqtV
 LcKhiKuANVn4YbPIychpJhb2DQAQoaI=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b166a02 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JfrnYn6hAAAA:8 a=KmDZYeaBWni3bfZtPJ4A:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: O1razwk0892vCIsdoQN5DSbqb9Jfj7iM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX2gdpAlVGvEhi
 aYXe8UTX6w57Gk3AkXtY0JVmmUzhGT/6ZrbnCDv9H/806eLQVjIsu1kNJ2n0bqRUexg2HvjsarH
 fzZPTn53SsHsEP+oOLAIY0jDAzxHG2B0u5ZdR+NFp5gSsn5kBKFVNYywHFGmd3Wly3llx47+3iG
 VsVclCSLSPiMM8vk/YRnOf8ROrFyAydPnpaiUMndplhBFf4TtX0GHi4yG/nS5F8huAImAhx7Bf/
 VniAf90X4ctAESWsC4qkesawdO+u3UmwAggLJh9FCrzIFZX83az+l6R22X6jsKbXOADiOlNmRvC
 BWeJTTk1yCPCOt7pdXoBvKki2sqxXufhGVv4YilawNPMH5FFSmwEJNRTPKJeZpjOOduMIxCFF4s
 vyQ+jF28LCsJvMkgLxkUoooi2SgPz+/C1xfqrkjKIkGZ7Dl2w3qKajNxmMHhcUqpTQ9X5Ob4j1Y
 TCpNDDzVHX7Sh9eZFGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022



On 12/2/2026 2:09 PM, Kang Yang wrote:
> Recovery failures can consume significant time before the
> driver eventually gives up and enters ATH10K_STATE_WEDGED.
> 
> This series fixes several issues in the recovery and WEDGED
> failure-handling paths, including recovery detection,
> recovery time bounding, waiter release, and PCIe error
> handling.
> 
> Several patches fix specific bugs and therefore carry Fixes
> tags. The remaining patches address closely related issues in
> the same recovery path because the fixes alone do not fully
> resolve the reported failures.
> 
> Taken together, the series ensures that recovery either
> succeeds or transitions to ATH10K_STATE_WEDGED within a
> bounded amount of time, avoids unnecessary waits after
> recovery has failed, and reduces the likelihood of watchdog
> timeouts on affected platforms.
> 
> Google has reported this class of failures for an extended
> period, with more than 4000 observed crashes over the last
> month.
> 
> ---
> v5:
> - patch 2: in ath10k_reconfig_complete(), move
>   cancel_delayed_work_sync() and the pending_recovery reset
>   in front of the ATH10K_STATE_RESTARTED check so the monitor
>   cancellation always pairs with the reset and the final state
>   is read after the monitor can no longer run.
> - patch 5: introduce ath10k_peer_delete_start() that wraps
>   reinit_completion(&ar->peer_delete_done) and
>   ath10k_wmi_peer_delete(), and use it from all three
>   peer-delete call sites so the reinit-before-send pattern
>   lives in one place.
> - patch 9: trim the verbose comment next to
>   ath10k_sdio_disable_intrs() down to "Prevent IRQ storm.".
> - patch 11 (new): move irqs_disabled_comp into struct
>   ath10k_sdio so a late complete() from wr_async_work or
>   ath10k_sdio_drop_wr_async_reqs() cannot write to a dead
>   stack frame after wait_for_completion_timeout() has
>   expired.
> - reformat the series' multi-line block comments to the
>   "/*" alone on the first line kernel style.
> 
> v4:
> - patch 1: also clear pending_recovery and cancel the monitor when
>   ath10k_core_restart() has nothing to restart (OFF state), and arm
>   the monitor before queueing restart_work.
> - patch 2 (new): the monitor never restarts restart_work, so its
>   periodic re-arming and fail_cont_count only measured elapsed time.
>   Replace them with a single one-shot deadline and drop fail_cont_count
>   and ATH10K_RECOVERY_MAX_FAIL_COUNT. The time allowed for recovery
>   stays at 20 seconds.
> - patch 3 (new): shorten the recovery timeout from 20 to 10 seconds.
>   This replaces the old patch 4 ("bound recovery time before entering
>   WEDGED") and its recovery_start_jiffies based 15-second deadline,
>   which a single timeout makes unnecessary.
> - patch 4, 7: adapt to the one-shot monitor, no functional change.
> - patch 9: reword the commit message to match the order of the
>   calls.
> - patch 10: fix the function name in the commit message.
> - patch 11: describe the change in skb ownership in
>   ath10k_sdio_hif_stop() in the commit message.
> 
> v3:
> - rebase onto the latest ath-next.
> - patch 1: fold the old patch 5 ("check the recovery deadline on its own
>   timeline") into this patch, so the recovery monitor is a self-rearming
>   delayed work from the start; move recovery_start_jiffies to patch 4.
> - patch 4: reword the commit message; recovery_start_jiffies is now
>   introduced here, where it is first used.
> - patch 8 (new): on SDIO, mask the target interrupts and start recovery
>   when an invalid HTC bundle count is read from the lookahead, to stop
>   the SDIO IRQ storm.
> - patch 9 (new): reject scan requests while the device is not running.
> - patch 10 (new): sdio: drop pending async writes and stop the sleep timer
>   and work across power cycles, so stale requests cannot touch the bus
>   after power up.
> 
> v2:
> - patch 3: also wake wow.wakeup_completed, peer_stats_info_complete and
>   wmi.radar_confirm on WEDGED; reinit peer_delete_done before each
>   peer delete command.
> - patch 5: remove the early-return time_after() branch from the monitor;
>   in ath10k_reconfig_complete(), cancel the monitor with
>   cancel_delayed_work_sync() before clearing fail_cont_count and
>   pending_recovery.
> - add SDIO Test-on tag.
> 
> To: Jeff Johnson <jjohnson@kernel.org>
> To: Loic Poulain <loic.poulain@oss.qualcomm.com>
> To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
> Cc: linux-wireless@vger.kernel.org
> Cc: ath10k@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
> 
> ---
> Kang Yang (12):
>       wifi: ath10k: fix SDIO aux workqueue starvation in recovery detection
>       wifi: ath10k: replace the recovery failure count with a single deadline
>       wifi: ath10k: shorten the recovery timeout to 10 seconds
>       wifi: ath10k: wake blocked waiters when entering WEDGED state
>       wifi: ath10k: also wake remaining blocked waiters
>       wifi: ath10k: hard-block the radio when entering WEDGED state
>       wifi: ath10k: remove now-unused driver_recovery completion
>       wifi: ath10k: trigger recovery on PCIe MMIO wake-up failures
>       wifi: ath10k: trigger recovery on corrupted HTC bundle lookahead
>       wifi: ath10k: reject scan requests while the device is not running
>       wifi: ath10k: move sdio irqs_disabled completion off the stack
>       wifi: ath10k: drop async writes and sleep timer across power cycles
> 
>  drivers/net/wireless/ath/ath10k/core.c | 111 ++++++++++++++++++---------------
>  drivers/net/wireless/ath/ath10k/core.h |   9 +--
>  drivers/net/wireless/ath/ath10k/mac.c  |  37 +++++++----
>  drivers/net/wireless/ath/ath10k/pci.c  |  24 +++++++
>  drivers/net/wireless/ath/ath10k/sdio.c |  85 +++++++++++++++++--------
>  drivers/net/wireless/ath/ath10k/sdio.h |   1 +
>  drivers/net/wireless/ath/ath10k/snoc.c |   8 +--
>  7 files changed, 178 insertions(+), 97 deletions(-)
> ---
> base-commit: 1983b40acfcb3c3464b291c85977290a785bcfdc
> change-id: 20261119-recovery-v4-de5f5df13e9f
> 
> Best regards,
> --  
> Kang Yang <kang.yang@oss.qualcomm.com>
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

