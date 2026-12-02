Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186999;
	b=cADDYOGsZFq4rUh6ADj/+gPH87opoLnqlD5uh+JJONa7vkAnK2oyjVaA6o8b4hyAN2g9
	 8B8UHO571tJbC3Rx+qOk80n2VP/RX0gA2Qxqjkz0/KdukiVErAqncm3+Ww79ztPw1Ulj/
	 XBpCKJamuvA5wklzIuJ0LrIVnQXfb5Sf/ZyLCZVq59PDYGGxhx8G1DUTfXIvTusPb6Y7c
	 b3QlWs0dODYpeZoMfTyQSc6JllboYus91n0K15vEuZKaD3yxZgr/cZd5GZceLg7X6mF8n
	 2QuS92fG0bSp8s1RuGeZE9ADgPnr8nSUQ+NVUs+l3NqiRejV+fzI6HvxiqIDLhfPoXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186999;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rbFXT5t0LDU699iyLKxCtH15pUlx7hl+N3VCb7b7RTA=;
	b=TzWkMTT23/rmDiX36pKo7piuPhunYwhJqZ8OMWm+xXF3x7vFsNLy0o9cl147iRcL3W2c
	 zOHHhM32d/rPRpvjo8iP9PdWHevjHz0XGhIu+KdekXSZpYwv0Xe3DLeAkQdqDPEeZq1WS
	 FZNl8S0Lz5HaP5NuMygVS94eF8SOQ6n8KaiM3t1/+UhFrbGELn/9d2mO/xnpgg6/SAXPe
	 t1O1AYTllpfrUfFRWmhXCm2LoKzmkcbtNlbkusUjH0bb4NvAZqjHULQLBbNl3MmplL8om
	 xoELKtkSTIleOWvQ3DJmKDorzX67c11z/iykPlvWL+tbRPX04RUaVKjeZFaqemLzznA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=MnP4iN0T;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=5s3A7GTO;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5F9606A330
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 04:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A5F9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=MnP4iN0T;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=5s3A7GTO
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 9D2E67A00E4
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 23:49:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Tue, 01 Dec 2026 23:49:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796186994; x=1796273394; bh=rbFXT5t0LDU699iyLKxCt
	H15pUlx7hl+N3VCb7b7RTA=; b=MnP4iN0TMQ96GoOtMrRZMv+abV+/eOX4Ryk16
	UW/IQtNluMATy3qPdkc4tDoLiGhGBNFbsQ6gr8PZgEG6WWQDYE9FaTUYU5U2vThr
	GBXsM6Q3Lho5+lBSZ6yZXwMmVEhqqMoAnI/PtN7MaU+xlCU7QqdgIqXf+WpEGU5R
	EfimVnVVojwdW+6pttsbiJrSHBaqHujFnY5nHLqMq8+av+/UYTtnFlBAfP9GGSdS
	Ai7k/NTxuq0AMRQUruLT5gwFIaEP7Sf37BHGkVllDG3sTHjrr/v58YkO/w85cJtf
	AZwR5jutIUuPQq1mLa5E/0dEH3ULBK/DZN6Ss1JWARPULEuTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796186994; x=1796273394; bh=rbFXT5t0LDU699iyLKxCtH15pUlx7hl+N3V
	Cb7b7RTA=; b=5s3A7GTOC3DBFzYcJf122q+bm5OIXZ1e5gNOc033STDZATy5RVT
	MAcm4Oc5MabNsat4xtLezZTcpFd0Ayt0teFuWQ9EqrnAso7VFjBxrDQxx1zpg0TW
	ttEbDwQ99uurAHaTgJJJtSoQRIPvsApNCOM3SYhl6iZop2feb/jbUm0jhmVVjyx+
	mh9HSWLIR222K+B9EK0zO1bu4zKZV6rPlK6lRFepwfhC8aFSI6oysJwcE+VLnfts
	z7HKtRZH0HgXtTYWcX7KSPgw92o3wCB4p6aUTwCFQFUD3RHx1A1Anl6Ae+a/2YU0
	yh5KmjNBONKwAoOO7Hsxcxz2sGJKszbEhsQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796186994; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:dz38BQoE7yRDOALI7CkzbkGmwvcOZY5gs4XwLwv3kWXrhcc
	BazU2kW/LAR6+oQboGZ1gv8UkZcjgBq42a498fisNH8VZEu3mRYdyFS0Dui7WhMV
	TxYbcysbsJOPvD0ZulSgq4Q2JPwPUwPASfpKJLxZo83YCnpRXQZvBHIwr8pTO4mt
	HqX8BabDNwXLwdXgbcazpQRQADStWlsagAkTl/jO2rItw3GlVU7zM2ER2zLZzFB8
	+2Njk48ArkcKQ/Z132PpPzU1UE7P98VeezSe38p0frpvXRP/p9EB5qipumDIQshP
	K1I9ZSOY4CH+hcCKiWB88CgIn2FZtDFbVughHBQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:d0bqbQVujxAU1gRJE9xmr7KIqO44/04ra8sc77cX8r0=:+e3N8PJCCBNqCUMH/VBCiQO9bgWciCO5u7dWmCq2siw=;
