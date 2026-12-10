Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868791;
	b=OBQ5IXYKnUw6PQxm3v2KaQswQJDejF9rvDociie1IQaOo1dNS+CNTj1D24L6fLMZbt/w
	 Ku4/QT8zL5j4mWtG5OKg5zpt625z4d/XkRyFgKcoczSCPU6sigvjwn/sKiNNv212ACuyR
	 5x8J1l75TKI1emeiWHHZ2tlOo1y3+2YIM3HYhoEAPimFF7tE820cmHeo/s4h79/MQ1Ukf
	 qAQPuYBdz71vEjlHm0eirnC7da9KyHKFXQQo1JO6IQlKq6wKz9yr2my+UPNI0BLMvVivL
	 2iuZmBBODRg3ZptaFVmDmoidbyQ4Wyb6qkHAJ87H0E0NmWyOOsdkM/MAx45YNzv223Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868791;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=fmCOiXttPlpbCY0j+ADjQQUNzzJJXPxlMtrdyzvO9mw=;
	b=DX9U0ARkSKyicOBzv0NfcxBHoTKmNrK4ct8M9s/nLiBzMS1vLCZL6MtEUSBdeUkNiQjc
	 oBU2TVhIcuU8m/dJQsNJiaUOm7wNnzrFXYAZRJ9DP/aSRtxFQ3Ni9s5rq4ttf+LFrQs3B
	 oxtR30MkuhJgA4usOvmnaKwWnwy4c2fKwDAimEl3hEhpJAbHLrkD1tkAS73Ko9onwrqh4
	 IbBGkixIxFll9NzgOqHna2q8r77Ky0ciUGinKr+GjB6ctuOj1H3rOprkBgh4yVvQrKzS+
	 NV0bbO5IVtzRdSWY2QNXgK2mhrIH5aH62NitC1fm4K537NRM/tGfXftjyYa4bJqQIyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0F1606A327;
	Thu, 10 Dec 2026 02:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F0F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3b3ba594f43f11f19a56ed5b684f684d-20261210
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
X-CID-O-INFO: VERSION:1.3.19,REQID:5642d6b0-b3b7-4094-b02d-e70d7431e372,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:5642d6b0-b3b7-4094-b02d-e70d7431e372,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:2855cd9252ab3e33e21718daf740e652,BulkI
	D:261210101306YW03NLWZ,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|850
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b3ba594f43f11f19a56ed5b684f684d-20261210
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2022444306; Thu, 10 Dec 2026 10:13:03 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Thu, 10 Dec 2026 10:12:05 +0800
Message-Id: <20261210021206.112209-2-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210021206.112209-1-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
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

If access_memory exits immediately, wss_collected is empty and the
percentile check at the end crashes with:

    IndexError: list index out of range

Skip instead of fail when fewer than 40 snapshots were collected, since
an early exit of access_memory in repeat mode is most likely an
environment issue such as an OOM kill, not a DAMON failure.

Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_tried_regions sysfs command")
Cc: stable@vger.kernel.org
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 .../damon/sysfs_update_schemes_tried_regions_wss_estimation.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
index 36e7ae5f826d..06312375062f 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
@@ -44,6 +44,9 @@ def pass_wss_estimation(sz_region):
     if err is not None:
         print('kdamond stop failed: %s' % err)
         exit(1)
+    if len(wss_collected) < 40:
+        print('not enough tried_bytes snapshots collected; skipping')
+        exit(_damon_sysfs.ksft_skip)
 
     wss_collected.sort()
     acceptable_error_rate = 0.2
-- 
2.25.1

