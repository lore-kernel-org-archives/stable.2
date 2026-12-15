Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353060;
	b=WHVCzSckaS/cEURtx5u7F7U59eE2lKdRDmt47WzRcl0z1mzRQkIoomSmyvFp5Wc/i+9M
	 Bf3fUx02mLjBk7OEQ13F7uHXlghTOQD0tE3UBTGrzadArCtlKdnCVr5uRW411yNcLQHkK
	 utmSV9tFDtqSDPx4lU3KEYc0+JahiI5IphgtcNH9LIMwD3/pKGO7/TeEJKywnJeggsdC4
	 I32OluaMMag3PKA6m/NyOT++2AWzk833G9DnC6gAAlgXShNx6QCNimDyUlp5LLbXJRT0M
	 z8SD7M524aanAN/P2hQ2um81FFUDEYSBMbVoh/rs4PhTDybmN0H48JhQbv8K92aH/uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gXQE+d30KUODBXpOe/ca0fyeXUbiDL4J3rUY2/Q5ISc=;
	b=ZeFkq8LEiRXrGXpmd9/8dB5qHo4pZFYic9UiNevMvhavqLNUUdscFx0M6+4Bgze+zloh
	 YFNNKKrBezWcQz11ACwzVZTR7j6NVrWvX7XmyBQHx3o+m7A/F5MGeO6827/BJWEv1sBSj
	 AIVXmsvfHkzoPZHYfU/IK/teWqs1UKE8prFrUFQQtLSwL/xGq7b4jkl2tM8Dc6OZcHg2i
	 ga1wobXtZivSzkDh/j2VRzPcknrQe5kEIVbB9w1C50qQ9YYqdn8uc6lbPiQu7BkfgTkxr
	 mJoxO2h/VMLd+4/biunVRGz7LECC0xCCBJJtG5vNDqCOyc8dtjsTW1iZT8eHMO36HBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LAPUdUZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274D9606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274D9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LAPUdUZR
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd84544573so7212035e9.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:44:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797353057; cv=none;
        d=google.com; s=arc-20260327;
        b=mfwo/t8K4BrvqHkz+Uty42BA3SMR8cClHlPphGqahV2RNiGtpYesFy1oSrQF5vx4v8
         4SY8m9F5Sa3aJQWqkeu+Q3RJMwm7p4oTuskFgGoJYGy9BKQgbKHwrYdvHN69PWySvjbM
         J+9OPRGU+0uttxuwjytQ9byZiixEgRG/IO5cgKQK16SehYcUaBqY6D4ZVJzPpX0VCGqb
         lehROBRW2iOSdN/fm/UbZfZoxj7aAYQ2c1WQ4Aqr8RyWNY7k66jC8qQ/YwTd1qfNOfuZ
         YTL31aMfJioFn8g9oRiq6J1mD7jfXy0/z//X+uh2jGP0vKgHuSoI9RrX9fZTJOku6mjc
         HtrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gXQE+d30KUODBXpOe/ca0fyeXUbiDL4J3rUY2/Q5ISc=;
        fh=75m94tejjGNy6yCVchkbyANV0jC4o1UedCX3O2uxAFU=;
        b=JdnZhWwV7Ex7AvT8p/sxGuFt2bg+bnomS6HhzMBMCfZDGR7wNN9ca1S8kJiU9rj4Tf
         mq0yXlZCXHsbAK9bV1d80PneVPbu4aAzo1MOA0e+KApET0+4nW4rsxjoc4DZ4b2OLdn3
         sRQYNUrVEIjWUcUvje3my1jw+vnDJTSaEAJC82/ZqwdPlOuZVcIP1ZvCUISz12h1fHIf
         vXq/rKx2uJ59Gc+CbZq2oBh2AUkGo2nB75an/9oSywIR0IjvwpfpFBvHrMyQG1Zis6oY
         KTAs0ZxG6Iki1ECbFeROJZwo6W6MB+j+kbYVw2SMl1dDtv/WAUZEXKdI2BDsproBXv3B
         hEaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797353057; x=1797957857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gXQE+d30KUODBXpOe/ca0fyeXUbiDL4J3rUY2/Q5ISc=;
        b=LAPUdUZRndFSiiYsINCwFXSN++y2Grnm2N358ijoJn2oZd+3TtLCMphLhPa83ohVw3
         qD9FEeqotHhu2fNZhBpd4JFVfPWcnNKZ39pDrgbd2vPNgemGPFefnSVjcnpubQzxeS/4
         VSf2WpRrkI/oCr/k0bPKCgSl1WBVTRgpAQGqyhRSK75VQyEfE1A8MFuya3I97owtoQsE
         WquebeBipRXLY9xzj8fHffnuW8T8ESEBdCj0SLMfLtR2lwsmcKe6KytFD+/Mp9DE2bwI
         9lyrqZ+OMan6GUhU7h89nqpj+XdSM7zj8Zp1EGcfqxHnxR5EXKDzkuBUIIn7cs1aszRa
         O8WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353057; x=1797957857;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gXQE+d30KUODBXpOe/ca0fyeXUbiDL4J3rUY2/Q5ISc=;
        b=wu3iHowc1m7DqD6DqiqrYXHH/9l38JOHfHdMSaXewh9lNwwv7hi4JD9vKhNEY/QhuY
         FfbGvpmkYx2AxJwpH8PSqA9jrUtVi28cKYNIjI+ysBZ2AYssgyML/HTn+gq7/KBknYl1
         gfOnDMUWMq0iNyqjcMLUVSRKiyJLgJitoZ+2J5kzB3vCSzbXT2+08C3Gp3s/nlpaYteo
         qTLMDpPUIYTL8SgK0xXV+QvUxChMxWJGXaeJn7ru4HnMIwvFmcniph1MTi8nHtdtNX1o
         PArgtRVaFUDg/PwA3GIOaWHezYmR8pq4d17CyZBteXVMryocM+fcCSwzzvaco6gaAxvC
         l63g==
