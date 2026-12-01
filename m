Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141832;
	b=yNs4Ssdw/KWmaFY7OnR4j/Z9sxDyyZ5kljvpVTKwciUPqHCy5wvtBEVyS7pUZ4G7cDrf
	 Ut7gXrPkcGKTnc5XX8NO+kJ6KfU8gq330AVDQBCUb46caafLkpXBgSdwscVhWreLA806P
	 6EP1NFaX+QEkxMWCh6X5YwlBOC/FNqTivUNI9l6NUaSO/aApO9p8nfEP9pj8O7BdZy0m4
	 2vloedapGFncr/S3ldzJiDxtindPJoc4tZTn8MGbv1CixZBStjsHT+uJt9tU21i/WdGcE
	 2HEG3JgaCnO3eZ+mkOHey9HJ8chdngf/44Npo3XfkciV7tXIpddD8AkEYNXWydeoCrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Riyxnq/j95EFIBYX7Z8A3ptRsZgw9tCBmzs9In3jyX4=;
	b=nYhlxvy9IsM3FeFTKVkEoYjpz4+zF4Vne0sLGvOba6Gbz3LeioY2zxuO6lYupg/8LmV/
	 B07AjL0dqypjFFf1YRrl/hFmq5K+3WPsvVxv3e7r47CTim4EU5nETibWKcINuHiguWTFV
	 YYMJAz0S+0uTYqsqGfDqmQ6stq+LwvScii+8sk1Jk5jV3NFHeTF7XKpHrKf+UgNF8i723
	 nBCxIY7/sqIgeB8twEK8Ex7vZy3aRmwSDMbCTQrGJ7W8oUad47e0Ki7hZtD38WhKTDH04
	 DECn7n3dttCeMgJo5HVLXiQzPhsmy1BBA6ClBx6G4PeES5yqcN5GCY1IpC8uLVypnCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMd9vGo0;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A0D606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 16:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMd9vGo0
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso110632215e9.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 08:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141830; x=1796746630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Riyxnq/j95EFIBYX7Z8A3ptRsZgw9tCBmzs9In3jyX4=;
        b=BMd9vGo0nxNtt3qCFMP4VmDNSsHIJ5vQFUKxyk8LE1mM2GmjfV7Np/KxKOuNkHdPVm
         l9UYVbR548gia40KZEiI/FLi461oteiXj3cPBSXd7aCi+FxQaDwEekVqY/+wkGugYzWK
         yRQPPaJ9KXwkU8cBuuqfnsQ3J4hr2aLEKAhF1BPDfP5Fg7FAOiFylyRPmwIST0q4fMgo
         T+ocKVt+/cVKOwWwtg/Jb6joPKhWnuoVCTEkDkAc5aOWidKbIhSVnWKpAUMEI97nkhID
         s49MC4EDGoNS73n0hCrV4WWWom/iRiIA3sZUh4qcdWToQ5rM1qoaqajI1i307hVxSPK1
         cP3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141830; x=1796746630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Riyxnq/j95EFIBYX7Z8A3ptRsZgw9tCBmzs9In3jyX4=;
        b=fPCGL0UR8AVf5AUedCMv4By1BwKtIN50rkT+e9kRd/7QYkqisW09Ubg2fuoKUQdrbL
         L/dgJ771Pt5/OKT5nDM/TUzbxrQLDuiT3EsXHHcBG2gw9LKIFvSXX92ed04b2TFTsGK8
         8gR5k4gHqJQY7CWWPxP1tgbBiASTkKi1V2jn3o7sGXOEs+XGQKo15jmFoKUJmz2NYzeS
         5DC+mWFcCzCt88BkVuhR07tZXSfUQWgk4VOMm7s+lYRtOABvmrD2N1fcA9G/YKJfW/m4
         nVRDTFEYTB6IRx5Ot2qfEP7UE4jJ3ukVSAxXJaYWyaY4EjHEMAaZpizN1YO8oqwS8GrK
         tsPA==
