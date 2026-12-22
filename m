Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935950;
	b=X3vdsaHBswcOs6/SD3y943wY5+SxZPFnJ5TDoBUjSLZ1SnBB48IXhjOae7a6CfbrSQ+W
	 cWcXS2ImCdnDEtPmf9QSCFRxly6TapcHE9WCoFcEjbEBK30tkquHNkIIQKZ3HVfK+jDJu
	 uApSPdvmN8WWePN8/JhMw1pJwY0rg1oC1lpTffljiAGlDJv2fVTrYdRxildt3+OSeGQVs
	 3bkHdPO0yQgS0dzYI2fhXpvPziJ9Od5qZ8E0IUOqClpGumMuioeXBak+cDLAq6LhrwYds
	 mZ8mSK56WUVZeROqoxUY+gQWkSn35hiI4D7ccV8u6tM7qaRCjjdfXme660s3rPc7j2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NiuA0mCqt27DBBQyZqar3h0KrIXLT5YLio5aWbCDFrE=;
	b=cwsWlmCOJuUlXOYCPi61antjPiszuTNAMi2ob/QDxHDTOCkH/KNmePexWCI55vQJvGis
	 fG34tmX6go6SnbRrmd8ianDcKiY3lmB/GTIiC4wff2T6F+hDjdiArd2H2pDLJPsxlb8ag
	 J3cKlhZtXR+74ZVkMC943kjQlV3b1MVjKjVTWWFY3UmsPPaEqrPi5zecIbUUnNpJHgFcD
	 1sObDbhkHep5anRdGS34PxCHwG2VZjsJu5sctbjQL+rAS9rgH7Ok1gfHVE84AJ+xNA7HH
	 nSx6HVjxa1lDCMrbwj3vbqIL3ASz6+hifv/571oX3eeFgtNjAhPHEKEswfqcuTB/sIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mmZU5xJC;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E52606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E52606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mmZU5xJC
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5727325e9.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797935949; x=1798540749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiuA0mCqt27DBBQyZqar3h0KrIXLT5YLio5aWbCDFrE=;
        b=mmZU5xJCMbTjQgLIpe2AbZEXOgnzR5MSLG8t5Yf119/9al3AXyoW7nHRrBA/Irqa4c
         Ilc4bVkAV9Mm6COstqO5h26kuIqZZuG1DxVMjhsQhT0AbUY0oN2TE2zu73NREU6pwnQ1
         5MtWhUoFMsIfLU+WgJ+4BttDbAbzF44GqAOYoxNVNs2UpzRPO3jZTlBdr+EraMWvJmBw
         68MUVNVgusceiBjpglJEsRUymctPShIEajIdwytek+vK5BO6HJq8E/WbGxTsmJlheAZK
         F4bz9xKJ4s/aCoQr+thCc+l1ht7GDrUhnXa/w02kLq2ELx7LbyMnn5eSxNlEi8qpJ03A
         8bXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935949; x=1798540749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NiuA0mCqt27DBBQyZqar3h0KrIXLT5YLio5aWbCDFrE=;
        b=O1I5jB3A3maTptLgOvE/oHS3Ka6cu2rOHm5FOIjdUb62y2ubh4qCU3y556VkCTpZfr
         VIqjJol3v71ctVbxBDQl4DSBD6k+eWlXPtp1E+FluHv4G/ndYTHlhC/FAUHuulaIWnJ8
         bHNO6XN0UCrLkLm6tRibz8fEZ5U01d1hNzM9ZuzsYMePNUVweRmhW5872uh9Dlj803lH
         K8J7K8KFxTYwP0B582zdtFW0SNcrNQq2VB5mmZDHrMg+bOAN8/yTRB5noXdZxpMb3JNA
         9qPJpRFV4OpNEW2X8TkCnhFzbbTp0FpdLojHrnh5IhXUMsqjXiSbr/XAE434qPyKvW2n
         iN5A==
X-Gm-Message-State: AB4q+uFmVZXFoLwbvbZaE6lPFfdIKXdZ6AJ7ucb4EEpJ4kONGVK5VBKB
	1Cm3PcriQ4Ot0L4mOvwJtdPSwyM9/EXD/+s7MiZlibwXSCppFyt15m3gW8PUm/QV0Lg=
