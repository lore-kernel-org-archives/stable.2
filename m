Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816959;
	b=AFHOyl+DR/dLXiSfjVNfLqJ485P+xAKSQV/Znv8N7e3ToEO/J3dQ3tGvUyySN22LEXA+
	 HcK13VDCtd+3aXvYJGMUT4GOBC0fs4M2JfKzkQmOcD19wowaRgs+eMwB7iHXUG3n/V5sn
	 QChCjcmQRGW4HNxcIbcc4WmEVH4+Q3dGHiwkW14JyciHnAznj4vEU5j4MLJCltiLe53Vs
	 guV0NFWk+47aEyKsj0NMqhKe1zWH2/1maXYrZ2qIqBtsUr1SFCjorsKv351Byv67pfZSi
	 5q/8RD8UoVuA6sRS0GuCYFMuU26DhKJYXqZ4jr44822L499bekGAlREWMpZ2Mr+Mnkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=X29h8mFUXExFBF0pbBcy981cCR6PtkYS9igkgAf7v6I=;
	b=t97P5ZO+KG8vctUyN0mFQOwWDcfP2ll1UDTDWXLOVgRrw7XgV1fG/xdTyEQcQZ0xwwE4
	 lWK1ah5FTskZWGXeMLFLZQsLNpk5MOuiK+DHNwlvUYgGHAH3GUElstnbzN+mgNTf0WoS1
	 M3csg3N2TaRCI/H7iZaF4RtcbXPl9LWWGlmNEZuyE8CZ1z+DOQUgs2+pHIzSEL7sQ7Wja
	 Tss9NU2GKW3+XMxB12XnttTAcZ/MI8sz9Re9srZbTZLDxk1zB94IMe4i9WoUHZAovzf9J
	 GQu/cnMYfLY6h1jf8P53/Pp6lIbgrwaN1RF+bkWlQp4q8ALQmdgbwO7kH/jDkgbciWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eSXPCAFw;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52ED606A33B
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52ED606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eSXPCAFw
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb549so714050f8f.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 03:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796816957; x=1797421757; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X29h8mFUXExFBF0pbBcy981cCR6PtkYS9igkgAf7v6I=;
        b=eSXPCAFwfJnb/wNn6saqO29R8OA7kiC+/FtCcvWFA3gluI+qGuuNO/xoIdf1SAFuF5
         hpwxa3lj3QryOkmv4aGcHdPFIwmt4VEbZHZDwHSZQRFcRLNQDCBx7E77AI0A8E6pGwrG
         nUCrJ54bW1iYRhyfaOHXcfQzt7RqDIdq8mMh3Eqgng9IiWgEI+qNYdL/9b3y8j4+gPmL
         Bc9O+Y1dUWiU3UCcVZRUtEtEA30go7K7bfBLQCGjr7F3RTD99eYEmNcYBp91duba/eFo
         RXWcnPnoBuKjZgdUVIo8ih9jzPCt7dVkOTO0kZtKOXZt/ZjGtwuBfnZBz1CKgYPkECvX
         MLkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816957; x=1797421757;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X29h8mFUXExFBF0pbBcy981cCR6PtkYS9igkgAf7v6I=;
        b=NPP8erBvN9MpzJizwJg74Kw4mGfCV9xF29Ca2qqzTSYWlqEpysuG46fbkYiPIN+xGZ
         SHZaQzrzqujnF+J3reCYDUBNPQ2l4ionzjWWwIkuIbYEPgqZxhyNnx2V3wCxEAhUN78y
         AKLHVYDfYtlBcsFokbqwbtz10xnhKL9H0RWZY2kypLIc2DUiga9JgCQ/G1ujqnd+bK+Z
         64mm1jCMWWNpEGwmX0pPQPFIeT/PrvKMjMta7r+eg/Z3/grjb0f/UX3O226CoA79H0TN
         tFuJFbavy/dXyD7a/IhBcsg9XWL0IZNltpUSM7mqam54O/Tzo9ZugbU1d1rUIDSan1Qa
         DyQA==
X-Forwarded-Encrypted: i=1; AL+hErE1tpwtwhGnh+ruK18tlxMme4VwxlFjooFDO/oM6RwmFXpfmRyp4DWpCQfDUGBD2Mi0SmxLGQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEYEYZnf3tILe5pEadTwI7f+TTAhj1LH3npeefQXrHXAwAvrq+
	r1K2fA9uCmyw86AnMCfd2L/B/+kxENwPMxqRr9DpeMPVTcGARFo+HN3QGztZZilGiak=
