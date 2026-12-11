Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986357;
	b=DEa6GNEYHCc6lXsONI0/J3d8QUFFvC9r8a9cadW53Kbz1EbCV90329kSazNpI1iF2GB6
	 2kDzF8tfoAb9ybuy3LdsVJYvEN1Flh4vpw3duH6iYqHLZiP4GBTPLtjT6lsB3ajLOhjwv
	 Q+kAgqY7aMwktl2d7MBNkZS6sPOCqjcJ5fROghyQEb7bQ9kE5RntY8wH2jSG5tldlFI2X
	 GYlzqBsXFC8GORdVZLZtA9JemtGd+l1GWl8h59Yo/QG4G2Etj5bQAYdQ1TbF1OJETSOdE
	 kkuoMLatMn1mN3CzFFmgqnL9ZBXJdg6PPQDIhgKD+XbHWDJdEdqoPaCGMfB5njqo03A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986357;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ULZPqhh0Ybzl3j5Xsqwr0KiG74HRRmnLCEaDjN2injY=;
	b=xZ1AHB68phsRYfgUbhNqkV61WetYoue3374unTtCOROTNxCpG2nxb2qGUyS3e0p7ftqA
	 O2oUqlKUIKoEmM1iZ28JEaCq1GWjwJlLKqayZgwpV+yj3R5OFuLct0ywDwikdMSSJeKEA
	 qOczoyASpLDkCcj/UXqI/eWzbPkEQ2yE0nO8i392hN8xNuYvE8dutqMAk0s97rgeQ8OTA
	 j7FD4v9qgXkKyj1Vbgpv0zTwOAgFU+LENmzTgRTy5COCtNt3tIAs3OanyPvddlqEG5IdF
	 Fj/TMhOJjpu3zhbhqyp49qXxyDPVBklTe/onlURxdVCYSZUGv5B8wahhQludo40J1Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=lsp4nuzA;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55F0606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E55F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=lsp4nuzA
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id B05063F68D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796986349;
	bh=ULZPqhh0Ybzl3j5Xsqwr0KiG74HRRmnLCEaDjN2injY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=lsp4nuzAOg+y2fAn2dYHAr+xb+SvtksGFLA6gHubGZzWzTXdlTXJ3WxQNA5L1ikF3
	 PcgkaZpCgcS3lE72i29ZV5hlUp21kwWTHeKJ12fKiosYsha9Dz9KWH9XGYy1rnJW6O
	 qom/TbLmgP/qrgDW6nBJGo1+fo0k9S9xuTw91yvG/YGbPDXr9ET1Kkg+/hNdXA974G
	 VD2L2AGlFTIIPEQCXpUDKIz1L+HJSW2bj8uI2itzEIWjqOtXNNAug19tTDnL+QwWS6
	 OYrhNBH1lMOOD0O7UVIvncBhZu12qwGRil+iwo3VhG3Bb1gYpHm6vYNPOKVE+oqzaq
	 FcNxoAPcrLxgGU6+Z+Qhrhyf6vkCHkihDHsL4xlIopulRoMTW/Xc7XB4dFI7v68DFY
	 OD5K1Cowq+UNEbyqLA/cvm4xAd5hGNc0VCPvfSvbN81Hq+m8xJsCCZg3RXS/BRI0Bx
	 xrFNQ5FMTe9o1Ui214TGyHkWg7ep0J2k0KnJ+91I7i9jRkE/qOtMqHOAoonXkYRCsQ
	 AhVC2ckJatFfDpWKiJGSNuJ4JlRtPmr15J40MxCqut2wcZGWhKjNrrD97K7RoXuYCe
	 fhzFBxcZsGr/R8+96A9q80IGcTHQACPnPEmAjw7Kg4kHzDeMs09t9nGoIy1Kwp3YxV
	 aQHUeeN2ROiu09PpZ6HPjyGA=
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e119cacab1so659811b3a.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:52:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986348; x=1797591148;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ULZPqhh0Ybzl3j5Xsqwr0KiG74HRRmnLCEaDjN2injY=;
        b=o5qce7TeuXxA8NpbImiXVD3C1VVSFQZBxOHvzwv4/mEeHyQG8PjK609QfMzcNLh3/C
         ERNH3T9gA9SLzxdl5dIqnR92S0wgvaorB2BDUwSN999DJBuoko74P+uJSvGtTfaoml3R
         6XZFBELZyaE/JfytXSQsTckezjwi7VgrGz7Dcr6ilmyeP47kcQphySxSeV22RplkS/J0
         R2RvE7lrx4VnWo4+Ho5ZGTOPGsJX4uNViVjQSD6lmcREk2ujdyKsEGkA9eeMkIF1lqH8
         cvlTBZYiKuaUHgGRYKP6cKZJAjjAg2kZznKt0AUbvA24OGkLNErpl10DBemW5gdikhic
         Z71g==
