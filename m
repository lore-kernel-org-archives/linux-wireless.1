Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953797;
	b=sGbtGJjEv8fPpg3d3EFRa6qVlYcMCSBdP3AxKcTgdunZmVlxxbIpJmBy0HF+VcsKmItx
	 0tDhbhg0a2FijkJMeEHwg4BQ/ZWOr49ptaZj75Uo6g2+rNzdPamGiG8ioJZ5SwkqQVHyS
	 o39od6avopMQWxU9T56RwqeqronxHMWdfTEPqYDw2b4XW+2xO56/Wf3paABGDyR0h4M87
	 7gOpJHIDcYMstXvkQTxxa5h8FK2nsxmKBO2MhqjT7o+xvzZolGpOmamWmgSDfEVdcrqxN
	 E35Ovuh36rreVp9jsOMVjwNDHL50htg1xZggr3FP64XXrrOk9EfrGnZ0gGdjK1xrAeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vu9XKqDp0LP6uGK5xUuP361pu1vusz2m9ncOjKVpz3M=;
	b=guvfJjWpi4ssHqR+wfvkCB64bwXHKgAIvoXQP2y4BqQroo1wx8jly7S5ZCBGx74GNROJ
	 8cUvgYgiGHQTBSMS+VqnwaHprnlEnba3hZ/QsW6woHz6PBSRJK8k6pP5tmUHdqqKbO9qa
	 o8dZojDziHc4ewMozA6AuUDfKAVjXI0TNDvT+tzO+ZmQaJaOEWwBf75ytaRFlNz+UtAN0
	 jdcFI5CAo7BwYS504hchfmFlLL4Nj8YdVLYufdHbmNTDTD2wTGDXTHMeJ1cYsB6B98nd/
	 TpPZizE8tG7SltbUCq9+7U83NnTHwCsbqwO7vexUgTa5hTb7tNxxMa7xnmAMCpiwsMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGMOIpfS;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2F9606A325
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2F9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGMOIpfS
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so292725eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953796; x=1797558596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu9XKqDp0LP6uGK5xUuP361pu1vusz2m9ncOjKVpz3M=;
        b=VGMOIpfSI6rMIlm8glV37a/+YYlTm0YTA1HxnDGe8J+vVZTbV+knxyUEn6/xFZXlZy
         DBbGdS+XMxDx0zFuyzlAM36bB9l6kRxV3ZPIrhxHrXfVxavwOe9d4drgLxXvtS2uY2iM
         VMgJMatZlr6O3Ok4Nkg5rBRxcRyIjnHjwbSbDiucXOB005EKz6hz6cbdSXlzwa3xkf0Q
         W7vyW/ejuh268xW5SZiuwzbIOggNdatvZ7Ji/qvJp2dQfFBVD1PqWypUHBCuw8prunnx
         6O++PUd6iBmAuQkM+b0riKSI66pn+9odLT5oFj2SZltFVB2B5xvlNWECa34rt87jyBUH
         g05w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953796; x=1797558596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu9XKqDp0LP6uGK5xUuP361pu1vusz2m9ncOjKVpz3M=;
        b=zFgfAKHbGTyGa83qti0vF9Vh4DpT5Kha493VMXF1kTbCwBYcwrITZoHBurxfP5iVJg
         FOnIqGqKFezH/8aersbJOnXb185z5raUtWE6y/OWr86hJIKexlOIRJWMZzETNO7nwP+/
         mI/Eryjw1ziYNgjCEUOoNUDO4bPCLwGNTgG4TW6nFzES7QW2HhLXXhISllUWCxVO1AJC
         DfHFRU+V5c5m60h2elUq1nkJ3VIcq6NTR1TwUZARjgxvlHpGqj6pWG1k1ni5IYRXi0u7
         1ATz1fUXkw9pBuYGPz7Tf3UleYbVJV/LsUOhs6+BvuHa6nrqIxIxye9PsOz4X5M4xv45
         HB4Q==
X-Forwarded-Encrypted: i=1; AL+hErFko1r6Ln3gJDrh8UtMKtJGSieIc6E2Y+9SJfsUGWyeUr8QmcUX7MqjdoQt0O+YXwA/wCnOCGZ1wiz0ecwEIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEt4P5P7ypcxCCOueSXnuoC02L8Tla/KI7XfKRsth2+rOwESAL
	i6IzmW3e5uuTlZ4/cjF1Ku38SRx0mI+4wNx7J18Q017ChwWNtsvPGhiq
