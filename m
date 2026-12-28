Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477188;
	b=U6R7AuL1r0Uj5BOmikoheGDRKpEUUtGiQUqvNR0X8BAgRIcfHgcTvDykNTQfWaohf/hm
	 QdsJwWD6/D3UI03S4HlXnrgJvHImsV/0Ies6U9pXCKkpt5A/lwSCF+bbrlTww10rDzC8w
	 tcNCrupzoZ6ayELaNg6BGEILo5xU4dOOWe61f+9qENaP4wh4oNdT7wLfymm4JXgWoz9eq
	 UantGbo+LoWYWzeIcZHSbWC8kFPaes1sl4slK7x9nqqcKBT5FDwsQMMaV2aToYbdHwb/x
	 6yPj80Y84HzKKD1LEUrJ6Qc3ljxzdmX6c7cX5wi+pkGGqfJ+EATT9O2Ptsu9Jn6gLgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:Received:Received:Received:Received:From:X-Google-Nh-Sender:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
	b=Bzebqj8+t/UvSecaOfoDyiSQLG+2SseUl7Hjc2yBSZwfJjcewiks+o9ouqJR+rZfYYuJ
	 vkzDgL28ZsQI2QZavcADn79VIW5LcuSIb563Fv6dyOwaMX28OKQH6YRW0jUKkO9drpPPO
	 irEqVg/ecRQCGupwuZV2mi8C03dWfqISD5JDuWETcbdvbizlw9ZJB7f9gdTLMePQDXAtA
	 fcwQYEt3LglV0Ja5KoUHj8kHhcqkqb0O1LUxTEy9E7vwuot/eav0vVCUnfAG3FSO2xDV6
	 TfKi7WnI9Qz0ZXRTqOYNbi9AtieNXAdiGOxAjF5lB70NiGkEPbQA7lpfn8R2O4CAQYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IckgOinf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D9B606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 16:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D9B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IckgOinf
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-953962ef897so540729085a.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:59:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477187; cv=none;
        d=google.com; s=arc-20260327;
        b=FCjLR9jQFZj7mqmpAAq7DyyVoJ0KgtksNi4LwW6FX0knxRgkGN2/yyYod8EA5Pxysz
         bwb9xT9/M5KjSdSMwQIFZYJ5YtnTo4CTHynBIEedjhqNcVzU/6M27DIe76/UbKfYMO1y
         82MGKMfdrr4N1KRprUXpzzNDcd94YjCk0Y715FdoTNY0nDxfhkA//g7tOtBt2GHU6dXw
         8L+dMh8syk1TYi/lKgfqG5xCdKWOIPj57Aop9yrVV5KTL1Uqc9lHu7RTAh04exvNH/g2
         7OOLo7xH2KAa8wn3neulz/TQg8+XIAgImWLNjjug/QM3R76ulguk8ns+sNqkP0KB/PhM
         TKLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
        fh=1Pe7gHqF2+AnfECMvaYpnvTuYKLiqsqqLhgP3a9SbE4=;
        b=jTVW8X4XFFSNjfpU2+g7RbiHJ2Ljfh4wGR6hi9LYxrfv093XonYhVIXQo40Tt6WCix
         Onzz2C7EkBsLwkLhyHxWk3LBOT1aCBJ4X8YCs+SdBKCR8Db+h0Fl8ADA2lMTnLDL4zkv
         g7O8myO980zUosOCRzXRd9DyWuKfSaEv6mCesWmNfHa+qUZyquk85WJta3cb01+Ucko9
         cxDm6f+Fb8bUNGvT+SwXqwHlcHelHuKwmTpH+hDIseKervxhdNJIMbuJPGjs6BdyfpRp
         IxgreVevAT/RtvtFqgJvaclcxakOuafZQadzSavVlRTUPpA5vmvQImqyDkqC/mGafMDD
         3wog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477187; x=1799081987; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
        b=IckgOinfnVXP46XiBC9z7JPNP8m/lHpYCyqZtyA+GcmnA5o+CwpsEX03HFab/5f/kG
         5OuOuWOehasCDT5nJkwpvITgTFBQN4iCtKKBvzCVuMVEJ8ujNaPLmycQtymhk/BgjXzQ
         CrW0zt9xvRw0dY+OdmrlNLqIOHSVVwjKJO6utV7nSyqLlre2zt/nAErsoZi2Q8qr9d55
         ddlyjfRKCZZkLJeft0rz8jcsHvsMZyj1c+ProYJVo8wie4HWYCXn+37nwIugSbwBN7qe
         TGPC+98iMbt2ktwjPq/vHoZje2r3ZaalsmLXTtpEcppxOAGvyM14jCTJUw7Wq93LtFpo
         jeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477187; x=1799081987;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
        b=r4ORRxXM0pnSOgONRZ+qo8/wcb8S168wzEtXP3eu7xXXN2LEvlsiPjMX3Jm3JqUrZn
         5XyAkF9cxrPx42NPpcvVpYrpkJ3GMXs9GsBYKJC5jlivMVR4JuD72ddt2DzCYlx+aYCg
         40nhLBrBlqxiO9H27Yg7z9vxGlHtJ+W6jPzoXeLZmpCSM7RTUKKZ/8fWfyOC9vD1R8Xo
         JZqQCCCmRCO15i25KQdQNajd3wkzv9diN80INDBT3Uue3VJ2N6mK+ukpuTuS3VN8O6ny
         dLIiLfF+AVkcSWn78tDOLiPeSY7ZTvDxFwKsedM8PKNfBNh6xaFY3VVhWmYsYFVio5PQ
         WFOQ==
