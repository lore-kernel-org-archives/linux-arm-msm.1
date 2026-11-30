Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062004;
	b=4+LajaRGktrLpz1LiXtX6CBeUx8AEysdXC2dirrVDYzsd3TTnJvZqpaiZfOSYkBk1s9T
	 bepWohTFQWntZyXQ0iCc4iXeWhBrbjPFFTlXSfrNQE9RWklrmV22/+UI69pF9GffYGmXv
	 KvCt+dIv/kp6FB3ao0hqSkw+6OoTuESM/zqorn8cRJ0TtwJtF3N0BTSrTk02j/uNQMDBj
	 HqDYXuvcBqivXHsjxvXwKOCKPgmfyM8w6Aw3oTzwZQFt4DCHJ7w29ADFIvJ7M7SEBG+js
	 kmnWEgR2J1J6xP9IUcNAF1zaIx9Yv+TSGNY+oYXwJJwTbrwQqG+z191Yr7FRV3dNPOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
	b=KHxzx2H6bJDmRFtq6TwJ30zkNpoJXenQHwhBU/9y6fFtShG14sU30qti8g/YwOGtKhZm
	 ZuItzteLyVk4NozrdaR+ap5vUyGhb5Jh0I7z3bcqbh1QpXrEXsI3T/WGuNh3DVRen3zrY
	 lM2BOLuIQvTDUncRHn+YUgpRsrJntDeZZDjMPYWKFfhCYV5DexVjx1RI1A/pfH0t8uR8P
	 VagZK467wB+smok8MNSBZSSvwJOUMPi1O0zIRPU8Z2CVJTeCukHtCBKxlf3uFeuc86k4A
	 A3K5U3CR/gJT+S/aMHflip2gTUGqxr9Kzwa/48Ysfm7YWWbubiyuSJqsjgkLvnCYVqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=lBWbXU+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70986606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70986606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=lBWbXU+5
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9495c633eb5so606214285a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:06:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062002; cv=none;
        d=google.com; s=arc-20260327;
        b=Ren5gaibbMIhzffXQXa5uD8dMYkx/nFjEhfYD7Tf7looWXRjgSvkA0oTvnnKjEvwOi
         uk1KYAQ3DR7XS2yuDI69MhioX6s0LSRBsyd+FLuyBxGnwt8xJJrY0Y3RsZe8WA1iLkK6
         +VzMHIDglOYW1AaeaVK+mDTq8URe5u974bpAee8sSkuA7G/Y4y+F1WSqTwNkfNic9nZt
         wNu9GxEtgX/aimFlnQBgsMOcBUFxA7iIoYvJwhtF+aW8CKh7JtUy5hNWG6MOGXOrH6f2
         zkFG5fhNJCki+O38hPQUW5TXYxht94Z9YpcvDOaaNgllqV/obRjVMy3zJpWRtkkd6Y2h
         s4Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        fh=VNVsbhOtK8iiBN9aqkPmYk8Hs+HvB1XWX1OTl6cDym0=;
        b=nOn4U2ecXxObBstU9JJ0/JDVcX0QmTbT1o/dJCHcZRBwtZx8fs31c6OoTERRHRcaDu
         7gGs+EUQtW1Y+pfbCIW74xjo1AzHHnO/60PdBRXnmYcUgLJCsjNzr9fC1Im1VuWUVLHJ
         C0LDC5Iy57r5OBXS8vmfr9mHDqyxW9+FpfJG/eCLT0/OQH1VvagJrjxS3b+OE0pZt7OU
         IDIE12xjHjrSsRiwQy9H9gr5SE1imfoDbDZIJv80HqSlS2D+bH1UTtWHE7a49cCP6ieE
         DaMJm3MfkHJLLFINqm6kxthycniGeeIjEwXsrvtBJb5/IEoHsdmZrFpL7KKmGeUzW+2s
         CPJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1796062002; x=1796666802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        b=lBWbXU+5YwVI7cbn1pmaPwxBdXZ0H5dDTqIRc0STAYP18Pqy941d7hVjJz3gwSkm9U
         K1bz4B/uUFjcj5Jf0wvW3ZfyZv5fardJxvw15iirIyCkP0TgqxGIVzmJNM0GI6HiWzvf
         52pzx6hO9YbbZL8c1OG+YwBhk0DwPbjYNV84+6TwTH3+/Ygl6mLTKabABatWDugdGyyU
         9Re9XYVHes4qmfm9DAwDQni4CZBlmAWhVSCy6vicVgIO+GgVsKn7X3G6Rvv/BcfAb7QF
         DB1L2eEQZ7FynuqVoqOZCicriszd6519TqskLl07w+eP7NABBkBX9mVBBM6sLVt8MZ9g
         VMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062002; x=1796666802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        b=m1jl1U/kuySjGWgvotj6zDXyOkPpmV9pUwW+VbKeRTZ6POvFeVIM9xLV1ruPskMeIU
         /pS4PqnOsUVpt0NN5vlZttNsFU8McTuX/6ohAo7nqez57yN/mcX23SvzFeKR58350a3E
         ljdcQ52rWiBeb1ApckM8bsZqkCd7ZRAWAuk37tF6BuHfIVEznCutGyAwJGYvDwvoFU85
         bZzhGihRMoXRNB2IbmMdtvkIpOTF2bTk0RQ1y6m6/Y+BHEo7+Xet51Ys2ImLOT0e3XjJ
         M4ItPM7IEuTvZiIcNBjXQ9B0jFuso1P1On0/5cFoMrQpejQSgKbv1Gwk0FoRBn+8yDNt
         Uq7A==
