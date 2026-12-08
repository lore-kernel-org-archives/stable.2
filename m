Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726138;
	b=ZLatRejtAevXF4fqfGfGqwagaqPs1qiUzlIiBYsepcOBcXscUAjiFaPkQ01a6NuWFkHX
	 66n+CGxONANa8HiDOrKOfvDdA1XFIxaQPlG5jokue8LEiXIFylbgm0dqZiuef/uctEwU/
	 l2rQUy1m4I8M/qK/KRe2b9UxcNxazNBcyffZZc/jqyIFjhQkePEtXhy9739GktcobytVV
	 IsdJlzCxGdnFQwVysHrctSzUFetA19FMZJpeUVE5yoirdk5KT+OXrbx0OkCVaUQCmOIBV
	 Dkj1E0cdkoyBxCx3Np7pl+X/pPUY6LwPXT18cb59dg9i/gbuSG/48yRBQ7EjeMl+bRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=y0nbPS5SvQs9Rcx5FDd/hEucTYuErAY6MDHmRMR2cBE=;
	b=5puBlDCcOf+2iuyDUHhRsVvZTJC3FiEA4FtXAsmb7s9E97P2JRjrLrILnXRo89j6Sxb2
	 /n52b8U3iE6Ne41UJAGmQXiSFMiuSPJ8mR5si333u1mhz8J7BVaVO0801Jzpben1wSsVf
	 4V7sUL7REHvgYsDLcR6Ujj8/bHQ+k6RGeCvWdQJ6z6vv1VRAZq73bKKWFulFiN/QdVqz8
	 q4+bV4bDVj7rJQR7TxKMRV70TWbvygdhCmB/JE3PYIvpLPUbfLcOwmyyt2ihkrZeofr/5
	 IuekhQsBdDQJpuvlt3NzYi1bHQuyt7oyzMLDBdlbgIm2/6OKuhBTAnAvS1PD9C/M04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACWDlqf0;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5244E606A334
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5244E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACWDlqf0
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so3537560f8f.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 02:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726136; x=1797330936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y0nbPS5SvQs9Rcx5FDd/hEucTYuErAY6MDHmRMR2cBE=;
        b=ACWDlqf0sQGycTxEc2AOb+KkW83ja+VxbzMHUPfM73EfuwCp7ylSrfI+f1+eI4ZcOf
         ny+IAx5ThtiMahB/riwxiKG5m0KeTceFLFqQ0yBJqgxyu4vbF4Z5Q5/m9H1o3i0wEbAR
         eSZ4m3hCe5bqMtq4ZkO+m9Tu0AxkovAhyQRqdcrShknJRVg07fTVOeSldPMPOLkIWXrL
         2JfCUXpVzXiTS+Q2k+Wki3mLECVfnNjygLVi1TPqGSbuCLuXenGv4WwJG6y9yJONYRvL
         31T2g2NaMnNQkP/l4vhnNjhHKmfeFIONq8AatYTiewXmEWh/CCCs/vuiDLbN6ySpOEwZ
         62Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726136; x=1797330936;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0nbPS5SvQs9Rcx5FDd/hEucTYuErAY6MDHmRMR2cBE=;
        b=mrBjQM6r3V6nYngOFs7v2T1X1iXgznCE3um11ZO03pVzuNFYr16rCoX/lL9Bp923Cp
         q6KP7ldLQpCmqNjjpOS8pBReG5tJarGn9Q3kQQpKqwI/qGs2coeUnJmvDfODMJ1/rW4+
         D1XXYWWf9gY7RVcTGfFQJY2GU0fq1fsDgzykaCUOLWciXxLLBA6eLle1Tfh2vHKQkOGv
         nY13EYgd9uTKQq8nssA1RS79INmycAmuYiioG0u/sHJb2GmK+o/A4+s4nzRa1Q6cFvwv
         PlX5FKWTxJRl4t2+OFITy6EyshyIagZWOg7c9lW0c7iWuVYpdxH2uIrW1nDlIbVJSmE9
         WajA==
