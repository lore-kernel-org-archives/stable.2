Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627620;
	b=bJlBJhZHjyNsgBPGxYqn9w3JHORRbdjYVzYnjIQlZumu8oNiEH0wAWIMsN9feDPnTPJY
	 eMQcOsBbnO+XH4JAdv2ixNc01MItLp1Wbl9ltF6xN6uwvGf4oTzGKc4JqPULjCa1SF3Tu
	 wgD8soS+RvMC6JZcBowPF0PA12bri1lzYw4SYWSN9q5ZkgxyFRM8IFJBbTrEZySOwfUnD
	 1a3752Rtu/vyTQ5aqVCleRB7avDgX470NhJCC7h7N5Bv6pRyPnQ7bKWTHtqms22kDTO9U
	 YNniia07N5LTAasAQiOVKvYaKYeghIuJiGVPZW91AHEGuizP0K6gEZ4TWk8S4DpygFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=IlXFwJrDFdBllVarkXZZHW+eMlQuJkqBH/savRZbK34=;
	b=lo1+wTP9p+LLmVnpLXhV0PVLn8Gd6GT6sCDB2juj5IyMBEwdsqkZjvLBCqX168b/i1Uf
	 CzITBuvHZLA2vHQEwE+kordOJDKgMLcHE00l9VgnXjHhyb3VGpWzJPgSA/GP4bAabPL1h
	 ZRBfQQAP1NTpJL1y5HoCRsoHK5Bo2s7jmQFVaW0myduNykixy5sRikw6Xln9+sAcJSdLQ
	 TTy+wirhd19FBB2DjM5IVgyz8mTb3K2yVrJ8/bCdff9Ptwg/dDtCYw5FawVi+MTorlsOM
	 yPJI1xME0o958l7ZdP8ynfbKpmdNuZROcCUE8gBU8eDHRdUpf4s7Ut4DVCm7NT596bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+juvxeA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5268C606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 07:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5268C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+juvxeA
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c521de65d01so469279966b.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 23:13:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796627619; cv=none;
        d=google.com; s=arc-20260327;
        b=TxK7CWikBbm8HQpgsdpy2z/7uNjOqjYis16P8xzjWIm0qq+ryKfn0Wj36mx1+eIoIo
         t0zu80PERuYGGLAEWPlq1XgLNZAAGsKz0x8YbAUwqdrdLzuT5Ov+MTnS6MC07ppqJxPm
         NqRNSZKydyH5PEZtIZ+Bode7vQA9mzSFjJXR6tVhO0WkehO9oisEMgro/r/27ryM1pns
         rXHS7P+LmMogYDWWc7+BSZ+kzYq0EeERk8wUMu/OMFpiAhRSFQHQwvFSbJubDkd5l3Ax
         LsC4o5KguAVXqr+/ngwNVh7fIysOcSNc+w+34QfQFVwhnTecRGCv+Cb9/i0cbACKMq4o
         e/Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IlXFwJrDFdBllVarkXZZHW+eMlQuJkqBH/savRZbK34=;
        fh=KwtLwrXKgQNotnoXTrhqtRvgZOcde+jGZ4rllfKfTdM=;
        b=ej5y4ZOJxW39/tsRJ8uzx0V2Eq5PKth2nE/O2sKTR5O9Di9Gmlw91s0ITcjiDTKYT/
         UGOKKPAzortflHFa5AwjrmsmjdBmq8wt/DkdCfnT1ZB4TXl1BFLNfGx7tgL9SWCoOkaz
         4JpLO/jcbRdV0/Jcv3w74qebRMuetxjWhESBfunJp9uXBfXooKoNARWoLSuO0QvgYObP
         T7bVYZsDy+7pWUJXYbHN8k2Eo4PNITgxA5PiUjTyxNZd+oYrAKmXxXHWriRtb3kAEl/C
         YqgQ+AepwbLV9IXUkoVX9g1ycS5UYXyb2pGdSE0JxJenZA6ZGBX0SRaRLgUAH+Imqygz
         cf8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796627619; x=1797232419; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IlXFwJrDFdBllVarkXZZHW+eMlQuJkqBH/savRZbK34=;
        b=Q+juvxeA1v6JGNJVf1RBQ15acPhGx4ggkO67+9t0N+AqNI7y28HEX4qLgjgMYAnDhq
         6WmJ5dgDCoa3odEi3gT6JD8cE1yv4QXjXhM1g+YEvdiOwnuvjmN6mMsbavGgeBmTTIul
         qVRFvuLEnhKKfYB645jiwzKxgRzJxyKokgRABZp7L3E+YIwlYbKuNdUOirLHNPZgnRsi
         DmQE15jr14vcWiGNR7fP+KPLTuzu7CUl97nC3C9dr0NbVwqBvvI6EJ35chw2Bar8jRzu
         KHRWJIKI05siaXMuWZ9WUYls63+EZBY+5Q6ntFzMdNEWJFcNyOnTxnVD60sCGJnBsPI4
         ZR6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627619; x=1797232419;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IlXFwJrDFdBllVarkXZZHW+eMlQuJkqBH/savRZbK34=;
        b=LtFw7COf2wtXLAe8+lJEeU4Z6j1DMkEdnWZ5VNH1LMd4F1Yprw3uBX0dtmcT7l8sd2
         FMG0hf12akHKWBlet7SyCQ4RTkNZWtGFWH/GjYeB4C/4Sh4fv1bo3JCkG9cPOBsljup7
         7kCjnIKDuOgZ1hVsyLJe8UUQKOTUN8ujlmqBeotdVGUlr/qhV/M9Dt96oItIsVLfXHqO
         ynxmq4UgX6NgQ6pqnL7M66yotmeL/9ZAItkySv8ZlRzjhgvfJuLjEB2BcM0ERmsEZ1UJ
         8f5RwkqqKi/K403TRFhEMP/IMSDfBBivBjKrD6MVHook+7vhSGOqARq7NDogoEw0YJe/
         jFjg==
