Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254558;
	b=4uZNWvuA942RcqovE1XLyKqbCzvoquQH/IxnCWeYCq/3qFIzTqI5mxDdxXuOTu2mq/I7
	 3WlpzEO6nqZqgMzlv4Uyvs/n5iqACtc5RQZc1Tc/s7wPiI1X5kd9scLoxZkZLV82ihTQ5
	 XIrxgcjqXfQ7xPP/dbaddD9OXCvJUQCfiTuF7TMcil8ay4TB18ufyy+PXVkaqyTwahNYb
	 taUuojCR27K8oiOw+4Mrb6wBexv1jp1vB3MSQErUeEvEz4CIuhXyj2NIoViz12rg7rBRL
	 GHmem1L2KwvwVTmO5JXLROkzczFz9nMkxdNy7n1vIpjQdY2UKjnDzu/3HAiCcoqJfow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254558;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=mCF4oInSKms4PsH9JP47VM4ULCrds+noY5Ns/zedjHU=;
	b=in1b/VmHpVzeIdsi6DULHH3dsHS51602cGw7IfB+JiLCLSnW761wtnt1VkVb4Se4otA9
	 CuflxyghqED16a0DNhUT6kZeS6uh9/zS++aOJSbqTB/JRNUpZ0ptQgNx+TwRbUNz04z5O
	 Z+y51oezDeuyMGpeZe7BfV8oQvPlxy/WNdxat4dH2COrSY3NOTGAzTjmJztV42yfNMmyT
	 jWlwvlOZiV+7d60RcRhGpqf7gYl81cYAzx8FSU9+URqZvj/sDVtcNzU3WMPzA3eqMVdG2
	 Hsoue9wuxpdU9DvnB00OydqHkpbjqBbWL6o054nn6iq/vQuBk35wqVflj8DWNMJDx9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwQmbUeK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1222606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwQmbUeK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524581F01566
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:22:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254558;
	bh=mCF4oInSKms4PsH9JP47VM4ULCrds+noY5Ns/zedjHU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dwQmbUeK1YIHgp9TVFPOVLEnKRubqcdK9qxKpj3rTp29tLlN8ME71VEDD/5el+lu1
	 rVeuKCYoInK+kVX4tGvG1iok1nwKBrTZrNUCr+uTBo1bMCpmlEek/2fu5qGpg8O/PN
	 4BLLfvuKLDy/fYJs1SbO8nf785BC52hKVejXkHiovvokRqIOaM9+BLydQov/dGOiGq
	 B6khoT2/C/8XTVtExNSUZ92jS5Ppu9GtVDYL7hoFWekOzrXo6w5fDcFtxzB6UFUvix
	 RIs2B+lCJ9cAhjr9bU+iPyOu2D0uS4QFtoKe+qEbq9yl7dwFvU5gdXepQVG20XmgXc
	 nVoLpNtlbukPw==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so28391091fa.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:22:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGrjiTLx2GBOMvsMaXyLgYb8D2ehH8eTpmshQhgW9deaBuRLP4fydn4ibkPG0aJoJV+2Y5nrKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLddHxjROFxfZwDHeZbzonWsvEL6NuDnLkGn25Xxuk7F96Mj7b
	1pliwVltVzgOQwFOI7QnLQZtAH/nsfFGFl6Dl1wGy0Ze7rrs/+Cpp4B7ZwpZfu5B1vNdYg2NxHQ
	8IksrG6tMp+tqFDg6t7ML36/IzsUFpUo=
X-Received: by 2002:a05:6512:3411:b0:5c1:ae60:9b12 with SMTP id
 2adb3069b0e04-5c518980588mr1650950e87.60.1797254557049; Mon, 14 Dec 2026
 05:22:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214110600.3744103-1-max.kellermann@ionos.com> <20261214110600.3744103-2-max.kellermann@ionos.com>
In-Reply-To: <20261214110600.3744103-2-max.kellermann@ionos.com>
From: Xiubo Li <xiubli@kernel.org>
Date: Mon, 14 Dec 2026 14:22:25 +0100
X-Gmail-Original-Message-ID: <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
X-Gm-Features: Aa3M54qGE0bDVWkcsmDGEQwz6zneJArOyta1lEaIARIJZa6Yh1Gcov-M-JtXhN0
Message-ID: <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] ceph: validate the split lists in ceph_handle_snap()
To: Max Kellermann <max.kellermann@ionos.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, xiubo.li@clyso.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Max

