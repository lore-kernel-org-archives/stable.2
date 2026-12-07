Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648012;
	b=lG+SzI2oxLS+ZMkJhmEWHxBFwPL2XrjhtqyfAMPL/McRbSQ8gCzuisCvWycjOY9MtVHL
	 KAY3zGohnBrBS6mMnBPIE31Wxy5WS11HqXL/4VsTcmhSWJkRmx+3P5A6nBqvuXIE+i3j8
	 lE73lYmaTPhIBeT+v/t6qgMVw3jsI3LTEY/oYty/UMvcQxxqYZNI8uS3kQImRIcCWXBpM
	 ui8uQmu9yKIwmZ2syJYqQXYdeLGysx6o5BDdJgV5uKqLvi/vuj4AIAXh89Ds2YzdaV/v6
	 brBuSnIz6IQEC3p4iD+xhsYuZsLAE243LmSw6vKziGS2/NhUE2lJ7ulcP+pMvS7sQJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648012;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=HdmAv8Iem/urLfOMZty0vub2X+nojN+r8YuXxsJcaRA=;
	b=N0bX91bfz1W0EzZznwnFEa5e7JHsWdsOJO1U/7HWlOWO7mWNme3cYTCerClfQMUM6bXI
	 dvwha4Ka62oSfnvB5C7kZihPkhKPVAy97BcQoXKpHzwy3uEgoQtZwDJLKg0bDydcZhHmE
	 0ypl0RDVOowuakbdSZLCYkCQaufMj9PlDYSwQ05DwmwY9jftB9/I4w5nDSd30pU8eBevF
	 kpSmPW1ceTU2iGgRS9Prnm5kP32KDWpr0WeLbBTXdk36dcOFm6mYf8+YW/jwHsZOGcJ1b
	 vHZ9gt+ZH1F6U7H9vcjCK/thBiiEGfOG0oVINymd21VVWeWXIQcYSmyBHtreJpVuTwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BLPUtEAa;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B96606A31D;
	Mon,  7 Dec 2026 12:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BLPUtEAa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796648012; x=1828184012;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=BANnWBPE/4icurdU7C4hFNtiFoG4fBU+gkyf9+rMDFs=;
  b=BLPUtEAaBYUEUtPuXfB/vKZxGTJjcnlyXvN9wT/dc9j1fhsQ350ZYC6J
   S2BSmp6onlwmP5ooqcdM5V8rMwhvvMDtz6vXrcDzN6+vHcV7G04U7u5EW
   hFcgCGzX1u9eiF5CToVVMoNXrPsMWJ0c6Ch1NtmErupBOnEgds5ebGcVH
   TsMdkX4NvCZT8c3cWVNo3+euxkcxql8bi60SRovO0nNWt3b7bV4cGvFqG
   2d9dog5nKzRjl4F+d2O7jyc831N5ocYjkvsNC+qv4tglNeqmXHWpBhK7/
   xMh1941i3xqQgcHWCqqZeBBRwwweCNc/iRgfiJimOX0qA5LQwFFfbCuB/
   A==;
X-CSE-ConnectionGUID: GWY8d/N+TpaXsygLUwrU9g==
X-CSE-MsgGUID: 93LEExFaSOOS+x7WMvS8Zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="179980"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="179980"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:53:31 -0800
X-CSE-ConnectionGUID: mr1inV/bRxOaq/VbikisBQ==
X-CSE-MsgGUID: Bn9OZXeLTGq4x9TJTkqLCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15220313"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:53:30 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Mon, 07 Dec 2026 14:53:08 +0200
Subject: [PATCH char-misc] mei: csc: avoid double disable on error
 promotion
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-csc_err_fix_double_disable-v1-1-5a7bca6694be@intel.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MUQqDMBCE4avIPjegQQz2KlKCSabtQquyiyKId
 3fbp+GH4TtIIQyle3WQYGPlebJobhXl9zi94LhYk6991/g6uKw5QiQ+eY9lXtMHsbCOtg5IIfS
 t77uUyIBFYK8/Pvw0cV/WTI/zvACh68V4dwAAAA==
X-Change-ID: 20261207-csc_err_fix_double_disable-eeb7794296bb
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Menachem Adin <menachem.adin@intel.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Zekai Zhao <zekai.zhao@intel.com>, 
 Alexander Usyskin <alexander.usyskin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796648009; l=1497;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=BANnWBPE/4icurdU7C4hFNtiFoG4fBU+gkyf9+rMDFs=;
 b=kEwxJ8emYqj5LY9UMfDfajHQ2kzvXxAvfmUkZUqA2wGZktJwsQNmF492A0MdIAKSyGpDQ6TGn
 fDv/3wd+YxtACMjXQC4Nathl3Hv/H7Kc/jnuGkvwSPL3XO0Rn687QW2
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

PCI error can be promoted to pci_channel_io_perm_failure on recovery
failure.
In this case pci_error_detected() callback called twice.

Second call to mei_csc_pci_error_detected() callback causes double
execution of pci_disable_device().
This leads to permanently disabled device and warning like:
[  555.125855] mei_csc 0000:9b:00.0: disabling already-disabled device

Fix this by disabling device in PCI error flow only when it is not
already disabled.

Cc: stable@vger.kernel.org
Fixes: ff7472afb37d ("mei: csc: add pci error handling")
Reported-by: Zekai Zhao <zekai.zhao@intel.com>
Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
 drivers/misc/mei/pci-csc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/misc/mei/pci-csc.c b/drivers/misc/mei/pci-csc.c
index fc09cfb5cdc7..fb3664df93e8 100644
--- a/drivers/misc/mei/pci-csc.c
+++ b/drivers/misc/mei/pci-csc.c
@@ -282,7 +282,9 @@ static pci_ers_result_t mei_csc_pci_error_detected(struct pci_dev *pdev, pci_cha
 
 	mei_synchronize_irq(mdev);
 	mei_stop_fast(mdev);
-	pci_disable_device(pdev);
+	/* Avoid double disable if upgraded to permanent failure */
+	if (pci_is_enabled(pdev))
+		pci_disable_device(pdev);
 
 	switch (state) {
 	case pci_channel_io_normal:

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261207-csc_err_fix_double_disable-eeb7794296bb

Best regards,
-- 
Alexander Usyskin <alexander.usyskin@intel.com>

