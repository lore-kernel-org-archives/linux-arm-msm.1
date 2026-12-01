Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090921;
	b=smHMGDF6xaRY9RT9HtxmcOuYjJFgajRIbiHJEXM2phhlX8+VeS4hkLDrGf2+LG/l22Y/
	 btlNlkDn4SG0ryynJ2+VdTAEPaJaZhSE2btMGXfeEebFjw/cXoCCWc6oe7rUlvZTFEMbS
	 zFPYkHD3bwpg+zqFHYWPI5rByeYyXMNdWTjjo2psYPnuMN5pYNHGu7Wgr9nUJ0D0yW4Am
	 NDBxy2PAR4Bo289EQNVq39bBHNwM1JMxuSorpXYYCdmP2Bg6VzGo95o6Yuy/l6mE/IHCR
	 xFEFWwCL0dYd/eWoKPKGp1CDQTlEfopy4gyf6MGDMVALrixKM7B1DOwdMNKugHrX4mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Wm/2boCu2PFkkRWWMC8vnPWnI+lRazYMfviEhxAkk90=;
	b=dmViDXy0s1O/dqAROyotMKErQa5CfDcKs+na4uGZdGs1f1LKjbyZ2tn9uxjsJ87mgh9d
	 Bpznig14dFsvNcl5ECn8idpQpinu7IYbY7XP2nwD6eYx3jd0L1sUiyPVVRsAZNLLbk8gh
	 v4WM4Nl0TbkUqs29slv3FaqZ/S8nUgFF5wNoslUv37pPutai50x7+CIzB4tpQKC0pWx43
	 d4G0pEx4iVoYQYqT7cPoTR2TO3UbGcDzzZVnb9fZuPhEsTvSyQCyOT0swA5b5YkSnUp9k
	 Tsq5PQMjCJ4EU4bXS5eAuFIp2x5dxmIlTT7RhPZv/0AByTVYKRw4e2H77ggFO4Hkr4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWXKNxTA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETrdcnkM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B056A606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 02:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B056A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWXKNxTA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETrdcnkM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10WibM3987052
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 02:08:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Wm/2boCu2PFkkRWWMC8vnPWnI+lRazYMfviEhxAkk90=; b=KWXKNxTAuxFjmgQJ
	pxXZBrBQ9svKXcfSMEHz3HLEP80BokbHKDF+TcTh/fMLSRhFmdwhY3B3fWJ/rDeh
	gH8MKuNlOw76XicFyTb7FTc8oimMLKqvIDHT4GPocmyHAeN4in6wlmIJ2CgpNU40
	QDpJFe2u2swQJn0BCmQPHyYFKsuGMHQsEfAKxy/p4sCPXjBsag9wX1rRpTDMW1Hh
	qam3afCez5NAHt6aEhQc5uM6hcPwf12QL6mOn/r+FE2FZXj8bqsNWoRbVuiX+sxj
	UGz3l6fDprw3ceEQ7DW3ITbR1CtFnl0R+QfrM0sNCOi6hkhZ/aB/I8v5IrVrBhUt
	5KDrXg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgs64s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:08:39 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so12277012eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796090919; x=1796695719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wm/2boCu2PFkkRWWMC8vnPWnI+lRazYMfviEhxAkk90=;
        b=ETrdcnkM4u0dLqBrO3w5RshLTjzJHrQQqly+s4iB9srv3K+dJ/CNiK6q0ewju5380z
         45eQoEdMu4WZMvYnisldYRsjWJ5BmGV/hAWW8Ytp0fQ5i4Qff0lr9la+OH1bJoWxJlgv
         krI7NFWocUQqSmxRKqU4uZ+gF3UUr4srzz8LhSFc9SqsKvXuuiuEoT1qdIr9bVY5KZtI
         8J3Gfk+zRGaU8bVc51z6il19v6U1i3NeAgWn+xr3ekR9zDAPEf//DQczuLW+tUuUjAxp
         dfFusRs2Jii3Z9ze7HZ9fSA24Qh9tM/ohX7rxGANNpylp9JbeBQuZvHT7gBD7qTuHBli
         eETQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090919; x=1796695719;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wm/2boCu2PFkkRWWMC8vnPWnI+lRazYMfviEhxAkk90=;
        b=TiBzHNXXjkLsyCfHot2WcAyiE/10c/JzJ5/s6Nh8oOlRrUZ7VyKM1jzjfxBy9HoWsT
         K2jmGhAOJnyaKtlWyCqSH8tlFMwIq4nhYRF1ZngdhsZzjsZJ+eYGdiurykQnWivCKuTH
         8PTWV0zNNFSqpIViSkZXuZbQSkd7sdHug2lEBRL9QbdRp9O/Eb91Mn0uMDVbXngx6Pat
         L8GL+uMAHmHx1RGAXy93UEehnstJ43pkAVfU19/hX4vDVly+GszWSeSla0SA9miloNEH
         d0LUsmCPq5hV44DrIw+7YdqrJ7F4zWaVuai7HuPyZutSpO/bioSJbSZm//9kSDwm/Q7B
         C2Nw==
