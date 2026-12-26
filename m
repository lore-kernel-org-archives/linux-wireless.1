Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798286617;
	b=pLnwim1GU2sYs05EfrOrpBrTBGG75X2MSAfxU2mZu+BURWXlADsTzuHI9rkAobmVoj0X
	 9GXfuljOdoEzZOTns5kD97G9ChsJNmufILNN6Y6KZLCnlkhFv/EgO+TgByoCueaSWXAHr
	 LMva4Y8va0kDsiBqhX0fehM0U3ksbMMGAFAT8JkuAy4nUQT+ePsju88JknLn+VGnsr7TH
	 LI1srRJaAf/DGs8gwpvOBkGe5q6xXNUDGn9nJ05xuOisQ2+j3+afHX0g+/wJpoKtXBeHn
	 N8ikq9uMAVlYOkatgcjeWHzfk5O7H3+78QZ/Vb8JEjvpEnDMST6jgEqo8ke/pBXJA5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pk52fkHr19d7YWyg0FzWzwpezLC81V0K/yRHSruFYpI=;
	b=nay6S6UcxsXHZxnB2YQ2r5WjRH5ycZeDXMcFbReNec72i+vRBSzZYWOjOVTE0GzA3IlJ
	 bLPGdveAac3Yh0Oq8BVEcmLkDf8y3Qz/i+RiNfTwepR/7fNU7Z9ptrHCXmxAnQ2ce0sZU
	 UMgoY6S3ehV5kmhtuBBzL3bUBG2OrwfmBD49wJlXRTg4oZVxRgQm1H5yjNQqxIv4Xbu4S
	 MW1RDPeY/jwtAU0b362nm0SDy4fow5Hb8fvJZp3XkDO9cdx/P4eSdmHusFc0mrVwTPrGZ
	 W8fuRfw20/IRR2t3xARyRVkCi8Gr91hYTPszom7Rddi6/uBt4WmwA+nEbURgVo4xX+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHsoGUB7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3748C606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3748C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHsoGUB7
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so2465913eaf.2
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 04:03:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798286616; cv=none;
        d=google.com; s=arc-20260327;
        b=JrZy6ho7a5jTq7jeFAcFdNIzhwEYIz1ZZEsu3Y7lKYMAwPGuNedeLa89TCtlFJYRXx
         ncy0sLcW2cPVoa0VHvK/rPCyP/m5gC3wld3wBL8NjvcPHtMgpbjT0VpmYNZDxy9PMycb
         N5TSgWoNGEXaeKUOSDEfA9zyTUpWAUtcsIIKvjqN6Av2cghW6VF/Kd9dtAHhZpjojHx8
         +z6octl2Ypwx8ivzJWHQGeRVW3ZBg7uDhn4cGg8cp5Zq/16IRVvxnP/o7FmnsyjpJ8kl
         JO2j+ic7w2zoafvv/qdpWBfoC9KaluOTTApPD8CR+ePG0AO+bX5JBOkRET6BAC3hBNCO
         LMeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pk52fkHr19d7YWyg0FzWzwpezLC81V0K/yRHSruFYpI=;
        fh=p01UEwrUcAbFeDJZgVk+2sK93x+GNoyHt7TbvOvxMSM=;
        b=HGe6Hen4sPjdLyxVOaresP1N7wcUCjVjK01GavI0u4sYMr/lNo9Um8MSIQmBy+H+LG
         2/BTxHf0fpXWvBEK3x3g0oI1rTar1ZfAB85cl77iNyf9/F9b1WY6abIY26fO1DTi1soI
         j619dXjyek//FkiGGFLwub1ag7rMzA7Ep3oVzhj+1ZdRpIWSpfP0Mwf7nldWtcaspmmq
         zttJUsE9w1zBtizkvL5rFLnJpS2BnMr+ShYdf/Qr7r0P5MKzLDOczg+IyTJGMAA2Ua3f
         wPvDeaDsX3Nz+DBqL0N3kh7mL5Z6mCZTVm3lI4zDXqC/pAuXgCUXPGxa9xPgYkGyisPd
         spog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286616; x=1798891416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pk52fkHr19d7YWyg0FzWzwpezLC81V0K/yRHSruFYpI=;
        b=KHsoGUB7gpH2jmsPFcLDc3QyeMp7MCrgHQYYdtVVrTXyroDJlDJYKj6jzpvWhzTFJZ
         OXzmWY/7Yg32L7tSSKrmQ4fKVMlY+UAffvYZZhAGBc6512h0cc1f2it6ST73+DqWIDgu
         2KiENZTbWylYMjU+bKCIKwdhnlBPXkdTnxWkDQzum84bbtEIjpMbKO83MxBy8FCCDcoH
         84FfCTtZY7x+9oQEge4tpbzIUbnySDglLVBDzorf6EKE0HGVJMpm+ufhwZeGs6eoeXT9
         aWSD6gvgG03EdZeqiBAdeQiGv8BN/JqSYQaxNLViGYrdUg1yTaXacMzwSnkgbXhVboNk
         qnEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286616; x=1798891416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pk52fkHr19d7YWyg0FzWzwpezLC81V0K/yRHSruFYpI=;
        b=HqRbOa3Bl9zJXpgUn6wa11b1tgX1Olu24A/xbQhNxIYc7EHVpOkoM1dCKyKI8HEhmC
         S+r+O45AtPpK6rFraNL9WMbASZ/qGFbsg0+njh5Snq/LC2L4KWkiPDnvbDVmRqJcdLVe
         firEN+w0lzkX8BNH7iPfghBEOPGEsMy35Qlvbq6GQiTSLtelU5GPWyl9jK4j3vSuIPzu
         LXTKQSPdq0kYQyZxPzKR2oa+S4UNQ0Mg4O373+jWzWKC8/J4CQRJQxuSZd/KDrvdoqH8
         ithdpk7hJxk2FWossbQZONnMaEi1gLZcTUzpMlIUTGo1rZvwpc+1IhtCqpx/lLInHynR
         Z7zg==
