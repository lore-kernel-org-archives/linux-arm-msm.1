Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818948;
	b=SdINVgT6/RQeTdxS0hyrXvVl9P9x/LBDmh90Tf3hg2KUQ/oSXImZVkfxa9mdTbt4nwYR
	 k+3VBPqOTOvJhyOJZBetMWqVvaDINem8Kf+HKsc/quFbdlUL7zY2cRwVgl1qXMtA25JUO
	 Fik3B4z1BcHurpix1x+VnCM6aweebflhVvzlu+CxRzu3+Lx84oJAkV9En+EyOMN7fWK16
	 DBq9nMK1wHiSCd8j86/Jirme173dp4wLYGbw+QhJgND5Af1aiYtfvk8BzaEyupuhSKa4+
	 zzC2X6Dia/qSK/oPxNVxWti4QcAuZ6GyQnbGO1f7wmoATK7Zfw6zdRH3AilHE+5QgiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bd9Z9XynVjbT4NQMX2sdL1H57yqD4tfTrlLx5SPPfIU=;
	b=TNQmS8Vlut7pqrVrt3qs0vUAnHSdP1Sx7v2MyU4dLnGhdEKxqgyC9n3XMfAjdcuJaKNL
	 vmkcYyZaFMn3ZWJBkfVZo/XsXdv1BXuZ1Ez7Xy++FpqzXofcX97hRE6Y+YcBPGdRCYPe2
	 QvLYZbiFEsiqrQX1ekcGGk8BFMhidWuU9AI/DZhgoRoTLErwCu5fMTcPXp8w8yaMF66Ue
	 gkexj7UZnqT3yehPPBxnKP48UnsYNqX6PWHiyn21om0S9c6YUPGANC2qHMuxKkMqRtv8G
	 LZws2NOVWviZFtYyrTv5o32WwJyUqFd2aTi4hh9Q8y7c+lZh2j0mGlN5eDXZ9NinAug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVJacx65;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BB0606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 12:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BB0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVJacx65
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f2f2edb19so91922285a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818947; x=1797423747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bd9Z9XynVjbT4NQMX2sdL1H57yqD4tfTrlLx5SPPfIU=;
        b=gVJacx659H0TxG3prY5ymCkzT628xn2QKMJILz8CkAKcdfl2vaYOVvcc3Yb3zRHa7I
         XAr+uCh32onr67uIBNBzvIPHzivmCxWhZh9Ow+z8ec5DHONqce1+YHhwB4z2OTrKhPz9
         n3MDR0DoZohls+WFgqPy5ue/uKmI9wGXJrZWwkU8ThBkG+gGbMe+xivbXg/dHRzEnRmQ
         ZtpAbBXsuLdPunOF4Ur0euhtncxCbjutkF7MQX8VJ30vFqNAuIamQ08AV6OeeSYPVkrN
         sv9lVPNQaS+F8ynjuWupJaQap20fxuMf1MMvll/IK/R1YjYoBccgJCoJtp1OSfjmdp3W
         HLlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818947; x=1797423747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bd9Z9XynVjbT4NQMX2sdL1H57yqD4tfTrlLx5SPPfIU=;
        b=cJxhJdLT8KqmLoV23KFMxByeYrwVTVfpDECFCV1AyGyL1eS0mHZJrFYszE6xQvUD/x
         O/VuDtZFlBRRXWbcLohKc+IIBDg00A7SnQocBXYpudpkvOGixOs/dbyXLOW8jEXdP/F4
         v1PleTHoTp6CfD03ESi3MdmLRj7dwTGyBPTCUUs3GfIjwjYW05XG5bDEKhSHnmUMwZQm
         NnSD6S+ymTPj5iPvyEw8voMb0o8BRhh/+R8HOB1zDyeHg+a6Rpi/1YSNOQhrQta0bhn2
         Jt/6xahCx1BqnkQUUAGNUC/A3EScXjGPTCM+4d7K7FbZs48QI8YEZ9QgfhPivArqOZ3i
         5M8Q==
