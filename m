Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844485;
	b=veyl7s+COgVDDEHYCqLPGp5qRnD0C0kG/X3yw4JK9oBFXhSvPntIuWhafGxqlQIMAPHC
	 GQhGd110IRQxndD9FLuACBJx/Np7VsZv6ef/TuaalL8OmqfFilzPsasu2sX4L7Ocqs1ow
	 8KDM0W3sqYdhWHUjoKiokRhrX1QquRl8tdBOv152n/HOe9ffM12gD9aq04TEjpMexdxfH
	 riS+tZimevaidMtkx5llGRiFeIjG3Nz7/+9Po3rdv/R0PMRUv0xAemnbSjwdVjHyNUi4e
	 k11DLCfXIvahG2A9gCIB82sXlxCi8KpWpgIf4KlzIpkr7gSjavH0QyC4FSGumfDBm3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=;
	b=Yik7W2/iCNex6/BIoEimw+gADDxw72sJKzHsILtMna+g7/cMTcqtbfIizGz/Tuf8nl+W
	 H7Qr4c7zRFWpbl+W/a9lnpjCxXeAWAizYr8FNUdpTU/IvPDaMJOtLcFuwaUPfayDC+LfY
	 b5Kytmg/rl3bh0MlX2i/sAKl9vKhAiKbTzvmk2gau9ZU8ejuHFSCKTC1TFOuuL+HEFUSz
	 9cJhl1gxN8fpspsKbO/2SqT8AzNhhjlMS8okjYyERjjrhvoU/XyuBK1c5+0yQZYp2OjNb
	 6AeODi5FxrchEQJxXCHhvymOauZ4ZR1T4yvMWahdBP1a8qy0Ac5zziLSGq/nvUg1Jog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nxv2bJ8+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MzVkOnfX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A7D606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nxv2bJ8+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MzVkOnfX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p8fW1846817
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=; b=nxv2bJ8+zAWpR3SA
	8k/17v/B3iK6Ht5iHXEy4vfun+JJ6mv1olhYluBIf/0uOD4sM6e5gZ/tX0GWhw8/
	/qZn4ZhfCG1tlhsb+AlikQUCSx3rD3JobgcLzfpCiLIOxZeKScnAURO0qUBZyvgS
	+CcPZhT4VrCPIZNtar2Lz07o6ESs1lLtzgy0D614XyT7MqgvWOo2Ufb3UHuk3F2B
	YPxWGkU8YGvX/qHC7NZFzOpbEU10NN+Yw3zd6TQl6LCB7e6Ddzj5uoRQIT6pismX
	LX7cyThtvaqjSUNEVxpehObAzA3Jxsd2DYUiDOHNRsd6DN5e2PSph0cf57PzVfJ2
	1mZ4JQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8hj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:44 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso2972237b3a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844484; x=1798449284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=;
        b=MzVkOnfX7w61z52nuBoZ9G6U+sLUbsiqUMX7uLfJFtJDkSjWSH6kAAoc7pPfhJMl4g
         EKaHeFY6XiDeTpJHzsLEBbzaCeCCe5u87o2eeoDveDkgwiBvd/xXR8BTFnDxBnSuSun1
         lpcvLw9BuZQhMMdejOXd83A8dILN6Ap2ewUZQdCyRMicIhyduRzB5PQe3VvZ0NS7lQd8
         mOcl8sSQoMFNo3aKjZO/S48kgnoG+uSFZJqgtxAcsrhO0pl9GixKRqoNyF7i1QSHW7Zi
         e/3CDr2LYSaLJVg+mfelwqTcXVWRP+WVqdWAavJGTMASwD+bQCFdjNXml2B92Vd3er0X
         hugQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844484; x=1798449284;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=;
        b=2VbAkR4TRRhJ3hLcvuZrSiXyiDBo9mIM0mdQJHvmLvEyAsZOT2kQO97ZBZnVPBMnpf
         uSVCHA0okqDvSt0s1xJk+wXFhJr+QlgPHZEbJvRnEnlhZrsrahKfEBtdURgm1f79aDtu
         mhbZobuGNMwF0HQGgomEgXYqoXjm1LpnuWBSi1eThCtfZ2KuWcKbrpD+YlTf5aeI2HYg
         9tnPjbDpzcGEUribN0lPE1wKa09h+aAm3a8O+8ea7b0s3C2NrPewUbS+6tggmhUnk1PB
         3nJauWwbypygYvW/xxl72xy7cG3NIjKB9POwISnAjqRPF+c+m65OKFYOoV++VmjkEUW3
         /KZg==
X-Gm-Message-State: AB4q+uEdf39humbuStbjUxLjcKg0gAj+GO/VKM9gw5YsAfeFfi5t+zRs
	e9b0fncKa26eJuypbx7xkJOl1aq5mzWMujFvnthpEoAgp3yptlpkxlxpgNWSSLDvMESkvrkzdJH
	SYDYfi7d2Tz4QR30gD8YHGrvOSHSoCrCKrsK1lwzzqbXPdNa/dKQISy87IFJ7/prVJDU6
