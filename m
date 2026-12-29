Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523439;
	b=zRUdAY0Iopvd8moNIo65iRcQRmbdKGzqObbVfHhkENpScdG7N2TODobLExyQ0CqEOqBZ
	 n1G5qFQU2erImDbcRxObRhcPW9zsGZw42cC/C2xpbv2H6Ng3p52D8qSxUv9PBpCQKNQZH
	 seSMiR/QPl8SJourOVViyVtUghqdtYlOjMddDxeWcu9rCkiglugDX/+mmaK6Noiz4usrS
	 LxtAWCMN9/RsovpxgLRWesd/MGFwZ1RtFcrFjcdNEiZc9yNjDihnnxPhS5kFYIBheYpj1
	 j/gCFJwj0J3CFe5j4wKW1Ly8jknNfgQtD5Q7YEY00hhAo/DKIsBqbCzP3enCRWiToRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523439;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=evqWTaEAPWRSBmYlcYUp7OAB3A4aaKYZmCyhY0VKmoI=;
	b=tYOx3KzwTwK3IGMDDKYzZXk9rjnB/rk8VT95ayQLlIzldfOw1SS1HBCNJloWe+0WQiOT
	 VpxkXv2/Pj9Mw2ysjxnytVL2oQvC36+5+WypBOWPd6T5gB7WjYcwGZXUovpWckDcrZWxk
	 +UFQfy5JFZZtRY/IkKju8GdQyLip3LFsgN3qe8EJ9hZCTF3X4TMpj/vmOKWIIGYKAMuLz
	 fT72WCJPz4LKNezufDa4GnDYMkr0AyJqDODgT+rnviuSIMkMMfywOUXxDwbULLcaFxCO9
	 LmJwv2sSAHoI4avP7pQp0xE6U0wKVszJl330el7Vx7ALvUpu9sUIOaCZI+8wqEw1O+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=DatWXDyu;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C8B606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=DatWXDyu
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT5oYcrD3031334, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798523434; bh=evqWTaEAPWRSBmYlcYUp7OAB3A4aaKYZmCyhY0VKmoI=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	b=DatWXDyuc4nZEoUw9OF0XIram87BjEkl7WJhtJ9WKOo6IJHat+X3KxlLXJEs5l8CJ
	 UxDshm6u04d48tabMGD/PdepvN445oc5IzQ3DWMeNNnxRWi19BMFQrQkxQ4fBOkrXE
	 tTKlUlomYydDon2F1GnU0mPrwT//jNckcKPrRf04C1YbyCYjMrVF2aMEY+ES6yxsCD
	 ELrEAwNgdK6ZWAPBTPbPjTK2XosUjcACAfmEVofsyrz6nI9L//0irYoi1cpyTShsEt
	 ht/oCsnBILBdtm1j8sz8e+RszHMMnyXDsZZt4kmxNY2c4bL7+CdGs7v3gQtNmI2had
	 MDLjbL5nR920g==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT5oYcrD3031334
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 13:50:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 13:50:34 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 13:50:34 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS04.realtek.com.tw
 (10.21.1.54) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Tue, 29 Dec 2026 13:50:34 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
CC: <kevin_yang@realtek.com>, <midimaxicraft@gmail.com>
Subject: [PATCH rtw-next] wifi: rtw88: 8822c: fix DAC calibration path selection
Date: Tue, 29 Dec 2026 13:50:33 +0800
Message-ID: <20261229055033.38349-1-pkshih@realtek.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64

