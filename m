Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379835;
	b=5L3/oX3sF9CEePEtzAI+KN5pmyN6ap/Eo3MN54X2Yq+M+9/QMdgoI0SdgqjyqNOAwjhv
	 kRFh4NF2B7fbxgP1NbTdk6i6Cdk17f0Wq+0B7ZhcQenYybQuvBRbpoaJOBQkyW02Ncudk
	 2GrY9no+eJ1/2IrdSL6XbhSF94sYvB+dHaExT5eE3VHRstcU5Howp5NSFfqTysl2IsB0M
	 WnFqtjsQrUexvsoOzx1M2cWerARHbVbJMhl0xGsgV8NtURiboyRdOfXMW1hyNcDE89NVj
	 yTHY1RMSGPV5e/pa1E4m7QrSa4ILhWcorrceQarAes7C68cUaivn41Cz0fb/IxtIxVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JLY4pO2aldQgWRAEhpcZUHtOoBeLFxvJsnQko5gl57s=;
	b=uZyhedICY8E3FzqgS/ChfmqCaXWZ5cyhtp+IrNcOC3+gOpSNLqiD92TlSphsMp3A7xzI
	 XpKcg9Zk2o3fcugdQZ2K4oKpRHiiLw6lBm3kz1l9UsrrzEzsPzKCJl4O6Wrxhnoc1RRnT
	 XpOMTNZ+JYiETWzzuA2avBxeDjo/PzaO72ybCNFVbbfL+GWWk4ni7W9QZLTXRW1vdtzNL
	 ByCFjrAlpiYDJYbjErqIDIk5O7dx9GHGhnb8NpPNgXHDHbyVtTUtvhANCriA3kV/xGf7A
	 joj2ArST1A2Jhx+0+8PAsirt9o9+1UzxkYCklMF6jEDSzN1DgoGxoRh+A/IpF8NXncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykPzTuFj;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D847C606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D847C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykPzTuFj
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f07a960666so10419835ad.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379834; x=1797984634; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLY4pO2aldQgWRAEhpcZUHtOoBeLFxvJsnQko5gl57s=;
        b=ykPzTuFjJthjM+WTFRWbxPcivabHuopI6YvutrmOnSVw9gPmrOLcBzEnXxrHokCiIZ
         Y4dr24LfKI8OdQg8GIykMD655r+YcYsQ0MZAq2uXQdTpxRsvoK9RyZ5JsL4STJ+zft72
         JTGWAAg5U4/I74rStc5uZF4z6nz0B7fS79yVldZGjsv3Vu6s6RFgEp3pu1sJ3zRhC1Gu
         trOCGRGRqoFaAk177qyCMPWs9YY2NiALC3/sztASabdxhjGLATzOjxT0VaE1WmCOKBys
         OOYIsNw6QiaCsRe6yqaZAa5/hliUfR/5eIFxX7hcdbDWeVqkljBuJOvwK9Gvd7ruSJls
         +UXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379834; x=1797984634;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLY4pO2aldQgWRAEhpcZUHtOoBeLFxvJsnQko5gl57s=;
        b=lVmwR8n7disigjj9S60CjyfSzbUe/LagtBywaKKnT5X9ql3VZXjIk4BGUyrnpmF3rb
         6aKusoXUk6Kr1vIFzVUwLtNOeg+2UVgba6HNTQdQ3f0It+MMuMYD8QtyaqOJvB+DQCgH
         mNuS+hKaePhHBOKKw4oo3sBcawYncO7RuLEv1lWdj36Y8oSW6iI9Ut16uO800XzWw7TF
         zSBjP59Iltwcx38Ojaksz3uJ5VXbnWcnWQTriEg9h4Z19izNDBOL3M1/58TGNWezDnsQ
         wHBqNG0tupJyRocKAGC8PBg4ZBw5j7MlZaMhnsMw0ZcTJ5n4J4fTeljy7QsDgV/WgIJK
         WCjQ==
