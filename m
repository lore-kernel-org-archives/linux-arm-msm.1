Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030490;
	b=SUBVtc9PxhRCEb9mzMxsXtKN4feYG5RpJwDvXKfUwRlVlA/50FtZHPXlb7d9obob/WJg
	 GW3ikMaaEuPytBpnoUOhlfSAU0sFDi5Qyb8KvKy8JSGCCm5Kbt81hmokjowZwrpU87aGM
	 qfoR2yRXlArO1HYgn+NeZrz90Kdheg1CAqJoXGCnnmrj7rGEs2vKW89qWQfX11Lwuazmd
	 /AV1G2A/begwS48PQIYfr8KE1DWo7zl6ETH3ldnd5Q414O/EskWGQu4/AJgJRH+ErnHcq
	 SJbiHL3UczUMJHw5fLwAj31x28RgzLwDsdeFRduH7j0VDModuU3KcIzLWVj5ASokolw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PIL2BT/MQ2zhbdWocdZ8/fa4YasptX4VTZVlOio8juA=;
	b=YmJnKLXuEn7ALYKn5bxgoJ26MGnT7eYsouFnCcFk8Kp7YODY3IbTUu1V2oLdbrTuxIFl
	 grsW98yVybMNOIrwufx//dLcqI79uVqkwb6I++Ysg+Ri9IDGK1IX7VsyAwEDah1xUH8rO
	 O7C4mfE223fyNEnfBMbquyn0HKuJdPSUmjGG4vhjL0TBfpxQmrKX+FBcZlKYyt4eRCJO3
	 Wv+s2F/MY9n7xRdr2w8q51dCIIIPU0AyQQQ3lmuYZUcB9KY5Hc+X5Kqb121sFGnG05Ycz
	 MC4RnWTlp3OvGvUpX2PXCkiwKHACMHJldX3kQLesEcs2BNRM8rHvm+tTG5MN2bQmPDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKNGQ5S5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGwjcB1r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664D0606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664D0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKNGQ5S5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGwjcB1r
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7acYC1461744
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:21:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PIL2BT/MQ2zhbdWocdZ8/fa4YasptX4VTZVlOio8juA=; b=NKNGQ5S5egnSb1aa
	EifKBOqOHb1Oegv24ZVIqp3Xuc1WD+RUWIaY3gycZNT+gB2Q1kjddV+hZyoB/5GX
	cXC005LoiF/SyVi8xq4+5siD81RF9l6nyqkQR/nLwxgaXIk48LytlnOUVAa7xJb7
	cl/MOoqc13UEigQ5j61S6iTQfWKbbQPvZYGq+ocFycE4GcybZYUMTWNPFWnqT6LI
	B0r0jnz+6X9QD9AA0q8TAEacnFvJyfhgvd372AraSDz0hYYWIaxWiNdmGTfyYTlZ
	IUFY/sKceW6l1p4GzPOgliCAbVeWkVDHCBG3yc0kgWfueZT7wb3/uqMuvTemRpFl
	dmwG7Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfre99-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:21:28 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a05a4396d2so8131532b3a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796030488; x=1796635288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIL2BT/MQ2zhbdWocdZ8/fa4YasptX4VTZVlOio8juA=;
        b=VGwjcB1ru0pDzmXokzmdHybqN0lVteg+JvQAsFNiw7fV4ruiFopSYKHh2EC84ZJKST
         9KZZm+i6JXsh/wayCaLT4UHIomYR6EAR/OjGGH4xU+vhEXMTO8mdPccV/VU3Mz7I5kZj
         Dd8AhLgLk2nXVhld5aae0/Cz7e6GaX8LmP6ahI/Oi6OOpiSzKVXnOwtMmPyyUeKF7gFK
         89m6vyHYgmoox/PqQg04IJfv0f2H+cmZiDZHMvtcbpYavqlTnOE/aN9aE56yVCDTUqjp
         Ci7SJ+z2lXS6x7/j7CDa/QdWSgaVlW61aIC+QN8Y+d6yVbCNZeSMadJF6udxe/HV2tw3
         4JPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030488; x=1796635288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIL2BT/MQ2zhbdWocdZ8/fa4YasptX4VTZVlOio8juA=;
        b=SrNs1JB9AxvQ8j3SJBIWJPQym9E90js/sc/27QOUbcklNGkEyMkLXbZQDTr+YZUJfv
         Hu9oA4SHwXwjhbt/wg38FLwk4gFvDytVd2KSJxLXMdB3q0WxM+ura7ojUw3uBAkrbToQ
         Rdnj5g4DjKtP0pEAaQ4ZBh1enz9HseVPQienHAWmJsEz6/Fbuo/teDDWU3dxzSFyBRhz
         S+X1wdXpuUhQS2qhkzXm/YCUdWg8LL79MGtXMZL+RzbWQ6YXL3YXpBSfJWdGfCAYl9Rv
         eyHXPiVi1aa935FSbOa33aj1sdRVqeyiB9uM9wAycWHPYu1yyfd6mFKEfCKAQb71X1yp
         c13Q==
