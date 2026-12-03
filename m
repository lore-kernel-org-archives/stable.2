Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313101;
	b=USpjwhzFNJVYX4OSoIxqttNuc7fbmpqBJCj/jZ8h4YEs3GOHHEY/A7Su1xuLRkClzcmi
	 SYSt2byDhdUFtgyaECypF2BqA5P23Y+e9oaIUYpfah0SpFFr16VGtvvSIK21WNfWvMma1
	 /EXhEOJ+73nqvoC91lGVN0hCyfo24/NgV/ZHuWnUSTOW3OpDO0PF54CiJv1WZ7hsdNTww
	 xw/h/pCzU4DbTDD3SM94sBaJB5s15+lrYP9AZgRdBfmzdljjd1Q4qwKUa7Fa9PCb5TzUK
	 TmpU7+jAwfJClEAqDDq80Q9aYCk8xjIsN1ucS5ivSWuGMzXG7pPu0+Vvch/q+Cm+ZIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313101;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Lg6iN+7uYoh4xetgOIPDAX/W7ctYfJ3DEVocADsD5sc=;
	b=whfiSrcW2z2PDJC3AzYvPx/SsnYqBCoWNN4BvnsjoMtKgvdf1o9m54nGo7gmTZc0yG9R
	 RZSK52bJI+X5HdOugN+Zcwk7dVCHi5LeVL4+qSWxU1LFAArwSiykv9s1PPAMF7BtBDkBV
	 4eKtzK/ESuwssuOlYtYpHNDuoU/auFrqe/V0zyq68GqT9oMFDTGhWPMoPMkmIZYeAQENa
	 c2gbjVlpPQtf6EDxWVCfpnABmsz9PUrDK9xdtpAx/EuNSZbq3xzoVVwBzCbNLUJDZUACf
	 Bx7ONtfGijGDcNRNC3gLO3qfY3W1be62D4wphvmfwoeTK1tBCxAb50g+eaVzuvTI2Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=CapyPdLx;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493F7606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 15:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=CapyPdLx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796313029;
	bh=Lg6iN+7uYoh4xetgOIPDAX/W7ctYfJ3DEVocADsD5sc=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=CapyPdLx2QXP9O8m/HOfAClNGkjYErhUyouaNrUGS6+zv7LGR11eaJIiyMbqJGY9v
	 PLeMcSToTRap9UzZRKtpRsNQQvWSB6dvndfK2+HyvGcsJcFQljnQ2KmHT6WpZh5jeH
	 oaswkjgYNJDaVI+cHKETUSIdi+rzIxMYZVeViICQ=
X-QQ-mid: esmtpgz14t1796313024tec73bd73
X-QQ-Originating-IP: lxC9h6OfADqLCo5k5vfqriYZieBwM9M4lS8Ge5AcDoU=
Received: from localhost.localdomain ( [61.183.83.60])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 03 Dec 2026 23:50:13 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 11364237394344965287
EX-QQ-RecipientCnt: 8
From: Wentao Guan <guanwentao@uniontech.com>
To: sashal@kernel.org
Cc: gregkh@linuxfoundation.org,
	stable@vger.kernel.org,
	davydov-max@yandex-team.ru,
	wutengda2@huawei.com,
	Tyrone Wu <wudevelops@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Wentao Guan <guanwentao@uniontech.com>
