Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712580;
	b=Lwr2uQzBQbsOrzX+VUyjH6soiEVV1pUQ7mnBvzofAlTVhR3iUDLy1wtoRLVeATkhl1Qw
	 uMmto32PDbemNjYxyyFfBr845O5DRY68WQq33k0zWrE6cZZD10eSF3uqhT5J+8PM82N2x
	 Fcs4qbs2qQDU5Uc6l55PduxgL/rhF+or3TSFcdM3fmT4+25G10GxJE7EkVUxnn8H0kDRr
	 6KYcTBbRk4wI3JLQepulmTOZtu9tWo0TRfmXRpra2CT/p0/D7y6dfLQm75sy0swcDuA7J
	 QewMc8+4O9wyxB8a/yPZPJc2KvIOExgpSlcH81jjf5PkuLeNp8oJ4S09QyKFYQk/2Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712580;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JeyAYOl51TS4tPwzIQbnNUfUGO0bNaHnlOZpsI6Q+ww=;
	b=mULp6QAOPOhb0JIK13XZ8jU+cRJFDuTaD6ehB2fHdw/KHQuOAUu8swOTkAeNeB6drfrB
	 8cqY+zxtvCL2pmEjz3OToWuFY0TzZMhZkfa3Om0J92JDlPUq3m5ZLrDSS8jAlvvN7hROu
	 ZoqhPgjpcPFjz4q571LfdNsGy/UmRC/70ue/2RmP3Ht8z8wh/HdWy5RUkiFzXC5C+fFMC
	 iMZaXJKztPQENpnBf4mAJGXgsk2imxO0+oy7zaZF4c8KmvF2AeZkPl506d5gM5GzvWRKz
	 yDzNZLVJGTXHVkYRYzqCXI/AJiWJMhjbJ3cLpuY4daeQEPqakn/f9W1WcZEs82aJYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FvvEFF8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D47A606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvvEFF8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 611AD1F000DB;
	Sat, 19 Dec 2026 20:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712579;
	bh=JeyAYOl51TS4tPwzIQbnNUfUGO0bNaHnlOZpsI6Q+ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FvvEFF8/vGYrvUuvZJf/USr2ntbUpUlqvYfyhjozDJ9dJRow1iapexPsSV5LdBhIu
	 Ven251lmyfISrkzn2kG1WRUc6IwxNL7DsESoUckX7bj49+9nVPy/R782bv1kH8rSuJ
	 u+kQb42zeHefK/Q+HgKqz+uaT9TPQTE12a4Wbrrne0IPwtNFf5znR5V+n+iSNZI8aC
	 R4up9FmPiXWa61e0WdPEIwJttHLA7fS709RbvXu1A+ceRYZ+YngvFK3fuBGCGzFEtF
	 3yZ1O5mo85/LXyO9XD+QPtlrzU65FhXEPGKebyhMBLL8Ol9oOngbCwZJ42bt7ZEKjO
	 J+OGCCEggvNvg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/8] sysfs: introduce __SYSFS_FUNCTION_ALTERNATIVE()
Date: Sat, 19 Dec 2026 15:36:11 -0500
Message-ID: <20261219203609.1965468-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219203609.1965468-1-sashal@kernel.org>
References: <2026121944-freedom-enjoyably-0210@gregkh>
 <20261219203609.1965468-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Thomas Weißschuh <linux@weissschuh.net>

[ Upstream commit 02ac5335a55111d87a7a618355261b4407ed0f7f ]

For the constification phase of 'struct attribute' various callback
struct members will need to exist in both const and non-const variants.
Keeping both members in a union avoids memory and CPU overhead but will
be detected and trapped by Control Flow Integrity (CFI). By deciding
between a struct and a union depending whether CFI is enabled, most
configurations can avoid this overhead. Code using these callbacks will
still need to be updated to handle both members explicitly.
In the union case the compiler will recognize that testing for one union
member is enough and optimize away the code for the other one.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Link: https://patch.msgid.link/20251029-sysfs-const-attr-prep-v5-3-ea7d745acff4@weissschuh.net
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: b52d535e548a ("hwmon: (core) Only set show/store callbacks when permissions allow")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/sysfs.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/linux/sysfs.h b/include/linux/sysfs.h
index aa7b23358f34d..a637cf08332c9 100644
--- a/include/linux/sysfs.h
+++ b/include/linux/sysfs.h
@@ -58,6 +58,12 @@ do {							\
 #define sysfs_attr_init(attr) do {} while (0)
 #endif
 
+#ifdef CONFIG_CFI
+#define __SYSFS_FUNCTION_ALTERNATIVE(MEMBERS...) struct { MEMBERS }
+#else
+#define __SYSFS_FUNCTION_ALTERNATIVE(MEMBERS...) union { MEMBERS }
+#endif
+
 /**
  * struct attribute_group - data structure used to declare an attribute group.
  * @name:	Optional: Attribute group name
-- 
2.53.0