X-Gm-Message-State: APuU4Z/958Hmosy0aPqZfTbyn4/Fb4tWsh+sCAeLWepeoNMe8fW1KXYT
	GCRLWzymnRw7kSFS7o9GRWb+A/rewQPQzOBvnJjzp8qPRLMGcg5GD8MFIl+HDk/ehO8UA4YXWGR
	KcZiYfaBU1gBs0jc8EFxaQAL7A8c59nUqNA==
X-Gm-Gg: AZFdTZfco8MMzXVAu64ZRMnVedeaVcHtd73xvD+SSvvjI3N1buySRpV1IpPOoP7Etlc
	Z0stzwnnjUEK35G7+nieCA1DhhI/rvzxGhjo3WDqPyqueK/A7VYOoRqUWmKpvqisjdRq1FZkzTx
	fawIJr/GHrhUkq3jcDRrmrCjDmdbkg0Qu/kHCkAmIgl65/a3jF/yNC/W6Ejx5pnR+rbmInKKyi8
	XZVmLufC/u/mOSBvep9ZC/2yxLYriv3VRlDU1WRig+JyLGBtfAV4ar3otK3oYo0BBfLXM54AN6z
	6blr3OfBhVJTj2vp6dTG6++t4d/+GEz8CjDlKP3KdF+p8d1F/kUhxk1jCzj1shr2Bo3I98Dda8F
	uGlE/39lIiXLMF8N4aaEuhqexw97VpM/L3RdDkujZQtW6lKtOtGJQXi2l/5Ib
X-Received: by 2002:a17:907:841:b0:c51:f492:3396 with SMTP id
 a640c23a62f3a-c52624cea91mr558967866b.19.1796627618579; Sun, 06 Dec 2026
 23:13:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 23:13:38 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: zhiyuanzhang912@gmail.com
Date: Sun, 6 Dec 2026 23:13:38 -0800
X-Gm-Features: Aa3M54r4cEnVsnwMCdpOl52fFViRpPHUmY4gF3gs6nXNbZ_ovCSazpfyY3-j3xg
Message-ID: <CAPzyDVAi-yLd3BO-c1qTMhLA0RB2Ah9hJ3mBhXt2Ovqk=end7Q@mail.gmail.com>
Subject: [PATCH 6.1.y v2] ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when
 write_end fails
