Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874341;
	b=qj5KzZ7z+w0JwRom5yJZDfUzXdKW6Awsrovt3FZc1LcqRFv2BVXTmuozpgNe3QAIc+2B
	 TtCvnSi+NjtdQXbMbervCXbrWmIvUj24rtiqU94EkJ527kKD6Ny56LlnANz8ZI5GUEibH
	 bHG5CTYsZW+KEgAN7WyRk+/L9eray2ca1RnHjmingXJEh91NBrR0hkA64BxGWvPfbBJ9S
	 rXnrQ3qql+hkYPyXl+G7TXoK1NRFFevTBTxjV0yhm/QFcicvtEtJAQndkd+rAOqHu7Ly3
	 aP9SCW1zLYol5i4+kGqHTRUXrTdDdyDGpFhys9ygG0fj6h70GdfWgrI544llAqg8vUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L6gSTjLjjTLYWMXsc8ftC4nMj5qnweCRoHkLuaWj7os=;
	b=nooaJpq7y3wp0MeMIWTLDBVcBhS1HOOUlTO9Iykwy0n5eg34rkFD/vsIbgGfkxp7e3iY
	 MKnvbDjI2luVkDh1LsbNpkG/93mrjq7xStGlsOiIwoy9jfvDrvUL+XnyLyoKLbiByFXgu
	 uCWSou5340mmFi3oQ0HCMn4mBzzsGsccZsocjeGiBbWDsJ+rUMldID3buSXfV5E3RIYVw
	 JydzKXuI3b75u5QNAelMJPkkbpkA5QUT0bwMWUd2sov/CnuYkCYhl4v4wp2cMnfHsVoLn
	 fc+z33lRJdAEbKUN3hWgOSzbPhTAcrKPkrjC4pYyaDLES8xCdd2xQ8EOYERW9cZ4x1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmOeLORD;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20872606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20872606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmOeLORD
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38190551625so2623425eec.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 19:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874340; x=1797479140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L6gSTjLjjTLYWMXsc8ftC4nMj5qnweCRoHkLuaWj7os=;
        b=pmOeLORDM6Z5omjQK5Kh/xOAQio/FyUoH7yZoWJmV7cPSONuXFkK99qKhY2jVE8TiI
         JRSpgxG0lMMG9ycSryNu6HU0IC2RlZ6RliunNJLhR6n4AosjhYYOWTGgQ6aM/ZOZrwt5
         ynrrhRtHkaQvF3LWjigjKvhgE7XbfPf70hi4gu4IpKT3DMZpJSE5KOokPi9G/qfliXN4
         d6YZxfmgAu8B5yH6CPrlNjNM76QZRd789b+v9Pz+/lCMoruxMPbCaTCByKquEvChVJFb
         3uZIZdmJrBbAUSdeeK1eLp5S60DdFeSGM3XOLIWrUY6qJGfVdFDAZs55u5+AoG49y+Dz
         JBzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874340; x=1797479140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L6gSTjLjjTLYWMXsc8ftC4nMj5qnweCRoHkLuaWj7os=;
        b=r/rQI/88EdyIvrm9lBHDL5KttrkuqhmXMgUA8+ktLC2HFERnYBSWT+Xst0tGLOqJ4r
         zxxei6F2akawIE9HNGokcGnIfFxDf8XGrA/2M4yCgxNT0HngkR82S1hNzCj81wzXg84w
         K5of4wthBaqIaZgwDxlJA2itTiPu45dHQG7WHsImt+cSSp8sPBdypCNE4HNW30WP9lnz
         4rprSHTtw0d8y1+mWU4WqaLL4BfxYVADTYbHAYJMgADaaXBnDO0y6JGczghjEXfVLXY0
         hFK+Prr4GuL6UCYxQET4hJBEYCY2urvvDXwzQmtliscBcrsI7C0nK2gEp+uB8avnM1D2
         z8Ng==
X-Forwarded-Encrypted: i=1; AL+hErHBMi5A7fLbhWHl2UAnNI7H6jJL6ZttpQm1k1Kw8JhgYVvQLoEXeF8TjHSndEFwTJ92xS+qiBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpq4JUIUwOFiuK4rp3z3bmt7+pCJXvlsCmIRWcdmUkZVMpHrMj
	g/Lodlp8j5d271eYBekSVX1uQl287n/V7HlWy3/2+wxkDgXDGVvBaVWS