X-Gm-Gg: AZFdTZfmUj0U1AEFIErP7x6E4/+NQqt7wcLcnBExP0KZYLtN7niEqZMo0gAXowMJeeM
	A+Z9W9dq/f/d9L8lJ7VsQ7w4PvQr2VvHv2A/v3oBWfusOBUni1+mjn9ZrEZDIyY74mymP/k+hpm
	DNUn0WqUDgUVSILcAvwtOMH8q5Ar5OFIwpPBuHPIcKuaL+7htDH/iGZsNRbeKSYVLK3tVqpFeTW
	S3UQuZy2m2aJ9YL3qAhMY9q8/glJtD4YpqOU8PvNbNtoybGr5RHTpqVZqojh4d8Y2Iipm3sJDDF
	F5toxEN8IdQcNBp6kqxt6piuq62jqr/b8YcxkzRRqCZvoVIKk1GySXJqhl27qd+xdv2MhEyM16d
	GNAdlyyQv0+9xCFrqW8zYbsd8TD1W7shzBlmnC+xhKhj2DcE4pkz6vtDzu4+GFXrZvVfAYtpc0L
	juE5hcDCJ8hqe8gOzCKf8TBlhX+CTHKAMzb7OW+MLUWnW++v8wbtYSIa3fCsiaXJwVOlW8bMvgn
	LeYadR5TiZAThUS9MgCn3ZFWmNruzOUcoEkkatBVyd35hYChKCC+YLBG8YxZFdMSQerD9BLMYxM
	JC5A6JeOM7EJoov4Oim1ZmR4K+YZPpYJsbOc
X-Received: by 2002:a05:693c:2d81:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-389e34ddb72mr986310eec.3.1796953795593;
        Thu, 10 Dec 2026 17:49:55 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm808354eec.2.2026.12.10.17.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:55 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 1/2] wifi: mt76: mt7996: synchronize HIF2 index and list removal
Date: Thu, 10 Dec 2026 17:49:46 -0800
Message-ID: <20261211014947.2958579-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014947.2958579-1-yyh94306@gmail.com>
References: <20261211014947.2958579-1-yyh94306@gmail.com>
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

hif_idx is incremented without holding hif_lock (and read back unsafely
afterward) and mt7996_hif_remove() calls list_del(&hif->list) without
holding hif_lock, racing against concurrent HIF2 probes and
mt7996_pci_get_hif2() lookups.

Protect hif_idx allocation (capturing the local idx) and list removal
with hif_lock.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/pci.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
index a7c23b33..70343f5a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
@@ -64,8 +64,11 @@ static void mt7996_put_hif2(struct mt7996_hif *hif)
 static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
 {
 	struct pci_dev *tmp_pdev;
+	u32 idx;
 
-	hif_idx++;
+	spin_lock_bh(&hif_lock);
+	idx = ++hif_idx;
+	spin_unlock_bh(&hif_lock);
 
 	tmp_pdev = pci_get_device(PCI_VENDOR_ID_MEDIATEK, MT7996_DEVICE_ID_2, NULL);
 	if (!tmp_pdev)
@@ -76,10 +79,10 @@ static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
 		return NULL;
 	pci_dev_put(tmp_pdev);
 
-	writel(hif_idx | MT_PCIE_RECOG_ID_SEM,
+	writel(idx | MT_PCIE_RECOG_ID_SEM,
 	       pcim_iomap_table(pdev)[0] + MT_PCIE_RECOG_ID);
 
-	return mt7996_pci_get_hif2(hif_idx);
+	return mt7996_pci_get_hif2(idx);
 }
 
 static int mt7996_pci_hif2_probe(struct pci_dev *pdev)
@@ -233,7 +236,9 @@ static void mt7996_hif_remove(struct pci_dev *pdev)
 {
 	struct mt7996_hif *hif = pci_get_drvdata(pdev);
 
+	spin_lock_bh(&hif_lock);
 	list_del(&hif->list);
+	spin_unlock_bh(&hif_lock);
 }
 
 static void mt7996_pci_remove(struct pci_dev *pdev)
-- 
2.43.0

