Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672054;
	b=HsOqwLnllpBaDB17u5r6GSCZSx/B90YTbbz+OzSjiTkQrlzJCzLYP77/0opQ8kyGSWk7
	 TQb8VnSwMH5msSbwvCniEbIV91Uot3I8t3JkvFUfWCnd1AhJXca77CyIpvJtQfFs1qdyd
	 Oooor4J+R/8LK17jWSRjm8iUg8H/6CWERmGRt00d9riiaqNlFyF6WdGs8oWy0q7Dhem/S
	 3nFMazDnXGLbuDKNVRTEAfo8wyXJDRtXC2B/NQuzCqS/UPmoIrzCg219+QTOE0oUc9Lfn
	 b2VQFrvIpyolySvPaYbGy70NKr0cdRJg7xrZQhTRKvL0yr6rYiDG/MKw3MnkKE+KZxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hiDbRlF5PSV6nqzs5towFGTqEcbfzcKGGc4Kw8X+MVI=;
	b=agerU15Qs+RWq899KdLDfS+tb4zt/H6v3fa8O97qivNa3rAFemAIzcV9RcAkWlGw9ai2
	 isWfpzfHMjEbHUUM7PKI6xwVHPCQeLVN3vAvHG02f4i9o6IYaXAYGg4sEomUBkerm4kQm
	 0gs49TWLmwEOBtavmGK8xRhGwCplAO7vmyMF9OY52D6z4ZAv37OsszMqQa9B/iN940E/r
	 oa5cchELXBFoWWgfrHd8uCGFQZ4mK61U6T0MIa+5UgWtG8RorUblbcN8x2qApjQ8YMKGz
	 EZfYOeITe/gP5/XUonuR+bYL48wag4Zm9PAOPH9ryir6yfUZX45KjZE+adijDMgjADg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oKLIsDPC;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49D9606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49D9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oKLIsDPC
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so13240065e9.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797672052; x=1798276852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiDbRlF5PSV6nqzs5towFGTqEcbfzcKGGc4Kw8X+MVI=;
        b=oKLIsDPCUzaRIOsPet4X12RElJaTdhxX5+3yu2MGfa2wSOAc4yxHSXRV9a/XoiDJ8i
         T1FSidNnuiZU8LFSH9ghCY3ev58Xcq8NRTiPidlj5MVVQMAn3mfMNbHu1BIZvWlLqcZ8
         hvup1lLyQ9r74+zfvgDT88JCpZrI+enyDzKubxL6xaw2AI335UpGhRIRBIzUcoYXs8Bf
         5PoE9/Y6VozHQ4EgZEGz6dODhJY/qAuG9t5pV4j80XWVzHvPMqQAHJjyuFIYoxbXqwlC
         LJ20A1Vv/n/WhU01lZ760vDtg+i3n3WjZtIPUR6yAP52WnsWvdrLGV9HtqRbMobh6bun
         KCmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672052; x=1798276852;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hiDbRlF5PSV6nqzs5towFGTqEcbfzcKGGc4Kw8X+MVI=;
        b=iWmskkow25rAjb+UuyAIlqiujhJt63XM1MIBYW1HAJfSvlrdqZBK42CggJuKSw/qRd
         L9l8Ysk9ufigA6XCrGY1/kl9fQ76TrYSEJGCgMSdGjdEEnN2H8TByOSYlxOPA1GOrlX3
         pZCjeip2MNPfVChASx7lt/ZLV/dYYq7ildLGXppbT4cl9NwExufj9Q62qW6wRWl+L+CR
         XkzAtePkrLt16xoAxErJ7+XPccE/dUFtpZKaE0tHOrf1E/++UCUs0bgT/et9JHeTHHjF
         gaNKuzrnt3ljSDUQpN308aK3usdQ/JxMHhwh+Pvm+TBw500lhZrnVtYNuksnow0qDHdz
         e17A==
