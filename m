Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322200;
	b=H9je5xjHUtGESx1jWaNmODwAG5ke/RJuaYB+KMKdkWRXtiO2+GE3kaczhNJ0w/BHRJgb
	 NXncwe+kkXR1KXfGBdG+FQxEk1pyOP9TJvDLFOR8qc7kDP35xWky8v5/ojb7fEUQ0hPXZ
	 rUAEQTyRNK/KU6M4VS6mtqIfBw0P5C0XkgMal0JU6jq7+hOPAwdCJiKfPpjD41os8oZad
	 E095GbhnzsNQg4z/gd3Lj/Lqivvge2Nb9COrFhMUNhA9WE5dlhW7HmiPT5CNADoDDs5+7
	 5lI+h04nEvw4pgqbdgmdkF8bkSeohohlU78fyQsNaKZ7BsEWby9+y6M702tqnJ76wGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322200;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/qFs2oJbiPn+wt9/QxworkGMMevAfKJKYokRMrXCdi4=;
	b=sj2LJUQ8+D+OLnE2JRRiekSZ5DBdbzcyUAvSq5/eUXVBeq4GipGvhTnjSPFpPmiNKlPC
	 Nv2BO3cTCoXW0NA1so+IB5OjaXOieIntkKkiDiklzpbPF+kRnruXpomf8hb3D2Cpj8EAL
	 OP2OSy9GVklwrFRKL/GNGZ+voleu17v9KkTO0k7KqpYITtfrubdwkCfdNTI2euhnHNedr
	 ONMvsuk3wbr703xkRBrB8JIVXI1k0OLTOGSnIMOq885UpLQpew/akwlKX3DTOVMrv7zuh
	 JA8chaeMHaySGHC/PkhwgLD+7+3Eo3OWZgASABZGJfOaQvZaZ8XSa/gpity1A3kFp9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=omkLsqE7;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC35606A691;
	Tue, 15 Dec 2026 08:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC35606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=omkLsqE7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=/qFs2oJbiPn+wt9/QxworkGMMevAfKJKYokRMrXCdi4=;
	b=omkLsqE74VEOFGz/pSDKMz5iN/QC2gsLG4IYpL76FiW7aZIcr7QldjsaPPXxya
	rBqZg8XkvFAQvg/etWpshf+x8n22OYCky2tulnT5oEbagMa3Kk+vO+cxoqUyEEb6
	ryzqbfvh2r+o/DeZqUzpAyhd/2fUN9cf74ISvO8e94RJg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnzxHE9SBrbMbuNw--.41355S2;
	Tue, 15 Dec 2026 16:09:41 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] thunderbolt: hold sg->lock across attach/detach in tbstream_dev_make_group()
Date: Tue, 15 Dec 2026 16:09:39 +0800
Message-ID: <20261215080939.364044-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214153727.GV210128@black.igk.intel.com>
References: 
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
X-CM-TRANSID:_____wDnzxHE9SBrbMbuNw--.41355S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr17Jry7tw4kGr4kXw4DCFg_yoW5CFWfpr
	W093Wrtr1DXFyvvF48Jw1agr1F9r1Fq3s5Kr15G3WayrZYgryrAF1UK3y0kryrCrn7X3yj
	yw4UXan5Zr1DAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRW7KfUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gWR4Wsg9cUNRwAA3q

Hi Mika,

On Mon, Dec 14, 2026 at 16:37:27 +0100, Mika Westerberg wrote:
> On Sat, Dec 12, 2026 at 12:02:29PM +0800, Ziheng Wei wrote:
> > Without sg->lock, tbstream_group_detach_stream() can concurrently detach
> > and release sg->stream and sdev->stream while tbstream_dev_attach_stream()
> > is reading sg->stream or dereferencing stream->svc in
> > service_update_properties() / tb_service_properties_changed(), causing a
> > use-after-free. Similarly, the misc_register() error path calls
> > tbstream_dev_detach_stream() before acquiring sg->lock.
> 
> tbstream_dev_attach_stream() first takes reference to stream and
> specifically uses that reference to access it. Even if
> tbstream_dev_detach_stream() somehow was run in paraller, we still have the
> reference so I don't see how that would cause use-after-free?
> 
> > Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Okay but things like this, it would be good if you could actually trigger
> it, and then verify that your fix actually fixes it, and does not cause
> unintented side-effects.

Thank you for the review. You are right that once tbstream_get() takes the
reference, service_update_properties() is safe.

Looking closer at the locking and testing this in QEMU (KASAN + LOCKDEP,
mock tb_xdomain/tb_service against configfs), there is a real but narrow
race window *before* tbstream_get() takes the reference:

- configfs_mkdir() holds subsys->su_mutex across tbstream_dev_make_group(),
  which adds sdev to sg->dev_list under sg->lock, drops sg->lock, and then
  calls tbstream_dev_attach_stream(sdev, sg).
- tbstream_group_detach_stream() acquires and immediately releases
  su_mutex inside tbstream_group_find() before taking sg->lock.

If tbstream_group_detach_stream() is preempted right after dropping
su_mutex and resumes to take sg->lock while tbstream_dev_make_group() is
in tbstream_dev_attach_stream() (with sg->lock dropped), it can see
sdev->stream == NULL, drop sg->stream, and free stream before
tbstream_get() increments stream->kref (or leave sdev attached to the
removed stream if tbstream_get() ran first).

In QEMU:
- A 10s un-delayed stress run (19,090 mkdir/rmdir cycles and 42,288
  service register/unregister toggles on 4 vCPUs) did not trigger the race.
- Artificially widening both sides of that window with msleep() triggered
  `BUG: KASAN: slab-use-after-free in tbstream_get.part.0+0x1f/0x80`
  (freed via device_unregister() -> tbstream_put.part.0+0x6f/0xa0), and
  holding sg->lock across tbstream_dev_attach_stream()/detach eliminated it
  with 0 LOCKDEP circular-locking warnings.

That said, because triggering it in practice requires root configfs mkdir
to coincide with hot-unplug preemption in the tiny window between
releasing su_mutex and acquiring sg->lock, the real-world impact appears
negligible. I'd like to withdraw this patch so I don't add unnecessary
churn — just wanted to leave the exact trace on the record in case you
ever want to tighten it later.

Thanks,
Ziheng

