Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757236;
	b=qY6gOhFrvA5BoaNpd2AE2Y9ye99Ok9gNi5wt1HAZVttc7eylbE+hxeuQkr1QyIWQVqHZ
	 fpaMdp0OYkJTzW7J408kSnjRX2YETVNcMMYFdfLjfznnSLLakaA3FsguoGZSgfiGnbl4d
	 t2HePJh7VVwRI+e0UYtVG71WVFW9N0l81uGNTId+Kt6KfT2o5jGEFfq4zcCsJyTvQTL5P
	 l9ZLLmuMlpZfL8tUMUEAnYrbfICTHtK1RBmgRgz/KFuzNv6fKKSKxT9TK/fGrP3bQOmJl
	 HEKptLdrq/g3YYjj9oTfhmQQ59xV7LSMe2OTN2NQQ/r85CwEUB7UV2zOAxXBpDfAzXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=;
	b=n0vEGEZOINeGQUb9jHMWMFkH/caN9LkReBabCJFssizjv2NSVakEiGGLJTID8bVf7oYl
	 wAdaWE4NZHygdsiWK2EBhZAP4FQPHR0J/jbJv0jIX86fESHX8OlehYQfLOgNRs2gmlLPR
	 GwDEQZPdFrm2Wbmy3yK34Yw531BzpGvJyCYHt55KI4s0JxzYJIlNlDPJhuad3WPqkvIIH
	 5cH21mLO4StgWHS/fhpNSiWg9IPEEeXv2VO8rIRdTO3r4+FpuA0epToJswE2/dl7vhlje
	 k8T6yVck5DF6pxSPsE8Iy5atMh/euFewujJ7KM6G0HxJ1xPd4VYe9QiKvWhLm7HG/bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ihK7DCGr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CqesMzYa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5612606A33F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 19:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5612606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ihK7DCGr;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CqesMzYa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqPp9145323
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 19:13:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=; b=ihK7DCGrsp2BXMhB
	hVWvhFPoxrW/k3VxpDTININSwdvz1gZ0r4mJ7N43cKFO+VS0uY4NpEGF8moXjZ+J
	yb8zva8L2f+5e88T3ZoQt1pd4rAtEwQnDRHvrpIc/tdM8bxWtqOLJqA5fVRoYay4
	1bBkBVcsEef8X6THNeE88B7cIzpwwzKewbC+ZIXtWukXrAFbkKdIY0U9/1g71J1X
	tMambjChVXC2L5d+hrJ8MX3MI7YUbGZhVxzl5MF4VVRrrRchGF+PWSpzN50Vq30j
	BP6PYdOa1jXdOPknNMmzu0EHn6q+tZ/cPuWYP0BF7Fy9xtrWq0E+HxO8m8BNbPYs
	eQfBHA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nanxy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 19:13:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so126032a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796757233; x=1797362033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=;
        b=CqesMzYa0wYuE7Q3AefBOOW1AxfNENQVmsxibMp6PG8Z4jgNzlZ64YMBYsVyuH5SGy
         6AIw31jHoW1F5qn9V74Vri+0W/14fRcEDueHNG8FPM1WhT9XKrIQV31y54XR9LR0v4vZ
         /TJXBD47azw0LPzAT+NBDxcbVl3uJKIX63rjG7XFajiircRzsKPhVY47B6/vVTWQkOoD
         C3jYYKK+o0iJiE8Sbm/RBKwRucun1XuC810tWI8ZUvtwNXbMDSU+wmuHr5+/Hv3+/nON
         oFEPgHzhjKj44qV5HcyhFo4qpnAC744B0yUYmKFkTppyIlhd0q/1cuoa3T9VsA8g8V4c
         y+WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757233; x=1797362033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=;
        b=jAAo5FTa71S4j0yP6UuorBCsUVxf23354A7UaoaeyYfjrCGWO5T8ouLm1NjiRCeEpz
         SJngc5jlG00/dC2TLahpVgUU1CDwwvuYvNdU3kwq3fL3NiOxxHe8w9aMEbKM9xuqEDKy
         f/eHProx6ri9tqnn21LyCghsJfW/vO+TE05N6lvpQ8pCsjUXFmCXRT6vezvXg4IZluf+
         eyWIWUatEqKnorCj0fwDNewbdkFmgrGrkfCbarpe/6+jJj9grUsboktZDQmLEev/Uif1
         BEBtYWJsv22hJl45EoXQ6mShD+xUWidOU/rJXF5P6uYnsaATYCu3DhSbcQ4ooHwGE7qV
         kIBA==
X-Gm-Message-State: AB4q+uFWtPTWZDxj22Grqmdxj+Fx3CiRCLdPdy4xBIy0UNQJAAKTS5SR
	HRAkf8Y20Y/RocuozSeMAB2UEjXKiw2y4kf7JjlFbyfzhPk+2EhW763FBKvUvhpqRtcsCYg5c/s
	p0GJXOz3/JE6+XRfKk8EnIUCBPm4JUjGG0ixjTdrxBFPvHrzoqUk9/3xRdJK6Dn3NRyaF
