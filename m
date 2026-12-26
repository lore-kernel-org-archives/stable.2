Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798324087;
	b=m8RqB7mlrzGO4iTnMZnAPOutPu/1bzekpnGPffhcYwjyAQDQHkV3vUbD5S98qoComjsV
	 dWdFJoMXmeQuOjhFw8OnCExplUYOcK1YrtXPSRYHUR17tJYgvk7Ao/uxhzwuWE4sHSpth
	 whYpGKMGbeM1E3pVDljQO6EhroYOmoC8e2Y/hPPxN69cP2x8ObbyS0nBgOwUYWtPXh/qp
	 ySMeK7Qq3F9ECziTR0uBFOSZ/vcwMadhMQn7QSs+Wo5qaZmdZTj3w69MP2VF5fp5Gktit
	 c+GfJnnniBzqWqKYH9aKtVX66BHcwE7+a9lwH+4cu+BdKKxu9jppgd/o62b6c+lAt0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Orig-IP:X-Proofpoint-Spam-Details;
	bh=oTtUkv9BGM+8OY5IRHRM9B/QEtGNrXS5JRzxn2O4Krs=;
	b=GNdAcH5WpypC0KelgRNbxnTQx1b+SlyTAiccJO1TQKBcZNNM8f1Jxpt3VEv29gCVrZhR
	 F6YRX8OM4eUSEoKJRwj2SQm+stJBO8mbsujUS86AJb2XLYbIDqs2u6eYG6z6lzVLht81g
	 Ko/9NataP1Lx6uuo198E67j3/BS1EEcbRJeMX9MCKOH7VrVKBxclsougXEeq09rbaiyJU
	 ogdmiSjfa3f/67q9AqZw6afWsOR+0miZNI4G7GBtPLraFfuQvGr6rGwkvUgM+YyeH1lq6
	 UWFq/L9MNwMKiu9YTxLM9qWzb9xGvHihS0jW1Tcx2DuUPuft8A9f+KtZx2vmjjOXwiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=TU863PCK;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=k9wfcpMi;
	arc=none smtp.remote-ip=67.231.153.242
