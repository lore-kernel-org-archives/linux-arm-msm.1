Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064026;
	b=tDOWLr/qchbalRl1nFCkz2MIJ6qMmC3qx3JYSbFiEnAvAjIqcaveCqCtddSAF9sXApwH
	 zptOYBulE9nomwTq/FB7tOa6xn5ORFgKF6B9BBRMViG11LxTaCdTRfk6IRZ95lvasAvTL
	 UuukNwY3aEy3l8+4B91+8wvvQFaxAEt4BvNn6izq4rvvZrFap3gPeZmxnbzyGmUJSEGXa
	 BIm78f7nPiifklzMqL7nv4mh51BHUrTRO25i+FHSSRS6+zGmR66iODiLFHRyK/h6Ebdq+
	 2qhykXEPpLnGbqXbKIjUfgP+DCg5tdCr5Iec1CmrCQBFwUfrI/gbZ1cvs132D26ovHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
	b=Wcecri7KfLbFwS75rDtTEBe4p3636beHFuRdaba9Jl3VB0zVMRE+8R3wnpi1JAnngWiw
	 wIAXBmtn/dOqdxqryCPCpHMGvToTooqBupc2s41dZX4hOgkhNIC1eKQT9vMl2q4k4SLvb
	 ipoblIpNbiXCw3V0RRT9ipxlsgOcPiF5I7itDmpHzGLOzIZANEglpifKEHx78M141Aq68
	 DgCvnfKViK5VDA4eTp+0Ckz27V5WvdzHJwJ4X2K/lSmv39g8+BBZRYGD9On68QR/5GAkP
	 JT+LSc6ya29cdg/qedXX4bDYlC0oFlVUA2aeucpTIlKd3Z6z/5G7xGyk8xVTwkfQo/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I3KvnPKK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EE7606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 08:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89EE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I3KvnPKK
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4fb5d96b3so18658077b3.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 00:27:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797064025; cv=none;
        d=google.com; s=arc-20260327;
        b=gkDqm8SLFO/NXLBvTAUBWznNjTjFoS9eAlcOwaO6Ia1HZwgoq3fe17FQw74LNKh6QW
         UqmdngbJa5YTqu6pfQSB4vTNtnJa4S0gIg9oms9ppARcPPlc8XlWOPAt+NNKAFuGDxRB
         QuCakU7qp2wIy/PwI6nurjfFhjp4/GiiEgrlZ9P/P43bm3srJiWrvfAhGauaDtZNNqFv
         2Og167a8WBIiTG+iErku0hlxcfhf/I72pkHOW7+GtbyGd+cHCBemxJM6zzjC6IGOcZ/a
         Wiq2oGiFmiT6KYRpRUhSvAaTgk2eg+w3T8/4UQ0DN7Kw7gYPKYhB+523HnktFFQYCMjp
         36Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
        fh=ym/zgIwLEmDSV7wUTyGe/BiQcTvvBdvMAS+Z6NvpN9U=;
        b=DkfYV2lmJTWL4GmqiBM4m1DcWLF1prEmc/Kuw7XPM9mCFeZzMKGNJsw/tknvdawBQL
         pa8vsLm54ECJ3co6bUB35o+X1aU4Gt15Dfu2msh/4FcsGy6bjcb34lm5x1wePn6hrn8y
         gtC1/oTSrGHpy7Hu1UvnA9T1PBPgKCdODgQ4m9iZKUpkiarrXEs1jfHsCHwojj8THA1B
         rvpFaQ3t27VYMjoH4tOuZhOnAfEhZE4FOEwd9nPtKmcDgnSMmZiu3xvJXxu9Y6rTl+wf
         Ilg8NAi+usvxbTe2Xn7XlTPccMrp08GsK/pf8bewPE4Lt1W9feve7+g1uSSD2RQjxBhw
         /w5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797064025; x=1797668825; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
        b=I3KvnPKK8eMGNEHZtbMbR0h92X6DJYL1sx1a5lvxibirsy+kovdieMTpwb8V/hu5YK
         vrNZdxdxjSJNXtrh2Wz6wuMd/n3Mi5FGXNioAZwszYWLT9Ps9MXtJAqlWdXuC/S2snxV
         4AyAEDbp9XGN8MuVXO1hmY6lva4vdsnAM1945PA3xfTOnl6kRcBFG+pkv+guiMq1hYAc
         XCQBFqyRfnUsnVr8yZlyBCCVpEzIjlvo+Bs/cNsyKcNiIE/VxfDx+RKBuPovH4rO7sNl
         fyr5gTUeuIJTr4w9+3fA7su7/u3ycgUFYNM0+X2cNPdGdj6gIqWtxv/v2MXyZON/JuAY
         sX9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064025; x=1797668825;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
        b=aJso6yvJmOvIedEFHKMPAEN7TFZ/KxHij3EDNvGNDh/AeuD0BbFkPbCV7aJyTMpCUi
         K2eF96J43LrUpqMXFCv1JoICx0zieIl23Jle0M6lt9KtHO3PgQKcBHnWWau4VAk6WwoL
         2PNOoqvtrmiJyk9wFUZNVTik+qBmTo+Dp6L9FGYrSyGWf83CmJSRdmg/9hnHW1dE4gGM
         m8EuCBB83rcqDXN8J/bHFC5CQ1B5pvwWmkoPWcsfPIPk5zRNan3KPZ+xQUNDW9FiTGJX
         PaKMF3sFhG3M2vgqR2V46U3TccN3dHdiSVZ1Rjy1sdZKlcVo4RvbpzGgI0v3HgKPtnLV
         hkOQ==