X-Gm-Gg: AZFdTZdAZexrw7UchsIKVyjK1vwKDRQiIB85JqLlXGv1sNwYGm/oVPWwU707RkJpIuX
	pSGWIVunpgWHdoV9iq0f6SUHoWL1RcHNLuB+llZGxbh1Wafad7e0twEA36i1y7wwfQChPdeOkS3
	S/TMkzKEdeTT9zRDCduNxdr62jvVfCqgVIzbUVOpggXDUilWd1+U6Ht5rSBDBDAUIFjzHMxFPmK
	AYg41PThExAw4n4Daxci0Y6knO3nUm3skX9HxH0ORfyAlgoJbr6u1rf2ZIx7qkWHbUxH6ZEJxwA
	YAXZ3bkviS2rconEQe6ePFfuR9u4Kw6dI6+rURowRS1B9yUcpE5pbyVxpCONK4fP/h8oURNbo1I
	8vbxlMrt5c1JwsWy8BsoKUNAYHW/T/zkwDyEXSkJRC7bSNmYLt9wlBtszR/j8hOyESkNqHM8p5y
	+N+r+U3Mf5l3ZjBGR1X6G4a+1WQTKu3bass5uPEzrvJko6DA4ZZ7ybBo85eHAK64AddNy/Dk/Yv
	jFeGqmtbfd7fK6bzbvG7LoG+bf35UNHBeG+TB0JIMTDZnG2dNXDvP5DP+I6PentDaRF1uOjbprc
	bP1VWNmmd/DNKyRK6PA=
X-Received: by 2002:a05:6000:381:b0:4e0:f861:2ac0 with SMTP id ffacd0b85a97d-4e0f8706dc6mr2196410f8f.41.1796816956921;
        Wed, 09 Dec 2026 03:49:16 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5affsm5994502f8f.13.2026.12.09.03.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:49:16 -0800 (PST)
Date: Wed, 9 Dec 2026 12:49:14 +0100
From: Petr Mladek <pmladek@suse.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	Joel Granados <joel.granados@kernel.org>
Cc: printk@lists.linux.dev, John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, stable@vger.kernel.org
Subject: proc_dointvec: was: Re: [PATCH v1] printk: clear
 saved_console_loglevel on /proc/sys/kernel/printk writes
Message-ID: <axlAOu2qgckvwWHi@pathway>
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

