Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834250;
	b=T++pn6aQwM3NjRFXReUQHG6JsiGPKbioe9H0PCuO4Z7IK0lZQbRhUvDKPectMuA3RBUU
	 o+ZBdaYrXIBktOhTiJZDmYW3XZGppK83lt/VXLsekKifQMoosKnHyxscCA003Fzoc+aHO
	 1g2revKBD6S185RwlVfEjM/SmoX2Bip/bz0Dfhb8Y7ISQogi5TTJ/ayPxpzKLANDNznfg
	 xFa6ycK/+yjHPfwQ6S8uYiBhFNQQW9xUQZ3NyFu4tBt+RgapGb6SAjjUO7Mpe3inO2xop
	 3HVc48A1mJXYyCS4el7xu7Xfc3I8T8T11JBWOYOxDfCghTBHMyjYLjLqzxxmKPpQQKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HwuB9bH8NQqCcGIXJO59G4mK4MpkuZ9pSdckln4cEl8=;
	b=DW4Bt7tuuMJFpbNOtkKEDqJ81yVVk9U0MFrUwHWxPQgvqtg9ncCQkrTR4WaWUIKpZv4r
	 gR1gQMdES1nXobz+iwVvBDc4SE8tqs8qW0pUo6pN9eLfStRCGBCB3P+4JHyuO+qARIk3U
	 NLY7aWzK3ZbDDkePvUDVIxT44HzzEyiW1JPK28vANNhWD6FcBARjHObEH4YGntNNQq52W
	 Yg1RjZcl6Fp2x0UQh6zT6BNQpN6GXNmBhiZ41u+sXvlY7fxMDNYiGtdHw43SHcEwdX6Xx
	 pJx0i9lR6gigGK1GqnTpSXhJg+O/xNeHsaZQZIY/LNpoMIEHwgS6fKZA69amn2DKDKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DW6d4+qE;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09497606A335
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09497606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DW6d4+qE
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso815525f8f.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796834248; x=1797439048; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HwuB9bH8NQqCcGIXJO59G4mK4MpkuZ9pSdckln4cEl8=;
        b=DW6d4+qEQdzVnFNwETsBdN/vwSIYQ9jsTWmqSu3q5GMr11+ryOkKpMNLwQiJ6WRBBa
         H2sy/ZC4ER4EaU+zKAIbLAbOSQ7Ih2DCORf2MUSpvJwocCp+7TdB3aEh0wa6rMbWdMLr
         IVwgUJ/fmoDRLKZzj2AkOCDSV6xsO+D2TOHtmxRe19aAwpm/yAdBnpBwAvuqUtebamcj
         sAmz6Lw6gqYExMyEzqw/Uo2f/yngDVyZZcLjWZzQMEU+NekTHMvG6qdpA+VXt8fX3eCJ
         YpY6ULA/aXT3M64G96OcZxZFzMjjyq8LTzMAcn+Ju04meft4Ch8qFjUOZyVBMrjK2l3Z
         6y/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834248; x=1797439048;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwuB9bH8NQqCcGIXJO59G4mK4MpkuZ9pSdckln4cEl8=;
        b=1Rpe3JvhfgD2Gb5s8B22yEokF31vy9hA43LYlnD85LTCqtTfLdX5KVZTC8xZwf8a9g
         Ybxru9Stp7QsxC21YiaNdyD3v5N29WuyJXC0Rhugeaw9XMqn4i6/vJJLjdTlcrKGucwr
         WXH6edJt6kBB2LBnHNztbkY4S20a1PLC28sfyRumD4R5/4zUsvSVhJkD3d+DJ4sGBov5
         1ttx26Wvnq+yJ5OCOUOMW6i2JNuhKhqguV6rTHkEGBVaJ0c2Xx0CtKkXu7z949CNKIlo
         r9OXtlPU/e9pA4VicxChA8F5v42+I/ODbXIUbYWnkmiPWu3W4v5i9yiqzD4n9adpouoS
         srRg==
