Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344732;
	b=TuKAG61v8xtttOJc1uBnxJFBacLdcWPsgBmDvpBjWYO74Cn1TdcZHSVSV/sajjzysYrC
	 zejPOWqkzfi+uCfYXu24iUk13X3eaw4qlWtlD8YVnSxDlQyP3b4yv3tfYqZR5+QcrYUaa
	 W2iCrNTAyUKejnd67aQgu5hb4Khwwl5GajLOAvvxHGZ0HcjVTSf3c8c0bOleoF2/lq2TZ
	 xm122R2B7scRI0kXNWpWJnBTC6eh3pyDqZzStPFmxuawselOD5HlhyU5nAdIZvOcczyi5
	 EC7H4x3Vx1Zn7qnOiYNhDpYMRmhWMiG7qYj2oY6yxdfcsGYTwsOfDjS87sGBMPzMI4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Developer-Key:X-Developer-Signature:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=WHSTwKpmB5Zv1UUHAcmXmWvPD4PLzHKVo9ER9yL2ImY=;
	b=42eZ0MYAuVteufWAtaI9B/VtT9kUx5tpn53jnNgNMFo16vC16LkQdGX7MDac12mVYA1s
	 lOZs6AksCKPs0f86827X+qCeeWfmy9T5XZHvPLD11tEAN93foYx+3NnTISMhi2hfXJcpA
	 KuiOGm/UeDnnh+U2VCbhqufQ8q+6S5igPRuAmv96OaZq4kiI2tWW8lJ3bCFRhBB2pcrbD
	 sFV1j04oIkyNuniKKgPSLwvLNEE54xmjzBhI46wEwxnjJJec6qZNtt2YEteBqIvTJkGDg
	 npyDUDAJJdB0sjthNyuOig1aKz6xZdBo6LYff4MEzOIQLEPsGqyWpw1d5OBBdtjLpXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNLeF1PW;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF39606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF39606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNLeF1PW
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4903fc8537aso640293f8f.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797344730; x=1797949530; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHSTwKpmB5Zv1UUHAcmXmWvPD4PLzHKVo9ER9yL2ImY=;
        b=aNLeF1PWkVRtQIfo5nwn6EgYw3sbJx6r4IknwN6qGQ4WJRexQI/EVRmtnAuIRMA33y
         3LlrMAO9yaVdZyQRRhIDZqMExI9vzDpTol5bXNcPKO6B0DHJw9SukvYsvY7atJ3CbxdM
         O4si8hqkxF5KOXHNK4Z8HLHPgpxsfqDoxu3r/3Yf3TNZ43aXCUxS1tlHoKh6maB5Kmag
         D15wkHh8PrI9cE3Y2qnd9B7ayjyGWMEjmCnvceffTgxNCAIkIMeYzGz32l5oRFntI2MX
         U8d1vF8ohaiT/7rQLmHDzntcPT4YT1y6LsAyjcdqfBcQgVXOmaKz64UIAbe7JqFJKqo0
         3I0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344730; x=1797949530;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WHSTwKpmB5Zv1UUHAcmXmWvPD4PLzHKVo9ER9yL2ImY=;
        b=Is/LLV2IQPxkbKhG32/qgn8OdJospxlnp1PFDmXGIClkaW7VzS29PfmPwcPKTK2a21
         A/AHxWjX09bi4t3fzJcKfkJw2iLogff2kFG23whdry5Em+70Cey+DzlbhPzL/T/E/ZEp
         5/mOzsMKca7OvvF/DFoPFZ8Hm8mGGsRt2PpZGLoDf8OVnSHAd8KYohGW7DnqBtvy0p4z
         PZ3w+xM7lyjVhNJ1z+pvSyEZ9+q/229wHjNOdkkU96tqx8KdIE+5H5B8buf5lb3kPeXS
         apltjxHMQctXTjvBE8M4sYXCyfWT89NdYSkadNkNQ7zVn2/T+K+R5AsJvp3FCMY/gHK/
         dOgA==
X-Gm-Message-State: AB4q+uFRtjWHeXAXcKvubxwUGaHI9hAYRBOYex21lxbz7ReX+WK9ou3m
	7ZrJbvZyV/vmI1YzN0bWwzO/e9L4HTweBsdBDEwpKEPWWiLNjC7JnAwJkoFd1lveVA7YiZFjFM5
	NViqMFxIvbZKh9kZ8EjpzTyhCNnmcvDrR/X/3lwoOWp7PXYR0cemTNT7MXxtgavThSsZz6soknJ
	i1H0sdaGmr2zAZR4N00/n9qGutiHkbLCwq+jNHQYJDvLnjXXzotKRq
X-Received: from wrjn17.prod.google.com ([2002:adf:e351:0:b0:48d:f857:4141])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1d2a:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bd8c4ec38cmr39981085e9.23.1797344730072;
 Tue, 15 Dec 2026 06:25:30 -0800 (PST)
