Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819309;
	b=Vp8I+s/NFTOvnqTxScXNuGQxHHmYmGjwcJEXsNJC/Bz1X7ooWidNjyqVbsDkMHFz4Kyg
	 +XYvn2/LrCI1oRA5tIXLQrgv7cGRarm4YpYHuhPM4tukESyHJZ8a/CZag57IOugOTTFiu
	 PtxTWyTZSzdBlPcQnu34F5bio/JXzWePq6i28Gvt2IF04efNSIpdCxA84VUB+g8e5Aur9
	 BviGJZJ6PfWGeq/+lnbCBzZQMuVTbinkAm+52wCtl3YD7HvKKQFKTTvEHOdZ8aq7rSFDH
	 zblAHs//CsioJ37PVxn+tCldSiVRthRYzOG0tiGP8A2lszD5HVkobPUTNAhPVQfTupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KS8AsdY25G36iNW66Q9AyFrNKYrRjSYQcdmkJzkwBZI=;
	b=JWYQo5/yYeBwqI2vHXih4GB4+OUa44vlqoAspOLK8gQMr1FSXTXRzNLfPbivaHBeoptC
	 Zj4prokF9caTM/L0Lr2/GKc9k9R9mTrggNctarbLZeBhJSoM1ubKcR6jwVyo/7FY5GgDb
	 p5RGe3iAsAcYnFnS9nX1qX4Px4CnFZUlDsjJS/VAkQ64jF2EKHafWYL+LzLD+gp8mFZDM
	 bSMu5NaXHoVvIWsApUg1+Fo7tKqy8PJeKRhmNecJypNh3O7nM6VK3b6i03K1mktR0zR4n
	 mlRejK/hhkktM5DeQvGb/b/2Mbhxbk490v5PFqkUfL2SvEhkTHN9uyZTtkZ1iOPO1bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GzaYmizF;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD182606A682
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD182606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GzaYmizF
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so709979f8f.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796819307; x=1797424107; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KS8AsdY25G36iNW66Q9AyFrNKYrRjSYQcdmkJzkwBZI=;
        b=GzaYmizFCwK7cD9rh20qX62JhodyK+bnopvCn1n00jSWfK9vC2aBQrvcOtq5sNxp2m
         ybWt8t0qa/bLyqUswoIJoAE+FrG95plDtW5vLj1uP7qlEvXC2C7I1/yewX6bh49tf4qD
         qX6UJ7V8QiBZtndPFBG0Jfoub0o+8ZdiQP5grMyOOf5aepTsZh+PMKq0kA1s5ZKZq+g+
         itdtB0MJiKZ+QNtO80ErZ2PMiumTfdSeljlKEaz0HZcB/FgTl7hrn0Qn1Y5k21ff2wQO
         7/QJvgFGg7HjWbaWb49m6o62RwbwZtUYQL0mKKjjRr8ySOEBvC2BxAP+cw6xSpWvih+W
         eOIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819307; x=1797424107;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KS8AsdY25G36iNW66Q9AyFrNKYrRjSYQcdmkJzkwBZI=;
        b=DczmR9Ct3MlZKWaKofwHGX5sssL9xu8ZGHJCpnaOHIHV3zlFmtShaG41A9tiyUbp2z
         BtoDdnUnIddTuVLjzUd7t99XM99DT09B3besvf+c8KiMKIb33w6x6ULhOI6dM0JBMbTh
         47YbDMpcWOJj8Cka2TNoumCjedtDix7TI5896WB+8nzyd8HDgSuq9XDa2p3kJgm7qSAQ
         OWskl6IzO81OE7sf8hZF7YHBQE8Kv5wRKaHOfMH+kWjuoUtg3XM6qFpZomPv1T5t4MXI
         cOvKopXUD0P/U45HqNtRfIPw4JDXuzdVLZt2VHms2kPz0I4U400Axgy0EuhxaBNnOleG
         Wh+A==