X-Forwarded-Encrypted: i=1; AL+hErEN+02dna5aEdKqfSQqVREfspUCskIWdK/iS17JX5M4M6DYJ6MKZVy+xTIcFDSvBQacggnCUCDV9mrF4A5fjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGl0/D22chwnImTQ1b+jSGVc6ZFqI2cTCMUYY7WMzX7vkoLXFFF
	NXd+YJVow0k2PRHAsI7vYkMwyQuvfBxu+/0ahXsZLuMcRyEPbCVVBpDA9jOoV8Hovxkme4B3awS
	mls3zMbTyxRubOvVI9b261hwRFM8v/mQ=
X-Gm-Gg: AZFdTZev1QWERX53CSf0Ee+KgwXyYji8ZqeVlPeaU7hcyA9yDy379rLuIbo6oaWwcHH
	tBQXHA56gi5QZ28jOsLZqSCWam02ZpNy6nHnEboq8uUmCxE//h4+FRhidV7XBmeRuEW1lJM6owZ
	G2dVW51+8unA/EYGRIZqdquw054skEKyPWlKD/lJxLyT1/58MP01jSdrJ19XzNOhdadBVzifuhW
	RDKsDHKQw17TQwQAj0koMgEt3BJH/Q/JJhhVRn4tDEfooErCJnPAqwEcurWLB1+6aFS+oMqHRhH
	nsn+KfBuG/N2NJMsBUAHnIAcPo6YHz16cQPdqUfITfQ+WZG8cuOVcwMDM6mEKIUwmyt5AdbjEZ0
	gHcLM4Ar64sjtEg6ETkgAoC6tjH2RN8R+gqbrH9dGevm6XxS3k8ncA/7szw==
X-Received: by 2002:a05:6820:8594:20b0:71a:fa06:4dc8 with SMTP id
 006d021491bc7-73ac5fbf997mr7966146eaf.56.1798286615940; Sat, 26 Dec 2026
 04:03:35 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHGaMk884gq8fJnHxZJxTk_h+A=cHuTQ=5AoMp5ZtSukhqJA+g@mail.gmail.com>
 <20261218035631.2726025-1-yyh94306@gmail.com>
In-Reply-To: <20261218035631.2726025-1-yyh94306@gmail.com>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Sat, 26 Dec 2026 20:03:25 +0800
X-Gm-Features: Aa3M54ozRFTyV-kbKopqFXAdf9G-zydf15ePmgrarKEYrAoq8Zw1Seyb5hB9Vwc
Message-ID: <CAHGaMk9fkXjZFD6YA7zOvEfjvtk1+fzBMAQq9p-HKTJtmJ8+UQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2] wifi: mt76: npu: mix NPU flow hash for
 RPS and gate on NPU RX queues
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:56=E2=80=AFAM Yanghan Ye <yyh94306@gmail.com> wr=
ote:
>
> Moving the queue check inside mt76_npu_check_ppe() (with
> mt76_npu_device_active() checked first) makes sense from an API
> consistency and maintainability perspective. However, I just noticed
> Felix already applied v1 in nbd168/wireless (mt76 branch, commit
> 4113079e9810), so v2 should be dropped.

It's not too late as long as Felix hasn't made a pull request includes
this patch.

Zhi-Jun

>
> Keeping the inline mt76_queue_is_npu_rx() check at the call site also
> avoids the cross-module call into mt76_npu_check_ppe() for non-NPU RX
> queues. If you or Felix still prefer moving it inside mt76_npu_check_ppe(=
),
> I can send a small follow-up patch on top of 4113079e9810.
