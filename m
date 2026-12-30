Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622149;
	b=l2NqY+R1+Q1jk2MiFvbr0erm8tEabxS87Oy8esP3qLsKCCQJT4tlLuGrrWpeRWc8s19A
	 JKgCz+jCduY2OF2wZXc8Kxmdpz7CkHxY1CZFhRVocYrcoFFvLj4hPRmid36MRvE96ftVt
	 UOZQxNGspE+91C8LJmZCH1zQ15Tp/DF1Zc3C2wPI93z2ajmfGZMS3DLIYxC0CSdB0UEhL
	 VdqDVGzxWMGpZagaMvl24kw0jl44MGZi8Sau1hErMKzAR3Z/PSZ5yiLXRh/bKK50pjYzU
	 Pw1gNapwd6dr1MtuRiDfWH0tt/tfzwExWyhzBpR1BSxSAbsCbcS1HESsiZiVRO90f3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
	b=JMd+6TR1K7t0B/X2M6wOxUOOzpV70ZDzrc1rN7qq4J/vtjuJj6Tq7TA8c1gORQXi8vCM
	 LDbE2hl9kWHe9Kmk5+DJlu+BVCHEEIIjXVVLvzkLsE/fGGS42eR/nrJoE4imQcetpti9W
	 aAhbmsXn7/Y53beV+y222tdE9w4UEBAr53Txe6CCrqSW0QlGq7OkMwxdS2YkpXh2eMMn1
	 FLNbM1PP5DrAZaMwVF+GQRaLTK731fwccr7UbbeV4i3CFFqCTz8LFwqGkViCIaXWPxCP3
	 og0BBzfvEnh3B911nCnLk+jWVlMbAxh/Fza1Mfo5dOQl0InHXmAuZi9eLpMSaZr8gYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hexnp/1K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hTFAI1MC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF12606A685
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF12606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hexnp/1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hTFAI1MC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6ZqZU973858
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=; b=hexnp/1KFa87nJGm
	68bxCLsevQA0gl4BhqAipYu/tgBp7LGa5mnvFPY3dRaVZiHVqdgMvxMBkggxlGNN
	P7HYtq4WCtThwD024Oe9qFeKl2oM2ygxz3+8Euc6nk7XW6etxvnfE8pumfUpsiPv
	Se4w3aOpa/tVJATKHgVQjg50lOx8C24LVye393kSmSFJLp23lcBL5YxKROx7SbZJ
	UA016FNuS8syFByrrPGdmUA9QWZoZ3421uVEEN6S+EQqK+x2r90Zk2uHj1W4d1sD
	9TD5IApHdtjiFqCbjjXdfRE+GR8FiP40QsKh2MpgFxv3F7gsLiX/EgcRMAYkBeuV
	osX0ZA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayrskb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:15:47 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce4b5d97351so287720a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622147; x=1799226947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
        b=hTFAI1MCFhzd4w3qmeCjlzEAGitkfnhVAA+69fFRYrFnJoXlDfHOlLTZPOtV6jYv0l
         Z3/hOpr5fKCrFCCyVBO03NU5MLgY7tuxjmppdaBVLqYNjIZz1wUgIRRltYOJuLPyDx/X
         9YcqYOGRfNqHTl7XJgdNjzhEjpdfiZit87RiW3vN/DpxmEXGemnTqLpB+P5VdIPT0eB5
         wuZm/ZBjnhTlc3QuxSL44Tf8RhXUxSQV6V7uf0W0a/iC01umtqeFXtKLTggULwmh6sFR
         QIYlm/lAm9p9XdF2/drtS689eG6qFDwEUEPHxKsb6hEpouarca1lkP66p6SH8hKixpMx
         VO3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622147; x=1799226947;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
        b=Cskl584f9c60fWTv3rlyhIomlkrzI+ibRExoDqEHxyoJsV7pCtuUUpjZkgtrGX6oEl
         yFXB5pbsbmAXFiYYxBpXA3Tx2LGIxnDGFEM9MKYQHTyS7d0Ql+u/Rj+VbACU+0UDIgPt
         1T5I1tMaE1imauIDulsZKXGRrBdiKr+6AkpE39GDup3dVvUtKe9Dt6vT50X9bc0wfWOZ
         zy4CcvxCdgB6gGDRtPRbwaGhAn7pGdDsctyBaTX2/hefwKUxccM5Q6bmrIAqNqqV4yqi
         2LAYpcdY7pl1zjl9PZXfgtmUaYWy9Fvy8WKyFw4HOB2BmbuLD9t9O/RjUZeYW4DLPOYh
         xqSg==
X-Forwarded-Encrypted: i=1; AL+hErGb06suOZKxl6yTQJ6X0bJsFVUdvvWEeZdFDHme63HHAvarybof9gZz0vqXj194pzrx7LKGzvZlZU55x/H8@vger.kernel.org
X-Gm-Message-State: AB4q+uG66v4VlAwymN2TeWhzNenqQfaMBIarpYynkds5PmOHahIadWKW
	VPRI/7EtEklymKqjtOVUrNPvnk8MacgNBcjRcWbHxhsrYB69kAWgpZh7ao6nRUiQpxKvRIDYe3y
	rBYeSxcp+EX7bMuttkMfNU82UrroOL6UY6MXilynmw1woKgTlZTpoE5wMsSA4xmS+m5IU
