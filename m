Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622837;
	b=jz9gMHZZCgEfd8mpSFmSaqMK85IHr79AXAuHMX3ZGZTFyr+4LNDrQpOUrhQtDyRqBSCX
	 Qx1fki0B4IkUTwGnHl9Loit+u9Yw4pHby+hcYf8KWquP01pu03atie77mPOXJWU3pX/9o
	 XBdwlEa2WEO+TtTPiGFYDH7Gqr05ybKuhvt/2aFlWB8PkdmN/1e6mRL4w37S1m6vWzJqT
	 bbzHIUN+DNx9pQXE4RLjZeuKDUaY8hMBZKFr22GAQ29rGh58CbIs16GXIURSiTOO9rI1m
	 y7VPXTIJjQHbN7PtoTuQOo5aaA7s9x8wpqZiztKMpk9O/WbLdC/xqOCZGTVM7hqb54Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622837;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
	b=QeJtvJJ+HTWlR5P95osRpyOt63+BeX/zWFkPL+HKLrcO8mVVJ2/ZsHWUZkwJGFsXIQQS
	 2gznNH61qHJ18GhDGGAVcPhUXDXk3ldZXcwlEo/dGlDmc4JXh9OLE51t/QGSITwS5R/1C
	 WQvh9RVY+sRDtRC2YcaAIXEe+vkE9HRyACS9SwXRLpGULfrXUGFWTkcqrAouuflDe+Q+U
	 WKnnjxzH15UFp4OXioUXG882tsk0FbypoY1EMHoTsmJFUwpGWKpjalrCrbUp36YEgzO0F
	 TloWXlaFuq1k3P6nce+bPAOK6uItGDZhCpy6wROGQt/47rTX3GqAPsacr7ND1xj7TGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UfGicRjG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="P9GKwt/V";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B9C606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B9C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UfGicRjG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P9GKwt/V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797622835;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
	b=UfGicRjG2qCicqyWoj0XPvheG02/D6yuzrsX558Krn47omaH/TqrcWDg9OVl1pkpYBaDP0
	s+Ukzg0TCqt2rq3n0rPWC34lDD0DqNonn+ittkobx0piE1OK4UFbfvz+npnwnVz3c3jJ27
	NVwNPHAf+qshVaLT8VwG7aTHue9fgTM=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-232-F69vz05EOuKZ3o51odRCJA-1; Fri, 18 Dec 2026 19:40:33 +0000
X-MC-Unique: F69vz05EOuKZ3o51odRCJA-1
X-Mimecast-MFC-AGG-ID: F69vz05EOuKZ3o51odRCJA_1797622832
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c55d3b13b11so236506466b.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797622832; x=1798227632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
        b=P9GKwt/VUJpMiGR7ZVfqEeNwXGy3qFobQPHUQebYIpeqzy61fqylOJuClNbbJIJluD
         SxtSd0s52U0lzuDbA/hWa+fwXtQLPImnMHR6sMwPkhR7paySzTI6ZslDa6r9gKKoY99L
         6ch5zL8vLzJNtoDJD1uUy+cPY5BQcxKfxI6/TqWlSyTSCufpbE9+evqjBmK9/djZ/bpD
         Dhrb7SeF7NI7SL8GqlSTzF0jd1jDRGM+6GjUC75c1mfi+jhRazpJ1w0zhQUE8GSICKq4
         kXAmXyT+xepozC0tzI+XAqNa2lldL9uYj8DXXugqvpG25MH1rN5UKemSghC1i4ptqqgk
         jAjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622832; x=1798227632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
        b=c2pv/eLW34+qSEKXB3rwE87pnOrjjl8vxPamESSqFSCZKosGgi7P+goqFB12Xrai3i
         7hs7KeIVUdmdnTHjtZAMm9M7acVBsASAHvRD8Khc79a1Q5ZFJtszDspJrmGUCGCwd1DW
         Oc9sAOubI5zIfbtFf2NHceOnVIloZbUt3hzb2ULleSUM9EBwjxEz/oEn0l/rgyDJBlVg
         fGWpTin9XrO0lZp3MXPOIblmAkOgrZ2jupljnYNxFHuRu4eu66dYpmxTUy43cuszEaCx
         6uZfpghlL3PE/997en9Gdb3YIizGuLoD2iiz1cUbkCjoS552h5km4wnbPcWOA8AOsgZf
         Gs3g==