To: stable@vger.kernel.org
Cc: sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

commit 5158f371faceb185235ba42882e67a840cfd7f48 upstream.

syzbot reported a kernel BUG in the ocfs2 write fault path:

  (syz.0.17,5578,0):ocfs2_write_end_nolock:1945 ERROR: status = -30
  kernel BUG at fs/ocfs2/mmap.c:106!
  Call Trace:
   do_page_mkwrite+0x147/0x310 mm/memory.c:3879
   do_shared_fault mm/memory.c:6145 [inline]
   handle_mm_fault+0x1a53/0x3750 mm/memory.c:6943

__ocfs2_page_mkwrite() calls ocfs2_write_begin_nolock() and then
ocfs2_write_end_nolock(), and uses BUG_ON() to assert that the latter
returns the full length.  But ocfs2_write_end_nolock() can fail: since
commit 7f27ec978b0e ("ocfs2: call ocfs2_journal_access_di() before
ocfs2_journal_dirty() in ocfs2_write_end_nolock()") it gets journal
access to the inode buffer again, because the handle may have been
restarted since ocfs2_write_begin_nolock().  That fails with -EROFS or
-EIO once the journal has been aborted or jbd2 has seen write errors
on the device.  The syzbot reproducer gets there by shrinking the
backing loop device to zero with LOOP_SET_STATUS while writing to a
shared file mapping.

Handle the failure instead of crashing.  ocfs2_write_end_nolock()
leaves the mmap folio locked, because ocfs2_unlock_folios() skips it
when w_target_locked is set so that it can be returned with
VM_FAULT_LOCKED, and do_page_mkwrite() does not unlock it either when
->page_mkwrite() returns an error.  So unlock it and fail the fault;
the faulting task gets SIGBUS, like for the other errors in this
function.

For an mmap write ocfs2_write_end_nolock() returns either len or a
negative errno: inline data has already been converted to extents by
ocfs2_write_begin_nolock(), and copied is equal to len.

The BUG matters for local mounts, where the filesystem is expected to
go read-only and keep running after a journal abort.  On clustered
mounts ocfs2_abort() panics the node anyway as soon as it notices the
aborted journal.

Link: https://lore.kernel.org/20261111023444.22688-1-zhiyuanzhang912@gmail.com
Fixes: 7f27ec978b0e ("ocfs2: call ocfs2_journal_access_di() before
ocfs2_journal_dirty() in ocfs2_write_end_nolock()")
Signed-off-by: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+42984127d45ad96219de@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=42984127d45ad96219de
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: yangwenfang <vicky.yangwenfang@huawei.com>
Cc: <stable@vger.kernel.org>

[Backport note: use unlock_page() instead of folio_unlock() on this branch.]

Signed-off-by: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
---
Based on v6.1.193. Built and booted on x86-64. A MAP_SHARED write
test on local OCFS2 passed sync, unmount, remount and readback.
Error returns were checked with a userspace stub of write_end and the
page lock. A live journal-abort test was not run.

 fs/ocfs2/mmap.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/mmap.c b/fs/ocfs2/mmap.c
index b9c4d3813563..5978c34ea43c 100644
--- a/fs/ocfs2/mmap.c
+++ b/fs/ocfs2/mmap.c
@@ -103,7 +103,17 @@ static vm_fault_t __ocfs2_page_mkwrite(struct file *file,
 		goto out;
 	}
 	err = ocfs2_write_end_nolock(mapping, pos, len, len, fsdata);
-	BUG_ON(err != len);
+	if (err != len) {
+		/*
+		 * ocfs2_write_end_nolock() keeps the mmap page locked so
+		 * that it can be returned to the VM with VM_FAULT_LOCKED.
+		 * On failure nobody else will unlock it, so do it here.
+		 */
+		unlock_page(locked_page);
+		mlog_errno(err);
+		ret = vmf_error(err);
+		goto out;
+	}
 	ret = VM_FAULT_LOCKED;
 out:
 	return ret;
