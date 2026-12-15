Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352670;
	b=BBqY7f9fx/IFyV30tbL5AFiExrN3KVcG7hOfJrqQe0+NrVI3AN6rkXim5AcmICVP6zP1
	 NlTIOI+hXK1QxrsUo9P/L90+T0XFl1XoppQmGT0LeYopOiCsT2ObaHe1qcaMGH17/s2Ln
	 x9biOynaRj1QxiSSxgP0jDz8963pNaMiqhhKaSxy1hC75+i9N5pMA0wcbNuxajr3Zx0I8
	 Qdv7mbTxF3kDXgN7dRdSgKrWL4/VxhB7OO0FUEFLyDN070bbRP9o8aq1J9hBN9FpMWI+o
	 CEkQE7ffdouysTL3P3qPGVgGrucz+weZo1EZYWtTM8ZO+dKHAGwLgF2d07j0cRZRE3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352670;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5lxRM6mHepPCoE3cJRvQsjOS9jw53hLD5pJRrBm/K6o=;
	b=zNzJQrpCShxMXYh/aoAx7h/rVimKb8utNl6O46Y3a4HrzidWRyBKO0v4YF/L+6uWNJpd
	 n/8xa9NaTyC1F6F0b79Zx7KQH6LUOHfCnefCh2arsxtYlLVPDrSHVXYxuLD2WYErhPXKm
	 IYU56t7CdizKYgae5jSwoj3N2eWhtUeUnrMxs1JoQc++t3qSv2pRuZYat8Xppc/ERkwZT
	 mbbq3zx9b23+ao2GMRe+A9nWPUZe7EZnVUmBJF9sYotTjCK8s8n3GwM8CkiQecUJdKfXp
	 zuMnngbrQtQVOxMck+SL2YEfpBIuPV2cI8a9ZpIe46U6SRb9wjSz1HDIUJjyRHZwN8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNNpNBbh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0103606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNNpNBbh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE291F00936
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352669;
	bh=5lxRM6mHepPCoE3cJRvQsjOS9jw53hLD5pJRrBm/K6o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oNNpNBbhSSWQLz/Fvjv7d143Ki/bxD8FOMC1wldXtSQ9NZnoCn8Pg2WwzYwjfc8kG
	 6IKEeBtIpoguPZQHv1ujKKsQWf7M9hcxLqV3RaLOX1wC3kFQ+K5Mp6nTXnFHjp3QNY
	 5pQmXNLNLtRZxKRFgXCRo93ol/rd1+XDylv/oylkmqd/4t1bCZMIhxMLbKtc+sAIFw
	 CgDl8c6GoBNmM3UdfTiIfSmi/dKBaLF9Ijni2IFAHmsK8EHUW8P7x0Q2XUiMRLhLzz
	 D85tpnwA6c7Dng/yN1tSzSdW8GJeZfa818KUPuhZbE/J/M+J/qJxdjGZqEVbslgKNm
	 1UzkMraNP+7SA==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso810298e87.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:37:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEq2dQNIpo9I85xqTol1TTj61nhbJsQ9JTKeJg/XFKypWgnT7CnVh1IHznZO1cHd/aVACAxjVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHijcK2y9Jp6PM4sMpsJC8NWzLh3xrn5bzWQr/dTii+8UiQh+g6
	6Mgm7ecIzKGqVTj1XC8ph3O9pOrahlr+PpAkt5iRAgfjYgQNQByHCzDLJc8X6aDxT4aGQs1nsoa
	tliHgeMyIz8jUw+2Wnz30q9BCw/Si1XA=
X-Received: by 2002:a05:6512:3b93:b0:5c3:a0f1:c37 with SMTP id
 2adb3069b0e04-5c53f096f9emr1078727e87.50.1797352668016; Tue, 15 Dec 2026
 08:37:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121513-creative-circus-9015@gregkh> <20261215145612.1295861-1-neelx@suse.com>
