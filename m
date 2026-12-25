Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167329;
	b=yjQ0vXD6714+fBBQBS4+/y/bQuug5zKrmenVE17dSvGfelnYHCH95APkkk243QViuyqq
	 0hNc6w/hWoH+Fgvtv85zCCe9CoYpBcGtwWHmPqrI+yC7xh9vu2uDx7NpYI4TniCC6tUFs
	 L3odO2NTYRQitY9Pk1WWNCROZGwxh3hLnPwlPmzLcOcA2RhjUTCbZgVwFhX3OBwreVc4n
	 OWjfNIEFNc7J39t2DP0M0D7DpQpoEHFdCSmJBqsn4ua/TvLgpBOMM5KYjslr0v+xzLuAw
	 iR9fBnTRsSLyoSCDCygqwmU1Y/jPczX/pLShEVlA2QS5UiF31gGgxyPcblo2Aaw+KaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EtPzbVpOqjl+nBvS/+LDWgPNFEjnyuctb1a9szLRF3A=;
	b=Wdc5JaZz2P4D8a7r0BsoCB9/d0jVhHijSae8dfC7u4Xp5SS6Hfq7z2eMVBNyXtgoh0vV
	 LjlKMKR5ao4XRLLRzScWi8pfKzS1eei2e8JCpap8GfSZspAjoh9ErUFdbziHFcb1WALJR
	 vtu20KUCDTuDEiYKFPcrmOzO9B0YFOOSrpxg/advV+qyc033vv10y3kf+7ktiLAZWDZIg
	 Eg8KDkHc+apXriYwmBYxC+FWMj2nywclbHwwAf1v8YyAWN/jd+6VjuwkWTd30Li5LOoSh
	 xPosrz4V/Yn0QyzkFeUC6M2lA9ugerCY8YBqQ49y55LvmnK07f06LQ7QcKvIgnX8ljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=VJhQYk5q;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC56606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=VJhQYk5q
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so19329765e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798167326; x=1798772126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtPzbVpOqjl+nBvS/+LDWgPNFEjnyuctb1a9szLRF3A=;
        b=VJhQYk5qT84R7eCOI5yRy1ueB5Lt0PYcIOFG8qRyV1wb9bI+V/1GZxVRpPmR0Uoib5
         xzoyZDhNcwfOTgg27npVbJ1CHMK9iwi7g3iepJqDnnK/wXZOYt6IAN069lGELiPhORuc
         4lCbhdm5o7rNOEKVKLwI9GUalO8uhqmZPW15OgtVRR365WGUYPXHi86eM+5k+dvfGMxo
         Bgu+APlZsXyMkmFEXthslK0phl3oT2hZlaX80vrash440ZwzB81rJ6v4pJ2ITnSD32V3
         0A9vw2uqxzQoyG042JWRjzR1SgnfTICnB2wKYs17y4Di7w/TfN2fBN+Pes9C0twZh4x4
         vLlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167326; x=1798772126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtPzbVpOqjl+nBvS/+LDWgPNFEjnyuctb1a9szLRF3A=;
        b=APeWKAzCMYQKoOk95pOZXvbXTUSa6Qgs44QAhd2i22OepXkGrJQTVw3JQoDx6W7RMJ
         WyqUZAz04x3Qq0RsZw1MeTqDTgv302p4B0rRZKXssoaoBw8vjd9XQLK3tyjLt9poBYcD
         hiNF5AQ8vgW5+6uTEN749vuA/1Rj7dH8J0sOfOYM9m4l2aPqOA64MHBXflmgC4LKWnBJ
         bXvCM+veayo4SfrlAsbAdHR9t6vs1I+YiMwnykQHEb8EV6fvpO21AEjLZOpcSkXl5vWN
         NGBgkIgxoPuOIP9vrr4eKA5hBxMngXRlXaUh6mYGiptywtBXevw8gev98ewVViw2Dd3K
         1KJQ==
X-Forwarded-Encrypted: i=1; AL+hErHYEVbekfU6jwfGP4QZIag0uOXVRRaCvOK0Kkf4i096jcFNW/0mWItMDBYLLzig4bLpb697H6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ4udGYb9A+JX1YUQWVAXLuA6LYG4ZL9Fp3Ow4ekjDU7f2fVLl
	MEgDMsPco/50aYnypOO/x1tuC/Kp1pf8S1WkrsAW32uTL0S4rQ2bjMtNW53ki71ewV4=
