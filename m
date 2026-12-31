Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.112.30.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723014;
	b=GsgNzngjTLBITGPp2tTEwfVOaqKcWwnAjad0zp6/itht8EiAKhrw8U4ov1oiMU1gnrdD
	 Ww6EuNPuXOULkshvXPya1QFSR9u+EgQiaYVX69QNA3xDipKvUR1BxOv7gjD2recr5D2an
	 SgOs/2GHqXdW9Vf1lTbrzDFMifoaRz1zefAAqiXLXAC13cfPceBUmxzfHyL1o2egewhY6
	 onTdqhu7HAZzrJ+f6ROCC8rNRdwL/B+R72X11cOSv7VvCL/fwN3B0ZZKu0qI45EnKVpnR
	 UHObSY9EU1SULQXT+nCRnaPnpDhB3qwo9zph1yEsQzDX+b6JD0ESKax0QXNQeBj1Z3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723014;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E9Ql824/O6veuXRBHC/8jUNdTcA+2UikhWHfIYSAq20=;
	b=xubK/cIVTbxzRUM4NjzsbvjXutfUdvC5oxPYl3ByAeYzOCz0bTwJ4RtGjNFmq0Lrgg0d
	 ISDEiGHvbJWaGQOq1stgzE7/fE9lC+c4FU64dMFXzLshNPGzz1o4sk2+vjHBRVy5aAgaJ
	 TkF+tJL8dTm+cCZjXwT7ComuxDqda151TvB4plgVyvkz2md40gPjona2mzRVHYD5baWrk
	 9VaLBdJohjzls5SwktkEje6V9kczpTfqpx6gKs5UUbE5PJWAH5jE92NWCPhQXyzhbPo8y
	 GSiRlykj7ahXEz1EMCl2wozbYYHF+trwMBMYSobW73xHNqaMJi+XXh3f2keHxg00ugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=wens.tw;
	arc=none smtp.remote-ip=140.112.30.76
Received: from wens.tw (mirror2.csie.ntu.edu.tw [140.112.30.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1831606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 13:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1831606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wens.tw
Received: by wens.tw (Postfix, from userid 1000)
	id 373B05FF99; Thu, 31 Dec 2026 21:16:45 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org
Cc: Chen-Yu Tsai <wens@kernel.org>,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wireless-regdb: Add support for sha256sum
Date: Thu, 31 Dec 2026 21:16:43 +0800
Message-ID: <20261231131644.579607-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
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

It is recommended to migrate away from SHA-1 to SHA-2 or SHA-3.

Add support for sha256sum now so we have a migration path for users.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 Makefile | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/Makefile b/Makefile
index 42ca1e7..f49a5e1 100644
--- a/Makefile
+++ b/Makefile
@@ -7,6 +7,7 @@ FIRMWARE_PATH ?= /lib/firmware
 MANDIR ?= $(PREFIX)/share/man/
 
 SHA1SUM ?= /usr/bin/sha1sum
+SHA256SUM ?= /usr/bin/sha256sum
 LSB_RELEASE ?= /usr/bin/lsb_release
 WHOAMI ?= /usr/bin/whoami
 
@@ -36,14 +37,14 @@ REGDB_PUBCERT ?= $(REGDB_AUTHOR).x509.pem
 
 REGDB_UPSTREAM_PUBKEY ?= wens.key.pub.pem
 
-REGDB_CHANGED = $(shell $(SHA1SUM) -c --status sha1sum.txt >/dev/null 2>&1; \
+REGDB_CHANGED = $(shell $(SHA256SUM) -c --status sha256sum.txt >/dev/null 2>&1; \
         if [ $$? -ne 0 ]; then \
                 echo maintainer-clean $(REGDB_PUBKEY) $(REGDB_PUBCERT); \
         fi)
 
 .PHONY: all clean mrproper install maintainer-clean install-distro-key
 
-all: $(REGDB_CHANGED) regulatory.bin sha1sum.txt regulatory.db.p7s
+all: $(REGDB_CHANGED) regulatory.bin sha1sum.txt sha256sum.txt regulatory.db.p7s
 
 clean:
 	@rm -f *.pyc *.gz
@@ -73,7 +74,10 @@ regulatory.db.p7s: regulatory.db $(REGDB_PRIVKEY) $(REGDB_PUBCERT)
 		-outform DER -out $@
 
 sha1sum.txt: db.txt
-	sha1sum $< > $@
+	$(SHA1SUM) $< > $@
+
+sha256sum.txt: db.txt
+	$(SHA256SUM) $< > $@
 
 $(REGDB_PUBKEY): $(REGDB_PRIVKEY)
 	@echo "Generating public key for $(REGDB_AUTHOR)..."
-- 
2.53.0

