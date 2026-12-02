Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796245471;
	b=RNBQ2ft86BfLckMyf0oruqA8wBKTCaIvgbLTwoCpKOnCkbXk+mWL3WdJM3aOGc6cftO3
	 kt04aV7W6LAge5wVoFxbxw90zRFudNas1xGoT5dCASHRZKnc7Uz9urem8D6ni4C1ra44W
	 vUIL2kjvFXJDPBv9fxU/QwGLa8eMj/6PNJAu5oTd0XYNDn7+XrPm12RK9/YXdZvpxv8Co
	 HkROQ3+8tr9VFLSmahIoEPhayL9/BeWpS6ro9oSfYbw0NzcqVSe5bgEhdWpHPDj04tUEo
	 VdqOczDnVeYXM5yNSXEwUAgDVzY6BhztWBb/vkzz1hGMA4kO3cBEGL1o1cuzbqFvQfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
	b=5fsqtrDtWp/2304QnmmuLvEJIFF9w1m3T0GBxunRSHL16IsW9dZTdp3vbOdL3djE9mzy
	 c7Dv6V3eGtpDn+vgcOwWBKEbkqxbak32E+ujxkQpRNV7+BZekQJmNudC+cyz5Cg/PHrm0
	 pdHRDlSO5PcaIyev0I/5ECcPqa8p5ikVRqyp+2ReBrjyJ0i5eO0ngYGt1/ojUXNHwpnIo
	 M9dz3wOTmJRhGn+w+eTAq3kh2L8uFbDu6wVm8Hwt/UzEhxinfomnnEsAxXi63VcVBP+cn
	 RUVx163EQ0FOCCQq4rU9d0TffEF2zS7JXl2xWVvgZ3MHSayGgRZEJpLQaXzDnd4t4+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MwnvL670;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0709B606A6AB
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 21:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0709B606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MwnvL670
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b600fae14dso5318755b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 13:04:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245470; cv=none;
        d=google.com; s=arc-20260327;
        b=X1jhbY5jKt9S2tyDr0HqWDRKGiUaSoGvdl/SKFDfeMCi//iD5qdRPKrtjHoK6WuShd
         BpykZ+BuZaPjHGDZmv5qOxJBMMBK4Y0EcsiYSQxIObHPsdG0GXm5Qd5qMWNIzya8agrd
         JJsuPWcxEioABOjwAf9XkZ+L2bBqyMPQU+fNoK/OBoRhLtGGk3u2rxRU9AOewylySGx4
         q0cFURk1qiYRzKCrdg7o1Mwgs6U0zcvad1pA5bMUnQIYuk2HgIWYURl7YheiCPSnMSoa
         ioI8msTy5T9DovXlrwvjBWHAn171vZmU61JvZEnlhEkxeBctqSGXsIseb/+NJqdQNcRB
         rAhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        fh=q9L8zp48gWjD4ZJO5XJsaVXfgSGRR7tSSPXhg9LPQlo=;
        b=poh0hjYEPSjL1jfx7mt88U8iKrm7nRHi33VuJvlJmo+ILZG9teC0Gr+4kLHdJgEP4o
         cTCz9TcYXfbszarRHfqRgmrPxFzSIaGb8Q7Pm1MPA+xWbntrTsveQAvc06WmHozCZgNA
         C/3F5GEXDP/LtUbGsOwFbojZwXV/qbGoKJiYYGlzuLbIkr7k3KkwiZMk1glMXvrWnjnX
         tc1lx5oahsJk+BWLeum1Tsqm4vb3CCggTHMT6rQy2naFtgzK/ApxMiNehB21YlA95w4q
         oro9Fuc/ntHpxSuaq26QUKWc4bTwazOPmTNHvbHY6KiZwPf72BV82V/sTiU3RE60oa8v
         PuZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796245470; x=1796850270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=MwnvL670sKYj373CzZlHMU+G2mb0hnDBc+2fXHx+njQp/AaEWHgMkrtrLliz/xruni
         0/y62eBCaXU2PPWECvvy6g8oO5v8Mx1RtT9GK9fgggnYmCKG6fukcdEbVJIOSbFX3ph3
         CfH3ZXHQtjesrfSzP+kBSQLTreFXq5O0xTTc21JhrUWgY7SvZY77hkdJH/++1IGJyDXU
         BOgXfRW3i8CWxuo3LbpkaHOmUePQxrUiPggbcbA97oURe1k97nlTEfUp+9BhyLbD9djo
         rsXWc0+OHsci/hPZA529XlZ+CcI5yWIFbZYysFaKUFs7SfND5KNnXaqayXKSWQx6NB8a
         Bjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=X/5jGwv2q05GpekkOIhZ6aQOs7RSBlOLUuTJwe4lrszUwXP5qp6XCDlmqi9fAghDqY
         htyPZBOj8CbQc8l56QAl+aExeu6Ct74YEHxiNrhFMxqJCLJzmo13vSt2W6XjLKEIrG8/
         /A96XV7a+4lDLidtGZFRFXXAERyeS/ZP+G18SQqjgp6lbldvY19+6TVDBLy/R7PiFsMi
         v5XrY8yHP5p30zBw0ojmKVlLdsBcSc/uhbxEnhIgJ7bEE9wOxrw+/PdyErdJgDkeGI67
         y5gKWVNpRUAZeoVm4t3dUwLQv578oYCY7WL2dxy6tajdR/DIObpAPs4Y+EDCG/weJAFa
         KEbA==
