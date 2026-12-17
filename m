Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534589;
	b=HCNZ87rgEnPob4UlQnwProcw5PIWJlN+68s+6whJueit/VGHLLMXd89jEP+kMB1D1Git
	 aIintt9VauiJrqARzIuyOkefhJcvdhtjZOLwnYIKY0eoCqX46DFPhsTjFHJ5lf5vFp9GY
	 f46u/94dj8QZmoaSdrg7L8zLHRoASi+hMoJp1UtKhNBG8/DckW1FtvrO3hPWjY8LKP5RN
	 8eRhImhsI4SXHV45KSLzmWrRPhpbNlpfjvoMLtbVYTk7PHvPreXEPMhpvC4czrupsX5Uh
	 nm54OJJst5u9dA7C/cns/X9yFR0usOxoi7PujAfEqU6DwQ/jCfdVL1JPNFmqyzxnsiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
	b=f75tQE8GgiG7ntUgIuCRVJCliJBWrGn5BWOFXJyDAajmsIFsc7R/zpmKYwI89JaggkL5
	 5NSnDM/qaPYUg6Fon0tAfHmksqFoga+8ochKK59rHMyLI4Ls81d15up9ll3/lYrIyqZaD
	 D8YuV9MRgT9wks0N1LC5djKxMmsi0FtKRElUNUUmd9n4+IcjaV1b6Z0F+DQ0s9l9E/kXA
	 hiu8/iQsBL6P8cBYK5IPj4XPM1XQ4PQY5EfShhBKQSTRd+ja1jKwLS7if6Y1Vm1mjePqI
	 YUO+Zawb0gMRNTop2MgZQgngUc2XnmtHdT5fpRBKCZNUO1nX/7E5QkzTu0v4GOjPRBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QS/xKdC8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17CD606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QS/xKdC8
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92134c4592dso10290056d6.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:09:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534588; cv=none;
        d=google.com; s=arc-20260327;
        b=coXkQKu3AbnHhkXwhIuVCm2WoWFsw2b4aOCBFRyDDIznVBAtuzCi4+Ps8L2Diq7nqq
         R2Rjl90SgrYy2oTbhnnMJ8IyPtajq/B2eI1cR+/PCodIyKTMf+wSZ0sn7VedYbY5ej4m
         Q3+TtkE5bFnZzNBSp1D/nQ+Q2VHAiox80/hswMPqOEeW3wq9BQkM6TJJxTmzlIZ/vtJP
         pN+f9FKKbSrsPMFOXCzr7GMabURFQuZP1NcSIVXj0s2fmSNw8xQV58UgdYL7opgFbt20
         1RE2o418hw2XpNId1lLqRDi8gZ17ddU32wCJmiiiXmLVuOKvEefWZLfU3E7h8tI1lg+b
         TClQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
        fh=G6DiEyjyTbtqhRwLWoVmYM+QkpsMtUDR+82cfLslf8Q=;
        b=GXOYHUCgwQvcZyQC277U2QWmPSBNmQmFcBtPXjwRdSO8eQh14qKpXjjOjPEFJ/YvT+
         rIcE96AwhYBd8LLW2x9Abhox+OZtR36peZsO06qLo6nEglFv5Zy6q/n8lEo0tf+IE7vy
         keony+ss3crKXYcHPt1a0dQxyv3YJBv27dPZm1+84dui1DZdNMviO/7sKx+D3I+co9AG
         D7VC2tq6D3OrqHE5QJ9vBD3+3Ozr1HdZu4DDNvrrmlRYUioSZW65cVr8T4ikoynCsGWF
         JO1F6DvUC+iTcOID5BrzMjKgce8uyJAyWuJOCXnEKfNrTqywxzUCK+TGQgBGAGf15xqe
         djCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534588; x=1798139388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
        b=QS/xKdC8YQfOxi+MxZk2EJ1fFkoqXYjuU7w+tFEjbTO1HJIRqwji+31QEqwBDNYZuQ
         NWpxEyIAmtDWZrXK6i3H5H8k+G2SEJDQZSuQ8WvPAzzwW7r5kpqkxeO7ZIu9BYD+gHQ+
         lUJUqGghB4r8l7pGWHOCOY8UhUl1UJh4Sz+pSY248Yu0KQBkeKduXWSWL+k4MmQVUjSa
         aQ58uo2jZZzwvvAxzyMcJqrOo4R9rzynOu1hDOlkJYd5BS3ML5fUoYmNKhn2C8MSVfzJ
         d0L1mBGIc4dYUfvW0QSlZh3yodMFEcLXMqJH6AOSPB4jDU9azNKA/J36b+evRLYcq+hG
         LQdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534588; x=1798139388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
        b=VoB/yqPrb0YFuCbs/F9q+wyUt5qi01OVI6QrCQTd2yD3YhQx9bVqKq4QYqZWQHQEy/
         A9tZkvW2qWcbajTUkalO4pQ2fPfZTSbNv3pELeDQy1ieclatdiBaaxv14N0x3uQ8ISMw
         quBHoDWw93A62q3FRAEle+IdIBhXzjgNxOLW2XhD4NBErsiVwVitCXDI77xiESil3Nq/
         eb77zbvhCINEQdBrM9cv17Z5intAEpumou+vztaYElI5efqrlY3hU8l5a9FChxDy6Ixk
         YtxzZVuIy326LdhU3hcGWEguIWwRtXCjWQi/w6sq2YKBamfrnM4Ctx+xBvajDUW58N/M
         /Psg==
