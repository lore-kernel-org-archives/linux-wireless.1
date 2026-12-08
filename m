Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.203.97.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713640;
	b=UhjzJuIWqh6jOlnu9XvOCmQjMuWGXoxpaQt8eKdk0HIY30LX5IFgkPfjitMzFd0ozOOj
	 66MLnMI20HkXlDYxRUHQeGe27IUwYR8K1ag0oc4sbrdln+swsi08Sp3ZjgQmvTZEPyV+F
	 vC+DX3jswGQ8GrebWgGheACmVjgWfM1DHEJULtqjmbp8gMySgG3UsgdM30c0B1Hsyomjn
	 Wufl6uq+WaGGUNrtAXC+pDOzDhtDr3LCyArxYdy0+axcv0XgWnsXLiDcjEwGGtvrePtYZ
	 5RD87ddIYxxjiaLH2kLvcffj4OHLldhYHE+8oDAfKsJ10j4EzmORRs2v5DTj7EAUjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713640;
	h=DMARC-Filter:Received:X-MAIL-GRAY:X-MAIL-DELIVERY:X-SKE-CHECKED:
	 X-ABS-CHECKED:X-ANTISPAM-LEVEL:Received:X-IP-DOMAINF:X-RL-SENDER:
	 X-SENDER:X-LOGIN-NAME:X-FST-TO:X-RCPT-COUNT:X-LOCAL-RCPT-COUNT:
	 X-MUTI-DOMAIN-COUNT:X-SENDER-IP:X-ATTACHMENT-NUM:X-UNIQUE-TAG:
	 X-System-Flag:Date:From:To:Cc:Subject:X-Priority:X-GUID:X-Has-Attach:
	 X-Mailer:Mime-Version:Message-ID:Content-Type:
	 Content-Transfer-Encoding;
	bh=g5Q3bmorT2QHGWwN4fvkxDKbf7jeCAFBCFQXM6HTMOk=;
	b=qr3TzuH/3fEHSJs32Uw+1fchDnzuzohEEwGjUtCBE6rdArRbw65uV2ZyH1SDW1OvGYt3
	 IZxsW8+r25G0LjmGZFwl/VXDD8/Ir/OaPbmzxzqlxPiBNKSMplJwPGw7CUO3fTZrbELrG
	 54oGfXsL/ggpx60Zj4kTbEen5mPyoLjLkXmpZPk8UNy8QNqcm8y1odCBYCSXE9ZLZL2lI
	 +AT4Nd9mXXy0mwE7/fossh6cqBrf7yiH3FX0RRJmm/GfHLtAO9T6oBrex5AIjehgi4eP3
	 k01Exo/4JeVhT5y1lTJ0cHo0GqLJaUBfg/gJTPbcEpFJGJiHiy0rCPmOXFtbb43WYVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cestc.cn;
	spf=pass smtp.mailfrom=cestc.cn;
	arc=none smtp.remote-ip=1.203.97.240
Received: from smtp.cecloud.com (smtp-pop-umt-2.cecloud.com [1.203.97.240])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58A31606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cestc.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cestc.cn
Received: from localhost (localhost [127.0.0.1])
	by smtp.cecloud.com (Postfix) with ESMTP id DABC7900117;
	Tue,  8 Dec 2026 15:07:08 +0800 (CST)
X-MAIL-GRAY:0
X-MAIL-DELIVERY:1
X-SKE-CHECKED:1
X-ABS-CHECKED:1
X-ANTISPAM-LEVEL:2
Received: from desktop-eliebag (unknown [39.156.73.11])
	by smtp.cecloud.com (postfix) whith ESMTP id P849909T281470505251184S1796713627998306_;
	Tue, 08 Dec 2026 15:07:08 +0800 (CST)
X-IP-DOMAINF:1
X-RL-SENDER:pengli01@cestc.cn
X-SENDER:pengli01@cestc.cn
X-LOGIN-NAME:pengli01@cestc.cn
X-FST-TO:johannes@sipsolutions.net
X-RCPT-COUNT:2
X-LOCAL-RCPT-COUNT:0
X-MUTI-DOMAIN-COUNT:0
X-SENDER-IP:39.156.73.11
X-ATTACHMENT-NUM:0
X-UNIQUE-TAG:<8f87222683278ac78cf6cf173fd84518>
X-System-Flag:0
Date: Tue, 8 Dec 2026 15:07:07 +0800
From: "Li Peng" <pengli01@cestc.cn>
To: johannes <johannes@sipsolutions.net>
Cc: linux-wireless <linux-wireless@vger.kernel.org>
Subject: [PATCH] wifi: mac80211_hwsim: nan: Drop unneeded semicolon
X-Priority: 3
X-GUID: 06FF7E8A-9D58-425A-AD91-C779DB9303C6
X-Has-Attach: no
X-Mailer: Foxmail 7.2.25.600[cn]
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <202612081507072766633@cestc.cn>
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: base64

RHJvcCB1bm5lZWRlZCBzZW1pY29sb24uCgpTaWduZWQtb2ZmLWJ5OiBMaSBQZW5nIDxwZW5nbGkw
MUBjZXN0Yy5jbj4KLS0tCiBkcml2ZXJzL25ldC93aXJlbGVzcy92aXJ0dWFsL21hYzgwMjExX2h3
c2ltX25hbi5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0
aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvdmlydHVhbC9tYWM4MDIx
MV9od3NpbV9uYW4uYyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3ZpcnR1YWwvbWFjODAyMTFfaHdz
aW1fbmFuLmMKaW5kZXggNmY5MDg1NjA5OWU4Li4yMTMzMDg1MDc1NGQgMTAwNjQ0Ci0tLSBhL2Ry
aXZlcnMvbmV0L3dpcmVsZXNzL3ZpcnR1YWwvbWFjODAyMTFfaHdzaW1fbmFuLmMKKysrIGIvZHJp
dmVycy9uZXQvd2lyZWxlc3MvdmlydHVhbC9tYWM4MDIxMV9od3NpbV9uYW4uYwpAQCAtMjc4LDcg
KzI3OCw3IEBAIHZvaWQgbWFjODAyMTFfaHdzaW1fbmFuX3J4KHN0cnVjdCBpZWVlODAyMTFfaHcg
Kmh3LAogCiAgICAgICAgLyogQW5kIGRlYWwgd2l0aCB0aGUgbGFjayBvZiBtYWMgdGltZSBzdGFt
cCAqLwogICAgICAgIGlmICgocnhfc3RhdHVzLmZsYWcgJiBSWF9GTEFHX01BQ1RJTUUpICE9IFJY
X0ZMQUdfTUFDVElNRV9TVEFSVCkgewotICAgICAgICAgICAgICAgdTY0IHRzZiA9IG1hYzgwMjEx
X2h3c2ltX2dldF90c2YoaHcsIGRhdGEtPm5hbi5kZXZpY2VfdmlmKTs7CisgICAgICAgICAgICAg
ICB1NjQgdHNmID0gbWFjODAyMTFfaHdzaW1fZ2V0X3RzZihodywgZGF0YS0+bmFuLmRldmljZV92
aWYpOwogCiAgICAgICAgICAgICAgICAvKiBJbiB0aGF0IGNhc2UgdGhlcmUgc2hvdWxkIGJlIG5v
IHRpbWVzdGFtcCAqLwogICAgICAgICAgICAgICAgV0FSTl9PTl9PTkNFKHJ4X3N0YXR1cy5mbGFn
ICYgUlhfRkxBR19NQUNUSU1FKTsKLS0gCjIuNTMuMAoK