X-Gm-Message-State: AB4q+uFuW5zI+g4e/Jeb4ib37WfFCTGwKcqk0zJlb+/FKc95P04EP9WK
	alxXnyg8svLeZ9b6YmWeAJtNM82BinAwNXdgUeyAnAP05UUsgkABypB6go7FQcfvGwtWOvLtcTW
	qxqUAgntI/8K6dpi6gGQElbfPpKa/1asurAiwuwo=
X-Gm-Gg: AZFdTZdle6YSuRsNTp9xm+Za+yKmJeyJE0ZmcnL4FgpWquGXPW8/jT9xYbn3ypIcDlv
	buxbW7+1zoZG0TYZ76UaKkOoNA/0b2P+iHJiyTCfBVZX2YQiq4CqyxHQDua2v4/90gLvyLtDz4P
	dOryT8a8X/VDsJ2kqF+IZIgsOpxB6AAGpv3RW9SdIHuLXNh28+rtNdPn2Hqy+ZtDgQO0HbKNg9d
	kW88wzXumPrtkWjNOPDiP/sG/kEZQ9j+fA/xJbwoDxUk8mbEES9NeG3x1wvUgOBvsk3E9hdePhJ
	aC/PkDMrzS/eSaTmnVbDG6D/Vnge0RooLsHyxSBYcfDN7YHeGOAEwxQuV6qhxsioxntSwwuCsUl
	qPLwJgqnZa8ieXCUmZE8HbEAN71gKlTf7n25xOlAUhCsJycApF/GT/JSP9g==
X-Received: by 2002:a05:620a:2848:b0:955:3565:6e7 with SMTP id
 af79cd13be357-9562ac99be5mr3696016485a.36.1798477186663; Mon, 28 Dec 2026
 08:59:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:59:45 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:56:52 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:40:15 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:44 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:25 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:05:51 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:53:36 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_UqEIkhYOITZZsRiFt3p4n7MHQ97C68QvQ8MmK9t9GKO6ObrA6Jp0Mu-eIBOimkiFJbRrZpkg6AMRk5Ep4c56QF6ypvWQdoPqpK_mz5sqG5kObk_-qKl3XM0vmtozSyw_eBBvu1ziUwFFN8x9f_uo8YrSqKYZ72q9MEUHArUctoAVgnjLGNKz5BL6eXdpMEwkp294QuojfZmwGVqkRVv2K19Xq0AAnzEaT_uyBiLYY1jYMb2nbFj3IAo4SwhFGLCfg
