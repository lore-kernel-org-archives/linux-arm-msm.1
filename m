Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415348;
	b=p+BGlyACJ+An8tichCsYvw6mQiHMkqr0HcGoIO05f5Er9Ee8oTo4F20re1WDZg1SLndX
	 rP5vJhqXlgKWRbyQXvcK6hb5QspiV89c3gu81WgxESR54EPyRL1W9vfqSwKgf24d1WCKn
	 wyYD1ophsx4c3sSpLMXEUkE0yQGrGHUK/lAktx2gpT5VM39UPSfCVv2wN71zvmR3f1Xrb
	 9gI92l2M9Hyzj3JT5/hByQ36Ss45/5xwvwFS+Ng5uVEBSFbdaVKpisVXP0WWoLkenLWQo
	 Exkb6+VPGhRPv1dOYjfzmsXMgGbjxhYFAo3d+8nN3Vak2NK4iTCl2QCr8C5WASzfpNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
	b=uukpuMjwq30iBnB7mtL1/M+HfvpGOABtc8yteeNzo0biNEdJR4BVKLsBimrwybEOyL8y
	 CB0NGtp7M6E9DE+rEi4O273mLky+aLXVoZeZINuv19RAay5ZUaDGZNekTdJnNKSvFy7pv
	 wjNhCc5gsEEMd9Q8wmdlaMNDPklSL6vmyIVMSLfvbFB9cjn1yGe1FPhoBmTQL6IOadJBT
	 prGsiW19/w2HugCReArY1waT5OzI+LJ878+REKSZmndPNSerjh2cernLw2MaTPaLxSx16
	 vBQ3v/DP1244+hGSoBS6Bk4YaulX1qaQPmgTkedPOQtkjVAT5HwttcAaAVA/EoQRY7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQeWxnyf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A98C606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A98C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQeWxnyf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B8OX1860310
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=; b=KAbEcECDGhhgWbnD
	+wSbRAKgXARX1UdNdNa8JR0iJ82V5Lx+pSd1HUKXPGJTp/Kh4J4YtJfZY4UOs0y7
	Tqb+Fd5P4XaoJIB6UPljToGPLwBaEBMVPgN1jXKB+5XqW94g574YarVbP5CAoxJS
	gpc0Cd1awahJCzlRqgmmSVMKtN8KryVP9aHSLFfnjzsC5Tkvo1wl4078k/GRqIbS
	kJpJGNYX3ZpoOoX9mBnEwSeZ7gMtREGEJPpTmmwbt/tfCIcVM5AmupoyTMjyKM2f
	WhgWX80KPuWBtDH4QSw+1IpcmLaZZKNrkWo824Wby7qDij032pFVi+QQ4uq6lZQI
	pqESWQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53352-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:02:26 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f04ab90a90so31470e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415346; x=1798020146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=AQeWxnyf1N9YtAyzaHcds1KoYetRGsQ+AA8MR7EHcqRCNeKbt0NJeuhAdOS3qSmc0K
         wgLFn5LwVCKxRGyA1eFWohJ7H5yAof1/CRhnQiWT9HCHRu/v4Sxtj7jVIu6dd1SrDpmn
         YPdwmfOioqWKq0JcdVBQ/OzlasNbaePJGyhvJOGAaLBcmC6OADLjBxh785GXvCzJoLh0
         uTz7dRpUS1MFyE+16pxpnnzDUvhBwRpdZncsSemtSxtAr65G0imBzQaA8xFAsnQgjMfA
         pSByvqFUoOp539EN/GxXjQ3/eXfgNXUjQ1HS55FLndgAkg8BBdaVPJoGVlEspTgIFC8j
         FFvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415346; x=1798020146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=Ri6BM9pKRdoH94Fn+IlyGPW+u8yFYwwgqEHJ2Nw7YdYE3HYBJ3ITPxGnYvHqUY4MWe
         JWsZ/yEV+cA5XvqDnjY/OffC+8nSMbdw50GhgCqQY4T9TA04zFahe3PDrNKSxxRvUIRf
         VBZKNoBcLvZ161EJJKlewdoxsT6BglmLUYp/zWyi1aQ07EbLbWzlHoS4tl+AoQgp785d
         ijpVmROq7oyAEiDmk081K9biinCSXAA/AdUxabdHCzACTLtcG39oiGb/D1+t1auKozj4
         kDesvtVl7vzoaHSLbUnjKtS6pop0t5hvE1PYE9Yi4T641RlRadMYegQ48tk4wkRF9VZJ
         oVHg==
