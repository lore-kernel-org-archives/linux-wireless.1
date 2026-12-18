Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610324;
	b=dZFMn4EDHWw00Vayh5HsodEcbQYrTXP110S9LR/py+jeod4XQZKLEd5Xm3jJERXowS9l
	 ivlR1rmYgpSX3Wsr5aAIFdmEibkZCu6EKfu7qddGbv6d7wB7VGYhyhEzXI715bKOlTrj3
	 N2M1SU6o1joOPLwKTNcuZcyJKUZTbcPI/zW8PzsVstG7+iFZKlo8Y2O8rqBFydusEHA5J
	 QmMHkWFuQG/frZ1Ihi2xOZCliJmw2Y1V/484wIz0474ka7LY8VqKtuAB0A9uk7gQGKl5f
	 591AlK8THaAXvmrJdTpny2URrvb/rEg8RcXwwLOC4tFnHuFNhRuZ+4JLTEBBUQX09xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xc1m9ABxHqUNhSRK2CYubo/kKF4PuxvGWVRvzALAed8=;
	b=MQ7h7RradLnDlPi/qSFKLa2nofQ980CO8RCDZj33iI2PH90Vfdxdo/5X87MJOkHhN8KJ
	 bus5/UReJ2l00FBcpJmTZWBCn6ZF3LXy+j7NMFRxvu8gtiBPtBtZa+EnBUOx5EHCP1Oj1
	 J2sclyJ3INZ8eVhXhg6zj23kZMJqsIeDUiGR3o0ZHWgawxGKRHvMRF10Rguse0t9O7qct
	 bmlS7QfcSvoW98/0S/0VAakmNg5J75KAdmhcGLlcdljohwhZyCltUVYtmHgISVHdFgZGs
	 i2V/OciPIM0J7JqRsA1AxqVlJpOzSavcCQIOBYrjH27qwtKBfyqVk8a3fU6/Poo9wBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Burdl+oM;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E608B606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E608B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Burdl+oM
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c525b413cceso376231266b.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 08:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797610322; x=1798215122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xc1m9ABxHqUNhSRK2CYubo/kKF4PuxvGWVRvzALAed8=;
        b=Burdl+oMwydArlfDf3AuoAm1pLVvU8OGnB2ytTohvscjjm7Y7Rna9DHOF/IVmM8ErM
         KrMu8JN9AHz7kQGf0+tpER0DsWspWmxOryO0RTGhyCQRF+rk73+BeheUM+2J4OwPbWx/
         hqDADADGa9//pX+pSQHYuM6jE8vZ6vhFifyTBnj1ti+a5hYaaw8s39Dr4wGdS9Rubqv/
         EbDA9Kzr4fV1nJwvfjc5ndwiCFp7lcxH731PP+R2aLmsf7ngxwbk7+91DD3nXv/F3tCQ
         0y39LORgf7iBaSFM/qKrBmZH6fewKoeTfJ5ieCKD85Zq4i7kFrKCHS00Y06RelfC0kvd
         ChaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610322; x=1798215122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xc1m9ABxHqUNhSRK2CYubo/kKF4PuxvGWVRvzALAed8=;
        b=cw4EGuU3LpoimurBIsPJdUXnK/UNIPCmAmcB9o2uUui+IcWsau0LEAGzVLOn2UlJ29
         BOlDFMReWTI5PW0B1wvCof9irKycLvX1B9fhiRU/kXZbM7/NcnJxp7+GCklII7xfNT2Y
         MVkY5921htrP3J66ejpl2liHnEZzTG8iVlQ8rnfF2sV54HFKD0W7PdSPo6nAj6/mBZX+
         AHSn7aozFPR5Vcrbq1R8DcA8lnYmA3Rf5MkqaPS/TcxfTrv2QX6IPwqezlvXsyCUz7NK
         Ph8yNQmDOwz254zG/e6cUZkpTjy/8A0vrU/WAwYehByyZd4J5ZCX1uis/wJ5I9DzY58k
         8DEw==
