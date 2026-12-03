Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295155;
	b=MeE0nlxBc/QJdslUlXlLFn435gnJwEW7TQDhxspFD/pgGkK36J9YPem48fOfGfGRWNtD
	 0v/3+GGER55uHDN5Aguq8ucM6mCoHTwhiWkKni9Kjhdm09SuvqwdPrH5OdXK9BfsVm4Re
	 brMV5irKHqZAENoOO0A84P7Q5MKQSWAbnpyzEGEHRF9Fi1+mxcvt8nzmP458w0zxKuvID
	 wtK0setEuY30qvENk0YwLyU2r0J71fqwKxtTNmHkV5062NrL9jVeUw9REdrtwk1AKvL5m
	 maP5Qa8J5FgPBS/AsyN8ZYx8JomysIB/9iLD+3SoP6A6iSHGOaPqErig2nLXgZaJbbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=bsSNPFujKAch0NIW1I3jQoLnQhUV0iFOPTSEbMJe43I=;
	b=3LoGqycvB/yRBTU8uzp8dmsPr8imG74wb1uwq7XT0hlxoaKp+s1MrL7Hufp9LVbzeT5K
	 INwI2oxhoKqEvZZzAGuSsVFqL/eTbAeR8tLnIAzO7xe/QhL1ENybmpD10GXzaTiS3FTgY
	 mP1MM3/wZ/D7d3+XtpcJXTfbRsdc6U+Fx4uYDNkdJwkTF4RrqQkJH85Pg/lsWSEeyCc/U
	 S9Xa67koIfBN6gli5KFgP9nD/ViqmiLyhvjUbqAWJObH+UFOaA+wgs3UswnQ020on7q4N
	 4hlifa0UeEHkRyCSFLszISWKihJNrZ51UsGAFlJVAmvdj8Ux+i9gPFt2cMfhAdBAeFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysTqm1Os;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486F6606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 10:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 486F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysTqm1Os
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492f0a1b685so10278188f8f.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 02:52:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796295154; cv=none;
        d=google.com; s=arc-20260327;
        b=pPqQU5ODJlVna2xHhPSBkNcgtpiO1EBzTd+coRUw11apB43/Tw4u3F6KE3SmNAHCyc
         OakTxRzN0Uc3qT1ryubmubVGG9/yN7rY2CZRxLajaFYg9X3USnxcud3qpRJjyON1PRP2
         clpkHYNevLCEB2q/LGkAzGkM2UwMOYqNH+E8gRZ7JsJn+QYPA/9D1Skyq6rmmkkc7RgE
         oHZ/X2zNca/u13XA4jk+23tw4vl43i6dkrsGRC2E1+A8lzcs7DOGjTdNIyF3QdCG+CN7
         O5X5Ec6e+VptyBsraT5tlbGTmQhRMgYbw71bPBGuI55sclH/IWamKCn6qnWl3eA6qYH+
         vqIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bsSNPFujKAch0NIW1I3jQoLnQhUV0iFOPTSEbMJe43I=;
        fh=zFCB9yj6tbPtiNOgT9n/qK9LnQKfgtX1AWhCxXtoerY=;
        b=LBk9flL6U+WSgwQ5GBOvbpb5E11qnC/EmnYqcE/yEJUpyj+XR5gzzhXplo4+vhNKWP
         gLYE0Bi8fwpi6JQQaEkYjv7DY+8owukKePFR6N9jK1CZzmlt3fLjDypl7YnNAS8xl/sp
         RvRL98XJcCmADDYhonusrBwYC624cHsveqFLlJiOFaLnOc4bsd6GuDxvwljWcpu1qg9w
         g6XW0srmWqUK56EL2LyVWZG1IkwdUf9tqRCCt5pgYxBR7p0AloDZMzFFe+GQHXbuMA2t
         zt2USHfgbHtV5/X2Rrsi+aUQg3x72atUPVKOdIK6WBx2OuF3q473LNY+kDktzs7tPW3J
         4CnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295154; x=1796899954; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bsSNPFujKAch0NIW1I3jQoLnQhUV0iFOPTSEbMJe43I=;
        b=ysTqm1OsEmJqmu+HEuA/cFbx4UnM8FVLg+geVE1E84Hd3m+l5DL+uiCFpcRbim1oO7
         Tu6vbQaIldN2eCeONj1G1JGUn7I6aVkFyvN1/ScPqKeiAriE9ZArTXECewATPEg4qFhf
         t1iJsKAPSfz2L/1zWShnBEQa1vzRrocHbBZ4GhQq5jTdnxrpKbefdlur6bDSHun+8Hw0
         0eACkb978t61NJCs6HYWHML6dcEgGVPvrqHBMeaCm7rKIyj6+K2jQm7y9603My4wCEs1
         Rfd2C+xyWnkg10aGQQ2DQe04+VoSHqNfIOJCdXTljClgqUaV2R4rXFRoRaNt+siyCd6X
         DFVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295154; x=1796899954;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bsSNPFujKAch0NIW1I3jQoLnQhUV0iFOPTSEbMJe43I=;
        b=Uf6KiJDPLsTjI8NGMwpLnbk7NoKWauqlKwhVUTnEwzQP32BVaVfKFEKmbX/On20H1D
         BlSaUj6soSZ56T3qO6jPmYOXTgPQi208o5IzBKY5/WCtlxS8JjDi3SaoUJuaogY9afS4
         DDxW5XXCMU9FF4vQXw3olXeOwz3G/ZOaWzQAt1Krq2tbpbEY8/hxynSZpccrrM35CnE2
         GLw7uPkf0yQA2C3ZVIXJ4Q7Tj4FkxLI3zSCyzKnYxjGlT8R9cdiWeSZimSood+7X7W0S
         2+3ledLVNwYphYIwodDYPt04KUhkG1A29RyzjzGzdfBf7X5KdBZCHFkan5bhDcQ0mE9h
         o/dg==
