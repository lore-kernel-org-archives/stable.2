Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340408;
	b=qKzs3kSAKNIU1FrdG8vA/jYgl3jLNToYig1MACnPmfceadtcHMewmFfay568yDk25hCM
	 kF41LtYiJPSN7IrKdF8L+3rHh+/obkwS1w3TOJ7OCgi5HY0VtdsWX+RCBJg3Htv9kPU9b
	 X6jh3uYrgwS72eG5jOe1UnA8AXdHF2HCmZzA12WTMIgDoeee9YPaG/BuE+B9y8rswafDq
	 6BkygDM4Gtnf/eGF7AIp/zNVkqFuY2fM3BKW6+5RCLaArljWhIctvpLB5adzVD5E8rrlQ
	 9WOvcfNjRYEH/52+5pfMD6u77IhpuqfJyYaCuBO45hnaNrWjweh0RpKBqppcT4LyPMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340408;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x1fluuboo/ZO8RM5hmdI3hAAAcWRN4TGXDsztELrNz4=;
	b=CK1QBzkUv2d6Awpj4J0ZONfQnkyM5qhHZCAQpZ+bNnHy8US5k1+so/dpG3AU3gLj69FK
	 2KtPH4lRBJSqxwBG7lxEizA0Byn+RXlsBPhJDrwhvDJ8ySCadW2LWTwxGZFv3i3OJWLZY
	 bDyTfG+CanW7Vx9diCFu8Pa9NaRvOXwKobTMYNurFIO7yhNWBdGiISZoarZqNM7HK4UCY
	 cogW230jXSS359BnoPYAE/3gpQgQezxItYeE/Q2j6p71O3yuZepNdv9ung17f1RZUVwcB
	 E5mWY30BkpCiQ1C+r4TL2LVpDBAVU2FTmmEUEv/zKpzefDSR16gF+/Jq1kkYwOmyLMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0ckyQCYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B106606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0ckyQCYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3F81F00936;
	Tue, 15 Dec 2026 13:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340408;
	bh=x1fluuboo/ZO8RM5hmdI3hAAAcWRN4TGXDsztELrNz4=;
	h=Subject:To:Cc:From:Date;
	b=0ckyQCYnT/rjMULpCBlmTCakQD6gIBeu13b85ys3EPRJEBCEybeVzxeSnup6d7WDQ
	 Ct8oCud1tGkPdoVv52J0q4zf2fgwaewDJlm8+0SIpR86lwm9ZAh7loG5vyuPMBpwus
	 Md1ppKMBzuJp0jhlzUAyNKV0CRH05z2zo4EMFlRA=
Subject: FAILED: patch "[PATCH] rust_binder: use u64 for node and handle reference counts" failed to apply to 6.18-stable tree
To: aliceryhl@google.com,gregkh@linuxfoundation.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:06:41 +0100
Message-ID: <2026121541-possibly-kiwi-299e@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121541-possibly-kiwi-299e@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 89f33682b2c34b12b3a7a549ba94a808f0c7c98d Mon Sep 17 00:00:00 2001
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 26 Nov 2026 09:53:44 +0000
Subject: [PATCH] rust_binder: use u64 for node and handle reference counts

On 32-bit platforms, node and handle reference counts currently use
usize, so an unprivileged process can overflow them using repeated
BC_ACQUIRE or BC_INCREFS commands. This triggers an overflow panic when
overflow checks are enabled, or wraps around and corrupts reference
counts when they are disabled. Thus, use u64 for node and handle
reference counts to prevent overflow, and saturate the UAPI counts
reported via BinderNodeInfoForRef at u32::MAX.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-32bit-fixes-v1-5-22fc21baf6f8@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/android/binder/node.rs b/drivers/android/binder/node.rs
index 1f2bab6e589f..b77464adbf2c 100644
--- a/drivers/android/binder/node.rs
+++ b/drivers/android/binder/node.rs
@@ -135,7 +135,7 @@ fn node_done(&mut self) {
 
 struct CountState {
     /// The reference count.
-    count: usize,
+    count: u64,
     /// Whether the process that owns this node thinks that we hold a refcount on it. (Note that
     /// even if count is greater than one, we only increment it once in the owning process.)
     has_count: bool,
@@ -391,7 +391,7 @@ pub(crate) fn update_refcount_locked(
         self: &DArc<Node>,
         inc: bool,
         strong: bool,
-        count: usize,
+        count: u64,
         owner_inner: &mut ProcessInner,
     ) -> Option<DLArc<Node>> {
         let is_dead = owner_inner.is_dead;
@@ -488,7 +488,7 @@ pub(crate) fn incr_refcount_allow_zero2one_with_wrapper(
         }
     }
 
-    pub(crate) fn update_refcount(self: &DArc<Self>, inc: bool, count: usize, strong: bool) {
+    pub(crate) fn update_refcount(self: &DArc<Self>, inc: bool, count: u64, strong: bool) {
         self.owner
             .inner
             .lock()
@@ -501,8 +501,8 @@ pub(crate) fn populate_counts(
         guard: &Guard<'_, ProcessInner, SpinLockBackend>,
     ) {
         let inner = self.inner.access(guard);
-        out.strong_count = inner.strong.count as u32;
-        out.weak_count = inner.weak.count as u32;
+        out.strong_count = u32::try_from(inner.strong.count).unwrap_or(u32::MAX);
+        out.weak_count = u32::try_from(inner.weak.count).unwrap_or(u32::MAX);
     }
 
     pub(crate) fn populate_debug_info(
@@ -802,15 +802,15 @@ fn debug_print(&self, m: &SeqFile, prefix: &str, _tprefix: &str) -> Result {
 pub(crate) struct NodeRef {
     pub(crate) node: DArc<Node>,
     /// How many times does this NodeRef hold a refcount on the Node?
-    strong_node_count: usize,
-    weak_node_count: usize,
+    strong_node_count: u64,
+    weak_node_count: u64,
     /// How many times does userspace hold a refcount on this NodeRef?
-    strong_count: usize,
-    weak_count: usize,
+    strong_count: u64,
+    weak_count: u64,
 }
 
 impl NodeRef {
-    pub(crate) fn new(node: DArc<Node>, strong_count: usize, weak_count: usize) -> Self {
+    pub(crate) fn new(node: DArc<Node>, strong_count: u64, weak_count: u64) -> Self {
         Self {
             node,
             strong_node_count: strong_count,
@@ -851,7 +851,7 @@ pub(crate) fn absorb(&mut self, mut other: Self) {
         }
     }
 
-    pub(crate) fn get_count(&self) -> (usize, usize) {
+    pub(crate) fn get_count(&self) -> (u64, u64) {
         (self.strong_count, self.weak_count)
     }
 
diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 9c0325301d4c..14289655c007 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -231,7 +231,7 @@ pub(crate) fn update_node_refcount(
         node: &DArc<Node>,
         inc: bool,
         strong: bool,
-        count: usize,
+        count: u64,
         othread: Option<&Thread>,
     ) {
         let push = node.update_refcount_locked(inc, strong, count, self);
@@ -579,7 +579,7 @@ pub(crate) fn debug_print_stats(&self, m: &SeqFile, ctx: &Context) -> Result {
 
         {
             let mut refs = self.node_refs.lock();
-            let (mut count, mut weak, mut strong) = (0, 0, 0);
+            let (mut count, mut weak, mut strong) = (0usize, 0u64, 0u64);
             for r in refs.by_handle.values_mut() {
                 let node_ref = r.node_ref();
                 let (nstrong, nweak) = node_ref.get_count();

