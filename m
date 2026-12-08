Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754704;
	b=FbOvEo9sbOUbpsaMGkWP9xBPS+CzzngDbpK0kJz4S2CGEWuppEAaQWQFJnwccA6U1fja
	 F6imSEoE8KBUzLy1XfD+dwIniqX+in8rMrgtzdlwDz7gNfsAkQOxa7g1nywFI6smdFYqf
	 Iy1gFBVfw1a9h/0m4AouTbBoSb1PSjv9+sEHbQQbywo/lIT0mKurGF2lraNRoadOCo+qD
	 k2vhecp8d0favr+JS4BbYhkI5EUkKZo4nWYAS+fiLqoQHM80eMFG54tngwHxfWG2/utGH
	 G5qcHzjgfAb42RPvhza+aRKOTTaReztRdCOW6PcBGAwKqL+g2Fwulug1YRZeJmgqhhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4WWx8ukpt8KUMdcqfwTsfMrH10nr/n0VfNdfQcah9Uc=;
	b=nrSnB3YOGivLQsQSRP/f464LMM8x7kJurnq5QRemIK4nHT1W1E05HU4GpJQLxICpyyLJ
	 EuN//y+cDaPiUVrCrIJjr+KLqudPNfR2/TLXOI3NH8Or6gZw8DlR7xTzHyLTrMmdFTiOd
	 tb5EP+oAX1IT4ezGE3Fr0J0bbOQfQsCyfE4RCQgJe7rT/m7oDJyL4yINwjnuLi9K4xcYe
	 2BqC1ewN6ogNoAZNGOMU1Zzf8bMjRf3c2FatRsxm9ZRByjWXZXAQ/DiSf7Jg4cwMVOxHp
	 WulYX65fenqlfel3Q1pquWD5Qpl1KnqVk7NxXqLmQGiHnL+SbPJvdQ7vFOIJxZQkL8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ghxnGjoP;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46306606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46306606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ghxnGjoP
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso10815845e9.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796754703; x=1797359503; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4WWx8ukpt8KUMdcqfwTsfMrH10nr/n0VfNdfQcah9Uc=;
        b=ghxnGjoPfvtLW0eUH7MNSQpJzeisEjSvA/KQXb38L3aLIR2fof7EhdYrAc8GWBddvz
         F6Mtnd4TGfcNK1Xw78BiP2ovo5gnx1Xd90ayA1/TS76BH96ivbmWrHWWIMWf64QvSN20
         SqLVxnowZkoLmxQneQNzFfsoKSDNAIl0WdOLw2q4RPqceybT989nGtQwt6iHJFc8VdUc
         UWZMGMRv9SCdryXyWEgWNWAqUBRlt9ge7AhAo2CSv5CS85/rh3czlu4qoOzSciBGmu7t
         rtrQ5ag6rA89vlV7ysqNyNQw2r1bxASz6rie+rjWshLp2ninF/g9TWoO+e2OeqgHX0VA
         QS7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754703; x=1797359503;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WWx8ukpt8KUMdcqfwTsfMrH10nr/n0VfNdfQcah9Uc=;
        b=IkNWrfkMm4ud2uVw7GdoXKnWKFgQBThQ/f5z2JD/34nlVrBVFEXZKGwhA7nUh15bZU
         ZZ11234n0EGUuVs3zIfyRM7fSt9TUNDVrPF5pJq+Um9KbpRNlyaZ1lXO56XWUEzglOHU
         jwQOa4FtEnQh8v/3EeEcgKEN4C4FsIBZ1fZw5F0YtYN/Jepm/fwrb987As6gRciFRVky
         fMK7QatZ7XdYsS72rv5e2aRP3gRkw7BC9Xx7Mq0jE1y3PMDDmt7SDnPZgWN920ORbV3T
         k0sxXTjdiQAT3Fah8eDaUXN1vzRwlGS4t+BG5CpomLTJYXSxeESqvnw/bLcZAyUlCZpS
         ZMdA==