X-Forwarded-Encrypted: i=1; AL+hErFdweIIOTsFz303JfYiQuqHOCGDJcxSyrKMu0QekvxvOiMGV9mGJfzQeFU2EBqWfsJNAa+LXT+71SilItQE@vger.kernel.org
X-Gm-Message-State: APuU4Z+OqREN2EWNUeLStuB0BVWlRC9f+NCwbBrBSpDG8CXto62yl5Be
	Y7cLn+UIjlF3HXtJoTBlt6PrHhNc2ZlcSzHbU/W0MMDXOi11Tl0+63BX+NYF36+reoJOVba7VyN
	VjrS9othn7BX6lA/YBIj/iTwdtT0+nuteoq9Q93gv7wmvFakonnANDLlpP4Q8lk9FHB67
X-Gm-Gg: AZFdTZezvhvNOvJH/SFg+O7UUmdy7Ni9sUBpm6ICf3dRCpWwHVA/xMofTfys5td+QJo
	YalEtOJU9m+vCve6aB6ze+f8zNxMmMKxyOQwXw/XZ6/1XAr6/P/jfrrRL80Ci61/wHlbxxU03c/
	AnJQzUac8i5gM/+8tHZNADc325ZO5yXtm1YZrKcGed9xbKfe5UGIxF4sHT3xMKuE5cNHLDQtVd+
	gJe5ThulSYutfQO7iRlaLI5LxS1/RlmYWQ8Ke3orArgqLBc1hlpM7QYOpk3gRdkiNXjPdNfvKeW
	gaEGfmrBP77f6cWXJIsm7TXrl0EeJ786fydka2hGvmYRq5KsN2rKsoPzin+pT3AJ7fkPG9n5z5L
	ykkmz206EWm11fCOYNozuREL5Hfi7YWJfdna6Co7G4+4KbKvYNlmgWDiVRU70e8PrMgYf3XZmln
	NuYYzI6akGO3K/q97ZwAagvj4=
X-Received: by 2002:a05:693c:8604:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-386b3e6e883mr21772539eec.26.1796090918520;
        Mon, 30 Nov 2026 18:08:38 -0800 (PST)
X-Received: by 2002:a05:693c:8604:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-386b3e6e883mr21772512eec.26.1796090917963;
        Mon, 30 Nov 2026 18:08:37 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm30017945eec.27.2026.11.30.18.08.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:08:37 -0800 (PST)
Message-ID: <7c07a388-c58e-4d8e-8291-31b462d84d00@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:08:36 -0700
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
Subject: Re: [PATCH v2] accel/qaic: drain the control workqueue before the
 device is freed
