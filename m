Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797737591;
	b=RjfGcHMMIQQGvg1sizij4bK6GSsEQEVBvgmcRF6XmQJFx1Tnba+2DDLY6qmu/6qaxrIX
	 MdwG+1te352UcULDUT1w+9l/4166pnEWHGGWimA/JqviO28SEZO4uua5nzFaTGO/UiLeV
	 VR8PIT/QfMKH0K6BuaQ90ZeS/WlXTZAVXZObuOLDwdFAte5PaSLMPL/87mNYA+MC+Mqaj
	 xp1cXiqrKZWg3HP/ttNz0Qa0FyUS8Ah79cc4qy2bAFH7c5j4gDv+EOqB4HIae8uIltMbV
	 YchvRi5BkvcDZouUY/j3xX7l+TKapLPjEDi2qYVIxHG6UBDM1/C3n/XibsloheEeozw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737591;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=PZ4CYEj1+74zaUTYNcq+kjjo7YAIOzgCyT2N09TQE/Q=;
	b=CFFMtZx+fcbTz//nuEd2F45/tBJONtWzHYmM7hzc/bASWo8HhXLOkOnkwhJuGrfrtzk2
	 0+VWbr/9dxPf/TADiMzM+jQv2Jp28nw63A5vCg9jYJ70pUu46IXkTSIbO8lwPYkp1/Il1
	 4xIVaqLg9lbaAgWG+j/eVYE8uH2UpmGIyIRtw2rpcZerT5GWxq8qrtiYzH8/QGkVoLdmq
	 CX4y1KNLEduxVCdRGmbcilylXdbBGfKRxZPGveoKNKA1cgchHQ3NhyfGk+NmNMWD54IME
	 E0IiPU0I8PjbdbOtA+DAG+Sj9nVuaOyufRICeD+fU/rcCak/UMo80TTMuFrQNAvSnEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=I4z4BJQN;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AE5606A337
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 03:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AE5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=I4z4BJQN
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BK3X5h143788349, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797737585; bh=PZ4CYEj1+74zaUTYNcq+kjjo7YAIOzgCyT2N09TQE/Q=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=I4z4BJQNJgj4aF3xa2ReTjhmhwyLLww5wbqhSFQoGhsOgYotoWSHuk7otBBrk/coY
	 oPxY0hXQBfz8OeNlSlhv1RTXAzy1p00DnGIw0HaMjZOeu3AB/XBnTBgCt/L8EvKdgd
	 RnzVutgxoD1EFyPcN/2wZMD2KoTLi2z6gcaDoEWow3ZzVT8cDPrDm2heK8DeGc2UR7
	 h8d3mwulHIRqQ7/xd4bC8d+MkCooHod6++YBwwWBA3KwrwFqk/ZNaZdLXXBbsv0y6M
	 vdIaZ5jThiTNL9GsmrcCu/ef4DAuSIjmIcm+pSaGljGnE9cbGd37W2+dPMBv5vnRqi
	 HQYyjft5fVpDQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BK3X5h143788349
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 20 Dec 2026 11:33:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 11:33:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 11:33:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 20 Dec 2026 11:33:05 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "krzysiek.sokolowski@gmail.com" <krzysiek.sokolowski@gmail.com>, "Jes
 Sorensen" <Jes.Sorensen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtl8xxxu: keep group keys in the default key slots
Thread-Topic: [PATCH] wifi: rtl8xxxu: keep group keys in the default key slots
Thread-Index: AQHdj+FRNHAFNtz8vkCN/rHwdXd1/bdlPLqg
Date: Sun, 20 Dec 2026 03:33:05 +0000
Message-ID: <93411db87592435e8476ef4a00cd8f3b@realtek.com>
References: <20261219-rtw-next-v1-1-c75dccbba78f@gmail.com>
In-Reply-To: <20261219-rtw-next-v1-1-c75dccbba78f@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