X-Forwarded-Encrypted: i=1; AL+hErER+oQ7a/QUXM6xmgfJX99DKShBFXcz3uCMxhG4YRhfJST5VQBak+pUtlnFXODc7XPRbfS92ac=@vger.kernel.org
X-Gm-Message-State: APuU4Z820qnMp3NOFO8kHZuyAiadZsYfkLtAI1sR101c9MdESCo2vrKB
	AFxkOAk6+0/RH6aCqPZ7AOfe/eh5sA1O8KyhC6ZNbWWk+1+x0Jptpg7f
X-Gm-Gg: AZFdTZem+BFlwJrqTune5sBE99xUeRdPNClpRUanVjt7veL+dsp9TlFxbsh1i8OjoJ0
	oAIXRPYrwc7yRHkgtPhusHb5uodrgh0zHNRekIKASliYQlCMUbet7avHiv0zmpVSCswlJcL3J6i
	lxCOIpKjnAJRwHpWh+JSVRGCZvh2iVnu0hrQ8UoK/NQ58SqOdhOZ1sgK9GNMOCqF3oAI8Wy0ycQ
	Sz3cbYnytblAxaaa+mz5gl0oR3ydR6ABJJ7T9q+vrsu2bVchkNWIv1M7Kdbqxf7Odn08wS9ro8H
	gfZPmU0JvJC4rnMJdhfJp91Nq2iUC5cU/QGmrHY43HnofKuKF6ArX0fy3+QaoJuIsRd9C8AdbBK
	wV/1VfWH+77OagSadN49z1GTJ+ZdzhvSyDxM5rIgOV+O4Siihdiabo+UOY1inNnehVU1YEE/hN3
	STPln10UoTFsnnkUh0Vxa+cW9YY0G7UecgGm4yzaIbHfzYSoXpEHdqDx1pkjxZiA/ToTgU1xGWb
	CiEEO+IiCg+1+L2Jx7F8xDhcroeUHshBDrLA6poufQkPawnUQCFrzxoYHfu44f5Guc54y56/vIl
	BdO4KAGjb3zFJIQfPXlpgFkay4KN6yoalhzDexUK4BLd4/P2Eqt9YaH9/bnsECl4dTPtifTkJtV
	t+crU+OMWGx0maBa3E5Jw1DnoW83SrkiaQqz0i5vB5PxdTau6mS8410lnD45K7xqkVasgF8leQP
	qfRmNcuSzDWElp
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr823087145e9.18.1796141830069;
        Tue, 01 Dec 2026 08:17:10 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm705182455e9.0.2026.12.01.08.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:17:09 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>,
	stable@vger.kernel.org,
	yangqixiao <yangqixiao@inspur.com>
