Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544909;
	b=o0a9cBAixTTGuq9UKeeTF4k4zbC1PDYt2stzcWR/9MlL8XP/7WebTsLG/t5wzxuGW2Tq
	 YfUsjHLrfdD/mcQYSQbjODzZqKDnfCrGlY+SpTEt3/WWV/30zKZbRGkxF/tPmcI6ULBrY
	 CW0xA097BjndIIgP8X8uRn1Rch+Bdp4nhhGr16N+/Tt0bnxF7aPwVgTUkhUXsYlSS9tFQ
	 ebfUuyg6cxfDLWLd3DqUNXG4L7Mst3vC10ajF9E63hhEjzVSJW77MoEPVFRme7dF5nWAk
	 yHEwveBUk3aGGGsSCZvuFhlvvEmS17pfHtHfBtWUj29iTt4kIxYzJpj10NkX0HRP6Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544909;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MMnwJ5doivXHfX769/HrIXAk01fmHJZsZ7kUsSaNCdk=;
	b=j8lKK6cqFUnRjHXhtYAZ5dMsTs/TjsGzp5KYKUXKqMstoSzVANH3Qb0PQR8q7W9iqaIx
	 vY9NjPm268q0VjFMClQ1BS+qrychiA/PWM5UlbgIHrqqSNr5cfhjImlhAR9xfjXizax5U
	 idFp+tETOarhJULCnn1icWqI5xTEyaRLW8+h/bAca/efmTv4eszhVuf4L1mwTcC+CYuV7
	 s5TfU8urig4XxsHwkoArD4ODZ43WSUzIl86JAlCgcBgzaslE+5CDin3bnUvsxCowA3rlJ
	 m++KX99yl0kVukwm7ueo3Dqmbkuj33qc0CyIRbkfarP6BQjxsPZnQRSwCnqJnDgkkKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UGf84jrT;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB133606A31F;
	Sun,  6 Dec 2026 08:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB133606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UGf84jrT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=MM
	nwJ5doivXHfX769/HrIXAk01fmHJZsZ7kUsSaNCdk=; b=UGf84jrTdLKnsgO1T+
	Q4Vyh2UptwVrM+Vx+ZD/REcNaOz6DN0FP3bBWGPmYUX9z8LrfxRJesKzARIdiJOq
	ElJRK0K92c10PrlYVAAlHyVHY40gkQiSGdEyzwuuFmg68Tpzu4p1rvRm1RZoNJKK
	mvTiIaqO8BeC6RhRDXrXaEjzk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDX_xBnGRVrwnfeNg--.709S2;
	Sun, 06 Dec 2026 16:14:32 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] xen/pvcalls: use free_page() for sring in pvcalls_front_remove()
Date: Sun,  6 Dec 2026 16:14:31 +0800
Message-ID: <20261206081431.97210-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:_____wDX_xBnGRVrwnfeNg--.709S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrtw1DtF4kArW8JrWUArWxtFb_yoW8Jryxpa
	9rJF1F9ryUtw1SyFnrX3WjkFy5C3ZFq3srWFyxKanIvF1fAF1jyayxA3yFqryjkrW8GFn8
	A3s7Xryfta9rAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZ9N-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QiA0GsVGWgO7gAA3a

pvcalls_front_probe() allocates bedata->ring.sring with
__get_free_page(), but pvcalls_front_remove() frees it with kfree(),
causing a page-allocator vs slab-allocator mismatch on disconnect or
probe error unwind.

Use free_page((unsigned long)bedata->ring.sring) instead, matching
pvcalls_front_free_map().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: aa7ba3767830 ("xen/pvcalls: implement frontend disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/xen/pvcalls-front.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/xen/pvcalls-front.c b/drivers/xen/pvcalls-front.c
index 3e7aa807c..8f250c425 100644
--- a/drivers/xen/pvcalls-front.c
+++ b/drivers/xen/pvcalls-front.c
@@ -1200,7 +1200,7 @@ static void pvcalls_front_remove(struct xenbus_device *dev)
 	}
 	if (bedata->ref != -1)
 		gnttab_end_foreign_access(bedata->ref, NULL);
-	kfree(bedata->ring.sring);
+	free_page((unsigned long)bedata->ring.sring);
 	kfree(bedata);
 	xenbus_switch_state(dev, XenbusStateClosed);
 }

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

