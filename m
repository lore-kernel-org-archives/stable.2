Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778330;
	b=XGsJdClPQSrSaTMGzh52a3C4jbr4FrA229moL3IyCuPI8g7aDzB3CKJAOcSQQVbHfeZK
	 6+RSNa7WzOlVjBkx4NFA6iGm0hz+Ll+2P20TE1Jpbljw8gMHIvDT/J8HyRClunXCP6n9y
	 deyoVEYtkvldHEgNUrfNcMPOOz6H1KbwZLT03NJt/IyT8gIs9YcJcm5OEbm4uJVRWt9Zr
	 FHlcr5+3IAgyefGdLrME4/j3gyPPQiVFpYsV29nWa/T5/6yjTB+7Sv4PZFDeVpoAC0xJC
	 4Q7GVx2W5TNj6HuNoNXhyVaietkGPVw0HeFC0yxqN8wGMfH3FEKUnwADwKqcA05m9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KvJ7V4bGMo6qRMmJcQHD64p0QRUIcbaqeJvp62GMg5E=;
	b=QvWaJDHmicfo0aLW0YwU3t6BvEziF7lYjzC+G1ScXX/q6SnZeOJ1Lg0tymT8WKYlEoF9
	 fxLzpmMY7gVs0qgY0QrUZKOCT1ESLCBIYo8YzRqngpvOKUujhilRLg2+8h9DzjkSU1cB+
	 9/u8hmQgeUR2l6RmHKvRd12o3vwNBALPf+l1qm5MNEV/5JHrshDpCM6S7ThrTnU++kOqg
	 8ymPFh9VtghgioAQXijV4ZwYV0I4YaKUtj7DDQwEIIZStFcuyvd7FDZoRnslKvP9jtv27
	 U5KSFIY2lZ8hTYNgPIxxNXeb4HdR3D8RHzGQVao7eKnZUCAshiwwfK4uA8CSYhM++Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fK2cZn4b;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB71E606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 01:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB71E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fK2cZn4b
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso669762c88.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 17:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778329; x=1797383129; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KvJ7V4bGMo6qRMmJcQHD64p0QRUIcbaqeJvp62GMg5E=;
        b=fK2cZn4bJ3rZpUM4886KisWsDPB37gidkYGPoHNxgt4dwihM+xd1QVL9LJsfY0wQQh
         k1Fz3IV/RbzxBapQrX9c19XJrXT3EjFHhMnzK6xSQC47PN63b27/ap11zHsvjHOtL9qk
         qdiMWp5yPu7ubkvVQqkkW1k+BI3z2maK+mx3sdYOBEzfFnT/2km3Et6UI9rcNptuNBd7
         Cik6UBtfkIktERma3ZPL6UqtCbzLUeB1MhZD+Ugi1a2//KWzmbWQaa3g6T9Nt+DRRd+1
         /BHJ17tEk3Du/Cinvjcb9m7sT9GaDLiOzan1mqO8LI83RCuLLW6H52J/lEnizfEzrKb1
         LGhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778329; x=1797383129;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvJ7V4bGMo6qRMmJcQHD64p0QRUIcbaqeJvp62GMg5E=;
        b=di5MWGeu8+n9dBTiUnQLeeyJAKD+G5kXYlWPjmN3hxhIdOfJ9Rz+wPMlNVvpQ1pDaB
         pAsrJzr2fQn561syyuLoYcbzimQPijStf8udPuvFen8Ngphg7siSJ/MnhOJzH6No8WbL
         11izKIaAs21X0yB8lhdrwYWS7zkVOTNVpWUOOluCEjeRhU7Q5dZAEEpZregwjp/ue95v
         6qCfGz13k9OtrYMOL23BFSfqEkGTxnInwUnuxEJ12raY6iF3vV+6GxztuD04QSI9OInU
         k8PRXA2KD5X9TvMSG++U6LE8a6RQtBwo6awjEhzTkuCocZaQreLdZ7uZYYcwjV3TaqHN
         WXuw==