X-Forwarded-Encrypted: i=1; AL+hErGy+peMYnnrgJp28B8svfCGeaLrotPvFqj9dOvwyw1zh6vD/lSRMJ+970Zc20He412bdGFPRTAwdtfjeI7o@vger.kernel.org
X-Gm-Message-State: APuU4Z961oKbp5Epj+jl9SuWbUdr/H/8T2Kk67LLU+aL0JPeqAgGHmZy
	oJCbi8GOElNz7ya/UhLofJSZsHqau+I87ZjZtpYZvWbZfnMOs3WavMIdd4G7sJUUaaIcWxKZIQZ
	WgOj5zobRBtLHA1Le2GnKKhRO9HjiYUAFvOW31YgGCsrZZvsV3S+PIbI+kpWYtw3pNzL8
X-Gm-Gg: AZFdTZd0RTUP76rIBgtWMb4z/2EdBaCfhJFFZoSPIU3A2PJZxNJ0KBehl1Xev6yFGaO
	2f0fWIDnqnrRGmWP85JWDXvtWIjxkOGwX2WGCdtBu1YL4I3a5sl/ZSzNDSqbUCWoFs2LVxPVGhr
	oY2FF+nkpYufVKLh/o31gLLN3IHbEbxkARcHzNP8JcluJA+yxXJ/prEKGtp9sTZAS4Xchmac8Y9
	is7mu0QblZ0WcrUTu7FTBF1ZXyAxK6XYSmkbagrqX/o0927LoqcTk1Reu3jcv7vx2EiHgzx3Xg1
	7JZuxScHRh1KU+P8Hs3WyUbwLNsG7p/ay8wj+PsIG/VLFmKDPJRFk7Rygt27iLc48kWCKQwPA3B
	zepTaIq0hYXO+hji+b7pU1vI2hwMtoIW6SHnU4U1uBC2NfXYLJ7FX+alkogX7Tm+Iovd0mbI+4h
	DlNA==
X-Received: by 2002:a05:6a00:14d6:b0:89e:71df:d6d5 with SMTP id d2e1a72fcca58-8c87bcbdc8emr30676749b3a.10.1796030487619;
        Mon, 30 Nov 2026 01:21:27 -0800 (PST)
X-Received: by 2002:a05:6a00:14d6:b0:89e:71df:d6d5 with SMTP id d2e1a72fcca58-8c87bcbdc8emr30676705b3a.10.1796030487061;
        Mon, 30 Nov 2026 01:21:27 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c228sm17192195b3a.10.2026.11.30.01.21.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:21:26 -0800 (PST)
Message-ID: <99ca06cc-7f3c-4791-91c7-3ac6105864e4@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:51:16 +0530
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
Subject: Re: [PATCH v4 13/25] accel/qda: Add the invocation ioctl and teardown
 on unplug
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, krzk@kernel.org, rob.clark@oss.qualcomm.com,
        jgg@ziepe.ca
Cc: lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com, Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>,
        Ekansh Gupta <ekangupt@qti.qualcomm.com>