X-Gm-Message-State: AB4q+uHEIkzX++knzPMYMOdXrae8xzGmAS1CoW8r2qEqXtuZnuVIdKeI
	scrEIHSeS3aJZH89Q1j9CbyHdGEMAAaiPzKjA6DoHQ2g0YwT3z27xor8/J0LvJHN/gk=
X-Gm-Gg: AZFdTZcFHn7cOCPu3hBvAAdBh/Voa+/tnbxBP4I/O7dXCkkdMeONaFwoXtEza47QbiO
	2NkToy+m7BFuGZ2L1bDxxgaSZ//PF6SA6MBhs3uA4AR9TfbM9HsoX4RymALLHdQMEVnlTk3gGDy
	lBUl2e0bY/NjIjTrX0ZuWp3D4zpORsWpdaxHAahnmUnOfg+PRduy49Ke/cQxc62IEO8jlnKSk8M
	repREQnDzDq2l5rF6q1QPAYSUf2yt03H6JN+jgcSFmHk+a4vHqX0vY7FTWHaq4rguc3d3jZoJuG
	Ss7xN9uaQavU5O9OKNlmuZHWBm0YVDdSC83FxY8/lpB/VLXi4KNcjaITp/Ko7yF9et/gjsaVzOy
	jQcRSFaks2tJin2A8m3nFDyiE4YDLyyNj4l5R/K+KsDXW9jUMcOoxXV8Hf30/gFF7D7RmHy/MbB
	kCfmaqqleScwuwLC1wzmp/zjzC76ggdzYQLjKjntLyDaoTe3iDy+If+Yya6oRfd9sY4oKGa9IT3
	Z8XtlMR2Ehnfx1PzC49wDGYdHRx4QC0jRgn8zjf3E3WR/zXOo7V1gbGWltp/JPYVmrnW9rqOvMp
	LNT8EzquISn6R0YDE0h0Xmpaf8Ar8PHhfDvLO5eRGzjkMO+DHnwrhbnMfjc4hN4eojZfM5KLd6U
	HTcR30DFhnx4cSQy0eP8vJMp70JDexJ2V117kimCZC6yn82FSY9iificeF/SRja1pGp5un+uOog
	4WCReh080=
X-Received: by 2002:a05:600c:46ca:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdade629femr56984395e9.14.1797672051766;
        Sat, 19 Dec 2026 01:20:51 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f456sm7977775ad.49.2026.12.19.01.20.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:20:49 -0800 (PST)
Message-ID: <574535ad-27db-4c25-8b5e-dc5bdfbe75b7@clyso.com>
Date: Sat, 19 Dec 2026 10:20:46 +0100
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
Subject: Re: [PATCH v5 07/51] ceph: don't take over an existing inode for an
 async create
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
 <20261218122526.3429257-8-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218122526.3429257-8-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi  Max,


On Fri, Dec 18, 2026 at 01:24:41PM +0100, Max Kellermann wrote:
 > @@ -929,7 +929,14 @@ int ceph_atomic_open(struct inode *dir, struct 
dentry *dentry,
 >  				new_inode = NULL;
 >  				goto out_req;
 >  			}
 > -			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
 > +			/* the number is in use? */
 > +			if (WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW))) {

The number comes from the MDS, so an MDS can trigger this WARN on
purpose, and with panic_on_warn that brings the client down.  I handed
an async create the number of a cached file with a test hook: the
create fails with EIO and the old file is left alone, but the WARNING
fires.  A pr_warn_ratelimited_client() naming the number would fit
better, as for the other bad delegations in ceph_parse_deleg_inos():

	/* the number is in use? */
	if (!(inode_state_read_once(new_inode) & I_NEW)) {
		pr_warn_ratelimited_client(cl,
			"delegated inode 0x%llx is in use\n",
			req->r_deleg_ino);
		iput(new_inode);
		...

The rest of the patch works as described.  On the base, the same test
takes the cached inode over: reading the old file returns the data
written to the new one.

Thanks
Xiubo