Date: Tue, 15 Dec 2026 14:25:28 +0000
In-Reply-To: <2026121541-possibly-kiwi-299e@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <2026121541-possibly-kiwi-299e@gregkh>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=4928; i=aliceryhl@google.com;
 h=from:subject; bh=SsD+5Ux7WObVWqy6a4MUqRAOt/jn11fSMCwtQY9X2N0=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrIU2HpoRM12ltkZpcAfMkWQbTsp+tAnlfMQO1x
 FrABZBy7ZKJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayFNhwAKCRAEWL7uWMY5
 RlCmD/9KHxTIIG6Hhv9YMmWsNosOuVjHaeXt/7BoUeVMBCo/l3PGKJ0JDXsP41USu2pojrz4nsk
 2GQtaH+eFwvoQQNpVN/1fCVKa6AgezGwO7dQ6DG2XSp0zOmtYbxemwwF5OC70fnbjtPa6cLcduy
 dXi8fkfx0ArckyZX57dPOvZ93/4Jvefc7AOA5hh1fjkfVqP3WeS/bhbxghSm+085bDqQTYC+IQ1
 xwzMNW+LMlvzLPRu1fthcxw1QJOjJUgNpgdbNGGrtA1gtfdfEDGLZCXi5iDlZNJB/5N32EBNait
 3asA0FKi4HymmVAnt1KMyW/SiXKRksXaP63zo4C+ijr/En2i63+SulgB5gIstYv2tiSeDHC1CL5
 PrE7tJ4x6E90rGJRPVXemOYuIZAeTiP9OTd2DDp+lVJo6iVpZ6SC7+OO+fcTXB7U4ncin+k3Yug
 RuaWWCWSa2OMv29eVUuYQrnDlibgKbJ/RYmYVzE58/gymOAUPTCbkCkw+4LKIQ81ckD5VWge2ro
 H742TcipylCtuCNwfRIc4jKyy1I6d0QWdRcY8GmpJfdADj+dOgx16JnBDU2x+DYpOqNKaGluEP8
 f0poaXoUgYv0WKRJXv3L5XwDtWhV0Ua//LGxRWZ+Vt5GAfFhONJRA6IwdDF/crHMzmaWVzsxgR8 qhQH2tu0+wPGq1g==
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215142529.3132797-1-aliceryhl@google.com>
Subject: [PATCH 6.18.y] rust_binder: use u64 for node and handle reference counts
From: Alice Ryhl <aliceryhl@google.com>
To: stable@vger.kernel.org
Cc: Alice Ryhl <aliceryhl@google.com>, gregkh@linuxfoundation.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

commit 89f33682b2c34b12b3a7a549ba94a808f0c7c98d upstream.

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
[aliceryhl: resolve minor conflict in node.rs due to `as _` vs `as u32`]
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 drivers/android/binder/node.rs    | 22 +++++++++++-----------
 drivers/android/binder/process.rs |  4 ++--
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/android/binder/node.rs b/drivers/android/binder/node.rs
index ee798e9d6c69..2220688660c3 100644
--- a/drivers/android/binder/node.rs
+++ b/drivers/android/binder/node.rs
@@ -126,7 +126,7 @@ fn did_push_strong_zero2one_wrapper(&mut self) {
 
 struct CountState {
     /// The reference count.
-    count: usize,
+    count: u64,
     /// Whether the process that owns this node thinks that we hold a refcount on it. (Note that
     /// even if count is greater than one, we only increment it once in the owning process.)
     has_count: bool,
@@ -371,7 +371,7 @@ pub(crate) fn update_refcount_locked(
         self: &DArc<Node>,
         inc: bool,
         strong: bool,
-        count: usize,
+        count: u64,
         owner_inner: &mut ProcessInner,
     ) -> Option<DLArc<Node>> {
         let is_dead = owner_inner.is_dead;
@@ -468,7 +468,7 @@ pub(crate) fn incr_refcount_allow_zero2one_with_wrapper(
         }
     }
 
-    pub(crate) fn update_refcount(self: &DArc<Self>, inc: bool, count: usize, strong: bool) {
+    pub(crate) fn update_refcount(self: &DArc<Self>, inc: bool, count: u64, strong: bool) {
         self.owner
             .inner
             .lock()
@@ -481,8 +481,8 @@ pub(crate) fn populate_counts(
         guard: &Guard<'_, ProcessInner, SpinLockBackend>,
     ) {
         let inner = self.inner.access(guard);
-        out.strong_count = inner.strong.count as _;
-        out.weak_count = inner.weak.count as _;
+        out.strong_count = u32::try_from(inner.strong.count).unwrap_or(u32::MAX);
+        out.weak_count = u32::try_from(inner.weak.count).unwrap_or(u32::MAX);
     }
 
     pub(crate) fn populate_debug_info(
@@ -771,15 +771,15 @@ fn debug_print(&self, m: &SeqFile, prefix: &str, _tprefix: &str) -> Result<()> {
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
@@ -820,7 +820,7 @@ pub(crate) fn absorb(&mut self, mut other: Self) {
         }
     }
 
-    pub(crate) fn get_count(&self) -> (usize, usize) {
+    pub(crate) fn get_count(&self) -> (u64, u64) {
         (self.strong_count, self.weak_count)
     }
 
diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 7e2e8427c5fa..7f534599ba6f 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -219,7 +219,7 @@ pub(crate) fn update_node_refcount(
         node: &DArc<Node>,
         inc: bool,
         strong: bool,
-        count: usize,
+        count: u64,
         othread: Option<&Thread>,
     ) {
         let push = node.update_refcount_locked(inc, strong, count, self);
@@ -551,7 +551,7 @@ pub(crate) fn debug_print_stats(&self, m: &SeqFile, ctx: &Context) -> Result<()>
 
         {
             let mut refs = self.node_refs.lock();
-            let (mut count, mut weak, mut strong) = (0, 0, 0);
+            let (mut count, mut weak, mut strong) = (0usize, 0u64, 0u64);
             for r in refs.by_handle.values_mut() {
                 let node_ref = r.node_ref();
                 let (nstrong, nweak) = node_ref.get_count();
-- 
2.56.1.987.g2ec0ab4260-goog