X-Forwarded-Encrypted: i=1; AL+hErGgYVFaRJQ5p3nBaeAl7RzT+A+dOf1JQmYJRU1mJfcMzubtqTo0lpt2fsc7FfE3jNIur3+hpaCfm/0YwbNf@vger.kernel.org
X-Gm-Message-State: APuU4Z+UMXZmaxUmtP3JpuFeK0BLC+uC98x08IERuom0oXUrlV0/OQ8A
	am5UZ1ATN8e+F/lHmwgKHUA2egmfbsCPhk/D6upc7FBAw5Z2LNG8+GnQ3MSEgjoms6ES2xWf7vq
	E/RaouXEMI+klojsWlDweeSySq+4pWeF/lSNrPlgR
X-Gm-Gg: AZFdTZcllZWG1ZNwI8rrNiMgo4qHeb7vQ894elxcNJjMaEcu7kv3nMsJOMPlmnvQLHC
	+4Tjoc1M0AYDbTSQAQpzUSThUfWuCvFnVzlUHxK00Vy3PAzr3V4dohk6hJdg/AeCW6A001PgrV+
	Dx1Hy6wyo3n++ZJFhFBqJy3jMOd5Lo+Ksd/dulXwN9yZrclEzLzEUJqpHE5G8fPCHwKjGkX6uGi
	AFr248lfYQO2AuRw5DG9FEixS26vS2LJwxN5830CEct1sqLN66IgXaEMKH0G5t58cGDTA9Ckv//
	XzeP9ExsZzmkYIzTlk9IhULMSfygthjyCy2vriqf0DDwH6oPlO1cSyMOOLvF6HxCq82PpI7wR0a
	/NycOe7LSKeHEGVuhtGnAICOtKJuNAw2CR//KSQLpa7nP8JHDfdbUej+lLQlNynw7NI18
X-Received: by 2002:a05:6a20:7350:b0:3e2:86b6:9bed with SMTP id
 adf61e73a8af0-4014d75e099mr48330500637.57.1796245470203; Wed, 02 Dec 2026
 13:04:30 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin> <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 16:04:18 -0500
X-Gm-Features: Aa3M54o_59D150nMQnrEuYWTzuS8nrfe8JVzNZZqJrjeM4I5-JrZ3Is85RYs30c
Message-ID: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Juergen Gross <jgross@suse.com>, 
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

On Wed, Dec 2, 2026 at 11:47=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
> On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org=
> wrote:
> > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ke=
rnel.org> wrote:
> > > >
> > > > Move from the deprecated mmap hook to the new mmap_prepare hook for=
 the
> > > > policy and status files.
> > > >
> > > > The policy file only sets VMA flags and operations. The status file=
 remaps
> > > > a single page, so use the PFN remap mmap action to do so.
> > > >
> > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > ---
> > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > >
> > > Similar to the vma_flags_t patch, I didn't see this get picked up so =
I
> > > just merged it into the selinux/dev branch.  If you are merging this
> > > via another route let me know so I can drop it.
> >
> > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop=
 it so
> > you can keep this in your tree?
> >
> > Andrew?
>
> Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> merged into selinux/dev".
>
> - assumes that the patches weren't dependent on other things in that
>   series
>
> - assumes that Paul doesn't lose the patch ;) Not a very trusting
>   soul, sorry.
>
> Traditionally when this happens I hang on to the mm.git copy until brooni=
e
> says "duplicate!", just to make sure it's safe.  I'll come up with a
> less disruptive way of doing this check-it-didnt-get-lost thing.

I'm sure Andrew sent an email when he merged the patches into his
tree, but I didn't see any comments in the patchwork series saying
they had been picked up so I merged them last night while trying to
make a dent in the review backlog.  My apologies for the confusion.

Regardless, both are now in the selinux/dev branch and will be sent up
to Linus during the next merge window.  Please note the small tweak to
the selinuxfs/mmap patch's subject line.

7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

--=20
paul-moore.com
