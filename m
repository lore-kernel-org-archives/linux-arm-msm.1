Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853549;
	b=AfJchnzMgXTDfUErILy9MJp/zqhL66r5HxIC2HjXi1lV6MoNFLpWE7NVArEXorDt9QEJ
	 aDmvbUsqsZjLQXpuOeA+vy1DSZC92DHy1TvPuWoskZRcNqet7d0oJC7DkgeTiWtiWAD+4
	 yb44sLerDj6v0vtc4HRW1tSkGnROHMgO+PyhVEVO/SElkZVdyFmUip6DFAhjvZxlXFLYZ
	 RNdPseAhyOP8M/MwDVfEZmgfWW+O3A1bbXSVz0pA3XTCe5dJc8q/kqZQIyuhO0NVBYxY8
	 dSy58r2I4/kRSEe8vYRqFBriJOz8kRZyVP06IJHN2e9Y1mgHlzCnbP+4LNRZQWpQ8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CbTZhORTDbVaKUHhMxjyiF0F7pOtBkAeZoHD6r8xkQE=;
	b=g+G5xr9QTLMg9eMXZcI3MUprBRYv7hRr7VPx9jdjOJCIZItatlFoFOEF4PrEBW9fdoGz
	 ZlvMdl/UE4o7B6HCmgjlrlOqsN5mG0kMGB9ATodQhcVxkIocm86U4Kz7X3lQN2H2kLRHN
	 WICxH78dcxnIhIzjP7pIflIBHNqrvcdHUiSiDd/X11mvsuSdcAZoMJndcsQrTujKAmNeW
	 LMi/vxOtMY6V6F3MY8yiQZvWJc+REXi7t/A+d6zhmLFQzR3Fm9cJQBOuinqeVNLUkY8tO
	 smsKWzICoRFOmt00ibfTLkZQorthxyVM2txP+E6anFkIT44vz58nzYZFQRjlBS2jQEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EoKF4HnH;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E929606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 21:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E929606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EoKF4HnH
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso13552541fa.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 13:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853548; x=1797458348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CbTZhORTDbVaKUHhMxjyiF0F7pOtBkAeZoHD6r8xkQE=;
        b=EoKF4HnHm44uVqUE8Ov6MocBksjaY3MS9TAn3K1YBmu3vpvNLUP18ab+ru8j2lAiG2
         gFdP6aLUyz0J05LSfkfH/u2cq62wR0fkTrvGbzzMlVX0BH52WegGXTNx07pJN2k/77eO
         jjOlchF0Pwv+TcxLFCXM0hZeZtqzHHCQgGxekNbGPT3iV6qVMyUS5l82ve55mmkVQd/O
         0UnHrRVGpPRZJW0Ck98G/gqdZ4nrePUo6CzVTIen+j/Y/g8hoyZ7e5SLIvyrdd1iXCi/
         C5NL3ExtcIQjt8MsSOVUN1PjERxW9zltdklLuxcXmNY/o+ezZ28eR2C/tPlCmb6OxEci
         XMsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853548; x=1797458348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CbTZhORTDbVaKUHhMxjyiF0F7pOtBkAeZoHD6r8xkQE=;
        b=QI3rjsBtfMjV0+HfvAU3pR6ge9DTnTn8DNml49tkXYyxOhPCxaTWMNgPV8ec0RV6NW
         Lg+fkqa3eEdroDaA8XdON/IbSpbmLVWPXwVK24OnY/q2N23pwld9LYvCrQw638lrPlZ2
         7anRZ821efANXVB1Y9jHoZX/gXUbDYAI4K0ARXscnIA2jY0TdJ/k4uFenr6yMQJUzQ9Y
         Eu/QluBJBzGNBiL+uaEzdI1ztN0YCtzfeZNSSN3emdenTJueoYqaihDKlFdjxBPYqvNO
         BTtH9laAYfhC+91xV+oqR2inqwvKFeZCfxAuNC/nKARG5kA6uca89LHc1Im7fQ0iYdyb
         zJ3Q==
X-Forwarded-Encrypted: i=1; AL+hErGq8q5m/hSuzqtOQa/lBQbKQ+GPWhhKDGJG0CFH5z9rPuRJosRKK/IHI/wwr9hNeJyUxqgjXLHBXVZcaOpX@vger.kernel.org
X-Gm-Message-State: AB4q+uFxqFne4Xv88Su0gXKQTMmfEvkHFq+PNNHrZ/5Emuk8xeCNfFJO
	gvz2GjS6wAdJAiLKDhd0wMxERgQ8Ah477zXN2taJ74pMEu5A2sr+ff1gMLXyl4Go