Subject: [PATCH v3] ntb: ntb_tool: accept hexadecimal addresses in peer_mw_trans again
Date: Tue,  1 Dec 2026 19:16:58 +0300
Message-Id: <20261201161658.6286-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit 21fbdc4d0b1e ("ntb/ntb_tool: correct sscanf format for u64 and
size_t in tool_peer_mw_trans_write") changed the format of the
peer_mw_trans parser from "%lli:%zi" to "%llu:%zu". Unlike %lli, the
kernel's vsscanf() parses %llu in base 10 only, so an address written in
hexadecimal is read as 0, the ':' in the format no longer matches, and
the write fails with -EINVAL.

This breaks the usage documented at the top of ntb_tool.c
("echo 0xADD0BA5E:16384 > $DBG_DIR/peer0/peer_mw_trans0") and the NTB
selftest. tools/testing/selftests/ntb/ntb_test.sh writes back the "DMA
Address" that mw_trans<N> prints with %pad, i.e. in hexadecimal. As the
address format comes from ntb_tool itself, the first memory window test
fails this way independent of the NTB hardware driver:

  Running mw0 tests on: 0000:00:04.0 /  0000:00:05.0
  ntb_test.sh: line 117: echo: write error: Invalid argument

Split the input at the ':' and parse both fields with kstrtou64() and
kstrtoul() in base 0. Both fields again take decimal, 0x-prefixed
hexadecimal and 0-prefixed octal, as they did with "%lli:%zi" before
that commit and as every other number ntb_tool reads does (kstrto*()
with base 0, or %lli). Unlike with "%lli:%zi", a negative value,
whitespace around a number and anything after a number (except the
newline from echo) are rejected; a malformed size no longer reads as 0
and unmaps the window. Document the rule next to the usage example.

Found by running the NTB selftest against a virtual NTB device in
QEMU; the fix was tested the same way: the unmodified selftest passes,
hexadecimal addresses and sizes are accepted ("0x1000:0x1000" maps 4096
bytes), and "-1:16384", "0x1000:-1", "0x1000:16384x", "0x1000:",
"0x1000" and ":16384" are rejected.

I directed an AI coding assistant (an LLM), which analysed the
regression, drafted the fix and this changelog, and wrote and ran the
QEMU tests; I reviewed and tested the result.

Fixes: 21fbdc4d0b1e ("ntb/ntb_tool: correct sscanf format for u64 and size_t in tool_peer_mw_trans_write")
Cc: stable@vger.kernel.org
Cc: yangqixiao <yangqixiao@inspur.com>
Suggested-by: Koichiro Den <den@valinux.co.jp>
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---

Notes:
    v3:
    - Parse the size with kstrtoul(base 0) as well, so "0x1000:0x1000" maps
      0x1000 bytes instead of reading the size as 0 and unmapping, and
      anything after the size is rejected (Koichiro Den).
    - Both fields now use base 0, as before 21fbdc4d0b1e and as the rest of
      ntb_tool; document that in the usage comment (Koichiro Den, Dave Jiang).
    - Describe the AI assistance in the changelog instead of the tag used
      in v1 and v2, following Documentation/process/generated-content.rst.
    
    v2:
    - Keep rejecting a negative address: split at ':' with strsep() and
      parse the address with kstrtou64(base 0) instead of going back to
      %lli (Koichiro Den).
    
    v2: https://lore.kernel.org/all/20261127154157.3541-1-kaynak.oguzhan0@gmail.com/
    v1: https://lore.kernel.org/all/20261126031506.165973-1-kaynak.oguzhan0@gmail.com/

 drivers/ntb/test/ntb_tool.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/ntb/test/ntb_tool.c b/drivers/ntb/test/ntb_tool.c
index 7a88014..7a0f497 100644
--- a/drivers/ntb/test/ntb_tool.c
+++ b/drivers/ntb/test/ntb_tool.c
@@ -168,6 +168,8 @@
  * root@peer# head -c 7 $DBG_DIR/peer0/mw0
  *
  * # Map outbound memory window/check it settings (on peer device)
+ * # (address:size; like the other numbers here, each may be decimal,
+ * # 0x-prefixed hexadecimal or 0-prefixed octal; a size of 0 unmaps)
  * root@peer# echo 0xADD0BA5E:16384 > $DBG_DIR/peer0/peer_mw_trans0
  * root@peer# cat $DBG_DIR/peer0/peer_mw_trans0
  *
@@ -926,8 +928,10 @@ static ssize_t tool_peer_mw_trans_write(struct file *filep,
 	struct tool_mw *outmw = outmw_wrap->mw;
 	size_t buf_size, wsize;
 	char buf[TOOL_BUF_LEN];
-	int ret, n;
+	char *addr_str, *size_str;
+	unsigned long val;
 	u64 addr;
+	int ret;
 
 	buf_size = min(size, (sizeof(buf) - 1));
 	if (copy_from_user(buf, ubuf, buf_size))
@@ -935,10 +939,20 @@ static ssize_t tool_peer_mw_trans_write(struct file *filep,
 
 	buf[buf_size] = '\0';
 
-	n = sscanf(buf, "%llu:%zu", &addr, &wsize);
-	if (n != 2)
+	size_str = buf;
+	addr_str = strsep(&size_str, ":");
+	if (!size_str)
 		return -EINVAL;
 
+	ret = kstrtou64(addr_str, 0, &addr);
+	if (ret)
+		return ret;
+
+	ret = kstrtoul(size_str, 0, &val);
+	if (ret)
+		return ret;
+	wsize = val;
+
 	tool_free_peer_mw(outmw->tc, outmw->widx);
 	if (wsize) {
 		ret = tool_setup_peer_mw(outmw->tc, outmw_wrap->pidx,
-- 
2.34.1

