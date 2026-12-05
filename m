Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434222;
	b=E8TlG7NrNI9vv4XttP8KI9y9S5ueiWxOICd+BEr67TuKyuGQUo6+Y281c6MFjmjTa+nV
	 uC4Dk1i3BAnLXSrDm5f0YppTGupODbLomzgCph5ywnCSN4ctH9dj7Nq3VcqNJet0KybQ7
	 q0ohuDrfrWbc/PbAYp2Q2RotAs8pW3lUKZCZcwjvenfsIcgOkMYB0sSfco7IxVuLsbAkT
	 cM4miGLB8wrtNrLzY3+TA7bR5MRznuZsVXOcEiXqeMi7+XbaN7GMorJcJBqjVlRK2UPVJ
	 uTstbqlDLgWPVvziVz8JrUh+0XY6FIXcReIKjBSlmFWN9uk3NcrCQLs9hWH/5UAKp8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=C1qJeZoHw7OBK79fsDrNOxVUe4CZTkvf3dVUMwKDog0=;
	b=e5+scuuRFLMMx0EFz8kJMnEZMdAoHHAbLunWygsZiTy0y2r/ngnd+cfatkrjeirt2x4/
	 r49l6RGq0B4KNCSDYtrrhzLs5H+uEkmIP6iHJ4IWcmxtFcCN72QA2GiBoyz/B/9tyq4XM
	 hjCwbIJqh777zMErvjcZAztPlYeM+UOdg/g1tpiHShXiukqmGwFGbyhEJ9+lPv2wAjIhw
	 ojaQ+gFbRoDVCEsTwy2E4SpMX+PHtt2LRLdGywuARAWZk/ZoVolGHDHspVo+PKWY4ShgF
	 DUlbpuzcE3oTIfLcVgg2muzR4VDkMuIwaga67VxTZfFIKn+OsfJfbRB2RxleTu4ya7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wi6wnbot;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD229606A330
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 01:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD229606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wi6wnbot
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so13955655e9.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 17:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796434220; x=1797039020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C1qJeZoHw7OBK79fsDrNOxVUe4CZTkvf3dVUMwKDog0=;
        b=wi6wnbot8Bycw5YGKwpD5Amou7qfO3VY0ZZSdgkIfXrn6Q1zVo30A/d5Gs8890tBYp
         vxt6PRrabhiG5cFBu3BEiGX+1N74FVr+R7ig1+eJbqwbgkVcWhhwZO6C8xXygWS9LqLa
         zwNIl9IYZkMTCQvc6HtUVp8lBQii3GhghOk6ClAjQer0zTlwShk23Rw//TT8rCx1rFPu
         R1l22N7fUoPiDGV6DPLaRP+VM5xF+SMfCL55jsgHa9vRPo+drAQZYBuOiGyjConUMr5H
         EqTQx+nzdppWnnkHNovHSEd3U1QFVcW+N3mB11II8RqKSL5dVg+KoQnrmqM0EACTTwhV
         bXJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434220; x=1797039020;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1qJeZoHw7OBK79fsDrNOxVUe4CZTkvf3dVUMwKDog0=;
        b=2GYBSIddvJ+ioqT6XSSykT95ue/4LNDU2sAC6JMEMQSHPSZFVUl0Pw0Dg/qKMatFaS
         m5L+c7qpn+61Ls2jCX1d6T1jUCGOve6dfsNkyNWKaiI6Yxr9JWAuxe4ynk5vFvD4wXV0
         AMy4TXefEwCnQxRLZ1ILzhE9xypKl7lOnvMH0IdgvoaVH99bbbaAe6y3qG8ZyiLHxLQh
         A4dIiJcLgT+Rl/O/HJza+jCccry6aVd0ffyT5QjfZHivHZ5ljozr5R4TLRh+1iI763xF
         OyHNVtPQogEV8QpO6ksvjinSIZVF7gjasPnmkB3MpT1rq1LQXBwFu5KmdTBGUvAuoZrI
         wfow==
X-Forwarded-Encrypted: i=1; AL+hErFIMa0nmVfSD+8AsIAy99EXyKiJ2oamxhuIwKWeqaYRS0gIS7N2HdwZeSKc14lPKctjFLjQCYKaAhLTYOBI@vger.kernel.org
X-Gm-Message-State: APuU4Z8gMVJZUWKg8DY/BHQa7CWNx9vPDWUPsakfwwy4W7E22MnpgC3I
	rbmZt0hoMJFyfvO66bvxB9CiNjcgxzyijllJ17yJtstnMJo5XIWKi9Eu/F+zGyGCaes=