X-Gm-Gg: AZFdTZcTA78rZbc4z/Q5BSsfVEFfKnl12KoJnlaNUT9C5soecHK+L7UqH6H/0U3+Ky8
	MZdHHwFy4CH14DgQ6ZHwIsfE02uIef6jry8yDTOD2ny6cI9r4p1vVPdyfmZlJXEFzGFpty28ZGb
	+zjjoCJr5/sJe6o5NSB+LtV46vWkwvKz15/oifU6MVVSccnDhbULbRCaaz5QL3xXlO7AU2Vpo7J
	3ksgY8M6gqqYpW4lXpNA0Jrj+8ZLYC2rGBuSDOALj8oM5nwKAPrsLHAWMo+fWB1qdUA8v245Nxp
	vLZ/cyZgIJ8/ADvRO3Z6T8EIzyY2xETz+KLeZd/5el1+f1WZ32LCTvRPJzSPODDOYr76qdzyPyx
	rvEbkSxy3MPOyqhYIdQo4jI1Pzvann322sqr8N9rMmZoivzXwUgLLKoLtETM/41y/cRXITm47xp
	5p2ITWWJSnuaP2FRg=
X-Received: by 2002:a05:6a21:7016:b0:42e:a076:7ae4 with SMTP id adf61e73a8af0-4306c87664emr19036608637.37.1798622146807;
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
X-Received: by 2002:a05:6a21:7016:b0:42e:a076:7ae4 with SMTP id adf61e73a8af0-4306c87664emr19036597637.37.1798622146335;
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm23086631a12.12.2026.12.30.01.15.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
Message-ID: <a467d24e-bd92-41d5-b7bc-b87986602a56@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:43 +0530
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
Subject: Re: [PATCH v7 6/6] usb: dwc3: qcom: Enable VBUS override at probe for
 default peripheral role
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-7-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290510@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290510@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX7WklYA3kQzRv
 rc/1eWpglZttmRnXXa2ZzXwXXUG1b1D2ItTmlp7aBHfJP9wgUqTJREop/eDvHYVyC39rHp6Yqp1
 H2TPR/Ja7GAXgdiJalxlRgZddwMEpo8=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34cbc3 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4X8d-wMobFMCbzPk4VgA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: qqUEv-oFwSf-ODEgInpWsUY50AnSfdv9
X-Proofpoint-ORIG-GUID: qqUEv-oFwSf-ODEgInpWsUY50AnSfdv9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX3/9slWf5RzVB
 jN8pNOp08x7EXx0faCLT/AgXrbXQ4XxBBrUboKFkYrCEMFaHHbd+b1Ok7TecfbhLol+2oTHgv2I
 O79N8Yr0vXy86ex9FyPr1FJ3QkgNEC0g2r9HhvEUhBPU40T2GWzoaGMrAiovixdIMKiRwh6r006
 tPdklEr8WruTwepKpwBJf3Lb36K8mF+RBesdKwAgZKP6BlirVoO0rlbHdwmFOMpvA9lVIcAPlou
 kpg68GkNe051Oubz6WeV3BX32NVWeqNBT5IZXiZ9ql+Iouh//zm/e0eObLLY3HGtKBgpOdaMG9V
 avtkzyaYEbXdLQGBWYPezuM66uKTOvLW1MAUKT55BkDDA2VVn1hxQvakBYA4rlHZRSBHZZo0pqF
 Awnj8FO+IpS98iWzP2ptlB6VaUYPxx2/6LJLhJ2Gl1ADbdWkQUmsy8LtC01m79AjR2XWdkjEQ2T
 Rqm2QRdY8aBzI8mC4UA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:38 pm, sashiko-bot@kernel.org wrote:

>> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> 
> [Severity: Low]
> This fixes a regression introduced when dwc3_qcom_probe() stopped enabling
> the VBUS override for non-host modes other than USB_DR_MODE_PERIPHERAL.
> Should this include:
> 
>    Fixes: 21188e8d6d75 ("usb: dwc3: qcom: Implement glue callbacks to facilitate runtime suspend")
> 

The override was only needed once the platform started suspending with 
power loss, which this series enables, so I did not tag it. Happy to add 
the tag if the maintainers prefer.

>> +		dwc3_qcom_vbus_override_enable(qcom, true);
> 
> [Severity: Medium]
> Can dwc3_qcom_vbus_override_wanted() skip the VBUS override when the core
> forces peripheral mode?
> 
> dwc3_qcom_vbus_override_wanted() handles CONFIG_USB_DWC3_HOST, but not
> CONFIG_USB_DWC3_GADGET, and checks raw DT qcom->mode and qcom->current_role
> before dwc3_core_probe() resolves dwc->dr_mode:
> 
> drivers/usb/dwc3/dwc3-qcom.c:dwc3_qcom_vbus_override_wanted() {
> 	if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
> 		return false;
> 
> 	if (READ_ONCE(qcom->current_role) != USB_ROLE_DEVICE)
> 		return false;
> 
> 	return qcom->mode == USB_DR_MODE_PERIPHERAL ||
> 	       (IS_ENABLED(CONFIG_USB_ROLE_SWITCH) &&
> 		device_property_read_bool(qcom->dev, "usb-role-switch"));
> }
> 
> Under CONFIG_USB_DWC3_GADGET, dwc3_get_forced_role() forces dwc->dr_mode to
> USB_DR_MODE_PERIPHERAL and Kconfig does not select USB_ROLE_SWITCH.  On DTs
> with omitted or otg dr_mode, dwc3_qcom_vbus_override_wanted() returns false,
> skipping the VBUS override at probe and on power-losing system resume.
> 
> The same mismatch occurs on DWC3 >= 3.30a, DWC_usb31, and DWC_usb32 without
> extcon or usb-role-switch, where dwc3_get_dr_mode() also forces omitted or
> otg dr_mode to USB_DR_MODE_PERIPHERAL.
> 

Same as the reply to patch 4: probe cannot use dwc->dr_mode, and SA8255P 
sets dr_mode in DT.

Faisal