X-Forwarded-Encrypted: i=1; AL+hErFRfiJ7CaC91qzUqRI/gS0SuWjqaKY/DbukMybrFsO/n6INwFsg0+qRGX7sKk5f+mucctyZHcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSK7bxJvNtV+/aM8/5BdZK3DVTQ7NYNfC5i8qN/HzHRiw8HfgC
	g0iUTBTO/1CC448P8JObLYTADKmxRd94cPj4jYdMS8ttsROPJYpWvxSRVjDioiWzwA/5Dk7ENRq
	kJ86NXjtmFfr0Wrp3/BoqjQXxl13ILkdBMbIoZVifxQ==
X-Gm-Gg: AZFdTZdMOMt5nR7l2pEj4s/A7M2YswK0T8y5QbuW6fcGyLn40INJhxUHynoln9rrsJH
	v9FnKjZ42vgbsnkWiQYA/Oj9HKO/+MziraeFkiPTf02xAEvLp8kQsgXGYoDuHwBBr3tbW0ItB3T
	gUfpmQLygsHXudOGZ59B9aYpWtSQTo2lBQWrMyl6xWhOcTyYfB5wd9hKDALaTHabXUzPNzH+3R/
	HXHr8npxrcWAwcgtDKUdie7DIUzEvKTGb+f/5qBwkz7El+8oNAn1pepO8kXhYmRwEZ62hmYtOQ5
	Lg9E+DLQngUqfPCSktC7vGUf+OK0rU1+v5nB494j70k2cj1aKqzP9BtfnAwr+eg4dwDgjeE9fac
	Lv80tdc1XRNHkL6Xo0OfvVgjkL3uBvtWw7hy6c6lvyos8FhBbCZiZ0YHQv95DasbvuuNWM/tlzb
	Rdullr2fsCazD2i+OM1+XCLkbRMpI6EXXNwfgEweOW5Q0ABBs3/gcGq0A=
X-Received: by 2002:a05:600c:3e83:b0:4a1:fa27:df7c with SMTP id
 5b1f17b1804b1-4bd8c50fc26mr47305695e9.34.1797353057399; Tue, 15 Dec 2026
 08:44:17 -0800 (PST)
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
 <CAL3q7H5H3gwB8LGTBUkW8Z44Bj_pk6AYzFhqipfJPO9DF=2ojA@mail.gmail.com>