X-Forwarded-Encrypted: i=1; AL+hErETJHKbYt+AV6cdmWJatLMDg13gg0kxRcHGa/865Nvd0aCo/ahymik7ndYm9kxH+/ivKZcxrxRyAnYbMQ+M@vger.kernel.org
X-Gm-Message-State: AB4q+uGNOAoPVT+I4pmAwmZagGiEiF48VpkN1IDS6xLM01dQ9aEB5oZM
	lO438GQDWCsChvo582BIg9rTcd/7SXvzd1IUdHBYVjbUnHxTRkDeThgewKa8PYxA/KZK2RQjbK0
	7DUge1adSTFBQJVISVwKdpLI/GS5BTvoylrmVAvdSIQ==
X-Gm-Gg: AZFdTZe924JuFgwoUAeOzo77WHBleGyKtIPqV1ogCTvKlRLBXgv5zN98O1bxnPPlR1R
	aJDzkys5Txi1+JkdZCDqYkHRyyZMHdSSB4LTp7qN/xOxqtu369oqOpKrnN2wWDgzVsfSZPaFQEA
	/PrzOBn0kIf9dy/fkxAHjWZiGyho0SKbgH3EFQcUeEJseDt6Ykdy2SG2l7Ij1KADp1GkWrGrJ13
	KJNmJhq+9mvsXdjj7Lb/jlT3G+/uCDvM81O2H+XBmAfRs1/Ktx1+dT2CZvKivo36iPuGZStIQHH
	+zM78mcb08QQJOPWnRNLKETjUaoxwLBTEVujg1ttgfhI9ZMVfEb9gEI0xpF64xpbZhYTeMorEtp
	tpxxbd/BymnPadmGwACO1BUeWtprEBG7C7j6DT7N6wA==
X-Received: by 2002:a05:690c:6989:b0:873:5c6b:a321 with SMTP id
 00721157ae682-8b76fd70ab5mr6105157b3.27.1797064025404; Sat, 12 Dec 2026
 00:27:05 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
 <20261003-dpu-quad-pipe-fixed-v1-5-6a6a00917b71@oss.qualcomm.com> <e98e398a-6260-48db-8755-55d1f9498d61@oss.qualcomm.com>
In-Reply-To: <e98e398a-6260-48db-8755-55d1f9498d61@oss.qualcomm.com>
From: Jun Nie <jun.nie@linaro.org>
Date: Sat, 12 Dec 2026 16:26:54 +0800
X-Gm-Features: Aa3M54oQA-jPclfEAu_VFwCNTdz1c4qFdUeVRPdGfED01a7Qlk3bsf8Z_mEbcpw
Message-ID: <CABymUCPV2BLLcpBrM=KKjZnmKhO-nbUvGhztKfq100H6ykd+kw@mail.gmail.com>
Subject: Re: [PATCH 5/5] drm/msm/dpu: enable quad-pipe for DSC and dual-DSI case
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Vinod Polimera <quic_vpolimer@quicinc.com>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > +     if (topology.num_intf == 2) {
> > +             if (dpu_use_virtual_planes && caps->has_3d_merge &&
> > +                 !topology.cwb_enabled &&
                          (dsc ? (caps->dsc_count > 3) : true) &&
> > +                 (mode->hdisplay > 2 * caps->max_mixer_width ||
> > +                  mode_rate > 2 * dpu_kms->perf.max_core_clk_rate))
> > +                     topology.num_lm = 4;
> > +             else
> > +                     topology.num_lm = 2;
> > +     } else {
> > +             if (dsc)
> > +                     topology.num_lm = min(2, dpu_kms->catalog->dsc_count);
> > +             else if (caps->has_3d_merge &&
> > +                      (mode->hdisplay > MAX_HDISPLAY_SPLIT ||
> > +                       mode_rate > dpu_kms->perf.max_core_clk_rate))
> > +                     topology.num_lm = 2;
> > +             else
> > +                     topology.num_lm = 1;
> > +     }
> > +
> > +     if (dsc)
> > +             topology.num_dsc = topology.num_lm;
>
>
> This may not work for Eliza, which has 4 LMs but only 3 DSCs. Should
> num_dsc be derived from the available DSC resources instead of num_lm?

num_dsc shall be aligned with mixer number. To address your case, above
condition should be added to make sure DSC resource is enough when
quad-pipe topology is decided.
