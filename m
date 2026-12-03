Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259043;
	b=VGbojjUIsm+Gk5QVYpYyFynFEzF+UcvIyCLebfhWilPkhflprmQOFvccW9SWmyMIcN3w
	 cn5jwX+kliLj9LHfU6sw0n1Yt1k2yzoYdyoFnPkljQE/irPul7kMqbBQoscLWshraE8ed
	 EQ8ddhGL/pOwTN4YRAy/IChJmRLKrw1Z1W3VLe6iWpugvuK7k1uip1eb777wSZ4v7axGu
	 1QvXMxBJ/Aqsp0/tsyQJp9sflm/1mttpU1+/mmLMkUZTyRiPLuLcAz1/LJYfwMf6PeiSB
	 PbL4XQiP59Nx5fu1SMk8RfYRY6wyZZai6nX4PjuqDg0DDtZ7FisDzcOfyvfO7dhwyuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259043;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=YsJ6zCyyAlG+z0HvQnQgfoDS2fbus2DW76zcJd8Y/neGxYgA3TglXV1ZhVnkwiMh9JBY
	 fOlR/Ewm8VyXGcW6tmte6Cg8ZMHNpGim/0QPbRNGLFyM39OC9LW61DqLwp6//1d+noNEj
	 qv6RzH9NN7G8C/EoCtTdYYvDEqjBGspIywIdHXhunOgjrNpmDx5CPi/oD2X/f0vy+AOyV
	 ucDDa3cNKfrCThmTxwaambyLIv5lC8gv26CZbCgDXV5IOiO2oHu6VfKRERIyByhSTL9GB
	 vb65yj+xgSkF0TFIAHgYMRIV9PMgVmE/Nn6OrF8rxCYoDErSoOIAa9u85/xzVx4UFVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pn1+NP2K;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gUIZ0mb8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B877A606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 00:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B877A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pn1+NP2K;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gUIZ0mb8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796259041;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=Pn1+NP2KLLmthacon8d+IeZnvZBFE+V4smrylD8wk0zqKyo0n43P6qkeWPMF2izmH9bQ99
	VbPhkDuknlxuRRh8VKbsouWz9RCkkKdlREU6+8KrjTqH8y9XIS7lqdoLY82p5ACBdGCoZZ
	cxqWJjWxFnIeBYWvlqByN89GTvRt7N4=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-447-7ZYMsUc9OcGYpiMefjO0kQ-1; Thu, 3 Dec 2026 00:50:40 +0000
X-MC-Unique: 7ZYMsUc9OcGYpiMefjO0kQ-1
X-Mimecast-MFC-AGG-ID: 7ZYMsUc9OcGYpiMefjO0kQ_1796259039
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so95570655e9.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 16:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796259039; x=1796863839; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
        b=gUIZ0mb8F0YJcZBkD3jQ8pu7YISsK7FYcq1nYNKzuWnXe3FJw0JOV+P6V4MigxkEyI
         hbSol5YV2LM60pgr1ilbSTOUlQHLAsHS2Nm+TI06lzyqI8Q4qJoURjGmXUakKP927DP9
         26HDnR/xZ0jvrXALlt6UeaBC8n7OUZUlepBSX3nMxaHx+MoBSb8kcWePXQqFjPpufLyF
         lamNlUgDAuS/RMlRSt4FBnESKJfo4Gi9eK+pQeXwm3OWf0U1vV/q3OJNjko+a62i0t4V
         fFaPTqUXylR3yaTDYIK0g+BTrf+Ta3zcpRPrZI+ZVdVFzTQWgF1Sc/Z4mXvyEA+8oGH6
         mIuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259039; x=1796863839;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
        b=hsihDSGr8MY6PnF3snJdlUgZy1bLDaaHTm7d74950LR73lHasF0RFlBINrjyNZeKCz
         Fr+Yfvf1vX5RYbgs3TcP7Tput4k88P+XmJr5JRHNkPruhBZThxRWs6kW9JR/V6aEmWxs
         FfI+U7CJi+Tz0MtIMvOpQ0c/XxY620FbllQgAxm5WLRGoIuwmpvtfbBMt+lW7+bilIsl
         SSilqjOTfdkkAT7LLDV9+YiL2NWVDVqBJvpeLrvkEEJ5BWc2zSym87Qx5ZmHhrqWEoMP
         SyiLaxMXz5w0UcDIfnOHO4CjPC07QB2dtU5BUBSeAa67xd1LkfS//wmaaiKxlvaroIvH
         UFvw==
X-Forwarded-Encrypted: i=1; AL+hErFXwdfF1jLdBjsXI+ffs34wwKFDMspJ6psuwz6OKv5tPxR/HHtbscg3yb+8zM9XtoRRroiEXaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dJaexd9XxWSgDL8JGFMAu0s0NG/6SBFpwMwBOyIIBR4ZIUfpx
	lQ2TFU4KwQP5N28Fp4vUqLOq59Umc1u5POpD+82JQHyPOwexRLGLFCxTSVLsjduPN72uKoDpswY
	bcevy63uwU/0ehNlsyVCCvEZ/YUSCVZPmiRWu1U9Nfi+Rn9N4H5Fr+V3L/A==
X-Gm-Gg: AZFdTZd1Qz0ZAihDg8RFOgmAbhfqneXJKQxf/1d/hcvD1AUP4sQbAOZrrr66Ddy8MA0
	JZaFsc2nsta8F+iIT3l4WaLvoxtdhjpx18NPapbd2X7mLXpR/8Un+JEcv6WQL+WDo4DyK6MOUQP
	eYYxSroH/Z5JWu2qlMhHOcAFUZz+/O7YVTUiMYXhjuB8393lBtJzvZMpab1ygevxHroia6k4++Y
	d+Ua9o+x/joEmXXIyyd21IowRwwgmtB06naIIqHsNt+HoTPorStF9sUh+m35VdBYSE0xxlRMX7R
	+q+S6t8KeDXRS9OpMkGwLWMXjOzCD5xci0aLcrnmXKh0rQKnX2yXabXd9nHP4BjWJONJzL8sKnI
	8TPZAZcIWD6GPb8HYzLZzAmbvMdgSResztZphkKiBFA==
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr756265715e9.11.1796259039108;
        Wed, 02 Dec 2026 16:50:39 -0800 (PST)
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr756265525e9.11.1796259038581;
        Wed, 02 Dec 2026 16:50:38 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm29315715e9.6.2026.12.02.16.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:50:37 -0800 (PST)
Date: Wed, 2 Dec 2026 19:50:35 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bioloidgp@gmail.com, eperezma@redhat.com, fadouse@pm.me,
	jasowangio@gmail.com, minki@morningstarsec.dev, mst@redhat.com,
	stable@vger.kernel.org
Subject: [GIT PULL] vhost: bugfix
Message-ID: <20261202195035-mutt-send-email-mst@kernel.org>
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
X-Mutt-Fcc: =sent

The following changes since commit b31ad78b6fc87209556621f615020fc02390f005:

  virtio: Release the OF node when unregistering the device (2026-11-30 10:39:43 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 700737df3b825a1b9d0724acfc62b177f1e723df:

  vhost: reject used ring batches larger than the ring (2026-12-02 19:48:05 -0500)

----------------------------------------------------------------
vhost: bugfix

Another high priority bugfix. Working on more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Michael S. Tsirkin (2):
      Revert "vhost: split out-of-order used ring batches at every wrap"
      vhost: reject used ring batches larger than the ring

 drivers/vhost/vhost.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)