In-Reply-To: <CAL3q7H5H3gwB8LGTBUkW8Z44Bj_pk6AYzFhqipfJPO9DF=2ojA@mail.gmail.com>
From: Daniel Vacek <neelx@suse.com>
Date: Tue, 15 Dec 2026 17:44:06 +0100
X-Gm-Features: Aa3M54q42GMEFCdJ2Nr18_1NsLLLUvNqlNNPFs0NYxoKCvrjc0VdsLBraLGjM3g
Message-ID: <CAPjX3FeXjQN0Yo4yK2gpS7qAofuVZj88BvVKj0y-kKB28b0ezw@mail.gmail.com>
Subject: Re: [PATCH] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
To: Filipe Manana <fdmanana@kernel.org>
Cc: gregkh@linuxfoundation.org, Chris Mason <clm@fb.com>, 
	Josef Bacik <josef@toxicpanda.com>, David Sterba <dsterba@suse.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Filipe Manana <fdmanana@suse.com>, Omar Sandoval <osandov@fb.com>, 
	PeterNaulls@eaton.com, stable@vger.kernel.org, wqu@suse.com, 
	linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 15 Dec 2026 at 17:37, Filipe Manana <fdmanana@kernel.org> wrote:
> On Tue, Dec 15, 2026 at 2:56=E2=80=AFPM Daniel Vacek <neelx@suse.com> wro=
te:
> > Peter reported [1] that running multiple RR tasks doing sync() on fully
> > preemptible kernel may starve other/normal sync() tasks due to
> > fs_info::trans_lock turned into rt_mutex.
> >
> > This is caused by RR tasks contending over the mutex with priority over
> > other tasks, which in turn lack progress and they are no longer able to
> > remove TRANS_STATE_COMPLETED transactions from the fs_info::trans_list.
> >
> > The offenders start looping in wait_for_commit() expecting the complete=
d
> > transactions to get off the trans_list but since they're bouncing the
> > trans_lock the tasks with other/normal priority which are about to deli=
st
> > such transactions never get a chance to do so due to lower priority.
> >
> > A simple reproducer can be found in the mentioned email thread [1].
> >
> > The situation can be resolved by boosting the priority of the starved
> > tasks or dropping priority of the offenders. Thought this fix prevents
> > the situation from happening in the first place. We simply delist the
> > transactions before changing them to completed state. That breaks the
> > loop condition.
> >
> > [1] https://lore.kernel.org/linux-btrfs/SJ0PR17MB4288C46458DCE2C015839D=
0FBB9E2@SJ0PR17MB4288.namprd17.prod.outlook.com/
> >
> > Reported-by: Naulls, Peter <PeterNaulls@eaton.com>
> > Fixes: 5fd76bf31ccfe ("btrfs: fix relocation crash due to premature ret=
urn from btrfs_commit_transaction()")
> > CC: stable@vger.kernel.org # 5.15+
> > Tested-by: Naulls, Peter <PeterNaulls@eaton.com>
> > Reviewed-by: Qu Wenruo <wqu@suse.com>
> > Signed-off-by: Daniel Vacek <neelx@suse.com>
> > Signed-off-by: David Sterba <dsterba@suse.com>
> > (cherry picked from commit 6b456f4640f5319f1f3223cba5faddb5970ae809)
> > Signed-off-by: Daniel Vacek <neelx@suse.com>
>
> Why are you sending this again?
>
> It's in v7.4-rc5+, with the stable tag and so on.
> There's also a repeated Signed-off-by tag in this submission.
>
> Or is this meant to be sent to a specific stable branch where the
> original patch does not apply?

Yep, exactly. My mistake. I used my alias for sending patches but this
was meant for 6.12.y, which I realised just afterwards. Sorry about
the noise.

--nX

> > ---
> > cherry-pick: A simple prototype change:
> >
> > --      btrfs_cleanup_one_transaction(trans->transaction);
> > +-      btrfs_cleanup_one_transaction(trans->transaction, fs_info);
> > -+      btrfs_cleanup_one_transaction(cur_trans);
> > ++      btrfs_cleanup_one_transaction(cur_trans, fs_info);
> >
> > ---
> >  fs/btrfs/disk-io.c     | 18 +++++++-----------
> >  fs/btrfs/transaction.c | 15 +++++----------
> >  2 files changed, 12 insertions(+), 21 deletions(-)
> >
> > diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> > index c6b43e61460f..b5781ff4c813 100644
> > --- a/fs/btrfs/disk-io.c
> > +++ b/fs/btrfs/disk-io.c
> > @@ -4178,10 +4178,6 @@ static void warn_about_uncommitted_trans(struct =
btrfs_fs_info *fs_info)
> >                            trans->transid, dirty_bytes);
> >                 btrfs_cleanup_one_transaction(trans, fs_info);
> >
> > -               if (trans =3D=3D fs_info->running_transaction)
> > -                       fs_info->running_transaction =3D NULL;
> > -               list_del_init(&trans->list);
> > -
> >                 btrfs_put_transaction(trans);
> >                 trace_btrfs_transaction_commit(fs_info);
> >         }
> > @@ -4848,7 +4844,13 @@ void btrfs_cleanup_one_transaction(struct btrfs_=
transaction *cur_trans,
> >                                      EXTENT_DIRTY);
> >         btrfs_destroy_pinned_extent(fs_info, &cur_trans->pinned_extents=
);
> >
> > -       cur_trans->state =3DTRANS_STATE_COMPLETED;
> > +       spin_lock(&fs_info->trans_lock);
> > +       if (cur_trans =3D=3D fs_info->running_transaction)
> > +               fs_info->running_transaction =3D NULL;
> > +       list_del_init(&cur_trans->list);
> > +       spin_unlock(&fs_info->trans_lock);
> > +
> > +       cur_trans->state =3D TRANS_STATE_COMPLETED;
> >         wake_up(&cur_trans->commit_wait);
> >  }
> >
> > @@ -4884,12 +4886,6 @@ static int btrfs_cleanup_transaction(struct btrf=
s_fs_info *fs_info)
> >                 }
> >                 btrfs_cleanup_one_transaction(t, fs_info);
> >
> > -               spin_lock(&fs_info->trans_lock);
> > -               if (t =3D=3D fs_info->running_transaction)
> > -                       fs_info->running_transaction =3D NULL;
> > -               list_del_init(&t->list);
> > -               spin_unlock(&fs_info->trans_lock);
> > -
> >                 btrfs_put_transaction(t);
> >                 trace_btrfs_transaction_commit(fs_info);
> >                 spin_lock(&fs_info->trans_lock);
> > diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
> > index ea0382b1a8b3..c430f70799f6 100644
> > --- a/fs/btrfs/transaction.c
> > +++ b/fs/btrfs/transaction.c
> > @@ -2091,12 +2091,7 @@ static void cleanup_transaction(struct btrfs_tra=
ns_handle *trans, int err)
> >
> >         spin_unlock(&fs_info->trans_lock);
> >
> > -       btrfs_cleanup_one_transaction(trans->transaction, fs_info);
> > -
> > -       spin_lock(&fs_info->trans_lock);
> > -       if (cur_trans =3D=3D fs_info->running_transaction)
> > -               fs_info->running_transaction =3D NULL;
> > -       spin_unlock(&fs_info->trans_lock);
> > +       btrfs_cleanup_one_transaction(cur_trans, fs_info);
> >
> >         if (trans->type & __TRANS_FREEZABLE)
> >                 sb_end_intwrite(fs_info->sb);
> > @@ -2588,6 +2583,10 @@ int btrfs_commit_transaction(struct btrfs_trans_=
handle *trans)
> >                 btrfs_clear_space_info_full(fs_info);
> >
> >         btrfs_set_last_trans_committed(fs_info, cur_trans->transid);
> > +
> > +       spin_lock(&fs_info->trans_lock);
> > +       list_del_init(&cur_trans->list);
> > +       spin_unlock(&fs_info->trans_lock);
> >         /*
> >          * We needn't acquire the lock here because there is no other t=
ask
> >          * which can change it.
> > @@ -2596,10 +2595,6 @@ int btrfs_commit_transaction(struct btrfs_trans_=
handle *trans)
> >         wake_up(&cur_trans->commit_wait);
> >         btrfs_trans_state_lockdep_release(fs_info, BTRFS_LOCKDEP_TRANS_=
COMPLETED);
> >
> > -       spin_lock(&fs_info->trans_lock);
> > -       list_del_init(&cur_trans->list);
> > -       spin_unlock(&fs_info->trans_lock);
> > -
> >         btrfs_put_transaction(cur_trans);
> >         btrfs_put_transaction(cur_trans);
> >
> > --
> > 2.53.0
> >
> >