X-ME-Sender: <xms:caMPa_3tOdlVGficKw_xNUHTkVpOMF7ZQKotQkxLfU8e4-AEKZFzFA>
    <xme:caMPa98hmnVeCVkQ-SeSq9mpr_Y9znhThNvfQ-kFv2PFsSAOobFl46mLfbyDWU4vc
    fxcNAiq8_EkBD4jYvRC45uwh6LEb2tePoyUqSLr2YrCUmJ4qlJIGIc_>
X-ME-Received: <xmr:caMPa9PMen9_Ub_mfHslNgSGnFwJyRk5W1kIonuPo2OWL_14jfX0S9qsuW1OvQ6G_KoNHdQhdA23vEsBUpI>
X-ME-Proxy-Cause: dmFkZTFahoMMV8IcBu3choQ+suFmfbp7yZd6guthAB5DgcTcHx7dA3Rz2Pl4ljWdTg+MBv
    W1aQ0KjjeHr8u8VVxf0O0dFiGbcsJhD0EEqBr2rp9Yuw5ly79NZyaxMGByCbl/kB9GRMa7
    UNDQcCj/H68q0pvqf5DWDwmWNU/IhzzHpsvjk3v0gguvtAPdgdoXdkNB3wkV0/Lbz9mkr0
    f7Fji3gKEjSm8cD+rXilx7IoxTCic/ETXH3OnkQEfHhmb6ad08nt1JpX0aVGqP6xCanQBN
    2MMCU2G9f+nIEAF6u55S+Ah8i7lkIWS8Gq88FvRCG1tcieRTpGpNT35SuE9ulkuS1KyWX+
    0ywrA57HRUmt95lu9KHWTysw0f0BiTEyXogpPFNzkgpgQ2uh2OMS3yiEP9Xm76iyUPswY9
    f1Gb745E/lkL+qf/tigxxjaRov+oQ6P6We7PNEJuhXxq3KIdYeJEEXbQW0RiBBedLZD/eo
    MRtldjqGYrATxTB6bj3KNlY2cpYn/aOmmy6E1d/SiB/3upyrsLPN9BsOmdHJxUa07QXIii
    4apUa4DTfLtFJkxav6+7GVQeybtUCiefExse5f0KkFHQiOIRNQ1lXLclYAfFmR/Ai7g8sb
    wi+m/r4TRO13CtZT3C0HiywXBCvNCw1NgP4kEg0kB6e6uXs64DhZB4+5zUdw