References: <20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com>
 <20261102-v4-v4-13-88f2f24a5f0b@qti.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261102-v4-v4-13-88f2f24a5f0b@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX2fD5n1Mr6igS
 KVyzSSArSynwaO1vISzIGhsWyImYU/xpT4Id1ElFqTweHX8w5cDw1ehoLVdYiark1RG+o70o46u
 tNMPo/XogJW8ycsVPN1kiT35T1sg9CQ=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d4018 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ilmPHFpW7W4Gngwq7DcA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: VtVVTuJnxYD6CVLurI_az0nQa4BquCjR
X-Proofpoint-GUID: VtVVTuJnxYD6CVLurI_az0nQa4BquCjR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX/KtnwA78KMaq
 NSCfQsLC7budQKl/zqd5mXy5mZhbNA3Kh1HMWdDlzUpuDoaLHFUfifE3VoX8dN6dJDeAR7wktno
 NntrVSOZEmp2mH9p0rwHnHHD3Eob4/Oj7RNyWGTnFx2+iUtlslv7Ed5ckXEiCTw7q5AlXfQGmbZ
 jeMMIxV8KUoP0Me0GLKY4BAwmTVo4e2UbNgHemx6i4EREq8VHt7p0ZSyx4XkJ813SG30LYZFRrD
 ROuIEGxtEtId7HrVmapXVi/p8N7Hv9ZUSWBRdzaGPVQjLM68UVYGXxJnZofTavhjdAJky7dBZ3F
 lsVrRQbMIySjRbzlU93zeY+nmC2drC1zyHlOazZYfvhQ6XNyVw2g2KQxeaViLP/fWMhyGNSqvh3
 fmZLVceu/QFiVDq+JzlmBi8K/OUPvbiDTjZYw+5s0k0fTjhdQ3Wf4feC5ptZj5U+EvgpukMhVSS
 Rwkyk3TKLR+oaWzCexQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300037