X-Forwarded-Encrypted: i=1; AL+hErG5w0kMhddD8RlEsgma5L7EqT/I8pUOBDUvQZ6rXJ1yzbublZRcvIIECvlhkulEbq1ZBWdd9Eg=@vger.kernel.org
X-Gm-Message-State: AB4q+uER86fqBhQ4y9y9Nm20vOzp9YYZ3FbMq8o4M1//TS7arOQ8yHwu
	mvUHNzriZyZbzGKjxt2A/Scx3wqmVduqX+TM3o0IxbmXwZGpG7Mu1zRWmKEhYaJwmGA=
X-Gm-Gg: AZFdTZdQkMEFm9e4gCMkeaw1/qDQtMxF59sMIkwM24Lgr6G/YU+wLUqoWyioFv8iMUD
	Sq3EoLTtNklCOnBG7BWT/1GwTPHg4p+/bOKh7Y0sEKbyxfdNeZ/GB5VA8DJym05guqIpRstHGPH
	nm5NHfbmgTw4xEoDJZ6Rg0/aEaB0vjTYnA9k4ak45PFNka/oPzXKzPZrH5S3WfdKeWIj9SJdA18
	T8OktCTRjKgYzeysCtXDsLYrnnnYLSwmI2w/tjcY8RaZdQEsnGDOxWKgiqWL59qHp4xLkL2czZw
	jKa6ixgDqxa5qRiR8lx/kgcROaDiO0qEw4QNzUNQKekihX7N5fFuOs5O8SbceQx2gc8MspihMrw
	KAmQZ0jqxABH6aemOkA/vhbsX8ogk8VvoPglxuc/TN0KGvc6J12Z81Zgr3ieDTs87sIOH1rQfTu
	PjAI7U+0NZGiHwFes/RMRGXEWFI+nWkAtPYJ/zMyP3RKiCzehQB5dPdv/kXejog3W/gBfKs3DeR
	Cem6pjVpUfMm8iYG8WqjfHWJPXH/6t/dhtLdwMAVfshDWe93w6qQUlJG2FNXqtBllXzkgx5/+tV
	l0GowXloYF9RLp1B7i3lC+vNQfpMko9bw64BK7BD
X-Received: by 2002:a05:6000:25c4:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4e047fedd24mr5369758f8f.27.1796819307069;
        Wed, 09 Dec 2026 04:28:27 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm5977614f8f.40.2026.12.09.04.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:28:26 -0800 (PST)
Date: Wed, 9 Dec 2026 13:28:24 +0100
From: Petr Mladek <pmladek@suse.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: printk@lists.linux.dev, John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v1] printk: clear saved_console_loglevel on
 /proc/sys/kernel/printk writes
Message-ID: <axlJaOx63VQDAkeM@pathway>
References: <20261127071548.333115-1-xuanqiang.luo@linux.dev>
 <axhNCyVB6UzOxJe9@pathway.suse.cz>
 <12c516ca-d2a3-4ad5-9f55-addd7b5de5cd@linux.dev>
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
In-Reply-To: <12c516ca-d2a3-4ad5-9f55-addd7b5de5cd@linux.dev>

