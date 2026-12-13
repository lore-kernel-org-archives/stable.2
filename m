Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178591;
	b=eULY6yDHgomTasXP3BwBsqpkWgKOsjze7v4jCcPTd3Cmoy0pfomzD5wgR/J8Mrstncpj
	 bRo/0U97D240S2LIy2RY5H2lKx4VN9U21vqojRHNX4B1YmKjvo9wDo0IocCI8XtXUWsZF
	 DlNAxg0ffTwJzMXyOmDkfNPu0ezvssBVX40xm/EVyBlx3IcaFzcseSnyLmaGzXGuKGGpO
	 DWSqPhqXoDyaCMw4WSuSy7PVdhFpxON5SVMIHjqu7j31QvhiAeYbyK/LtOqiFywOmHb++
	 edwlYCakuO2ypdhCozHIujNo0yQpz/s2yTnieXhDW6jGd+CfStL6w2kPAamqWj+h1/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wwnELxo2I/ssZywe++wIst4lnaZDRRanaw1YToa2In8=;
	b=R9WDTrbKDrq+HNytisSTohusvBAb3moAVau+KkpvBBmYDzsyjNa1XmQwVii8ixmljnOz
	 u8zDsPhzoortamvzNfAyecV2JRsgfQKRmmqRPEOllY3sCYqdqlOJ2IIp29XNTTWJ+6wAh
	 31AL+07QzXQfqSnS5F7bvxz/rUyk22GbKvPLSWpFYuC4BbS08mDN8fz6JLQYbDR9b4T3i
	 kHYDyvP/1YIUHAu7QNOL+HSxo11mzuYx1Z8QcacxBGlprDSt2QbmKqmubfbRSEs+rpMbg
	 RoKBW8PmkN+bgxxVWGYWkGOD6wPCpzgzewz2UI1ZIsOxaO2fwUcVfarpe2KMs8c3t0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0c2gv02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEEE606A329;
	Sun, 13 Dec 2026 16:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0c2gv02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D2AB1F00936;
	Sun, 13 Dec 2026 16:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178590;
	bh=wwnELxo2I/ssZywe++wIst4lnaZDRRanaw1YToa2In8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h0c2gv02Gfz3kWrOdodcJ/Y7zuFLEY71538nfB/HX5zhXjenD1tzYjMiPlYsuJm1M
	 pwE0PjHIIZzXNC9oPzw/bSLfufPKIuM+B+JUxMPgngVovxKs+AKRHk46FZ8TuXwUGV
	 bEcLzRwIG5SDDVx2PBpkmxxslhwH7eB+WqfyS5AQU6wLB6td8gzx9ufyA/ZkP9Gcyd
	 LGSPfnzDp7lXXRqhuBc3ojq3JrNhaEmv22cnPQF6S+h9PErMfMeOF4vpsKQoza30bD
	 BI7XiT7kMGvrSuzKZOoXp6c9xQj8R/tjatQlhIFkgY2d3uPq0k0y4BIDWOjLPdqMfx
	 /6USje1xaEnGA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 10/10] platform/x86: x86-android-tablets: Put local pinctrl on error in Lenovo codec init
Date: Sun, 13 Dec 2026 16:13:28 +0000
Message-ID: <20261213161447.3225155-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213161447.3225155-1-lee@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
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

In lenovo_yoga_tab2_830_1050_init_codec(), if
device_add_software_node() fails, the error path calls
pinctrl_put(lenovo_yoga_tab2_830_1050_codec_pinctrl).  Because the
global pointer has not been assigned yet, pinctrl_put() receives NULL
and crashes while the local pinctrl handle is leaked.

Pass the local pinctrl variable to pinctrl_put() in the error path.

Fixes: 0536b0372927 ("platform/x86: x86-android-tablets: convert wm1502 devices to GPIO references")
Closes: https://sashiko.dev/#/bug/linux-f105b17a-3002-408b-a74e-e61ff2e3e8a0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/x86-android-tablets/lenovo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index 52d96ae89078..e45188094f03 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -540,7 +540,7 @@ static int __init lenovo_yoga_tab2_830_1050_init_codec(void)
 	return 0;
 
 err_put_pinctrl:
-	pinctrl_put(lenovo_yoga_tab2_830_1050_codec_pinctrl);
+	pinctrl_put(pinctrl);
 err_unregister_mappings:
 	pinctrl_unregister_mappings(&lenovo_yoga_tab2_830_1050_codec_pinctrl_map);
 err_put_device:
-- 
2.56.1.987.g2ec0ab4260-goog

