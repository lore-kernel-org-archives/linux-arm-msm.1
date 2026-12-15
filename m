Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350076;
	b=xIPicjEEXKguvKGToHu1YN46i+LqA5nqNzJdD/m/nQmiNOYADAO7ddFlnMLXdFED4qfv
	 rzXhcH07kw2ThazExLKlBm/OcGOAc0GhmCX5oLmni8GW2ATWdcRHw3p33MT6CBAmjkjoU
	 VEa7u6+2pX7T6hbHBLcAlfNDD422c7MUxcPLazQBfHF/3bpGZh/bWKDB0FdHmh08uDsg4
	 KALYeSn6Q+4tErJN6WtoOtNiwvGjJ+tYoZoPPJg3h+9U7kaw+y2F6q9bAeY9R+pqlqM6A
	 QcmaNfUKyHjh09ovFzNYwgHsGoyCyRbvKW9u+zhy/BwuJrZY9OYCX2p3YcsC9eT9obg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
	b=WEpGENBcI5JHy1oz7Re2HqAAyFOcAeKK4RstYkdT3o07V9phanWZm02dLsFGcgfsb1VI
	 ERAnxap57QeKr7rRhsX8R1cZy071BY/1Qz5LNqBWmDOahVuV4OCmzxtnfQojRNQ9fvHq7
	 jPfE5x2apwrgSwyYX6b3I48wDshMMADRJhh7C77oMQJ15gnmP5E3FQFwVD8i0vJ/mDLdR
	 RMhLlDtfEsa1x6okfPTPoAOhkypoyTlgKC74AYBvSMNa0GY0DAzHWlU6PuRhs711QR7LA
	 quJVo0qMwmnUGVMYJUTVDcDN69n46lK/S7C4cnsRSOYP9E/jeOaf66iw1pqDNBnI5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F829ocWN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLq9PJJl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB10606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB10606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F829ocWN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLq9PJJl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1t6b3493818
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:54:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=; b=F829ocWNVTEe1jqS
	9HJPAKQXPqzNER4/fODVwsaEwXEjbqSmEvEYX/+dKV4CcI93rpn8FqJ5MqhSfX9b
	1fi5hdyXyROdNc0DEfoaCnNaaK3CFBA4zcAuBbWPgadcv0QznfUn6yF1DnidXzMv
	kfYA1nw0o/ebB95q+kkPqtkQ1B4UQ/vy5e/9ckp/3sTfihmI5bIjnXv5wanvpovZ
	buKEZJqMVfuGG73JCXBX2hrMAqaIc6gjFNU/srEE93moL79jawLrR2jTiw0oc2I5
	mlThwzi9Mvhr/6htl4JaQKvfGYvY95aY02HwBcnNFDJl/VUafzl/ydg96izadfTh
	0qV1pQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab8w7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:54:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eda8eedfeso11757791cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350074; x=1797954874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
        b=aLq9PJJlGY4li6qviDHPN8zJk1yAzdZf2WpavonZsI0EuQ2SGxGBa0atYLQBrgVrEv
         w/sppcF15wVKmwc6Gy6UAMLuLoXunbCKF+/M4bAmwLcVTCDz7newGnTiuCr+aNnfx0Cy
         pU+PtfITlvBgjYwrzVKIBIzlldo9HFR6IjxYzUcyNrInzjSHlCj21FECTof+6qgAKAkU
         l/Dpt5GpKjbKY4M8jR+V9AIv2MEEnpAvIFa4hlNZz9SeeZ7vL5OIgUaqkZBevB0NjIF/
         rAZ7jholjuCYXU5lcU45DniddzZCnaBtdJR9KwDIwHKkAcZdhpiy79Ea79acl4c4d7rv
         rhcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350074; x=1797954874;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
        b=u9AhmFEq/aqf81wpevDUGtyzTIuF+kfibFu8AX7BCKt449h8qPF39y9OBatNjJV6Sf
         CVeq52BxYXFtHCSdO3N/aFNdADliT9eFCZNtZDa77t84cSLtk1CMN6+PyH7WTnhRfwlF
         7htIO1uiPVN5TefQIzcySyHnmo+bgA9I1YvyOgNewuJOevzVcdyly8kB3AULCw7JvsBj
         SQyTa6ORLrti1KUVXM2Oi6zo8IrXgqm4PcpFPlE+HowfuRmhRK5w+hxDJFc6pChJupko
         EXe0sjxdwo6PpdKAnjOO6UrDsEVSonSDF7DgPpwScAqiU49GzTVR4DQ7ywAqVreZZ/2g
         Qprg==
X-Gm-Message-State: AB4q+uF0v3nIomLspXaT4N9vmQwTch/PC/BYRrciyXiutD8r5xmExGQy
	kptecmOnYAgEZXYZQzQ/Rkf/imBBLVfJt09AXU7CtKVHjZWuAjFpkDFiYUglQWbrq2o0PTZLkW/
	Gm5T6gqJOFGah19xb1d4jc27+LNv7K4sZcfNH01Hpqd8lPvGw1JGSHe/PCRK6FNYKyED+
