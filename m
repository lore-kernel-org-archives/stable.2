Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098868;
	b=OYoabKKjKQmv8jcc19IbC1nWyJVlgCaWb3yvIg7VLDZ/6GLrq5E29dq599dmlYZWX2sb
	 kVoNPcadVpB89yEbnW4YB6l1AxahgAbPA7geN3JgaVr+ldXi9LKp/gDBHbBYRmD0MxQh3
	 XZ+RJssK6ZC9eZeM6ZDCwatKLFxNyg87v+wrve7gBrueq4dZk1NVLPTTdqBBgs8dDbFeb
	 MM3dmWx/GIlDqJ48THjfBYgIcU6RThejztwhjUIwlzFhFp/kUJ7VczKfqTENgPFhb02iR
	 yc7DcoJnXbYpMN3G2Iw6FvuheZsJgn0ZMiCPoH/AUzQGczDEj6XAlU2jNqXkwQkhc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nORWfMZSQQzuMDK5qharpXaPcx/h7IRWqKu23ER7IfU=;
	b=B1rnekXAdp4UUEv1hpkDoqhQX2S3DkJAeBPVBsRRLQuvfude36HiRnrEG3qLbiom/U//
	 1ktbFkjq1t+gAqJ0DnuRVhtV4GDA9RLznTxtKztqIl9tonRW8LKf6WXT2ELbZRRcrJfUZ
	 rj08KOvJzmVdPAVQyL/O07O79+LVlzJu2Vi3ea29TeWMf6czdpZVWbiqqsdZZ3ga0L6S8
	 TuY38PXFOaL+wCgmNBm3NNA/PvZi76qcpeoikx3lpADit/AzjqH2uNvsxywt0//cq9CC9
	 WqrH4bgoRURNvv7/f5lVfh8XJZJzdGY4y5Fnu/p4xjcnVe5pHgGx1c1JJxzOLgbHtFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvrI97SB;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59635606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 04:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59635606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvrI97SB
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1176374a91.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 20:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098868; x=1796703668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nORWfMZSQQzuMDK5qharpXaPcx/h7IRWqKu23ER7IfU=;
        b=VvrI97SBlnUUv1kbXzsNKfzeeJAgQV66UFRk1ZrMNxPdg1UcnkdCOHrlFaVFBEolQZ
         1HgZtMiGtcgFKtaUXJOCuUMQ+wDFgXRAu3F21ynpTpB6Qk5rkFEQKvmmzW6hcE8Uz+7N
         TsWbGSXEgcfqxK+NQXRQYS3aKqCLMt1/V8gQkmkJxkNkKj1gWrdgZE73xQ/iXOuL9J8Q
         VPIOBiYAzrOQqFX6ucT/IH0CTWefLzMgA+eUlUOmce2lzN1vdHcoN30b1VinKvdF2asW
         +IQGjUQhN5r20z3spzfaymKNLkiHzOPfN29FyFlGqv2ZEY1c+6uUPMcg5FDGvR+aTf08
         EXag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098868; x=1796703668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nORWfMZSQQzuMDK5qharpXaPcx/h7IRWqKu23ER7IfU=;
        b=HWGYMDwbBSjUGzkpVNkOrW05CuXhconbJuPd3Zf7iagGD/g/jlBMUbkTM6l1tLSL7F
         q72Rsle6jhQAyCB1CLrpZc6h2/p8fk71SGrQj7bQkp4WucMtD+LDrXLWM5Y9fyVB7BNi
         K1+257Cuom4fxhclIcubiFTn6GFFKDsd3tSMPlXnKvrJytwGNPPjwewbTFKYTW6lijxr
         Mb8TC0fgjLw00F4pMTHc73dwQo4sQJxlfbxso1zgRXa3LsilPl53vEEPvEQD+oJHn60H
         P9iTFTTF0hHJ5LlgJRRBTAw99tN540Nc/eaVOWAUSiBuLRt4XIDz1OPwjkHx/hN97GMN
         exsg==
X-Forwarded-Encrypted: i=1; AL+hErEXyAmBcAYiTRSD/ts31RPSlkArnFrEMECNMmW7yxPF4l57yJvEZ44n9ZeGU2tGzw2gKGNXvqI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vvYgPtWaZTqqJxLD9EuqMErgaO2tDVhD55SIpmj/2UUPFn2Cr
	w8p1JaCLv+YKsMXYPHXXaSD5xKyvStMOWu4XbeLeBJ2ac8N8JswjsASk
X-Gm-Gg: AZFdTZcc36d7G8wif+pTEjXBfrgG5wqOO3uwpvf9TpO2dEJa84ssu3v+/5QZVA/FPYu
	TxSkiXJkw81VkNHCXs17oQ+NCKdZREYEoV1dMPDsQwnKhLpq8WjYen7rd7jatNzO5qljdwSQHns
	sATvhkLHGLS2ex/GaiV6SnuKj/Zx9XdcSUAbwbxmSYbuFVnDvvdCdUFlsi/Td3OUMqmltu6dwGH
	TWfg2ucjgkNvJNsHOEPYGdOMmb+rYEV6YD3d8wjgz3mMvqhHVSMTip6fhP9QEbGfKezQv35G5f2
	rSmvaV/YBZwURNR8x0BQRbARvFGOFpboD9nBGPltJ/o8C7tfx6usjG7ghHIZW6AzsnNyuxVdIXg
	GNZUCVPlfL7UtdIyLXNpTZpG/x9FJWUlk9tt1Uv3XDTKvWkX946D+fWHX3mvY5zhq6+AtB0F45N
	ZCjmCLJN8MzfCUY6Ior7GVi4HWu9wa931uoUN08L4S+jyt5fRQdSISq7lC495iLGFgsYkm9UYis
	n54kguj9OsrLOVbX8uGnDCi08uDhbwM/oMv7rfnlyTtsbKjo6zJz60m1QReBlBMpqlfr03DeVwn
	Ht9pONYWpz5ivqmQnSnO48lANSvpfWmN
