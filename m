Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039482;
	b=kFEA3SE5XtYWTmkbIIq3gO2eB7ULMth9lDiCKvmWpwZ83nMIlsDjLvbdSCD9DOqygiGS
	 hsaIaevqpdl6+dW5keT7JjL+lxazvLmiUkx7BpJos8AG1ij1ysvxGXlbPO7UphG7GO+qj
	 9y7/KpoewP+eqGpfjWPdh4m3cqC4U4U45YA+J3mxPdCrKVnAs9l7GlFfVPJQpQzJwCusc
	 8eMzaErQnRbQPI6kH6WfDq4/HEgbtV8rRToH1MIR/YvZGjLlficKkdxsScLrWvjrO+hRK
	 WpwfpvzMZ867uCWNM3bQm0kkuc2Aqy6GAX5VcfgSOZ3RmI+wuAoFCRpAgLk7oe9OF0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039482;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vE5XZKpk1dzy10cDMxBiJVCwDCRuF6hYk/TR07pykzQ=;
	b=akDLQOT2lMaLI8Irn8E4wXbuxYiJeIp8hnTsuZU+SUyKo/633Ph/DR/o9KXc8CCo7cjW
	 DTuKBbe1t9n0FathIys+/ikOk7E08su1ftmUkGodWLMLpDKcWroRy+uIDRew78Oqd0qZI
	 gpQ6+7Eo3cG2n5kZAgrpq6RZNtSuvqiACY8iaxw6mSvK/Fq7NB7ftXQmMgKGp+A1qrhLC
	 qUImyyX/lZn+CLlT1ns9biKM5Fmnu74RQekJAYYxN2JIH6ElDNjNnRmQ798n48zLf6Ecw
	 Lnfhe17uNhD8naiZVWjBT1Q63Pgtveq9rWCis9woskwocUuvGKrXLIyx4c2vg+uTdBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OLcPvAjp;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CA1606A31F;
	Wed, 23 Dec 2026 15:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OLcPvAjp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798039481; x=1829575481;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=lwp/PXntDFZpMDUdwcHO+LAxGL1KVb8N7DaXZiBcqLo=;
  b=OLcPvAjpltxkmuRCdZz84xdMYCAmBG6Pf8yt5YLFe7Z3T2IOHaZAXz5I
   saPunGoy6UXzDBDYI5ujnTxAFZme2eIitBE66sicCfHaL0/KBDvzUMztr
   +T+ne6t8choOqLCw9nkTCRcgr664gYfWk3Pp0cCihxcM8ligqvmHB6+lZ
   qDC/PXkp/Zu6Ljt3/UclpHLa1RgpPE8yqJhWjvOem3BnOldBiM0/X1x7r
   rnHLw5nbvqx6Is5Wq7fAkAkdNaBKwaOvs0iZK3rVOVe8tv47673JfNZjI
   QsyUSutHFzt2w3r29rj2/5OduYKheUz8NKHfGhyDpep3BO3upXw4Xrgu7
   w==;
X-CSE-ConnectionGUID: puaQoNCsQVOWahHMpDEQLw==
X-CSE-MsgGUID: KSsPdD1fSPmLQzWoVm6oZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="242763"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="242763"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:24:41 -0800
X-CSE-ConnectionGUID: AhaSZ2DJS7W9URjfzqukyw==
X-CSE-MsgGUID: nP1DUUPuTyGydSmW+lwEJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19199465"
Received: from black.igk.intel.com ([10.91.253.5])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:24:39 -0800
From: Pawel Chmielewski <pawel.chmielewski@intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH] intel_th: pci: Add Wildcat Lake support
Date: Wed, 23 Dec 2026 16:24:05 +0100
Message-ID: <20261223152405.3489998-1-pawel.chmielewski@intel.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add support for the Trace Hub in Wildcat Lake.

Signed-off-by: Pawel Chmielewski <pawel.chmielewski@intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/hwtracing/intel_th/pci.c     | 1 +
 drivers/hwtracing/intel_th/pci_ids.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/hwtracing/intel_th/pci.c b/drivers/hwtracing/intel_th/pci.c
index 6cd5ac3c6430..59c2e0d42958 100644
--- a/drivers/hwtracing/intel_th/pci.c
+++ b/drivers/hwtracing/intel_th/pci.c
@@ -190,6 +190,7 @@ static const struct pci_device_id intel_th_pci_id_table[] = {
 	{ PCI_DEVICE_DATA(INTEL, NPK_NVL_S,	&intel_th_2x) },   /* Nova Lake-S */
 	{ PCI_DEVICE_DATA(INTEL, NPK_PTL_H,	&intel_th_2x) },   /* Panther Lake-H */
 	{ PCI_DEVICE_DATA(INTEL, NPK_PTL_PU,	&intel_th_2x) },   /* Panther Lake-P/U */
+	{ PCI_DEVICE_DATA(INTEL, NPK_WCL_PU,	&intel_th_2x) },   /* Wildcat Lake-P/U */
 	{ }
 };
 
diff --git a/drivers/hwtracing/intel_th/pci_ids.h b/drivers/hwtracing/intel_th/pci_ids.h
index 4a0c53beac22..19369a0eab73 100644
--- a/drivers/hwtracing/intel_th/pci_ids.h
+++ b/drivers/hwtracing/intel_th/pci_ids.h
@@ -56,5 +56,6 @@
 #define PCI_DEVICE_ID_INTEL_NPK_NVL_S	0xd424
 #define PCI_DEVICE_ID_INTEL_NPK_PTL_H	0xe324
 #define PCI_DEVICE_ID_INTEL_NPK_PTL_PU	0xe424
+#define PCI_DEVICE_ID_INTEL_NPK_WCL_PU	0x4d24
 
 #endif /* __INTEL_TH_PCI_IDS_H__ */
-- 
2.50.1