On Wed 2026-12-09 11:05:36, Xuanqiang Luo wrote:
> On 2026/12/9 at 3:31 Petr Mladek wrote:
> > On Fri 2026-11-27 16:15:48, Xuanqiang Luo wrote:
> > > From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> > > 
> > > When console logging is temporarily disabled via syslog(2)
> > > SYSLOG_ACTION_CONSOLE_OFF (e.g., "dmesg -D" or Plymouth during boot),
> > > do_syslog() stores console_loglevel in saved_console_loglevel and later
> > > restores it on SYSLOG_ACTION_CONSOLE_ON (e.g., "dmesg -E" or
> > > plymouth-quit).
> > > 
> > > Commit 1aaad49e856c ("printk: Restore previous console_loglevel when
> > > re-enabling logging") clears saved_console_loglevel on
> > > SYSLOG_ACTION_CONSOLE_LEVEL ("dmesg -n") so an explicit loglevel update
> > > implicitly re-enables console logging. However, /proc/sys/kernel/printk
> > > uses proc_dointvec() directly and leaves saved_console_loglevel stale.
> > > If systemd-sysctl sets kernel.printk (e.g., "4 4 1 7") while console
> > > logging is disabled during boot, a later SYSLOG_ACTION_CONSOLE_ON
> > > silently overwrites console_loglevel back to the old saved value (e.g.,
> > > 7), flooding slow serial consoles with notice/info messages.
> > > 
> > > Move saved_console_loglevel to file scope and wrap proc_dointvec() in
> > > printk_sysctl_set_loglvl() to reset saved_console_loglevel to
> > > LOGLEVEL_DEFAULT on successful writes
> > 
> > This is good.
> > 
> > > , while leaving it intact on reads,
> > > empty/invalid writes, and non-zero-offset writes ignored under
> > > SYSCTL_WRITES_STRICT. Because /proc/sys/kernel/printk always writes
> > > starting at console_loglevel, valid offset-0 writes clear
> > > saved_console_loglevel even when re-writing the current loglevel (e.g.,
> > > kernel.printk = "1 4 1 7"), matching SYSLOG_ACTION_CONSOLE_LEVEL
> > > semantics (at the cost of also clearing it if a caller rewrites
> > > console_loglevel solely to adjust later fields).
> > 
> > This is a lot of words which are hard to follow. It might be enough to
> > say that the saved value is cleared only when a new one is set.
> 
> Hi Petr, thanks a lot for taking such a close look and for all the
> suggestions.
> 
> Yeah, I definitely got too wordy there. I will trim the changelog in v2.
> 
> > > Serialize saved_console_loglevel and console_printk[] updates across
> > > do_syslog() and /proc/sys/kernel/printk with a dedicated
> > > console_loglevel_lock mutex
> > 
> > Using mutex for synchronizing few assigments look like an overkill.
> > Sleeping locks are typically used to synchronize non-trivial
> > operations.
> > 
> > Simple spink_lock would be better.
> 
> Actually, I felt a mutex was a bit heavy too. The reason I didn't use a
> spinlock directly is that when I checked kernel/sysctl.c,
> proc_dointvec() calls kmemdup(..., GFP_KERNEL) when
> table->maxlen > sizeof(int), so it can sleep. If we end up keeping a
> lock, I can move the parsing outside the spinlock. Though if we go with
> your force_minimum_loglevel idea below, I guess we won't need a lock at
> all.
> 
> > > (using READ_ONCE/WRITE_ONCE for console_loglevel to match proc_dointvec())
> > 
> > This does not explain why READ_ONCE/WRITE_ONCE is there. On the 1st
> > look, using READ_ONCE/WRITE_ONCE in a code synchronized by mutex
> > does not make much sense.
> > 
> > On the 2nd look, the READ_ONCE/WRITE_ONCE actualy make sense
> > because console_loglevel is read without taking any
> > locks in several other code paths, especially in
> > suppress_message_printing(). So, this is the reason and this is
> > also why proc_dointvec() uses the READ_ONCE/WRITE_ONCE.
> 
> Right, I didn't explain the reason well there. As you suggested below,
> for v2 I will split the READ_ONCE()/WRITE_ONCE() changes into a
> separate patch and explain that they pair with lockless readers like
> suppress_message_printing().
> 
> > > , keeping syslog_lock scoped
> > > to ringbuffer reader state and avoiding contention or lock-ordering
> > > dependencies with syslog readers and console registration.
> > 
> > > --- a/kernel/printk/printk.c
> > > +++ b/kernel/printk/printk.c
> > > @@ -1737,11 +1737,17 @@ static void syslog_clear(void)
> > >   	mutex_unlock(&syslog_lock);
> > >   }
> > > +/*
> > > + * Protects @saved_console_loglevel and serializes syslog(2) and
> > > + * /proc/sys/kernel/printk updates to console_printk[].
> > > + */
> > > +static DEFINE_MUTEX(console_loglevel_lock);
> > > +static int saved_console_loglevel = LOGLEVEL_DEFAULT;
> > > +
> > >   int do_syslog(int type, char __user *buf, int len, int source)
> > >   {
> > >   	struct printk_info info;
> > >   	bool clear = false;
> > > -	static int saved_console_loglevel = LOGLEVEL_DEFAULT;
> > >   	int error;
> > >   	error = check_syslog_permissions(type, source);
> > > @@ -1782,26 +1788,32 @@ int do_syslog(int type, char __user *buf, int len, int source)
> > >   		break;
> > >   	/* Disable logging to console */
> > >   	case SYSLOG_ACTION_CONSOLE_OFF:
> > > +		mutex_lock(&console_loglevel_lock);
> > >   		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
> > > -			saved_console_loglevel = console_loglevel;
> > > -		console_loglevel = minimum_console_loglevel;
> > > +			saved_console_loglevel = READ_ONCE(console_loglevel);
> > > +		WRITE_ONCE(console_loglevel, minimum_console_loglevel);
> > > +		mutex_unlock(&console_loglevel_lock);
> > 
> > Sigh, this is rather complicated. An easier solution might be to
> > introduce a variable similar to "ignore_loglevel", e.g.
> > 
> > static bool __read_mostly force_minimum_loglevel;
> > 
> > Then this code can be as simple as:
> > 
> > 	case SYSLOG_ACTION_CONSOLE_OFF:
> > 		force_minimum_loglevel = true;
> > 		break;
> 
> Yeah, this is much cleaner, since we can drop both
> saved_console_loglevel and the lock.
> 
> I went through the console_loglevel users in the tree with this
> approach in mind, and ran into a few things I'm not completely sure
> about:
> 
> First is console_verbose() (called on panic, oops, watchdog, etc.).
> Right now, if the system crashes while dmesg -D is active (for instance
> during boot under Plymouth), console_verbose() bumps console_loglevel
> so the backtrace still makes it to the console. With
> force_minimum_loglevel, I think console_verbose() would also need to
> clear force_minimum_loglevel (when !printk_console_no_auto_verbose),
> otherwise non-KERN_EMERG messages during a panic/oops would still be
> suppressed.
> 
> Then there are paths that write console_loglevel directly, like
> sysrq_handle_loglevel() (Alt-SysRq-0..9), sysrq_handle_{term,kill}(),
> and kdb. While force_minimum_loglevel is true, changing the loglevel
> via SysRq wouldn't actually take effect unless those paths clear it as
> well.

Right, these paths would need to clear force_minimum_loglevel as well.

In fact, these paths were buggy even before because they did not
reset saved_console_loglevel. They suffered by the same bug
which we try to fix by this patch.

> One more thing I noticed is a user-visible difference on reads: today,
> after dmesg -D, reading /proc/sys/kernel/printk shows
> minimum_console_loglevel as the first value (which also matches
> man 2 syslog). If we leave console_loglevel untouched, reads will keep
> showing the original value unless we also override the first field on
> reads in printk_sysctl_set_loglvl().
> 
> I'm honestly a bit unsure which way is better. Would you rather go with
> force_minimum_loglevel and handle those cases too, or stick with
> saved_console_loglevel and a spinlock?

I think about introducing a helper function:

/**
 * set_console_loglevel_force - update console_loglevel and prevent
 *	other limitations
 * @level: new console_loglevel value
 *
 * Use this function when the user clearly wants to set another
 * console_loglevel and remove existing limitations, e.g.
 * a temporary minimal loglevel.
 *
 * Note that ignore_loglevel always have a precedence.
 */
void set_console_loglevel_force(int level)
{
	console_logevel = level;
	force_minimum_loglevel = false;
}

We could use it in the sysctl, sysrq, and console_verbose() interface.

In addition, console_loglevel is updated in:

  + kdb_show_stack(), kdb_dumpregs(): I would replace the
	console_loglevel manipulation with
	printk_force_console_enter()/exit(), like we already
	do in __handle_sysrq(). I think that it actually better
	handles the purpose.

  + debug_kernel(), quiet_kernel(), loglevel(): I would keep it
	as is because they just set some default during early boot.

  + vkdb_printf: I would keep it as is as well. The code just wants
	to silent the console which is similar to
	force_minimul_loglevel.

  + uv_nmi_dump_state(): Here we might need to clear/restore
	force_minimul_loglevel. But honestly, I believe that
	the console_loglevel manipulation does not have any
	effect here because this code is called in NMI context
	and the console handling is always deferred there,
	see is_printk_legacy_deferred().

How does this sound, please?

Best Regards,
Petr