X-Forwarded-Encrypted: i=1; AL+hErFdxuA1bsuTnxHx3ssODOos0wcsKbWtbP+iMoqZiAKxSU1BRJFQn+rQMF/72E1HjHqx9UeFXNIYD96YtlgJ@vger.kernel.org
X-Gm-Message-State: AB4q+uH8yYXufEUr16bEDlCO6OghiXkyPAPS8FZvPoDlmsGln8lTcs3Q
	kAukZRJlqMaLhUHdKcR4XxQ2HIcM7mndq9dMHgbMy9v0iG8palg6XFD3TIfKn7Y0frJ58Nwpj0L
	u1qsA9PICfFSuZlYJEUmhIzj+ddcg8EQ=
X-Gm-Gg: AZFdTZfjg++UyB/Zpd0ARRup55IO7sf++QHqbSjNY7hby20oSXYz2ZDQAk9PdZVyMVb
	L0syWpargd15Dpf/ZQEpLmq1kWpGpueMRw87F2ov2mFSSeC//LZ0ILdgfsmz2sgNiE7wYyGwxiG
	4hgJk/hqG2QkrW7XC+b54NayRU5lYrSzDsMk1UwKFBArKdyDOEq6RahluKroLzNCz1VkGB0VTSg
	iyYieLantsCcKUOhw7NHIoxeDh2DKf8rukwKxpeLgpiH+mb6/0fZMoT3UrPHLJXu7aY3Hz/BXBL
	3Ykw6x+737NQ84WHk8KKbyFX3RcfAygBP6syQ6QwboNeby5JLZnYGDCyb6RGgWXZfuaD3PoAEWb
	hpndoCfD+4jkJd+VA71BDU4caIvEYMYwXxJJifuW5IMsjFsbgl4s7Uc7rmzgvSMA+hF9EUeoIdF
	V6E7kH4wrjPZH7IftsfpP9f59dIkURYb8Ja6PirZlChVeXcNMR0avnm21IPS/F5DOdy9qkqikUP
	7L3WQ==
X-Received: by 2002:a05:6214:4a90:b0:921:2fb5:2fe6 with SMTP id
 6a1803df08f44-92453372b24mr50917686d6.34.1797534586827; Thu, 17 Dec 2026
 11:09:46 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
 <ayMIlmrIwHJdMIxK@tern>
In-Reply-To: <ayMIlmrIwHJdMIxK@tern>
From: Pierre Fur <piero.fur@gmail.com>
Date: Thu, 17 Dec 2026 13:09:35 -0600
X-Gm-Features: Aa3M54p5qavgX-sNRroZfs1tzwnnvbjuxW7RVqOqGXo7nF72a1hr6X0R0kQ19Vs
Message-ID: <CAEKsbxKeDXE3oeSxXBg99Dv2z-2rX2hBkWgk62qHoWMfGV=hwQ@mail.gmail.com>
Subject: Re: [BUG] misc: fastrpc: use-after-free of compute-cb struct device
 in dma_buf attachments and buffers across fastrpc_rpmsg_remove()
To: =?UTF-8?B?TG/Dr2MgTWluaWVy?= <loic.minier@oss.qualcomm.com>
Cc: srini@kernel.org, ekansh.gupta@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev, 
	shengchao.guo@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lo=C3=AFc, Shawn,

Tested both series on CDSP on an HP OmniBook 5 14-he0xxx (Qualcomm
Snapdragon X Plus X1P-42-100, Hexagon v73 CDSP, out-of-tree
x1p42100-hp-omnibook-5.dtb) running next-20261215 (25e3826fd0e2,
which includes e1fc47d7e665 for qcom,x1e80100-smmu-500) plus:

  - misc: fastrpc: Set .owner =3D THIS_MODULE in fastrpc_fops
  - Shawn's v2 1/2 & 2/2 (with the probe error-path conflict against
    5bdab8e3f765 resolved as you described)
  - misc: fastrpc: create ADSP duplicate sessions before registering device=
s
  - Lo=C3=AFc's v1 1/4..4/4 (fastrpc-ssr-defer)

All CDSP tests passed cleanly with cdsprpcd and background CDSP clients
active (~2.7 GiB of live system dma_bufs across ~87 compute-cb
attachments):

1. Exported dma-buf close order (Shawn 1/2 & 2/2):
   - Allocated a buffer via FASTRPC_IOCTL_ALLOC_DMA_BUFF, mmap'd it,
     closed /dev/fastrpc-cdsp first, then unmapped and closed the
     dma-buf fd =E2=80=94 both without SSR and across a CDSP stop/start cyc=
le.
     No Oops/UAF.

