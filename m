Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796979906;
	b=VGF6twSgbMmBpob37t/swNn+GL2beqLLrOBaYaft4Tq2bXr75FIah5WN3ewX5qRvy7e2
	 105GN5ij/bRGq2QAvorXg/H/Si9ghLGkOQm4tIVf9IPlTCtCPMF/2ftD+/eNugrbcq6wD
	 dH6ZaVgUALCV7fWFCmY7mmpQkYcQcWn+nanjWAEqnkPrdrv+5mfruRAkQLxtpc6vDqSyq
	 PaF+Y8Xm35DrmtG0SuJ3nWFKQCORCSAstGP5tT12fr71JWnuYaeMpNP6UAjNMfOkPdXWa
	 52CzEqx6B0xNkH+t2R5Vlnvlwtm55nJL/qom6TTvte1y/NXYPqOI2F/RdgMJjedXQLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
	b=nxB9BkTH4ZrSoxG1OMnv28Du5w1600k/+18GLiEW+s+1M8LuxwxUvzSD9PtDwDXo5YcO
	 CeHxkGR6wgEww20SKs32I2W99EtXs7cI17W4kagDzgAfBmyhqnG52sVUE1uHt3Ox77Mkx
	 QUMi8Iorg5WQnUy8YTlXd5d1zAnF98dJa3coehl5Fako5O2SLxdGc5R9fk6jsiijB3Did
	 9UXU1ZryM3cm317QS7d1r5g3c95yvBbh8yQY8JY/jnmza5HzaZKoNuAbjnB2pK5HxCBKA
	 FWtJy+1lKG2NLtoIzg1zh2tij1pkYYyDciGzocEDgRC5ISDP2c9OEHu3Ide6cTzr8Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kxCcAgwP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D74606A680
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D74606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kxCcAgwP
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso803657a12.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:05:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796979904; cv=none;
        d=google.com; s=arc-20260327;
        b=hjACIFY4zAFZ4GI0ZRjRTcdiNnPlC6BpTveFp5rnPTdNaXKD8/tIM/CgYKdsefohqn
         vpZu6naj3S2EYEHhHp7rlpC73Y4ichRtmKAEGGdiIVY85NI2hMtUQkaxEqT88cwibMo6
         s8ZD1TAUsyOEqz4Ryf3i91JncCoepX3oZKz+scZEa1WDvXFPfTDaD68rnko0gXgb4SFA
         DhhTVtLjId99fc5lheHXPGeun8oNj6jGZ14eQuqu0S41a7d9O3m91XyW3PTOKUcAKSWk
         M9fosf2oR+xpDYagePUdIx3zA5Q9N64t/P4wRhHP3HSqUzbukNbhvj8gPsxAEdbHl663
         wgqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
        fh=QBx3uem+5E6syQ2xqAFNipIETSnAJJv28S03KasaMdI=;
        b=gqQSXbGd3Qg1ZxmjJj8GAYIlyRVq6WSOuixMv9vZGSQzqRWpXKgehIbnfNc9EgUPPU
         PULX2DhBRDTLOrM+HO3aFxI86YBbGrLGdZfgoyBryh5RizXpLM5J39LgjpCug7UgW4Rc
         JTFsmBhbg17Xxwlos99vdFo/Zj3KcV4+jN4AoiCeYALTWczH/2/p8ZFxMBalnkxQqQFV
         aUiRSljLJWWiOtSQChJp5pptwLeNj3bFgc/0CIYQmKMjKDvbOXW6XzTFDM9x6BLVzEol
         H9m+z9zAnSzFrB0kOtMwUpiBbeWmWHrxjDs5Dm4drrGimcAVqUsXh7jJckuzV12/EHsm
         MuZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796979904; x=1797584704; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
        b=kxCcAgwPRLSldjQdOnAyBre1fUugouahqX2LgKwqIDA2kFLJEA+JyFdCJXNwcKGmzX
         SYhEHXxopXKjemC9HYUM7zZZeVWHltNU7IguH+A+yOOX5L47BO0lnvbq3KGqOirUImv4
         VyXzZkYq0xhFIWdwEkabBbYyByiWIEA2S9tPG2rPZSdLtvBuCsR28IAyTMHrk8rFvLU4
         rryNbq1cz/PXpzFxb9gUj/hUGvEf/7Uonh2yLXRPuttG0dZ3MOBg9Al1wdcX8tSqrYBC
         e2+p2oMb6+raH+n9Es7F42AWtMZyHx/yB33VVfN4Nnwrof35GPwuQjwnGEXXELZeq/LG
         +AKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979904; x=1797584704;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
        b=zjEHJi/dUY5x/bTZ8dCPEXN17wXMjrvNBO92BPocpACvhkvIXhT2upBxy332+lmyfc
         pMZCCcGsEDMJoS93FW1QjIgNSM2AmYpRF4uQT6zteElv7iMvbg4zqCpcs52cH5SMdg4O
         8Y4a0ZTgdXe6MCrqzcLa6aomZXcUCXg8ljp2BjDTrAWgEriSMd+bsKLOtME9RbmWpClQ
         1FVitEqoQ/CzSi49rVWrEV5ItTD4cT+T0///MPw21ebPe1NuuZJza+GUQfdwQJRNi72c
         QzNdULK5BuqItjI9D3lzoZ9jLBSdohVLWnwQdatYNix7GAPtcEvWDlIN2+KGt0bPfvp5
         vmfw==