Date: Mon, 28 Dec 2026 11:59:45 -0500
X-Gm-Features: Aa3M54qravSl0cTz9q_tSpglZVD0pgVRiPts9YA7dmLEp1MY9r9-FBqEj0Vr1Gc
Message-ID: <nh-c58308a1-524a-432f-ad8b-7e2696f7094a@google.com>
Subject: [PATCH 6.1.y] exportfs: release get_name() file synchronously
To: stable@vger.kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, amir73il@gmail.com, 
	linux-fsdevel@vger.kernel.org, linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Chuck Lever <cel@kernel.org>

[ Upstream commit 49184daab01674ca400cbef58ee101dba6dbbb9d ]

get_name() opens the parent directory with dentry_open() and
releases it with fput(). From a kernel thread, fput() defers the
final __fput() to the delayed_fput work item. NFSD threads are
kernel threads, and NFSD reaches get_name() through
exportfs_decode_fh() whenever a file handle's dentry is not
connected to the root.

On a filesystem with more directories than the dcache retains,
nearly every READDIRPLUS needs a reconnect. The deferred releases
arrive faster than the work item retires them, and each pending
file pins the directory's readdir state. On ext4 that state is the
htree fname cache for the last leaf block read. A 64-thread NFSv3
server under a parallel tree walk showed unreclaimable slab growing
by about 90 MB per second, and the same workload on a 5.15 kernel
ended in a global OOM.

Commit 5ff318f645eb ("nfsd: use __fput_sync() to avoid delayed
closing of files.") stopped NFSD's own closes from feeding the
delayed_fput queue but did not cover the exportfs reconnect path.

Release the file with __fput_sync(). get_name() opened the file
itself, read-only, on a directory, so __fput() involves nothing
that could wait on the caller.

Note for LTS backports: Kernels before v6.6 need the __fput_sync()
call guarded by current->flags & PF_KTHREAD, with a plain fput()
otherwise.

Fixes: 4a9d4b024a31 ("switch fput to task_work_add")
Cc: stable@vger.kernel.org # see above, needs adjustments for < v6.2
Reported-by: Danny Pidutti <danny_pidutti@hotmail.com>
Closes: https://lore.kernel.org/linux-fsdevel/DS4PR04MB9846BA3C16BC5ACED8B589228D952@DS4PR04MB9846.namprd04.prod.outlook.com/
Tested-by: Danny Pidutti <danny@lightningiq.io>
Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>
Signed-off-by: Chuck Lever <cel@kernel.org>
Link: https://patch.msgid.link/20261008140903.2784-1-cel@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ jiawen: Guard __fput_sync() with PF_KTHREAD as required in 6.1. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.1.196 QEMU probe called get_name() from a kthread
and observed the final __fput() before return after the fix. It did not
measure NFSD slab growth under sustained load.

 fs/exportfs/expfs.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/exportfs/expfs.c b/fs/exportfs/expfs.c
index 3204bd33e4e8..2ebdf2cc26ca 100644
--- a/fs/exportfs/expfs.c
+++ b/fs/exportfs/expfs.c
@@ -337,7 +337,14 @@ static int get_name(const struct path *path, char
*name, struct dentry *child)
 	}

 out_close:
-	fput(file);
+	/*
+	 * @file is the read-only directory opened above, so __fput()
+	 * cannot block on anything the caller holds.
+	 */
+	if (current->flags & PF_KTHREAD)
+		__fput_sync(file);
+	else
+		fput(file);
 out:
 	return error;
 }