X-Gm-Gg: AZFdTZerg0oT7ujMHRPij2p80WwInWKMeg4skv1HPGxG+kg6onHvrSE30tcLqHa7kY/
	BOl6z72a/jOnnPYOue7I+0un2SGV1DD9opKNsjRKDEihRrfy+TXzPdHoaK0XLzAX4zkSQBGkRRk
	ovJ3LPwF7LQ/2xjLh90kyPsllTB7pwQN2qA954IwnCEK+oZCmxsdbI3c30OxzWorG22k//9wIl9
	Z+CfJU9iv5dz6al6TfOpRnWU08zzOoEKIVDjyzW01MOiXBI3agH6sf276NgCXkICcbsFJISR2+N
	mmmouuiwqrbDz8z1nLKgemZI/YgWWyL65XQrfkJDLc0ZTjrSpPzwWCEQDC/xTisFgE5nb7oJJnf
	RXaBd0r1vERJ/CcXa/SgtQv4gRNABnZ5oedmMyPysrYD+DjnTsdOAYo/b7EyD2/wJ2ukFOXoMYf
	oOki+1urqpV+E40J/RmRG+ZguD80+gyjBJacIKYPT/0tuJQ67ZvqOFgVsom6v6o8oMwsLVZ4Trn
	nozQfB0/aRvsiZkpyZ41gDE+OzA7ASxjPGPYExL2mxrg8hogW6lneOyNSyW6MOx8wkC36YnM1ek
	0itEMSW7cDwwymE0hDswZUfyjhJVFfELIn9LODGPE+5vYL+QLUqGYaYfvoMLZeMGNzTYdMu/xM5
	T3URkicC1Fb1j03cqFoUhs/UXIunvKc2OuXafGm4MdSpe0C9lbfc4LLGQKG3p6rYZolxnI9jgZC
	fjr9Y0E6RGEQNZBSJ/ocXhRvmBhHvrtx4Y
X-Received: by 2002:a05:651c:1b08:b0:3ac:dc93:c82f with SMTP id 38308e7fff4ca-3b0446cd6f5mr10006131fa.11.1796853547428;
        Wed, 09 Dec 2026 13:59:07 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04589a6f7sm6787721fa.38.2026.12.09.13.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:59:07 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
	Gray David <3059305632@qq.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in dma_buf release
Date: Wed,  9 Dec 2026 23:58:55 +0200
Message-ID: <20261209215855.4142856-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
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

On Tue, Oct 27, 2026 at 02:42:13PM +0100, Loic Poulain wrote:
> However, any dma_buf exported via fastrpc_dmabuf_alloc() stores a raw
> buf->fl pointer without holding a reference on fl. If the dma_buf
> outlives the device fd (e.g. passed to another process, or simply
> released later via delayed_fput), the dma_buf .release callback fires
> after fl is already freed.

I hit this on an SDM712 phone (Xiaomi Mi 9 SE), on 7.3.7 with Srini's
"misc: fastrpc: fixes for v7.4" and Shawn's "misc: fastrpc: Keep
compute-cb devices across channel removal" backported. Stopping the
ADSP while a FastCV client waits in an invoke with exported dma-bufs:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  Internal error: Oops: 0000000096000004 [#1]  SMP
  CPU: 2 UID: 0 PID: 6785 Comm: kworker/2:7 Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
  Hardware name: Xiaomi Mi 9 SE (DT)
  Workqueue: events delayed_fput
  pc : fastrpc_release+0x30/0x6c [fastrpc]
  lr : dma_buf_release+0x40/0x9c
  Call trace:
   fastrpc_release+0x30/0x6c [fastrpc] (P)
   dma_buf_release+0x40/0x9c
   dentry_kill+0x118/0x278
   finish_dput+0x14/0xa8
   dput+0x38/0x3c
   __fput+0x18c/0x2dc
   delayed_fput+0x44/0x58
   process_scheduled_works+0x1a0/0x308
   worker_thread+0x29c/0x3c8
   kthread+0x10c/0x12c
   ret_from_fork+0x10/0x20

The faulting load is buf->fl->cctx->soc_data in the inlined
fastrpc_buf_free(): by then both the fastrpc_user and the removed
channel are gone. In this test the stock 7.3.7 driver leaks the
in-flight context and the user with it, which hides the bug; it shows
up once the v7.4 fixes free them.

Your patch fixes the oops, but the reference cycle that sashiko-bot
pointed out is real. hexagonrpcd loads the PD shell into a buffer from
FASTRPC_IOCTL_ALLOC_DMA_BUFF and passes it as init.filefd, so
fastrpc_init_create_process() keeps that dma-buf on fl->maps until the
user is freed, and with the patch the dma-buf keeps the user. Every
user PD leaks again, about 30 MB each here (MemAvailable -36, -68, -98
and -128 MB after four CDSP runs; flat without your patch). Gray
David's "misc: fastrpc: hold fastrpc_user reference for exported
dma_buf" takes the same reference, so it should leak the same way.

The direction sashiko-bot suggested works here. buf->fl is only used to
reach the channel (fastrpc_buf_free(), fastrpc_dma_buf_attach() and
fastrpc_mmap()), and with a fastrpc_buf that holds a channel reference
from allocation to free instead, two ADSP restarts with invokes in
flight pass without an oops and the leak test stays flat (0, +3, +1
and +2 MB).

Could you do a v2 along those lines? I'll test it.

Thanks,
Andrey
