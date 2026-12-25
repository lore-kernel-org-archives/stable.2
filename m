Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228677;
	b=Ztu7ZkKb54k2yY/KEmY3yA+C365gId0/r6guNk+t2nftMrpqvRFUw63OSd0ZxVFa6JwL
	 QWmIzejvrVtKWQ8xQ9LyDojx4bGYytsXKlVh0+QgxZ+4kX26Em5yIIAbfz4Un4jRzbTDH
	 w+JTUnHYzqqudDvFN9ObLBX3jePSTG/i0o9vTQKTRzXvdP9ouXvSJ6y/39K8CTPTcUSDT
	 w2dXlCtW9rf1d8xmi1mB6SjxJBpqO/KrzSEFFp2tsTLYfLVqy7o7vlCtbiMOo6E581ks1
	 NOKIdZgQCxQLJ7ulnIL0VvF2kV0dy6ysgtc9ERjkvcnJpDYH6TR7MVxvuB/IrdOvBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z19N/jrPyYhnsrMjN42xcFCbTfNH2ocVeKGhG5E7RdM=;
	b=zg448QPvs3Ai5axj4j9q9tchbpivlbEg+6/p/WqVjObaoih5H5I6cA5qarzNQKoVW7CE
	 4PFKinVrN3xkFPDoVMftuK6IuzGEMA/zQzYfmFkqjr5OTyBk3DEq73yBcXFg/Whu+nxGi
	 g0yS8oonp9E8Zql1CkTYFEsUDQ0H6FV/RbAXVs86Lkk8rTdtZGL9CyFffBIrs682LUXRz
	 hdBmM+yARQhVFNk1Y4R9vFV5TjettkiM3qz+K5x5oTCgKPUYupMq60ecUB/VC1cGN98Qj
	 yLaiRnWmORSgd6D+vMCdv3iM6SZSDNuOGQW26sC//3jLmmvIpGXAkMAxKVFrT/MScNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ao/UJrtE";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71327606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71327606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ao/UJrtE
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f71743cfafso22777665ad.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 11:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228677; x=1798833477; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z19N/jrPyYhnsrMjN42xcFCbTfNH2ocVeKGhG5E7RdM=;
        b=ao/UJrtEHmN/2zZz3VwT3bUSQjs7pCRIJDDhLEXm1yMQXjENYzAGODhr8xp3/zJdFE
         /Ws2mZub6lN9T4xkh+Ybhm74WPaK9Pa0efdezhHSw+8oCdWlAq8Ld6CkYo+atu7rAqy2
         coNfhvY5z4Hgw9uLmpMhJrcr/ADCu7NpFY/F0dIzL3f4jrTxvY3HZ38QAClsG5p2dWb3
         rSQh24mSQ8Ke2MBzkWURuwNrlP9hz+hEC5yaWQDzLJC/cQ2XMMRD3iNMbtxq/6lWjlD2
         0c0BmKbLXjG9hxol6oiDwB8aTkSFK+HQ3Y2HSi/dOSNbN5fTUq9pZSEVm+N0raqj0eg/
         OARQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228677; x=1798833477;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z19N/jrPyYhnsrMjN42xcFCbTfNH2ocVeKGhG5E7RdM=;
        b=n16SXWnMqNcEpPFNyzWbXv70QhNb4e0q56HAnrKAGBYuSZ5+ciniOgW+66EsEoYsuZ
         5T66BjvmO/o6HAYNk5nZLSsoXhRX7JbKfQF/JphtyKbDrSymBcS/u88DaQFrVKkRSuMz
         cVM4rqJ0Pyf/y4QvQ4/britKpHHDpPJQT1d4K2w0ti4HmOGqxGB48OeQpP8NJtZLHXT5
         pUhfDha7UdJqW70dAfhc7VEoJy4Fzh3B7Z74qU8Ktbs1owIXblz6WLCBXKm2zAp5TQaL
         twqkFsDhi53AZgWF5pnmZj0EomQ0MyPupIHTiMUTroHhWL8XJiDuOy4MpgZHJohCFmXD
         9PGA==
X-Forwarded-Encrypted: i=1; AL+hErFBu40KxA9wRIjKk9FkUywSpre6sp9AdugwEQxcdzRTCerLUeTu1daUcmmXw0FwwBW5QTRXo9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOLNvddmJyzJulE8GKjBWfUdB9omA1PFrwN6NwoFAJXAP1UgVi
	eDTpAZLNgS1gPciCtKGXXV3sZaTAlsvujTY/zUstKjXo6n55DjLSW4Y=