X-Gm-Gg: AZFdTZdcacJwGZTOMTeGDA9QJg9EcVcoPf4Tw+smAhAQytsRDrqq8JmMkXQlT7vr/Fm
	DmgRwNP04Z1zqVcKijQ9NQBTdCqBFvJae77J0zCoLR4LvBse3KF4MARUcY2QyGH1eFcB7IIvI9+
	B1BIvdwtx1VqIE+Bo28j91lp0MKg9n87mWXKxOS4WeEyPkRCmHCqFLBBnYRCTvWOeCMSfQe9QpD
	nCnj3sYSGldcrN8oISNJr+FfVT63oeMlLaKx+eGc1VIXjamVn0Ek2T8ageBsXUeckz4YgnO+WSU
	1RhLoN4esFusCgrIYBt6iJM+IX44sOCKv0ut1P8S6SxOs9K39rTSTnLx0N/CflloU6NLnnV2Cki
	iaoSzzq5ct44w9TTT0X81ro8f41H/DrReFWAgzJO1rHw0AdEHW+3Iyb8LCy03OWlQHHPPoZLDzG
	41X4yWAiG9BNVPbCJgEeexXG/ayt4DRL8b2mEeGg1rz/mm1Kr+n0VeI8/TLVWJg2v3wC/CWBqT+
	y0+JqI1RLE39jqdW6qAD+wJox/0tfleqjAqc+WX+BQMxkV0tWuGsqaI0pB4QyIZLc+CIakGL2Qp
	Fcb+HVsO5EUfvIb00v/BjSTTP0/K0hI8aKqXiDP8dlAmRYZn1sbEyg7ZZYr7EsxDL/6PoFPOwxo
	iWELi1U1pI0+N7CPRYmCUsVCMC1U/L7RSQiL3XRzHShO0lL167mlKsQKnRsnejcVmzMf9om1mZ9
	FDynluuzGHJBDk7xh7Pj6l4KHPMgQj
X-Received: by 2002:a05:600c:3485:b0:4bd:c354:3886 with SMTP id 5b1f17b1804b1-4bdcf8e79fcmr27142115e9.34.1797935948900;
        Tue, 22 Dec 2026 02:39:08 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm58691965ad.70.2026.12.22.02.39.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:39:08 -0800 (PST)
Message-ID: <edb17913-b28e-4efa-b456-8f643662ff9a@clyso.com>
Date: Tue, 22 Dec 2026 11:39:04 +0100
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
Subject: Re: [PATCH v6 35/64] ceph: shut an inode down if its dirty auth cap
 can't be exported
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221075220.308494-1-max.kellermann@ionos.com>
 <20261221075220.308494-36-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221075220.308494-36-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Mon, Dec 21, 2026 at 08:51:40AM +0100, Max Kellermann wrote:
 > -	if (target < 0) {
 > -		ceph_remove_cap(mdsc, cap, ci, false);
 > -		goto out_unlock;
 > -	}
 > +	if (target < 0)
 > +		goto lost;
[...]
 > +lost:
 > +	/* nothing can flush its dirty state any more */
 > +	if (__ceph_cap_strands_dirty(ci, cap)) {
 > +		mapping_set_error(inode->i_mapping, -EIO);
 > +		iputs = __ceph_inode_shutdown(inode, &invalidate);

This loses data that the base kernel keeps.  The dirty state is not
always lost here: the client session is still fine, and a later cap from
the MDS becomes the new auth cap, through which the dirty data is
written back.

I tested an EXPORT of a file with dirty data while the file is open for
writing.  Test hooks removed the peer from the EXPORT, or set it to a
rank that doesn't exist, and dropped the IMPORT from the real target:

- Base: ceph_remove_cap() warns, but fstat() shows the right size,
   further write(), fsync() and reopening the file work, and another
   client sees all the data.
- v6: the dirty data is dropped, and fstat(), write(), pread() and
   reopening the file fail with ESTALE, also after it was closed.  The
   other client only sees the old content.

It also happens with an unmodified EXPORT from the MDS.  I raised
max_mds from 3 to 4 and moved the directory of the dirty file to the
new rank, while a test hook made the client miss the new MDS maps.
register_session() then fails with -EINVAL, because the rank is beyond
the client's possible_max_rank:

- v6: the dirty data is lost as above, in 3 of 3 runs.
- Base: if the client gets the new map and then opens a session with
   the new rank, e.g. to create another file in that directory, the
   dirty data is written back and the file stays usable (2 of 2 runs).
   If it doesn't, the client is evicted and blocklisted about a minute
   later, and umount hits the "Busy inodes" BUG in
   generic_shutdown_super() (2 of 2 runs); the data that was dirty at
   the EXPORT still reached the other client.

So the base needs a fix here, but not one that drops the data.  I tried
handling -EINVAL like -ENOMEM: that saves the data if opening the
session works again within the five tries, but not if the map arrives
later than that.

v6 loses the data in the same way when allocating the target session
fails for all five tries and the IMPORT arrives about 4 s later; the
base keeps it there, too.  When only the first two tries fail, the
retry works and no data is lost.

Could the dirty state stay on the inode in these cases, without the
WARN_ON, so that a later cap can still flush it?

Thanks
- Xiubo