X-Forwarded-Encrypted: i=1; AL+hErHeTxPWwHph1xJRjBl3JNo9IrrDDH8dyGwsYftAGs5OzLRs8F/T5Ee4DkUPIpI9F6PdV8ThmJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIG+A4lGIGvcnk8b4gtVyDd6LfuYqvNCaUj84f8o4bEHvzAPB5
	XezPjlwkd8+LB/P519TGsQWQRq9ZhfciabPDb3+ybqp/fLxDx30B01mlX0njhXXJyR5EGnHyvHE
	U1nwoZ3+OTLTgOJoZdmzVqZTD7NbpQAEBiVj/oerUQYnJP5isN91Ughw1MlKOmb44vk+N+aCjZg
	==
X-Gm-Gg: AZFdTZfXxW1EKWFqK0a7KvTj/8j6iEBjuB695Y7oBqdsYN1PT/te6Jh1YxD0KefLMJ2
	AbcY+5Ebaoe3IaV44h+1jBJGuUslnznCbMALj0oRgsLsey0WFTNCqG63MfQQ+Sb+WY+QiQC4yEz
	gK7Uy/GT6YLxe7yNLvJLf1RHxv27RCv0Bntl+14J6oJl0Cu/35HnWmqhKXgXZhUCw8VRPKDBF5h
	fpjAGqfYybeKN3QQdw6cOshwpYlHFPv4ofTF7x4WwAG853Uyw/NlHIrwjpU7NAKhX76NsLy3vPs
	q7gaiY8dVnmJBCOif4oUjVw/h/AtvAADl6a30s8tRWw9Y5lqwWj/ZQW6nYdGOmX1DbYbOYYzNV1
	i/28yMqWmCPR2coXRkHYYO6NvlySFsHT/lp270s94eNQH6Im9JUYXU9qu3AD6wuouIEQDh5N1PY
	Nf6OxteWyr0S9RNqlHswnyJvklWMUDme3mK6ig5QgX4oU+4pUMIj5vCe1h0aj4eQ==
X-Received: by 2002:a17:90b:2d07:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b8ba834a49mr1941136a91.40.1796986348092;
        Fri, 11 Dec 2026 02:52:28 -0800 (PST)
X-Received: by 2002:a17:90b:2d07:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b8ba834a49mr1941108a91.40.1796986347676;
        Fri, 11 Dec 2026 02:52:27 -0800 (PST)