X-Gm-Gg: AZFdTZcPDLMVcpK6X3lf99UgSGUEI3M7jTu+RvnhWt/suos+EE8lyJ5KUSwhc9xwVks
	duHd+kSIuZYK2E0tHnF+Uu/cHum+9UtIPDgw/Bg2wBpP3vEcRCuE+pKjFsxWiQsK3TLsvcrN1LM
	kcSLrS9L3I4OoJqdtzHQlfMd9FYlXbZgYSISvyPHfpRMmMireoeixakmaRK9wQrbCBZ20OOO6e3
	HpPF9NixyFo0OxZF+OTFLJocW97VbWod4aLAg8StE51/IXnF8PofbEy37iBIQ0NR/SM90MPu8cF
	kMQK0+nd/VU5JwJu0d+l5Xd1AsDCmxv3VjJWakT2/OVVBXGkKbeTTgN2rlmwg+x1iZi+WcMd8Ug
	Ae93gI9oHdxxrvOcuHxNxOeG5KZZTRvhB5QtpbsrV3MrbJ6K4zB2ojexpqbKp8h8WT7YbXPrY++
	TMq3boQyRm8evFfcMlw/X0VOobRJm+8+xfegqwq78hh4MKv6JLeXyO0pv6EXv//4L4Bbc7sGkvb
	BShRdkoMdzwjQmGTyehZ7Dch5J/iwspFNjLD2sq4sW3LLDdvCPsDzuEfEGlVPGvOyuLK0BpLOIh
	pTeKvFSAn81i7xO0nC+T0vTvqef708okBHwTfqIsTonrGanhUYJ47VR3saqkubFNZciW/ixBTpk
	DvJRaS4rfDpVPtHRpgqkFB1+BxAp9RD7t
X-Received: by 2002:a17:90b:3d92:b0:3ba:3145:1892 with SMTP id 98e67ed59e1d1-3bbbb48b26amr9391992a91.12.1798228676520;
        Fri, 25 Dec 2026 11:57:56 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-250-209-150.us-west-2.compute.amazonaws.com. [44.250.209.150])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm34262175a91.16.2026.12.25.11.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:57:56 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3] usb: gadget: f_tcm: detach the tpg before freeing it on rmdir
Date: Fri, 25 Dec 2026 21:57:53 +0200
Message-ID: <1798228673.3800-2-zeroxjacks@gmail.com>
In-Reply-To: <1798223150.9685-1-zeroxjacks@gmail.com>
References: <1798221552.1609-1-zeroxjacks@gmail.com> <1798223150.9685-1-zeroxjacks@gmail.com>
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

usbg_drop_tpg() frees the usbg_tpg, but configfs drops a tpg without going
through fabric_enable_tpg(), so a gadget that is still bound keeps the
object in fu->tpg and dereferences it in usbg_bot_setup(),
bot_submit_command(), usbg_submit_command() and usbg_submit_cmd() after it
is gone.

Call usbg_detach() first.

Dropping a tpg that is enabled therefore unbinds the whole composite
gadget, every function in it and not only f_tcm, exactly as writing 0 to
the tpg's enable attribute does today; composite has no per-function
detach.  A tpg that is not enabled is untouched: with no UDC bound the
detach is a no-op, because unregister_gadget() returns -ENODEV once
udc_name has been cleared (drivers/usb/gadget/configfs.c:256), and it is
the same call the enable=0 path already makes.

tpg->gadget_connect is not consulted.  It is a plain u32 written outside
any lock, and nothing reads it after this change, so READ_ONCE() would only
annotate a value the teardown does not need.

The detach takes opts->dep_lock and then gi->lock inside
tcm_unregister_callback(), while the bind path holds gi->lock across
usb_gadget_register_driver() and takes dep_lock in tcm_bind().  That order
is already there for the enable=0 path; this patch adds rmdir as one more
caller of the same sequence, under configfs locks that
config_usb_cfg_unlink() already takes above gi->lock, so it introduces no
new order.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>

---
v3:
 - Say plainly that dropping an enabled tpg unbinds the whole composite
   gadget, all functions and not only f_tcm, exactly as enable=0 does, and
   that a tpg which was never enabled is untouched.
 - Note that gadget_connect is not read any more, so there is nothing for
   READ_ONCE() or dep_lock to protect on that path.
 - Note the dep_lock/gi->lock order and why rmdir does not add to it.
 - Comment: the detach is idempotent, because unregister_gadget() returns
   -ENODEV once udc_name has been cleared.

v2:
 - Detach unconditionally instead of testing tpg->gadget_connect: the drop
   path does not need the flag, usbg_detach() is a no-op when nothing is
   bound, and it is the same call the enable=0 path makes.
 - Move the forward declaration of usbg_detach() up to the drop path that
   needs it and delete the now-redundant one, rather than adding a second.

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 3af2841..9218311 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1748,6 +1748,7 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 }
 
 static int tcm_usbg_drop_nexus(struct usbg_tpg *);
+static void usbg_detach(struct usbg_tpg *);
 
 static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 {
@@ -1756,6 +1757,16 @@ static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 	unsigned i;
 	struct f_tcm_opts *opts;
 
+	/*
+	 * A tpg can be dropped while the gadget is still bound: the rmdir path
+	 * never calls fabric_enable_tpg(), so nothing else detaches first.
+	 * Detach here rather than testing tpg->gadget_connect, which is written
+	 * outside any lock.  Like enable=0, this unbinds the whole composite
+	 * gadget, not just this function; it is a no-op when nothing is bound,
+	 * because unregister_gadget() returns -ENODEV once udc_name is cleared.
+	 */
+	usbg_detach(tpg);
+
 	tcm_usbg_drop_nexus(tpg);
 	core_tpg_deregister(se_tpg);
 	destroy_workqueue(tpg->workqueue);
@@ -1826,7 +1837,6 @@ static struct configfs_attribute *usbg_wwn_attrs[] = {
 };
 
 static int usbg_attach(struct usbg_tpg *);
-static void usbg_detach(struct usbg_tpg *);
 
 static int usbg_enable_tpg(struct se_portal_group *se_tpg, bool enable)
 {