X-Gm-Gg: AZFdTZdvUYxx/hO9XEJ16pYVNdhi9Vb+ObCYmyRISTVX0IdalNADAKGangjt0hF9jk8
	cKGs7LXTMJ/y7JWXWdUCX0d65Vg0zyeJ4+7T1nN8APLSp04N8Zr1hNauZmqA2OjXv4UQdS82qvE
	dZDQQWiOpcoRZsk3N0gNNgHxDUlvUVdOQdcLOg2VtH7SJxadQN2TAu4cZ7RsC3tO7q4qnASdgXz
	AzOyU1qQEIaGP9OmhN5G2KOzBjLKCTrCko8jir6WoV3uxuDVD/xSpG8v5g2Jm12/ByctQz6bK3E
	6uLftedV8iFVomjhLZYVSvWKHsMSPAo7xPW4SnK7ncMDGIBxcfHLKSobvWR5DhPH8E1g7P7mszc
	Ufty2qxY0uZv6zPzSxrn4CHGvLUI9wI1OQH5swq3T34uDVt9wpRC9p8LIK/Lxt6dx0XBIdEJryu
	HrWI40Hyoh1SY0SmJ8jcHb5D0klXWkPjJy6cTK
X-Received: by 2002:a05:6a00:3c88:b0:886:cae0:fb64 with SMTP id d2e1a72fcca58-8f246d957f6mr4374510b3a.31.1797844484088;
        Mon, 21 Dec 2026 01:14:44 -0800 (PST)
X-Received: by 2002:a05:6a00:3c88:b0:886:cae0:fb64 with SMTP id d2e1a72fcca58-8f246d957f6mr4374480b3a.31.1797844483601;
        Mon, 21 Dec 2026 01:14:43 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:43 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 6/9] drm/msm/a6xx: don't leak pwrup_reglist_bo
Date: Mon, 21 Dec 2026 17:11:34 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-6-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX9T37vJXAiMGi
 caGHM3dOaqYcPmhzSipQF3ERmMcDmo7XvDLGpwi2r7smHppgdbk2ZPX8aXXqPaGvH5/WUwIfNSx
 QM3aiUiaqH/+gQO9ERxrz8HRv1wspms=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX4mO2RPAnDaC6
 y+yrFXsu3S3hch6uzUayv70g9huKZiagYM8yq7O0r4co+jrshAR1q9TWPzLZnwWncRBDlXfOrVR
 nJNcLH1ScB6qDGpQzio6fuyuNR5MxDbhEGeh7XKg3GNyAfPVa3ZQI2bOitFUBpZNsSX2LfeVXkU
 UZ4ueY28LjRl5G/7XZJ1tIaxerfg2dYFEEQQRRmHVxd2M63qRjDK6Ewok4z/VmejhWO3XoGUUtp
 D/fszpAe8yD2KJBTMdnQYea/D6Niyh6vPuBIz4Y8NjxJeQND7hMbBf2v2FmT+aIwSSAaZ8hUMMk
 v1LlZnptE6Gt0IABBiVPwv91f4hqoQu84Nvhp8wWYz2jzf8SNCNY9L1pI2FzoSI7meRDBngT6CS
 RAEfkrh5kvqNqC2GfYC2lILpS726wc6po6wzWHXXdBPU/GsABFXF6JZop6fmaPhZn68i7UJmKhx
 ZU51Pp2qDc1YDzVaH5g==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28ee04 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=WAbVtaupg5xzGEZwciwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: U-bqz2K1HgXf0bWFZwSHlBRzGm_JjNxs
X-Proofpoint-GUID: U-bqz2K1HgXf0bWFZwSHlBRzGm_JjNxs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

a6xx_ucode_load() is called from adreno_load_gpu() on every open of the
device until the GPU has been loaded successfully, so it runs again if
anything after it fails, e.g. hw_init. pwrup_reglist_bo is allocated
there unconditionally, but not freed by a6xx_ucode_unload(), so every
retry leaks the previously allocated one.

a6xx_destroy() never frees it either. The leaked BO keeps gpu->vm alive,
so its SMMU context bank is never released and the next bind of the GPU
fails:

  failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28

Free it in a6xx_ucode_unload(), which covers both the load failure and
destroy. Also clear pwrup_reglist_emitted, so that hw_init patches the
pwrup_reglist_bo allocated by the next attempt again.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index d419287c53f6..6dc8a36d7048 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1078,6 +1078,11 @@ static void a6xx_ucode_unload(struct msm_gpu *gpu)
 	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 	a6xx_gpu->shadow_bo = NULL;
 	a6xx_gpu->shadow = NULL;
+
+	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
+	a6xx_gpu->pwrup_reglist_bo = NULL;
+	a6xx_gpu->pwrup_reglist_ptr = NULL;
+	a6xx_gpu->pwrup_reglist_emitted = false;
 }
 
 static int a6xx_ucode_load(struct msm_gpu *gpu)

-- 
2.43.0
