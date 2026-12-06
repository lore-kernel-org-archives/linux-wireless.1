Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520489;
	b=REXf8TV1hTM9ek7EaNVHlPWDnoEHKeUW6qYPpdhpjWkbbFv1/N50eCanovWldnzCoYO7
	 tsLJDQTq6eGTElk33dGsgGsAg3juVQwAZUguGHvT47eRbFM+W9iOZszRGZAX41g+3/f5e
	 feWx2s0vDVvTfZ16wuVmhIgK4zf2rKrXxAeNMtDWWAU7tD3oJH0XdKlnNWs5OffKVhAgX
	 MIU9jLSPcZwcDDubCcmC2trORlsaeDuZr3dxYEi3FXalAGKoSJKqyW9yNUdSso9tOru3s
	 GeyqJYSbQIW54667WTYoyYVqCYlDER3bn/gttrC4kY0ys2vKT+VGLWtUWvg0h9SVXRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520489;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:From:
	 Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=rMMqU5guywOW1o3yJaScq56VFMmC1Vq7N96dNrUNZpc=;
	b=uT/V9xCaJOdgHbbVmBGKwQxZV8YnCPZIQypV20F7hs4Xb4JJN358ZJ+BXX0j2Mvq6c62
	 eafawgAqfnucZQv9IzBNeUdbXToUkQ85H3B48+rM3RfAy4gvKoQwBZ+BYM2aKu8bzjWcf
	 PNzuzLwHmhy++EcH/v7SLIhd/dd88t5TN/5dsvxosFh1Vdv5bHQSJBhd/YlZsrKPsDXJV
	 u5NKxWtU+A3T6MDXNIKQQGB/FcN2nREK+UOkiYCIctrn1k+dh7KaDw7aSGtbuHCTMG5Tb
	 0AZq4UNtK10lW/w9Y+npekZvr6wuAfY+gmFV4/1I4yB4ve+V582NXDlmEEPOvVkcJDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=uriah.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A2A606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 01:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=uriah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so14996951fa.0
        for <linux-wireless@vger.kernel.org>; Sat, 05 Dec 2026 17:28:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796520487; x=1797125287;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rMMqU5guywOW1o3yJaScq56VFMmC1Vq7N96dNrUNZpc=;
        b=XHrXkOtuWlGwzFmE5gAHkg1VtapWBBuJE5aslaU1eP9cMHLT10aG8vqK1rGQrWv5Et
         /IUznqOiUXmrjgURI6P/XTfmdbi6xTglItYE2n7wR3Sqq4ihXtON/i29cG1HaQ6KehQQ
         dsRgkwWsAd4YK/nKMk/zR5NunG9YrxzhiXykMvkul3665XDKX12D3DvUzn3Kc+P/HRap
         270LKALyctQ1rLPyDv05hMABHxuZ9btuCqOLzz9/YA4pjtMRqoTOwbtSma8CIM9cHkMa
         G9UggOeTQkjLkhwos/XrDiw+kACMbp19voAppv1hwi6AutMaaFvJwCdieqkQCDvXDuMj
         imQg==
X-Gm-Message-State: AB4q+uEoBef8OauEZpo4pZ9Tq00/Pc6o9TQqs1TqQ1lM8OJ+9mzCdcbY
	45prNEzhoAz2PKZENB7o0hJcTYcg2TcquCDEbGWiqX/0dsknqiGvDj8/B0fNNhGW6e8=
X-Gm-Gg: AZFdTZc2TqQrQdSeKeRGzijj6ioXYhUlbwh2Et9FLdEFDmFvDy8BKDShbP7iSe5M/mJ
	lQ0G/UscTTtX3PPw6t44lTZqUMOYdeL91Ch0zP8cF2ji7SX6xGoC+7CLsAfvWN+DFYnybuyKHRD
	1VXpV1gunUzPhfIUE1abm1vN2ZsRz+dqetTyVTo4Y/JtAtlcpxT5e3ttWjj6/XLexxhBCya2zm5
	HTx+XnqbnfDzOOI1dTHhIsi9ny/+LJdTzxURJhCTiSDCXMemQWmS2sQeCcvddJ2kAnh7tprnn3s
	EANDQBbsZidM4dUliUFMy/8m44oC1r3KA4IFQiKx4bjmbhvRvLEgSeg2QpMaaLU0hYtyBfF+f1/
	DJgHA5ZzfJeBskwHSJUgm7tRdDKQ60Wd+7ffHKdtivhPWVjqznEsnWZ88mlwcc8b1+fx2g/BY/m
	CmwMlrUJG5AI6MCHFotbOTpyMeUCuV6+jC8rXmnZBj0+snI6QhowLMp+nUKy7UfaSAXPZOqiRHb
	J30rp1pPvwvDQZRU4cILMa+0Q1x+VH0Zi7M1qtUCpxghzkb2yLiyOy3mAcslcny6yNb/gaZeFSV
	ZgI5uy+MwX1hI2SkSZltUBjxpcYzHacbN1AGs0fQ6N61SKbmqdM12uD5z0WFhualzEHs3aODl92
	fkLErItRqJufnmzMckURze7d5Tv1ghhXuE8YRrNjy+XWUjaojh9ps4GprhmBvwg==