Adding Joel into Cc for the proc_dointvec() error handling.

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
> 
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
> 
> > >   		break;
> > >   	/* Enable logging to console */
> > >   	case SYSLOG_ACTION_CONSOLE_ON:
> > > +		mutex_lock(&console_loglevel_lock);
> > >   		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
> > > -			console_loglevel = saved_console_loglevel;
> > > +			WRITE_ONCE(console_loglevel, saved_console_loglevel);
> > >   			saved_console_loglevel = LOGLEVEL_DEFAULT;
> > >   		}
> > > +		mutex_unlock(&console_loglevel_lock);
> > >   		break;
> > 
> > This could be:
> > 
> > 	case SYSLOG_ACTION_CONSOLE_ON:
> > 		force_minimum_loglevel = false;
> > 		break;
> > 
> > 
> > >   	/* Set level of messages printed to console */
> > >   	case SYSLOG_ACTION_CONSOLE_LEVEL:
> > >   		if (len < 1 || len > 8)
> > >   			return -EINVAL;
> > > +		mutex_lock(&console_loglevel_lock);
> > >   		if (len < minimum_console_loglevel)
> > >   			len = minimum_console_loglevel;
> > > -		console_loglevel = len;
> > > +		WRITE_ONCE(console_loglevel, len);
> > 
> > The WRITE_ONCE is good. But it is should be added in a separate patch.
> > 
> > >   		/* Implicitly re-enable logging to console */
> > >   		saved_console_loglevel = LOGLEVEL_DEFAULT;
> > 
> > The variable saved_console_loglevel won't be needed anymore.
> > 
> > > +		mutex_unlock(&console_loglevel_lock);
> > >   		break;
> > >   	/* Number of chars in the log buffer */
> > >   	case SYSLOG_ACTION_SIZE_UNREAD:
> > 
> > Then we could update
> > 
> > static bool suppress_message_printing(int level)
> > {
> > 	int check_console_loglevel;
> > 
> > 	/* ignore_loglevel has historically the highest priority */
> > 	if ((unlikely)ignore_loglevel)
> > 		return false;
> > 
> > 	if ((unlikely)force_minimum_loglevel)
> > 		check_console_loglevel = minimum_console_loglevel;
> > 	else
> > 		check_console_loglevel = READ_ONCE(console_loglevel);
> > 
> > 	return level >= use_console_loglevel;
> > }
> > 
> > > @@ -1855,6 +1867,34 @@ SYSCALL_DEFINE3(syslog, int, type, char __user *, buf, int, len)
> > >   	return do_syslog(type, buf, len, SYSLOG_FROM_READER);
> > >   }
> > > +#ifdef CONFIG_SYSCTL
> > > +int printk_sysctl_set_loglvl(const struct ctl_table *table, int write,
> > > +			     void *buffer, size_t *lenp, loff_t *ppos)
> > > +{
> > > +	loff_t pos = *ppos;
> > > +	int old_loglevel;
> > > +	int err;
> > > +
> > > +	if (!write)
> > > +		return proc_dointvec(table, write, buffer, lenp, ppos);
> > > +
> > > +	mutex_lock(&console_loglevel_lock);
> > > +	old_loglevel = READ_ONCE(console_loglevel);
> > > +	err = proc_dointvec(table, write, buffer, lenp, ppos);
> > > +	/*
> > > +	 * Implicitly re-enable logging to console. Under SYSCTL_WRITES_STRICT,
> > > +	 * non-zero-offset writes return 0 without updating table->data, so
> > > +	 * require either offset 0 or an observed console_loglevel change.
> > > +	 */
> > > +	if (!err && *lenp &&
> > > +	    (!pos || READ_ONCE(console_loglevel) != old_loglevel))
> > 
> > Why "!pos"? IMHO, the handler is allowed to skip spaces when
> > SYSCTL_WRITES_LEGACY is used. I think that ("!err" && "*lenp") check
> > should be enough to make sure that some values were updated.
> > 
> > Also I would skip the comparison of old_loglevel value.
> > I would assume that a successful write disables the forced minimum_loglevel.
> > 
> > > +		saved_console_loglevel = LOGLEVEL_DEFAULT;
> > > +	mutex_unlock(&console_loglevel_lock);
> > 
> > We will still need this helper function. But I would just do something like:
> > 
> > 	err = proc_dointvec(table, write, buffer, lenp, ppos);
> > 
> > 	/*
> > 	 * Successful write implicitly re-enables logging to the console.
> > 	 * Under SYSCTL_WRITES_STRICT, non-zero-offset writes return 0
> > 	 * without updating table->data, so require some read lenght.
> > 	 */
> > 	if (!err && *lenp)
> > 		force_minimum_loglevel = false;
> 
> Oh, about !pos: when I looked at proc_vec() in kernel/sysctl.c, under
> the default SYSCTL_WRITES_STRICT it does:
> 
>     if (SYSCTL_USER_TO_KERN(dir)) {
>         if (proc_first_pos_non_zero_ignore(ppos, table))
>             goto out;
>     }
>     ...
> out:
>     *ppos += *lenp;

Ah, I have misunderstood the meaning of *lenp. I though that it was
length of the proceed input and expected that it was 0. The name
is a bit misleading.

> 
>     return err;
> 
> So when a non-zero-offset write gets ignored, it jumps straight to out
> and returns 0 with *lenp still non-zero (not cleared to 0), without
> touching table->data at all. That's why I added the !pos check in v1,
> and the old_loglevel check was just a fallback for
> SYSCTL_WRITES_LEGACY/WARN.
>
> Honestly though, non-zero-offset writes are pretty obscure. If you
> think it's not worth worrying about that edge case, just checking
> (write && !err && *lenp) (so reads don't clear it) is totally fine with
> me, and the code is definitely much cleaner.

IMHO, checking *pos (original *ppos) value is wrong because non-zero
starting *ppos looks acceptable with SYSCTL_WRITES_LEGACY mode.

In fact, even checking *lenp looks like a hack.

A better solution might be to change proc_vec() so that it returns
-EINVAL when it skipps the read because of
proc_first_pos_non_zero_ignore(). I mean this:

--- a/kernel/sysctl.c
+++ b/kernel/sysctl.c
@@ -778,8 +778,10 @@ static int proc_vec(const struct ctl_table *table, int dir, void *buffer,
 	}
 
 	if (SYSCTL_USER_TO_KERN(dir)) {
-		if (proc_first_pos_non_zero_ignore(ppos, table))
+		if (proc_first_pos_non_zero_ignore(ppos, table)) {
+			err = -EINVAL;
 			goto out;
+		}
 	}
 
 	err = apply_conv_on_vec(conv, table, type, data_size, dir, *lenp, buffer,

Then we would know that the table (value) was updated only when
(!err).

Joel, what do you think about it, please?

Best Regards,
PEtr