X-Forwarded-Encrypted: i=1; AL+hErGQmucikOv+kFM3CRIjUpWpEakEwblH3h3QhO6mxEQzRmPvy1B7c4JSAkwtLUu2fCYbfxbuiKGnlhIqJIeN@vger.kernel.org
X-Gm-Message-State: APuU4Z8jQlLzJf+eSWCGm+n9KQBAyUMG7gjUhxqRRn0M+++qW6px8Dt1
	zbqTbC8GRBah0hB+o76ivuqKaVIalURRsK8SUYtOG033YWBvOr3Zc/plbZFgD08TGxhScTvo
X-Gm-Gg: AZFdTZfNEDvWJgvUJucrejN7lROmsmPaOtoxsygL4aO8eQiF5Vj7To/NemEqU1Icfdj
	7jCfg1CDn9TsiGK9L/p0ydTuhont/6sePgrFzk8RvdQBUFYGfUevPFPeHOeDK0UtNufcsj+k42F
	Od3ehL/5VsbfD2+oyrWw3xLhZf5iSvPioOGQ0d3Bd/A2Q+hmUA9sgcZ1s+u3ItEk7Jx7eGCZONC
	0Gi/JNgm0OT831HsFaNwUBysap+6uEaEHJhb2AGhja4CelOdFek89r4s9Zs2YtmnLveaEOHSPYj
	c76O+GNeY3CqTDlHfFlf9ehCrkcTbkmlhRzkBeaj6ZIC7BCWA0LLuWE1VcWXdAqBSDbuX9QJRoQ
	RT0Zgqi8fkqwbthPMlRjQ9yWJRF+XE0pcZibygtyyzKoeYQPWsYcTcIPqFjWvl/sarlf6XSsW/n
	AkKDCBCuc66f37n0enfXS+81xmcvCm7VZvgrABftJgezIXWV5xjZVgiVO1awjd8u+izNfJ1vcul
	ZLJLAho25RneXkBPICeNSrQJFrJx+KIjPM+5REIBHhEW4V3N6zBcsOpaRB5+/cX4PoQ8AnRD1xV
	6yuBUwbjW7/Zto8C/cwq4/lLbOuXKxzvc7t/AR0VS75q36Gtb4yiYHISCpDIt0dbVf61IxFCLF6
	Iafxnj0l8rr5eZkpAz8UVCcpVoPCgi9ucwvtMNIhWExeN0CEz15ZwON5p7dKFV5J+AvaxRu4SbL
	wZhSiqDZjMvyEE3Pfkv426iQ3VCePdIbPRBdhEVuz/QroA8JVKWAlx40aMrhEXpImwqwipp21FW
	JdtiGRk0q0d8kx3qRPI3wVkfaJ8x6bJKwXW2jfgCKSrLA==
X-Received: by 2002:a05:620a:3710:b0:93f:22f4:f0cb with SMTP id af79cd13be357-94ac2e846c9mr489287785a.43.1796818946530;
        Wed, 09 Dec 2026 04:22:26 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:75fe:a534:bbc2:8c07])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm166046285a.6.2026.12.09.04.22.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:22:26 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dp: don't fall back to a link that can't carry the eDP mode
Date: Wed,  9 Dec 2026 07:22:25 -0500
Message-ID: <20261209122225.85723-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <1fac09a5-6f30-480a-a988-930202ad5d17@oss.qualcomm.com>
References: <20261115000021.78869-1-jesse.casco@gmail.com> <1fac09a5-6f30-480a-a988-930202ad5d17@oss.qualcomm.com>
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

On 12/3/26 8:33 AM, Konrad Dybcio wrote:
> On 11/15/26 1:00 AM, Jesse Casco wrote:
>> +	return (u64)pixel_rate * panel->msm_dp_mode.bpp <=
>> +	       (u64)params->num_lanes * params->rate * 8;
>
> I take it the 8 here is a BITS_PER_BYTE?

Yes. After 8b/10b, rate * num_lanes is the payload rate in kB/s, so the
8 turns it into kbps to compare against pixel clock (kHz) * bpp. v2
spells it BITS_PER_BYTE.

>> +		 * An eDP panel has one fixed mode.
>
> I'm not sure this is precisely right.. Dmitry?

You're right, it isn't: this very panel has 120 Hz and 60 Hz modes. The
check only depends on the mode being set, so v2 drops the claim.

Thanks for taking a look!

Jesse