Received: from mx0b-00256a01.pphosted.com (mx0b-00256a01.pphosted.com [67.231.153.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B4C606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 22:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B4C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=TU863PCK;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=k9wfcpMi
Received: from pps.filterd (m0562594.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQIrLFc1003962
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 22:27:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=20180315; bh=oTtUkv9BGM+8OY5IRHRM9B/QEtGNrXS5JRzx
	n2O4Krs=; b=TU863PCKETLmUtUtjY+f3gsUzsfSC7MnrM+gEJveKee0fwtTSqqa
	zGktEvuCzs50pEWsW/0RYYMd0giuNc01IA4XYqQlztFYwKrrF5ac/vogWnM5jGho
	KkwuJokYNzO2g8Ow3Bc+CQr3DGxc2U1GknTltbAHKBXHosR3aELzoFu2PUDLuO+P
	E+xa/Grc7yKeiSa/fj8MTCuG+VThG5Tenun4KkQ8tABCqUEV5kO6wjXmwzLHIiAb
	ja5B1wuzKACdeDWmGrZc7nTcRMsuGq4XMx2KXU/8H50kzDPT1uYZ24lqWmi22SV4
	D1ERWlEd05HepZecv/d9wUeuUc+NupawSQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4jtk8qha4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 22:27:59 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9247ec54d55so13691016d6.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 14:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1798324079; x=1798928879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oTtUkv9BGM+8OY5IRHRM9B/QEtGNrXS5JRzxn2O4Krs=;
        b=k9wfcpMi4LIysGEQsrzPRAlZX1tLDRk55+EWYM7b8X9y+slzW7irlFVZoicPgr/C6e
         etlnG4tYC2lyZfej8ISByO57iJ6kMGqu4U/boTbiw0FXGRAwpM6McPPjzqFwXcvmQ5zo
         0/UjIaPk3aph+kvsdpHfJFKxoGRmypX0h1VClLUZFQNqCdpcrLxlQQTp3FECbepWk8og
         7z6ksz5AuU6GkecVp6FBV9W/zWL3Ec/Ey6SaPbmU6OAx/1aOrn7LxqPtF7/r1xSNXyLx
         TzSSilCYYmxsI/9pt2VQ6rAVDRRP2YL1Cb4MTtyH7s15bFxUMiZVUqRgkuu3szUkwXDO
         7Bjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798324079; x=1798928879;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTtUkv9BGM+8OY5IRHRM9B/QEtGNrXS5JRzxn2O4Krs=;
        b=U5rZqnZMkXnXG7Vg8k4/TMFelNNbyPSlDC0tHKS6/pnYsoCPqk/DsJpDj6RlfRcbmk
         Y2elZKZ3Yi/6m4Ehi0iavUspVrmxJ0jDGJG87njv1GkBIr9jd6FuDqq4RLjr4xCQ/yfR
         B47q2gAiRf3W9EsEcKRAsnoj28H1Ug5i7tVPMhBbJYLusB7Lt06dqo8eGjL8gNL3es4U
         NvZ9FX7w1M48oFsNpaFMP9VT31frKM6OvAJ9l/uDUdhGltxaUBm+Q5Hr6e5oSJeJgHUJ
         zt2t9eMPQLeikmP81+6b+VEzOh32okuWUrQvoHtU/50ro0R6vSG2NjxH4r+oVlf9sYym
         HPNg==
X-Forwarded-Encrypted: i=1; AL+hErE6ZF/j9Eon6+hULbnPJZYHIWvKFX/ZYubh8zxzUYAJgaP4VpUdEZ8kOxQgPcU1PrNs2Fr5jCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDiB/e+ofxmgpDc9kh7WILLEVip2JpgVoqJlbZXwNP3gZPbfOd
	+yZ1qFZKCevnrsAkiGa0TQ59sN61goN7Q+O2ckhoJ81755w0PJmyOQ7fSZ/YbYkegQbOacS9CQ4
	a3R48obWNn6iz2KpMkSf4u743RMkgKPakxkL6HLg9RZE2bkBL6K+I0xs=
X-Gm-Gg: AZFdTZePSHs5PZdKzUX+c4sjxQV6B8zYX2emrdIttupY5/RdTlRo65YPvR+xH9z0T/V
	XVbv0deKSjje9XYnQlWciURwlvVqj9Yj4YJDLQ1tmjyF+1ebZehGr0IqJibVXHeUeINaGmcC0Fo
	wQ1Uk6OpXQpvfmrDa+oYqlZCwv/YrkgAZgQONpUTlx2fHmvnajcwZHk/5IkckMKEPYEbDnfIl6Z
	Fej7bviqFsnhknxHeLbUxzD1yxIs/9dDzhLXEZUVXMDW3TwVPg6Brr8ECHK8ffHFihOIKj89KDw
	aUPpjhNmh5XDO46CBgBUsZ+PgovYPD+mbRqT9qjYEuSPyuk/ZZbJ9M6r4kRCaSYJkKDOF86gtl/
	62ry+xmlNNqCanWemB7TgssfhoxQWUGXJhkjPSHMw9vm+59ju+eC+6PDDOeLltV/oTeVqh7tzYl
	BGgcAelY93p9PZdXLWdJmq
X-Received: by 2002:a05:6214:1944:b0:926:4f71:9094 with SMTP id 6a1803df08f44-9264f719208mr250997436d6.13.1798324079033;
        Sat, 26 Dec 2026 14:27:59 -0800 (PST)
X-Received: by 2002:a05:6214:1944:b0:926:4f71:9094 with SMTP id 6a1803df08f44-9264f719208mr250997136d6.13.1798324078599;
        Sat, 26 Dec 2026 14:27:58 -0800 (PST)
Received: from jerrythepro.nyu.edu (216-165-95-152.natpool.nyu.edu. [216.165.95.152])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm61726536d6.11.2026.12.26.14.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:27:57 -0800 (PST)
From: Kaho Jiang <kj2864@nyu.edu>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>,
        Ronnie Sahlberg <ronniesahlberg@gmail.com>,
        Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
        Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
        linux-kernel@vger.kernel.org, co+4157b6e126521082@bugs.sh,
        Kaho Jiang <kj2864@nyu.edu>, stable@vger.kernel.org
Subject: [PATCH] cifs: fix out-of-bounds read in parse_reparse_native_symlink()
Date: Sat, 26 Dec 2026 17:27:43 -0500
Message-ID: <20261226222743.150682-1-kj2864@nyu.edu>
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
X-Proofpoint-GUID: w7KEfG-JF4kVzQ3I-k5u1q-4qZi1yO3L
X-Proofpoint-ORIG-GUID: w7KEfG-JF4kVzQ3I-k5u1q-4qZi1yO3L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA4OSBTYWx0ZWRfX3MvWFhmBR+pO
 zrlil+gWUXu2bGnEZC6gsJjbhOXFl/NJGkMPzCxW1Aa/L42IVj9ZR4/ah79EFq3RMH8O03e5moZ
 ljFdtFMw7VYvg67/q07dWYj3BbniO/y6/e7P/shDGBX1C8vaJliBjbnNS/3+YL839uMhmSp/Yye
 lj1D0HEwnQ4nrWJx+Ngx0n+YYropXzKdzYZjURwY4IeA3Lz/cTGIeNutreEVQqK47kgyHuvmGAw
 hTFqHhGw7eEZe9K3gMab2iBvmKstIdtdGIuqj4N3l3bGpEg1hOfzxUyBjekJ5irWPQre73CXNfq
 ziOh2Rcjiqij6iZjaay5pS5Pze0gNbPawvnCX0QR7DK/pGvXY14OYlYDaEixIWWg4WmXRz9K1aC
 KzQWoiPKtLBP7bPFOnbdNQHymZMDa5vgDMzGp0ePxLgLRgDFGtix72QZ7Om88BLnplffIuNd97n
 zWzXt8XVy8tp4qNmR2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA4OSBTYWx0ZWRfXxyDZ8z+cHOmh
 YL84CuDVJwaZ/jhLj5NAw1E8m3Uk2XJah5NUsC48JFXJXFpwNSBkjXM3TYonwjjiFCEl3M0XuQW
 VYW8jGirjByYJGPAiOOwS8RlJeHewcU=
X-Authority-Analysis: v=2.4 cv=YZoodARf c=1 sm=1 tr=0 ts=6b303f6f cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=XOSEgz6QVjv06jN3H54KNQ==:17
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Se5WoFf3ZZRiLcel0nel:22 a=Ea0mjXp3HgiUWvWh_zl4:22
 a=VwQbUJbxAAAA:8 a=jpc4UREKgz8hz9QKxKUA:9 a=OIgjcC2v60KrkQgK7BGD:22
X-Orig-IP: 209.85.219.69
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 impostorscore=0 spamscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 clxscore=1011 malwarescore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260089

A malicious or compromised SMB2/3 server can reply to
FSCTL_GET_REPARSE_POINT with ReparseTag = IO_REPARSE_TAG_SYMLINK,
ReparseDataLength = 0 and OutputCount = 8. reparse_buf_ptr() only
guarantees sizeof(struct reparse_data_buffer) (= 8) bytes and
rdlen + 8 bytes, so such a reply passes every check while leaving
exactly 8 readable bytes, and parse_reparse_native_symlink() then reads
sym->SubstituteNameOffset and sym->SubstituteNameLength (bytes 8..11)
before checking that the buffer is long enough, reading 4 bytes past the
validated region.

BUG: KASAN: slab-out-of-bounds in parse_reparse_point (fs/smb/client/reparse.c:1024 fs/smb/client/reparse.c:1112)
Call Trace:
 <TASK>
 print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
 __pfx__raw_spin_lock_irqsave (kernel/locking/spinlock.c:304)
 __pfx_smb2_query_path_info (fs/smb/client/smb2inode.c:1249)
 parse_reparse_point (fs/smb/client/reparse.c:1024 fs/smb/client/reparse.c:1112)
 kasan_report (mm/kasan/report.c:595)
 parse_reparse_point (fs/smb/client/reparse.c:1024 fs/smb/client/reparse.c:1112)
 parse_reparse_point (fs/smb/client/reparse.c:1024 fs/smb/client/reparse.c:1112)
 reparse_info_to_fattr (fs/smb/client/inode.c:1243)
 __pfx_reparse_info_to_fattr (fs/smb/client/inode.c:982)
 __pfx_cifs_sb_tlink (fs/smb/client/cifsglob.h:1341)
 is_bpf_text_address (kernel/bpf/core.c:1076)
 cifs_get_fattr (fs/smb/client/inode.c:1333)
 __pfx_cifs_get_fattr (fs/smb/client/inode.c:1208)
 cifs_get_inode_info (fs/smb/client/inode.c:1469)
 cifs_lookup (fs/smb/client/dir.c:870)
 finish_lookup (fs/namei.c:1941)
 lookup_slow (fs/namei.c:1987)
 path_lookupat (fs/namei.c:2332 fs/namei.c:2852 fs/namei.c:2877)
 filename_lookup (fs/namei.c:2906)
 vfs_statx (fs/stat.c:367)
 vfs_fstatat (fs/stat.c:391)
 __do_sys_newfstatat (fs/stat.c:556)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

Check ReparseDataLength against the fixed symlink fields before reading
them, mirroring the guards the sibling reparse handlers already use, and
report a malformed buffer through the new
smb_eio_trace_reparse_native_symbuf tracepoint.

Fixes: 5de254dca87ab ("cifs: fix crash querying symlinks stored as reparse-points")
Cc: stable@vger.kernel.org
Reported-by: co+4157b6e126521082@bugs.sh
Assisted-by: LLM
Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
---
 fs/smb/client/reparse.c | 8 ++++++++
 fs/smb/client/trace.h   | 1 +
 2 files changed, 9 insertions(+)

diff --git a/fs/smb/client/reparse.c b/fs/smb/client/reparse.c
index 8a1b9e8be5ba..99bd67be0db1 100644
--- a/fs/smb/client/reparse.c
+++ b/fs/smb/client/reparse.c
@@ -1011,6 +1011,14 @@ static int parse_reparse_native_symlink(struct reparse_symlink_data_buffer *sym,
 
 	/* We handle Symbolic Link reparse tag here. See: MS-FSCC 2.1.2.4 */
 
+	len = le16_to_cpu(sym->ReparseDataLength);
+	offs = offsetof(typeof(*sym), PathBuffer) - offsetof(typeof(*sym), SubstituteNameOffset);
+	if (len < offs) {
+		cifs_dbg(VFS, "srv returned malformed symlink buffer\n");
+		return smb_EIO2(smb_eio_trace_reparse_native_symbuf,
+				len, offs);
+	}
+
 	offs = le16_to_cpu(sym->SubstituteNameOffset);
 	len = le16_to_cpu(sym->SubstituteNameLength);
 	if (offs + 20 > plen || offs + len + 20 > plen) {
diff --git a/fs/smb/client/trace.h b/fs/smb/client/trace.h
index b442cccd1530..c78bf6513600 100644
--- a/fs/smb/client/trace.h
+++ b/fs/smb/client/trace.h
@@ -89,6 +89,7 @@
 	EM(smb_eio_trace_reparse_native_len,		"reparse_native_len") \
 	EM(smb_eio_trace_reparse_native_nul,		"reparse_native_nul") \
 	EM(smb_eio_trace_reparse_native_sym_len,	"reparse_native_sym_len") \
+	EM(smb_eio_trace_reparse_native_symbuf,		"reparse_native_symbuf") \
 	EM(smb_eio_trace_reparse_nfs_dev,		"reparse_nfs_dev") \
 	EM(smb_eio_trace_reparse_nfs_nul,		"reparse_nfs_nul") \
 	EM(smb_eio_trace_reparse_nfs_sockfifo,		"reparse_nfs_sockfifo") \
-- 
2.43.0

