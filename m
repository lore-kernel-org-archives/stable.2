Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880178;
	b=VvgrtT7CaLvd4zOaguORa12lie7d6rf9frEtwy44Yfv01O3XpMBGV3OVFFN80UQ6YD4C
	 tj6YDij2rCi+PR4+cJ1bhq6iq8E+bp4an4C8uhLyMrJDCpIa4PpY5RWg9JQeB0I+Rutu3
	 yjIVW/LlI4mzrQJj7PEBEYWdY4oNCoRajMIaME/yThazh8645K9g7l0A2pOiSE6ngoN3w
	 ssMBGFvGXF4GwEDCbF8dJOVlg0c1TA3wqoK4qBRtJU87WkxpTB4xPYVJT7J8+o4kgvnVk
	 j3NfiC0DhcOrpvU5OyUO4vmExy/RT/uxsOOwHNvzX5+M/zc/89KGyjHI1My2tuvKF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880178;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=45gOl+zbOvySIChk+uzCWpK4gyyZf99ZQae3hzE5bcc=;
	b=bcKVtwKzKrB7qH3dwdetTPm7fL14wCpgnkh1/5cZYtPLa46kG22naPhM1P2vrnWrc3lZ
	 dypokD/bbzBME/xKZy/lez5LXFhvr0Gh/PS0ilRv01TF91uVRD6H/pDdYSXy+i2Sxm87E
	 Okr07RxzGJKB0/dWZ+0dPaE1eg8ZPSU45ettN/4Egs2giUrrAoURg4JYDoi7B7KafaEnr
	 k/Zzl1GG16jAy/e71/Ovg3scTuBvsbrf5WTYtL1gr/H57HRvdm3m+7cXF52/jdPma2zGW
	 85HdTiNcoIn8WXVMO/uw3FKgZMvmVZCHv15joHR82KqAbR7x9q2aBFt8ZLXRJw1SnTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jQxIJblP;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558EC606A31F;
	Sat,  2 Jan 2027 08:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jQxIJblP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=45
	gOl+zbOvySIChk+uzCWpK4gyyZf99ZQae3hzE5bcc=; b=jQxIJblP89ap///acO
	iEPHUHzchvP6EXEuqnf/icOn2P5QQFAgVpEqV61+/qL3K6NEFTHs89A/3toCzUpe
	r4kDKGicOKYh8Wi9NVnfdbq+6rQ+z641zuK+ZL0mVfkvlOdGY3MX/GDt/6cikcd3
	RC5sM+1Vo1H4+3CM9AjAo9YaQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3d5OTuzhrPRiPUA--.50583S2;
	Sat, 02 Jan 2027 16:55:48 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	cesun102@amd.com,
	Hawking.Zhang@amd.com
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: fix err_addr leak in amdgpu_umc_handle_bad_pages()
Date: Sat,  2 Jan 2027 16:55:46 +0800
Message-ID: <20270102085546.3263481-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3d5OTuzhrPRiPUA--.50583S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrWfZrWktrWkGFW7CrWUCFg_yoW8Kw15pr
	WfJ39rtryUZr1xZryDAF1ruasFv39xZFy3Kr4UZ34a93W5Xr95Xw4jkw129F9FkrW8AwsI
	vrWDX398WF4q9w7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jUIDcUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RT8TWs4u5SijwAA3Z

amdgpu_umc_handle_bad_pages() allocates err_data->err_addr before
acquiring con->page_retirement_lock. When query_ras_error_address or
ecc_info_query_ras_error_address is non-NULL and
max_ras_err_cnt_per_query is non-zero, the branch inside the lock
overwrites err_data->err_addr with a fresh allocation without freeing
the first buffer, leaking one eeprom_table_record array per query.

Remove the redundant allocation before the lock. All callers
(amdgpu_umc_pasid_poison_handler() and amdgpu_ras_interrupt_umc_handler()
via amdgpu_umc_process_ras_data_cb() and amdgpu_umc_do_page_retirement())
initialize err_data with amdgpu_ras_error_data_init(), so
err_data->err_addr starts as NULL. None of the query_ras_error_count or
ecc_info_query_ras_error_count callbacks touch err_data->err_addr, so
the trailing kfree(err_data->err_addr) remains safe when neither
address-query branch runs.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: 33f0bfcf1683 ("drm/amdgpu: retire legacy PMFW bad page loading in page")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
index 31267be2bc7e..1ead8312e473 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
@@ -104,19 +104,6 @@ void amdgpu_umc_handle_bad_pages(struct amdgpu_device *adev,
 
 	amdgpu_ras_get_error_query_mode(adev, &error_query_mode);
 
-	err_data->err_addr =
-		kzalloc_objs(struct eeprom_table_record,
-			     adev->umc.max_ras_err_cnt_per_query);
-
-	/* still call query_ras_error_address to clear error status
-	 * even NOMEM error is encountered
-	 */
-	if (!err_data->err_addr)
-		dev_warn(adev->dev,
-			"Failed to alloc memory for umc error address record!\n");
-	else
-		err_data->err_addr_len = adev->umc.max_ras_err_cnt_per_query;
-
 	mutex_lock(&con->page_retirement_lock);
 	ret = amdgpu_dpm_get_ecc_info(adev, (void *)&(con->umc_ecc));
 	if (ret == -EOPNOTSUPP &&

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