On 02-11-2026 03:51, Ekansh Gupta wrote:
> Tie the invocation pieces together behind an ioctl: allocate an
> invocation, take its arguments from user space, build the payload, send
> it to the DSP, wait, and act on the answer.
> 
> The wait is interruptible, so a DSP that never answers does not leave
> the caller unkillable. An interrupted caller drops its own reference and
> returns, but the invocation lives on, because the DSP still owns the
> payload buffer and may write into it. It is freed once the DSP answers
> or the transport goes away.
> 
> When the remote processor goes away, invocations may be waiting for
> answers that will never come. Those waiters are failed with -EPIPE
> and woken so they can release the buffers they hold. The flush runs
> after the device is unplugged, so the response handler is drained and
> the flush is the only thing completing invocations.
> 
> The flush drops the reference the send path took for the response. An
> invocation that has not been sent yet, or whose response has already
> been handled, does not hold that reference, so the flush can drop one
> that is not its own. Both windows are narrow but open exactly when the
> DSP crashes.
> 
> Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
> ---
>  drivers/accel/qda/qda_drv.c     |  1 +
>  drivers/accel/qda/qda_fastrpc.c | 67 +++++++++++++++++++++++++++++++++++++++++
>  drivers/accel/qda/qda_fastrpc.h |  2 ++
>  drivers/accel/qda/qda_ioctl.c   | 36 ++++++++++++++++++++++
>  drivers/accel/qda/qda_ioctl.h   |  1 +
>  drivers/accel/qda/qda_rpmsg.c   |  1 +
>  include/uapi/drm/qda_accel.h    |  3 ++
>  7 files changed, 111 insertions(+)
> 
> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index 99bd37fca438..7d44342d3f67 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c
> @@ -110,6 +110,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
>  	DRM_IOCTL_DEF_DRV(QDA_QUERY, qda_ioctl_query, 0),
>  	DRM_IOCTL_DEF_DRV(QDA_GEM_CREATE, qda_ioctl_gem_create, 0),
>  	DRM_IOCTL_DEF_DRV(QDA_GEM_MMAP_OFFSET, qda_ioctl_gem_mmap_offset, 0),
> +	DRM_IOCTL_DEF_DRV(QDA_REMOTE_INVOKE, qda_ioctl_invoke, 0),
>  };
>  
>  static const struct drm_driver qda_drm_driver = {
> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
> index 2971f2f9461f..3a1959e2c53e 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c
> @@ -10,6 +10,7 @@
>  #include "qda_drv.h"
>  #include "qda_fastrpc.h"
>  #include "qda_gem.h"
> +#include "qda_rpmsg.h"
>  
>  /*
>   * The caller owns the returned reference and must drop it with
> @@ -484,6 +485,72 @@ int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *
>  	return 0;
>  }
>  
> +/**
> + * qda_fastrpc_flush_pending() - Fail every invocation still in flight
> + * @qdev: Device whose invocations should be failed
> + *
> + * The DSP has gone away and will never answer, so stand in for the response
> + * handler: wake each waiter with an error and drop the reference the send
> + * path took for that handler. Each waiter then tears its invocation down,
> + * releasing the buffers it holds.
> + *
> + * Must run after drm_dev_unplug() has drained the response handler, so this
> + * is the only path completing an invocation.
> + */
> +void qda_fastrpc_flush_pending(struct qda_dev *qdev)
> +{
> +	struct qda_fastrpc_invoke_ctx *ctx;
> +	unsigned long idx;
> +
> +	xa_for_each(&qdev->ctx_xa, idx, ctx) {
> +		ctx->retval = -EPIPE;
> +		complete(&ctx->work);
> +		kref_put(&ctx->refcount, qda_fastrpc_context_free);
> +	}
> +}
Our internal security review flagged a lifetime problem with
qda_fastrpc_flush_pending().

qda_fastrpc_context_alloc() inserts the ctx into ctx_xa with refcount 1,
owned by the caller, before any message is sent. The extra reference for
the response handler is only taken later in qda_rpmsg_send_msg().
qda_fastrpc_flush_pending() walks ctx_xa and does an unconditional
kref_put() on every entry. If it runs while an invocation is still being
prepared, after a failed send, or after qda_rpmsg_cb() has queued
put_work, it drops a reference nobody took for it. That frees a ctx
still in use by the ioctl (UAF) and underflows or double-puts later.

xa_for_each() here, and xa_load() in qda_rpmsg_cb(), also use the ctx
without a reference or lock, so a concurrent free is not excluded.

The trigger is any rpmsg removal (DSP crash, SSR, remoteproc stop or
unbind) racing an in-flight ioctl.

I plan to fix this in v5.

> +
> +/**
> + * qda_fastrpc_invoke_common() - Shared tail of a FastRPC invocation
> + * @qdev: Device to invoke on
> + * @ctx: Invocation whose arguments are already prepared
> + *
> + * Packs the invocation into a message, sends it, waits for the DSP, and acts
> + * on the answer. Common to the accel UAPI and the legacy shim, once each has
> + * prepared ctx->args and ctx->gem_objs by its own means.
> + *
> + * Return: 0 on success, negative error code on failure
> + */
> +int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx)
> +{
> +	struct qda_msg msg = {};
> +	int err;
> +
> +	err = qda_fastrpc_invoke_pack(ctx, &msg);
> +	if (err)
> +		return err;
> +
> +	err = qda_rpmsg_send_msg(qdev, &msg);
> +	if (err)
> +		return err;
> +
> +	err = qda_rpmsg_wait_for_rsp(ctx);
> +	if (err)
> +		return err;
> +
> +	/* Ensure the results written by the DSP are visible before reading */
> +	dma_rmb();
> +
> +	err = ctx->retval;
> +	if (err) {
> +		drm_dbg_driver(&qdev->drm_dev, "DSP returned status %d\n", ctx->retval);
> +		return err;
> +	}
> +
> +	qda_fastrpc_cleanup_handlelist(ctx);
> +
> +	return 0;
> +}
> +
>  /*
>   * INVOKE_DYNAMIC: the argument descriptors are supplied by user space, which
>   * is also responsible for having imported every buffer to a GEM handle.
> diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
> index 8440efc21b77..61f80c64e6d2 100644
> --- a/drivers/accel/qda/qda_fastrpc.h
> +++ b/drivers/accel/qda/qda_fastrpc.h
> @@ -205,5 +205,7 @@ void qda_session_msg_buf_pool_destroy(struct qda_session *session);
>  int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
>  			     struct qda_session *session, void *argp);
>  int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *msg);
> +int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx);
> +void qda_fastrpc_flush_pending(struct qda_dev *qdev);
>  
>  #endif /* __QDA_FASTRPC_H__ */
> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index b11743ab791e..e9f4151e344a 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c
> @@ -6,6 +6,7 @@
>  #include <drm/drm_gem.h>
>  #include <drm/qda_accel.h>
>  #include "qda_drv.h"
> +#include "qda_fastrpc.h"
>  #include "qda_gem.h"
>  #include "qda_ioctl.h"
>  
> @@ -73,3 +74,38 @@ int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_fil
>  
>  	return drm_gem_dumb_map_offset(file_priv, dev, args->handle, &args->offset);
>  }
> +
> +static int qda_fastrpc_invoke(void *data, struct qda_session *session)
> +{
> +	struct qda_dev *qdev = session->qda_dev;
> +	struct qda_fastrpc_invoke_ctx *ctx;
> +	int err;
> +
> +	ctx = qda_fastrpc_context_alloc(qdev);
> +	if (IS_ERR(ctx))
> +		return PTR_ERR(ctx);
> +
> +	err = qda_fastrpc_prepare_args(ctx, session, data);
> +	if (err)
> +		goto out_put;
> +
> +	err = qda_fastrpc_invoke_common(qdev, ctx);
> +
> +out_put:
> +	kref_put(&ctx->refcount, qda_fastrpc_context_free);
> +
> +	return err;
> +}
> +
> +/**
> + * qda_ioctl_invoke() - Run a method on the DSP
> + * @dev: DRM device structure
> + * @data: User-space data (struct drm_qda_invoke_args)
> + * @file_priv: DRM file private data
> + *
> + * Return: 0 on success, negative error code on failure
> + */
> +int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv)
> +{
> +	return qda_fastrpc_invoke(data, file_priv->driver_priv);
> +}
> diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
> index d1cbbfb6d965..3bb9cfd98370 100644
> --- a/drivers/accel/qda/qda_ioctl.h
> +++ b/drivers/accel/qda/qda_ioctl.h
> @@ -11,5 +11,6 @@
>  int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv);
>  int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
>  int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
> +int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
>  
>  #endif /* __QDA_IOCTL_H__ */
> diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
> index 43b56ab3f012..7e58df3eb2e1 100644
> --- a/drivers/accel/qda/qda_rpmsg.c
> +++ b/drivers/accel/qda/qda_rpmsg.c
> @@ -160,6 +160,7 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
>  	 */
>  	drm_dev_unplug(&qdev->drm_dev);
>  	qdev->rpdev = NULL;
> +	qda_fastrpc_flush_pending(qdev);
>  	qda_cb_unpopulate(qdev);
>  	qda_deinit_device(qdev);
>  }
> diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
> index 6d81f0ef47b6..c21bc5b2446c 100644
> --- a/include/uapi/drm/qda_accel.h
> +++ b/include/uapi/drm/qda_accel.h
> @@ -15,6 +15,7 @@ extern "C" {
>  #define DRM_QDA_QUERY			0x00
>  #define DRM_QDA_GEM_CREATE		0x01
>  #define DRM_QDA_GEM_MMAP_OFFSET		0x02
> +#define DRM_QDA_REMOTE_INVOKE		0x03
>  
>  #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
>  					 struct drm_qda_query)
> @@ -22,6 +23,8 @@ extern "C" {
>  					 struct drm_qda_gem_create)
>  #define DRM_IOCTL_QDA_GEM_MMAP_OFFSET	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_GEM_MMAP_OFFSET, \
>  					 struct drm_qda_gem_mmap_offset)
> +#define DRM_IOCTL_QDA_REMOTE_INVOKE	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_INVOKE, \
> +					 struct drm_qda_invoke_args)
>  
>  /* Query type definitions for drm_qda_query */
>  #define QDA_QUERY_DSP_NAME		1
> 

