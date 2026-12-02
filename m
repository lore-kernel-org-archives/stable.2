Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187068;
	b=TKOebwwzf6GY/ZxrgPBXKrVagMQJt9uaFhekEMiCn+r1vCPZE4cxBnHUPQgaXuFeQr42
	 2eC/Dsm8g0Ww9mZIl5Og7mY2m6TcNdXMCUSAAkXchk10Ei8Fr7iTf8RvOwNQjRHnblHnb
	 oluTwZH/tyJLYBkNKLuFCCxmRkSS8TejhZX6ZjWHUApPhH5nqja6QM+EL+aIGLPYHg4jv
	 3vdHWA6dHX929IQyWTSvHu+LKpQlnh7VY25Sc40dJ6Su4SQa3ekkkwQhGAv10NyYhwN5+
	 hULhdEWGUV633D4dFtLowCaXNZumILc9WgarUa2rwTzvRXRaS/Mk5WDURT8+Y0kNQFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Orig-IP:X-Proofpoint-Spam-Details;
	bh=/rCxsVb4LZ+bAGmLZk5t3iTGvn1Qr3wfS2EqMDbpob4=;
	b=er93YX063pEun79UuI0eOllFsOo8tY9t8uqj59Gz5F6v+P24xPxuqoUptm2E/JiNbXf7
	 hycdzS6xU9/E4Ho+icTQYCYDsklYWDhGewYeTkJR/M2UJN25hNTkkFQwJbWbc8X4D1FGx
	 t32L9FxMhFDGmteY8ymmgo5fDn1nbTPS4iNgx0FqbWeG7oG/WAw7z+TbYyKdNQH4dQxF7
	 EFlDBME0RLPoIoo+6nofaHuqah6ZFdGdw1Fa30L49TKG9BxC843VB57H2vCzqWw3lIcEC
	 +X1FOaCxaoOBubEtOer/k0OeVCsIv9z1OjtII0Ry4qL0wgnVVtRRitxBqGBxv1P1z5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=gleF0SlO;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b="si/PXFzp";
	arc=none smtp.remote-ip=67.231.153.242
