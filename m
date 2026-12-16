Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422511;
	b=uUZnhOI83YDp+tpH31HeMVJ6EC/OsHGHmw8G5ZDYxakp0LrBazT9DDmvHWWUXqCZqNcc
	 w70c/0PYqeHXtph9j+eJofGQ/lT6ZmaW3SCmxXCjMJNbHserKh4QuoJvwbV7p+kn4W6kz
	 oUT8xL//FUsvObK3Qp0jc4YWEd4p4ouSGzN2Kn+3Aa5sZB+i9qYueLdsweSVZr/XEnBWs
	 XR3FxFIBUSfqhBhaz2bgCYE3RCXo2Zq1kuvKz82LjDUvxePWRRHvqmRXy32cyw66XyvTP
	 Wecq+1t1bzlndVzPgnGW97Hz1kmEejreEdHqEKiouZbovAaZ7Jn/bktH6yRAy3EOU4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422511;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=B1/MiDbkGnxHH57Yy+ZUBXoVFal9sSAxKuJntoF9F9E=;
	b=RGCVCfEVGUX46dVDqRTD+GjOf9W4BdN2uiK9ThviuIzCGNzg+Op6p/6GDS5dolZrWDoP
	 wdz2lQBOs+bvXrOD4bHTsriAOHUwG/+KFlhQLYqZzXkZtslTyL5MsJcYAX/zpBnyl6OwB
	 UYb3IiNF2dgP/jvpqNYyPMKErUPvuvGuHuGt6di17c0W70eDlzTHFCT22VGjsrSVnHfHI
	 tMgaanceIgQSVj5qrvfmbDrc8nYDLPW4WsVYn1QSGH9996utvbVpVmoouq8JMDK3JVyio
	 JaTy/lq0CLotHibIjFWvgeYhr6yjw1sWtb3GzVhIDZsbtjvwqYnyWj3mHPAi+Ar7Dog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=US6z2hZu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316A2606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=US6z2hZu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58E261F00936
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422510;
	bh=B1/MiDbkGnxHH57Yy+ZUBXoVFal9sSAxKuJntoF9F9E=;
	h=Date:From:To:Subject;
	b=US6z2hZuI0hTHPBEaXQHcIzunO+eDyonrtoSn7w+kOSGgJCPKoxcBxcHkjv0oN3DM
	 NlKgQr60Unbt/iSCIksgu22LV1MUALfBhh74CVd/7Gj6gcU+Ezk9xO8pqwr/6VaQKa
	 i95TayznhG1CBH8SsUHUKMKdweTceZr0YP/h89GXNWG19C4Bt47sriLdjPlEb1RDn6
	 p9h/gN5nzkU8nxfUFVNsYAZNwKG2GV939vEcLd3m4lzt+F/PLAp/SjXnkbD/8PiSuO
	 xvUhuemfcPWgQhbqsJcGC+KoNyg3zIvADbr9Sxa1vWLthFYhrT+sd8Ow56/eIEXOMy
	 rwKmTcCYg8VVw==
Date: Wed, 16 Dec 2026 12:01:48 +0000
From: Lee Jones <lee@kernel.org>
To: stable@vger.kernel.org
Subject: [STABLE] KVM: arm64: pKVM FF-A security fixes for 6.18.y, 6.12.y,
 and 6.6.y
Message-ID: <20261216120148.GA1826441@kernel.org>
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

Stable folks,

Please consider the following upstream pKVM FF-A security fixes from v7.2
for Stable inclusion.  They landed alongside the two arm_ffa driver fixes
(b4d961351aa8 / CVE-2026-68400 and 3383ffb7ef93 / CVE-2026-68401) which
are already in Stable, but lacked Cc: stable tags:

  8c6db30d7952 ("KVM: arm64: Fix bounds checking in do_ffa_mem_reclaim()")
  a6b49d27c179 ("KVM: arm64: Validate the offset to the mem access descriptor")
  6a7a181f6921 ("KVM: arm64: Ensure FFA ranges are page aligned")
  2bd3c6c702f3 ("KVM: arm64: Zero out the stack initialized data in the FFA handler")

In particular, v6.18.y (b39b08e6bee8) and v6.12.y (6e902bea625b) already
picked up b4d961351aa8, which changed ffa_mem_desc_offset() to use
buf->ep_mem_offset, so without a6b49d27c179 pKVM reads buf->ep_mem_offset
without bounds validation.

Applicability and clean-apply status:

  - v6.18.y: all 4 commits apply cleanly
  - v6.12.y: 8c6db30d7952, a6b49d27c179, and 6a7a181f6921 apply cleanly
    (I can follow up with a manual backport of 2bd3c6c702f3 for v6.12.y)
  - v6.6.y:  8c6db30d7952 and 6a7a181f6921 apply cleanly (the other two
    fix commits introduced in v6.11)