X-Gm-Gg: AZFdTZellOXk+pGIkdLbpcE0hc8JisTIT+g2aFVsVrOqO4kU6AZpZrVIvTNK7nn0VhR
	0xZ3B2QQby/GLpNPyqGkiLNqp3inOTHzfLq3rRNv5htn4wKfp5Er/wdua5gm0Fi4k+Cx1zSdlr4
	FLG/VSVAqDzdmy5GoXIpOLhT40HfgeP5tk0u84+m5H43FecI3G2m2AsHT1VO2wlUpFYaD3uxmmN
	QR0SCeDb4tN8P2RbMMSsG6AMSOrmMG13BNiC67PHRMaKKPEW9ky96CbDEIX32hi8opYE4eZj8SY
	yjID3yhn5vEnFgnXsocnyIae/ddS7Lgth/8eNkwXGlWNwzxlERMU+eTAH2hwLeARobh7dYnEetz
	nEyFVA1uapD5jGwuhMmZuuZ1F4i5P1l2u1LD8ij8SXClwSgGEbhwY5Nv3DK4RzuuUCIae7z4=
X-Received: by 2002:a17:90b:42:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b86f370fd4mr514874a91.14.1796757233537;
        Tue, 08 Dec 2026 11:13:53 -0800 (PST)
X-Received: by 2002:a17:90b:42:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b86f370fd4mr514855a91.14.1796757233061;
        Tue, 08 Dec 2026 11:13:53 -0800 (PST)
Received: from [192.168.1.12] ([106.222.235.97])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87163adf3sm158937a91.0.2026.12.08.11.13.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:13:52 -0800 (PST)
Message-ID: <09b40fb8-7f2a-4cdc-a4f4-c14beb4cfd4d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 00:43:49 +0530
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
Subject: Re: [PATCH] MAINTAINERS: Tweak Adreno GPU file paths
To: Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        open list <linux-kernel@vger.kernel.org>
References: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Tn6khA631ZPReUTUfyEOtUw7Bvbe6Uko
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b1856f2 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=5eIa6mayYxW3xQ4ZecIg8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=yTl08c2p5CTR7um7yOQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2OSBTYWx0ZWRfX57y0PV0Gjl0j
 JDSvF+zmDN9aPuHBA+pehX9tKkSaecThK22y0KT+skjGTg1P9gB2OSRLPJwDvkaGWZwbUAxZTNZ
 foS5AxBUy8FJzh1vykTJbvnkBZ335Jc=
X-Proofpoint-GUID: Tn6khA631ZPReUTUfyEOtUw7Bvbe6Uko
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2OSBTYWx0ZWRfX/WGNndCWDYqp
 XJz4Uj60vFsniocZ+U4DF7Jvcv2K9J4WCyJExy1K5+5gw061DJ9OYo71IyxGojseUQVMp2cAzLS
 wTp7Pe6Wic9ix7m1PDEhVAdBdF5MZTkj0tlIDL4RqTCWx9NL5bKJp4QDWJ6CX69FCLJPuOmVfwU
 jeHaD4Kq+3WnlivoYqp0VJ2Pg1dGARQOVdkq+vsgzqq6DV+T/f+jhGsjhPsQ3yJXJsvmrWPApBO
 RJirDNsmj2FO5OXnhcP4hYi/fQwZttl10qzc/7Gjl2eiWviEnYP8p66C14HKsUJVJSQXxeBcXP8
 x+2z7ruGXA5CyCL3nQYdR9foewLkmiPvLngdX0LSWlBng7P9DvGJiwKD8OZEyJOyW7b3K+lyhpg
 6O/JwWpM9aXWYv5597Mk0M4e7PWAjKr9QF+3drrJMD0mH/k7K5lTwxX1IcMyFBX8JSGYSBr5uL6
 2lXjXWxZlD200LeXu7A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080069



On 12/5/2026 12:43 AM, Rob Clark wrote:
> In particular, include msm_gem*, msm_fence*, and a couple others that
> are GPU related.
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>

Reviewed-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

-Akhil

> ---
>  MAINTAINERS | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 3091a3e37f47..ef2bdda8f44e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -8289,9 +8289,14 @@ F:	Documentation/devicetree/bindings/display/msm/gpu.yaml
>  F:	Documentation/devicetree/bindings/display/msm/qcom,adreno-rgmu.yaml
>  F:	Documentation/devicetree/bindings/opp/opp-v2-qcom-adreno.yaml
>  F:	drivers/gpu/drm/msm/adreno/
> -F:	drivers/gpu/drm/msm/msm_gpu.*
> -F:	drivers/gpu/drm/msm/msm_gpu_devfreq.*
> +F:	drivers/gpu/drm/msm/msm_fence.*
> +F:	drivers/gpu/drm/msm/msm_gem*
> +F:	drivers/gpu/drm/msm/msm_gpu*
> +F:	drivers/gpu/drm/msm/msm_perfcntr.*
>  F:	drivers/gpu/drm/msm/msm_ringbuffer.*
> +F:	drivers/gpu/drm/msm/msm_ringbuffer.*
> +F:	drivers/gpu/drm/msm/msm_submitqueue.*
> +F:	drivers/gpu/drm/msm/msm_syncobj.*
>  F:	drivers/gpu/drm/msm/registers/adreno/
>  F:	include/uapi/drm/msm_drm.h
>  