Subject: [PATCH 6.6.y 2/2] bpf: Fix unpopulated path_size when uprobe_multi fields unset
Date: Thu,  3 Dec 2026 23:49:48 +0800
Message-ID: <C6914B5786ACBC14+20261203154947.2425177-4-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203154947.2425177-2-guanwentao@uniontech.com>
References: <20261203154947.2425177-2-guanwentao@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NZFu5VmDLfewC/ltX/GloMaZqCImsWqEBZA+f07dKzdiRriHWrJ0PmT+
	nipix06d2Kxseeb4NFODKnkVbR6ZIItvBm2ulXmlnhT26OJDPtww3WSkhVb3yvhdPHwxFMs
	efN2uxmWOzwWsN4Kj1nFIl7NVgbjdGrQQrDRKtKTQDl+4ltBw2A30yg2JxCIjScci55/U8f
	RK2eZmMMKB7D26F6ZLG5dlCK5Q2GftBvYgEo3C8HQYLQ8cRHcHcI6o5+dyuIH1F11Ey6cfD
	Bk7Rh3pBn9dhXudEr3Bvox/Dlp++R6JW7jJOzEgkxnKnJ6iqJksr/lyDWcFt+Pn2JLPi+kc
	iqhWK5ET9DnfcMBjBswGO/O/8Wln8d3JyR4/xu4YeKzV6zP24gvmjVv6SDQLlHGiCieNDQJ
	O2ZaD2r27eeqYdUA5TrQf2WNn1K8dGVnHlpUwZRQua20uV3Jnczun6WK0yusIABLAlVxaIU
	yc+c705sV71g8mzxS+5sk5PobDVfD6uFzZtjABRQRvGt1/yk/MfBNBz1m+dcn45vNsXXdMN
	qQyHeB9DO3ghWxG3Xnyco259gNuqp0frIf0ADge/Mt+V41a6b26KQyACiifC3s32YCv9Qf6
	n4ik9jBXk4Ay78VH2oVdkbH4sUdTJFglWE8hNJXjtiKzBZhHdwx7tW3bX0CN3Lnh7+D+tsM
	Tgob9yiRVRKcGHZT63P8x/jBJ1I67JbkPpgMEiuY6u6dK9RSAJ4SHE7MvLO1BknzZ6zflyk
	rCgM3rNaQ8nDOl5Wa2wp940WoXONhzbGPP6hPyy7sfOXp0lLN1KjTrPiPIANbUNZq0FSQuH
	DjDLaAadOgu5zcWITVr0jXMOEu1z8XiyHv2A2jvIaAnPuXiccPRRBDb5riJNrWNABbKFL8O
	SgsGhExDuDqOlb548tYH/GP372C/L0QkbaRP3pqpSDCN8aPpjwBFsfAV75E7iUo6BKFAfu/
	w8iOQXC3UIdEslPKtLJk5fWuWrq2+NWbpp1J2H8kojb3rxYQWUqtwOAry3uGdb9ZPzMrPgn
	d8HpTfyfyD8HmIetOxhb6yU0++ZycD8aM49MTVlBb1xapPCzPSPKJMp7b7AfYLoFWwJ3SGT
	IfTHwJYhRmW1bWasrb95R4=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

From: Tyrone Wu <wudevelops@gmail.com>

Previously when retrieving `bpf_link_info.uprobe_multi` with `path` and
`path_size` fields unset, the `path_size` field is not populated
(remains 0). This behavior was inconsistent with how other input/output
string buffer fields work, as the field should be populated in cases
when:
- both buffer and length are set (currently works as expected)
- both buffer and length are unset (not working as expected)

This patch now fills the `path_size` field when `path` and `path_size`
are unset.

Fixes: e56fdbfb06e2 ("bpf: Add link_info support for uprobe multi link")
Signed-off-by: Tyrone Wu <wudevelops@gmail.com>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20241011000803.681190-1-wudevelops@gmail.com
(cherry picked from commit ad6b5b6ea9b764018249285a4fe0a2226bef4caa)
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
 kernel/trace/bpf_trace.c | 36 +++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 7f2a67698c95b..299d45bd5df2f 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3129,7 +3129,8 @@ static int bpf_uprobe_multi_link_fill_link_info(const struct bpf_link *link,
 	struct bpf_uprobe_multi_link *umulti_link;
 	u32 ucount = info->uprobe_multi.count;
 	int err = 0, i;
-	long left;
+	char *p, *buf;
+	long left = 0;
 
 	if (!upath ^ !upath_size)
 		return -EINVAL;
@@ -3143,26 +3144,23 @@ static int bpf_uprobe_multi_link_fill_link_info(const struct bpf_link *link,
 	info->uprobe_multi.pid = umulti_link->task ?
 				 task_pid_nr_ns(umulti_link->task, task_active_pid_ns(current)) : 0;
 
-	if (upath) {
-		char *p, *buf;
-
-		upath_size = min_t(u32, upath_size, PATH_MAX);
-
-		buf = kmalloc(upath_size, GFP_KERNEL);
-		if (!buf)
-			return -ENOMEM;
-		p = d_path(&umulti_link->path, buf, upath_size);
-		if (IS_ERR(p)) {
-			kfree(buf);
-			return PTR_ERR(p);
-		}
-		upath_size = buf + upath_size - p;
-		left = copy_to_user(upath, p, upath_size);
+	upath_size = upath_size ? min_t(u32, upath_size, PATH_MAX) : PATH_MAX;
+	buf = kmalloc(upath_size, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+	p = d_path(&umulti_link->path, buf, upath_size);
+	if (IS_ERR(p)) {
 		kfree(buf);
-		if (left)
-			return -EFAULT;
-		info->uprobe_multi.path_size = upath_size;
+		return PTR_ERR(p);
 	}
+	upath_size = buf + upath_size - p;
+
+	if (upath)
+		left = copy_to_user(upath, p, upath_size);
+	kfree(buf);
+	if (left)
+		return -EFAULT;
+	info->uprobe_multi.path_size = upath_size;
 
 	if (!uoffsets && !ucookies && !uref_ctr_offsets)
 		return 0;
-- 
2.47.3