X-Received: by 2002:a17:90b:3f0f:b0:3a0:b312:1fbe with SMTP id 98e67ed59e1d1-3b41c9006d4mr50458549a91.23.1796098867432;
        Mon, 30 Nov 2026 20:21:07 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.215.191])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdec1168866sm9297127a12.25.2026.11.30.20.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:21:07 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	Vitaly Wool <vitaly.wool@konsulko.se>,
	Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: [PATCH v2] rust: alloc: reject non-online NUMA nodes in allocator
Date: Tue,  1 Dec 2026 12:20:38 +0800
Message-ID: <20261201042038.107187-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261120021633.12274-1-yusq77@gmail.com>
References: <20261120021633.12274-1-yusq77@gmail.com>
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

NumaNode::new() only checks that the id is in [0, MAX_NUMNODES).
NODE_DATA is allocated for possible nodes (free_area_init /
for_each_node). A never-possible id in that range therefore has
NODE_DATA(nid) == NULL, and forwarding it into
k[v]realloc_node_align() can GPF.

Node offlining does not free NODE_DATA; the NULL path is the
never-initialized case, not hot-offline. Checking node_online() at
the shared ReallocFunc boundary rejects never-possible ids (they are
never online) and also offline nodes, matching the C-side
warn_if_node_offline() policy for nonzero allocations. Leave
NUMA_NO_NODE and zero-sized free/realloc paths unchanged.

Fixes: 7760b6421b6c ("rust: add support for NUMA ids in allocations")
Cc: stable@vger.kernel.org
Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1263

Signed-off-by: Franklin-Qi <yusq77@gmail.com>
---
Changes in v2:
- Correct the rationale: offlining does not free NODE_DATA; the NULL
  dereference is from never-possible ids in [0, MAX_NUMNODES) that never
  got NODE_DATA initialized.
- Update the ReallocFunc comment accordingly; keep node_online() (rejects
  never-possible ids and matches warn_if_node_offline()).

 rust/helpers/mm.c              |  6 ++++++
 rust/kernel/alloc/allocator.rs | 18 ++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/rust/helpers/mm.c b/rust/helpers/mm.c
index b5540997bd20..b61e54e16d2e 100644
--- a/rust/helpers/mm.c
+++ b/rust/helpers/mm.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/mm.h>
+#include <linux/nodemask.h>
 #include <linux/sched/mm.h>
 
 __rust_helper void rust_helper_mmgrab(struct mm_struct *mm)
@@ -38,6 +39,11 @@ __rust_helper void rust_helper_mmap_read_unlock(struct mm_struct *mm)
 	mmap_read_unlock(mm);
 }
 
+__rust_helper bool rust_helper_node_online(int nid)
+{
+	return node_online(nid);
+}
+
 __rust_helper struct vm_area_struct *
 rust_helper_vma_lookup(struct mm_struct *mm, unsigned long addr)
 {
diff --git a/rust/kernel/alloc/allocator.rs b/rust/kernel/alloc/allocator.rs
index cd4203f27aed..9bd85f2d3163 100644
--- a/rust/kernel/alloc/allocator.rs
+++ b/rust/kernel/alloc/allocator.rs
@@ -101,6 +101,23 @@ unsafe fn call(
         nid: NumaNode,
     ) -> Result<NonNull<[u8]>, AllocError> {
         let size = layout.size();
+
+        // `NumaNode::new` only validates `[0, MAX_NUMNODES)`. `NODE_DATA` is
+        // initialized for possible nodes, so a never-possible id in that range
+        // has `NODE_DATA(nid) == NULL` and can GPF in `k[v]realloc_node_align()`.
+        // Offlining a node does not free `NODE_DATA`; `node_online` still rejects
+        // never-possible ids (they are never online) and matches the C-side
+        // `warn_if_node_offline()` policy for nonzero allocations. Keep
+        // `NUMA_NO_NODE` and zero-sized free/realloc paths unchanged.
+        if size != 0 && nid != NumaNode::NO_NODE {
+            // SAFETY: The helper only reads the kernel's online-node mask. `nid`
+            // is either `NUMA_NO_NODE` (excluded above) or a value in
+            // `[0, MAX_NUMNODES)` from `NumaNode::new`.
+            if !unsafe { bindings::node_online(nid.0) } {
+                return Err(AllocError);
+            }
+        }
+
         let ptr = match ptr {
             Some(ptr) => {
                 if old_layout.size() == 0 {
@@ -116,6 +133,7 @@ unsafe fn call(
         // - `self.0` is one of `krealloc`, `vrealloc`, `kvrealloc` and thus only requires that
         //   `ptr` is NULL or valid.
         // - `ptr` is either NULL or valid by the safety requirements of this function.
+        // - For nonzero allocations with a specific node, `nid` was checked online above.
         //
         // GUARANTEE:
         // - `self.0` is one of `krealloc`, `vrealloc`, `kvrealloc`.
-- 
2.55.0