X-Forwarded-Encrypted: i=1; AL+hErE1HtyLh/lScGtuy86urJ+IDTn29qEPBmrFHORNJKx/ply6+t1VoKt2zwCi5WCHixg5RyO+xhE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I+EUI7++Za50IaLVPPVrADK2jQgPUD+HQv4fdgsyT2Z4QGOfe
	p7S5BmoCo/KxqaiyXD0WOzUDRBDx5t4hQUjXhNG90yMLFSdN/IVCiPpwqOJERC7C8bY=
X-Gm-Gg: AZFdTZdCwUtcCtYXRsae/PGhsHZZ/y14R/7taXrYUoD9B5GSJFanSXv7wXuy9jSDiYM
	v1Z6lYpJ9gU52PKFd25m84ncpVUwKAQRsdIW8Ef+/wF6eQNN8C+4cPWm7W4dXjf+E7pATVbuj3C
	ggLOvoW0TTYS+LX+qqtl4ZQyq33f7C7SG8zHQbNgbzaaKrBbqo4A1pPokOXrI35I9xbs5NqTywE
	cEhnpOkbU2po0EfyFiFL5VUrTnkVMHygsU+a6DoLF91U4t+iRM967wEDmIGmhZgCbP4eaTKmPqV
	LKKO/I3QDknZUREPklNdFwR1cv2vEawjEGrrqlGnbmC7X+wPn49qhyZMvhzcGkRBhMUnfCa5yK3
	qH8XWx+wJzyKK9bIWuR+0mmHE29v+qJb2nSITomDSdMfOKC0S09zJBcrdZbwOGI4d430Qhjr9Sm
	1ad3PNpMgB1AejykSdHh0emiB51ANgXXeBHDql0ZUwiJ61CbKEjwEbXFYSspzQbucuap3HVQLcN
	tl1uvHzeUWNW7ooqukgJQNLNoWyg48nSZxG2LtC46j8DXW5gb6wS2zdFKCvmlho3KUlL1SceRJ9
	SCy4YqlPZSqSdWBc4dZHlOO4bJKx1ZiY4jhAC/UGLjVqFZ+df9w=
X-Received: by 2002:a05:600c:5022:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bc0ed33184mr4581185e9.15.1796754702588;
        Tue, 08 Dec 2026 10:31:42 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb0116sm4280075e9.9.2026.12.08.10.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:31:41 -0800 (PST)
Date: Tue, 8 Dec 2026 19:31:39 +0100
From: Petr Mladek <pmladek@suse.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: printk@lists.linux.dev, John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v1] printk: clear saved_console_loglevel on
 /proc/sys/kernel/printk writes
Message-ID: <axhNCyVB6UzOxJe9@pathway.suse.cz>
References: <20261127071548.333115-1-xuanqiang.luo@linux.dev>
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
In-Reply-To: <20261127071548.333115-1-xuanqiang.luo@linux.dev>