X-Forwarded-Encrypted: i=1; AL+hErFAR43QmFEQj/kKpK72Vl02kghgAMQkdZAPGjhdlaaCHOuCpooEmo+DrtPV8oavMi9GLTLOSN1dk+5tPydP@vger.kernel.org
X-Gm-Message-State: AB4q+uHZQfnOoUVVQGpjkmpqzuZ+I3D28efCESxA2Tnd6wV74PyLFUT0
	sdgAnTPzOoDfAAVc1n972z60nEv76SYJpPcrxzPhPh4GygfMKgHc6zjxiWA7UIwP/HkY2FMWe7K
	/szaKaZi9G7YUFNSrDLcwMSd/H3laBhaWAjzy8daARoMDGICDVe/g2u4AdKelE+TSK0YC
X-Gm-Gg: AZFdTZfrGbPF0O5QfpFbGSXtWHPwisNRyu2iG4UkGa+FjBzLtWW8S2Qyg0fRrC3KRRd
	v30FivdLgcqs/bszjbfVYk0cazuRD2VEqYEJsRw/GESAZYr+C2nL2N8f+p7TXbqqNmIcUMNOaEI
	aWC1nsM5qwTHqh9VGGPmTpf9E/ix1EWsJ5B7g7zbx/baheW6MF/HehdtkSem2yRqRJPdnRlYTil
	VV1K5Rx/cuchXD8W32eMJNmbH2JT4BHOCTiXJ62+6eOdGwd1Knxc/vZDemRJu1uSeIbPr9BAtKQ
	xDkz78x7jVQ+mUBBVcR8lg1HjiqA617YgY7s1hsaETcIlNy1cp2m3rrEaby7iNd72Xk6piEL4/N
	CxB7Wt+IlURa5CmiZem3MjA9hD3XziUdSSxnPStyDi+sVMwWqYrPU7VslfbtHhB0NMzH5FQfU8n
	eL6Jx1Hg==
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234729e0c.3.1797415345702;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234722e0c.3.1797415345264;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm65203166b.61.2026.12.16.02.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:24 -0800 (PST)
Message-ID: <7b957238-05da-42ba-831f-85abbf09cdf3@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:19 +0100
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
Subject: Re: [PATCH v2 7/8] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6e9JlAinuFZ23ONW9VCRptKZDKMahn27
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX0PvE032vsHLl
 YMDE6QWpn6bOXmulzpJcPkQdZPqxj2buYgJHmd71eopW6vC8rKDZRY+WZ98houdirCUBL51CK/w
 c6TNXT0u+naFAkhT2EgI7PM21E7ptrE=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2261b2 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=q-W_fpxK4JZfnsOTfVgA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX0bUz9QGoDZX4
 VEdPr3/hQ/ENy6NQkKAfVGBQ5/HdXHeFj9qdbF+IDrJ6UuRRnJS/MheNyTt5eztOg1vj67YDwbt
 h1KsYX4N4vxgqCqwApvZfKej/FD0ZTmAVBkHmaHgn3WYF6/oZeHUfktrZxqFo3vtxr+m++inSQ7
 Pus5NwmJB1NOCQL8ckPhA+/Gs3oz7ZwyiWxDsbMRuMd6tRSCnRn9Q0UluUQeCKGUuAjyCZEyCnX
 qDQ0cyPPKTg8LV+Rzy0OBv6f/bDCW+dM08TA80pM9wgwXf6KoPQ5meMhZraG9AYaDZcxu4wqaSx
 DN4yklK7jNJ5VQ8usunachJdu6FTRt0zcuHfh3LLqplkE8jxvCmP0IxbGTklKFREmo8vyWq70mf
 rZ8vjmLI6awBBgM/W2+RilWCDHvpqbUJ48XCWUHqWYiinb2AlwT+uEoJkslxE3CH9+78LkFti8c
 ZRAEtTOBRAZa+twjF7A==
X-Proofpoint-ORIG-GUID: 6e9JlAinuFZ23ONW9VCRptKZDKMahn27
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The MSM8974 HSIC USB host - a third Chipidea controller with a
> dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> described, leaving boards with HSIC-attached hubs or modems without
> upstream support.
> 
> Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> inside the ulpi subnode. The controller requires the VDDCX corner at
> nominal or above while operating, as voted by the vendor HSIC host
> driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
> up to the CX rail.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
