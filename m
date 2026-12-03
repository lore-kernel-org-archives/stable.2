Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292872;
	b=WveAD8X1eT59YPHFXCLk/kY4A93z9u17loctmJD0I19mUbM5K7KIOsXtxp8JZkuUlKKI
	 K1sbWsja7xussZ+Lm3ygNBeJl74im9qJMSXVONzRxWhYhCoSrw0AyAShSYuNpmwCGU6Sg
	 okTvOdaxZBJZ5kUUsdTGXRW7NapykxfXa163T7STicFjyew7SWjAAVGwj8R1ZdQ8QpXw2
	 FZ/169ffAIxZftApylryCjUXHgMMekTcfftq8fbP3bMERu6a+PlYJQktEk7o9aXLbHfSi
	 FVCQm8zBzmEKXSupEoULDqgWBoLpeLpHAq4Q8C/JiM/82U71ZgiEgL7KqSwN5lU7DAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292872;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+PWu9V9YfRMjy6PfB7JHOgtwSWGCo11Ei7kzI48N3Ag=;
	b=bEDc+l7qRJaYxkG7AvqfoTUPmKiy0SXEL0mgTu6oy0it3dHj+Fy6VbTVAT08Cynz9Nar
	 sq4kjh+jPzt/pae+GiVhrCwlyWrBxqW6oKjvPPoejs0lkxJ7uVmk9SvGNesFgRmbr5hFJ
	 2kG071ge2DqXt/hZGgjTTI9eUGEb//vjO+2hYa1lqXrTOU2yH1pBjKymj3iIJbh8s2k28
	 0RwuLSC8BSpZyVj/MTlzKYpyUX91jYl91Ra2LKpouCAGD91ANjPLaHU1vP0H4QKTb0maN
	 uIVcUl3uXCKWjkzsm1kGo9OyK3QF83OCBT/t2h1DRtnpY8aCalRaAkYSpFvKby4QK5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=CU5O2T7B;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=llzDGwM6;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EE1606A6BB
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EE1606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=CU5O2T7B;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=llzDGwM6
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DEA9D14001A4
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 05:14:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Thu, 03 Dec 2026 05:14:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796292870;
	 x=1796379270; bh=+PWu9V9YfRMjy6PfB7JHOgtwSWGCo11Ei7kzI48N3Ag=; b=
	CU5O2T7BODy+DHySqob6tUdGATJumqa7jdr5EXNq6SKri//BMPaqWH6obXy261T1
	lEzqDUURpID/JNcy1oRNtD55Rq7AhCGbyxbbkBiOhIoKBzFxT3H47FsCnPokY09T
	G2tqPoX0id3z4H/I070oHsqfTxE90gNJVIF37nf2zvAYad7ESLo9+qatiuHN9yjZ
	dAbegVZjDEIGyZEem5bdXPk82Vnm6n7FzGUAQlZV91wOBcf9DvSLCv4zVFK8Lje0
	ZQsWF0HxZekUoAaS0gzqvnSrjCz4RGRSCEW/8VWHT4fFFhdmO8AVcZ5kQVTKJJdL
	hL93GN84WEXSWnTeI1ycdg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796292870; x=
	1796379270; bh=+PWu9V9YfRMjy6PfB7JHOgtwSWGCo11Ei7kzI48N3Ag=; b=l
	lzDGwM6hlY4ZPV6W3d/8ISjHm5uRfuaY3hiJMR4NOGHjNWevHHKcFJ+iVl8tKS03
	2u4fxhgxjHtHsR/8cpjnDJcWQI0mbUnGNXzriSAXnJq8uTyQ/ZWySyXDn5gDLu1T
	ZSCTLgFvhhOKkFfloou8PIDth1TN5UwmjruzlqPPnvHOPT/lAFYcNyHU/OckkaAC
	oKhOSG6ST5U459e7lFDTRvcRwa2bfZu0QISB+8ftXfO7gsFyQi5HbPHRJMcGQSsl
	lgt/i64I+1JNJkQUym7XlOLXKP38SuZiIk+KhcTG2pMyT85+3nU02sYkAw098K7K
	mkKHwCL2ypNFCnQofLY5g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796292870; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:2+08Xfr/zjw9C6Zs1V09sRB5MDRyzW3mmd1YFtVC8CXfmqy
	+ja5xE+2j8oAswGRyCwyQzWwXyAzlVnrGTlVzWcdAAqEpT7ActZUdr708aEKtKOo
	nEeabXO5ddG1EzMYY19YMpWH9iHKq5rwn3ud5wNac59TPTlFieWqQVMT9Dpd8plv
	ttD6xzsohsrpPI1NQQJ/pcp9AHdxq+0v0URapnQREU7Z79AEWaGDDRoO6CJvD00q
	DA9+FiyqaQhwahZDYq6qJPyCIYLwPewNR9qHyun4/XZpXt/sYtYfyAMV5WWyWedT
	KEvW1EGndL+g9JiP8XtqMEyZw/+GLcNTHBVjdhg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+2UUPyLDSSDsydVQJM5hAN81BiKUcLE9dcjzmgZymWU=:NVvqFD4ElJbYCLsnpc7yeqJI0hgCV8KEekjaaGWKvqs=;
