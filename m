Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925588;
	b=PT3Eb3vuUNKbbjzVLZRN9pmv6LyzjrQ2YMdVuUfCAtyguuRh37Ej9EweHuFdliyyZcZj
	 YD4SZZN0KSAgZgzgFPgJ3/sekg7LFsOM/boUb5NvNcXbNSvtrXDAZnq0kw6wqzMl5U8Cb
	 /TN6kfyXCXMeJg8drEO//RjPxOx1uxar9V1ubSKCzYxXawyanU9YmwToBhZLeBUa18zod
	 87lBbEWktf/IKMY1pnGqsbAJNGLu+4N1aQqkFyY+RrLMH/H0lc39PehRHziTmng6DYO9l
	 DSxMo2eq6fya8CsXXySkIwkLvjpAL91C93dLywnktWvBLbfrvuQ0HcFODj4hb0WD5iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kdnVgn+ZAhpPzmjry/IMfsZPsVNkGa5FPGsGYhCw/LU=;
	b=kK3mVhIGyd5KSYWcyxHm8ewb8dKA9+CoN9DxBKi5vIxA6ZvSTXcrVDkruLeiv00PKBso
	 UeNbsjJlMep0L8ATYihzyIJ1dHREVUnWDASwyA62wTsZwheTNkMDU9wdf6Z0aryIEFWqF
	 mAjoSUuhsm64/+06yIHGMA/VysRWxbp2rrKJBWCVGv8b8OiOnYomgopV3L4YIh53cm+6v
	 VY+A2YSFzQzPcNSCV28/h9GcXMoccJ4xQJWS/qyX7buxoa/YYEGkbbfwX6QG+Ws8Am932
	 lywUXtTTqYMXrjsgs26hoQ79FHNwnoKQ9zxWM64xs7AF5cfIKjl0QnMuL414NfbVWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdLVJDx0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77506606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 07:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77506606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdLVJDx0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5034495e9.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925587; x=1798530387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdnVgn+ZAhpPzmjry/IMfsZPsVNkGa5FPGsGYhCw/LU=;
        b=FdLVJDx0ihsnUYKQi39X0BxzIvo0u98AEo1hEqqauZy7giK8HB68Y6dFnqryYgfOfT
         OiWqoZhgGTaalGRe4y+uTJF0DDOQrwNJgNOJQyAA59C7TA7HIHnCj5qGmiEvhIgaFPGr
         Ux95o52QHL2848Q50xF2hpPByIV5ZiDHmB7iiT3YnV6i29LNn944WQwrSkOhO7k9x2yq
         6CcdEriEGf6BOu/1lkYFlrL+FV8NxWOJWX0kDdD4uafcBI/yejuW5FCiE2smKNKbSF9H
         9yCih61/aBGF4NKrn1lNlk7FTlsCphDznZy2w4tXk4v07rI1lTTPloPy//DUQXIa5J04
         e2gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925587; x=1798530387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kdnVgn+ZAhpPzmjry/IMfsZPsVNkGa5FPGsGYhCw/LU=;
        b=VcDvGu2EZbmfyWrHgEO+wqE2tIVD1jP/8QNHttI5saLr7ZhxhaodrA4b7yKc9e/xOk
         iOVpzU418NzeZfTBxULJ5GrA2Cg+WqhpiKztBY2ogo7ntEqC33IXyTOnDQBESzl84gx1
         Qh1F6h/0K7CgGZQ95MHsW9WnHxIERgt7YnDE+Hd2yEKOQokx6JjLvrNIRj8qziJX79nK
         onKwXHt6hx72OmuifiTklQItx1N5I3zk93XpOJlOuOztLuc2n7v/J79BNTvOWYxvzGUs
         70FeLxv88bCIQASyMpxC57hKx3IQtGo2kFWKqHygx/cJEaLZTYZK0SoUwDe094x9tLQn
         xOKg==
X-Forwarded-Encrypted: i=1; AL+hErEaRSNvSNlGpdOuaYtZF7LztZ0VOyXkCihdlghGJR6kCRocfEZGDr6ZrPeeJulCN47ujnjITH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uErz0UMKHWdOagIrodMLqt+w0NWboawBntll0X+oDPORloprMYp
	igM11fDQKQyBI0pczOElorcGpLn5rRPlXrOZdgiLapVMjcUZHNZiHXrOQ4+96mX5PuU=