To: Yaohan Li <shunsheng1218@gmail.com>, ogabbay@kernel.org
Cc: carl.vanderlip@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        jacek.lawrynowicz@linux.intel.com
References: <20261118072448.1259909-1-shunsheng1218@gmail.com>
 <20261119022919.1493567-1-shunsheng1218@gmail.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261119022919.1493567-1-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX2laBOsAd2Mbi
 MMP1+qABmpYf5tA2DNAE/PMhj4p3gLLkrLUwSn/soIk2NDJE1PF35bXzcQ+pYShLpZ3ycRXWzBo
 ff2Kl9agGtniI3NxoromeLRjcNuMXXDOF/3ctvrPoHV6X7mDxOiFAJhgwyuxdN5G5lnkMjPjFyW
 hSq2uIGXM6pVvguNFhx2drtA266BbXQEouEPlCIJrkW+g7UrIwftn6IYOERHwMCSeI2Wci315hW
 kT3Kn/NqIZhkxQbDxs4vAARylSvib9kVEYFAkObuSshgyQf00WETYaAtoufOXhqH5sbIFsExliM
 fPP6vPzKAf5YSI+itJpET6qY66DMHnN2Akls99IBNuswqzqHFyFozwGzAjmnk0tEuvmCocq3thy
 nMedncjoKyzGN9cejjjydGWvVSssyNyc7Vk/b7SqJtyNqpGC4uOs/JHX/aFUGWtirvNVPoppks+
 9w1477503eOwOJGcwLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX9uQu7lVEA+cz
 erh7a27GDwvoS3mRx9jfnBxBPWx8e9L0H932ftx40/v20WMutxrYW3mJStuHXxECi7gp+jp7ftV
 ZFLMV6C+aB3U2LDxA+OJN58PjY1boBM=
X-Proofpoint-GUID: ng42AQGMa3TjIlMwvNad4I5pUx6YrtoB
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e2c27 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=4-cyVghr8-U9VK_0:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=9K5WRLFAe3GqWrLAY9UA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: ng42AQGMa3TjIlMwvNad4I5pUx6YrtoB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010008

On 11/18/2026 7:29 PM, Yaohan Li wrote:
> qaic_pci_remove() tears the MHI controller down and destroys the DRM
> device, but nothing drains qdev->cntl_wq.  qdev itself is allocated with
> devm_kzalloc_flex() and is freed as soon as the PCI device is unbound,
> while cntl_wq is a DRM-managed resource that survives until the last
> open file drops its reference to the DRM device.
> 
> resp_work is queued from qaic_mhi_dl_xfer_cb() and resp_worker()
> dereferences qdev, so a work item that is still queued, or still
> running, when the driver instance goes away touches freed memory.
> 
> mhi_power_down() moves the controller to the shutdown state, disables
> the interrupt and flushes the state worker that destroys the channel
> devices, and mhi_unregister_controller() removes the controller, so no
> data event can reach qaic_mhi_dl_xfer_cb() once
> qaic_mhi_free_controller() has returned.  Flushing the workqueue after
> it therefore covers every work item that can still be queued.
> 
> Fixes: 22ec9a3b73dd ("accel/qaic: Leverage DRM managed APIs to release resources")
> Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
> 
> ---
> Prepared against v7.4-rc1-1969-g666539eecdf4.
> 
> Compile tested only: arm64, aarch64-linux-gnu-gcc 11.4, CONFIG_DRM_ACCEL=y and
> CONFIG_DRM_ACCEL_QAIC=m.  No hardware was available, so the removal path was
> not exercised and no race injection was run.
> 
> AI assistance: prepared with Claude (Anthropic) as a coding assistant; the
> author reviewed the reasoning and takes responsibility for the content.
> 
> Changes in v2:
>   - Correct Fixes: to 22ec9a3b73dd, the commit that moved the device release
>     to DRM managed resources.  No code change.
> ---
>   drivers/accel/qaic/qaic_drv.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
> index 90c0d31e414a..c4c3f450e67b 100644
> --- a/drivers/accel/qaic/qaic_drv.c
> +++ b/drivers/accel/qaic/qaic_drv.c
> @@ -625,6 +625,15 @@ static void qaic_pci_remove(struct pci_dev *pdev)
>   
>   	qaic_dev_reset_clean_local_state(qdev);
>   	qaic_mhi_free_controller(qdev->mhi_cntrl, link_up);
> +
> +	/*
> +	 * The control channel is gone, so nothing can queue resp_work any
> +	 * more.  Drain it before qdev is freed: the workqueue belongs to the
> +	 * DRM device and may outlive this driver instance, and resp_worker()
> +	 * dereferences qdev.
> +	 */
> +	flush_workqueue(qdev->cntl_wq);
> +
>   	qaic_destroy_drm_device(qdev, QAIC_NO_PARTITION);
>   }
>   


It seems like this should belong in the MHI channel remove.

Also, why is the cntl_wq unique in this regard?
