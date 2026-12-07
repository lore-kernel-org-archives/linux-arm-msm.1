Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630437;
	b=zaP5KIAzh794yHqgF6HI+AGIpueYGR0UW/xyIwXkipZotdw3DTPnUda2aW16OwrMkSLn
	 a84aJZjCYnOPl2d2WM62Fwy8vm2VuJir9ArPQPw01ced6T5k3jpZwEbDJoGgShl9tPJhk
	 b88uKBrJt7kd1shLWx65fMJuxs7z4WbWZ1pguLtoQSPg68cceuA61q+GYCPx8i51GRVD/
	 Xkp0M7EPSTgXwpITNRv/lzR4T8wf0gfxmtrW1BtvJvTpHyiiigYMjKkh/d8wUp+81whbv
	 tFHA5YSPOPTAQfwedjX/1GdFziG9jk4Ii3Gv6HTLwx5IJDZnBjdlSZowW0rfAcnzfyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=;
	b=OKy0F4japqGJ3oxDwa8fo899c9RthECoKdQXv/EkxXSurcPDO6qiPE76+AUCy9FozX54
	 s8v4AIP6qGCsOCTLR940dDCHg1u6NhlrO79Gkj6NviJCARmMzAa33rlYlL7JFS/bTO37b
	 fDY5Rz0zGKz+bNp+hsZBl309QlXCgPQgp8pwdahHv3K9Hsm23hX7FhJoeGjboudlfAEu1
	 L8EbhJI/P/2H5jIqw559NzoC5L/SmefJBpOqsOVjSgVoLwzRCkWoN8BRO9YNJRfYn9Mv0
	 p6JoThZXSKB7lI4pzM6zp9W52J4TGF63Gy+AP2oIzdbujT39PCXxLgjkN5laIbddCnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YkiMJNFR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USYLbKTA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6983F606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 08:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6983F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YkiMJNFR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USYLbKTA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0Rj2933144
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 08:00:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=; b=YkiMJNFRKhs//YRA
	NVHfl1Bmz6Qzx+Hlnu07caYkj45A5fqxXEA0eYi84rh3S+KlXTNJ/SjkxWMwBHgc
	IPZ3kr9+anUCfl6fTiPZzJz7pUSIwKEj5Xb8Bp0fMs0hQ73WWwXTzd00SXwp0OnE
	RyY+n8dlnobz9aNXWtD+Q0c08qugUC9QLGL8e93p3hWWTW0uzRS/fRIZ8HzODpae
	15ku937vew4BhEnTLUU+FU2QGxQAzEveZi4GlI2l49RDwvYvj5uFXzQN9V96cAco
	7R+O89+swxkAWKsdwvWqr3ZF4jQuyK67NaduTPw1yJSIvHkU0MoR82JBiyVxujFE
	gKyvMg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6fm7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 08:00:36 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05c68629cso29529025ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 00:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630435; x=1797235235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=;
        b=USYLbKTAuojnAjiCsucTJgr1ydwOXixCdu6P/UKXxrrDLL+fdBx/VUJgWTO02v2Ppt
         3jL3+/GQ10ITsDZrRZH3+bQGUZ3pxz4Xx+BJkOLqlMtH8wU/+rUL4oBjZm7/aySDPHCQ
         L5KesE1UFNldA3xVgBd4xQWI/So3GkvqjcqK1Qr+Rwl/PhAKGfpiiJmzVrVAaam+LuJy
         SOQK/i34KWwtnPVDfpu1CJ3kMEqHvVxlOwUX/TV6RTSxd5/kB6e8SRjuMLI4aOwi/0YH
         rGgVOYVTdfIN3mDdf3AstAbxLVYuUUjLmeAJuHgB7i6OjxNWkO0AWtcWIunzSQfPe/H8
         pk3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630435; x=1797235235;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=;
        b=D32XdxZ0aUdMKFCnNDRgjtRx0FYlN2ZteT5mzBzdev4zY1aECrEtAkwpWsU4yePKEZ
         k5LNT4BmzTg9o9iAosx5JD1o01zW/SpwUVvih6Yq2LdFbSj5RPznGlQOwDTDVgO3SN92
         TuzK1Xwe6bPBnSAH16CrhJbFEla1NSOK1pbhkVh8x5VSj/qTzpsphmj5nQrxS708w3LC
         L3ksvxdcOi65ro3MHoRbMj3x9EV0Y2Xf/kngQ65FWucg8q/zfWOqrEq935lx+ilXcYnW
         437/2YNPrzF+vfYLUYFD+s3j/7fnDjQ8Tyytt+wvYRiqBMXB5tWKRknRp/8Zvyx7wTdD
         LG/g==
X-Forwarded-Encrypted: i=1; AL+hErGG1Col3KEHLof/7FmpHUPKgl9wVyAbLsYLtOiNWnyupQd8sbdDQZQbH5rpNbVnZWQxijTaSsKxudpZ5ywF@vger.kernel.org
X-Gm-Message-State: AB4q+uGFwpgMfqOKmhJfywmHWlerRVL/VgBBrBTc5+SouczF+/zW/HzW
	vz1weEKTC7AVkormG5+M9XfweNZrYFdSbgk6UPzXC86n7FJgmH/vnamD2O6T7oqm+0y8dHM+dtQ
	85mUV2QaWfpSIaXzTvPv95kbYNsAYfsMLSpsja1kiqxlaoKpEbDIK+6It/bg8bFXxF3qwK8iHW9
	GR
