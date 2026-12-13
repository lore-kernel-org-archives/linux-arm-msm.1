Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184285;
	b=WLzbXSfC2A1HDH652Vtz6Aqz69z0oeJMuL0YP3a/+7kgy2KLz+9jiPQvSnCfKiaAfTG8
	 85Qqu/Jb79GNO1fGCIn6EBQSCMX2ucpSleJq++Jgo0l+K5tCcg/UXhGdAXVW/zFScmcN0
	 wxM44P4hvfYxGLqc/SKb0FgSDNQiSvVe8DhXtc3khh39KQdGDs3zOncl/0h6a8DA7JRrD
	 ZGrSitDtIpPu6gT3/W8kMH5eZb4Fs1kxhaChynjFXe7vbo8wwNDvlsPND1fgs+eFN/uWB
	 IcnWJaA3XcSRTT3ABOaUPn8yGxyOdmkIkso47bJ0hTywX3vgGmVeE6YM83H8ha/2WRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=;
	b=Kd1J4RiTz8OKgg1/Cthn7U0933R7ShT6w+eJN6lJOHvPBig0fdwQGK4hrPIPT2pthrIO
	 ZznzNh3D0QdrXffSQXNOWZuYeaBbjn6oUfxfJCvblQG+ozL2dqFWCONxSmi0EmMgOCm5K
	 2KcXSvo9OqgWbru9DFcG0TrlZPI9g/vf7kkBsJlmm132/3b85s1VsZIeMDbY15a68oQjY
	 TWj/F18AnMES4xjVliPCnpt5SBARY9im197AyUj1r3vjfeP6K96Xdsp/IpnvYMq+7ITrv
	 DkszqJ1IgNbJBwrz0tA95e80+uOtgvzUqbMzc83d65TsT1p3Rpq43iCnMzZgCJQ0LTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4fbpeV4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SekMkScW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18563606A685
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 17:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18563606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4fbpeV4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SekMkScW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDFjfdB071272
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 17:51:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=; b=p4fbpeV4338jcio1
	mAsxyMBEFnV658+dwiFd+RrGlR02hWJzHgiMGE03CQ9YV6EprhHshwh/oqUfj3Aq
	uigH2DoXeFKdG9R6UZVhAA18vRgmKVgsoT8IrNfShCF8j8LjE3oPNYdO1CHaVaVT
	tiZDSXqRxnG6ID0b9IE3G8ec7hl0ubObfh/D7UPjZI3cGRk9rva6KlggFUgt2iEU
	GUMYULp70DSddjQriO3a8sLX5XXgac/8aa6R9fRMX2lxY1jKFRw3Dlyw2apRzOPF
	nBNyuzguZmWjyp1Lm/eDfv3z611TpATVeLyGm3nsqCB4Ywj9Am+4lo4amH8p0cM7
	iBADYA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhku5hc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 17:51:22 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55b9c13273dso46457621cf.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 09:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797184282; x=1797789082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=;
        b=SekMkScWlAuowpwDaaGA9w2FhQmFj+OukOGsuRrW9tX/nIe3m8tzBNZJrSGrUquE5f
         7yVrVx1X2MvlEIdSz248spdBNTMZEfj3k+lXXDETSMESI3NHt97W2ktd3a80ZtoEAHhH
         Ke/pD90Z+Mq9SSZZvJAlHZN3IME+S5jYZcOsy7mvhegu9ogHvL3XBB5f9b4NmY2oKgAF
         q0yUtYKs78EIOiYKSRylx+yiunRS013Mo6QRc9wVSnkSha07tGKzCmqrJSaxFJhKFwpc
         kyVan7dW003yoM9Lkl64NRfiLh29l5uGKhSzdyA3bF/bwZR2UeUttBEYyPN8JhA5jYtj
         rvrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184282; x=1797789082;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=;
        b=qa9snWHAU90sxJ05Vx2t3xiDi7GAK6Zgg0r5xZIVYkbSbuDwF/PFhSk2vZtYkFSpZX
         IGhe3rhxX1t/X8F04LgHNZ2V3vSFlI1zWlEv100GjTG+FXPQgtqoAqKjggOFfoobUSjp
         K2To6Qh9q7eLBZrzFb7nstYD+GNBmFYP3KnSLnR3d83Gajy58U5/i3TWvIaHKHfVhUaj
         2VVlebLwWcZ0uR8NPj5okFXBxGiurH1KRjl7/j3DH0PWgVL42KoEfqREIhc6XGWziKZd
         A+DDEgeWL6J9gOgQqMM39EkDYpyCt32yB01tYA6pLJnqIoelH6gneIYUaKI7yLg3fiVv
         aflA==
X-Forwarded-Encrypted: i=1; AL+hErE/qLOMEeUxPTW2kRwIitgRvDgy1Jj/om9JjOtCpHe++rzCA7D9g5vW3iBaXFiWBzZi2ZvBo19/h6Z0ucDv@vger.kernel.org
X-Gm-Message-State: APuU4Z8m+4QDsH14SspqCfNTB6XEBct17P352JHORtb62zm/4FX0gebU
	KYuLpMvcfeJQsWm9SWoUrK8e/az5KQVjr9pJBXHLs17jHW7vbasSts079c6ve7dsiAS0132CZk6
	gGuZPnNT7nSxRNgaBoW1WGyGyokmHiHK+mEtqfIhoi/qvMNB+GO14lICLBoSfvxwDWupK
