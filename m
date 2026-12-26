Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296359;
	b=2I3AmFDJVbiCEmZ03jGS+gOtQZDbpVJ+OILi8Pv5wFmYE5gViCrHFVHTo2lJFXpxMMsN
	 D6o36qzbtJgBsmQnRnrgAAHr7E+u2fyVS9JF/D67fF1p4Mu4aTscH0jXFrag2ai2Fk6UW
	 fEj20qChuFMiUkvCG6gB08nx7bsanHjJ0pMrrN4RdUzLuHKDycrbswO0szF9lnIPLwG9C
	 +1gEgfIBeTMZCXm+upTHqQ8OOh8HzQTJZ4Wkmj/0g2XQ7lHq0H+Nm+3nYoiHdQosjopD4
	 pzl2ZVm/0UPpCdehMSqddtVqU5HpdflvRBporJ6C9rjJcqcDFrzadgUpUVepykdCltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FQa5t4cEdIxiP2ct26XBDV7TV8Au7vdkZcdRKs0fTVM=;
	b=TbZeFX6cyVc/2ck/AIOEOgPJ38RM2IWTuZ04XscNY6RUI9TvgswztMQ+iaEp1YQpK0Ad
	 41PPfgNLnlkHPUQ+3tXFkDSw45Gqm1hljWCkLdz/0K14BHdihfwUWdoNR8nxqJ2lppTh7
	 2sJ7xErnr72CXtBX9MkyAGZK9FkL+cNWy3JqOm87GWEC7jxVTX4q0uXEy421qOLhBDdf3
	 tvRfTmBbQU4bpB+b1AB4yQDzm/fGxti/TTg9sXxwGuMvlpBI8/xlRQzv5N6nQnX3Hx76v
	 Da6BIFb0cPrQNcqY8ObljrIh4WW/9Ly9/s3rOoR6NA1s7erNEXYHKIm+JoFEqeI9hfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSp6S7Jz;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B5E606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 14:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSp6S7Jz
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1382ac248so383233f8f.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 06:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296357; x=1798901157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQa5t4cEdIxiP2ct26XBDV7TV8Au7vdkZcdRKs0fTVM=;
        b=JSp6S7JzFClhSRdSoUL7SUb9hGLg0gAJCBRdsVWEu/QBc+vcG/i7To6Wrt4Jfv36xv
         2xrebLLvQ06rvCchdhq4ze8hNj1RjVUpz9AkO1Gr9xHXhC3rjr4bshZUzdvO+g0kUVM+
         dYstCq9yQFMhM2ruew3+YNI805xdGyAjP7wQyriOQaeH6zVLHV4VkRdaH6cQZP/5N7dz
         FdyR6lLVIt6yI2LJEgGGtYdtsPB7raNWjSgNY9KZstUsBkzlv5HAcIjQLDXh6YWLoh96
         XflxJP2LWmRwqjEW4nusPqvupWdKBwhLu9/oEVQGc8ODB9+iiBvbqvN7+VDmg0B7LMJa
         G6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296357; x=1798901157;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FQa5t4cEdIxiP2ct26XBDV7TV8Au7vdkZcdRKs0fTVM=;
        b=TBqEnVQJbNibupcjlUuu/F0bMuIMewQm4cs0CWQAuGEw2+aifqnLObrS00aqHeEDcd
         KvdNlFpcvvPQSWtiLQ/Sg7ecEjp2nc8i56Y0LQ2HaU6zN2uF06AXluiOBDNRWPLv5THC
         0O0XBOwNnVHtva4olSvPxODMNiqZ1oVutKdMSpUxCdo+l63on5cfcbvoablCUHXMtav8
         +31/niPoSPW0sKcyegc+kfFWduWLLtvONrHvMIuEWHEYCOUBFXtCTVwWatCoIotZwUjX
         KoE3dqI9vaIVv+FwfB6abynWOsIzRdwfh6fQdQ5VuBsJmp/bH/7a0Kj0Tk4xAzyoAYod
         FJFg==
X-Gm-Message-State: AB4q+uE8xLxgoglZCHrZbwmUourxtjIRxv3hdOKkGhhNZg5Mkm5mFshB
	VBkBIEoIyBnhPpJHl0dBlGVnPVQ+rpdkg0V6y4xRtxqqWxWGW/qKdAMi/0GzJ9Oa