Received: from acelan-Precision-5480 (220-135-95-34.hinet-ip.hinet.net. [220.135.95.34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b910d6c7sm1837436a91.0.2026.12.11.02.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:52:27 -0800 (PST)
Date: Fri, 11 Dec 2026 18:52:19 +0800
From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Benson Leung <bleung@chromium.org>, Hsin-Te Yuan <yuanhsinte@chromium.org>, 
	Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	Pooja Katiyar <pooja.katiyar@intel.com>, Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>, 
	Jameson Thies <jthies@google.com>, Shunbo Shi <shishunbo@cmss.chinamobile.com>, 
	linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
Message-ID: <axvVi66_DU4IhgmI@acelan-Precision-5480>
References: <20261210051740.598462-1-acelan@gmail.com>
 <CAMMMRMe1tKFeT0fir_cqvzGarHp=3FV-tS8k8owP988fBkFM8g@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMMMRMe1tKFeT0fir_cqvzGarHp=3FV-tS8k8owP988fBkFM8g@mail.gmail.com>

On Fri, Dec 11, 2026 at 10:26:49AM +0100, Andrei Kuchynski wrote:
> On Thu, Dec 10, 2026 at 6:17 AM Chia-Lin Kao (AceLan) <acelan@gmail.com> wrote:
> >
> > From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
> >
> > Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
> > ordering in port unregistration"), ucsi_unregister_port() holds
> > con->lock while it unregisters the partner and its alternate modes.
> > Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
> > which does cancel_work_sync(&dp->work).
> >
> > If dp->work is running at that point, it is waiting in
> > ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
> > up when the connector reports disconnected. With a monitor still
> > attached the connector stays connected, so the work spins on
> > mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:
> >
> >   INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
> >   Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
> >    cancel_work_sync
> >    dp_altmode_remove
> >    device_release_driver
> >    device_del
> >    typec_unregister_altmode
> >    ucsi_unregister_altmodes
> >    ucsi_unregister_partner
> >    ucsi_unregister_port
> >    ucsi_init
> >    ucsi_init_work
> >
> > The altmode work itself does not show up in the hung task report
> > because the trylock/msleep loop keeps scheduling.
> >
> > This is hit when ucsi_init() fails after the ports were registered (for
> > example on a PPM command timeout) with a DP sink connected. The stuck
> > worker also holds the device lock, so a later poweroff hangs in
> > device_shutdown().
> >
> > Mark the connector as being unregistered before tearing down the
> > partner and make ucsi_con_mutex_lock() treat that like a disconnect,
> > so the altmode work bails out and cancel_work_sync() can complete.
> >
> > Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
> > ---
> >  drivers/usb/typec/ucsi/ucsi.c | 7 +++++--
> >  drivers/usb/typec/ucsi/ucsi.h | 1 +
> >  2 files changed, 6 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> > index cf5d3d2fd17a..ccea4e8bfe47 100644
> > --- a/drivers/usb/typec/ucsi/ucsi.c
> > +++ b/drivers/usb/typec/ucsi/ucsi.c
> > @@ -2030,6 +2030,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
> >
> >         if (con->wq) {
> >                 mutex_lock(&con->lock);
> > +               WRITE_ONCE(con->unregistering, true);
> >                 ucsi_unregister_partner(con);
> >                 /*
> >                  * queue delayed items immediately so they can execute
> > @@ -2348,7 +2349,8 @@ EXPORT_SYMBOL_GPL(ucsi_set_drvdata);
> >   * ucsi_con_mutex_lock - Acquire the connector mutex
> >   * @con: The connector interface to lock
> >   *
> > - * Returns true on success, false if the connector is disconnected
> > + * Returns true on success, false if the connector is disconnected or
> > + * being unregistered
> >   */
> >  bool ucsi_con_mutex_lock(struct ucsi_connector *con)
> >  {
> > @@ -2357,7 +2359,8 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con)
> >
> >         while (connected && !mutex_locked) {
> >                 mutex_locked = mutex_trylock(&con->lock) != 0;
> > -               connected = UCSI_CONSTAT(con, CONNECTED);
> > +               connected = UCSI_CONSTAT(con, CONNECTED) &&
> > +                           !READ_ONCE(con->unregistering);
>
> Hi Chia-Lin,
>
> Thank you for the fix.
> We already have "is connected" flag — UCSI_CONSTAT_CONNECTED.
> No new "is connector" variable is needed.
> Could you try clearing this flag within ucsi_unregister_port() function?
Right, that becomes much simpler, thanks.
Here is v2, please review it.
https://lore.kernel.org/linux-usb/20261211104318.898570-1-acelan@gmail.com/T/#u

>
> Thanks,
> Andrei