X-Forwarded-Encrypted: i=1; AL+hErELCoJ/JgAc8d5jvJalXP4GMFQ6om4nCUFMp+RtrLgm0hlVy//K7xJJpG4TPBUIBUsRssN1iq1SbaeTX1tC@vger.kernel.org
X-Gm-Message-State: APuU4Z8n7fpLxpV/3+vVDSaOKw6d1Kxoq2pzmssoe6cz3wezopttWX9F
	nzEnTzatqRpYsz4D4vVaO2C0a640/ijf6lzVXpA+w5QK+FP5+zEd0QWXHBWcWdaKej0gMgBgI6q
	tyB04PNMPYLnBBMPoue8I0VfVTHtJr+ZAN6m580wwSw==
X-Gm-Gg: AZFdTZe/vAi/fFcXbDIgG8orzden6DVw3MU+Bo5NPVx+0jeCTvRhF4NX0K6l015c2Nx
	St/w256k5RewhvmBToUpkn0HADIHFGcT6WjdVGQd2SN/J0JnTUP5BwzO4PKIj4/xDcQd/VtvaU8
	dHAQJZ+mByc/1Xd6SZamQzko8Rx8cJbdOsZF6cFIGNGC7Y774b14O9UxL5wS8wMCcKHPhF32Xj6
	xTtiQJS0Fnr7pT5UWdMCtC2D2OR++Si6vHz9UZbPuOrX/71Ai1+/TNr/3ELkpxMEWk3BgimsNZA
	UPN09obfjtJbqpv3Xmnnv7yUdJ+k1GouUj56+Bp4P+6HE6SPDsWJY4IO/GoyxtTx1MoaT+CCGmA
	fj54drfVCPUzOeMwcvTG5gQ/eLyiqcW0bsI0tM5o4tv6sLGK8wuqLSni64vNEQt1/LUyRk/3ANp
	i4n+Td1Z3uaT7ymO7Rb9QelQ==
X-Received: by 2002:a05:620a:a012:b0:949:e60b:e0ea with SMTP id
 af79cd13be357-949e60be137mr3875570885a.16.1796062002115; Mon, 30 Nov 2026
 10:06:42 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com>
 <20261106091121.3958523-1-tomeu@tomeuvizoso.net> <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
