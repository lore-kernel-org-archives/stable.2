Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123461;
	b=5kEmgQu0oABqrMcp6H8bNoKWlzIxY7snemrJZuFaekjSJkmwAI1zUGIL1SepTB2vx2Tm
	 ljheuPmSjEH2cFaAdFnrSOXQjvvOEMMI/kQgV/DHyon/hDwj4ZvM6w0yrK3zvfAHr1O/d
	 Py0TMxdUQgsetCVFE0ts/vvEEfTK3D9MJR1awAwqLNPQSFL1gzUWruWeSVoadUnkvaI3K
	 C3Tl4E70k1NCAPAcduTBMBFKOSGN0ZAI3Hhj9caVVswcNvxM3rVpfdMLuHysTvH0H6pUn
	 Xa0v8APdc73t4f1hG/lcPdt4q8K/JEx/oVgv5hgBIk98l+EeyvQOtscq/lfGPrtyyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5mxxoG1KZx8iyf0m53tgk7laI8khFzLWrGBjBiUuZTQ=;
	b=q2XwzhpO0v8X8DKaF2MggJMpsZ4z1ALP1QTi85hxemgmYIUd08124UBSFjDGZTVmcjx+
	 3zZrPpQYYEHR8BZeu8695iBit2jW4TSqjq1Kqr+zE3Hp6hon2k7ESouFO9LzJ35RRwHc3
	 nDiG22V5314CxV0MbOhVxGli2GP4H8RFm/1O4u1tMaMQZqbjbS51W4OLwpthLWKi+tW+v
	 jGzCHFtjuzGrLzB9KayZMaftXOAAhFtj8UAJxPJndWG2IvlbQWiQ096V2mITWWio6rBw8
	 bAAdRGNDWcdeUe0erlOmKf8MOev2k/uXPoD3NKSiamfTI6+tpstfHKNc3N4fiWMpEgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMcsCaMO;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B51606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMcsCaMO
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso4926945eec.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798123460; x=1798728260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mxxoG1KZx8iyf0m53tgk7laI8khFzLWrGBjBiUuZTQ=;
        b=uMcsCaMOz0zjCnt4TojRubbc202exkRL7fH9Pycar5GR6fumKbC39WRsjo/5a16RFh
         Q7qeD5t3zJi4ZgqhwWue20jfmNpH4ZbcAo8HNDpZlM2wCDNhdELklhKfS517NINvSxxx
         Qj0dLE2lsV9PaNagzABpJAoupCowKTCB+XMdZRFAzVPAVxdFs0B72rIy0fESOpNaHlag
         eXzoEs++nDks4otUvM8kjhY5Srcag+QhrCYFS0OTSnRUyeLN3PaQGJyRuJtKqofYk3KY
         eh445+vwfuyTMM4DTy6uHdfn3ayJBThHkL7P50gmx00+1jS0kfCOqRt2tVt3p3+UZAi6
         1hLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798123460; x=1798728260;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mxxoG1KZx8iyf0m53tgk7laI8khFzLWrGBjBiUuZTQ=;
        b=VvVDRCP+W7yHZRFF2GqR4wZDQQqgeR8zv0ckKvi0F/yNHUE/cdHdkyGiqMCS6YZ5mW
         pEMoscG58/VVqsyCjN34Z8b/o664aVqposM5DG6Kd3Gje27mykj3dlazMmWXZDBrt475
         rlioJLuCTHWDZoFSPlYnd7RoK9MW8EBC7My7tG05mD0LZaBYyWOg51k+8Q5vYb1rLt7C
         00di4IMbJNR589VfjGhGsdF/q7mZ56+L7hYTSIPZvZ2pgUMRoKNQ4k+e8D0RLQIEDV/K
         BoIXjawZwIzGKodd7VcKiXRiHeEZx07ZaeE/AntW69IJxMa4XCLdnxWKtN8qOMwgthiY
         y0wQ==
X-Forwarded-Encrypted: i=1; AL+hErGJfCm3cSk6AGHJsUT0Z/lBxgXz332MoleuDefBv3VmD5ilCu04AnCPauskWe8Xhk19F+NbN3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Sh0ZQM9BSqv4wbLYG9OZtCdnEYbaywzCzFNsyncFA/BW+nDf
	8eQCeWYT1HaewO9okYPP5XxpwtlL/ypCw0B9QSXlc9IrGEQqmL7c6eo=