X-Forwarded-Encrypted: i=1; AL+hErF36INxv1ULaXm/pZ+MavtrlsLBPghs76Ly185Y4+N3fH3rHknUPPJ31XHdZopuE8xAWvCMmkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo9wAPxFfJPGkNW7SR+VaoQbBOSaEjerpPCOPXqSY6f+BrdtNq
	3MSJ0SGekV8Wu+2qxec1XvA/H1PMh0/MVr8yWi+FgApBqRF2GZpNTCm1rI+yyMpGYwBGuF1hDkR
	Uw0YxT3w=
X-Gm-Gg: AZFdTZeDRfqJfLG489l6qlfUZ5XF1o0L/GHd3Bg0sNt+O44q/QqQ7SB5DrmqyMP1e7c
	iu7125xxp+u2llgmrUi6TaNbZIyTo+I77NraAKk0qqjyS2X1fQr33sQuexjSwiLY7XXoj0aEFkC
	4l2CxhkvhTYkQ0cSuoZ17DE/f+EZEXmwroM7Em/eTtWNF+LugGCMEo4T3rgcOipjQVWRxkdQQaT
	J/oiqU7lsPxkskfuVJJD+oZ1wE/w9/avf4k6MT6b+VyEkaCqXxJcLKG6xsbNV4zIbOsXJlET/oO
	SzV5QQG12ZonXsW+X5erROkg8DpDhmnmk3+/342xFHs4JtK2csDuzgP9pBHZ/falUMGd0uk1kAn
	4NcoG24GJd4rZyUpfTMW8vAbCR607RHc5cdzG3jnWvB8G9DB8aidr3lro/UMemR1/JymqcPc4VG
	0eCJ/M/L/g+hN8jrfAjp0wcF2QJLypr9cGdqvgbdbO2qq6vRZXX6G7wbmNJyaMLulGtJeyCF3Fk
	+1RxYOYwXnZczFdw5h+7qWQwyzng1Bm2L5tMJMFksZZo+dPsj4KH3mmo1D0R4BWznzEGttBCBQe
	2W8qmSymZZ3RrCWiNycZ
X-Received: by 2002:a05:6000:2902:b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4e0495f61edmr5350242f8f.21.1796834248073;
        Wed, 09 Dec 2026 08:37:28 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm7357827f8f.43.2026.12.09.08.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:37:27 -0800 (PST)
Date: Wed, 9 Dec 2026 17:37:17 +0100
From: Petr Mladek <pmladek@suse.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: printk@lists.linux.dev, John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v1] printk: clear saved_console_loglevel on
 /proc/sys/kernel/printk writes
Message-ID: <axmDvff6zyh0d4Bj@pathway>
References: <20261127071548.333115-1-xuanqiang.luo@linux.dev>
 <axhNCyVB6UzOxJe9@pathway.suse.cz>
 <12c516ca-d2a3-4ad5-9f55-addd7b5de5cd@linux.dev>
 <axlJaOx63VQDAkeM@pathway>
 <1933175c-dfe7-4bab-a867-4fb864842fca@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1933175c-dfe7-4bab-a867-4fb864842fca@linux.dev>

