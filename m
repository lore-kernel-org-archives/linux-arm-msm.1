Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417845;
	b=WwhAeE3hcerrb7wdorSoWlYi9xwQyUkFJwh9vmrv3JkaZVvZlbwUTMhGsJgmhJJh26dF
	 lHtRjciTPiNHdlW5XkvHUWITIShdkDFIH3rB5X0PKgtFtR3ax/3XgvmdoKNlAs0sPv2bK
	 YPodUnlDT/ZSB6CG0oZ6O9Xrhlc2SLd/KlDL3LOfgQPT9SiZSOabMzrreHDG/qLmSe5pz
	 NHxcHd1ZXhN3moM6KPgHeQ0irqczx22d+Um8mY3aa6H4yqZAHoFmwRrWQY3tmSQATGrhq
	 MivXvYMvkt0NPEpBGuXd0gcta5AA0BAhH47hM8/4KpLQuDVmTUe8hbclGRI/Gj8it+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
	b=Boc/pVMzzwbkstWmlV445M1eWWWjvs2nVF9U2+C4ZThgrI310ElArrMkEKRrOj/sARbH
	 QUfuUGDk6s3NaBmnhoA5B4WNnV1+Im2/SrAxGIYQB0x5NV5VCAySgjBC2sx/JXZ1GRS7P
	 oKoIS+WnWTdY6PsT1ojKhrKLSdRPiUG+b2Wyu4jm5jsU7xrON8KYv51WxARnSsO+s2SMm
	 hKIp17dCwcT452WQp0bhlRNYQYmQ7MT5MRxxvNiepf7zzn0QlLBYrtjpD9iS3f6b+I/0a
	 wryM3FCa6myFDTbhGvaAP2JgWIWkFSy5wXxd+JTNbiZAsnQ9rS6xBIbMDu49Vwz92JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmIGgsCF;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A72606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8A72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmIGgsCF
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3873d290514so263766eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417844; x=1798022644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
        b=AmIGgsCF3/bm+2yumz1oRLQWM3lC+YfbcaKf+h2JdojNaw6jZ6sg9fgCgpS8borc46
         Zamf87vU+pEk1+FQpGGyUngHvcJH6dX0Upqw2w32+19Bbdw6QydqXGTqQ3NlDC9jTaVN
         tblFq8xLLHnai5Mkssvxifz8NFEY5pH/dr+iarVqYs26KjY611qMCX/U2PTWwTO9ccSW
         sgfiEBNvO6X8G+vYWdckxYIAz47teUNwNNj7SSW/p7GqcNqLq7WOX50Q+c1ZiD/8yZ1P
         G16Te0tW00Dpc+ruKatDsysewlKMHUiksL69MdoqSw3/2ruUJgNFyxKkWefDKutx2/Kl
         Nlhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417844; x=1798022644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
        b=QlRL0w2cIpGq1vhIYPCxsNUKN9ZAKGrVAEUZGV8kkQ9Hekx04+IOfbVEidURb+lNBz
         hzBnuaGHDKq5y9P1Y13cOyfA4eOLP11Kyz4xJM62oEGRIlVn6dSfNf6QvAFSzzG2iw8z
         Frrw/fAMgM8QrQe0ucCfdwwnnGo28SQlPnYJFaYFaDKsAwJHGAlRL2lz0DLIOIVSxenZ
         qE6FgqSHC+QFf4RvClapSfmAS6bBpDOrfJ2SO3ChiemuUx0eFS++7tDKH6dKI/j5T13E
         X7C0PPmdFMQFGdiLIk8G+nzqJOo7Rut+yknAQVidZD6mILdwnTJh9x3hv9gzbtrbEXIk
         PNHQ==
X-Forwarded-Encrypted: i=1; AL+hErFjLLfK34w3l/X8dMUH44zJGVbZNpKh9By6RCFUfsKitdG7uDFfmV+oYczAM13qHrVjtay2He+egDt30gAq@vger.kernel.org
X-Gm-Message-State: AB4q+uHWWFLqunVuNFMGLWH1yTFTFAxExUFJONau9G6OYlkc52floJAW
	h29Xfk/456x5Pk0LQ3RwX1Zyzff9RwnDjXLyv5ZB2hRlhGF6Y93Gf7yn
X-Gm-Gg: AZFdTZelvXLppoZmkrmIcjZje5wRMhLUSi3UjFJX7GvaEr51UXM6DlpvCh3n9e+Tnp3
	sxUj62FAClRZWWmV8J21N+Yizqd7m9nKgJlMpObYvExqs4WxrTb87tcXGkbOTEu+TSgP4e1JZiO
	VHHQJShUC6MD7kWzqGuU5h87X0UAdca22+8YnwTZEbyy7rLkd5Z+xk3WLfTUeNLFsH6dEnKtzwD
	GE2h3pzkPwNh+EWcSyCblSZhLVqo2nC6Va8gAGe1mtdB7G0joOY/yX109TiF+fEkkhJyI3HhfZy
	KvGSXcCwcY719bt1uIpmggU1PeGneIggCyIBdqy/SxGqszzGrs23Nq54btuaqqqOtnSWxH5GZr3
	TtXqdlFQyTok1+DMz38vxhwNep3rxEVQuIvpcbG7WrWSPxxSCSjNjleMFXSeebs9WHPp5hnH6pl
	1CF6vgDUQyL2cxLY1FHOjZ6tPmMVHrS4xzSOQ4wCy3Yj5+kDothK+l7BtsGjf4g6rCVQDNEUVx7
	2GtIuEyrwlgQREqn/uEDyr0dHVVzqhCGs90LDY4PKQslfvAQBma0isL9PnhdZmkFIBDG9DfBNHQ
	7b5QFhzGaDDitS+OL9ZLtPyBkm5hVLlYs3IKu/wA1UiClKar+ghdZt1eYCAtCjsgUWHrFivOljj
	M0pqnadohS3lI7DcreWXWkUkmbB0Vj8HSyY67TsT9wuMJkA==
X-Received: by 2002:a05:7023:e56:10b0:1b5:88a5:80a with SMTP id a92af1059eb24-1b8569ab75dmr3455376c88.2.1797417843843;
        Wed, 16 Dec 2026 02:44:03 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm10117777c88.13.2026.12.16.02.43.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:44:03 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <rob.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	Connor Abbott <cwabbott0@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
Date: Wed, 16 Dec 2026 19:43:55 +0900
Message-ID: <20261216104355.707-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
References: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 7:10 PM Rob Clark <rob.clark@oss.qualcomm.com> wrote:
> It would be kinda nice to have a singleton "already signaled fence"
> that we could plug in here instead of using NULL as an "already
> signaled" value..

dma_fence_get_stub() returns one: a reference to a static fence that
is already signaled.

If msm_vma_job_free() put the stub in map_fence instead of NULL, the
remap would copy it to prev/next as it does now, and
vm_bind_job_attach_fences() would leave them alone. Only VMAs created
by the job itself would then have a NULL map_fence. The check in
msm_vma_job_run() needs no change, since the stub is signaled.

Thanks,
Jiwoo Kim