Received: from mx0b-00256a01.pphosted.com (mx0b-00256a01.pphosted.com [67.231.153.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F99606A32A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 04:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F99606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=gleF0SlO;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=si/PXFzp
Received: from pps.filterd (m0119691.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NZhcV2292891
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 23:51:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=20180315; bh=/rCxsVb4LZ+bAGmLZk5t3iTGvn1Qr3wfS2Eq
	MDbpob4=; b=gleF0SlO3Qmq85+soPJO5Xz8ciSJrZ4EKvRkoJj07/hGxJJhk84x
	L+CZ+n/vKWkEZf77sNn6+91e7iSM9f+xHvbdsiWx0YPHyzYkpfk6enZv4AxjOii1
	9iLu+2Tz85HeIZl4kZUswmAI0xZuB9FPfxnpsYK1a1EuvqsljMVeAKCNqMB85mjE
	IjXOhGtlRVLrWG6bNsXHR3J5mzIC3pVK92i9FvnHJT3smmiiWdmGVrO+J1XFfe9f
	T4Jty5oKvKGheP8Uzu6t8gytLS7A+jtcBsvobA2hY7GLHx70NXc0VogACHrQbDik
	7Bw2xQ4BmW4BjU0bU0VNIohHJ3/KNzzfog==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4ja81vbesj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:51:00 -0500 (EST)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94967c6d4f4so1441974285a.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 20:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1796187060; x=1796791860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/rCxsVb4LZ+bAGmLZk5t3iTGvn1Qr3wfS2EqMDbpob4=;
        b=si/PXFzpSzEz91eKxWV5lQ5D5HDf7/fLsR+jhZu1frCGmiZx7aNzZcxeIDPEKi3YxP
         vAKtsss3a1Mb/n56t8FQ3Fte6mXXP+3bhcj6h0j17rwzhy8tO2yb0o61e2TqbF83N/Q1
         sjNPOdagtyb96n7t3MshYJSReD5rZVFBxC7Ul4FQ39LIc5XxuCOGi5zvbB2bVM4I2xF4
         j1AEcHMzyJMdJoQ9s23+gURzTFd+wkmHgeUIuB9R0pklaZJzUcgUCoBBVGTHb5FMJLIx
         fy9nOjnSHP9I7BC/N+oGy2IAaFObBTTf6WjSI3iPnowhhV5OZtKr9YSMYTpVuxU2D4Hv
         TnFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187060; x=1796791860;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/rCxsVb4LZ+bAGmLZk5t3iTGvn1Qr3wfS2EqMDbpob4=;
        b=Z0B1bYQqR8rvgC/RqxgINoWsBv8qbbixnIWM2/uTvQPKzjOxf5in511ICUmNwuC8Ga
         z3mYBTQOlacT9KCLNT98rMh/O1+XEEzRWD+ulMcHpfZjd2Hv+tDPoJmaJCnk17rtpWb5
         h/Yq9ZhyEjlaPK5pxuzPil7zL5Jy8cPKZzAdcc0CtwHTJK1BM6gyw+2RjQA0dT8gxXPL
         0fMwXgh6FuxuQQa6no7+qlZGM/Lh0oG8aJiJQEZcIHp1oxXZOq0bbsGYn+m3o/ppDNUG
         EPM3OYTtw/nb3ljfrVZxdqDqfhd+TuiEcpB6klqjymVjm+JgSKeNjUp4k2sZxX73er2w
         XhvQ==
X-Forwarded-Encrypted: i=1; AL+hErEwmEpfFE3MSqrhYtwA4qZpKEEgmFeZ87jSP/LSvT5Z479gGY5xQtqUgaW+JpqJID8k5Yc2hac=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CaLbQBxTcZdWvHGKIKhqgxR/MGIeapdlgI60HANjTVHddTjqy
	AhuwVZfIm7VGhAKef7GbsdZ0h0FWoUVu41cLaqd/Ven6gDuql5Dyt2cwv49GGbmXggZw9nzwGFy
	O9QJUvASGfAqxkJpCjcZ9IdZue6Qj7i5j7nbbjXOTUFTO2e/5iuAzQ/4=
X-Gm-Gg: AZFdTZfWVB67AAtgJyC41vGA3ZVsO+DdYQpWD3bJWHm8GdiZwa8MVTZNq69MYVeHGIq
	8ckD/x0ksZ0GJIb7xZyJGJhiyYN93ms5LSbPtKTwHZDvkRhlddwYDl2Zdd166qymTR+rJnsQqBK
	aAn/PcEk8XizC60GmhiVg8SlyUpOEDSwQjZLT1sbFdgxxP0H5r8EVtFq1Z9CUOA3FIc3sx+fyxh
	4FqQbiv0bkerUTfflyTJwCyBK6h/M9FtbyebKCmknd8uiIw7U40KirMYCyI/utR1cABJRZoMFbC
	NaBD3RG4lVX5a8JJXduVaGTZPWSk1KaMjUL8uSW4vo1dLpL4Y7sMab6AAz7gI5GAlMsVtxCuyns
	Ot74ATcvrz3AjDeRpMaH3PQ/BCCfJ50IIVTGN8X/ssnzfJQm3Qq6F59EqhbC0asZ1/JGU1xRkrA
	race7D8fgbtA==
X-Received: by 2002:a05:620a:17aa:b0:93f:232f:658c with SMTP id af79cd13be357-949bab69207mr7651600285a.71.1796187060029;
        Tue, 01 Dec 2026 20:51:00 -0800 (PST)
X-Received: by 2002:a05:620a:17aa:b0:93f:232f:658c with SMTP id af79cd13be357-949bab69207mr7651597985a.71.1796187059436;
        Tue, 01 Dec 2026 20:50:59 -0800 (PST)
Received: from jerrythepro.nyu.edu (216-165-95-171.natpool.nyu.edu. [216.165.95.171])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0189dbcesm1945973685a.13.2026.12.01.20.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:50:59 -0800 (PST)
From: Kaho Jiang <kj2864@nyu.edu>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
        Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, co+408fcc361565713f@bugs.sh,
        Kaho Jiang <kj2864@nyu.edu>
Subject: [PATCH v5 1/2] ceph: Use unsigned types for snapshot split counts
Date: Tue,  1 Dec 2026 23:50:40 -0500
Message-ID: <20261202045041.130195-1-kj2864@nyu.edu>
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
X-Authority-Analysis: v=2.4 cv=C7F8WgP+ c=1 sm=1 tr=0 ts=6b0fa3b4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=KedNMhGAb3LEZ+tc39L0GQ==:17
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Se5WoFf3ZZRiLcel0nel:22 a=tr4woWNwjDflhTIOjkZU:22
 a=VwQbUJbxAAAA:8 a=09FrV-9A3yaSbjUTAGAA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 1vAq-mAbM5-0lN3-w0nqW8POp1RXwcvC
X-Proofpoint-GUID: 1vAq-mAbM5-0lN3-w0nqW8POp1RXwcvC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX8ogrn+ylrtL2
 LjibQERNoI1MrX34SVWQvB+sgwrcuRBexW9rFF4zDhzkbnnpP59pof4KqFtswVAyx7+5jkn5coR
 z1iAwH5jQWIlRdxgVFVfQV+3Qo7Q97Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX8B7hkb6Fqhma
 L3IvlfG3QBkQbqVfnq/OsLFoiXFQSE52aBHbOKLooxJOGFJH4/SMUfR12JcTK+2gSSNPlXba3A6
 2sGT/YtAGXNFAcAaWLoNoFjSnWx4gM7D2VEw5QH3jjGMRzcmiB9bY81UWd/+eq9blXq+ndHeDUa
 EWFd7CLtdGpl1LyNPsf7atuEYPJEAUgrYW+3GK0PneCL/oFpN6ti7YFa3fEZBFjNfxprjKQ1CVL
 vTkAU0TPBgr28ISlofglyXUWDCfCC6yPvIPqFjilo0sJh+jpY2Tjqg3XpmUoCyAIe5mgBoBoFCc
 QeAZlTT+K+Yy2UHF2572J9VcFfSwJr6FuBXsvWO/59Vi061Ta6Fn0BgYWFDk1bYrWR0ADy87kjm
 reCQ467rgZJPUyj4he0VMrNnz+bTjxoJTYnbHwUgaRGrsM83xFldrZmjC3nDoXG5x+YMeugmtKp
 KYrhsDSsmBWYRou2PkA==
X-Orig-IP: 209.85.222.199
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 spamscore=0 bulkscore=0 suspectscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020018

ceph_handle_snap() stores the unsigned 32-bit split counts from the
message header in signed integers. Values with the high bit set become
negative and, on 64-bit systems, cause the subsequent pointer arithmetic
to move backwards before the message buffer.

BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace (fs/ceph/snap.c:815)
Read of size 8 at addr ffff888024f45478 by task kworker/1:3/2220
CPU: 1 UID: 0 PID: 2220 Comm: kworker/1:3 Not tainted 7.4.0-rc2-g7475ea8b5861 #1 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Workqueue: ceph-msgr ceph_con_workfn
Call Trace:
 <TASK>
 dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
 print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
 ceph_update_snap_trace (fs/ceph/snap.c:815)
 ceph_handle_snap (fs/ceph/snap.c:1057)
 __pfx_ceph_update_snap_trace (./include/linux/list.h:172)
 down_write (kernel/locking/rwsem.c:1350 kernel/locking/rwsem.c:1356 kernel/locking/rwsem.c:1632)
 __pfx_down_write (kernel/locking/rwsem.c:602)
 ceph_handle_snap (fs/ceph/snap.c:1158)
 mds_dispatch (fs/ceph/mds_client.c:7298)
 find_held_lock (kernel/locking/lockdep.c:5401)
 ceph_con_process_message (net/ceph/messenger.c:1413)
 ceph_con_process_message (net/ceph/messenger.c:1424)
 ceph_con_in_msg_alloc (net/ceph/messenger.c:2094)
 ceph_con_v1_try_read (net/ceph/messenger_v1.c:1434)
 ceph_con_workfn (net/ceph/messenger.c:1576)
 process_one_work (kernel/workqueue.c:3495)
 worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
 kthread (kernel/kthread.c:436)
 ret_from_fork (arch/x86/kernel/process.c:158)
 ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
 </TASK>
Kernel Offset: disabled

Use u32 for both counts and validate both split arrays against the
remaining message buffer before advancing the decode pointer. Use
size_mul() to detect multiplication overflow on 32-bit systems, and
ceph_decode_skip_n() for checked skips in the non-split branch.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Reported-by: co+408fcc361565713f@bugs.sh
Assisted-by: LLM
Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
---
 fs/ceph/snap.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 54c022d1fd68..3a1b3beaacf5 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1039,7 +1039,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
-	int num_split_inos, num_split_realms;
+	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
 	int i;
 	int locked_rwsem = 0;
@@ -1076,8 +1076,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * child.
 		 */
 		split_inos = p;
+		ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
 		p += sizeof(u64) * num_split_inos;
 		split_realms = p;
+		ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
 		p += sizeof(u64) * num_split_realms;
 		ceph_decode_need(&p, e, sizeof(*ri), bad);
 		/* we will peek at realm info here, but will _not_
@@ -1156,8 +1158,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * positioned at the start of realm info, as expected by
 		 * ceph_update_snap_trace().
 		 */
-		p += sizeof(u64) * num_split_inos;
-		p += sizeof(u64) * num_split_realms;
+		ceph_decode_skip_n(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
+		ceph_decode_skip_n(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
 	}
 
 	/*
-- 
2.43.0