On Wed 2026-12-09 22:13:23, Xuanqiang Luo wrote:
> > Right, these paths would need to clear force_minimum_loglevel as well.
> > 
> > In fact, these paths were buggy even before because they did not
> > reset saved_console_loglevel. They suffered by the same bug
> > which we try to fix by this patch.
> > 
> > > One more thing I noticed is a user-visible difference on reads: today,
> > > after dmesg -D, reading /proc/sys/kernel/printk shows
> > > minimum_console_loglevel as the first value (which also matches
> > > man 2 syslog). If we leave console_loglevel untouched, reads will keep
> > > showing the original value unless we also override the first field on
> > > reads in printk_sysctl_set_loglvl().
> > > 
> > > I'm honestly a bit unsure which way is better. Would you rather go with
> > > force_minimum_loglevel and handle those cases too, or stick with
> > > saved_console_loglevel and a spinlock?
> > 
> > I think about introducing a helper function:
> > 
> > /**
> >   * set_console_loglevel_force - update console_loglevel and prevent
> >   *	other limitations
> >   * @level: new console_loglevel value
> >   *
> >   * Use this function when the user clearly wants to set another
> >   * console_loglevel and remove existing limitations, e.g.
> >   * a temporary minimal loglevel.
> >   *
> >   * Note that ignore_loglevel always have a precedence.
> >   */
> > void set_console_loglevel_force(int level)
> > {
> > 	console_logevel = level;
> > 	force_minimum_loglevel = false;
> > }
> > 
> > We could use it in the sysctl, sysrq, and console_verbose() interface.
> 
> Yeah, introducing set_console_loglevel_force() sounds good to me. And
> you're right, fixing those paths together is much cleaner.
> 
> Just to make sure I have this right: in printk_sysctl_set_loglvl(),
> since proc_dointvec() already updates console_printk[] directly, I can
> just clear force_minimum_loglevel = false on a successful write, and
> call set_console_loglevel_force() from SYSLOG_ACTION_CONSOLE_LEVEL,
> sysrq, and console_verbose().

Sounds good.

> > In addition, console_loglevel is updated in:
> > 
> >    + kdb_show_stack(), kdb_dumpregs(): I would replace the
> > 	console_loglevel manipulation with
> > 	printk_force_console_enter()/exit(), like we already
> > 	do in __handle_sysrq(). I think that it actually better
> > 	handles the purpose.
> 
> I checked kdb_bt.c, kdb_main.c, and kdb_io.c, and replacing that with
> printk_force_console_enter() might break kdb logging. Both functions
> run with kdb_trap_printk++, so printk() already gets diverted in
> vprintk() into vkdb_printf() and printed via kdb_msg_write(). When kdb
> logging is enabled, vkdb_printf() intentionally sets console_loglevel
> to CONSOLE_LOGLEVEL_SILENT before calling printk() so it only records
> to the log buffer without printing to consoles again. If
> printk_force_console_enter() is active around it, vprintk_store() tags
> the record with LOG_FORCE_CON and bypasses CONSOLE_LOGLEVEL_SILENT. So
> I'm inclined to leave those two kdb paths as is.

Me too.

> >    + debug_kernel(), quiet_kernel(), loglevel(): I would keep it
> > 	as is because they just set some default during early boot.
> > 
> >    + vkdb_printf: I would keep it as is as well. The code just wants
> > 	to silent the console which is similar to
> > 	force_minimul_loglevel.
> > 
> >    + uv_nmi_dump_state(): Here we might need to clear/restore
> > 	force_minimul_loglevel. But honestly, I believe that
> > 	the console_loglevel manipulation does not have any
> > 	effect here because this code is called in NMI context
> > 	and the console handling is always deferred there,
> > 	see is_printk_legacy_deferred().
> > 
> > How does this sound, please?
> 
> Also, about reading /proc/sys/kernel/printk while dmesg -D
> (force_minimum_loglevel) is active: I'm leaning toward overriding the
> first field to minimum_console_loglevel on reads in
> printk_sysctl_set_loglvl() (passing a local copy to proc_dointvec()
> when force_minimum_loglevel is true). It's simple, keeps the existing
> userspace and man 2 syslog behavior, and avoids showing the old level
> when console logging is actually muted.

Sounds good to me.

> If those two points sound reasonable to you, I'll prepare v2 once the
> proc_dointvec() discussion with Joel settles.

Yes, please. And give Joel time to respond. All upstream maintainers
and reviewers are overloaded these because it is much easier to
generate new code using AI.

Best Regards,
Petr
