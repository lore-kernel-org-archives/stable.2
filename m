Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254955;
	b=QyX6pGvTJX0r9nt4xIm/UHJeSO26YpsalR28jkhDqWUHJgcBVRifysU5hNUHUYhCkkCg
	 i5JVLKxpB/3R8iGfWuUGs5w5l9Rj9wGpSwBbpPzXecWV6CINBhG/Rx4C8cTfRbCPRCMGj
	 hzR2Ph20I9pTXvrn7gpvQ2nM38JIO3vYTUgF+4BpW2N+ZHF5wK8ldWfcIJfdgVLLhOXUA
	 eKI9BQARAZu77+oOQ3YD3fZruShmhQubcHvSeIBbm+GeIxyroKtrCgSdIbyKD1cL49oNq
	 sBfGlsF1Ew5W02SrtNW1sD8k6n1esvKV+E2k/wZbCEKTjCJKrs3zeg4LBFu9CS1IkcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254955;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/FmtseDgh2FrJD93mmUW/NnSCe8ORT/B1RLopPUCywE=;
	b=KBjbH5TGO/2/1Kh4/rW6k+UTs/yhLuz3jGif1tdTj9EegXJyzem+RUWycqTbNnvEB7zs
	 vk2JmUDNoixqB7U4T9D7XlrxrA/OjX1oDTpazajjsXY/3amnvSPD3TbS1FfoH3mOf4VQd
	 tL4/DO5jRL8T6UbyA/w7WWMjBcO3CYzYj7ZnlYbOymVUviAcIZqujDsmNmwpbRjd9oaUj
	 cjN1VejMcAsFkCqQSXrtYKV2SD+NVIUzRRCRHBtPNyuN3fxX6xwLJOriaKPEOskJHrp/w
	 RW1OsZWR8wFQ8aBxZeiCC4G6+7dGRsFtGXyn/43wnD3Lf5lBh2IMKajULB7fXQRllnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZU+SQBXF;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FAD606A31D;
	Mon, 14 Dec 2026 13:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3FAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZU+SQBXF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/F
	mtseDgh2FrJD93mmUW/NnSCe8ORT/B1RLopPUCywE=; b=ZU+SQBXFV9vLbKfqGI
	3+Cp4yYXIhfY6LY07IOPAkulBXXFmleHB/FG9avAUNJKcCxqnwRw6fUrKtzZ9XK3
	eANrMUcdkTF0fwoz5PUyCe49puHlohRjbOfzBeaXZJTtX5sHS40GL4CzdpbLCRs3
	602yGIWDpCy2vXLNoTlh2pxyY=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wBHJSIC7x9rnFbiOg--.4431S2;
	Mon, 14 Dec 2026 21:28:34 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] orangefs: free bufmap->folio_array in orangefs_bufmap_free()
Date: Mon, 14 Dec 2026 21:28:34 +0800
Message-ID: <20261214132834.228009-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wBHJSIC7x9rnFbiOg--.4431S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XFyrJFy5GrWUJw4kKF4UJwb_yoWkAFb_u3
	4Iyw1xWr4UCrW7Jw1jvrs7tr4kW3WrGwsa9rW2q3W3C343Xr93Wrn7Awn5Xas8Xw13Cr4D
	Cw43trZ5Cr1fAjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnTKZJUUUUU==
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gKe7msf7wKU9gAA3n

orangefs_bufmap_alloc() allocates bufmap->folio_array via kzalloc_objs(),
but orangefs_bufmap_free() frees every other array on bufmap without
freeing bufmap->folio_array, leaking it whenever a bufmap is torn down.

Free bufmap->folio_array in orangefs_bufmap_free().

Compile-tested only on x86_64.

Fixes: e61bc5e4d874 ("   bufmap: manage as folios, V2.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 fs/orangefs/orangefs-bufmap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/orangefs/orangefs-bufmap.c b/fs/orangefs/orangefs-bufmap.c
index a557e1cf7436..968f868683e1 100644
--- a/fs/orangefs/orangefs-bufmap.c
+++ b/fs/orangefs/orangefs-bufmap.c
@@ -193,6 +193,7 @@ orangefs_bufmap_free(struct orangefs_bufmap *bufmap)
 		bufmap->desc_array[i].folio_array = NULL;
 		bufmap->desc_array[i].folio_offsets = NULL;
 	}
+	kfree(bufmap->folio_array);
 	kfree(bufmap->page_array);
 	kfree(bufmap->desc_array);
 	bitmap_free(bufmap->buffer_index_array);
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

