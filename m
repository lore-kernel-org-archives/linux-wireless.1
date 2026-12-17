Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540698;
	b=D4c2QWp2JwKDTPWAw9i8kYn0s7SERr4sN3mBKY8mwysoGqxbwGTFgWMMassvSEvn+1mY
	 wOykfgewLVF4RGJSYGRABbH3imqYcljhgVZsGcGnvdSNajredPO+YpbXb4TfkHaSq+0hE
	 CYiHq5yaVoMvXzq8Kyi8j/RxU4YKnSm/MwQpu2QqRBiNKbO7eHyEr/MoAZQ9456udUxjE
	 BsZFc4LSwolXl34k1lGWUfkKFRsNy8mvnlk1eOa3SvMNXXZRJNREWpt4p8ai6Op+R5ENv
	 mzBiDYi14yRe1IwY2QfBscpyIKsS/y3RCsfSZjiaGrf++Pjv5HMhamBp5fPVt4IWmnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540698;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=2Yuymz8l6aXGTJxCQPSZ88O9EyDoT2eQTe/b1ua9FPM=;
	b=MStwWM1KkjVaxCkxQRtuLmdRuDY+5Osv6VeB+NQ2lhQp1D9bal7ENnN2yTllrOIwOwFS
	 ZvsoqdO4mD9eVGw6xQ8Jk9F9lp006WkTd0QLTPydOePdeE0F+BeRs24tP+G9QFfTthqFI
	 BvGSfmGlCqJJ1Ujs8pdyGhsjrqaG4MA9TzbMG2yapc9HgHp1h2+K0PZ1hDcUdRU0MUkFb
	 GjoDn+KYbYvVVHx4jcJqHiD0IK+lJnfdQqyVMOL6XXXlnrXjWL2ih/TQAYzhWVuc0wbEF
	 pMX+VSmS7otluVT1RMBVo/zZVZcVeUrjws5Go4bPur6xMtm0NetAeLX5diVEDKzSfoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h4+N7dHr;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA0B606A329
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA0B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h4+N7dHr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540698; x=1829076698;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uGMcauZH2+J0veUX3/1vOcPgw4wFNu9Ie391BCfTjj8=;
  b=h4+N7dHreVOYiAvbxK6MXwOWwdCtEDWAbSrDpcFwbpByeLfUrcOk68Qf
   saisZr034hBZluQe3mmz5rue0sfUKJ9MBgQJ7e8Vmtfmk7NT1qRdiApgF
   ASw4usY3+micgJYP9SjRfhJjXl15jwPOswQGtLd3uD4uSTJJqYTCF11A5
   I+ljG6X6SaLcH3Xb3HsuQrdbeFDAC0ZsS94DNK9Y6ajQCE6I86brElCT6
   j7bdUoH/Uk5jxoDfCoT0MzmD13g9TZqI+8I6cpJqcPhgwpw42hur5pXMU
   F0kq7SlnpPffCKDZnY15/m6KpkCaLIyZfnq7lI99ni1XOebfENyj86AAH
   A==;
X-CSE-ConnectionGUID: Gyv6oL+YR/6I81LY02E4hg==
X-CSE-MsgGUID: oYBiWrQURoWwVVdtwveexA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813893"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813893"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:38 -0800
X-CSE-ConnectionGUID: DIzA4WsuQM6F/DyZg2XhTw==
X-CSE-MsgGUID: kaoQ424MTOeAnlkHGtpIzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305952"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:36 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 13/14] wifi: iwlwifi: pcie: cancel the RX allocator before freeing RBs
Date: Thu, 17 Dec 2026 22:53:05 +0200
Message-Id: <20261217225050.44fd6a0b70f7.I9104902fc1846bfa0f1f40512c115b93cc24b955@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
References: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Israel (74) Limited
Content-Transfer-Encoding: 8bit

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

When the op mode enters, all RBs are freed so the pool can be resized,
but the RX allocator work may still be pending or running from RX
processing done before the device was stopped. Nothing on the stop or
op mode leave paths cancels it.

The allocator fills pool entries without a lock, so the pool must not
be freed while the allocator work may still run.

Cancel the allocator work in iwl_pcie_free_rbs_pool() itself, so every
caller drains it before the pool is freed.

Fixes: 6ac5720086c8 ("iwlwifi: pcie: free RBs during configure")
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/pcie/rx.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/rx.c b/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
index 30371f35e709..148b4ff0b023 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
@@ -495,6 +495,8 @@ void iwl_pcie_free_rbs_pool(struct iwl_trans *trans)
 	if (!trans_pcie->rx_pool)
 		return;
 
+	cancel_work_sync(&trans_pcie->rba.rx_alloc);
+
 	for (i = 0; i < RX_POOL_SIZE(trans_pcie->num_rx_bufs); i++) {
 		if (!trans_pcie->rx_pool[i].page)
 			continue;
@@ -1212,7 +1214,6 @@ void iwl_pcie_rx_free(struct iwl_trans *trans)
 {
 	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
 	size_t rb_stts_size = iwl_pcie_rb_stts_size(trans);
-	struct iwl_rb_allocator *rba = &trans_pcie->rba;
 	int i;
 
 	/*
@@ -1224,8 +1225,6 @@ void iwl_pcie_rx_free(struct iwl_trans *trans)
 		return;
 	}
 
-	cancel_work_sync(&rba->rx_alloc);
-
 	iwl_pcie_free_rbs_pool(trans);
 
 	if (trans_pcie->base_rb_stts) {
-- 
2.34.1