X-Gm-Gg: AZFdTZdcVBOHJ1G7iJDUSIxnrpmfUIVvUTXfygWliZQ+SwTSNESoG8LzdGtZCWaEnZq
	Yd2Z65rSw6Yk9atzNnlahpE/Ce+tooAipXNCmKWZ08bEwQOJLNxDN6WX6yBd3gnW+gDaj1dPE40
	hoTaobPeygOq1tpAX/7PRV1DegPlSmSO5WbXUUNxjIXwcJVxw8J7n+4Ws9kim1yoAeEOL+J+9pn
	ZfARFELCSRQpAU9sN1XaVyXS8psQQAmESf5ojNBMnU+w7WD0IIsekVuSiQHvhH5jgbja55gDYxp
	/U3xj5vgeRHOvV3H4YSZaVkPKr91zrXQ8fe21UnclcVzUUJo2AHsau7VXfe8T5cw8UErIrNVmLV
	UcyFlrcKnaWn+zTGKKcoO1cSW6WxJb4SpPD6cDw8ZLNH71d6/ITrnNRTjvEaNT1Qsl5ysUycqLB
	ZykCf/rvdu0EY5r7lviOVkVgdDec9xv1FoOaI=
X-Received: by 2002:ac8:5989:0:b0:536:9743:791d with SMTP id d75a77b69052e-55ea9daed21mr87890071cf.44.1797184282315;
        Sun, 13 Dec 2026 09:51:22 -0800 (PST)
X-Received: by 2002:ac8:5989:0:b0:536:9743:791d with SMTP id d75a77b69052e-55ea9daed21mr87889741cf.44.1797184281884;
        Sun, 13 Dec 2026 09:51:21 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7? ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm195683895e9.0.2026.12.13.09.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:51:21 -0800 (PST)
Message-ID: <f85877be-4e87-4a3e-8434-71596af653a1@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 18:51:20 +0100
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Troels Vognbjerg <hekatombe@gmail.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3MCBTYWx0ZWRfX43WJMPFcCM68
 FYM6bN6rzgxdXw6CxjOVLty/gFkxKT9Kjk9BtXu8ZgBWhFC7mEeLjxxKpvpql1ulyivpTMQKy5Z
 BBGmBH+7/A3CS74UlXuzTz8vtwEPq/M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3MCBTYWx0ZWRfXz3BR2G/QtuG9
 bIUMrNQBKgrhOyFKzHJ4jfeDOAqeOEMS90OdKJPF8oH52khAQseoH5j08aEb0bRwPMjN1ADLPQd
 PhjXN65DC3ty4dhigYmG7z6HgOLI+dwk5zZadhuP6RZTs1STrFHSKG5CxDSqT3Rt7Jg507q2kri
 1AOCMkgDPb/T14zUFQvL2t9ftqUQIY573BP2dpJkmmnt775GQcDwdWq/jDXQ+vbWeMDarqaSuiW
 ooaEjkR0q6PSBQE0Ug3QxF/wpt/ZdxYPJnYuZT2CvVZ3NUTtfUSgV91+T65JyMp6GCIYmrzZZzP
 gLooeHapWTE7AOaCfHcNEySxNCdqbTtoeLMc230uMCjdZB2yif5CXim+tcZeldDYCKnYCU5ohU+
 HFAfaJ3DIDIwZAPjP5J6uVp3dYWFPfifYHzpi8KX2WRJB2xcjSyFY0GIojYR7cu8ptss91lWEk6
 gFW69J1CpGZ3jJYjfHQ==
X-Proofpoint-GUID: UTsozbFjy6jlbxe_CPfVByXWFiEKWFpK
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1edb1a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hOVMkT-L9p9rTQopddcA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: UTsozbFjy6jlbxe_CPfVByXWFiEKWFpK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130070

On 12/13/26 08:57, Troels Vognbjerg wrote:
> On Fri, Dec 11, 2026 at 19:48:46 +0530, Manaf Meethalavalappu Pallikunhi wrote:
>> This patch series introduces support for Qualcomm's SPEL (SoC Power
>> and Electrical Limits) hardware, which provides power monitoring and
>> limiting capabilities for various power domains in Qualcomm SoCs.
>>
>> The SPEL hardware enables:
>> - Real-time energy consumption monitoring across multiple power domains
>> - Hardware-enforced power limits with configurable time windows
>> - Support for up to 4 power limits (PL1-PL4) per domain
>> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through standard sysfs interfaces. This allows userspace
>> applications and thermal management daemons to monitor energy consumption
>> and configure power limits for optimal power/performance balance.
>>
>> This series is based on top of the powercap hierarchy patchset [1], which
>> is already part of linux-next.
>>
>> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> Hi,
> I was trying out this patch set on Asus Zenbook A16 laptop (UX3607OA - Glymur) and the
> wlan power readings seems high to me.
> What is covered by the "wlan" power zone?
> Are the numbers I am seeing expected?

Yes I also noticed a high wlan power on the Zenbook A16. When unplugging 
the power supply, the power is reduced.

However on other Glymur based platforms, the wlan power is normal. So at 
the first glance, it does not seem related to the driver itself but with 
the platform.
