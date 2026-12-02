Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183611;
	b=TTcIUEXMopFltgXd4jE0gk6OkiWbPBDpGJZs96BIIJ3FamhyJnKo9xIkGOyiQvnpCQNH
	 bDsvwW89mftK19wQNI99IQN8aM4O50HliOR0A66dGzGLWg7NhFACqUR1f82i7+Tq9gGhA
	 KaWdUGLlQgUzuhEd8cGcxx6abppT6ZezyVQ1vi8vCz/tkB/7vLiBvMB5Q+4ln1+z4NCo8
	 GVtNOyz70VdIuQIgTHExAlQcKuHoHxpvST12QXxKVGCPboWMUqjWPjkvxYIkdu/OgwQa7
	 eXq7Bih4ndR7mNR+dk1xWqJWJypMhXscsvhkyCNBA/9iiUx4BKZLwN6i3Zm17iJ025g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	b=5ZtkrrLh2NAzikuBCW9ze8XFMu6woXeReWNiJOadYGUnP+hJ8/86B7SJBtr0N/SAlzwE
	 gdC0kSxy3v531AwimYXdeHYfuFtgXDoEPN5bj5hCFVSBIZnEx+XMgBNnV4LKGALJE15CX
	 ptiAnw+Md6dEzMvsI1UNfvcfwZVe2qS7xoZ0KB4I6XQmTXzzUbKfXUSNhLhFIpMJ/jsxD
	 CwbfObnPcvmTaUtzo9edqAHNh/q4WrxCYS2EkJnK9gKH35VEu0FdNoypeAH2fkJEZH/Tw
	 XrCIDukk2RFDVQp1bL4RVpOOV0JjPi1/Q6mUgeFeij+nbeNPhJBcFSqpDrrUWrJo4wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94153606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 03:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94153606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b413997581so8589699a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 19:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=I/qJI6Rf4FpD8BlVikD29J/KtNF1ipyrvHQ9L4xOl5a2IC3jEKWCIgOxQWcti/O/Of
         BABHbeXr108VrMOYJnSeLnwiUXWmyMw+UbK5OMLH2mo1C0+l61RyP49vOWtJRvBZ1YnM
         rZDkoSIDciWmYEtf0MgoULl8dty+4XHolNimorihvRiYGnBlJnzWPdy1uZvP/Urp5wCn
         t0gHosMFu46G8DB+pSH6SmWjrVcbF7JxiQ/tZFAx/Z5AIjIicyCIrKpYAoBaUwTiiJi/
         jeolPWvw0wRas3SROcBAEMpIvG4wK9YHMBH+P+0ciY9jxxFAXtkiGvP8nWHDmRy4F2Lz
         +u3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=clGczssS4zRmXaVga6su5Qx7pc5W1c6qJpPi6MyivVM=;
        b=XSa1fNGF1vzlVGEXTrmKHDWF3vXetPFfXSwX+hJaDambNlOZlIfGPTpvRiDEbNWT93
         /G4n7Y1Z8S89681TjwvapAPsIr3+EQ1YZAuStG5eHrzjAG8SfgaoqLjlqqZstPXiEUks
         iBjr3MZuy2NyBV5eoIIlZQKle4g44ev33K42DXkXdUV5cQjGAQrnnTD5hpEuE2HzOETm
         9Eh52N5t0xNpQX2XhJZuOW1TZcRHfO/Kmz/g8SdlKZfqDu2sbabuofCLsoRpLoHPc4VE
         8YDFpXR9l/GFheeeQ99d7DkGeKk40VbD3LlgQZKs7FZgtN8Ytw6re0rJ3Yw36ZdmXpTy
         mT0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=OCKXGXGi0f0rXIpCHVdCLpM5KTYfgo+3pPStnDMbmeAAGyTbh3d4jCgi8TnHU6eNrz
         HXaTBCijlgjPJuNKpqktO9Vfn3QjHmpX7te3u1IPBDLV5bjrpBm8xgMC8rue4RRUPOYZ
         8t3hPsRDd4l5j00T9855UArCqKAHl0MSZLIQi+xSNyJklC7AqLtM2p+5oIJyluhb0csH
         kAgPfKGXyjlm/kW/NeuM+YW0+Crff0SqWTjfdDLNPqPbIhY1+LMbParjnA2FN0UoR8aV
         6uk+U5eilF5zuX3zZNbOk0VCGWDCjqI95HwwhDYuWtJfVA34pdUV6WTidovjTW56YLaA
         druA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=EPzITtw17foCg5mlWspOFa3cd1Wr7eYCuP/OdTpPjBYXokv/gcr8pMt1dXxT0D6kSX
         EGrq+FfVEPTP2HHn8Vxiuybh+krhYa2LtSGOeomAdOUU2R50w5fUrc0jSeAhbPOstiAk
         EFvKgpP3tx5YSv1CKJsyo1chG5c3it3hzrQaopd7Lxt9gjzT4NjWR4hAKcXq3MMNrSng
         e9vzOyls/Y2VOeQVM21jPlVFZj1UvQeUyIPA1pT2+3RyaS45NQXECdM+E2PtTSae83CZ
         S4iOTvhzep+gzSXbTzicF5SEZNRrVC0BynDuyqH+xRHyy5lwO0Ft7ZlDfyDgO4+ID1AL
         GfEg==
X-Forwarded-Encrypted: i=1; AL+hErGb7I32dTtnrgMu6A0ox45aeyPYdExzzpZkU441JTUyCx1e46QLDUNDtJiKNBA357m/5J1jxLTlOqbY4ITw@vger.kernel.org
X-Gm-Message-State: APuU4Z+3Uw/avReG/ThgVSboYcdcLY3VrFPG8uZtj7Mcm0S6VrHFNppG
	PDHnJgsV6Gcqz34Y0m4W3EnWyLvxBZYdC+UabSQqkMjgYdZwHFG6nu9FxFizmD3tF9KQXY9bY8H
	FW0C0Mpj5HwpmyW9uzsK1UmZyWOxS0oMpREhXu7uB
X-Gm-Gg: AZFdTZdV3Q5wT05eRwX7NfVNZvLLnGI0xeGHfSD9mdnGLAVK6yyfr0G64OqeCnLYWRU
	FrM0IEjDqORxVMJHAWbu/cr+Lz0GdBugg1gRXwlMcv5OgOYdN6dt9JXcKERTpic75E4FIe/ozBr
	xPCZUchSXyIyNbuEOibSQNKtYY/wyo1IdO1vgYSJfjaBDe/SM9Cz6Ahzxf27PAPd+q6YiL8BgaG
	TUBkWaCuORJ26iXYnuWn1/Uglz9Ty499jKmzUISizKAm/IGzJXYqnzYzLZMo53lL0YnUE0mK7YX
	jmJoJkUVL4auczPucWLZXs/QchILzd2KHl96qIHkA+ZijwHwX8KKj2BBs0IEuNdf0dyHdU6qbP/
	JRMk0/+/4g0MghhjGXUBpT3uiHIopvh7S8ZB98PgQhAAz2Gb/dtlDxJomzRIGMRTaAYAk
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com