X-Received: by 2002:a05:651c:41c6:b0:3ac:8a38:130e with SMTP id 38308e7fff4ca-3b0044807fbmr15908721fa.21.1796520487147;
        Sat, 05 Dec 2026 17:28:07 -0800 (PST)
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com. [209.85.208.182])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b004d14a61sm21329321fa.8.2026.12.05.17.28.06
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 17:28:06 -0800 (PST)
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so18950151fa.1
        for <linux-wireless@vger.kernel.org>; Sat, 05 Dec 2026 17:28:06 -0800 (PST)
X-Received: by 2002:a05:6512:448b:b0:5c3:9801:1b6e with SMTP id
 2adb3069b0e04-5c398011e06mr137299e87.15.1796520486206; Sat, 05 Dec 2026
 17:28:06 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Uriah Welcome <uriah@uriah.dev>
Date: Sat, 5 Dec 2026 20:27:54 -0500
X-Gmail-Original-Message-ID: <CANZnm+4zJA7WHgkOXF=xgde4PXPvVE5LaEHnt6qNsvbiQM6-=g@mail.gmail.com>
X-Gm-Features: Aa3M54rQj-t6twz5CnJeAojRh9CrUhv_nSm0n1qK_pqYliTWR0sb17mp5l7rQVY
Message-ID: <CANZnm+4zJA7WHgkOXF=xgde4PXPvVE5LaEHnt6qNsvbiQM6-=g@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: ath12k: restore country code during resume
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000006998580661ed05da"

--0000000000006998580661ed05da
Content-Type: text/plain; charset="UTF-8"

I apologize if this is duplicated to some, resending to the lists
since I forgot to set my client to plain text.

Hi Max,

I ran into this same issue on my Surface Laptop (WCN7850 hw2.0) and
Omarchy, Neon tracked it down to a one liner which is attached.

The patch cuts the connect/reconnect time to ~7s with the stock
configuration, but you can switch NetworkManager's backend from
wpa_supplicant to iwd and get sub second reconnects.
- https://github.com/omacom/omarchy-pkgs/issues/3502

--0000000000006998580661ed05da
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0681-wifi-ath12k-set-cmd-scan-priority.patch"
Content-Disposition: attachment; 
	filename="0681-wifi-ath12k-set-cmd-scan-priority.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxb55xjx0>
X-Attachment-Id: f_mxb55xjx0

RnJvbSAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcmlhaCBXZWxjb21lIDx1cmlhaEB1cmlhaC5kZXY+CkRhdGU6
IEZyaSwgMjcgTm92IDIwMjYgMjE6MTQ6MDAgLTA1MDAKU3ViamVjdDogW1BBVENIXSB3aWZpOiBh
dGgxMms6IHNldCBjbWQtPnNjYW5fcHJpb3JpdHkgaW4gYXRoMTJrX3dtaV9zZW5kX3NjYW5fc3Rh
cnRfY21kKCkKCkNvbW1pdCA1OTFkZTQxZDcwMDggKCJ3aWZpOiBhdGgxMms6IGFkZCAxMWQgc2Nh
biBvZmZsb2FkIHN1cHBvcnQiKQp1cGRhdGVkIGFyZy0+c2Nhbl9wcmlvcml0eSBpbiBhdGgxMmtf
d21pX3NlbmRfc2Nhbl9zdGFydF9jbWQoKSBzbyB0aGF0Cmhvc3QgaGFyZHdhcmUgc2NhbnMgdXNl
IFdNSV9TQ0FOX1BSSU9SSVRZX01FRElVTSB3aGVuIDExZCBzY2FuIGlzCnJ1bm5pbmcsIHByZXZl
bnRpbmcgdGhlIGZpcm13YXJlJ3MgTUVESVVNLXByaW9yaXR5IDExZCBzY2FuIGZyb20KcHJlZW1w
dGluZyBvciBjYW5jZWxpbmcgdGhlIGhvc3Qgc2Nhbi4KCkhvd2V2ZXIsIHRoYXQgY29tbWl0IGFj
Y2lkZW50YWxseSByZW1vdmVkIHRoZSBhc3NpZ25tZW50IHRvCmNtZC0+c2Nhbl9wcmlvcml0eS4g
QmVjYXVzZSBhdGgxMmtfd21pX2FsbG9jX3NrYigpIHplcm8taW5pdGlhbGl6ZXMgdGhlCldNSSBj
b21tYW5kIGJ1ZmZlciwgY21kLT5zY2FuX3ByaW9yaXR5IGlzIGFsd2F5cyBzZW50IGFzIDAKKFdN
SV9TQ0FOX1BSSU9SSVRZX1ZFUllfTE9XKS4KCkFzIGEgcmVzdWx0LCB3aGVuIGF0aDEya19tYWNf
aW5pdGlhdGVfaHdfc2NhbigpIHRyaWdnZXJzIGEgaG9zdCBzY2FuIGFuZAppbW1lZGlhdGVseSBj
YWxscyBhdGgxMmtfbWFjXzExZF9zY2FuX3N0YXJ0KCksIHRoZSBmaXJtd2FyZSdzIDExZCBzY2Fu
CnByZWVtcHRzIHRoZSBob3N0IHNjYW4gYW5kIGRlbGF5cyBldmVuIHNpbmdsZS1jaGFubmVsIHF1
aWNrIHNjYW5zIChzdWNoCmFzIGl3ZCdzIGF1dG9jb25uZWN0X3F1aWNrKSBieSB+NyBzZWNvbmRz
IG9uIGJvb3QsIHJlc3VtZSwgYW5kIGFmdGVyCmRpc2Nvbm5lY3QuCgpSZXN0b3JlIHRoZSBhc3Np
Z25tZW50IG9mIGNtZC0+c2Nhbl9wcmlvcml0eSBmcm9tIGFyZy0+c2Nhbl9wcmlvcml0eS4KCldp
dGggdGhpcyBmaXggb24gV0NONzg1MCBodzIuMCBQQ0kgKE1pY3Jvc29mdCBTdXJmYWNlIExhcHRv
cCA3LApmaXJtd2FyZSBXTEFOLkhNVC4xLjEuYzctMDAxMDgtUUNBSE1UU1dQTF9WMS4wX1YyLjBf
U0lMSUNPTlpfVVBTVFJFQU0tMywKaXdkIDMuMTIpLCBwb3N0LXJlc3VtZSBhdXRvY29ubmVjdF9x
dWljayBzY2FuIHRpbWUgZHJvcHMgZnJvbSB+Ny41OCBzIHRvCn4wLjQyIHMgYW5kIFBNIHN1c3Bl
bmQgZXhpdCB0byBXaS1GaSBjb25uZWN0ZWQgZHJvcHMgZnJvbSB+Ny45NCBzIHRvCn4wLjcwIHMu
CgpGaXhlczogNTkxZGU0MWQ3MDA4ICgid2lmaTogYXRoMTJrOiBhZGQgMTFkIHNjYW4gb2ZmbG9h
ZCBzdXBwb3J0IikKVGVzdGVkLW9uOiBXQ043ODUwIGh3Mi4wIFBDSSBXTEFOLkhNVC4xLjEuYzct
MDAxMDgtUUNBSE1UU1dQTF9WMS4wX1YyLjBfU0lMSUNPTlpfVVBTVFJFQU0tMwpTaWduZWQtb2Zm
LWJ5OiBVcmlhaCBXZWxjb21lIDx1cmlhaEB1cmlhaC5kZXY+Ci0tLQogZHJpdmVycy9uZXQvd2ly
ZWxlc3MvYXRoL2F0aDEyay93bWkuYyB8IDEgKwogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvYXRoL2F0aDEyay93bWkuYyBi
L2RyaXZlcnMvbmV0L3dpcmVsZXNzL2F0aC9hdGgxMmsvd21pLmMKaW5kZXggYjA2MTBjZTdkLi41
Yzc5YjhlMzMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2F0aC9hdGgxMmsvd21p
LmMKKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvYXRoL2F0aDEyay93bWkuYwpAQCAtMjcwNCw2
ICsyNzA0LDcgQEAgaW50IGF0aDEya193bWlfc2VuZF9zY2FuX3N0YXJ0X2NtZChzdHJ1Y3QgYXRo
MTJrICphciwKIAkJYXJnLT5zY2FuX3ByaW9yaXR5ID0gV01JX1NDQU5fUFJJT1JJVFlfTUVESVVN
OwogCWVsc2UKIAkJYXJnLT5zY2FuX3ByaW9yaXR5ID0gV01JX1NDQU5fUFJJT1JJVFlfTE9XOwor
CWNtZC0+c2Nhbl9wcmlvcml0eSA9IGNwdV90b19sZTMyKGFyZy0+c2Nhbl9wcmlvcml0eSk7CiAJ
Y21kLT5ub3RpZnlfc2Nhbl9ldmVudHMgPSBjcHVfdG9fbGUzMihhcmctPm5vdGlmeV9zY2FuX2V2
ZW50cyk7CiAKIAlhdGgxMmtfd21pX2NvcHlfc2Nhbl9ldmVudF9jbnRybF9mbGFncyhjbWQsIGFy
Zyk7Ci0tIAoyLjQ3LjAK
--0000000000006998580661ed05da--
