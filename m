Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602938;
	b=qDD+a9cew4aDi4/v2dYw/LsjIRPJDBEV0OiS359RsH1QbNMkIMDt0cycwfc2oJUnWcDW
	 o/StB5Xi+icybdcdS2JfHHHL1Su6xWPXsJjJK+wEOSQ+z3IA+2JLeVyEAwfxMTln35llZ
	 HIpH6dhJDXthmlViNIeC4lmOqPuuXb/X/mDGPxTECgyBod+hpyp4NC7CTkS559H7m93hB
	 U57PVGqil7mIowhj7y/soW/VPiEDWG06AQSTuCNSyXcKdIwsXZjJAdI2Qe8f7jVpcHQ6h
	 haRVW9w6V4EmtTMjj/XbVkXXqaRTFtF+DlIqsbkePtNzZ8bDQNkKsgTAwLiil8hhg7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
	b=vyOzkL8M2F84IoGFqjauwT0M35PrDACAhsisqyjTx7PpBbnNSFB1OE9z4hPbf24unwSK
	 oqxyX6vNhz7W2rY+QI9MVLieg+b8F2Ydtju1wDLOSYw1W5Z/7KHPnnUQHrBHqktoKxxX0
	 lwG7stJBfHorvKqNzVQt5fO1tcH2wKmXPB96SNKE/IjoOGtFH3IsLr0B4wCPWGocvrj4k
	 6tYbqKCVbijNUzxY3d7V+IUudR0o1HjGaFOMmHj03d3S/g0D205gjANqCx2GE/oXqEWr7
	 vSsQgDVrSU/MTezRYSKFHDrumykOSa+tQZ3GxlHxIFTLbUcZ/hZSig8IY7b7QrKndyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SwPuMxGP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPIR+cY0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61961606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61961606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SwPuMxGP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPIR+cY0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbFbi303318
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:08:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=; b=SwPuMxGPRkB5OXZX
	NDul2gQM7nCDcZIjXY2kYo3hupGFzn12283Bw1NVfL1UxRsuX8hBRLG55WDEUNiK
	VYpnSZSrdAkXrbZ6RQUH2YjALBVL28YIpV8ZefuSsARXdDgm0l+6RV6uPUIkGmMb
	SFAvoiaWAls29ger5ovN6sXY/R5gwkVKmF/0xn91UuSR0EooAk4FfhQQavJMjw7d
	ok9KztDQfcynR0N3LGBpQB7Bo1LFhLefNcoG+xrOn4etlUjawVXOX4FvYsLqpFym
	RBY9OoRpwUK56vcbpZREXu047VNvWl1pBAkcu6tkj7GX+xcaFaUVUMemU0BkY/5E
	dnW4bw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0akg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:08:57 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1d145a68cso3316e0c.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602937; x=1798207737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
        b=MPIR+cY0K2eS/lUsIVMmik8DwAAB5G9RsSqD+HaAXK0fgwVICZKxv/Qg+S431Gj+eB
         0qYGdrNdnK8M8bYm/SUSsgt/LoyleQKYovdmSefz7vvXQLNqg0uHvk4s3U4wRTRed9z/
         1jJyeDUZ2Ht/bW6Dxr+JhD7ixaIlun6L5pJcNqGDw/Xp/WGY0uyZgKGGDjqPyaR5RUWx
         Zu/3Rihr18zmbPrlGiR8l4y0lDRjRff8jscrS5QOrvULw6g3+PtPaIDHvBIPePzTNpee
         8zYkbQTJtj4hsGvvawQ8PQQD3GAztjwkvjm6ygoV5TqrRM6bTyjre1SDxur/PLQpm6NQ
         7OOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602937; x=1798207737;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
        b=w+bFS6bAVXq7tmud/ahrlA4U8PqgqNb9EouMPo5etSc6GYg3pocT89MN3tgs7xi3Mx
         uoO19oNAqjinA9VPOYwKikj9neGiyC2GwGPv0gBvH6+//e0jcynjtjwxOyt3owGMSe26
         eKyBAyyiY0f45oJSIGWM0Qpb9Qxp0oj5qsvXkjwTxPgsP0lybY7BftVi2VpNB0WNWvnO
         lWRbA57YU4RzJVOHV/n5jDWY9vEmVRuPg4sIbhZHvXDrwntzcp0wrREoYoUSoDT+qOYf
         cH6tkQBEaPW3czE1Rd+8U5/X2PvRoF5z8ohBeUuvzy5NGu/Ef1jVxb0TPoQOzXPj+tNq
         CURw==