In-Reply-To: <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Mon, 30 Nov 2026 19:06:30 +0100
X-Gm-Features: Aa3M54p_ldsE3kQ2GLnW5mVGwpYoX5ScTGRfSB3iXSALF0lxrxcEKkHoWMpbFmk
Message-ID: <CAPsqS2SbdJS7KZ8RNrJMASdHGpbe-=8M6imGjJLoofKszvjeaw@mail.gmail.com>
Subject: Re: [PATCH v4 00/25] accel/qda: Qualcomm DSP Accelerator driver
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, dmitry.baryshkov@oss.qualcomm.com, andersson@kernel.org, 
	krzk@kernel.org, rob.clark@oss.qualcomm.com, jgg@ziepe.ca, 
	lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com, sandheep@qti.qualcomm.com, 
	Bharath Kumar <bkumar@qti.qualcomm.com>, Chenna Kesava Raju <chennak@qti.qualcomm.com>, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	Bharath Kumar <quic_bkumar@quicinc.com>, Chenna Kesava Raju <quic_chennak@quicinc.com>, 
	Ekansh Gupta <ekangupt@qti.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ekansh,

On Mon, Nov 30, 2026 at 10:17=E2=80=AFAM Ekansh Gupta
<ekansh.gupta@oss.qualcomm.com> wrote:
>
> On 06-11-2026 14:41, Tomeu Vizoso wrote:
> > On Mon, Nov 02, 2026 at 03:51 AM, Ekansh Gupta <ekansh.gupta@oss.qualco=
mm.com> wrote:
> >> User space
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>
> >> - FastRPC library: https://github.com/qualcomm/fastrpc
> >>   (accel support: https://github.com/qualcomm/fastrpc/tree/accel/stagi=
ng)
> >> - QAIC compiler:   https://github.com/qualcomm/QAIC
> >
> > Hi Ekansh,
> >
> > I'm still confused on how userspace gets to execute its compute kernels
> > with this uAPI. Let's say I have a compiler and have compiled a functio=
n
> > that reads some values from a buffer and writes to another buffer. Coul=
d
> > you explain to me how should I use the uAPI so this kernel executes and
> > I get the expected results in the buffers?
> >
> > Regards,
> >
> > Tomeu
>
> The driver doesn't take machine code directly. It carries FastRPC calls
> to a Hexagon process on the DSP.
>
> 1. Open the accel node (find the right one with the DSP-name query).
> 2. Create a DSP process with
> 3. THe signed or unsigned Hexagon shared object/ELF is loaded(a "skel"
> containing your function).

Thanks. It looks like 2 got cut off, and I would need some help to
understand 3: who loads the shared object, and through which ioctl?

Do you think you could write something like the below for QDA, with
every ioctl a client issues? That would help me understand how the
pieces fit together.

---- ioctl usage in Thames (proposed driver for TI's C7x DSP)  ---
code   =3D BO_CREATE(EXECUTABLE);
params =3D BO_CREATE();
in     =3D BO_CREATE();
out    =3D BO_CREATE();

BO_BIND(code,   VA_CODE);        /* addresses the client chooses */
BO_BIND(params, VA_PARAMS);
BO_BIND(in,     VA_IN);
BO_BIND(out,    VA_OUT);

mmap and write: machine code      -> code
                { VA_IN, VA_OUT } -> params
                values            -> in

job =3D JOB_CREATE(code, params);

/* the DSP calls VA_CODE(VA_PARAMS); returns without waiting */
JOB_SUBMIT(job, reads =3D in, writes =3D out);

BO_PREP(out);                    /* waits for the job's fence */
read results from out
---- end of pseudocode ---

> 4. Allocate input/output buffers with GEM_CREATE (mmap them via
> GEM_MMAP_OFFSET) or import DMA-BUFs with PRIME.
> 5. Run the function with REMOTE_INVOKE: the remote handle of the loaded
> module, sc encoding the method and argument counts, and one (GEM handle,
> offset, length) entry per buffer argument. The DSP reads and writes the
> buffers in place, and the call returns when the DSP replies.
>
> So your compiled function runs on the DSP via the module-loading flow
> and the QAIC-generated stubs.
>
> Srini is working on opening up a minimal example that can be built with
> complete open-source tools.

Sounds interesting as well, thanks.

Regards,

Tomeu