X-Forwarded-Encrypted: i=1; AL+hErHkTaqG73nea9KRCf6uuj9fv1Yi3WpdbFaS9qHstr6SFuSaKEgBd0mnABMqaMChZks3Hurr9JA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkoGVLyf2NRE4yJ4gCKg86qfmbMAAcpX+HLnjY9AMuvpLF7kzI
	gDA7c/URLIZc58RKuICdGAtlXc+3WQGhczqOpmK9CSlXiAIeDVbAsQPUCBoj4jYFT81hxAlWMHQ
	RFkxeZlWn02kxLlqY6cIuP5T8PLPgPufOGboxlMnqbZPMaqp/qDaNxBIZ3A==
X-Gm-Gg: AZFdTZdr8ihAoI4DgUEI4yBn87mfrfTjNIqMcFFSO9nVgQsOuNhmuC000/wCqaNcTHH
	8urVDz7ufDWIs2TwmK7TSmTsC7nT1OVi0m2mh7co8xSBn60FpqwpDh6/OkxFpz8Vv4d+oYHCDyE
	L+i1PIqKhk/UBeW897gHPXYn6hxkeX9U4pGIr4RL86v1psnpv00P54Y11WObz8ANW0DMKgHyENs
	D67aglCXDG9zD3LH3xmI0KUhHIyzh/DCiNAZo1pb36csDxdZUMBsfPNxxTJe7o0QYEeR8sczwCK
	1KvvNw01LQOqEEojZd4RUTHta5lsJVg88WsXVdiCnJX16j2Fl1H5tpGUuCPGWseRVuozEzT+gpk
	+kADQBpCV7uURQ0BAr0fwH6P0PDNLpVPh5oYe9/hh8COxfm13ayJli6IfFX5+GaORFKl98ynn6L
	+8vWiYclVunv9G3kra/jbzPN3+IdGEJd/tkDER1gQVcBJZOnhtt/14XpdwJDF7QWM83BxY0jX/h
	GGPz+laceDlNz5XQM7rUlwuM/IUu0Bdtvzv9lQG9xgSeOpK/zR6Hp/SoIlW1gE=
X-Received: by 2002:a17:907:d94:b0:c55:4ffb:cd96 with SMTP id a640c23a62f3a-c56a35a1a7amr469535766b.10.1797622832380;
        Fri, 18 Dec 2026 11:40:32 -0800 (PST)
X-Received: by 2002:a17:907:d94:b0:c55:4ffb:cd96 with SMTP id a640c23a62f3a-c56a35a1a7amr469534766b.10.1797622832027;
        Fri, 18 Dec 2026 11:40:32 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e934f3sm280041866b.21.2026.12.18.11.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:40:31 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	patrick.begou@univ-grenoble-alpes.fr
Subject: Re: [PATCH v3 0/4] ceph: tell the MDS when a closed file no longer wants Fr or Fw
Date: Fri, 18 Dec 2026 19:40:29 +0000
Message-Id: <20261218194029.4056142-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
References: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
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

Hi Xiubo,

In patch 2, __kick_flushing_caps() clears CEPH_I_KICK_FLUSH and drops
i_ceph_lock before __send_cap() allocates the retry message. The send
bit only serializes senders that have already allocated a message.

Suppose an xattr flush T1 fails allocation. While its retry is still
allocating, a local chmod followed by fsync() can send T2 with only
AUTH_EXCL dirty. The MDS can ack T2 without ever seeing the xattr.
handle_cap_flush_ack() removes both entries, so fsync() can succeed.
If T1's retry allocation then fails, the next kick has no T1 to resend.

Please block newer auth-cap messages from passing a prepared flush
before dropping i_ceph_lock, both on the initial send and during a
kick. Keep them queued behind it on allocation failure until the older
flush has been queued to the connection.

Thanks,
Alex
