Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517663;
	b=hdX4vyK6Cgxx20EhuDBglAl2wLf2Q3/AA9Luk+Voq3l0AIh6OJJWb5+CoIj0bYZpYcxv
	 n5vzHmiHSlSMDLAtmk+W+BV/jt7GJQI8yjhjd9PZs4aHsYLU45Kc1C2YMXF008e2ybnZQ
	 VAuMzTD36DkHFE/ydgG9PyJGkdakVcMKja0LjKKSt9dWPD+JAfcVQTieZim5IkIa/KRaY
	 /bpR5dbQ1tU07NwX2Q7lF4wwXeEzlz1ZU2LLIiYurIvRK5G89hp2EjQ/BD6w7M1dAnpSN
	 1njkqF2KY/R6YecqpjzpnACl2uEqs0tmLpediXHw7UZuathXB2dCXLvGG4FHLJJtJ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FvdimukNYHSxh03IvYj4DZGP+Npu1xDum+AE7tB1/HE=;
	b=dvBo5XZ5M1d0t/uLqKHjnTubkkWwyg4PYxnT0zl6uzVUeRE03FCHII4cSqejreZ8D7Xn
	 wRFH6YmLvKf6hVhKJ7Ax1xk/Dn5t23zmkmj5EpB7TKY+t5VeDWvhDKUD7n+XUwBUPHNkx
	 4CzxsHah6vAOu8Y0QyrY7XWLfxAbNQ592yQsrRroHE3hU2BpS55oIdHYK9HxfiuCE5hMP
	 yRwWLLUbMSSEiHQuDrwKz9c39diIewL2NDzfm4KCym0GyBRMydaXcMlcFlOe+pFhYyRLP
	 mpI/CMYBQvldlsrrA2dP8Im90vi1Ik8V8Phitnlxw7zb9zETM+tTXji1WOXC4XTBmJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fwBVdF0R;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1FA606A335
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 00:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D1FA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fwBVdF0R
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c51373ae637so125108566b.3
        for <linux-wireless@vger.kernel.org>; Sat, 05 Dec 2026 16:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796517662; x=1797122462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvdimukNYHSxh03IvYj4DZGP+Npu1xDum+AE7tB1/HE=;
        b=fwBVdF0RRmmRHa1uAnM110Wzg7UihFjkqT/QKCCivuxG+YDe2NE3xW8+RNXbUUgm5U
         TuaBjmyzl7aMbf/i33u7rZZ2CWHqlnBt74Rdyt1FK2AMBqB+KkZ+FbT38ZS7okIYBOo9
         Y2MMQCNmke22LyURMCM44/yicIKoUNS9BGXHFJrD0xaxeqIQZ/1VSB0kLfHLVakSScyg
         wX1Ay86mPuXDH4oi4b3vcQfpvT5n91d7v7qQWZ2vQu5puOj+YzB4nnDUNJ8yCGW0scTZ
         vWzq7iPqX7Sqd7bNByPt0NZ+J9hTCgj5CRMXDWECzVLN3fzdwbK3VDNOewpgr4hk4wPA
         8H/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517662; x=1797122462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvdimukNYHSxh03IvYj4DZGP+Npu1xDum+AE7tB1/HE=;
        b=eX3lO3ovnTpDbo5AxZFw8pheeA/V7OS/lAw7VJEpObRxIGy5kuO2psl8gpza7V6Euf
         cQOAJxJIe5TOIfkyoSN9cApl6JlOV3gkCY4Q6axC8KJZrALLYmOBe2ZqXXLdI8B84wK0
         l6lfJEWW7oCvmcuspFcIcJF9wt5jxw5rrWr7upIRLBmI9v4BUJM3FysaZhuhH6mDy6r4
         WsAvIMkRpZ4WL7yf7TXE+iWYJzybRw1lPsshgKt8va7E4c6dIoaTPVNCCMnBeN5pWJEK
         WHa8yX9yIS1WvR8I9FoGHlhBLUOOUu/Gq0fTnb1s9VQG9Awhr/9WSN+4cXQFVG1QXkvv
         LkBQ==