X-Gm-Gg: AZFdTZeu4035jrUEDgr4H9EhHiWSGUKlu4h++KMMR/9AZ5bcu7p2GyuDcDo6zb6GXg6
	AmnCDyhUFVnUur9jevaOVeW4z2ApI52h/F++pjGMOo0PxQdHY5mGCybZa4RYCkHyOr9n0uLv2EU
	Y/BTXoGgJq2WnMVw1/+aKqNslIeeohpFYXz6b9sX+meaPTF2gL+NaDWpTFEwF9CxzY4IYtSOdA6
	jKpEw609rWj3TwbbhsmboDVrrHmsypIPrPCwZqM7514CvL4ZdGob32CxD3+6NyhrTOrlOltDR/k
	VCDIUoglU8Q9z8rA6m9jf84t89KpGR24ESUnTI9GlbN8bxmoEC6WngkdIK/na/0VY/QWo3bXKvA
	weB/PcpGfFMPSivijSrpwF47k/n5x2WfI9VTjoTX9KZKELOsur0cb9bCbEG236mxEEZKmgXC+XN
	Hbd4k7FFA0SsZWO2CjxjLEezZ+/qlZpzo8Tvywt5URscGRKIv9a+qsV9zwyoVF4Iua/34FydNMU
	M5LlOvhXZs/BRnLTI+dPSlEQzhiaU0hMb0ETwQIplHnKSLxBhS0wglnwDptAB4i3CG+OergZchK
	Gk5dn1DNsRelcy3fkVgrq0F/WFtgMaA37y06kjvz1vfziiJLP5K//PFZ9fbPQi8xQ+wbGbOK11m
	yr8xGSPdVC4NT9Nfx56aGwgbrCRSG27N1VcY=
X-Received: by 2002:a05:6000:4559:b0:4f1:4a84:2964 with SMTP id ffacd0b85a97d-4f14a8431d2mr11960461f8f.2.1798296356973;
        Sat, 26 Dec 2026 06:45:56 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm51276410f8f.20.2026.12.26.06.45.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:45:56 -0800 (PST)
Message-ID: <22194e12-6ba8-4330-b73e-81ebcbf4b6ba@gmail.com>
Date: Sat, 26 Dec 2026 16:45:55 +0200
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] tee: qcomtee: Allow shared memory above
 MAX_PAGE_ORDER
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
 linux-kernel@vger.kernel.org
References: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
 <09f650ef-31de-4e02-abeb-67216f6cfcae@oss.qualcomm.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <09f650ef-31de-4e02-abeb-67216f6cfcae@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Amir,

Thanks for the detailed review.

> Since the allocation size is controlled by userspace through
> TEE_IOC_SHM_ALLOC, we would be exposing potentially expensive memory
> isolation and migration operations to any client with access to the TEE
> device.

I understand. I'll drop alloc_contig_pages().

> I would be inclined to use a CMA-backed allocation for large buffers.

Here is what I have in mind for v2:

- Buffers up to MAX_PAGE_ORDER stay on tee_dyn_shm_alloc_helper().
- Larger ones come from a dedicated CMA region. There is no fallback, not
  even to the default CMA area: without a region, or when it is full,
  the allocation fails with -ENOMEM.
- The region is a reusable reserved-memory node, so each board picks the
  size and the memory stays usable for movable pages when idle.

As you noted, CMA already resets the KASAN tags, so qcomtee wouldn't have
to.

What I haven't settled is where to describe the region. The qcomtee
device has no DT node, so the scm node looks like the natural place, but
it is not a drop-in: the binding only allows memory-region there on
sa8255p and sa8775p, and qcom_scm takes the first entry for its own pool.
So I would add a named entry for qcomtee, allow it on the other
platforms, and make sure qcom_scm doesn't pick it up.

The default CMA area would avoid all that, but it is shared with other
drivers and wouldn't give the upper bound you mentioned.

> I think this is worth exploring further, although it would require
> additional changes to the TEE subsystem.

I'd leave the dma-buf support for later, as a separate change. The CMA
pool would already fix TEE_IOC_SHM_ALLOC for existing user space.

Does this look reasonable to you, especially the region on the scm node?
If so, I'll prepare v2.

Thanks,
Andrei