X-Forwarded-Encrypted: i=1; AL+hErFS4tm6Ybb/1eXv9N59WwYs+EkbJ7rCQ1YaWkrLIMhwIfoWewGu49C99d2DzE0ub5It5sgTQco=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hmh5T64qN6IpVdBUra92AP9AVxNrjJh+BrCqv5NLmaRKkxHyJ
	/I1SdMRqHWT4ZSSvwFQV6riBcnD0tB/ClFkxV9BCq/Q2EpmPXe0UYHkc
X-Gm-Gg: AZFdTZcQoUk4Rb23CEK3ZtttgM42mFpKDy93bpkxkpC8LZwKflIq+esAk8YtTCapK+g
	otR7DPGnSmnBfrABVNSc5Q2semn2Q8J7pTz7Tb0eWJo7FD4aq8oZeeLO7U44jTjStPXnpiJOYI1
	dM5jaZ3idSlIHkLE0DvfNj7WLOiwGBFR4RpM+GiUJ3NYyfyIATNiM8jv0ZDX/1jIMzlgSRBvbCV
	/77ju6tmyh+3Juny+q1veanklBeLiDw1egPDoPwpigvNx70rbOlPIIiW3WTq8itA4wJPozxDFrV
	NcADbv9XH9NhFbJa0yoVPLoPOaTTpitPmCCfFwo63ZbRaLPntq/IwR79hSw+qZZ3nbI3YBoeUPu
	zDnMkekOhpSb02FqltxjmM9TLHERSZadhBuoK3+2MCTHQ8khM58UuNRWK40pmyqS865xbaqSOLP
	HncTDhb1IuBFgakMXogEbOWnZSlYNMWPOhajKCM8sVXzqMvm0Qi3Rt8lQd9Md6Rg7t1x8fD0bDf
	HTYFHJWxiQNXgdVNncMapTGwc1CiBrAjKwpmApyT28n4Ny0kzzFWcOYOLsm2xJ3Y5x5Rz/3cJr3
	na8ijOO8LOdZQNKlgiwy+XcvcDUM8giBNHwOgl8ZjQvtp27sYK75tdI=
X-Received: by 2002:a05:7022:b192:10b0:1b5:d483:8351 with SMTP id a92af1059eb24-1b5fe889bd1mr794285c88.14.1796778328779;
        Tue, 08 Dec 2026 17:05:28 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm2011960eec.7.2026.12.08.17.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:05:28 -0800 (PST)
Date: Wed, 9 Dec 2026 10:05:23 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: write new sizes before freeing clusters when
 shrinking
Message-ID: <axipU7FYbDpel8r0@hyunchul-PC02>
References: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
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
In-Reply-To: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>

On Tue, Dec 08, 2026 at 12:55:20PM +0100, Ernest Borowski via B4 Relay wrote:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_non_resident_attr_shrink() first frees the clusters past the new
> size and writes the smaller allocated size to the attribute record.
> After that, it allocates a new search context and looks up the attribute
> record to write the data and initialized sizes. If that allocation or
> lookup fails, the record is left with the old data size larger than the
> new allocated size. After a remount, the inode is rejected as corrupt
> with -EIO, and ntfsck reports the corruption. A truncate reaches this
> path through ntfs_setattr_size(), and a failed buffered write through
> ntfs_write_rollback().
> 
> Write the new data and initialized sizes to the attribute record before
> freeing the clusters, and only lower them. The rollback of a failed write
> can pass a size larger than the data size to keep the clusters allocated
> before the write, so these sizes must not be raised. If freeing the
> clusters fails afterwards, the attribute is left with more clusters than
> its data size needs, which is valid.
> 
> Truncate the page cache past the new size after updating the sizes in
> the attribute record and before freeing the clusters. Because a shrink
> can now fail after the data size is updated, make ntfs_setattr_size()
> and ntfs_attr_truncate_i_locked() set the inode size on error to the
> data size in the record, as ntfs_write_rollback() already does. If
> looking up the attribute again before making it resident fails, log the
> error and leave the attribute non-resident.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
-- 
Thanks,
Hyunchul