2. Mapped dma-buf + /sys/kernel/debug/dma_buf/bufinfo across CDSP SSR
   (original Oops reproducer):
   - Opened an unsigned CDSP PD, mapped a 64 MiB /dev/dma_heap/system
     dma-buf via fastrpc_mmap(FASTRPC_MAP_FD), stopped CDSP via sysfs
     while keeping the PD and mapping alive, and read
     /sys/kernel/debug/dma_buf/bufinfo while CDSP was offline.
   - compute-cb devices stayed registered across the restart (no
     re-probe / IOMMU group teardown), bufinfo read cleanly without
     Oops, closing the client freed the 64 MiB buffer cleanly, and CDSP
     restarted and passed FastRPC round-trip tests.

3. 10x CDSP sysfs stop/start cycles + 3x CDSP crash recoveries via
   /sys/kernel/debug/remoteproc/remoteproc1/crash with active CDSP
   FastRPC invocations in flight:
   - 13/13 recoveries succeeded cleanly (all followed by 500-call CDSP
     FastRPC round-trips at ~76-109 us P50).
   - With dynamic_debug enabled on drivers/misc/fastrpc.c, every stop
     and watchdog crash logged deferred context release right after
     shutdown (~28-38 ms after -EPIPE):
       fastrpc: cdsp: released 2..11 in-flight contexts
       remoteproc remoteproc1: stopped remote processor cdsp
       remoteproc remoteproc1: remote processor cdsp is now up
   - Zero Oopses, zero SMMU context faults, zero NoC errors, and zero
     leaked multi-MiB dma_bufs across all 15 total SSR cycles + 10x
     mid-invoke SIGKILL iterations.

For both Shawn's v2 series
(20261213144138.99522-1-shengchao.guo@oss.qualcomm.com)
and Lo=C3=AFc's v1 series
(20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com):

Tested-by: Pierre Fur <piero.fur@gmail.com> # HP OmniBook 5 (X1P-42-100) CD=
SP

On Wed, Dec 16, 2026 at 3:54=E2=80=AFPM Lo=C3=AFc Minier
<loic.minier@oss.qualcomm.com> wrote:
>
> Hi Pierre,
>
> On Tue, Dec 15, 2026 at 06:28:15PM -0600, Pierre Fur wrote:
> > Hi Srinivas, Ekansh, Lo=C3=AFc,
> > 1. STILL UNFIXED in mainline (torvalds/linux HEAD d2aa638ce218) and
> >    linux-next: fastrpc_rpmsg_remove() destroys all compute-cb platform
> >    devices via of_platform_depopulate(&rpdev->dev) (or
> >    fastrpc_cb_devices_destroy() -> of_platform_device_destroy() in
> >    linux-next) while surviving struct fastrpc_user instances, their
> >    dma_buf attachments (fl->maps), coherent allocations (fl->init_mem,
> >    fl->mmaps, ctx->buf), pending ctx->put_work workers, and exported
> >    dma_bufs (FASTRPC_IOCTL_ALLOC_DMA_BUFF) still hold unreferenced raw
> >    pointers to &pdev->dev (sess->dev).
>
> Thanks for the detailed report. Shawn's "misc: fastrpc: Keep compute-cb
> devices across channel removal" fixes this: the compute-cb devices are
> now kept for as long as the module is loaded, so buffers and
> attachments released after a restart still have their device and IOMMU
> domain:
>
>   https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qu=
alcomm.com/
>
> It needs c3902eece111 and d344069044e1 from linux-next.
>
> >    Note: This may also relate directly to the active v7.4-rc7 regressio=
n
> >    tracked against 5cb8f2410bee [...]
>
> It does: that's the other half of it. Even with the compute-cb devices
> kept, the channel is removed before the remote processor is powered
> off, so the buffers of the invocations in flight were freed and
> unmapped while the DSP could still access them. On a Glymur CRD this
> made ADSP recovery fail with SMMU faults and a NoC error. I just posted
> a series that releases them, and the Audio PD remote heap, only once
> the remote processor is down:
>
>   https://lore.kernel.org/all/20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdb=
c0e1@oss.qualcomm.com/
>
> > 2. FIXED in mainline v7.4-rc7 (not yet in linux-7.3.y): [...]
> >    leak ctx -> fl -> fl->maps permanently.
>
> Note that 5cb8f2410bee and 28b1f55cba43, which fix that leak, are
> tagged for stable; without the two fixes above, they turn the leak into
> the use-after-free you describe (and into the failed recoveries I saw),
> so a 7.3.y backport needs all of them.
>
> I tested on the ADSP of a Glymur CRD only. If you can, it would be very
> helpful to test the CDSP stop/start scenario from your report on your
> OmniBook, with Shawn's v2 and my series on top of next-20261215 (which
> also has e1fc47d7e665, "iommu/arm-smmu: Work around Qualcomm SMMU-500
> TLBIVAL granule issue", which I needed for FastRPC to work at all on
> recent trees). A Tested-by on either series would help get them
> merged.
>
> Thanks,
> - Lo=C3=AFc