X-Forwarded-Encrypted: i=1; AL+hErFT781GyFc5zPfAg0x8lN690Qc06p33cgIxz7hIZwlgV/vfIQDustUifQSkYkWmztMzN/YQWp214U+PwWxKPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF63cUnT62sCSLQnLX/+dWL35MsesRnnthpmV5mko9LlcLWlNK9
	AcYEB3G/uIn7/psryrvbBAAAu8KW/cnC0JsjPMAADLgpDrHs3U7EUojWtkRARUyEkg==
X-Gm-Gg: AZFdTZcm16qh8+jp92jVqMRAZE0Vjte+wLMzkvN3k/TKHtdL2jCqasO9l9p+IjhbaSi
	aQSGJmCXyxLXkDMvb/zSS2EPlFWOoJ3eGCidm+Vdu47RUvWBpcWgg1JjINlSO6n7ZjqSIjQa4yc
	1qxpHUY5wBK6q8VpG8gVVe0250b/Zbk6tZB1UHmAsW84tw5gwYoevxx2yMnyfqJDhEADpXdA1cd
	I6aVfdN3HNisn4asX33ZUUN9OAB0a4Rqm0KAHZbzjI43ak+zi/I3mhhHoywlFUWHFANuaTnAUOZ
	gVUzf17tXm6VfsLM6wGWE++3X/4RNCWhv3zMinP3geiqGgjbMzCRi2gfSmEbg8VDR6Nety0pOWI
	DkBGrEoXpg6B+8SXdC+mxh7xIYXOl3AqUQPYFU/vr5Vvn7c5AaVDO8O/ldKHtlOiPuCPoqiyirS
	zXo0n+OF+rF5BdaInlmFiUZTjjp5MDCx6TejPyqGmzgiamGsia8E20HlJNJ15V2oWvCLGk5Q+XN
	8q35cAl5kMbXdKsmxYXUNGgtRFgnPQ6iCgNCehJsUWV8i5NBZVqQGLVIM+NiRt1HMfUGHxCgde8
	aH+Kg60MCqY3NR6B/CLKQj/mRiqWAUmmJJ7fsOMZXeXGdoiyfIpLXvwVlKG0bZ5unsmmULsLInA
	/7xC8iV+WbAp5qm0KEhoc0OhcIKfGrrP9Z95WWkl1vMBxyasRAQvO8Il0XYP4/GukVVpmozRhT+
	LBnXLBobTnNYmsjF8ThafTfXa2rMZa4TQbTW8GqdwpbNmvf4n7j9HMOkzxXYMPF0LLCVnAdZrAT
	uKyuNi5A/tdgaFwYNQa53JZGpp+4WGT4Ne7ue+S8kAB/C5wIs1/+3KcE5xi1ID9837qtbYLqSLE
	6Vx5Avwo9jA5hANgyycsvdQ2duXEjjX7tKA=
X-Received: by 2002:a17:907:1b29:b0:c55:8f9e:ad18 with SMTP id a640c23a62f3a-c56a37006bfmr453039166b.30.1797610322158;
        Fri, 18 Dec 2026 08:12:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm272312266b.57.2026.12.18.08.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:12:01 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rameshkumar.sundaram@oss.qualcomm.com,
	baochen.qiang@oss.qualcomm.com,
	sven@narfation.org,
	kvalo@kernel.org
Subject: Re: [PATCH ath-next v2] wifi: ath11k: replace a pairwise key in place
Date: Fri, 18 Dec 2026 17:12:02 +0100
Message-ID: <20261218161202.1403160-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114225905.978606-1-julius@bairaktaris.de>
References: <20261114225905.978606-1-julius@bairaktaris.de>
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

On Sat, Nov 14, 2026, Julius Bairaktaris wrote:
> mac80211 replaces an in-use PTK by calling set_key() with DISABLE_KEY
> for the old key and SET_KEY for the new one, which ath11k sends to the
> firmware as an install of cipher NONE followed by an install of the new
> key. Commit 97acb0259cc9 ("wifi: ath11k: fix group data packet drops

Jeff, the patch still applies to ath-next 6c17058df513. Is anything
missing before it can be taken?

Julius