X-Forwarded-Encrypted: i=1; AL+hErEFlMAbKexJr8YkJNdCjF1YHcTS40KSPl9ZksR933EnLkf/W4KpK9ZHkh6ejDK9QNAPvbBijWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA2ibB0uYCZovEppJBxIRC8qd0Y7x7eZD0gZ9gxQEc3V9Uq7AK
	7Wdx5mXVGEOyQXm7tJcntUhexgnXPg6GRbwHddu2Pzefy44ce20Azu0AZLdZVHCpWCal+RTPPEa
	+NfJZ2rJVKAyvDMk79ooLZ+4fXZ3CU/684g0zZdlneQ==
X-Gm-Gg: AZFdTZeHR4UtBi0ud/utm5USfBXjNsvN9o9sU0ueCY5sDy15e1aCghDS88j8gbUJWAW
	LpcDTdOv4hzQLt7rkaLV0T5RwQtYLAgI2QLp6mbiAb5K/AtkSVnMkF/AboURJjN4BiRn+jtvVjP
	VvlOweYiuTNdH5mehlHPQRPP0ixEbBfbre0fSYwBI4M6lTQkzhAYXbv3iWKsLJsNQ2mUUFS1t9y
	SUfEzWUIo0+UCUr0queUZelL9ugSIzP+cgM8w8TZ7VevBJhZna9lgxNF0MPDvwZ/sD03H8TJwC6
	NLZluEu3BugFSclSmzgsnLvrk4nDCl0EtZ+FpNHbYAZME3k/qyiLZ2HhGK7LlAqQoJQcHj01Or1
	+TPgzxg5eU2Y+udZ+kpw7pjJdUWv5J/nEU7Gb4t43sVy2oy8vatGt6H821IpsBe0J8hsrvKdtUr
	XQg6BB6oibRAEBGIX5i6v0v6XuylQ=
X-Received: by 2002:a05:6402:1f4f:b0:6b8:8146:a115 with SMTP id
 4fb4d7f45d1cf-6c168f55625mr1199296a12.2.1796979903628; Fri, 11 Dec 2026
 01:05:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210134637.2780469-1-max.kellermann@ionos.com> <20261210134637.2780469-2-max.kellermann@ionos.com>
In-Reply-To: <20261210134637.2780469-2-max.kellermann@ionos.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 10:04:52 +0100
X-Gm-Features: Aa3M54rs2_MKagKt0KM4OjxA7aZpn1fnJ06n9_zTG71kcp_JLdTCTD7LoGNVH4I
Message-ID: <CAOJNxRLfeyhTgjYXpM8xDhDupO5uFQ6P8AaFeJdLY+acQ35YnA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ceph: look up split inodes before taking snap_rwsem
To: Max Kellermann <max.kellermann@ionos.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Max,

On Thu, Dec 10, 2026 at 02:46:37PM +0100, Max Kellermann wrote:
> ceph_handle_snap() looks up the inodes listed in a realm split while
> holding snap_rwsem for writing, and ceph_find_inode() waits for I_NEW
> to clear.  If a split from one MDS names an inode that a reply from
> another MDS is instantiating, both workers deadlock:

Reproduced, and the patch fixes it.  I held the I_NEW inode of a lookup
reply from mds1 for 15 s before mutex_lock(&session->s_mutex) and let a
SPLIT from mds0 name that inode:

  without the patch: ceph_handle_snap() sits in wait_on_new_inode()
    under snap_rwsem, handle_reply() of mds1 in down_write(), hung task
    reports, the mount is dead;
  with the patch: ceph_handle_snap() waits outside the lock, the inode
    is moved to the split realm once I_NEW clears, the snapshot has the
    right content.

One problem that the patch introduces:

The lookup is now done before the lock, so an inode of the split list
that is instantiated between its lookup and down_write() is skipped and
stays in its old realm.  The window is not only the few instructions
before down_write(): the loop sleeps in wait_on_new_inode() for every
I_NEW entry.  With split_inos = { Y, X }, X held I_NEW for 15 s by a
reply from mds1 and Y instantiated by a reply from mds2 during that
time (nothing delayed in ceph_handle_snap() itself):

  will move ... X ... to split realm
  (nothing for Y)

The unpatched kernel moves an inode that shows up in the same place
(tested with a delay before down_write(), as it deadlocks on X).

Looking up the NULL entries once more under the lock, without waiting
for I_NEW, closes it.  With the change below Y is moved in the test
above, an inode that is still I_NEW at that point is skipped without
waiting (no deadlock), and your deadlock test and regular snapshots
still pass:

                for (i = 0; i < num_split_inos; i++) {
                        struct inode *inode = inodes[i];
                        struct ceph_inode_info *ci;

-                       if (!inode)
-                               continue;
+                       if (!inode) {
+                               struct ceph_vino vino = {
+                                       .ino = le64_to_cpu(split_inos[i]),
+                                       .snap = CEPH_NOSNAP,
+                               };
+                               bool isnew = false;
+
+                               if (!ceph_vino_is_reserved(vino))
+                                       inode = ilookup5_nowait(sb,
+                                                       (unsigned long)vino.ino,
+                                                       ceph_ino_compare, &vino,
+                                                       &isnew);
+                               inodes[i] = inode;
+                               if (!inode || isnew)
+                                       continue;
+                       }
                        ci = ceph_inode(inode);

Also, when kvzalloc_objs() fails (simulated here) the SPLIT is dropped
and nothing is logged: mksnap succeeds and a later write to an open
file shows up in the snapshot.

Thanks
Xiubo