RnJvbTogWm9uZy1aaGUgWWFuZyA8a2V2aW5feWFuZ0ByZWFsdGVrLmNvbT4KClRoZSBSVEw4ODIy
QyBEQUMgKERpZ2l0YWwtdG8tQW5hbG9nIENvbnZlcnRlcikgY2FsaWJyYXRpb24gc2hvdWxkIHNl
bGVjdAp3aGljaCBSRiBwYXRoIHRvIG1lYXN1cmUgaW4gcmVnaXN0ZXJzIDB4MWMzYyBhbmQgMHgx
YjAwLiBCdXQgd2l0aCB3cm9uZwpzZXR0aW5ncywgcGF0aCBCIG1lYXN1cmVkIGZvciBwYXRoIEEg
aW5zdGVhZCBvZiBpdHNlbGYuIEhlbmNlLCBpdCBmYWlsZWQKdG8gY29udmVyZ2UgYW5kIHJldHJp
ZWQgY2FsaWJyYXRpb24gdXAgdG8gbWF4IHRpbWVzIHdoZW4gcnR3X29wc19zdGFydCgpLAphbmQg
dGhlbiBSVE5MIGlzIGhlbGQgb3ZlciAxIHNlY29uZC4KCkZpeCB0aGUgcmVnaXN0ZXJzJyBzZXR0
aW5ncyBieSBwYXRoLXNlbGVjdCB2YWx1ZXMuCgpGaXhlczogZTMwMzc0ODVjNjhlICgicnR3ODg6
IG5ldyBSZWFsdGVrIDgwMi4xMWFjIGRyaXZlciIpClJlcG9ydGVkLWJ5OiDQnNCw0YDQuiDQn9C1
0YLRg9GF0L7QsiA8bWlkaW1heGljcmFmdEBnbWFpbC5jb20+CkNsb3NlczogaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvbGludXgtd2lyZWxlc3MvQ0FLUmN5V0JEc19DWnBVVUdOekNFdUx2NEdLUStr
LUJ2MENMTHVRWUstak1MYj0wZDRBQG1haWwuZ21haWwuY29tLwpTaWduZWQtb2ZmLWJ5OiBab25n
LVpoZSBZYW5nIDxrZXZpbl95YW5nQHJlYWx0ZWsuY29tPgpTaWduZWQtb2ZmLWJ5OiBQaW5nLUtl
IFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4KLS0tCiBkcml2ZXJzL25ldC93aXJlbGVzcy9yZWFs
dGVrL3J0dzg4L3J0dzg4MjJjLmMgfCAyMSArKysrKysrKysrKysrKystLS0tCiAxIGZpbGUgY2hh
bmdlZCwgMTcgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2
ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg4L3J0dzg4MjJjLmMgYi9kcml2ZXJzL25ldC93
aXJlbGVzcy9yZWFsdGVrL3J0dzg4L3J0dzg4MjJjLmMKaW5kZXggYTIyNGEzMGJiZWEzLi5lNGYw
MTM4YjZlYjcgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODgv
cnR3ODgyMmMuYworKysgYi9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg4L3J0dzg4
MjJjLmMKQEAgLTQwNSwxMCArNDA1LDEwIEBAIHN0YXRpYyB2b2lkIHJ0dzg4MjJjX2RhY19jYWxf
YWRjKHN0cnVjdCBydHdfZGV2ICpydHdkZXYsCiAJYmFzZV9hZGRyID0gcnR3ODgyMmNfZ2V0X3Bh
dGhfd3JpdGVfYWRkcihwYXRoKTsKIAlzd2l0Y2ggKHBhdGgpIHsKIAljYXNlIFJGX1BBVEhfQToK
LQkJcGF0aF9zZWwgPSAweGEwMDAwOworCQlwYXRoX3NlbCA9IDB4ODAwMDA7CiAJCWJyZWFrOwog
CWNhc2UgUkZfUEFUSF9COgotCQlwYXRoX3NlbCA9IDB4ODAwMDA7CisJCXBhdGhfc2VsID0gMHhh
MDAwMDsKIAkJYnJlYWs7CiAJZGVmYXVsdDoKIAkJV0FSTl9PTigxKTsKQEAgLTUxOSwxOCArNTE5
LDMxIEBAIHN0YXRpYyB2b2lkIHJ0dzg4MjJjX2RhY19jYWxfc3RlcDIoc3RydWN0IHJ0d19kZXYg
KnJ0d2RldiwKIHsKIAl1MzIgYmFzZV9hZGRyOwogCXUzMiBpYywgcWMsIGljX2luLCBxY19pbjsK
Kwl1MzIgcGF0aF9zZWw7CiAKIAliYXNlX2FkZHIgPSBydHc4ODIyY19nZXRfcGF0aF93cml0ZV9h
ZGRyKHBhdGgpOworCXN3aXRjaCAocGF0aCkgeworCWNhc2UgUkZfUEFUSF9BOgorCQlwYXRoX3Nl
bCA9IDB4ODAwMDA7CisJCWJyZWFrOworCWNhc2UgUkZfUEFUSF9COgorCQlwYXRoX3NlbCA9IDB4
YTAwMDA7CisJCWJyZWFrOworCWRlZmF1bHQ6CisJCVdBUk5fT04oMSk7CisJCXJldHVybjsKKwl9
CisKIAlydHdfd3JpdGUzMl9tYXNrKHJ0d2RldiwgYmFzZV9hZGRyICsgMHhiYywgMHhmMDAwMDAw
MCwgMHgwKTsKIAlydHdfd3JpdGUzMl9tYXNrKHJ0d2RldiwgYmFzZV9hZGRyICsgMHhjMCwgMHhm
LCAweDgpOwogCXJ0d193cml0ZTMyX21hc2socnR3ZGV2LCBiYXNlX2FkZHIgKyAweGQ4LCAweGYw
MDAwMDAwLCAweDApOwogCXJ0d193cml0ZTMyX21hc2socnR3ZGV2LCBiYXNlX2FkZHIgKyAweGRj
LCAweGYsIDB4OCk7CiAKLQlydHdfd3JpdGUzMihydHdkZXYsIDB4MWIwMCwgMHgwMDAwMDAwOCk7
CisJcnR3X3dyaXRlMzIocnR3ZGV2LCAweDFiMDAsIHBhdGhfc2VsID4+IDE2KTsKIAlydHdfd3Jp
dGU4KHJ0d2RldiwgMHgxYmNjLCAweDAzZik7CiAJcnR3X3dyaXRlMzIocnR3ZGV2LCBiYXNlX2Fk
ZHIgKyAweDBjLCAweGRmZjAwMjIwKTsKIAlydHdfd3JpdGUzMihydHdkZXYsIGJhc2VfYWRkciAr
IDB4MTAsIDB4MDJkNTA4YzUpOwotCXJ0d193cml0ZTMyKHJ0d2RldiwgMHgxYzNjLCAweDAwMDg4
MTAzKTsKKwlydHdfd3JpdGUzMihydHdkZXYsIDB4MWMzYywgcGF0aF9zZWwgKyAweDgxMDMpOwog
CiAJcnR3ODgyMmNfZGFjX2NhbF9yZl9tb2RlKHJ0d2RldiwgJmljX2luLCAmcWNfaW4pOwogCWlj
ID0gaWNfaW47CgpiYXNlLWNvbW1pdDogY2U1ZjNlYzNmN2EwMTFlZmQ4Yzg0MGU0MGQ4ODBiMWNi
NDdjZGE2YQotLSAKMi41My4wCgo=
