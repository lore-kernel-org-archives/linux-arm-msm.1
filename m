Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366732;
	b=0XMO0aifuLVGGjMxOud7/DG5fqlmoc8R/mrcRV2AvPsYK28B128RK06arlOozjon+DUC
	 lzMXbPpbYxoCUFYIFfErwejJ7C677iDJCog7lseHs8SiwmpgD1lG8907EMfw6IgINpjVb
	 jkXdLbIrO+04KH1Vl+7BJDfaJygEfPSfKfS04/J06DPw8YCsim8kFAAQlXnTq9BrTg+PJ
	 ptBh8JlyXTW1TLZIQ87sA3slP++nxXe3KDQBPJ1Mx4Gv1rNWMmy4YWSWj539LTaQbrZpE
	 4TrwZCndxQK8SwPlpsv3iEYiQ4JIOD/iBLyhhI7GHvC7yxpo5qGEyAXD+PsLdxa0lFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AQj4jrwoC3tA06i3gWkGD1080rPOV3jQ0ytOvQLTEDo=;
	b=0dq0I2X+0KaQACaOxUStt+LkAhdvKIfeERYbYUTxzTUIJRlXh4avuz0r33evpnBm1ZPZ
	 8Beo1tBrE0Y4ob2gkkiPvj+hrYiEo0GSB4xlRfwEhybGeG3CaZ3yQnjBWmTdwIT1SRjes
	 L5wBy/vQ32dcZLPEqbMxhpOYSrNIyNrnLzeM5PUY9TO9317vX1D5yy/YSxyGA9fAF+6og
	 17bJJWZQaBplbjFFz7a+HNGs4aACSYC5B50P85Qt7gxNSCeA/cNzYioi2+iWU/aLzAYYS
	 cvqljIfTSh/24CFObJOJoSjBF5tQZmTBrMyrV+RfhLQlZqIu40FAGys03MyozDlVEhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zidEZlEh;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF18E606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 10:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF18E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zidEZlEh
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55ece5e9717so59883501cf.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 02:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366731; x=1798971531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQj4jrwoC3tA06i3gWkGD1080rPOV3jQ0ytOvQLTEDo=;
        b=zidEZlEhWqZJqL7WaRQFo1QxtXyPhYm/Z6NDmgDj8YYzHkMyFjt4olHIvZ5tit/Nrb
         /+vARz+FIVBYtsWKErMTfNUG7Uf53uK5NZZt3+G0QReaeG9u7qnUTSf+K3wfeYJGYDbJ
         gbmgz+SILOhmYlhndmNnvAPq04TypyX/7KByKx1j7zINWwqtmwOGO8metZ49Gpukk3y8
         88WePgLXa2AqnJ7rz1bZUf06bdUttWMTyhiwlVfa3Ju1ZIHVszvNGZ2C3XMIgtz52Te7
         TM46EMnqJuwsb3eaJTkdPwAOocao3ZR6uue3SJ6AuPavHG3u3/ZhcA7mqaw15UZIbTsh
         tMgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366731; x=1798971531;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AQj4jrwoC3tA06i3gWkGD1080rPOV3jQ0ytOvQLTEDo=;
        b=Wd7lj01krZSoH1tdbmJVdUjozVKokO6r45YBYvPnYRrk9PO8vAJm2XMswxYIvKIkvU
         pwT4kLCAC59H5H8ErI8Rg0grQzT6hMKjW9tcPbeJW3cU/MJaP5g7JI04q7VvAEzkslv6
         HecQmBN2bIzYZOQ+6nx5g6m4bEbLBrXieNL5nYSppSC8FQBEqjZ8hlDTq1nFEVUaIzPH
         qnAX3ErsjCmYCKikxcQVffoHyhDYaQWTI5uWIQhufj4HUWCJTAtChCfNjFbB0BkAyuGr
         /3cByGgsa0OMvJQTuDaWR3Pizp2VltK2hHpswKpwOtcBY7/nUMm+i59Fy+HXQJjWdh/9
         V4gA==
X-Forwarded-Encrypted: i=1; AL+hErHQ/R1oCMvyL/SMU3o9ew4kUPYS4v3wyzIgWo/g6wR94LXGAhLv79NmDhO2CfKmXRjC7V8sygUonYUb1ton@vger.kernel.org
X-Gm-Message-State: AB4q+uFXs32qy1Ic3GOWXqHoXO6HZUINBHHo5xnCn0la2NAuae4yeA7j
	CiDR1eLV8I2wH6NKvLy1vObFwr4VgV7OFe+441S8oMnbo/FSpXPjzSzQ