X-Gm-Gg: AZFdTZdkbWyJHtCxa10nl8s3Hir+WIsLNil2iQE5h6tDw2lZaOq6nXWA64ZloJc+i15
	vPtv2GbqvMztu9VyfV4dDCaKuJhdAIw1bEamEaftrLurP5g110a5CAfCTFwvDd1DENs9Kq3VIqs
	vjDYPAdQhCwRfV+V0E5MOoA5kQnI1CKocQzJBBnSiYUOiQTdL2hYnMjD8y/XICTflQzAoWuDdDO
	25CnCd80sHf2XpjbgpCkn4Un/2q8tE0yphVlT3CxI7jiN5CcGW7Jcs9r/jNL36uxIq4xbYYLL1W
	GhJdrJOXlWZ9PEhbl11E1KVN0eKBgd/hVXR0w7GjHVagitiZCmJ1U4EcBiCLcVSnSWBCANmEMx3
	ZxavGwNxnJ0rgZ51TVKZu47I0H10oGQGxCsxjDv+SORmn79seGCev6cL5DToOaMaQvLlD//wFZU
	yDPGCpCVXyWSyyfY0RVwD0ZsUrdiWVhWrof1b7QHG89y6zapfDjDHNZDrDlojGJplQl7kfG+6a/
	kRP69GevcC6vLScdYb/WqC4yDffSQ975hql7XEGXIgytoeYnZiuc9ruzPjOoBkuXv1+72aRi6w7
	RrH1R+amUbw5fd7XmZSO2zCZACVdY5kuL8JkRV/WstNQZ24f9WgEoSH7pGKZssF8AwEUzLHSPM/
	ieZxz9dfTWxgpr754IdXZkzl1AwxOhoHr
X-Received: by 2002:a05:600c:4e45:b0:4bd:c9a2:a608 with SMTP id 5b1f17b1804b1-4bdcf8e4b2dmr180415905e9.32.1798167325971;
        Thu, 24 Dec 2026 18:55:25 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm104206125ad.12.2026.12.24.18.55.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 18:55:25 -0800 (PST)
Message-ID: <76db71cb-f07c-4393-b075-164f642f4c73@clyso.com>
Date: Fri, 25 Dec 2026 03:54:12 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ceph: do not clobber writeback error in ceph_fsync()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <1798096834.6B2CC7BE.002.4jw0dC023Dz3jxb@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798096834.6B2CC7BE.002.4jw0dC023Dz3jxb@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

On 12/24/26 8:20 AM, Daolong Zhang wrote:
> In ceph_fsync(), file_write_and_wait_range() writes back dirty pages,
> records its return value in 'ret', and advances file->f_wb_err (consuming
> any writeback error such as -ENOSPC or -EIO).
> 
> However, for non-datasync fsync(), ceph_fsync() immediately overwrites
> 'ret' with the return value of ceph_wait_on_async_create(inode). When
> ceph_wait_on_async_create() returns 0 (the common case), the writeback
> error returned by file_write_and_wait_range() is lost, and the final
> file_check_and_advance_wb_err() call also returns 0 because the error
> was already consumed, causing fsync() to silently return 0 (success)
> despite data writeback failure.
> 
> Store the return value of ceph_wait_on_async_create() in 'err' and only
> assign it to 'ret' if 'ret' is not already an error.
> 
> Fixes: 891f3f5a6a06 ("ceph: add infrastructure for waiting for async create to complete")
> Cc: stable@vger.kernel.org
> Link: https://tracker.ceph.com/issues/80704
> Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
> ---
>   fs/ceph/caps.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
> index 83d98c6d27d5..9eebc8bc0162 100644
> --- a/fs/ceph/caps.c
> +++ b/fs/ceph/caps.c
> @@ -2705,9 +2705,12 @@ int ceph_fsync(struct file *file, loff_t start, loff_t end, int datasync)
>   	if (datasync)
>   		goto out;
>   
> -	ret = ceph_wait_on_async_create(inode);
> -	if (ret)
> +	err = ceph_wait_on_async_create(inode);
> +	if (err) {
> +		if (!ret)
> +			ret = err;
>   		goto out;
> +	}
>   

Thanks for the patch.

This hunk is right.  I tested it on the testing branch with the data
pool over its quota: without the patch fsync() returns 0, with it
-ENOSPC.  It also fixes fsync() of a directory after a failed async
unlink (tested with an injected -EIO reply and async unlink forced on).

But the same function can still lose the error a bit further down:

	if (err < 0)
		ret = err;

If a signal interrupts the wait for the cap flush, -ERESTARTSYS replaces
the writeback error in 'ret'.  That error is already consumed from
f_wb_err, so the restarted fsync() returns 0.

I reproduced this with your patch applied: write(), exceed the quota,
SIGSTOP the MDS, fchmod(), fsync(), then interrupt it with a signal
(SA_RESTART handler, or just SIGSTOP/SIGCONT) and resume the MDS.

This on top of your patch fixes it, fsync() then returns -ENOSPC:

-	if (err < 0)
+	if (err < 0 && !ret)
  		ret = err;

It is an older bug, from f4b97866223b ("ceph: track and report error of
async metadata operation").  Could you fix it too, in a v2 or as a
second patch with its own Fixes: tag?


Thanks,
Xiubo



>   	dirty = try_flush_caps(inode, &flush_tid);
>   	doutc(cl, "dirty caps are %s\n", ceph_cap_string(dirty));