X-Forwarded-Encrypted: i=1; AL+hErFbCe14cik0C6609VI+PUlPPYeRZpbccwFKe7EuTSWEOK77NzIPGyVpFi/XLKS3iD6F/6ur2i7e2HZTKLdD5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTIFuK7qqXsEvvAe8RJxXKpDGwOxZrq7gpH2qGsvttbLcWu2W/
	1lenJPdL4i/IT8LE/OwmO+EgWrEpYxAJpruMjmOOStGYVg+mJOL9+3BCVSqiQ91Q7g==
X-Gm-Gg: AZFdTZftJwO7WQm2MxShCI10vItKWPjJWH3mWocBFrU6pA1t8emRttHGRAzJM2xFITw
	HKWAnFmPoQt5qpF1jSBOuv2x6NIwb7y4BTfcgN776H6FwKhQ3GpMmEhCduSCTAxgf/iSmvl8VNX
	z3BpzjH8BWpAJU75yQ38nTidlWay7J0lKxAjSEmJqMdVa1IqsTM+feB7jUzcdf5fGkhEoE3Xees
	HT7mNcCZvJQEO1N4T7tBfVr3qMe9OmRvu+iN+klrT9brXLnq5riz/YdrheLr4Nk7OYq6uRKQl/w
	GG0FqtMG0S+wkmd3veAlTgBGehbObtR3aQ+Gb+QwpbjnyaIrGNKiZU6Kr0mzTOzsmEQNBFNAidr
	6v1/D+7j/0hlkJTw8J7qdZYSrZjzpC0kJio+os783DVo/Q76KOGokPzAsGyigRMEMC6hSQENeaQ
	NLVVaFkwpQoBSBcIfSSqFUq4rkvObgw35GLecQOLoF58sswulv9FIIeNZSmm1cz7f7K0QOvfZZw
	203UTKdVxbkJgzaAvq5gh8tyrYu3WBeLFpyptz5D3aw8JtMZvT0zGO8xR+3ZDQ8v2smSgtiuQmW
	6sjII8EOxDy/OxNd/K6/kpXmJmhQ/kiSXaqGypcbxf1SmCTpitLpemHV6goPDEf4HTn9/vAXhN6
	8mF0feiqBriufbWOK+DcqFSlRfhgzfQpiZIjuYgDQqPPgPXX0EJlSI7g9rc3s7V+u0C/XyMA2VD
	UBS9lEbBuaW4HniP6TuGzsX1ALh/D5fShlzhdoH5nAZk/SYeXkVwk1KPhcYbX3lsHrF3C2rSKCR
	7R9yRGDh1CxSTmTaj+P5SpDT50VD67j1ttQ8sxZUAuCCe4nWnF2WNpYTsBe0YE2eRX3STk8RkDt
	9l2cqSnuJg==
X-Received: by 2002:a17:906:4789:b0:c51:4ffa:d934 with SMTP id a640c23a62f3a-c5261b3b04bmr377997766b.2.1796517661871;
        Sat, 05 Dec 2026 16:41:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.60.78])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm290229066b.43.2026.12.05.16.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:41:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	kvalo@kernel.org,
	usama.anjum@arm.com,
	john@phrozen.org,
	sriram.ramachandran@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	rosenp@gmail.com,
	yaojiale02@163.com,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_murugana@quicinc.com,
	quic_msinada@quicinc.com
Subject: Re: [PATCH ath-next v3 00/13] wifi: ath11k: firmware crash recovery fixes
Date: Sun,  6 Dec 2026 01:40:57 +0100
Message-ID: <20261206004057.427994-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121230731.1206043-1-julius@bairaktaris.de>
References: <20261121230731.1206043-1-julius@bairaktaris.de>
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

On Sat, Nov 21, 2026, Julius Bairaktaris wrote:
> Firmware crash recovery on IPQ8074 resets a waitqueue under a sleeping
> WMI sender (1/13), frees radios and ring memory still in use when it
> fails (2/13, 3/13), sends on rings it has not rebuilt yet (4/13), and
> lets cfg80211 commands crash the restarting firmware again (5/13).

Jeff, the series still applies to ath-next 68963d5cbe90. Is anything
missing before it can be taken?

Julius