X-Forwarded-Encrypted: i=1; AL+hErH6GLzi1skx75wHDZFm7q4FNrO0Ogy7ZbD8o5V+XkPq228T/9KuTx98yRsEjOqk/Da7buZCxsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbaQxUky3zCGDYqEqlDm3D3zrBdsBAd+dms0pPuhFP1zFffjr1
	Hgg6OAmvCJocBI8FiDmSIU8RO53ED15/Ii4PpJPSLpgvLy6Y4JBRcLtO
X-Gm-Gg: AZFdTZetZdZIx3pMwdzIgB72t6mDx8y3YW+5bRhKoTSbOWAnYB5nvWh587Pgt9yQgXv
	M12qF2XkT9oNxl/F1de28YlIsoc+YVgVW7NomXJc1lr9yOdXDfHS+WpaSJSfeQOMEMNnlkoWFS8
	SYmc12iAvLYvQ3U9m8IF7MHtAMWaBZ0FazCyfA0afElxWiiaxuqBQ4aO16340q0beGEgnxxTTxg
	7FZhX/DWF73ii98BpSsKbCY7u3yNc3hIsRMR0fhGJj5f2wqp4EriFcrMuVmXPTXqd+NFza0FYzx
	KndTtuXVw0HTzi0Aunizo59mYYmZnc0WTPNylaNurn/PQBoaRlzc+Z97370pTjEkg354o8NxlEX
	I9Za4hbt33zVyslk/1MyjaW1cj615h2h4iKBRbokp1RpuCdll5irBFS+AYHM7IRmM/Gh5Kcy9rI
	6DgugyszXB6xEFbvYH+5v+uU6TSDts5b1kLWHNcxgspqLk2Zufft30REsBv13PKSwEzob/qRzkj
	k8CNj99Ct7SPLAqnnQ5F66bXcAWbrAbzUJ/Si3V1SlYarIjNVDCIm9I8s9n0f4RYOVUj+IUdh0W
	MdfDB/5+sFVy976qRA8OgUyU+zDZcj5WkPATqv1HZy8EvbO9vZT6k1JE42o=
X-Received: by 2002:a17:902:ebc3:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f521276d5emr5300465ad.50.1797379834158;
        Tue, 15 Dec 2026 16:10:34 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9aebesm30225835ad.43.2026.12.15.16.10.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:10:33 -0800 (PST)
Date: Wed, 16 Dec 2026 09:10:29 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Forest Huang <foresthhys@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hongling Zeng <zenghongling@kylinos.cn>, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ntfs: require ownership for system xattr changes
Message-ID: <ayHW9a79lyGUtPbC@hyunchul-PC01>
References: <20261215162040.4109321-1-foresthhys@163.com>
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
In-Reply-To: <20261215162040.4109321-1-foresthhys@163.com>

> ntfs: require ownership for system xattr changes
> 
> The VFS delegates permission checks for system.* xattrs to the
> filesystem.  The in-tree NTFS catch-all xattr handler accepts
> system.* attributes without checking ownership or capability, and
> clearing the NTFS read-only flag also sets POSIX write bits in the
> inode mode.  An unrelated user can therefore change a 0444 file to
> 0666 and modify it.
> 
> An earlier submission proposed the same ownership check for
> system.dos_attrib and system.ntfs_attrib*.  Those three attributes
> update the NTFS file attributes directly, but other system.* names
> still pass through the same unauthenticated handler. These names
> represent filesystem metadata and cannot be handled as unprivileged
> attribute writes.
> 
> Apply the authorization check in ntfs_setxattr() before interpreting
> any system.* name.  Reject the update with -EPERM unless
> inode_owner_or_capable(idmap, inode) succeeds, which permits the
> metadata owner or a caller with CAP_FOWNER.  The normal setattr path
> already performs this authorization.
> 
> Fixes: fc053f05ca282 ("ntfs: add reparse and ea operations")
> Link: https://lore.kernel.org/all/20260820073902.136352-1-zenghongling@kylinos.cn/
> Cc: stable@vger.kernel.org
> 
> Signed-off-by: Forest Huang <foresthhys@163.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
--
Thanks,
Hyunchul Lee