X-Gm-Gg: AZFdTZf/bQnIXhDSIj+PdGFB7Vnt9wcZd47LkmBh8AIW3MaY9nCQcYbdJhRcDnJ1nFb
	PnTfWHVvAnNysJ6lCHw+lzxzAgJG8BpBc9rE5rrD4EC7YRVSybbjHSzlk3HMLvLyiNC+agN6tPM
	rzFBNjlki/ezrXU9YwihYGpjN8vWjufeK3o5Aw23KfIELK+utuF5HvaIxhEvfnAHAXCw0nTIbZd
	7JgQrOzZzHBEVnkZfFx6Vc0cMfVr1uMAUgbH/BRO4bhfuIWCWJFgAEwYxYrS5M/1vs+1C3sqj9c
	6hD+q6Oo+5zHyfNPxWbjIrEpcUvZXcpiPaBCZGZ+bAX7qTJ9m+kBIm4Axx/tj7mLdyGtpKCxSgB
	NCaM+G/OidCqKK80N3GOopazAkvAcacjuBYww/OGnHfASGLpupTsqcdTgrLXUnhFKooXbtDPnZD
	QryrU=
X-Received: by 2002:a17:902:e844:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f1b9ffe454mr98599655ad.5.1796630435054;
        Mon, 07 Dec 2026 00:00:35 -0800 (PST)
X-Received: by 2002:a17:902:e844:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f1b9ffe454mr98599375ad.5.1796630434439;
        Mon, 07 Dec 2026 00:00:34 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm43519425ad.62.2026.12.07.00.00.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:00:34 -0800 (PST)
Message-ID: <46cf4201-3be1-498d-ac20-97861fab5168@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:30:29 +0530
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
Subject: Re: [PATCH v2 07/13] media: iris: support read-only controls
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-7-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-7-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX7D4h/tf7ZSxU
 aDRVFjq2YudrZupf0/Sie8MC+gSli6n+wdHjx50KahcxJsfuX/PWMpJxKAmlBewBH1FzQW6Dnhl
 D7OBB5RIjzaOvW7vcWX4cMOJWq9JfKk=
X-Proofpoint-ORIG-GUID: f1luv4hiGU9F1FwFYrGRsqosX0hhz-FT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX4v99453fSCWM
 xs/EBxSrpZObgp7Chxla0Fl28lMC9GbNcnSVhNGj1UCCHYmSJMiZK33QSAtplvmZDqnihOOpqcF
 F6+vcSI7SOhRxERKDel0Y4Bl9mWvwnZaey9AMEMM8Clz8sYZLbFNR9LObu8R/V3wSq3SSh/WDUq
 v652bIY7gIQtlGIoI1MYEN1XrLVYxGTpih2HencV+JlkzeI9iUtIB2vY5decwYKJgCuZOvc1FBz
 ycF/ICq/bCI3JoGNCwuUEs3yBpx3k7H1rAbhUdF8c1dpcpS+4wR672ZNgiAmd1W0oKwgUfl6xwM
 a/kMkpyFXFE1Gu3olM81uWlmRbnir0HBKN+iO8/ZcOCeNIJxBfVfpWwM6aD2dchtzrqBBdpbGZo
 Kkv72Z8A/4Oe3r7kYm+WJLn+D6QkquXlwNbyY1j7DQPrysnMPnufmBC5WsF89Eyla1wKihFHuFo
 csTIohH2Z78f4Kc3nDQ==
X-Proofpoint-GUID: f1luv4hiGU9F1FwFYrGRsqosX0hhz-FT
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1667a4 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=T4tYPzcr2Ve8-DVbrlEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> Some decoder controls describe the bitstream rather than configure the
> decoder, for example the profile and level of the stream being decoded.
> Userspace cannot meaningfully set them, and the driver needs to update
> them from the parameters reported by the firmware.
> 
> Add a CAP_FLAG_READ_ONLY capability flag that marks the V4L2 control
> read-only. The V4L2 core already rejects writes from userspace to such
> controls, so the only updates reaching the s_ctrl handler come from the
> driver itself: store the value without the streaming-state checks that
> apply to client-set controls, and without marking it as set by the client.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c           | 8 ++++++++
>  drivers/media/platform/qcom/iris/iris_platform_common.h | 1 +
>  2 files changed, 9 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index 4f2633bbb49f..f1903e028ea8 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -331,6 +331,11 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
>  	if (!iris_valid_cap_id(cap_id))
>  		return -EINVAL;
>  
> +	if (ctrl->flags & V4L2_CTRL_FLAG_READ_ONLY) {
> +		inst->fw_caps[cap_id].value = ctrl->val;
> +		return 0;
> +	}
> +
>  	q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
>  	if (vb2_is_streaming(q) &&
>  	    (!(inst->fw_caps[cap_id].flags & CAP_FLAG_DYNAMIC_ALLOWED)))
> @@ -406,6 +411,9 @@ int iris_ctrls_init(struct iris_inst *inst)
>  			goto error;
>  		}
>  
> +		if (cap[idx].flags & CAP_FLAG_READ_ONLY)
> +			ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
> +
>  		ctrl_idx++;
>  	}
>  
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index 30cfa3d793b2..47bca539d50d 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -223,6 +223,7 @@ enum platform_inst_fw_cap_flags {
>  	CAP_FLAG_CLIENT_SET		= BIT(4),
>  	CAP_FLAG_BITMASK		= BIT(5),
>  	CAP_FLAG_VOLATILE		= BIT(6),
> +	CAP_FLAG_READ_ONLY		= BIT(7),
>  };
>  
>  struct platform_inst_fw_cap {
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