X-ME-Sender: <xms:BkERa_aVOAH3e8RdfVUasEE1LiEHZYF4TcQ2OdjWjEyWfse7F40lBA>
    <xme:BkERa8iHjJJRueHn-VGZYBOGSt2kKV3IRRtEz2MnbCTFxctBpOFh6CyM7h-9OEQy3
    l4gyaMkCtF4Re6eA9_qplpvTrCVq9BSLhczJDIgrMEkK8pWe06eAQl0>
X-ME-Received: <xmr:BkERa8jXKvxI0i3cDM5l2GPqawxO3AnWQsZuCJuz24UHJAHPo50gGjyhqcMY57q5NT4SHH1xxKhXcIFRqZZbAZo6Hu02qs7pBYeEPA>
X-ME-Proxy-Cause: dmFkZTFaqfGs/I9+aDB3VGN75CXN+21ZsrXE+S5U92AhYCcUDc+p3ecpWk0vBZZPe/Wkea
    sGtxtkdG3nJLC52yNTrCO0JOlwIVPI0Tl6O4UvUfBZqt47PXHBmrDAmihqZqClW9020Y7V
    reGMmlhlHY0YdjN0eOigOehSEZTMOw0xh6KoOr5xW7At0yHz0cZafM9wto5/EXnPUeZknn
    m9ZRlqOAdkjhVpKrZwLN1SUVzlT/JB2qYy0gvJ7nqSVoTsaRBWoFQdYcopaCGs/OQTwZMW
    5Gxqbs2jgfPog6iVlaoREQ3/1c16D7ik+MaFRo4VwFfOT+rB9LiP2sItWl5NR04CYUL9Qd
    NcgzYGnu56VGSiTqqNir+nY4MwMdhj88neiKFqd5vDOCf+9IKrR70snwq7cHol+h6USK1e
    Tl8e5JZj/+FjWHvGwyt4VOqBYBhfPSqQsO/aM0OAgXaAKq7CdRei00XY7QbOhAzAPsXeV4
    6Uq30BZGp8PM/neCcdOICxJkyqKsbelGUWOn3YTy5Dbkpvlm4nmER8fMwztzUHnc7p6SjL
    KlOXtZyXlJPw3ML9QgigjoYkPzampLCRE9gUaRxoVYOxicxC0rbHMjuUZzpnDc9X/YsS5E
    S3+9V3SBiDuaE+mU/uXfGwG0y9JCsDNd4TgvsSaY+073RgexCuOJbB/5EmFg
X-ME-Proxy: <xmx:BkERa6KmH8JJA3aXh4rKTczjk1eMwh_92PiH54oz_1K4xAf8CkKtsQ>
    <xmx:BkERa7WIOICI2lOx_KHnMq0VbCtmuCy2_ajrkRI7nvNm_rEh5yU9BA>
    <xmx:BkERa020bl10fptlymEdb9G0EhxpFRdlFofFMGlSwEIiU4GwT6hayA>
    <xmx:BkERawRGP3htWsXkS_G9HQdK0zOBQrnjdFBp8kCJIVC5os1R8lqsmg>
    <xmx:BkERa_OguDDIiA2qVVn9bCLysKl5KIy9ikR0OKouSD9rScGrPpUUliYM>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 05:14:29 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Thu, 03 Dec 2026 11:14:05 +0100
Subject: [PATCH v3 1/5] rust: drm: gem: shmem: Do not use
 drm_gem_shmem_dumb_create()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-rust-drm-gem-shmem-imported-sgt-v3-1-8ca393e83e20@jannau.net>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1606; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=NVvqFD4ElJbYCLsnpc7yeqJI0hgCV8KEekjaaGWKvqs=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmxBRwZrxjxLzmL+M/UfKy3nT33G+2aRz4J5rEe2bH/9R
 FFp0xHHjlIWBjEuBlkxRZYk7ZcdDKtrFGNqH4TBzGFlAhnCwMUpABNxz2Bk2JJ9r7s1s+HP3e68
 aa/XWDRZTuooL3i49kLBurzsXYqGOxj+B543lj1ucfPSq8NvuIoT103UmH7S4ssZj7uJbszVR14
 e4QMA
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

The existing gem::shmem using Rust GPU drivers (Ashi and Tyr) are render
only devices which should not set the dumb_create callback. When a
driver with KMS functionality is added it probably will not be able to use
drm_gem_shmem_dumb_create().
The Rust gem::shmem::Object<T> wrapper should be allocated and destroyed
from Rust code. DRM drivers have a `gem_create_object` callback which
could be used to allocate objects from Rust. The C code will "destroy"
objects with `kfree(object)` on error paths which is unsound if the Rust
object's DriverObject contains fields with a non-trivial `Drop`
implementation.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstraction")
Cc: stable@vger.kernel.org
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
Signed-off-by: Janne Grunau <j@jannau.net>
---
 rust/kernel/drm/gem/shmem.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index a687d46d170d..78a152f0f30c 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -394,7 +394,7 @@ impl<T: DriverObject> driver::AllocImpl for Object<T> {
         prime_fd_to_handle: None,
         gem_prime_import: None,
         gem_prime_import_sg_table: Some(bindings::drm_gem_shmem_prime_import_sg_table),
-        dumb_create: Some(bindings::drm_gem_shmem_dumb_create),
+        dumb_create: None,
         dumb_map_offset: None,
     };
 }

-- 
2.56.1

