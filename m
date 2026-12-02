Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234762;
	b=TOyOTINkHof+4ViIHjkHad4ogbQFuEcx6HEqGvHA4Gbw5VIsLjbH8DG4j6B68IUxBZKE
	 ybvqNBWMPVpXLDnZuVqgPKqurRm8DDkEzOL3MKNRZrAbXpjxrTw9o9SKv5RwHMpd2w229
	 zu4yyj+/wLi/h47Z6kRXL+2D0oF7vwCtUaYNYbOYvwMH0tQaW49MGm/jX0Og3AMVE0Pz4
	 KAeA9Jv+Rfh0R7M/SIB6VzhDtsQfTnHsK6wckgLJaoW25YMQoi/+sxTlTYki6Rk8UJr2s
	 VvMmYwhFcMHraPfVZ/cNoHieR02njDXkSzgGq1s/qre3GqDVD3oJVdCy+f62rnMzDwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=omCcCle7DBgShFU7FoeUsMknd4p/1taA9Zh4o7zqEjo=;
	b=uXqEpRWXFF8P61gGu25A0qSzXZWxaxAJHl0NU6tMBuiqxTj+6PBTFLXscM5PnQTeu3Tb
	 fyR8S13UjD0nWe5F2lX0brcFmBl8CDiH2eIqnLVwBUDrLGXXDGC9qnpvy4QK4RDEP3cOW
	 DrqTo/y6T4nGrmOT5kEpu1vJlOIG2ys258hqWMGIwN4Fzd7xotoTMmnFYjPE9gWPgsEWd
	 24/eilPXRsVf51KEbTtlf50YzU1ZkkjBzDLNf0K/gyOq2ITWdnwfg8eC0wENWM0hreWeB
	 GJe6c6tcvc6QapDwbctOK789S7FCWj29YMJSPKAy2dewmfAmzy6X10nxhCqKVhmw5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJOZcwLq;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B793B606A693
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 18:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B793B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJOZcwLq
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so11668871f8f.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 10:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234759; x=1796839559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=omCcCle7DBgShFU7FoeUsMknd4p/1taA9Zh4o7zqEjo=;
        b=EJOZcwLq4L49tQnr8uISqqnzvWfiUL9UEWxLtsGG8bNGqegnL59wkIUOIkYZ0w1Nfd
         bth5/mQcT8RtqMMBcUu4IZL5uKkkrRm+UvXF2djmLEs0eKRbsuw3hyNWaauFZdl+YRFk
         tqArxaM2Ifk05kvNfoxuYJUezAijMH9N5kxHwlEcZCww/gAzLvUt0zZrIWFb4y1dmyek
         0R2Mva63VGtiSOwWUH1/4vII1bU3gYDJriF8589vJ7l0iGTYDK5FmEkctMqRALXEDxzV
         2jH7jYKF3JK0fh5nvKnd0gt0TK8uALtHeUGSLk9huIaSnU6daageCFbjfG45l5E9l0pK
         XqIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234759; x=1796839559;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omCcCle7DBgShFU7FoeUsMknd4p/1taA9Zh4o7zqEjo=;
        b=dsZJWgFbuqYTz65OdiVfuvlAHSS1QT2I2o2VxFZ9MqlBRXCte89wyzwEpndVbE+Rxu
         Tfk/w2BA2ukSaWjo0xjhBBdvBcqeUgJjslLtiTGH3T2O2MJ+UVBdWxtm7ocQ4MkrtTFK
         se/tWe3wHGbvBWHQHPTFk8jvjqwlB5dVfd73wuNqQNlAaEariVnqoCgVZNCb6YgxopwQ
         QGUrZzP4D5ct2O1bpCiMLgYuNPDD2p5undKiPF0TSHzeJPFvWhIKiYXPIiye1EEppLdw
         OUSx3rWVdcyLiywitLMieYW2Mf4KSfvn4l4H55Hd4G3p/FpuHK96yNfC7BIy6TvcDmhU
         tyxg==
X-Forwarded-Encrypted: i=1; AL+hErGk7soWD7YnsjtBhHl0ZJlaHkX6gq98RlE8ij6ZDZ99eIRpuIofx14NUs1dsQwHMHvlORbZOjA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+llBPn5tJr+0cGNKpBXAxu0vZkYJ9RhMCyFbBoRZvkrDyfr6nw
	HkJFmx5Nm3whuDPni7d+uNz2RV6dJZwjnoad1AJVlnvrxdQ0wiNfEWs=
X-Gm-Gg: AZFdTZcT4jIUFd0VGpEMDRnOsGEXGcPGQmee8I1DFkwaCow/5vz6iDkSLZEH1EIgeQs
	tMI0OXE4y0C+1z6cvc08NjyAku3UPZOkYQ6aob2GuxS8bIn4Carp6/rfs7QkwoUdboD55aFwKWx
	gzXAsmEAqa1k6aW3++JjxYEVH2COUV6Ra+5ATaoKR1bQBZtXPlhPha+R2yRjOefcTfite7tSNQN
	iWQXiAMXPEVniJnrnor9RLI8WadMrnhxM0xRfH61NMXOu0QNi5Yz4zAbkaT9Sl367b7rSf6v3c0
	9lbVXTDtwKw7zkLvlmYqsfYTbgfj9bzCLA64Cu2UqX7ya/eiHyNSfbDaZpwcyKTvN7fJwDZps5l
	Q41Ja8O07/01pHeJJn5FbZQnfxRDyszYG4D+dNZdgFIJ83GqF2x3E3HAVtx5s+9XQggy+OAGR2N
	2Ax0cYXAWh9207KZmxKS7XlNk94hTnKyJh6T/6sadEjD0hC2ylmvQeEnero19FOgf/agtL11jvZ
	hBCjObPdXD+zriHtiQGaqKlVzDz5u3z6qMx29j8UvUwikaEDVN9ntsSeb51VcySL4Bit28G4Rqs
	vWLbhJmQGMm58gJomCWjsfUCUsUdXPpv75T9HMDQ9HshRcAiLA==
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr86932982f8f.6.1796234759013;
        Wed, 02 Dec 2026 10:05:59 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm79087460f8f.48.2026.12.02.10.05.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:05:58 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: Richard Weinberger <richard@nod.at>
Cc: David Woodhouse <dwmw2@infradead.org>,
	Haris Iqbal <haris.iqbal@linux.dev>,
	KaiGai Kohei <kaigai@ak.jp.nec.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v4] jffs2: free xattr refs before deleting inode cache in jffs2_do_clear_inode
Date: Wed,  2 Dec 2026 18:05:49 +0000
Message-ID: <20261202180549.4103211-1-tristan@talencesecurity.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202142230.2786265-1-tristmd@gmail.com>
References: <20261202142230.2786265-1-tristmd@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Richard,

Your helper function is a nicer approach.

I went through the same analysis after sashiko flagged v4 and reached
the same conclusion: jffs2_xattr_free_inode() frees the slab objects
immediately without obsoleting the raw_node_refs, so using it at
runtime (outside put_super) leaves stale pointers for GC to follow.
Skipping the deletion and letting jffs2_free_ino_caches() clean up at
unmount is the right fix.

Reviewed-by: Tristan Madani <tristan@talencesecurity.com>
