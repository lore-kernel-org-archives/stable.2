Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173911;
	b=IU1j5bD/uqYOy4V/tAhdhU83/nlfXYmu96LnP3wm5gna3TKll5v9rNiKuJq4As9bvE/L
	 2f7W0xkmNnKVSd695DtCYW84Rv/VokeNnQbgxaCOgBeBeAbM8X/0bP5lr4EOSaLkm6X6k
	 Sa0HSxAXF0SZLql65YB3BdK4MiEZ1VNmRyykjZ4jgu847KlfCo+A3vpMgVsCg5TIGHaqw
	 2P/5/nLF6GZ22Jaw/J3Fcd6e5PmUdNfKNzGANagi36zKU0d4l9Ir/z6QrrrcYauoynv5/
	 4nF7NGPtHYQDB2TlEnmcGYhpShbjZy52xvwtP1ckrN1xbPmVwoqLbf6lO26iKxcw1pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
	b=JLT5Aluf9oz+Pirxd4MnAiRTeYw6cLh7kmkywdNPVgu7oWgm2Ee0QkV4b7aGcmqo2rFL
	 +JJbT1qXuAj/qtJJOAG4NsOOUzs+38RjSGlHyGG+gZY8aBs2OhFylZrq27RgNkYtqUgld
	 Sq7gAY/z7Wqc7B9Kc5YR2vQ6P+0wKVRVvOh2C39xE3sCt7N/wpbFX1WQCIhCDiDQn3b6A
	 noFmQDh5yYOrMat3TG2I7yeBAod5udoYfuv1IGOAL3VV2tTNNufblibr2OXq8SiLow/jc
	 kDwEeYH9N44m1Wsb8AjGWW2widQLq+rToY7KN26LYxbiateW2e5iiptbGmOdOHzy5ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdfWTeIi;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B67606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B67606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdfWTeIi
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-70bf1671c21so1375373eaf.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173910; x=1797778710; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
        b=BdfWTeIi0u6puxnD/7aDUf45Pf8znU412yxmknXihgLk7vB355/8Iu1sQ1IUgBSoSz
         RJ+jMbTD6y8H5r8YXzEeo6IHwyrIEuxPmLC13FHujHOTFbjz28T6CXKJfBQLx03aGEwc
         tz/0EAzwwPL1A5p+sp3q6xu/ilK0eJXn7quOON32a8iGzqYGcUxml6ZXyNGz9cteKoXe
         ypRRyn+sAxqTzRNW0RIG7AayVZzM6nhhcnaYjVNA1+r4J1+F6Z7wfswiBZw2af7tRCd2
         O0ZbcBMHBpaJCOi6ZFVaXVd/+RkkaEAbUSOt7fZrovo8K42nV3vf1lgwyFPNtf0FtYp3
         94Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173910; x=1797778710;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
        b=PPkHZ5FPAJULIUE2TnNdZ64S5Cr4biJZLUCPNpoKryDWcIomrFrlWCA39WMzDRmXkJ
         RE+v5jo54bj4SblVc3hK9BeXdc4ALDzIxjT+PEsTHMFqgxUKyVb8EtJtwnKb0QeRkpyK
         YTNpYIGiLIspZZkpHbPXY8/WCAASbyWl1zzbPu0kRqMkzDjGpzo1DyxtuThWm/kY3C3m
         cI2JSsxWfq53SkRei0eE5wHZRIIRXVeazyyk5MTdz98WsLsKJOjj72Q4ujmpvNf+m1i+
         6A5YDYuMOzWxPwAIdCNe1vcjx7eHQkQXpXqlA6pYMWmgz92z7JU3UEvhwCOMp6gGB9Ep
         mWKw==
X-Forwarded-Encrypted: i=1; AL+hErHpIbkyKclxZDB215NvJtGfy/ZNnJS5h5a2R0MML/q2syZTUnLnJwELrDwciIazE4C93X261l4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zn0ZQ7pi//d8CtNS6Jha3RtCHgknUCGiM1AZwVGy0t0wNMiQf
	MGm32aOoNalohTMzTbmXteZ7NXx5BOeQar6ijwtY0Xys8qLfzjD5QPtc
X-Gm-Gg: AZFdTZfqkyzXS0AiTfCtg7oJcODov2lT4AwNHBz9/pE+IRJHJoTCmAzrG0Xi67AjdN6
	veRIn9OctYAddMmPAY3UWwzQzU5+QQWwcjOX1zqgMuS38F82NvbroMkIOgTnAqHMYGFKUvhHGXs
	XoIZfgHCcMD0fzH6v60mDS4+QsWcjy0Trn2oDpqXrNxjEGtNk1s7npFolrv2MJnKQYoykVGMw1M
	QU1lyKezEAzS2ohT4EL0oVnGim1nscSout4gOipO9xE7y9pi+WVssKwyq50RuAUjua4PWdb8zTO
	SAHuninaku+MaOZimD6uR8K1ifNfFwfAgDzDqCZKJhvq+pSEHhvNFapyksICzyhEhL8jR/1wp57
	ohVuZyc5Hc9wPBwJeOQzY3D5MVNDR/wQOybjBsqiivKpF57ZxXFKWanlugrxOyvXQxHpzloKPDV
	30MhRHoK+HeSdBzU+ZAhh9ienZZ4JukdIBIMHXHiy12t4hL87TZiPpI+xfaAsSNqnf5l6EUDeKY
	fmOD4se77dq2GagYUE2G5eiNM29FSpoJvKzpuRQG/hLg0VbyNhlO9BR1bdfIONzkLDjph5CDQ1O
	GVhLFJVlH14s2xMorz5cRoKtuMZkmUXtAasY1XN7wT0WfMNDjca7ZYzcvt1PMbKddf6S1jlfnGD
	/IGx/KE7JuFElB1ACZZh0iapas47oKv4bt507X6fsUHIZTga5l/d6KGE=
X-Received: by 2002:a05:6820:2016:b0:6dd:9701:6305 with SMTP id 006d021491bc7-71c5fc9d404mr3764467eaf.65.1797173910024;
        Sun, 13 Dec 2026 06:58:30 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fda084csm3473216a34.19.2026.12.13.06.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:58:29 -0800 (PST)
Date: Sun, 13 Dec 2026 15:58:18 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero
 copy
Message-ID: <ax6yivwZA0cTIWIc@fedora-laptop>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
 <20261213140538.d235cdb9ec748da8@gmail.com>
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
In-Reply-To: <20261213140538.d235cdb9ec748da8@gmail.com>

On Sun, Dec 13, 2026 at 09:05:38AM -0500, Peter Graham wrote:
> With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
> pages match a registered shmem buffer still returns
> UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
> buffer index and offset in iod->addr with the server's buffer address,
> while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
> The server decodes a bogus buffer index: kublk fails the write with
> -EINVAL when the index is invalid, or if the bogus index hits a
> registered buffer, the server silently writes wrong data from that
> buffer.
> 
> Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
> ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
> writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
> UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
> Documentation/block/ublk.rst.
> 
> Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
> Cc: stable@vger.kernel.org
> Suggested-by: Ming Lei <tom.leiming@gmail.com>
> Assisted-by: Gemini:gemini-4-neon
> Signed-off-by: Peter Graham <petegeeg@gmail.com>
> ---
> v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
> instead of skipping it in ublk_dispatch_req(), note silent wrong-data
> corruption when a bogus index hits a registered buffer, and document in
> Documentation/block/ublk.rst.

Reviewed-by: Ming Lei <tom.leiming@gmail.com>


Thanks,
Ming