X-Gm-Gg: AZFdTZfkmoZ2YDc0L02EQsq2OqHDgCrFoxHjnf/OXua6qU0mesjDlpSial61OJmnIuA
	FBaOzZrAtmb9IO+BARDm9nJkp79R8LOJuXDHU7m7HdA5AvZyEEcc55H/47yXAGoDZubZSb42Lf5
	jg03iKD9RJpIlN8QniLS5eRn3vPqMnNpuwQCmOwLheZcL1ksx02GJUDVoxM7atp4FPJhe63pmVn
	6MLokWdc1Lk8HOoIkVpFv0vNvRuXl34ce1F65w0guA7dv78+gqJBW2wKZwO36yfMQf1DgslWqEY
	gcSIkUnKvhmSILmZJ1WDix7AG8+XEyuRGAm+VDAjGRTpJxDB1b1nt46g9CmpuQ8l6gvZhwl3neZ
	9IKdFq5X6jkO7g8ixxYb7INgvfmIc4YJrtTOj6kWfwDLyV5it4WP+Fy6+DYOCzUVOPBezSbAsJd
	Z4zQQfoKz+BA8mtfQLoCbsgr2LyIaWvUgKF3Qh2HgI7joQKwHFw/VWZJ24U/JrEzORSgjh9600h
	ENqcHx9upK+JbFhbVTDZgXUqNOLfgaOoOqbuXIftOUaN9uyT8C8nJ7mdTs3Q4JTXFT3O5Bys6Yo
	Qgzk/Qbt/8QHu9yO+lR5SG3feyjCsMQJt+rHuPhsCg==
X-Received: by 2002:a05:600c:4692:b0:4bb:a5e1:7257 with SMTP id 5b1f17b1804b1-4bbeb8d0d50mr64142825e9.33.1796434220244;
        Fri, 04 Dec 2026 17:30:20 -0800 (PST)
Received: from [192.168.0.167] ([51.37.159.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac2afsm96579745e9.12.2026.12.04.17.30.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:30:19 -0800 (PST)
Message-ID: <0686e307-54c8-479a-b31c-452c08ce91ec@linaro.org>
Date: Sat, 5 Dec 2026 01:30:18 +0000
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
Subject: Re: [PATCH] media: venus: venc: avoid modulo by zero when computing
 B-frames
To: Shirong Zhao <shxzhaosr@163.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Cc: Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <7yK4V_5w_GpbM68N3qSQIxr5uIGt0iGRwvrEeUhsQeCvlpB1I2KIcTgCumLlmmJwavDsk-AhtEqCkPEJckTYzw==@protonmail.internalid>
 <20261205012440.140-1-shxzhaosr@163.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261205012440.140-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 05/12/2026 01:24, Shirong Zhao wrote:
> venc_calc_bpframes() computes half = (gop_size - 1) >> 1, then starts
> b = p = half and runs
> 
> 	for (; b <= gop_size - 1; b++, p--) {
> 		if (b % p)
> 			...
> 
> p decreases by one per iteration while b increases.  For small GOP sizes
> p reaches 0 before the loop bound is hit, so b % p becomes b % 0 and the
> kernel raises a divide error.  This happens for gop_size 1..6 (e.g. gop 3
> with conseq_b >= 2: b=1,p=1 passes, then b=2,p=0 -> 2 % 0).  Both
> V4L2_CID_MPEG_VIDEO_GOP_SIZE (0..65535) and
> V4L2_CID_MPEG_VIDEO_B_FRAMES (0..4) are user controls, so userspace can
> trigger it through the V4L2 control API.
> 
> Stop the loop once p reaches 0; no valid B/P split can have p == 0, and
> the existing !found path then rejects the configuration.
> 
> Fixes: 8fc58186bb41 ("media: venus: venc: set correctly GOP size and number of B-frames")
Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---
>   drivers/media/platform/qcom/venus/venc_ctrls.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/venus/venc_ctrls.c b/drivers/media/platform/qcom/venus/venc_ctrls.c
> index 4d36c44..49f3d62 100644
> --- a/drivers/media/platform/qcom/venus/venc_ctrls.c
> +++ b/drivers/media/platform/qcom/venus/venc_ctrls.c
> @@ -40,7 +40,13 @@ static int venc_calc_bpframes(u32 gop_size, u32 conseq_b, u32 *bf, u32 *pf)
> 
>   	b = p = half;
> 
> -	for (; b <= gop_size - 1; b++, p--) {
> +	/*
> +	 * p starts at half and decreases by one each iteration.  For small GOP
> +	 * sizes it reaches 0 while b <= gop_size - 1, and the modulo below would
> +	 * then be b % 0.  Stop the loop before that; a layout that needs p == 0
> +	 * cannot be satisfied anyway and is rejected below.
> +	 */

The commit log is enough.

> +	for (; b <= gop_size - 1 && p; b++, p--) {
>   		if (b % p)
>   			continue;
> 
> --
> 2.53.0

Once fixed.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

