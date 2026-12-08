Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696950;
	b=i3difecJkH9GKZHjbBYA+xRyCwMJOpL0PHYKWdYhc9vOpQOwPVQzUUFWoqx+i50HzNmU
	 in2js3vNyoPlnDNzX163uyg8lqsLVjQ/IsGnYFtWGtVM69eELV+QS9iPLq9guoPj00vTq
	 T9n/oMYz6X7HnGsX4r7lpTs+n3WBRHubpm4/NI+UJ/4qF0MbKobu88bN8drVeEb+WwOSK
	 TxpGgOF/zBxT8vk1F44G78yN3cW2OEw0PTK/NHxdgpWPUUoEYEk3rri5RxaDtquznsAzl
	 8xJB7wSy6jHJnRWgWpfWGi0PuMKkDdsksaOBkL4l++PAzJehD1Pu0vVAQbMAigMpZfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696950;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=LtsLdzkd0AXzn3WasUfJ6fjlmh00XG9+V+0z+0zz854=;
	b=gkONHWjGuGMXiqWJ32q7CjAtHuKXU0+qsQ8UbPGcJZeGyhY1FX4CaEsI9aEcZ0F1nkv0
	 +xSAxRwr7mmE5ACGiyBo14PvgC9zBPFTionp7lMndOux1da17EhHiGu3m4sKFk5GL6JyX
	 vh8fqtm/UbRu4yKC4sjAO6/mhJ5ejbnBoE/cJxMGVgLZKdBob/2CwokEx6nLKP8uowGjP
	 7nUfjzKX+rWtlaInkVGWlG+EompLdxkF5/Cg0rz+P9e2g6xo6oWAxETijlKAMZdJV9lr6
	 f9h+saRMdHv3/yVK9ShdFf/uoKZrW1i+LG4ZMRxqv7wnHi2+vbMvVh82Zqqr6m11h6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F49D606A32D;
	Tue,  8 Dec 2026 02:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F49D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 215c3a44f2af11f19a56ed5b684f684d-20261208
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:6e1f0373-171d-44e8-b875-894a3cb55038,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:6e1f0373-171d-44e8-b875-894a3cb55038,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:a90a76486b9c0658073abd176a21f279,BulkI
	D:261208102904IU1O9BU1,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|850
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 215c3a44f2af11f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1174051961; Tue, 08 Dec 2026 10:29:01 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Tue,  8 Dec 2026 10:27:29 +0800
Message-Id: <20261208022729.135613-3-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261208022729.135613-1-lienze@kylinos.cn>
References: <20261208022729.135613-1-lienze@kylinos.cn>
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

If access_memory exits before the first update_schemes_stats(), the
schemes' stats stay None and reading nr_tried at the end crashes with:

    AttributeError: 'NoneType' object has no attribute 'nr_tried'

Skip instead of fail when any scheme has no stats collected.  An early
exit of the target does not mean DAMON is broken.

Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")
Cc: stable@vger.kernel.org
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/damos_apply_interval.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0ad110be0fb9..0c8b4b7f9b1e 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -49,6 +49,9 @@ def main():
             print('stats update failed: %s' % err)
             exit(1)
     schemes = kdamonds.kdamonds[0].contexts[0].schemes
+    if any(s.stats is None for s in schemes):
+        print('scheme stats are not collected; skipping')
+        exit(_damon_sysfs.ksft_skip)
     nr_tried_stats = [s.stats.nr_tried for s in schemes]
     if nr_tried_stats[0] == 0 or nr_tried_stats[1] == 0:
         print('scheme(s) are not tried')
-- 
2.25.1

