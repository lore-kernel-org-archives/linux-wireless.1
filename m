Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626627;
	b=Xn9vwS9gtCkKYHtt5q/ujcySalFpbLZNUj24mXLg76cmdsd0hsHuCe+KEKtPBAsiI/BH
	 RX8f8fWWKX7Gmb4E/Jxg+FMg3mQ0+ADogDA8u3pT8qdSq99eQ5MNHZGfh07QPMYfnswAE
	 P7vZ7Rxn5x/Uj8ucoANA6/s6jdkHolL7VDbJhxMJ0Kh195zxKYLexTFcVW0WLmRW5Gqh/
	 lJZSVTtFyS3AXRNCCoydoHpaHZzFlpuVtbowUFpsya+73LicYEtTFgKjmuNhRUU/IlylS
	 QJKyk6YKjja+vfW4w668djvdTO/sN8Rm3LEstPQaYmI0XLOuQIPicn/pg71wHgY6m5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626627;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rwW33TsahQxhlKVFGWHux5g0Ti2ii9OvPmdTHERW9VQ=;
	b=ILp2cfjqWOEJqshkzRQ3sihv1PGmVNBbsjs+QfCqYLKbCseriwGAbxZAneUuJL77gm/H
	 wka08AyBd87CoqL25mqXK1AZ8srKe9JU5p1boLSlEvyHdtPD/ZYnyJhfkwVKwKj1UyCi6
	 VTxphDNCvwXNWvs5jIjaW21fKv1Zba28MWchw/nexDooOe14kWWql3oaTtdgE1fKRoymW
	 fYm0c7rVFcKPSMSHDXxMVZsiTrU91mxlmZMgxw0RkOD2i0Yyv/WHtVu08cOB8qGsu2Tm3
	 KL8jCiBGO/EOKCY0+ejSNmpYhdp6omxxvl9mQnXWUZw62gY7iQFnkfSWultSl/7SgrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=imWUE7OR;
	arc=none smtp.remote-ip=91.218.175.11
Received: from out-11.mta0.migadu.com (out-11.mta0.migadu.com [91.218.175.11])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A43606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=imWUE7OR
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YyIEVsBiiS6qrvhIw88zUuqKTFK98PpECR52+d1rr9k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798626625; v=1; x=1799231425;
 b=imWUE7ORMiNiys+bRlo2dpZYtiUbhdQoSlkq4ga3KRkRcDpnPj48vr12yTI/qEFW+l04Ayw+
 lIBr5dAEGCWI4gt404EY7JVEtb5mFLN+GVcNAQu7/oNzXH0A0fmwq3VSUSi6VbZuW7j1FZvXP2p
 2EcDw2qRj8FLk8q0dN+R1F98=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e02d0ffd8f8d8e81;
	Wed, 30 Dec 2026 10:30:24 +0000
X-Mizu-Trace-ID: e02d0ffd8f8d8e81
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:30:20 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>,
 pkshih@realtek.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_3/4=5D_wifi=3A_rtw88=3A?=
 =?US-ASCII?Q?_8723x=3A_Report_short_GI=2C_LDPC_and_STBC?=
In-Reply-To: <20261229124921.699650-4-hjf3108@gmail.com>
References: <20261229124921.699650-1-hjf3108@gmail.com> <20261229124921.699650-4-hjf3108@gmail.com>
Message-ID: <74F0C143-AD1F-4C98-AF22-1CC4961B2874@linux.dev>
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

Hi Jie Feng,

Thanks for the patch. One comment below.

On December 29, 2026 8:49:17 PM GMT+08:00, Ho Jie Feng
<hjf3108@gmail.com> wrote:

> RTL8703B and RTL8723B also has the bits in the RX descriptor.
> Short GI not implemented because it is not known which bit they
> report them in.

I think you mean RTL8723D in the second sentence. RTL8703B and RTL8723B
both get short GI from SPLCP with this patch. Maybe say something like

        RTL8703B and RTL8723B also have all three bits in the RX
        descriptor. On RTL8723D we get LDPC and STBC from the PHY
        status. We don't know where it reports short GI yet.

Best regards,
Luka Gejak