In-Reply-To: <20261215145612.1295861-1-neelx@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Tue, 15 Dec 2026 16:37:11 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5H3gwB8LGTBUkW8Z44Bj_pk6AYzFhqipfJPO9DF=2ojA@mail.gmail.com>
X-Gm-Features: Aa3M54qJeGq65xhJvtK6V6zisSiq7eDTk4UXi3FPGXsodHBjqGIvI5EBxl_nzEw
Message-ID: <CAL3q7H5H3gwB8LGTBUkW8Z44Bj_pk6AYzFhqipfJPO9DF=2ojA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
To: Daniel Vacek <neelx@suse.com>
Cc: gregkh@linuxfoundation.org, Chris Mason <clm@fb.com>, 
	Josef Bacik <josef@toxicpanda.com>, David Sterba <dsterba@suse.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Filipe Manana <fdmanana@suse.com>, Omar Sandoval <osandov@fb.com>, 
	PeterNaulls@eaton.com, stable@vger.kernel.org, wqu@suse.com, 
	linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:56=E2=80=AFPM Daniel Vacek <neelx@suse.com> wrote=
:
>
> Peter reported [1] that running multiple RR tasks doing sync() on fully
> preemptible kernel may starve other/normal sync() tasks due to
> fs_info::trans_lock turned into rt_mutex.
>
> This is caused by RR tasks contending over the mutex with priority over
> other tasks, which in turn lack progress and they are no longer able to
> remove TRANS_STATE_COMPLETED transactions from the fs_info::trans_list.
>
> The offenders start looping in wait_for_commit() expecting the completed
> transactions to get off the trans_list but since they're bouncing the
> trans_lock the tasks with other/normal priority which are about to delist
> such transactions never get a chance to do so due to lower priority.
>
> A simple reproducer can be found in the mentioned email thread [1].
>
> The situation can be resolved by boosting the priority of the starved
> tasks or dropping priority of the offenders. Thought this fix prevents
> the situation from happening in the first place. We simply delist the
> transactions before changing them to completed state. That breaks the
> loop condition.
>
> [1] https://lore.kernel.org/linux-btrfs/SJ0PR17MB4288C46458DCE2C015839D0F=
BB9E2@SJ0PR17MB4288.namprd17.prod.outlook.com/
>
> Reported-by: Naulls, Peter <PeterNaulls@eaton.com>
> Fixes: 5fd76bf31ccfe ("btrfs: fix relocation crash due to premature retur=
n from btrfs_commit_transaction()")
> CC: stable@vger.kernel.org # 5.15+
> Tested-by: Naulls, Peter <PeterNaulls@eaton.com>
> Reviewed-by: Qu Wenruo <wqu@suse.com>
> Signed-off-by: Daniel Vacek <neelx@suse.com>
> Signed-off-by: David Sterba <dsterba@suse.com>
> (cherry picked from commit 6b456f4640f5319f1f3223cba5faddb5970ae809)
> Signed-off-by: Daniel Vacek <neelx@suse.com>

Why are you sending this again?

It's in v7.4-rc5+, with the stable tag and so on.
There's also a repeated Signed-off-by tag in this submission.

Or is this meant to be sent to a specific stable branch where the
original patch does not apply?

> ---
> cherry-pick: A simple prototype change:
>
> --      btrfs_cleanup_one_transaction(trans->transaction);
> +-      btrfs_cleanup_one_transaction(trans->transaction, fs_info);
> -+      btrfs_cleanup_one_transaction(cur_trans);
> ++      btrfs_cleanup_one_transaction(cur_trans, fs_info);
>
> ---
>  fs/btrfs/disk-io.c     | 18 +++++++-----------
>  fs/btrfs/transaction.c | 15 +++++----------
>  2 files changed, 12 insertions(+), 21 deletions(-)
>
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> index c6b43e61460f..b5781ff4c813 100644
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -4178,10 +4178,6 @@ static void warn_about_uncommitted_trans(struct bt=
rfs_fs_info *fs_info)
>                            trans->transid, dirty_bytes);
>                 btrfs_cleanup_one_transaction(trans, fs_info);
>
> -               if (trans =3D=3D fs_info->running_transaction)
> -                       fs_info->running_transaction =3D NULL;
> -               list_del_init(&trans->list);
> -
>                 btrfs_put_transaction(trans);
>                 trace_btrfs_transaction_commit(fs_info);
>         }
> @@ -4848,7 +4844,13 @@ void btrfs_cleanup_one_transaction(struct btrfs_tr=
ansaction *cur_trans,
>                                      EXTENT_DIRTY);
>         btrfs_destroy_pinned_extent(fs_info, &cur_trans->pinned_extents);
>
> -       cur_trans->state =3DTRANS_STATE_COMPLETED;
> +       spin_lock(&fs_info->trans_lock);
> +       if (cur_trans =3D=3D fs_info->running_transaction)
> +               fs_info->running_transaction =3D NULL;
> +       list_del_init(&cur_trans->list);
> +       spin_unlock(&fs_info->trans_lock);
> +
> +       cur_trans->state =3D TRANS_STATE_COMPLETED;
>         wake_up(&cur_trans->commit_wait);
>  }
>
> @@ -4884,12 +4886,6 @@ static int btrfs_cleanup_transaction(struct btrfs_=
fs_info *fs_info)
>                 }
>                 btrfs_cleanup_one_transaction(t, fs_info);
>
> -               spin_lock(&fs_info->trans_lock);
> -               if (t =3D=3D fs_info->running_transaction)
> -                       fs_info->running_transaction =3D NULL;
> -               list_del_init(&t->list);
> -               spin_unlock(&fs_info->trans_lock);
> -
>                 btrfs_put_transaction(t);
>                 trace_btrfs_transaction_commit(fs_info);
>                 spin_lock(&fs_info->trans_lock);
> diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
> index ea0382b1a8b3..c430f70799f6 100644
> --- a/fs/btrfs/transaction.c
> +++ b/fs/btrfs/transaction.c
> @@ -2091,12 +2091,7 @@ static void cleanup_transaction(struct btrfs_trans=
_handle *trans, int err)
>
>         spin_unlock(&fs_info->trans_lock);
>
> -       btrfs_cleanup_one_transaction(trans->transaction, fs_info);
> -
> -       spin_lock(&fs_info->trans_lock);
> -       if (cur_trans =3D=3D fs_info->running_transaction)
> -               fs_info->running_transaction =3D NULL;
> -       spin_unlock(&fs_info->trans_lock);
> +       btrfs_cleanup_one_transaction(cur_trans, fs_info);
>
>         if (trans->type & __TRANS_FREEZABLE)
>                 sb_end_intwrite(fs_info->sb);
> @@ -2588,6 +2583,10 @@ int btrfs_commit_transaction(struct btrfs_trans_ha=
ndle *trans)
>                 btrfs_clear_space_info_full(fs_info);
>
>         btrfs_set_last_trans_committed(fs_info, cur_trans->transid);
> +
> +       spin_lock(&fs_info->trans_lock);
> +       list_del_init(&cur_trans->list);
> +       spin_unlock(&fs_info->trans_lock);
>         /*
>          * We needn't acquire the lock here because there is no other tas=
k
>          * which can change it.
> @@ -2596,10 +2595,6 @@ int btrfs_commit_transaction(struct btrfs_trans_ha=
ndle *trans)
>         wake_up(&cur_trans->commit_wait);
>         btrfs_trans_state_lockdep_release(fs_info, BTRFS_LOCKDEP_TRANS_CO=
MPLETED);
>
> -       spin_lock(&fs_info->trans_lock);
> -       list_del_init(&cur_trans->list);
> -       spin_unlock(&fs_info->trans_lock);
> -
>         btrfs_put_transaction(cur_trans);
>         btrfs_put_transaction(cur_trans);
>
> --
> 2.53.0
>
>