On Mon, Dec 14, 2026 at 12:05:59PM +0100, Max Kellermann wrote:
> Decode both counts as u32 and skip both lists with ceph_decode_skip_n()
> for every op, before taking snap_rwsem.  Treat a bad count like a
> corrupt snap trace: fence the client and close the sessions.  Dropping
> the message silently would leave the inodes in the old realm, and
> writes after a snapshot would end up in the snapshot.

Without the series, an UPDATE with num_split_inos overridden to
0xfffffff0 still gives

  BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace+0xdf0/0x12a0 [ceph]

With the series every count I tried (num_split_inos 0xffffffff,
0xfffffff0, 0x7fffffff and 1000000, num_split_realms 0xffffffff, for
UPDATE and SPLIT) is rejected and the client that got the message is
blocklisted.  Where that was the client holding a file open across
the message (all SPLIT cases), the write to that file fails, and the
snapshot seen from another client keeps the old data.
No KASAN report.

Two things, though:

1) A SPLIT whose counts are fine but which is cut short right after the
   two lists still goes to "bad" at

        ceph_decode_need(&p, e, sizeof(*ri), bad);

   and is dropped without fencing, which is exactly the case your
   changelog describes.  In my test a write after the snapshot then
   showed up in the snapshot (with and without this patch).  With
   "bad_lists" there instead the client is fenced and the snapshot keeps
   the old data.

2) Fencing on a bad count now also reaches ceph_mdsc_close_sessions()
   from ceph_handle_snap(), and that frees snapid maps that snapshot
   inodes still use.  With a file in a snapshot held open while the bad
   message arrives, evicting that inode afterwards gives

     WARNING: fs/ceph/snap.c:... at ceph_cleanup_snapid_map+0x40e/0x660 [ceph]
     ceph: [...]: snapid map 2 -> 40 still in use
     BUG: KASAN: slab-use-after-free in atomic_dec_and_lock+0x1b/0xa0
     Write of size 4 at addr ffff88813c637128 by task sh/4887
      ceph_put_snapid_map+0x36/0x2d0 [ceph]
      ceph_evict_inode+0x59c/0x9a0 [ceph]
     Freed by task 154:
      ceph_cleanup_snapid_map+0x3c0/0x660 [ceph]

   This is not new: a truncated snap trace does the same on testing
   without your series.  But this patch adds a second way to get there,
   so it should be fixed first, probably as a separate patch.  Leaving
   the maps that are still in use to the last ceph_put_snapid_map(),
   which already frees a map that ceph_cleanup_snapid_map() took out of
   the tree, fixes it in my test (no KASAN report after the same
   sequence; regular snapshots and umount still work):

--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1329,6 +1329,7 @@ void ceph_put_snapid_map(struct ceph_mds_client* mdsc,
                        /* already cleaned up by
                         * ceph_cleanup_snapid_map() */
                        spin_unlock(&mdsc->snapid_map_lock);
+                       free_anon_bdev(sm->dev);
                        kfree(sm);
                }
        }
@@ -1376,6 +1377,16 @@ void ceph_cleanup_snapid_map(struct
ceph_mds_client *mdsc)
                sm = rb_entry(p, struct ceph_snapid_map, node);
                rb_erase(p, &mdsc->snapid_map_tree);
                RB_CLEAR_NODE(p);
+               /*
+                * Still used by a snapshot inode (the sessions were closed
+                * on a corrupt snap message, not on umount): the last
+                * ceph_put_snapid_map() frees it.
+                */
+               if (atomic_read(&sm->ref)) {
+                       pr_err_client(cl, "snapid map %llx -> %x still
in use\n",
+                                     sm->snap, sm->dev);
+                       continue;
+               }
                list_move(&sm->lru, &to_free);
        }
        spin_unlock(&mdsc->snapid_map_lock);
@@ -1384,10 +1395,6 @@ void ceph_cleanup_snapid_map(struct
ceph_mds_client *mdsc)
                sm = list_first_entry(&to_free, struct ceph_snapid_map, lru);
                list_del(&sm->lru);
                free_anon_bdev(sm->dev);
-               if (WARN_ON_ONCE(atomic_read(&sm->ref))) {
-                       pr_err_client(cl, "snapid map %llx -> %x still
in use\n",
-                                     sm->snap, sm->dev);
-               }
                kfree(sm);
        }
 }


And you need to rebase your patches to the upstream testing. The other
two patches LGTM.

Thanks
Xiubo