X-Gm-Gg: AZFdTZdKLwm1HmRZAMAUOQSoyKNRivDe7XQGkeoGsxiBcXf11UOdUCyi12cpe9+EpRS
	UeypGSdOTpV8jXbqGDk/UVP3w5Qn9WjKWv6AmfeupZhOoxhmJQGGjE0j9KYsl9LPumDB5pUBySc
	WCCsRq7z3GhfT0nBdsrN3I2N2StCm4ODknLi2VQ1BiDBYcn3m6FlO7TM6OJPhW3Jr+e1xs5JEm+
	+O9cQMlwnpg/GvnKHo4F6a6zeMK9UxZchd5E6GI1pGRT28//OCmV4jf3OUkTFLHjKDcF7s5tYgP
	pOjxwy8v/rX367HoiLQPaX4TslAnb8Z1QGNwFSCF6UOpaAY4wWAmb/9nEew2e25cJqL4QoKCh0y
	BCDvd4aPWWiDOeEYQO/ilgrRGb8YDg/qR9dfTpMPIfiZdar0l6VFq3xpqQIr6W07acnKkhErFtm
	kpsRScspBio7o5r5GujZJnBJOpTYq7df0MBQlLJOvDn9Zw/7Mb01M43gXSbp4yAt4O46NRjxALe
	96FBy5t5yqbqOd/cQHGvlVIyu2ffcpzvfpcPY2OtmNSdjz8Lhz9Ja4SkqEYHT67OH2ba4ozOCcL
	c4YF4qB6JhEegncqdhYBO+NlkGgAoQD0B6VWUc0WxTvulnmL+Zy1aqd9rTuQX8MnCgLNEooOzwD
	S
X-Received: by 2002:a05:7300:8803:b0:386:b801:cd06 with SMTP id 5a478bee46e88-389bc604593mr4804480eec.40.1796874340093;
        Wed, 09 Dec 2026 19:45:40 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:cfac:8aa8:fc79:91a3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm14866570eec.12.2026.12.09.19.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:45:39 -0800 (PST)
From: pg.radadia@gmail.com
To: fw@strlen.de
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	pablo@netfilter.org,
	phil@nwl.cc,
	stable@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: xt_physdev: avoid module load deadlock under nft_compat
Date: Thu, 10 Dec 2026 09:15:18 +0530
Message-ID: <20261210034518.19646-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axmKeao2a31oQ4Ic@strlen.de>
References: <20261209164303.36486-1-pg.radadia@gmail.com> <axmKeao2a31oQ4Ic@strlen.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Florian,

> Can you explain why you can't just replace this with
> request_module_nowait() or with a MODULE_SOFTDEP() annotation?

request_module_nowait():

It is __request_module(false, ...) -> modprobe with UMH_WAIT_EXEC, so it
returns once modprobe has been exec'd, not once br_netfilter_init() has
run.  The rule is committed and usable before the module that provides
nf_bridge_info exists, and -m physdev silently takes the "no bridge
info" branch: a non-inverted --physdev-in/--physdev-out rule stops
matching, so bridged packets can be dropped by the default policy.

In the QEMU reproducer (the modprobe shim delays insmod by 1 s to make
the race deterministic):

  t=0.69  request_module("br_netfilter")
  t=0.70  add returned, br_netfilter not loaded
  t=1.20  rename takes RTNL, batch=gone (no hang)
  t=1.70  insmod br_netfilter
  t=4.20  br_netfilter Live

With real modprobe that window is not bounded (module load, and
kmod_concurrent_max throttling).  For a fresh request the return value
only says whether modprobe was started, not whether the module loaded,
so the probe cannot tell whether it worked; and it only removes this
caller's wait, not the commit_mutex/rtnl inversion.

MODULE_SOFTDEP("pre: br_netfilter"):

Softdep only tells modprobe to load br_netfilter before xt_physdev.  It
does not remove the synchronous request from checkentry and it is
ignored by loaders that do not use modprobe.  In the usual iptables-nft
flow it happens to work, because the match is loaded through
NFNL_MSG_COMPAT_GET (no commit_mutex), so br_netfilter is already live
when the rule is inserted and the checkentry request becomes a no-op.
But:

- if xt_physdev is loaded by insmod or finit_module (initramfs, custom
  loader), the softdep is ignored and checkentry still calls
  request_module("br_netfilter") under commit_mutex: same deadlock;
- if the batch itself has to resolve the match, nft_match_select_ops()
  -> xt_request_find_match() calls request_module("ipt_physdev") under
  commit_mutex, and modprobe would honour the softdep and run
  br_netfilter_init() (rtnl) there: same deadlock on another path;
- dropping the probe to avoid the first case makes correctness depend
  on every loader honouring the softdep.  Where it does not, and
  br_netfilter is not otherwise loaded, -m physdev silently stops
  matching bridged packets;
- it loads br_netfilter for every xt_physdev load, re-creating the
  coupling 8e2f311a6849 removed.  A stray "iptables -D FORWARD -m
  physdev" would enable call-iptables again and could drop bridged
  traffic.

The patch instead keeps the ordering guarantee: -EAGAIN makes nfnetlink
drop commit_mutex, load the module and replay the batch, so the rule is
committed only once br_netfilter is Live.  The callback in
struct xt_mtchk_param is there because xt_physdev can be built without
nf_tables (xt_physdev=y with nf_tables=m has to link); legacy
ip_tables/ip6_tables/ebtables keep the plain request_module().

Thanks,
Pragnesh
