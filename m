Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305867;
	b=FudRTbfErEkECHcH3NhteBiF3CwQMFlnC2K+7L8DAHIn+B+PRZrGNalC9EoeJNx1wNRu
	 CRKWfz1xda3f9ju/x5C4atkg7H9BzF/Cf9pndJA+5aKXmhvCQa+XXC1vxaJK7ueDmPsxa
	 I+F5wSiPv2chzWcxxAoBaAMcgNr1+1pJPgTf3J77Het+pBQ6Y0wiYTzGP9UrK6X+/i+Pr
	 R7dNS3BHXM6lXw9qeW5c8nQogf2HRUTeTgNafjTRoEBNes3yeRDh7rN6dsE2/Cv9/arrv
	 bgApiZ2DB2yg8T8KBlt9uc3TDeEGTnxeoCna5fDBdXA4Xg3HrJ2kQVrEKHhafcclguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rz1mJ0kgQAsUJoLJ88RgLAdRj5/i6huM3hRXFZehLzI=;
	b=cpVgL7AYx0NDiafWwwUjTrL7OeT1gx5XuhtYad7DxxM8yb0C0ZqbGrVYmUJ98QP7Ujth
	 p9ILyUFb4gw8/+7o+p0FCc9si9fZc4HE2EG1OMYqwwuleF9xKVg2y5n4d2N40gFTGbuSW
	 HE8aLg2vFYi42BNd8rclDi4jSBE+wAueXEbJwzKA3j87xinKd5qguBjx1aaZ08nj3BFEm
	 LPjNXmQl5MbHi2XaunlMwegYdMKUBjnrRyIA/zXn2QujWy8JlOrLlxzD20M+f2gK0nq1w
	 27ie3XcmACfhK8kY26S6tSNwSElYgI+7ZT57PCTzWEurHeksRy2NFA9yVFOPLVOKfww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjSVjaZX;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183C5606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 17:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 183C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjSVjaZX
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so38644665e9.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 09:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305865; x=1798910665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz1mJ0kgQAsUJoLJ88RgLAdRj5/i6huM3hRXFZehLzI=;
        b=rjSVjaZXfeyP1PPdbM4Yv+tqsucQp85SuYB3jtVZ+bdGAOH84Nm4lTkVQmooFSeol6
         SbpSGEkofDCzZMqMpqTa+TL/XJlewxVX8S2Byl2zvIHOwkKCEfaYWRO9UuPlQKGCUL8v
         0yI5UgDHi6szark7FtFECHhQc8xbCYnXFADbnv25IwS8QIz93maQPYDEPu1gJYG/aw1q
         X4a78OG9qsj7AW8thCcdqYArJSp1DM9c5Qeqw2ndkqOC2UGxNbuCa+7rtrwmuIf4Ws3H
         Dfn4Hs+gS10bsv0GOYhkUdj5dwcg4neXscY0qlAUervJV+CiE8Jt+4WYvo1jzYG13nLB
         18Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305865; x=1798910665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rz1mJ0kgQAsUJoLJ88RgLAdRj5/i6huM3hRXFZehLzI=;
        b=cKDHJC7EMfR3wL8Q0WNtSscGJw2qPdQJlZ1GF2RZNV2GpOxlbMA5K7r9WHyaug+ZDI
         VRPadgC65NRtIDhVcTqTwQ9kNXl9FNnjCaJR2/Rd7GH0G0RTLZdqCTZhOhkklB4rMfU/
         p28xbvhRSS/Popt87wIAKRi39j+ZPqk440x3pLpqopz+UVgMyvY9NJmI1sfVA3CWDuSu
         vcE0Edg2SU7PLIb8jdo87jL80BM0Z8+YSICVy3ZyPmGuS5cu2Ft7A044eVm7iPXu9Xiw
         YqWbGsfzcXPtGbNnuDuJAhlVpdr1jSLqOMPUb4xVnk5AumOnQerqnrushvNLo0t393MS
         8gQg==
X-Forwarded-Encrypted: i=1; AL+hErG9D+tgpDaKfeJuLRDVLxqkWtwbVrflvV4F9QP3I0amaJBZLSdnNU8vvFPq15uAxRUpwGtCbzYPbb6U6J+gPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfK6D+d8B/ZmZjh+UDng/i1I/fBFp4wgP8R+yWiH5vrRpIvRBi
	Wu5aAGD9V+hkKtQbZK5VHk0HSxieylRHVy4+xKSWT43yx07xJVprpNQm
X-Gm-Gg: AZFdTZfRPv01URhqIhSuN6gLBCrB4A1beyDK/39TmOrhTmiHuGwjJnZDk01TVXRf6m6
	JP/mRVWRJhXdYr5AUVrNL1RHv8Cx3xfD9DUHStHRKs+J9FwBXzSIxPyJDTIBUDMcObf8zSLueZF
	0LA80atEaDL/O3fsJxlIqdMtNGJmXAw0crbQEPyRoq0M8cw9iOZY/vOXzoSlOVotU2dCYamWkwl
	pxOPwtxZHzYWwKiEBteZJlHsUMOWHYylT8/GlC7YEh9RNFuOPQIplhXPm34/+rbePK2lci4MZQD
	sRQmJpNTRbDXDXAkw/KTTJwMpOBVFcf6e3kbUuUde9QZbFssYqLcaT0oU0L9OcmGmBxkK2oEeGj
	hhyCFnVxw2yHbGbbpb0fNWMQ/Ag2+AnTg1aFOQPUSTJc+MWANVLmbKp9FYonXlQuccLEhuN1nnh
	Ztzk+kiR+BevCK1e51Qdg1tn2pIKlWn+juF4ZeD3vquKKAZ/HprQGsWePqoGFcxo+IGtOAO724Y
	hpdsFaQqMGFucM7p2kbc5tSYxn9KRtHvd96swuVo5dtPcSg+pkH7KFZxqdkJbkjPJCeh4AJUt8a
	c4I4MnVyNKBcVYBOt0j9Bb9/STcPn2XxGyLq/Ng+/sjeDVccgU8AbhP6
X-Received: by 2002:a05:600c:1381:b0:4bf:3357:2eef with SMTP id 5b1f17b1804b1-4bf335730e7mr435645e9.33.1798305865431;
        Sat, 26 Dec 2026 09:24:25 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm23354543f8f.11.2026.12.26.09.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:24:24 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: stable@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH 6.12.y 0/4] wifi: rtw88: usb: fix a permanent RX stall
Date: Sat, 26 Dec 2026 18:24:22 +0100
Message-ID: <20261226172422.1507362-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

> please consider these four mainline commits for 6.12.y.

Our 6.12.123 product kernel carries backports of the same four commits,
with functionally the same RX code as this series.

AP mode on i.MX8MP (arm64, PREEMPT_RT) with an RTL8822BU and two RTL8821CU,
2.4 and 5 GHz each: 10 rounds of connect, ping, iperf3 both ways and
disconnect, a hostapd restart and a USB rebind. All passed, no kernel
warning.

Tested-by: Mehmet Fide <mehmet.fide@screeningeagle.com> # RTL8822BU, RTL8821CU

Mehmet