X-Gm-Gg: AZFdTZcDlPm/6C2Daitb+2RFJaLpoBwCYwPer1xGiGSozqU2TC3LKQ9nr1uyc/chD6N
	Lnf/9dgFQtJcNfH+3FeoWTSTHxUX87+aEdj0mzJX31wFOmJj1I0DmPLHbGEHoCgRvGqIDSRY9Lw
	AWIrPrht16cKnbjPBnhfuQ9qB8/bcY6WIjLTlw5EgSAQ5CHq4VsHEg0nFRpLpzoPCTU2NYU5GUA
	nXy9wgouc8fvWfXeqN1xiNc9ywaQHlRecJItzHLhguHCAKgKh2PpDFR0LhOXbmWKdm9GFfQAn5y
	+Q5k/kjdcj9XCV52pr28N/JFYvfsKt7DqgX2JOqOknA5bMEsXbJjvt2uk1RUf7QTXLPhKCDXpn3
	7FrIwTQ7LZW1rCtg9cQQUBfTeXFRmaz1KoDrLPJkyppSGgiK/v3mxuB3HBqge/z1v5UZgEXA+f6
	xaAhgp2i0zmQQJe1F7hOntPmIZoVdcnkTsT5HuR1wqPxlhhX0f63V811OmjlrODLJU1uFlSG9sL
	ZHuAsb7Aed6nIXB++9B3n/THqkKc0cOaoAYnU3bBnkhQjxPWdvuXeoABoeEU2TcOQt70HaXn8tn
	30lHJuTSjOvNiaHch9ZqQJ8o4nZMfJeGbcGe0lQDL2VxGPvMRszcwGsptAbNJJAjB3h1S4/GpVy
	ySzeUdPZpZqN0YawYus1IATDtQNU=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr21383225e9.13.1797925586813;
        Mon, 21 Dec 2026 23:46:26 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm217174045e9.15.2026.12.21.23.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:46:26 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: asjizon@gmail.com,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
	Victor Krawiec <victor.krawiec@arturia.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_midi: always set the interface string before binding
Date: Tue, 22 Dec 2026 11:46:19 +0400
Message-Id: <20261222074619.175142-1-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <N>
References: <N>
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

f_midi_bind() stores the configfs interface_string of the instance in
the global midi_string_defs table only when one is set, and
usb_gstrings_attach() copies that pointer for the gadget. The pointer
then stays in the global table after the instance is gone.

When a MIDI function with an interface_string is removed (or its
interface_string is changed) and another MIDI function without one is
bound later, the second function gets the stale pointer to the freed
string. The host reads it with the interface string descriptor:

  BUG: KASAN: slab-use-after-free in strlen+0xa0/0xa4
  Read of size 1 at addr ffff000001921e80 by task swapper/1/0
  Call trace:
   strlen+0xa0/0xa4
   usb_gadget_get_string+0xb4/0x2c4
   composite_setup+0x46c/0x6b60
   configfs_composite_setup+0xd0/0x11c
   dummy_timer+0x13d0/0x2b68

Even when the first instance still exists, the second function shows
the interface string of the first one instead of the default.

Set the string on every bind, using the default "MIDI function" when no
interface_string is configured.

This was found by code review with an AI assistant (Claude). The KASAN
report above is from a QEMU arm64 guest with dummy_hcd: bind a MIDI
function with an interface_string, unbind and remove it, then bind a
second MIDI function without one. With this patch KASAN stays quiet and
the host reads "MIDI function" for the second function.

Fixes: 1c93738177d3 ("usb: gadget: f_midi: allow customizing the USB MIDI interface string through configfs")
Cc: stable@vger.kernel.org
Signed-off-by: Jizon S Arakka <asjizon@gmail.com>
---
 drivers/usb/gadget/function/f_midi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_midi.c b/drivers/usb/gadget/function/f_midi.c
index 48cda3439..a24a0a88f 100644
--- a/drivers/usb/gadget/function/f_midi.c
+++ b/drivers/usb/gadget/function/f_midi.c
@@ -888,8 +888,8 @@ static int f_midi_bind(struct usb_configuration *c, struct usb_function *f)
 		goto fail_register;
 
 	opts = container_of(f->fi, struct f_midi_opts, func_inst);
-	if (opts->interface_string)
-		midi_string_defs[STRING_FUNC_IDX].s = opts->interface_string;
+	midi_string_defs[STRING_FUNC_IDX].s = opts->interface_string ?:
+					      "MIDI function";
 
 	/* maybe allocate device-global string ID */
 	us = usb_gstrings_attach(c->cdev, midi_strings,
-- 
2.39.5