X-Forwarded-Encrypted: i=1; AL+hErEkjDrdI71hZzTGFXj3u8QyRDlVVCFkk7mNld/fdwn7dvG//YIBegXp3/FpvUzI92OxLIlQUduByHeG+Owz@vger.kernel.org
X-Gm-Message-State: AB4q+uH6QwP0DIi2pW5rV81DrsgxLncGauAgq422O3xPWmN8K893mjlQ
	uBw6EEWxd79p5GZV9teRu06OSCJeHLGIiRbZnT5szq7KN9n6CN8l09XpesjDCaXfgdscuerDI8F
	g+b6vZzZbu3vdDLaOPXxKBR6zACRSllcqtVkr5g1Mjdw6yTQEmmeUZNuQ8vhD64IQKFRU
X-Gm-Gg: AZFdTZeTnKFKEiyelV68ngW7eHhO1+ZzEOcLnHuizlJQC1BU21hwnRBDEo3KMzrEYEa
	0ZNJ8eyQka8eOzMfUt4gmn+yAbUGyNyq6csIkO82I6IhKmi2SyxzLiF7QtVpHbp9yr/81yqrQ1l
	l/02bJuKs2YuPtt9KzG8AYOkaKJ5np77HUr+8ohCPCfX1VQhGJAKWNjCfLydfBK0YCZHGu/WQIH
	Dh4SoBDlNhXoMWuZokhnk+I0ACwTvNh8iPpNwdNKoAO9C7fn99QIJd+B/RpOXetnZsaT716iG5Y
	iTfvZcHM/hRrPMrk7kOtOwyfyIFmBUwv+pf/qQBZuzOH8lDTlwaAygB/vc6+gjulkVHsM8zbDUU
	Wm0Zl4x9a9yOCw0Fq/Hh5MxU21oAufRAqnEDoZb74JkrUFhzF6j9DCDoeeGP3G25XHs0MCKlUMw
	4pJWjbUw==
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2936517e0c.0.1797602936574;
        Fri, 18 Dec 2026 06:08:56 -0800 (PST)
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2936432e0c.0.1797602936006;
        Fri, 18 Dec 2026 06:08:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm18159766b.37.2026.12.18.06.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:08:55 -0800 (PST)
Message-ID: <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:08:52 +0100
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
Subject: Re: [PATCH 0/8] media: add CI for V4L2 M2M decoders
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b253e79 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=e5mUnYsNAAAA:8 a=e54U24X_J-Gu5ZCBGYAA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: UjVguv8mna5tmjfdJtfUnzW82gWhuVn1
X-Proofpoint-ORIG-GUID: UjVguv8mna5tmjfdJtfUnzW82gWhuVn1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1Ck7jpcoBCNY
 1sA0WIq/AqmuWuthC3a6ZUwCqNoZd0fCX/giiqMhMZZFrbg+QB+pk4m1bjV5KAgP/SJH6EAmFg4
 62vzkDqf/OF77c+cMnAl7JfzEPsF528Coqrlf2HBGG39G9/AC4JUNoOWHdxRGS3wSkRdj83tB6y
 znolApADA6PRAWgydGmZ7c/ztTZE+OZzQHHYm+ODUiWHcUHjLosT6VpVUcP4x0PFImA+siMp43H
 OYnqSVeJ36Ua850niE5d8SnrWpVpr7iKo92HuFXuJSPIkSLxm3IEj12Jtb+ls6hLUw7SMcHoIxL
 tVKyY+L0Rv1JY7PexexEn1yGx2x77t/jBI19grxPgGL9nuyFcLRbMNM7G2AHsQdPoOA+4hNXZsN
 osY38dUJ4tA4fE9HGnnKN22bVbT7Xvi9dcRbQpDd7h0BzFZJJucEuB7rI1HKW3BMxXfk8O0KY6T
 dxuIN91tl8xut8r+g6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX2z1w9t7P8XxW
 2WlJ7oMXfS3l2n6vubFIyTLbkve/Vf5cdu33NGXEU/KnYNzEIZasqVQQ72BjjcdRvh25IJCGcc5
 eImCpZ5dPfJUgFf0awHtJZO6qXKf44U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

On 12/18/26 3:04 PM, Dmitry Baryshkov wrote:
> V4L2 M2M decoder drivers have no automated testing on real hardware, so
> their regressions are found by hand, if at all. DRM has been running IGT
> on boards in the freedesktop.org farms for a while through
> drivers/gpu/drm/ci. This series does the same for the media decoders: it
> adds drivers/media/ci, which builds the kernel, boots it on boards in the
> Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
> suites through GStreamer and FFmpeg, with deqp-runner comparing the
> results against expectations kept in the tree.
> 
> Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
> Both fail the pipeline on an unexpected result, a firmware crash or an
> IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
> firmware crashes at random or too many results still change from run to
> run. Stateless decoders only run through GStreamer.

This is amazing, thanks for pursuing it!

Konrad