X-Gm-Message-State: AB4q+uGKOz6QkfO4e6Ij2xQOXM4avBTKs2JN1iBhMypd8EY5gy3Fne24
	mimW0KpcwuBZnBCrO9FH6VTAlrdodqMoE5t3IxOB2AtLWiHfOxsT+jDUK2Sh1/oxWmCHHQ==
X-Gm-Gg: AZFdTZczmSamKFe7YjHlf3UuSxKLgZ5bPWw6eIAoJhZFYjhhfxg4GzXdqRbWsdEkhki
	D7WA4SCmN0LMNJ3H1gq2snterQdoR0kNXlFSAXG0hfbEICakWk3/Y623F1iSQjQRAnjZ22xeYpg
	GJ2C05uRW4io4DUJ4FfoV7AeG5rzPCzYapMiH6wz/TK5Vpat8CEcxnKSbCjty5NHimlEI+nBKIv
	2iK2osJvbs74AmAy041xBtpORLMfFs7fC4e7mk0T+bWu0CHpai//qzD0kYi/bzrH0/SfGL82Jiw
	4frmYrvaQqgNJ/XAHkhi7BwcsE9izGKWyfAYXe4Ft3au8LcDWk7Lxlp3vK4JpeJ1ABPKTGxYDXK
	CS50wRtxZykzHCpPCEl3/aqijqOEwVf9LxtMOUWuC0zsz+iMbfCCkQTjX2bZcrNRM5hlevuPibP
	tdlRx6r8aJ1QfwM6Rc4k6Tih+NJN58Dhc+1S0M7FCgcjZPCe7m5QYcP4DquEG/ar8+DHk99lAG5
	029Nt3DZK8d4LOruMFvp7L60Fvu3W6aol3E5wDT/Dv0pKyoHL2xT1Rs1X314UGmbmQEr9Ag/7Y5
	EMZbOcWoKPBEFGHxjg1rs2ro
X-Received: by 2002:a5d:59c5:0:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4d1ead4ec03mr29285177f8f.42.1796726135641;
        Tue, 08 Dec 2026 02:35:35 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28994317f8f.28.2026.12.08.02.35.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:35:35 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 5.10.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 11:35:22 +0100
Message-ID: <20261208103526.781787-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

The 5.10.y backport of upstream 76b0d0baa9ae, commit 47b52b98edfe
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 5.10.y fw is a plain pointer, released only at out_release_fw, so
each write to update_fw with a too-small firmware file leaks the
struct firmware and its data buffer:

  __kmem_cache_alloc_node+0x367/0x5e0
  kmalloc_trace+0x36/0xa0
  _request_firmware+0x2ad/0xa90
  request_firmware+0x41/0x70
  elan_sysfs_update_fw.cold+0x35/0xbf8 [elan_i2c]
  dev_attr_store+0x42/0x90
  sysfs_kf_write+0x114/0x180
  kernfs_fop_write_iter+0x337/0x530
  vfs_write+0x54e/0xbe0
  ksys_write+0x116/0x270
  do_syscall_64+0x88/0x160
  entry_SYSCALL_64_after_hwframe+0x6e/0xd8

Go to out_release_fw, like the other error paths after
request_firmware().

Fixes: 47b52b98edfe ("Input: elan_i2c - validate firmware size before use")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Stable-only: mainline and 6.18.y+ use __free(firmware) and are not
affected. The same fix goes separately to each of 5.10.y, 5.15.y,
6.1.y, 6.6.y and 6.12.y.

Same code as 6.1.y, where it was reproduced with kmemleak (20 writes,
14 objects reported before; 170 writes, none after); the trace above
is from there. Not tested on this branch: the hunk and the out_release_fw
path are the same as on 6.1.y.

 drivers/input/mouse/elan_i2c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/elan_i2c_core.c b/drivers/input/mouse/elan_i2c_core.c
--- a/drivers/input/mouse/elan_i2c_core.c
+++ b/drivers/input/mouse/elan_i2c_core.c
@@ -627,7 +627,8 @@ static ssize_t elan_sysfs_update_fw(struct device *dev,
 
 	if (fw->size < data->fw_signature_address + sizeof(signature)) {
 		dev_err(dev, "firmware file too small\n");
-		return -EBADF;
+		error = -EBADF;
+		goto out_release_fw;
 	}
 
 	/* Firmware file must match signature data */