X-ME-Proxy: <xmx:caMPaxB_g0-0vBojbNVtsF67-e9J7oDksETENDE8PTQYyEALG9bgnA>
    <xmx:caMPa_NObTg66UAoV9SdOBbv3ZVAz87JYPY5GjLaUMuyaEP5uoPqqg>
    <xmx:caMPa3Y1VxCPlZ7ip85JKYavDcBDcwkzjtYFGtcjYmULqhyBfHUTeg>
    <xmx:caMPa-OCQgrIKjbGYm42p0ne2_sb8QFzBYhyR2ne2n7J0Fn1BHGoLw>
    <xmx:cqMPa7OUmbzOiSJRXU-OjOHRUG85X7CPt_G0IaPZMtMX8bUsAHbtfIRt>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 23:49:48 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: ojeda@kernel.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	chleroy@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	linkmauve@linkmauve.fr,
	linuxppc-dev@lists.ozlabs.org,
	lossin@kernel.org,
	maddy@linux.ibm.com,
	mkchauras@gmail.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v1] rust: bug: use the WARN_ON() helper on powerpc
Date: Wed,  2 Dec 2026 13:49:15 +0900
Message-ID: <20261202044915.1463133-1-tomo@flapping.org>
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
Content-Transfer-Encoding: 7bit

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

Commit 73b741adb264 ("rust: Add PowerPC support") allows CONFIG_RUST=y
on powerpc. But powerpc does not define ARCH_WARN_ASM and
ARCH_WARN_REACHABLE, which warn_on! needs, so the build fails:

  error: no rules expected `ARCH_WARN_ASM`
     --> rust/kernel/generated_arch_warn_asm.rs:1:28

Until commit 59cf3a5bda61 ("rust: sync: add SRCU abstraction") added
a user in the kernel crate, only binder used warn_on!, so the default
build worked. Now every powerpc build with CONFIG_RUST=y fails.

Use the WARN_ON() helper on powerpc, as LoongArch and ARM already do.

Fixes: 73b741adb264 ("rust: Add PowerPC support")
Cc: stable@vger.kernel.org
Reported-by: Link Mauve <linkmauve@linkmauve.fr>
Closes: https://lore.kernel.org/all/as08wgiYOGOx5Jzo@desktop/
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
A patch that adds ARCH_WARN_ASM for powerpc was posted [1], but
it has not been merged yet. This patch makes the build work until then.

[1] https://lore.kernel.org/all/20260922054311.906816-1-mkchauras@gmail.com/

 rust/kernel/bug.rs | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
index 3b40b0bd37b5..4e4e370237f7 100644
--- a/rust/kernel/bug.rs
+++ b/rust/kernel/bug.rs
@@ -9,7 +9,13 @@
 #[macro_export]
 #[doc(hidden)]
 #[cfg(not(testlib))]
-#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
+#[cfg(all(
+    CONFIG_BUG,
+    not(CONFIG_UML),
+    not(CONFIG_LOONGARCH),
+    not(CONFIG_ARM),
+    not(CONFIG_PPC)
+))]
 #[cfg(CONFIG_DEBUG_BUGVERBOSE)]
 macro_rules! warn_flags {
     ($file:expr, $flags:expr) => {
@@ -49,7 +55,13 @@ macro_rules! warn_flags {
 #[macro_export]
 #[doc(hidden)]
 #[cfg(not(testlib))]
-#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
+#[cfg(all(
+    CONFIG_BUG,
+    not(CONFIG_UML),
+    not(CONFIG_LOONGARCH),
+    not(CONFIG_ARM),
+    not(CONFIG_PPC)
+))]
 #[cfg(not(CONFIG_DEBUG_BUGVERBOSE))]
 macro_rules! warn_flags {
     ($file:expr, $flags:expr) => {
@@ -106,7 +118,7 @@ macro_rules! warn_flags {
 #[macro_export]
 #[doc(hidden)]
 #[cfg(not(testlib))]
-#[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM)))]
+#[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM, CONFIG_PPC)))]
 macro_rules! warn_flags {
     ($file:expr, $flags:expr) => {
         if false {

base-commit: 82d8023ec40420ed61d7a96a173ef862741f1753
-- 
2.43.0