X-Gm-Gg: AZFdTZcFh9Z4DLs03v9T0r1gkCFiqK0B9FMcwbCZI8Ojc1IdAwh41B1J2wZO4P8EBnN
	CaIENPITLP91LUYdkI/wpVY8strj2S5oIAxjbkwsShYO1lP59WQHO9IBidaO457RF5FGUhvR+z+
	R3A9syXMBrUyQiUpoVaLBZHevChiTz+Lwa9oOOV8+41dDpGNBcJIiTrDlFVsvFs/Ag5zxdjMJ5j
	LqAs/XxgnPuGTxKNhomrFky1CJKLU2OR9Fb3bGW1uyq/zZuG8dbNOOq+lMLJcQ7x+vvb0+d9Fqy
	vHFDTT2UZfuMSuWxLTUAPZCUNOzR50NLKrIw9l4prJwTjJFyg8hkrWdwZEiBcNPbBZgqzgAYNYe
	m8xtgSCE+lyvUsOc92uZez1iUkruZSxBLO16LR1DWNfL9gl07uDxsFLuTKASDe5musCND/spzZp
	Kx5KpoR+847NoZ8qOYTlfaXik/2w4vll0MgKfCdtmVzI8dWyEZE5wpeop/AGeSSiLO04+q3musz
	DhKOuiQMLqMJ5SBIiIl0VZDiS17JCqyNR39wxwIEaFtwGI7VlHyu3aEyGrWDzoGJJZpMOboVCIV
	hTJg7h3H8ePD1X5pcI3BMfkO+WS22JSL/xmyCkLrEHVRwNKLzSIrCXXEmPR5
X-Received: by 2002:a05:7300:a94e:b0:386:a193:7eeb with SMTP id 5a478bee46e88-38b27904de0mr12851159eec.30.1798123459780;
        Thu, 24 Dec 2026 06:44:19 -0800 (PST)
Received: from localhost.localdomain ([144.90.86.124])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm5861138eec.7.2026.12.24.06.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:44:19 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_fs: Detach descriptor and string buffers before free
Date: Thu, 24 Dec 2026 16:44:18 +0200
Message-Id: <20261224144418.1087-1-zeroxjacks@gmail.com>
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

ffs_data_clear() may run concurrently from reset work and filesystem
teardown. It reads raw_descs_data, raw_strings, and stringtabs from
ffs_data and frees them without clearing the fields first, so a second
caller can free the same storage. raw_descs points inside
raw_descs_data and must be cleared with its owner.

Detach raw_descs_data, raw_descs, raw_strings, and stringtabs under
eps_lock, then free the local pointers after dropping the lock.

The later null assignments in ffs_data_reset() remain.
__ffs_data_got_descs() and __ffs_data_got_strings() install these fields
under ffs->mutex, while reset does not take that mutex. An install
racing the later reset assignments can still leak a newly allocated
buffer; that separate install/reset synchronization issue is outside
this patch.

Previously reported testing used commit 36727e33dc6a
("myri10ge: fix arm64 build error") with KASAN_INLINE. With a
diagnostic delay, reset work and filesystem teardown produced a
double-free without the change. The same overlap completed without a
report in three patched boots; this is not a statistical result. In a
pristine QEMU microvm run, 39 boots and 1,199 unmounts completed without
a KASAN report. This review did not rerun those tests.

Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

---

Concurrent reset work and filesystem teardown can both free FunctionFS
descriptor and string buffers. This patch detaches the three buffer
owners under eps_lock before freeing. The diagnostic KASAN overlap was
clean in three patched boots, with 39 pristine boots and 1,199
successful unmounts.
 drivers/usb/gadget/function/f_fs.c | 23 ++++++++++++++++++++---
 20 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index c4fba4d..7c7dd4f 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -2316,15 +2316,32 @@
 static void ffs_data_clear(struct ffs_data *ffs)
 {
 	struct ffs_epfile *epfiles;
+	const void *raw_descs_data, *raw_strings;
+	struct usb_gadget_strings **stringtabs;
 	unsigned long flags;
 
 	ffs_closed(ffs);
 
 	BUG_ON(ffs->gadget);
 
+	/*
+	 * Detach every resource under eps_lock and free the local copies only
+	 * after dropping it. ffs_data_clear() can run concurrently from the
+	 * reset work and from filesystem teardown, so a resource that is freed
+	 * without being detached first can be freed a second time by the other
+	 * caller.
+	 */
 	spin_lock_irqsave(&ffs->eps_lock, flags);
 	epfiles = ffs->epfiles;
 	ffs->epfiles = NULL;
+	raw_descs_data = ffs->raw_descs_data;
+	ffs->raw_descs_data = NULL;
+	/* raw_descs points inside raw_descs_data: drop it with its owner */
+	ffs->raw_descs = NULL;
+	raw_strings = ffs->raw_strings;
+	ffs->raw_strings = NULL;
+	stringtabs = ffs->stringtabs;
+	ffs->stringtabs = NULL;
 	spin_unlock_irqrestore(&ffs->eps_lock, flags);
 
 	/*
@@ -2342,9 +2359,9 @@
 		ffs->ffs_eventfd = NULL;
 	}
 
-	kfree(ffs->raw_descs_data);
-	kfree(ffs->raw_strings);
-	kfree(ffs->stringtabs);
+	kfree(raw_descs_data);
+	kfree(raw_strings);
+	kfree(stringtabs);
 }
 
 static void ffs_data_reset(struct ffs_data *ffs)
-- 
2.34.1
