Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842964;
	b=TtsdCRWXS/KWcfjvxhqbttLs2i0nsykJBEop9OoGCGvbz6Bj7acEFyem3QirkXPJrQGD
	 bt4ejWLSdk57UCuFAAjU9dqxUtS4c++n4t/AOrYP/EMsSJZpNed03VP22Y0rnx/O2lQ8z
	 WamXvXdumxYobavZ2KCeKTf9PAeELTVTmm0UG5oL/mjhXlaRXbnmfiAP8hMNReDdHdG1A
	 84FyZlLn6YFxm2xeKq9Ayu5MNnUWgrQ/awq03vp+Zxhyv2QUiW1WRA+wwmEZe3oZxUuJ0
	 jJjhkiBYnmJpb2POnOM9wt5nSmveC6RN/IXPP5cZydPPLQemxaNxQK01oHnmWJu+0Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842964;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CPO4g5SG8MrfM1SLqN7unY75KnvGvc6isLK06ihcev4=;
	b=MYfUMWXTKmp4AhnHGehR0cGx/FoSIvN1n631TmjM0XR28am1c8Dja64KRhum3scIpnAY
	 nk3uxWHQtaKNcvMSbMlUuJocOObWdFRR+m7U4ub+FQbzdVKA6mPzXRVDfh/Ts+290PIX7
	 Qd5SeltEtdOwaIKJZDubGjNjPW0AFXKm0WRFto7A/VBN0tedOXpYg2f6MN8612m7z9wRp
	 roUqa/va4evBcpCnN9dM5o4YUqpa/JXm0D/6jbZPY7nm+zXhmUxei37r9WFlpALON5Qpr
	 KRyaY7e9f4fOF8UziJyqRX0QAhxWZJ1zaNGsrs86rJyaUoTNXz72gcGUGN2e5EQALgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xVL7+l51;
	arc=none smtp.remote-ip=91.218.175.196
Received: from mta0.migadu.com (out-196.mta0.migadu.com [91.218.175.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C40606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 08:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xVL7+l51
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CPO4g5SG8MrfM1SLqN7unY75KnvGvc6isLK06ihcev4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797842960; v=1; x=1798447760;
 b=xVL7+l51kEtBqIat2ydWvth0Gbhx5G1ulRUb0st8+pPxUC3qWC8E/vAjdqtbCfM39095v2we
 r9rLkic7SDR5b+4t4YcRffov5jn5BBOFDzq7qsgdITYhNywI6Y3bBXMDvbUPGX0gevf0AwH/ree
 p7ojDFV9QXlHUaMmN+WcdkM8=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c3edc822ec849930;
	Mon, 21 Dec 2026 08:49:20 +0000
X-Mizu-Trace-ID: c3edc822ec849930
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 09:49:17 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Syh-Xiong <1850029304@qq.com>,
 pkshih@realtek.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_wifi=3A_rtw88=3A_Fix_a_time-of-chec?=
 =?US-ASCII?Q?k-to-time-of-use_=28TOCTOU=29_bug_in_rtw=5Fbf=5Fassoc=28=29?=
In-Reply-To: <tencent_199D5B6209875CFAF89B6BDC8256BFE9E706@qq.com>
References: <tencent_199D5B6209875CFAF89B6BDC8256BFE9E706@qq.com>
Message-ID: <DD905A84-0854-4996-B033-F30CE771D0C7@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Syh-Xiong,

On December 21, 2026 9:16:02 AM GMT+01:00, Syh-Xiong <1850029304@qq.com>
wrote:
>The sta's vht_cap should be protected by RCU, and the
>commit 8a1e2fd8e2da ("wifi: rtw88: Move register access from
>rtw_bf_assoc()
>outside the RCU") reduces RCU region because USB/SDIO may sleep during IO.
>Make a local copy to resolve issues.
>
>Fixes: 8a1e2fd8e2da ("wifi: rtw88: Move register access from rtw_bf_assoc() outside the RCU")

TOCTOU fix should cc stable. No need to resend for this.

Cc: stable@vger.kernel.org

>Signed-off-by: Syh-Xiong <1850029304@qq.com>
>---

Either way, change looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