S3J6eXN6dG9mIFNva2/Fgm93c2tpIHZpYSBCNCBSZWxheSA8ZGV2bnVsbCtrcnp5c2llay5zb2tv
bG93c2tpLmdtYWlsLmNvbUBrZXJuZWwub3JnPiB3cm90ZToNCj4gRnJvbTogS3J6eXN6dG9mIFNv
a2/Fgm93c2tpIDxrcnp5c2llay5zb2tvbG93c2tpQGdtYWlsLmNvbT4NCj4gDQo+IHJ0bDh4eHh1
X3NldF9rZXkoKSBwdXRzIGV2ZXJ5IGtleSBpbnRvIHRoZSBmaXJzdCBmcmVlIHNlY3VyaXR5IENB
TQ0KPiBlbnRyeS4gUkVHX1NFQ1VSSVRZX0NGRyBzdGlsbCBzZXRzIFNFQ19DRkdfUlhCQ19VU0Vf
REVGS0VZLA0KPiBzbyB0aGUgY2hpcCBkZWNyeXB0cyBicm9hZGNhc3QgYW5kIG11bHRpY2FzdCBm
cmFtZXMgd2l0aCB0aGUgZGVmYXVsdA0KPiBrZXkgaW4gdGhlIGVudHJ5IHRoYXQgbWF0Y2hlcyB0
aGUga2V5IGluZGV4Lg0KPiANCj4gSW4gc3RhdGlvbiBtb2RlIHRoZSBncm91cCBrZXkgKGluZGV4
IDEpIHVzdWFsbHkgYXJyaXZlcyBmaXJzdCBhbmQgbGFuZHMNCj4gaW4gZW50cnkgMCwgYW5kIHRo
ZSBwYWlyd2lzZSBrZXkgdGhlbiB0YWtlcyBlbnRyeSAxLiBHcm91cC1hZGRyZXNzZWQNCj4gZnJh
bWVzIGFyZSBkZWNyeXB0ZWQgd2l0aCB0aGUgcGFpcndpc2Uga2V5IGFuZCBkcm9wcGVkLiBVbmlj
YXN0IHN0aWxsDQo+IHdvcmtzLCBidXQgdGhlIHN0YXRpb24gbmV2ZXIgc2VlcyBicm9hZGNhc3Qg
QVJQIHJlcXVlc3RzLCBzbyBvdGhlcg0KPiBob3N0cyBjYW4gcmVhY2ggaXQgb25seSB0aHJvdWdo
IGEgc3RhdGljIEFSUCBlbnRyeS4NCj4gDQo+IEluIHN0YXRpb24gbW9kZSwgc3RvcmUgZ3JvdXAg
a2V5cyBpbiB0aGUgZW50cnkgb2YgdGhlaXIga2V5IGluZGV4LCBhcw0KPiB0aGUgZHJpdmVyIGRp
ZCBiZWZvcmUgY29tbWl0IGI4MzdmNzhmYmZmYSwgYW5kIGFsbG9jYXRlIHRoZSBvdGhlciBrZXlz
DQo+IGZyb20gZW50cnkgNCB1cHdhcmRzIHNvIHRoZXkgY2Fubm90IHRha2UgYSBkZWZhdWx0IGtl
eSBlbnRyeS4gSWYgdGhlDQo+IGVudHJ5IGlzIGFscmVhZHkgaW4gdXNlLCByZXR1cm4gLUVPUE5P
VFNVUFAgc28gbWFjODAyMTEgaGFuZGxlcyB0aGF0IGtleQ0KPiBpbiBzb2Z0d2FyZS4NCg0KSSBy
ZWNhbGwgZGlzY3Vzc2lvbnMgYmVmb3JlIGFuZCBtYWtlIGEgcmVjb3JkIFsxXS4gSSB0aGluayB5
b3VyIHBhdGNoDQpjYW4gbWF0Y2ggdGhlIGlkZWEuIA0KDQpJbiB0aHJlYWQgWzJdLCBCaXR0ZXJi
bHVlIGFsc28gcG9pbnRlZCBvdXQgd2hhdCB0aGlzIHBhdGNoIHdhbnRzIHRvIGZpeCwNCmJ1dCBh
dCB0aGF0IG1vbWVudCB3ZSBkaWRuJ3QgaGF2ZSB0aW1lIHRvIGRpZyBkZWVwZXIuIA0KDQpbMV0g
aHR0cHM6Ly9naXRodWIuY29tL3Brc2hpaC9ydHcvd2lraS9JZGVhcy1hbmQtZGVzaWduLXJlZmVy
ZW5jZXMtb2YtcnR3LWRyaXZlcnMNClsyXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC13
aXJlbGVzcy9iNDdhMWM5NS02MGM0LTQ2OGQtOTk0NC1jNTk1NDZlMDgyYmZAZ21haWwuY29tLw0K
DQo+IA0KPiBUZXN0ZWQgd2l0aCBhbiBSVEw4MTkyRVUgKDBiZGE6ODE4YikgaW4gc3RhdGlvbiBt
b2RlIG9uIFdQQTItUFNLL0NDTVA6DQo+IHRoZSBrZXkgZGVidWcgb3V0cHV0IHNob3dlZCB0aGUg
Z3JvdXAga2V5IGluIGVudHJ5IDAgYW5kIHRoZSBwYWlyd2lzZQ0KPiBrZXkgaW4gZW50cnkgMSwg
YW5kIHRoZSBzdGF0aW9uIGFuc3dlcmVkIG5vIGJyb2FkY2FzdCBBUlAgcmVxdWVzdC4NCj4gV2l0
aCB0aGlzIGNoYW5nZSBpdCBhbnN3ZXJzIHRoZW07IHJlbG9hZGluZyB0aGUgdW5wYXRjaGVkIG1v
ZHVsZSBicmluZ3MNCj4gdGhlIGZhaWx1cmUgYmFjay4NCj4gDQo+IEZpeGVzOiBiODM3Zjc4ZmJm
ZmEgKCJ3aWZpOiBydGw4eHh4dTogYWRkIGh3IGNyeXB0byBzdXBwb3J0IGZvciBBUCBtb2RlIikN
Cj4gU2lnbmVkLW9mZi1ieTogS3J6eXN6dG9mIFNva2/Fgm93c2tpIDxrcnp5c2llay5zb2tvbG93
c2tpQGdtYWlsLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0
bDh4eHh1L2NvcmUuYyAgICAgfCAxMiArKysrKysrKystLS0NCj4gIGRyaXZlcnMvbmV0L3dpcmVs
ZXNzL3JlYWx0ZWsvcnRsOHh4eHUvcnRsOHh4eHUuaCB8ICAxICsNCj4gIDIgZmlsZXMgY2hhbmdl
ZCwgMTAgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0bDh4eHh1L2NvcmUuYw0KPiBiL2RyaXZlcnMv
bmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnRsOHh4eHUvY29yZS5jDQo+IGluZGV4IGIzMzJkMjgxLi44
MTlmODFmMCAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydGw4
eHh4dS9jb3JlLmMNCj4gKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydGw4eHh4
dS9jb3JlLmMNCj4gQEAgLTcxODEsNyArNzE4MSw4IEBAIHN0YXRpYyBpbnQgcnRsOHh4eHVfZ2V0
X2ZyZWVfc2VjX2NhbShzdHJ1Y3QgaWVlZTgwMjExX2h3ICpodykNCj4gIHsNCj4gICAgICAgICBz
dHJ1Y3QgcnRsOHh4eHVfcHJpdiAqcHJpdiA9IGh3LT5wcml2Ow0KPiANCj4gLSAgICAgICByZXR1
cm4gZmluZF9maXJzdF96ZXJvX2JpdChwcml2LT5jYW1fbWFwLCBwcml2LT5mb3BzLT5tYXhfc2Vj
X2NhbV9udW0pOw0KPiArICAgICAgIHJldHVybiBmaW5kX25leHRfemVyb19iaXQocHJpdi0+Y2Ft
X21hcCwgcHJpdi0+Zm9wcy0+bWF4X3NlY19jYW1fbnVtLA0KPiArICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgUlRMOFhYWFVfTlVNX0RFRkFVTFRfS0VZUyk7DQo+ICB9DQo+IA0KPiAg
c3RhdGljIGludCBydGw4eHh4dV9zZXRfa2V5KHN0cnVjdCBpZWVlODAyMTFfaHcgKmh3LCBlbnVt
IHNldF9rZXlfY21kIGNtZCwNCj4gQEAgLTcyMzksOCArNzI0MCwxMyBAQCBzdGF0aWMgaW50IHJ0
bDh4eHh1X3NldF9rZXkoc3RydWN0IGllZWU4MDIxMV9odyAqaHcsIGVudW0gc2V0X2tleV9jbWQg
Y21kLA0KPiAgICAgICAgIHN3aXRjaCAoY21kKSB7DQo+ICAgICAgICAgY2FzZSBTRVRfS0VZOg0K
PiANCj4gLSAgICAgICAgICAgICAgIHJldHZhbCA9IHJ0bDh4eHh1X2dldF9mcmVlX3NlY19jYW0o
aHcpOw0KPiAtICAgICAgICAgICAgICAgaWYgKHJldHZhbCA8IDApDQo+ICsgICAgICAgICAgICAg
ICBpZiAodmlmLT50eXBlID09IE5MODAyMTFfSUZUWVBFX1NUQVRJT04gJiYNCj4gKyAgICAgICAg
ICAgICAgICAgICAhKGtleS0+ZmxhZ3MgJiBJRUVFODAyMTFfS0VZX0ZMQUdfUEFJUldJU0UpKQ0K
PiArICAgICAgICAgICAgICAgICAgICAgICByZXR2YWwgPSBrZXktPmtleWlkeDsNCj4gKyAgICAg
ICAgICAgICAgIGVsc2UNCj4gKyAgICAgICAgICAgICAgICAgICAgICAgcmV0dmFsID0gcnRsOHh4
eHVfZ2V0X2ZyZWVfc2VjX2NhbShodyk7DQo+ICsgICAgICAgICAgICAgICBpZiAocmV0dmFsID49
IHByaXYtPmZvcHMtPm1heF9zZWNfY2FtX251bSB8fA0KPiArICAgICAgICAgICAgICAgICAgIHRl
c3RfYml0KHJldHZhbCwgcHJpdi0+Y2FtX21hcCkpDQoNClByZWZlciB0byBjaGVjayBpbnZhbGlk
IGNhc2VzIGluIGluZGl2aWR1YWwgYnJhbmNoZXMgb2YgZ3JvdXAvcGFpcndpc2Uga2V5cy4NCg0K
LS0tDQpwdy1ib3Q6IGNyDQoNCg==