X-Gm-Message-State: APuU4Z8DYXAtNbbySZS4SjLv58ZMlS9HpQYfhQmZTHMRPGWF9Q13Knj6
	7PjXzH1E4BQGcgFZIRwXo8fcTWONRiqZJvqUmycC8xnV8ZU0fFHRXNPIzhiUBp7hTXHj+wQux54
	wW++sUaHPrhgAtDcuIJXYfRPIRBbHwpjHq/QI
X-Gm-Gg: AZFdTZc63XxU0oB0x0kuIgTQ0Hy/w3201x2HcEyQikfGnPUhq+yoPkQ4TmpqzUebAUH
	y89Fo8ezD/JDajcqH/yrz0udKBMaMkp+S5ltJEg4XLVhrzsV89DzFdLyztrfKf4agxI643mpUc2
	OlE6zC2O3wmx0l7cjkkZBjHURAE5VDsTiYpuGxGSZUem1pRdCvPq+MYxr0IxFHiJL5kf72f6/jQ
	d0dPxCevhJQI/86F7vHStr8osAh1Z1f/TVm3mb4E+Dz0kN+wv4qiDbilp6fPLhLygc2DAAPuN1R
	UglY5BXB+WujdkLCK++w15cRAYQc5/WI86h1GHGUSp2SzD+LFTPGXr2353enYqbyB/ZKU+//PsS
	Di1Wo6GfmlyH6Bk6zzCJnh44WKIEikO8objVXfgVWhlpcoJqAF3zSgXNeHA==
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id
 5b1f17b1804b1-4bb8880015bmr972342835e9.8.1796295153669; Thu, 03 Dec 2026
 02:52:33 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
 <20261202090507.1613331-2-maoyixie.tju@gmail.com> <405b118715c246289e3b80b4cc2f717f@realtek.com>
In-Reply-To: <405b118715c246289e3b80b4cc2f717f@realtek.com>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Thu, 3 Dec 2026 18:52:21 +0800
X-Gm-Features: Aa3M54rRvlKqQnS5JGm7qOSljLxP1_vGBRbhVj2_tOIvPrwJjRlazUxqAy8JEco
Message-ID: <CAHPEe=GZXNAzrwVQHpV2zJz9ugAATNvo0dbHw=90HzLe5S3RFQ@mail.gmail.com>
Subject: Re: [PATCH rtw-next v2 1/4] wifi: rtw89: pci: reject oversized RX packets
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Ping-Ke Shih <pkshih@realtek.com> wrote:
> > +       if (unlikely(offset + copy_len > RTW89_PCI_RX_BUF_SIZE)) {
>
> You have validated 'rx_info->len <= RTW89_PCI_RX_BUF_SIZE', and
>
> u32 copy_len = rx_info->len - offset;
>
> I think this validation is unnecessary.

When rx_info->len is below offset, copy_len wraps. For fs && ls, the
code then copies desc_info->pkt_size bytes, which the rx_info->len
check does not bound.

Would a check in that branch be fine instead, like below?

                if (fs && ls &&
                    offset + desc_info->pkt_size <= RTW89_PCI_RX_BUF_SIZE) {

Thanks,
Maoyi