X-Gm-Gg: AZFdTZfEbBhG8PmThWw8GRS5szpC+3TiyswNIbqI9dG8ANaFa1lVsJVo+IaFBIRQTxj
	+UPplwIz9RrGuIp5D7HtzBaeP13YymTSegEfD9d1hMTRSe2qvkHayQYRIL4KrtM8PpToLIAje+9
	Lkm9A+/4aNTuvChFTZYomuAezSDlAl2EH+g94faQThAk/x8V9TI+cGCJnrWdg74uL1ZiTUJyqnW
	rDrUF9iXyA6+Ebr/N/yJu9kHaWhFCHI1OHXB4FFmgB6TRPLkdDCC3hyexfxBt4PbhipUJThSBc9
	rH+fnKwVExfkoiOtlAjCWIZY4qaEwUS1l2JaQacJos4OuSZPPbUQgw43OGD5Mtpt87pA6XJ+474
	pI+82p9rANpjD/kpHHnZognOxHgLa4DHEe6HGOjxVBLJIXxrqDvOSAZ4TJDeGVm4ECAskSeXcri
	6XFZ38lIIERCm3d7lDX9TdknEaEhyXjj59IbPq/645ZkfybnPNnL3aF+wRRcc+4kxyldqpd2EHL
	oxYWgpTzu95HJbUDBiSjP4H5k1p/aj8ylGTuaL9837vl5Aas9WHDCGKFHieqFLANKW1/pxusrOF
	iUbJPZvNKo8uzKjse5EnnZqJwdd3h63XvA3PxTLKvGix7E4mqSPJRwbTJCrhaGwhQwThaT1IOAK
	WNehGhTDbu6lXq1r8NtSu9oh+qcHA4CLf8v6ZB4nOODheA/PPcu2GwQmHb/+h2zJjb9COilACCj
	2nBqWhc2hTAIbaqc3ZK74GkaxugejIzH5UxSiqbY5Uagm09WEEDrfCGqfMM2O1QQ8BntMBmsyZ1
	A==
X-Received: by 2002:a05:622a:1f05:b0:55e:2f20:a99d with SMTP id d75a77b69052e-5608cb0b209mr271655041cf.40.1798366730955;
        Sun, 27 Dec 2026 02:18:50 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm198113571cf.13.2026.12.27.02.18.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 02:18:50 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <40146f98-e50d-4d56-ba55-4c2428ffa55f@gmail.com>
Date: Sun, 27 Dec 2026 05:18:19 -0500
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
Subject: Re: [PATCH v4 1/2] drm/msm/gem: defer shared GPU VM teardown until
 last VMA user
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261204231058.699120-1-vlwwwwww@gmail.com>
 <20261204231058.699120-2-vlwwwwww@gmail.com>
Content-Language: en-US
In-Reply-To: <20261204231058.699120-2-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Vladimir,

I tested this patch on a Samsung Galaxy S5 (Adreno 330, 32-bit), backported
to 7.3.10 with a few unrelated local changes. It applied with offsets only.

The good part: normal use works. Opening and closing GL windows under
Hyprland gave no iova faults and no GPU hangs.

But some buffers leak when a submit races with the last close. My test has
5 workers sharing a DRM fd and submitting jobs that use a buffer, while
the main thread closes and sometimes reopens it. 867 rounds left 4 objects
behind. The count is stable when idle, and debugfs shows them with only one
reference, all fences signalled and the VMA still mapped:

  00020000: I  0 ( 1) 0001239c 00000000 00008192
     vmas: [gpu: vm=2504442c, 02afe000, mapped]

From reading the code, I think this is what happens (not traced):

  - the submit looks up the handle and takes a reference on the object
  - the last handle is closed, vma_ref drops to 0 and msm_gem_vma_put()
    tears down the VMA
  - the submit then locks and pins the object, which creates a new VMA

Nothing tears that VMA down any more, and it holds a reference on the
object. Not creating a VMA in the shared VM when vma_ref is 0, checked
under the object lock, stopped the leak in my own version of the fix: 738
rounds of the same test left nothing behind.

I can share the test program, and test a new version if you send one.

Thanks,
Olivier