X-Gm-Gg: AZFdTZc3Hj2+N9F1zq/YNZtF1AWI6oEM98S9r7sAzxKDcrveT4Kn3ZwAQufq31qUaLq
	pcJbskQEpB3KkvrXpZ2zmzW1H9PZG8xrjR3BsUvVvECcrqx7ocX0TbkmCtYDWRfB0KsrVs8ePk2
	5SxTf3lp0h/0WBYH4qQ0HmW1mcllgKDTwjcbpA6N+XAomgKoR+cyEMioSpkT736vY1Wh6fGesMx
	9nIaaavXbR8ZOuBih3JK0bmp9WNao5wQfnarSfxQVmCjwigyj+fOSOmcfOgYaJmvWzumdyoN9VF
	j4JfGIi+3wuOWqaPecHmaLXjnr2cElPIUMrFCwLtt9H9qSNmIXjn6mlPu3zW293PxEgRfvdcRtL
	F9tlvA0sFrx5r9k+ofHp02JRMzl62V0C6XtfvLeMew25cI/Px9Lorj7eBXPMm96toB9NzfV0z4j
	QZ8QYfHGegEoVSV1rrcE1+9qcnxpdy7cYONXTiR8XADR/fZOC1ufOWGAew3+FQj0DAd7rN7nvv
X-Received: by 2002:a05:622a:7b8a:b0:560:2e2e:fd9a with SMTP id d75a77b69052e-5602e2efe48mr42336591cf.49.1797350073804;
        Tue, 15 Dec 2026 07:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:7b8a:b0:560:2e2e:fd9a with SMTP id d75a77b69052e-5602e2efe48mr42335851cf.49.1797350073107;
        Tue, 15 Dec 2026 07:54:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm556400e87.75.2026.12.15.07.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:54:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Bryan O'Donoghue <bod@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Jordan Crouse <jordan@cosmicpenguin.net>, linux-media@vger.kernel.org,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Robert Mader <robert.mader@collabora.com>,
        Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: (subset) [PATCH v2 0/8] drm/msm, media: define the UBWC buffer layout
Date: Tue, 15 Dec 2026 17:54:29 +0200
Message-ID: <179735004975.27374.15240727808991324667.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfXwnWovX5jkuW1
 DZx89DS0g7GDZknzOwcG/pH1FsSq0PpJZ0jc60DgBnhoroILa/4hpcjd9ywIK6vT2loFYw3w9IK
 YUmtLdv96+Tl4HTVw1/wEvGa2hNY5eo=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2162ba cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=0ZTk9OPTGWwGhhKpy7gA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: v8JIP0xnu0WyIziORhcZvPjvhyL_iPh7
X-Proofpoint-GUID: v8JIP0xnu0WyIziORhcZvPjvhyL_iPh7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX7LH1teQa3vc/
 yc375bwblSNZrDz1mr9w3xLNg7QCIvlr8s9JxAhyalA2LenlWkRDxI/cp5l5/6esdKqXOZV0/Yd
 qYa0Us2tH4Jv755rYgswS9+QRXLyjycYjZkCsgCJE+BdY9qkwFePiweOXSRKPT0Liqa1q6e3xkf
 WYxqqNyDts3IV+kDhpBawF/igzR4lpp5QS2k+YDsGDEt19KMPQTDGzq5pdiglN9GeXHdTdjnBho
 6SBwgNgyPrjp7mACplJqH2py21SkRNin2LTX1r2+wK6zSOl/xaClkaP97hLyr2MW0UFxt/HSS1i
 DnO7HXP6RYfJyr7VlFaahu0iwM9fhny/NodJqMVNZvslackbHYvGbbWHdfPS8PguzBvFVaVAx/I
 yJHba+YE/mVmwN0xhkyaljzu09eGFhzleLS1LBjCWta/M1ciFurEqiaXDb6qVMg9++f9pTAYXw0
 JS+EoOtroGHYbmjKx4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150063

On Fri, 06 Nov 2026 15:44:06 +0200, Dmitry Baryshkov wrote:
> The layout of UBWC buffers (DRM_FORMAT_MOD_QCOM_COMPRESSED, V4L2 QC08C
> and QC10C) has never been written down. The V4L2 formats are documented
> as opaque with four or eight planes, the DRM modifier as "macrotiles".
> In practice the video decoders, the GPU and the display controller
> exchange these buffers, so each side has to reverse-engineer the layout
> from the other drivers. Nicolas Dufresne asked for a contract to know
> what the V4L2 plugins have to compute when passing decoded frames to
> DRM.
> 
> [...]

Applied to drm-misc-next, thanks!

[5/8] drm/fourcc: describe the Qualcomm UBWC layout
      commit: 6362d9ef102b9333a5089f4ce2df928318817ad3

Best regards,
-- 
With best wishes
Dmitry