On Fri 2026-11-27 16:15:48, Xuanqiang Luo wrote:
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> 
> When console logging is temporarily disabled via syslog(2)
> SYSLOG_ACTION_CONSOLE_OFF (e.g., "dmesg -D" or Plymouth during boot),
> do_syslog() stores console_loglevel in saved_console_loglevel and later
> restores it on SYSLOG_ACTION_CONSOLE_ON (e.g., "dmesg -E" or
> plymouth-quit).
>
> Commit 1aaad49e856c ("printk: Restore previous console_loglevel when
> re-enabling logging") clears saved_console_loglevel on
> SYSLOG_ACTION_CONSOLE_LEVEL ("dmesg -n") so an explicit loglevel update
> implicitly re-enables console logging. However, /proc/sys/kernel/printk
> uses proc_dointvec() directly and leaves saved_console_loglevel stale.
> If systemd-sysctl sets kernel.printk (e.g., "4 4 1 7") while console
> logging is disabled during boot, a later SYSLOG_ACTION_CONSOLE_ON
> silently overwrites console_loglevel back to the old saved value (e.g.,
> 7), flooding slow serial consoles with notice/info messages.
>
> Move saved_console_loglevel to file scope and wrap proc_dointvec() in
> printk_sysctl_set_loglvl() to reset saved_console_loglevel to
> LOGLEVEL_DEFAULT on successful writes

This is good.

> , while leaving it intact on reads,
> empty/invalid writes, and non-zero-offset writes ignored under
> SYSCTL_WRITES_STRICT. Because /proc/sys/kernel/printk always writes
> starting at console_loglevel, valid offset-0 writes clear
> saved_console_loglevel even when re-writing the current loglevel (e.g.,
> kernel.printk = "1 4 1 7"), matching SYSLOG_ACTION_CONSOLE_LEVEL
> semantics (at the cost of also clearing it if a caller rewrites
> console_loglevel solely to adjust later fields).

This is a lot of words which are hard to follow. It might be enough to
say that the saved value is cleared only when a new one is set.

> Serialize saved_console_loglevel and console_printk[] updates across
> do_syslog() and /proc/sys/kernel/printk with a dedicated
> console_loglevel_lock mutex

Using mutex for synchronizing few assigments look like an overkill.
Sleeping locks are typically used to synchronize non-trivial
operations.

Simple spink_lock would be better.

> (using READ_ONCE/WRITE_ONCE for console_loglevel to match proc_dointvec())

This does not explain why READ_ONCE/WRITE_ONCE is there. On the 1st
look, using READ_ONCE/WRITE_ONCE in a code synchronized by mutex
does not make much sense.

On the 2nd look, the READ_ONCE/WRITE_ONCE actualy make sense
because console_loglevel is read without taking any
locks in several other code paths, especially in
suppress_message_printing(). So, this is the reason and this is
also why proc_dointvec() uses the READ_ONCE/WRITE_ONCE.

> , keeping syslog_lock scoped
> to ringbuffer reader state and avoiding contention or lock-ordering
> dependencies with syslog readers and console registration.

> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -1737,11 +1737,17 @@ static void syslog_clear(void)
>  	mutex_unlock(&syslog_lock);
>  }
>  
> +/*
> + * Protects @saved_console_loglevel and serializes syslog(2) and
> + * /proc/sys/kernel/printk updates to console_printk[].
> + */
> +static DEFINE_MUTEX(console_loglevel_lock);
> +static int saved_console_loglevel = LOGLEVEL_DEFAULT;
> +
>  int do_syslog(int type, char __user *buf, int len, int source)
>  {
>  	struct printk_info info;
>  	bool clear = false;
> -	static int saved_console_loglevel = LOGLEVEL_DEFAULT;
>  	int error;
>  
>  	error = check_syslog_permissions(type, source);
> @@ -1782,26 +1788,32 @@ int do_syslog(int type, char __user *buf, int len, int source)
>  		break;
>  	/* Disable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_OFF:
> +		mutex_lock(&console_loglevel_lock);
>  		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
> -			saved_console_loglevel = console_loglevel;
> -		console_loglevel = minimum_console_loglevel;
> +			saved_console_loglevel = READ_ONCE(console_loglevel);
> +		WRITE_ONCE(console_loglevel, minimum_console_loglevel);
> +		mutex_unlock(&console_loglevel_lock);

Sigh, this is rather complicated. An easier solution might be to
introduce a variable similar to "ignore_loglevel", e.g.

static bool __read_mostly force_minimum_loglevel;

Then this code can be as simple as:

	case SYSLOG_ACTION_CONSOLE_OFF:
		force_minimum_loglevel = true;
		break;


>  		break;
>  	/* Enable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_ON:
> +		mutex_lock(&console_loglevel_lock);
>  		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
> -			console_loglevel = saved_console_loglevel;
> +			WRITE_ONCE(console_loglevel, saved_console_loglevel);
>  			saved_console_loglevel = LOGLEVEL_DEFAULT;
>  		}
> +		mutex_unlock(&console_loglevel_lock);
>  		break;

This could be:

	case SYSLOG_ACTION_CONSOLE_ON:
		force_minimum_loglevel = false;
		break;


>  	/* Set level of messages printed to console */
>  	case SYSLOG_ACTION_CONSOLE_LEVEL:
>  		if (len < 1 || len > 8)
>  			return -EINVAL;
> +		mutex_lock(&console_loglevel_lock);
>  		if (len < minimum_console_loglevel)
>  			len = minimum_console_loglevel;
> -		console_loglevel = len;
> +		WRITE_ONCE(console_loglevel, len);

The WRITE_ONCE is good. But it is should be added in a separate patch.

>  		/* Implicitly re-enable logging to console */
>  		saved_console_loglevel = LOGLEVEL_DEFAULT;

The variable saved_console_loglevel won't be needed anymore.

> +		mutex_unlock(&console_loglevel_lock);
>  		break;
>  	/* Number of chars in the log buffer */
>  	case SYSLOG_ACTION_SIZE_UNREAD:

Then we could update

static bool suppress_message_printing(int level)
{
	int check_console_loglevel;

	/* ignore_loglevel has historically the highest priority */
	if ((unlikely)ignore_loglevel)
		return false;

	if ((unlikely)force_minimum_loglevel)
		check_console_loglevel = minimum_console_loglevel;
	else
		check_console_loglevel = READ_ONCE(console_loglevel);

	return level >= use_console_loglevel;
}

> @@ -1855,6 +1867,34 @@ SYSCALL_DEFINE3(syslog, int, type, char __user *, buf, int, len)
>  	return do_syslog(type, buf, len, SYSLOG_FROM_READER);
>  }
>  
> +#ifdef CONFIG_SYSCTL
> +int printk_sysctl_set_loglvl(const struct ctl_table *table, int write,
> +			     void *buffer, size_t *lenp, loff_t *ppos)
> +{
> +	loff_t pos = *ppos;
> +	int old_loglevel;
> +	int err;
> +
> +	if (!write)
> +		return proc_dointvec(table, write, buffer, lenp, ppos);
> +
> +	mutex_lock(&console_loglevel_lock);
> +	old_loglevel = READ_ONCE(console_loglevel);
> +	err = proc_dointvec(table, write, buffer, lenp, ppos);
> +	/*
> +	 * Implicitly re-enable logging to console. Under SYSCTL_WRITES_STRICT,
> +	 * non-zero-offset writes return 0 without updating table->data, so
> +	 * require either offset 0 or an observed console_loglevel change.
> +	 */
> +	if (!err && *lenp &&
> +	    (!pos || READ_ONCE(console_loglevel) != old_loglevel))

Why "!pos"? IMHO, the handler is allowed to skip spaces when
SYSCTL_WRITES_LEGACY is used. I think that ("!err" && "*lenp") check
should be enough to make sure that some values were updated.

Also I would skip the comparison of old_loglevel value.
I would assume that a successful write disables the forced minimum_loglevel.

> +		saved_console_loglevel = LOGLEVEL_DEFAULT;
> +	mutex_unlock(&console_loglevel_lock);

We will still need this helper function. But I would just do something like:

	err = proc_dointvec(table, write, buffer, lenp, ppos);

	/*
	 * Successful write implicitly re-enables logging to the console.
	 * Under SYSCTL_WRITES_STRICT, non-zero-offset writes return 0
	 * without updating table->data, so require some read lenght.
	 */
	if (!err && *lenp)
		force_minimum_loglevel = false;

> +
> +	return err;
> +}
> +#endif /* CONFIG_SYSCTL */

Best Regards,
Petr
